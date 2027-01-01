-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x100b4] = function(S)
        -- 0x000100b4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000100b8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000100bc SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000100c0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000100c4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000100c8 JAL
        S.R1 = 0x100cc
        S.pc = 0x54d9c
        return
end
EsoDoom.AotBlockInsnCounts[0x100b4] = 6

EsoDoom.AotBlocks[0x100b8] = function(S)
        -- 0x000100b8 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000100bc SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000100c0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000100c4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000100c8 JAL
        S.R1 = 0x100cc
        S.pc = 0x54d9c
        return
end
EsoDoom.AotBlockInsnCounts[0x100b8] = 5

EsoDoom.AotBlocks[0x100bc] = function(S)
        -- 0x000100bc SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000100c0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000100c4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000100c8 JAL
        S.R1 = 0x100cc
        S.pc = 0x54d9c
        return
end
EsoDoom.AotBlockInsnCounts[0x100bc] = 4

EsoDoom.AotBlocks[0x100c0] = function(S)
        -- 0x000100c0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000100c4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000100c8 JAL
        S.R1 = 0x100cc
        S.pc = 0x54d9c
        return
end
EsoDoom.AotBlockInsnCounts[0x100c0] = 3

EsoDoom.AotBlocks[0x100c4] = function(S)
        -- 0x000100c4 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000100c8 JAL
        S.R1 = 0x100cc
        S.pc = 0x54d9c
        return
end
EsoDoom.AotBlockInsnCounts[0x100c4] = 2

EsoDoom.AotBlocks[0x100c8] = function(S)
        -- 0x000100c8 JAL
        S.R1 = 0x100cc
        S.pc = 0x54d9c
        return
end
EsoDoom.AotBlockInsnCounts[0x100c8] = 1

EsoDoom.AotBlocks[0x100cc] = function(S)
        -- 0x000100cc LW
        S.R15 = S.mem[(S.R3 + (788))] or 0
        -- 0x000100d0 BEQ
        if S.R15 == S.R0 then S.pc = 0x100d8 else S.pc = 0x100d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x100cc] = 2

EsoDoom.AotBlocks[0x100d0] = function(S)
        -- 0x000100d0 BEQ
        if S.R15 == S.R0 then S.pc = 0x100d8 else S.pc = 0x100d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x100d0] = 1

EsoDoom.AotBlocks[0x100d4] = function(S)
        -- 0x000100d4 JALR
        do local t = S.R15 + (0); S.R1 = 0x100d8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x100d4] = 1

EsoDoom.AotBlocks[0x100d8] = function(S)
        -- 0x000100d8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000100dc JAL
        S.R1 = 0x100e0
        S.pc = 0x6350c
        return
end
EsoDoom.AotBlockInsnCounts[0x100d8] = 2

EsoDoom.AotBlocks[0x100dc] = function(S)
        -- 0x000100dc JAL
        S.R1 = 0x100e0
        S.pc = 0x6350c
        return
end
EsoDoom.AotBlockInsnCounts[0x100dc] = 1

EsoDoom.AotBlocks[0x100e0] = function(S)
        -- 0x000100e0 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000100e4 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000100e8 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x000100ec SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x000100f0 LUI
        S.R18 = 0x47c000
        -- 0x000100f4 LUI
        S.R23 = 0x7c000
        -- 0x000100f8 LUI
        S.R21 = 0x4cc000
        -- 0x000100fc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00010100 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00010104 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00010108 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001010c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00010110 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00010114 ADDI
        S.R23 = BitAnd((S.R23 + (-716)), 0xFFFFFFFF)
        -- 0x00010118 JAL
        S.R1 = 0x1011c
        S.pc = 0x4b748
        return
end
EsoDoom.AotBlockInsnCounts[0x100e0] = 15

EsoDoom.AotBlocks[0x100e4] = function(S)
        -- 0x000100e4 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000100e8 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x000100ec SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x000100f0 LUI
        S.R18 = 0x47c000
        -- 0x000100f4 LUI
        S.R23 = 0x7c000
        -- 0x000100f8 LUI
        S.R21 = 0x4cc000
        -- 0x000100fc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00010100 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00010104 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00010108 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001010c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00010110 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00010114 ADDI
        S.R23 = BitAnd((S.R23 + (-716)), 0xFFFFFFFF)
        -- 0x00010118 JAL
        S.R1 = 0x1011c
        S.pc = 0x4b748
        return
end
EsoDoom.AotBlockInsnCounts[0x100e4] = 14

EsoDoom.AotBlocks[0x100e8] = function(S)
        -- 0x000100e8 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x000100ec SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x000100f0 LUI
        S.R18 = 0x47c000
        -- 0x000100f4 LUI
        S.R23 = 0x7c000
        -- 0x000100f8 LUI
        S.R21 = 0x4cc000
        -- 0x000100fc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00010100 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00010104 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00010108 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001010c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00010110 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00010114 ADDI
        S.R23 = BitAnd((S.R23 + (-716)), 0xFFFFFFFF)
        -- 0x00010118 JAL
        S.R1 = 0x1011c
        S.pc = 0x4b748
        return
end
EsoDoom.AotBlockInsnCounts[0x100e8] = 13

EsoDoom.AotBlocks[0x100ec] = function(S)
        -- 0x000100ec SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x000100f0 LUI
        S.R18 = 0x47c000
        -- 0x000100f4 LUI
        S.R23 = 0x7c000
        -- 0x000100f8 LUI
        S.R21 = 0x4cc000
        -- 0x000100fc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00010100 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00010104 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00010108 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001010c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00010110 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00010114 ADDI
        S.R23 = BitAnd((S.R23 + (-716)), 0xFFFFFFFF)
        -- 0x00010118 JAL
        S.R1 = 0x1011c
        S.pc = 0x4b748
        return
end
EsoDoom.AotBlockInsnCounts[0x100ec] = 12

EsoDoom.AotBlocks[0x100f0] = function(S)
        -- 0x000100f0 LUI
        S.R18 = 0x47c000
        -- 0x000100f4 LUI
        S.R23 = 0x7c000
        -- 0x000100f8 LUI
        S.R21 = 0x4cc000
        -- 0x000100fc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00010100 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00010104 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00010108 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001010c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00010110 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00010114 ADDI
        S.R23 = BitAnd((S.R23 + (-716)), 0xFFFFFFFF)
        -- 0x00010118 JAL
        S.R1 = 0x1011c
        S.pc = 0x4b748
        return
end
EsoDoom.AotBlockInsnCounts[0x100f0] = 11

EsoDoom.AotBlocks[0x100f4] = function(S)
        -- 0x000100f4 LUI
        S.R23 = 0x7c000
        -- 0x000100f8 LUI
        S.R21 = 0x4cc000
        -- 0x000100fc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00010100 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00010104 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00010108 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001010c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00010110 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00010114 ADDI
        S.R23 = BitAnd((S.R23 + (-716)), 0xFFFFFFFF)
        -- 0x00010118 JAL
        S.R1 = 0x1011c
        S.pc = 0x4b748
        return
end
EsoDoom.AotBlockInsnCounts[0x100f4] = 10

EsoDoom.AotBlocks[0x100f8] = function(S)
        -- 0x000100f8 LUI
        S.R21 = 0x4cc000
        -- 0x000100fc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00010100 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00010104 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00010108 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001010c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00010110 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00010114 ADDI
        S.R23 = BitAnd((S.R23 + (-716)), 0xFFFFFFFF)
        -- 0x00010118 JAL
        S.R1 = 0x1011c
        S.pc = 0x4b748
        return
end
EsoDoom.AotBlockInsnCounts[0x100f8] = 9

EsoDoom.AotBlocks[0x100fc] = function(S)
        -- 0x000100fc SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00010100 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00010104 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00010108 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001010c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00010110 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00010114 ADDI
        S.R23 = BitAnd((S.R23 + (-716)), 0xFFFFFFFF)
        -- 0x00010118 JAL
        S.R1 = 0x1011c
        S.pc = 0x4b748
        return
end
EsoDoom.AotBlockInsnCounts[0x100fc] = 8

EsoDoom.AotBlocks[0x10100] = function(S)
        -- 0x00010100 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00010104 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00010108 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001010c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00010110 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00010114 ADDI
        S.R23 = BitAnd((S.R23 + (-716)), 0xFFFFFFFF)
        -- 0x00010118 JAL
        S.R1 = 0x1011c
        S.pc = 0x4b748
        return
end
EsoDoom.AotBlockInsnCounts[0x10100] = 7

EsoDoom.AotBlocks[0x10104] = function(S)
        -- 0x00010104 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00010108 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001010c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00010110 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00010114 ADDI
        S.R23 = BitAnd((S.R23 + (-716)), 0xFFFFFFFF)
        -- 0x00010118 JAL
        S.R1 = 0x1011c
        S.pc = 0x4b748
        return
end
EsoDoom.AotBlockInsnCounts[0x10104] = 6

EsoDoom.AotBlocks[0x10108] = function(S)
        -- 0x00010108 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0001010c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00010110 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00010114 ADDI
        S.R23 = BitAnd((S.R23 + (-716)), 0xFFFFFFFF)
        -- 0x00010118 JAL
        S.R1 = 0x1011c
        S.pc = 0x4b748
        return
end
EsoDoom.AotBlockInsnCounts[0x10108] = 5

EsoDoom.AotBlocks[0x1010c] = function(S)
        -- 0x0001010c SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00010110 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00010114 ADDI
        S.R23 = BitAnd((S.R23 + (-716)), 0xFFFFFFFF)
        -- 0x00010118 JAL
        S.R1 = 0x1011c
        S.pc = 0x4b748
        return
end
EsoDoom.AotBlockInsnCounts[0x1010c] = 4

EsoDoom.AotBlocks[0x10110] = function(S)
        -- 0x00010110 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00010114 ADDI
        S.R23 = BitAnd((S.R23 + (-716)), 0xFFFFFFFF)
        -- 0x00010118 JAL
        S.R1 = 0x1011c
        S.pc = 0x4b748
        return
end
EsoDoom.AotBlockInsnCounts[0x10110] = 3

EsoDoom.AotBlocks[0x10114] = function(S)
        -- 0x00010114 ADDI
        S.R23 = BitAnd((S.R23 + (-716)), 0xFFFFFFFF)
        -- 0x00010118 JAL
        S.R1 = 0x1011c
        S.pc = 0x4b748
        return
end
EsoDoom.AotBlockInsnCounts[0x10114] = 2

EsoDoom.AotBlocks[0x10118] = function(S)
        -- 0x00010118 JAL
        S.R1 = 0x1011c
        S.pc = 0x4b748
        return
end
EsoDoom.AotBlockInsnCounts[0x10118] = 1

EsoDoom.AotBlocks[0x1011c] = function(S)
        -- 0x0001011c ADDI
        S.R18 = BitAnd((S.R18 + (1408)), 0xFFFFFFFF)
        -- 0x00010120 ADDI
        S.R21 = BitAnd((S.R21 + (-428)), 0xFFFFFFFF)
        -- 0x00010124 LUI
        S.R9 = 0x4cc000
        -- 0x00010128 ADDI
        S.R22 = BitAnd((S.R0 + (29)), 0xFFFFFFFF)
        -- 0x0001012c ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010130 ADDI
        S.R20 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00010134 LW
        S.R16 = S.mem[(S.R3 + (772))] or 0
        -- 0x00010138 ADDI
        S.R11 = BitAnd((S.R9 + (-460)), 0xFFFFFFFF)
        -- 0x0001013c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010140 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010144 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00010148 ADDI
        S.R17 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x0001014c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x10150
        return
end
EsoDoom.AotBlockInsnCounts[0x1011c] = 13

EsoDoom.AotBlocks[0x10120] = function(S)
        -- 0x00010120 ADDI
        S.R21 = BitAnd((S.R21 + (-428)), 0xFFFFFFFF)
        -- 0x00010124 LUI
        S.R9 = 0x4cc000
        -- 0x00010128 ADDI
        S.R22 = BitAnd((S.R0 + (29)), 0xFFFFFFFF)
        -- 0x0001012c ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010130 ADDI
        S.R20 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00010134 LW
        S.R16 = S.mem[(S.R3 + (772))] or 0
        -- 0x00010138 ADDI
        S.R11 = BitAnd((S.R9 + (-460)), 0xFFFFFFFF)
        -- 0x0001013c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010140 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010144 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00010148 ADDI
        S.R17 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x0001014c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x10150
        return
end
EsoDoom.AotBlockInsnCounts[0x10120] = 12

EsoDoom.AotBlocks[0x10124] = function(S)
        -- 0x00010124 LUI
        S.R9 = 0x4cc000
        -- 0x00010128 ADDI
        S.R22 = BitAnd((S.R0 + (29)), 0xFFFFFFFF)
        -- 0x0001012c ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010130 ADDI
        S.R20 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00010134 LW
        S.R16 = S.mem[(S.R3 + (772))] or 0
        -- 0x00010138 ADDI
        S.R11 = BitAnd((S.R9 + (-460)), 0xFFFFFFFF)
        -- 0x0001013c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010140 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010144 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00010148 ADDI
        S.R17 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x0001014c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x10150
        return
end
EsoDoom.AotBlockInsnCounts[0x10124] = 11

EsoDoom.AotBlocks[0x10128] = function(S)
        -- 0x00010128 ADDI
        S.R22 = BitAnd((S.R0 + (29)), 0xFFFFFFFF)
        -- 0x0001012c ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010130 ADDI
        S.R20 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00010134 LW
        S.R16 = S.mem[(S.R3 + (772))] or 0
        -- 0x00010138 ADDI
        S.R11 = BitAnd((S.R9 + (-460)), 0xFFFFFFFF)
        -- 0x0001013c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010140 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010144 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00010148 ADDI
        S.R17 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x0001014c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x10150
        return
end
EsoDoom.AotBlockInsnCounts[0x10128] = 10

EsoDoom.AotBlocks[0x1012c] = function(S)
        -- 0x0001012c ADDI
        S.R19 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010130 ADDI
        S.R20 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00010134 LW
        S.R16 = S.mem[(S.R3 + (772))] or 0
        -- 0x00010138 ADDI
        S.R11 = BitAnd((S.R9 + (-460)), 0xFFFFFFFF)
        -- 0x0001013c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010140 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010144 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00010148 ADDI
        S.R17 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x0001014c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x10150
        return
end
EsoDoom.AotBlockInsnCounts[0x1012c] = 9

EsoDoom.AotBlocks[0x10130] = function(S)
        -- 0x00010130 ADDI
        S.R20 = BitAnd((S.R0 + (30)), 0xFFFFFFFF)
        -- 0x00010134 LW
        S.R16 = S.mem[(S.R3 + (772))] or 0
        -- 0x00010138 ADDI
        S.R11 = BitAnd((S.R9 + (-460)), 0xFFFFFFFF)
        -- 0x0001013c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010140 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010144 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00010148 ADDI
        S.R17 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x0001014c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x10150
        return
end
EsoDoom.AotBlockInsnCounts[0x10130] = 8

EsoDoom.AotBlocks[0x10134] = function(S)
        -- 0x00010134 LW
        S.R16 = S.mem[(S.R3 + (772))] or 0
        -- 0x00010138 ADDI
        S.R11 = BitAnd((S.R9 + (-460)), 0xFFFFFFFF)
        -- 0x0001013c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010140 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010144 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00010148 ADDI
        S.R17 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x0001014c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x10150
        return
end
EsoDoom.AotBlockInsnCounts[0x10134] = 7

EsoDoom.AotBlocks[0x10138] = function(S)
        -- 0x00010138 ADDI
        S.R11 = BitAnd((S.R9 + (-460)), 0xFFFFFFFF)
        -- 0x0001013c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010140 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010144 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00010148 ADDI
        S.R17 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x0001014c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x10150
        return
end
EsoDoom.AotBlockInsnCounts[0x10138] = 6

EsoDoom.AotBlocks[0x1013c] = function(S)
        -- 0x0001013c ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010140 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010144 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00010148 ADDI
        S.R17 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x0001014c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x10150
        return
end
EsoDoom.AotBlockInsnCounts[0x1013c] = 5

EsoDoom.AotBlocks[0x10140] = function(S)
        -- 0x00010140 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010144 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00010148 ADDI
        S.R17 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x0001014c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x10150
        return
end
EsoDoom.AotBlockInsnCounts[0x10140] = 4

EsoDoom.AotBlocks[0x10144] = function(S)
        -- 0x00010144 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00010148 ADDI
        S.R17 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x0001014c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x10150
        return
end
EsoDoom.AotBlockInsnCounts[0x10144] = 3

EsoDoom.AotBlocks[0x10148] = function(S)
        -- 0x00010148 ADDI
        S.R17 = BitAnd((S.R0 + (103)), 0xFFFFFFFF)
        -- 0x0001014c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x10150
        return
end
EsoDoom.AotBlockInsnCounts[0x10148] = 2

EsoDoom.AotBlocks[0x1014c] = function(S)
        -- 0x0001014c ECALL
        S.sync_out(); S.ecall(S.R17); S.sync_in()
        S.pc = 0x10150
        return
end
EsoDoom.AotBlockInsnCounts[0x1014c] = 1

EsoDoom.AotBlocks[0x10150] = function(S)
        -- 0x00010150 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00010154 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00010158 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0001015c BEQ
        if S.R15 == S.R14 then S.pc = 0x101a4 else S.pc = 0x10160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10150] = 4

EsoDoom.AotBlocks[0x10154] = function(S)
        -- 0x00010154 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00010158 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0001015c BEQ
        if S.R15 == S.R14 then S.pc = 0x101a4 else S.pc = 0x10160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10154] = 3

EsoDoom.AotBlocks[0x10158] = function(S)
        -- 0x00010158 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xff)
        -- 0x0001015c BEQ
        if S.R15 == S.R14 then S.pc = 0x101a4 else S.pc = 0x10160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10158] = 2

EsoDoom.AotBlocks[0x1015c] = function(S)
        -- 0x0001015c BEQ
        if S.R15 == S.R14 then S.pc = 0x101a4 else S.pc = 0x10160 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1015c] = 1

EsoDoom.AotBlocks[0x10160] = function(S)
        -- 0x00010160 ANDI
        S.R13 = EsoDoom.BitAnd(S.R12, 0xff)
        -- 0x00010164 SLTU
        S.R14 = (S.R14 < S.R15) and 1 or 0
        -- 0x00010168 BLTU
        if S.R22 < S.R13 then S.pc = 0x101d8 else S.pc = 0x1016c end
        return
end
EsoDoom.AotBlockInsnCounts[0x10160] = 3

EsoDoom.AotBlocks[0x10164] = function(S)
        -- 0x00010164 SLTU
        S.R14 = (S.R14 < S.R15) and 1 or 0
        -- 0x00010168 BLTU
        if S.R22 < S.R13 then S.pc = 0x101d8 else S.pc = 0x1016c end
        return
end
EsoDoom.AotBlockInsnCounts[0x10164] = 2

EsoDoom.AotBlocks[0x10168] = function(S)
        -- 0x00010168 BLTU
        if S.R22 < S.R13 then S.pc = 0x101d8 else S.pc = 0x1016c end
        return
end
EsoDoom.AotBlockInsnCounts[0x10168] = 1

EsoDoom.AotBlocks[0x1016c] = function(S)
        -- 0x0001016c SLLI
        S.R10 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00010170 ADD
        S.R10 = BitAnd((S.R23 + S.R10), 0xFFFFFFFF)
        -- 0x00010174 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x00010178 JALR
        do local t = S.R10 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1016c] = 4

EsoDoom.AotBlocks[0x10170] = function(S)
        -- 0x00010170 ADD
        S.R10 = BitAnd((S.R23 + S.R10), 0xFFFFFFFF)
        -- 0x00010174 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x00010178 JALR
        do local t = S.R10 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10170] = 3

EsoDoom.AotBlocks[0x10174] = function(S)
        -- 0x00010174 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x00010178 JALR
        do local t = S.R10 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10174] = 2

EsoDoom.AotBlocks[0x10178] = function(S)
        -- 0x00010178 JALR
        do local t = S.R10 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10178] = 1

EsoDoom.AotBlocks[0x1017c] = function(S)
        -- 0x0001017c ADDI
        S.R13 = BitAnd((S.R0 + (174)), 0xFFFFFFFF)
        -- 0x00010180 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00010184 SLLI
        S.R10 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00010188 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0001018c ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00010190 ADD
        S.R14 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x00010194 SH
        do local a = S.R14 + (0)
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
        -- 0x00010198 SB
        do local a = S.R11 + (0)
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
        -- 0x0001019c ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0xf)
        -- 0x000101a0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000101a4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000101a8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000101ac BNE
        if S.R12 ~= S.R20 then S.pc = 0x10144 else S.pc = 0x101b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1017c] = 13

EsoDoom.AotBlocks[0x10180] = function(S)
        -- 0x00010180 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00010184 SLLI
        S.R10 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00010188 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0001018c ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00010190 ADD
        S.R14 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x00010194 SH
        do local a = S.R14 + (0)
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
        -- 0x00010198 SB
        do local a = S.R11 + (0)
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
        -- 0x0001019c ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0xf)
        -- 0x000101a0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000101a4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000101a8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000101ac BNE
        if S.R12 ~= S.R20 then S.pc = 0x10144 else S.pc = 0x101b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10180] = 12

EsoDoom.AotBlocks[0x10188] = function(S)
        -- 0x00010188 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0001018c ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00010190 ADD
        S.R14 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x00010194 SH
        do local a = S.R14 + (0)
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
        -- 0x00010198 SB
        do local a = S.R11 + (0)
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
        -- 0x0001019c ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0xf)
        -- 0x000101a0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000101a4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000101a8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000101ac BNE
        if S.R12 ~= S.R20 then S.pc = 0x10144 else S.pc = 0x101b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10188] = 10

EsoDoom.AotBlocks[0x1018c] = function(S)
        -- 0x0001018c ADDI
        S.R16 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x00010190 ADD
        S.R14 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x00010194 SH
        do local a = S.R14 + (0)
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
        -- 0x00010198 SB
        do local a = S.R11 + (0)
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
        -- 0x0001019c ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0xf)
        -- 0x000101a0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000101a4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000101a8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000101ac BNE
        if S.R12 ~= S.R20 then S.pc = 0x10144 else S.pc = 0x101b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1018c] = 9

EsoDoom.AotBlocks[0x10194] = function(S)
        -- 0x00010194 SH
        do local a = S.R14 + (0)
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
        -- 0x00010198 SB
        do local a = S.R11 + (0)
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
        -- 0x0001019c ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0xf)
        -- 0x000101a0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000101a4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000101a8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000101ac BNE
        if S.R12 ~= S.R20 then S.pc = 0x10144 else S.pc = 0x101b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10194] = 7

EsoDoom.AotBlocks[0x10198] = function(S)
        -- 0x00010198 SB
        do local a = S.R11 + (0)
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
        -- 0x0001019c ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0xf)
        -- 0x000101a0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000101a4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000101a8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000101ac BNE
        if S.R12 ~= S.R20 then S.pc = 0x10144 else S.pc = 0x101b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10198] = 6

EsoDoom.AotBlocks[0x1019c] = function(S)
        -- 0x0001019c ANDI
        S.R16 = EsoDoom.BitAnd(S.R16, 0xf)
        -- 0x000101a0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000101a4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000101a8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000101ac BNE
        if S.R12 ~= S.R20 then S.pc = 0x10144 else S.pc = 0x101b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1019c] = 5

EsoDoom.AotBlocks[0x101a0] = function(S)
        -- 0x000101a0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000101a4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000101a8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000101ac BNE
        if S.R12 ~= S.R20 then S.pc = 0x10144 else S.pc = 0x101b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x101a0] = 4

EsoDoom.AotBlocks[0x101a4] = function(S)
        -- 0x000101a4 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000101a8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000101ac BNE
        if S.R12 ~= S.R20 then S.pc = 0x10144 else S.pc = 0x101b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x101a4] = 3

EsoDoom.AotBlocks[0x101a8] = function(S)
        -- 0x000101a8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000101ac BNE
        if S.R12 ~= S.R20 then S.pc = 0x10144 else S.pc = 0x101b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x101a8] = 2

EsoDoom.AotBlocks[0x101ac] = function(S)
        -- 0x000101ac BNE
        if S.R12 ~= S.R20 then S.pc = 0x10144 else S.pc = 0x101b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x101ac] = 1

EsoDoom.AotBlocks[0x101b0] = function(S)
        -- 0x000101b0 BEQ
        if S.R13 == S.R0 then S.pc = 0x101b8 else S.pc = 0x101b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x101b0] = 1

EsoDoom.AotBlocks[0x101b4] = function(S)
        -- 0x000101b4 SW
        S.mem[(S.R3 + (772))] = S.R16
        -- 0x000101b8 JAL
        S.R1 = 0x101bc
        S.pc = 0x138e8
        return
end
EsoDoom.AotBlockInsnCounts[0x101b4] = 2

EsoDoom.AotBlocks[0x101b8] = function(S)
        -- 0x000101b8 JAL
        S.R1 = 0x101bc
        S.pc = 0x138e8
        return
end
EsoDoom.AotBlockInsnCounts[0x101b8] = 1

EsoDoom.AotBlocks[0x101bc] = function(S)
        -- 0x000101bc JAL
        S.pc = 0x10134
        return
end
EsoDoom.AotBlockInsnCounts[0x101bc] = 1

EsoDoom.AotBlocks[0x101c0] = function(S)
        -- 0x000101c0 ADDI
        S.R13 = BitAnd((S.R0 + (175)), 0xFFFFFFFF)
        -- 0x000101c4 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x101c0] = 2

EsoDoom.AotBlocks[0x101c4] = function(S)
        -- 0x000101c4 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x101c4] = 1

EsoDoom.AotBlocks[0x101c8] = function(S)
        -- 0x000101c8 ADDI
        S.R13 = BitAnd((S.R0 + (172)), 0xFFFFFFFF)
        -- 0x000101cc JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x101c8] = 2

EsoDoom.AotBlocks[0x101cc] = function(S)
        -- 0x000101cc JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x101cc] = 1

EsoDoom.AotBlocks[0x101d0] = function(S)
        -- 0x000101d0 ADDI
        S.R13 = BitAnd((S.R0 + (173)), 0xFFFFFFFF)
        -- 0x000101d4 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x101d0] = 2

EsoDoom.AotBlocks[0x101d4] = function(S)
        -- 0x000101d4 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x101d4] = 1

EsoDoom.AotBlocks[0x101d8] = function(S)
        -- 0x000101d8 ADD
        S.R10 = BitAnd((S.R18 + S.R12), 0xFFFFFFFF)
        -- 0x000101dc LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000101e0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x000101e4 BNE
        if S.R10 ~= S.R19 then S.pc = 0x10180 else S.pc = 0x101e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x101d8] = 4

EsoDoom.AotBlocks[0x101dc] = function(S)
        -- 0x000101dc LBU
        do local a = S.R10 + (1); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000101e0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x000101e4 BNE
        if S.R10 ~= S.R19 then S.pc = 0x10180 else S.pc = 0x101e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x101dc] = 3

EsoDoom.AotBlocks[0x101e0] = function(S)
        -- 0x000101e0 ANDI
        S.R10 = EsoDoom.BitAnd(S.R10, 0x3)
        -- 0x000101e4 BNE
        if S.R10 ~= S.R19 then S.pc = 0x10180 else S.pc = 0x101e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x101e0] = 2

EsoDoom.AotBlocks[0x101e4] = function(S)
        -- 0x000101e4 BNE
        if S.R10 ~= S.R19 then S.pc = 0x10180 else S.pc = 0x101e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x101e4] = 1

EsoDoom.AotBlocks[0x101e8] = function(S)
        -- 0x000101e8 ADDI
        S.R13 = BitAnd((S.R13 + (32)), 0xFFFFFFFF)
        -- 0x000101ec ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xff)
        -- 0x000101f0 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x101e8] = 3

EsoDoom.AotBlocks[0x101ec] = function(S)
        -- 0x000101ec ANDI
        S.R13 = EsoDoom.BitAnd(S.R13, 0xff)
        -- 0x000101f0 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x101ec] = 2

EsoDoom.AotBlocks[0x101f0] = function(S)
        -- 0x000101f0 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x101f0] = 1

EsoDoom.AotBlocks[0x101f4] = function(S)
        -- 0x000101f4 ADDI
        S.R13 = BitAnd((S.R0 + (57)), 0xFFFFFFFF)
        -- 0x000101f8 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x101f4] = 2

EsoDoom.AotBlocks[0x101f8] = function(S)
        -- 0x000101f8 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x101f8] = 1

EsoDoom.AotBlocks[0x101fc] = function(S)
        -- 0x000101fc ADDI
        S.R13 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x00010200 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x101fc] = 2

EsoDoom.AotBlocks[0x10200] = function(S)
        -- 0x00010200 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10200] = 1

EsoDoom.AotBlocks[0x10204] = function(S)
        -- 0x00010204 ADDI
        S.R13 = BitAnd((S.R0 + (55)), 0xFFFFFFFF)
        -- 0x00010208 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10204] = 2

EsoDoom.AotBlocks[0x10208] = function(S)
        -- 0x00010208 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10208] = 1

EsoDoom.AotBlocks[0x1020c] = function(S)
        -- 0x0001020c ADDI
        S.R13 = BitAnd((S.R0 + (54)), 0xFFFFFFFF)
        -- 0x00010210 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x1020c] = 2

EsoDoom.AotBlocks[0x10210] = function(S)
        -- 0x00010210 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10210] = 1

EsoDoom.AotBlocks[0x10214] = function(S)
        -- 0x00010214 ADDI
        S.R13 = BitAnd((S.R0 + (53)), 0xFFFFFFFF)
        -- 0x00010218 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10214] = 2

EsoDoom.AotBlocks[0x1021c] = function(S)
        -- 0x0001021c ADDI
        S.R13 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x00010220 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x1021c] = 2

EsoDoom.AotBlocks[0x10220] = function(S)
        -- 0x00010220 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10220] = 1

EsoDoom.AotBlocks[0x10224] = function(S)
        -- 0x00010224 ADDI
        S.R13 = BitAnd((S.R0 + (51)), 0xFFFFFFFF)
        -- 0x00010228 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10224] = 2

EsoDoom.AotBlocks[0x10228] = function(S)
        -- 0x00010228 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10228] = 1

EsoDoom.AotBlocks[0x1022c] = function(S)
        -- 0x0001022c ADDI
        S.R13 = BitAnd((S.R0 + (50)), 0xFFFFFFFF)
        -- 0x00010230 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x1022c] = 2

EsoDoom.AotBlocks[0x10230] = function(S)
        -- 0x00010230 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10230] = 1

EsoDoom.AotBlocks[0x10234] = function(S)
        -- 0x00010234 ADDI
        S.R13 = BitAnd((S.R0 + (49)), 0xFFFFFFFF)
        -- 0x00010238 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10234] = 2

EsoDoom.AotBlocks[0x10238] = function(S)
        -- 0x00010238 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10238] = 1

EsoDoom.AotBlocks[0x1023c] = function(S)
        -- 0x0001023c ADDI
        S.R13 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x00010240 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x1023c] = 2

EsoDoom.AotBlocks[0x10240] = function(S)
        -- 0x00010240 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10240] = 1

EsoDoom.AotBlocks[0x10244] = function(S)
        -- 0x00010244 ADDI
        S.R13 = BitAnd((S.R0 + (46)), 0xFFFFFFFF)
        -- 0x00010248 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10244] = 2

EsoDoom.AotBlocks[0x10248] = function(S)
        -- 0x00010248 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10248] = 1

EsoDoom.AotBlocks[0x1024c] = function(S)
        -- 0x0001024c ADDI
        S.R13 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x00010250 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x1024c] = 2

EsoDoom.AotBlocks[0x10250] = function(S)
        -- 0x00010250 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10250] = 1

EsoDoom.AotBlocks[0x10254] = function(S)
        -- 0x00010254 ADDI
        S.R13 = BitAnd((S.R0 + (110)), 0xFFFFFFFF)
        -- 0x00010258 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10254] = 2

EsoDoom.AotBlocks[0x10258] = function(S)
        -- 0x00010258 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10258] = 1

EsoDoom.AotBlocks[0x1025c] = function(S)
        -- 0x0001025c ADDI
        S.R13 = BitAnd((S.R0 + (121)), 0xFFFFFFFF)
        -- 0x00010260 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x1025c] = 2

EsoDoom.AotBlocks[0x10260] = function(S)
        -- 0x00010260 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10260] = 1

EsoDoom.AotBlocks[0x10264] = function(S)
        -- 0x00010264 ADDI
        S.R13 = BitAnd((S.R0 + (162)), 0xFFFFFFFF)
        -- 0x00010268 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10264] = 2

EsoDoom.AotBlocks[0x10268] = function(S)
        -- 0x00010268 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10268] = 1

EsoDoom.AotBlocks[0x1026c] = function(S)
        -- 0x0001026c ADDI
        S.R13 = BitAnd((S.R0 + (182)), 0xFFFFFFFF)
        -- 0x00010270 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x1026c] = 2

EsoDoom.AotBlocks[0x10274] = function(S)
        -- 0x00010274 ADDI
        S.R13 = BitAnd((S.R0 + (163)), 0xFFFFFFFF)
        -- 0x00010278 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10274] = 2

EsoDoom.AotBlocks[0x1027c] = function(S)
        -- 0x0001027c ADDI
        S.R13 = BitAnd((S.R0 + (27)), 0xFFFFFFFF)
        -- 0x00010280 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x1027c] = 2

EsoDoom.AotBlocks[0x10280] = function(S)
        -- 0x00010280 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10280] = 1

EsoDoom.AotBlocks[0x10284] = function(S)
        -- 0x00010284 ADDI
        S.R13 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x00010288 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10284] = 2

EsoDoom.AotBlocks[0x10288] = function(S)
        -- 0x00010288 JAL
        S.pc = 0x10180
        return
end
EsoDoom.AotBlockInsnCounts[0x10288] = 1

EsoDoom.AotBlocks[0x1028c] = function(S)
        -- 0x0001028c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010290 BEQ
        if S.R15 == S.R0 then S.pc = 0x102a0 else S.pc = 0x10294 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1028c] = 2

EsoDoom.AotBlocks[0x10290] = function(S)
        -- 0x00010290 BEQ
        if S.R15 == S.R0 then S.pc = 0x102a0 else S.pc = 0x10294 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10290] = 1

EsoDoom.AotBlocks[0x10294] = function(S)
        -- 0x00010294 AUIPC
        S.R10 = 0x54294
        -- 0x00010298 ADDI
        S.R10 = BitAnd((S.R10 + (952)), 0xFFFFFFFF)
        -- 0x0001029c JAL
        S.pc = 0x4ba50
        return
end
EsoDoom.AotBlockInsnCounts[0x10294] = 3

EsoDoom.AotBlocks[0x10298] = function(S)
        -- 0x00010298 ADDI
        S.R10 = BitAnd((S.R10 + (952)), 0xFFFFFFFF)
        -- 0x0001029c JAL
        S.pc = 0x4ba50
        return
end
EsoDoom.AotBlockInsnCounts[0x10298] = 2

EsoDoom.AotBlocks[0x1029c] = function(S)
        -- 0x0001029c JAL
        S.pc = 0x4ba50
        return
end
EsoDoom.AotBlockInsnCounts[0x1029c] = 1

EsoDoom.AotBlocks[0x102a0] = function(S)
        -- 0x000102a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x102a0] = 1

EsoDoom.AotBlocks[0x102a4] = function(S)
        -- 0x000102a4 AUIPC
        S.R3 = 0x4922a4
        -- 0x000102a8 ADDI
        S.R3 = BitAnd((S.R3 + (-1556)), 0xFFFFFFFF)
        -- 0x000102ac ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000102b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x102b8 else S.pc = 0x102b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x102a4] = 4

EsoDoom.AotBlocks[0x102a8] = function(S)
        -- 0x000102a8 ADDI
        S.R3 = BitAnd((S.R3 + (-1556)), 0xFFFFFFFF)
        -- 0x000102ac ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000102b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x102b8 else S.pc = 0x102b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x102a8] = 3

EsoDoom.AotBlocks[0x102ac] = function(S)
        -- 0x000102ac ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000102b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x102b8 else S.pc = 0x102b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x102ac] = 2

EsoDoom.AotBlocks[0x102b0] = function(S)
        -- 0x000102b0 BEQ
        if S.R10 == S.R0 then S.pc = 0x102b8 else S.pc = 0x102b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x102b0] = 1

EsoDoom.AotBlocks[0x102b4] = function(S)
        -- 0x000102b4 CSRRW
        do local csr = S.bootState.CPU:ReadCSR(23)
          S.bootState.CPU:WriteCSR(23, S.R10)
        end
        -- 0x000102b8 AUIPC
        S.R10 = 0x4912b8
        -- 0x000102bc ADDI
        S.R10 = BitAnd((S.R10 + (1196)), 0xFFFFFFFF)
        -- 0x000102c0 AUIPC
        S.R12 = 0x4cc2c0
        -- 0x000102c4 ADDI
        S.R12 = BitAnd((S.R12 + (-348)), 0xFFFFFFFF)
        -- 0x000102c8 SUB
        S.R12 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x000102cc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000102d0 JAL
        S.R1 = 0x102d4
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x102b4] = 8

EsoDoom.AotBlocks[0x102b8] = function(S)
        -- 0x000102b8 AUIPC
        S.R10 = 0x4912b8
        -- 0x000102bc ADDI
        S.R10 = BitAnd((S.R10 + (1196)), 0xFFFFFFFF)
        -- 0x000102c0 AUIPC
        S.R12 = 0x4cc2c0
        -- 0x000102c4 ADDI
        S.R12 = BitAnd((S.R12 + (-348)), 0xFFFFFFFF)
        -- 0x000102c8 SUB
        S.R12 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x000102cc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000102d0 JAL
        S.R1 = 0x102d4
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x102b8] = 7

EsoDoom.AotBlocks[0x102c0] = function(S)
        -- 0x000102c0 AUIPC
        S.R12 = 0x4cc2c0
        -- 0x000102c4 ADDI
        S.R12 = BitAnd((S.R12 + (-348)), 0xFFFFFFFF)
        -- 0x000102c8 SUB
        S.R12 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x000102cc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000102d0 JAL
        S.R1 = 0x102d4
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x102c0] = 5

EsoDoom.AotBlocks[0x102c8] = function(S)
        -- 0x000102c8 SUB
        S.R12 = BitAnd((S.R12 - S.R10), 0xFFFFFFFF)
        -- 0x000102cc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000102d0 JAL
        S.R1 = 0x102d4
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x102c8] = 3

EsoDoom.AotBlocks[0x102cc] = function(S)
        -- 0x000102cc ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000102d0 JAL
        S.R1 = 0x102d4
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x102cc] = 2

EsoDoom.AotBlocks[0x102d4] = function(S)
        -- 0x000102d4 AUIPC
        S.R10 = 0x542d4
        -- 0x000102d8 ADDI
        S.R10 = BitAnd((S.R10 + (888)), 0xFFFFFFFF)
        -- 0x000102dc JAL
        S.R1 = 0x102e0
        S.pc = 0x4ba50
        return
end
EsoDoom.AotBlockInsnCounts[0x102d4] = 3

EsoDoom.AotBlocks[0x102d8] = function(S)
        -- 0x000102d8 ADDI
        S.R10 = BitAnd((S.R10 + (888)), 0xFFFFFFFF)
        -- 0x000102dc JAL
        S.R1 = 0x102e0
        S.pc = 0x4ba50
        return
end
EsoDoom.AotBlockInsnCounts[0x102d8] = 2

EsoDoom.AotBlocks[0x102dc] = function(S)
        -- 0x000102dc JAL
        S.R1 = 0x102e0
        S.pc = 0x4ba50
        return
end
EsoDoom.AotBlockInsnCounts[0x102dc] = 1

EsoDoom.AotBlocks[0x102e0] = function(S)
        -- 0x000102e0 JAL
        S.R1 = 0x102e4
        S.pc = 0x545b8
        return
end
EsoDoom.AotBlockInsnCounts[0x102e0] = 1

EsoDoom.AotBlocks[0x102e4] = function(S)
        -- 0x000102e4 LW
        S.R10 = S.mem[(S.R2 + (0))] or 0
        -- 0x000102e8 ADDI
        S.R11 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000102ec SLLI
        S.R12 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000102f0 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000102f4 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x000102f8 JAL
        S.R1 = 0x102fc
        S.pc = 0x100e0
        return
end
EsoDoom.AotBlockInsnCounts[0x102e4] = 6

EsoDoom.AotBlocks[0x102e8] = function(S)
        -- 0x000102e8 ADDI
        S.R11 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000102ec SLLI
        S.R12 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000102f0 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000102f4 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x000102f8 JAL
        S.R1 = 0x102fc
        S.pc = 0x100e0
        return
end
EsoDoom.AotBlockInsnCounts[0x102e8] = 5

EsoDoom.AotBlocks[0x102ec] = function(S)
        -- 0x000102ec SLLI
        S.R12 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000102f0 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000102f4 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x000102f8 JAL
        S.R1 = 0x102fc
        S.pc = 0x100e0
        return
end
EsoDoom.AotBlockInsnCounts[0x102ec] = 4

EsoDoom.AotBlocks[0x102f0] = function(S)
        -- 0x000102f0 ADDI
        S.R12 = BitAnd((S.R12 + (4)), 0xFFFFFFFF)
        -- 0x000102f4 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x000102f8 JAL
        S.R1 = 0x102fc
        S.pc = 0x100e0
        return
end
EsoDoom.AotBlockInsnCounts[0x102f0] = 3

EsoDoom.AotBlocks[0x102f4] = function(S)
        -- 0x000102f4 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x000102f8 JAL
        S.R1 = 0x102fc
        S.pc = 0x100e0
        return
end
EsoDoom.AotBlockInsnCounts[0x102f4] = 2

EsoDoom.AotBlocks[0x102f8] = function(S)
        -- 0x000102f8 JAL
        S.R1 = 0x102fc
        S.pc = 0x100e0
        return
end
EsoDoom.AotBlockInsnCounts[0x102f8] = 1

EsoDoom.AotBlocks[0x102fc] = function(S)
        -- 0x000102fc JAL
        S.pc = 0x100b4
        return
end
EsoDoom.AotBlockInsnCounts[0x102fc] = 1

EsoDoom.AotBlocks[0x10300] = function(S)
        -- 0x00010300 LBU
        do local a = S.R3 + (-1324); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00010304 BNE
        if S.R15 ~= S.R0 then S.pc = 0x10348 else S.pc = 0x10308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10300] = 2

EsoDoom.AotBlocks[0x10304] = function(S)
        -- 0x00010304 BNE
        if S.R15 ~= S.R0 then S.pc = 0x10348 else S.pc = 0x10308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10304] = 1

EsoDoom.AotBlocks[0x10308] = function(S)
        -- 0x00010308 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001030c BEQ
        if S.R15 == S.R0 then S.pc = 0x1033c else S.pc = 0x10310 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10308] = 2

EsoDoom.AotBlocks[0x10310] = function(S)
        -- 0x00010310 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00010314 AUIPC
        S.R10 = 0x484314
        -- 0x00010318 ADDI
        S.R10 = BitAnd((S.R10 + (-1584)), 0xFFFFFFFF)
        -- 0x0001031c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00010320 AUIPC
        S.R1 = 0x10320
        -- 0x00010324 JALR
        do local t = S.R0 + (0); S.R1 = 0x10328; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10310] = 6

EsoDoom.AotBlocks[0x10318] = function(S)
        -- 0x00010318 ADDI
        S.R10 = BitAnd((S.R10 + (-1584)), 0xFFFFFFFF)
        -- 0x0001031c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00010320 AUIPC
        S.R1 = 0x10320
        -- 0x00010324 JALR
        do local t = S.R0 + (0); S.R1 = 0x10328; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10318] = 4

EsoDoom.AotBlocks[0x1031c] = function(S)
        -- 0x0001031c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00010320 AUIPC
        S.R1 = 0x10320
        -- 0x00010324 JALR
        do local t = S.R0 + (0); S.R1 = 0x10328; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1031c] = 3

EsoDoom.AotBlocks[0x10320] = function(S)
        -- 0x00010320 AUIPC
        S.R1 = 0x10320
        -- 0x00010324 JALR
        do local t = S.R0 + (0); S.R1 = 0x10328; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10320] = 2

EsoDoom.AotBlocks[0x10324] = function(S)
        -- 0x00010324 JALR
        do local t = S.R0 + (0); S.R1 = 0x10328; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10324] = 1

EsoDoom.AotBlocks[0x10328] = function(S)
        -- 0x00010328 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001032c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010330 SB
        do local a = S.R3 + (-1324)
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
        -- 0x00010334 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00010338 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10328] = 5

EsoDoom.AotBlocks[0x1032c] = function(S)
        -- 0x0001032c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010330 SB
        do local a = S.R3 + (-1324)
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
        -- 0x00010334 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00010338 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1032c] = 4

EsoDoom.AotBlocks[0x10330] = function(S)
        -- 0x00010330 SB
        do local a = S.R3 + (-1324)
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
        -- 0x00010334 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00010338 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10330] = 3

EsoDoom.AotBlocks[0x1033c] = function(S)
        -- 0x0001033c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010340 SB
        do local a = S.R3 + (-1324)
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
        -- 0x00010344 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1033c] = 3

EsoDoom.AotBlocks[0x10348] = function(S)
        -- 0x00010348 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10348] = 1

EsoDoom.AotBlocks[0x1034c] = function(S)
        -- 0x0001034c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010350 BEQ
        if S.R15 == S.R0 then S.pc = 0x10368 else S.pc = 0x10354 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1034c] = 2

EsoDoom.AotBlocks[0x10354] = function(S)
        -- 0x00010354 ADDI
        S.R11 = BitAnd((S.R3 + (816)), 0xFFFFFFFF)
        -- 0x00010358 AUIPC
        S.R10 = 0x484358
        -- 0x0001035c ADDI
        S.R10 = BitAnd((S.R10 + (-1652)), 0xFFFFFFFF)
        -- 0x00010360 AUIPC
        S.R6 = 0x10360
        -- 0x00010364 JALR
        do local t = S.R0 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10354] = 5

EsoDoom.AotBlocks[0x1035c] = function(S)
        -- 0x0001035c ADDI
        S.R10 = BitAnd((S.R10 + (-1652)), 0xFFFFFFFF)
        -- 0x00010360 AUIPC
        S.R6 = 0x10360
        -- 0x00010364 JALR
        do local t = S.R0 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1035c] = 3

EsoDoom.AotBlocks[0x10360] = function(S)
        -- 0x00010360 AUIPC
        S.R6 = 0x10360
        -- 0x00010364 JALR
        do local t = S.R0 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10360] = 2

EsoDoom.AotBlocks[0x10368] = function(S)
        -- 0x00010368 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10368] = 1

EsoDoom.AotBlocks[0x1036c] = function(S)
        -- 0x0001036c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00010370 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00010374 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00010378 LW
        S.R12 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x0001037c LW
        S.R13 = S.mem[(S.R3 + (-1240))] or 0
        -- 0x00010380 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00010384 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00010388 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0001038c LW
        S.R17 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00010390 LW
        S.R16 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x00010394 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00010398 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0001039c LW
        S.R10 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x000103a0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000103a4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000103a8 LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x000103ac SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x000103b0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000103b4 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x000103b8 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000103bc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000103c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000103c4 SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x000103c8 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x000103cc JAL
        S.R1 = 0x103d0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1036c] = 25

EsoDoom.AotBlocks[0x10370] = function(S)
        -- 0x00010370 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00010374 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00010378 LW
        S.R12 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x0001037c LW
        S.R13 = S.mem[(S.R3 + (-1240))] or 0
        -- 0x00010380 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00010384 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00010388 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0001038c LW
        S.R17 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00010390 LW
        S.R16 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x00010394 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00010398 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0001039c LW
        S.R10 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x000103a0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000103a4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000103a8 LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x000103ac SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x000103b0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000103b4 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x000103b8 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000103bc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000103c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000103c4 SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x000103c8 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x000103cc JAL
        S.R1 = 0x103d0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x10370] = 24

EsoDoom.AotBlocks[0x10374] = function(S)
        -- 0x00010374 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00010378 LW
        S.R12 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x0001037c LW
        S.R13 = S.mem[(S.R3 + (-1240))] or 0
        -- 0x00010380 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00010384 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00010388 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0001038c LW
        S.R17 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00010390 LW
        S.R16 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x00010394 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00010398 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0001039c LW
        S.R10 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x000103a0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000103a4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000103a8 LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x000103ac SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x000103b0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000103b4 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x000103b8 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000103bc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000103c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000103c4 SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x000103c8 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x000103cc JAL
        S.R1 = 0x103d0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x10374] = 23

EsoDoom.AotBlocks[0x10378] = function(S)
        -- 0x00010378 LW
        S.R12 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x0001037c LW
        S.R13 = S.mem[(S.R3 + (-1240))] or 0
        -- 0x00010380 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00010384 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00010388 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0001038c LW
        S.R17 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00010390 LW
        S.R16 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x00010394 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00010398 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0001039c LW
        S.R10 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x000103a0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000103a4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000103a8 LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x000103ac SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x000103b0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000103b4 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x000103b8 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000103bc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000103c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000103c4 SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x000103c8 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x000103cc JAL
        S.R1 = 0x103d0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x10378] = 22

EsoDoom.AotBlocks[0x1037c] = function(S)
        -- 0x0001037c LW
        S.R13 = S.mem[(S.R3 + (-1240))] or 0
        -- 0x00010380 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00010384 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00010388 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0001038c LW
        S.R17 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00010390 LW
        S.R16 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x00010394 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00010398 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0001039c LW
        S.R10 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x000103a0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000103a4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000103a8 LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x000103ac SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x000103b0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000103b4 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x000103b8 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000103bc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000103c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000103c4 SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x000103c8 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x000103cc JAL
        S.R1 = 0x103d0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1037c] = 21

EsoDoom.AotBlocks[0x10384] = function(S)
        -- 0x00010384 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00010388 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x0001038c LW
        S.R17 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00010390 LW
        S.R16 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x00010394 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00010398 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0001039c LW
        S.R10 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x000103a0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000103a4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000103a8 LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x000103ac SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x000103b0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000103b4 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x000103b8 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000103bc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000103c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000103c4 SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x000103c8 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x000103cc JAL
        S.R1 = 0x103d0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x10384] = 19

EsoDoom.AotBlocks[0x1038c] = function(S)
        -- 0x0001038c LW
        S.R17 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00010390 LW
        S.R16 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x00010394 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00010398 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0001039c LW
        S.R10 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x000103a0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000103a4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000103a8 LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x000103ac SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x000103b0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000103b4 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x000103b8 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000103bc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000103c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000103c4 SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x000103c8 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x000103cc JAL
        S.R1 = 0x103d0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1038c] = 17

EsoDoom.AotBlocks[0x10394] = function(S)
        -- 0x00010394 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00010398 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x0001039c LW
        S.R10 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x000103a0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000103a4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000103a8 LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x000103ac SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x000103b0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000103b4 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x000103b8 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000103bc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000103c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000103c4 SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x000103c8 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x000103cc JAL
        S.R1 = 0x103d0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x10394] = 15

EsoDoom.AotBlocks[0x1039c] = function(S)
        -- 0x0001039c LW
        S.R10 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x000103a0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000103a4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000103a8 LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x000103ac SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x000103b0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000103b4 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x000103b8 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000103bc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000103c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000103c4 SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x000103c8 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x000103cc JAL
        S.R1 = 0x103d0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1039c] = 13

EsoDoom.AotBlocks[0x103ac] = function(S)
        -- 0x000103ac SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x000103b0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x000103b4 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x000103b8 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000103bc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000103c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000103c4 SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x000103c8 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x000103cc JAL
        S.R1 = 0x103d0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x103ac] = 9

EsoDoom.AotBlocks[0x103c0] = function(S)
        -- 0x000103c0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000103c4 SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x000103c8 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x000103cc JAL
        S.R1 = 0x103d0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x103c0] = 4

EsoDoom.AotBlocks[0x103cc] = function(S)
        -- 0x000103cc JAL
        S.R1 = 0x103d0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x103cc] = 1

EsoDoom.AotBlocks[0x103d0] = function(S)
        -- 0x000103d0 LW
        S.R15 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x000103d4 LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x000103d8 SW
        S.mem[(S.R3 + (-1236))] = S.R10
        -- 0x000103dc SLLI
        S.R10 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000103e0 JAL
        S.R1 = 0x103e4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x103d0] = 5

EsoDoom.AotBlocks[0x103d8] = function(S)
        -- 0x000103d8 SW
        S.mem[(S.R3 + (-1236))] = S.R10
        -- 0x000103dc SLLI
        S.R10 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000103e0 JAL
        S.R1 = 0x103e4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x103d8] = 3

EsoDoom.AotBlocks[0x103e0] = function(S)
        -- 0x000103e0 JAL
        S.R1 = 0x103e4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x103e0] = 1

EsoDoom.AotBlocks[0x103e4] = function(S)
        -- 0x000103e4 LW
        S.R15 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x000103e8 LW
        S.R12 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x000103ec SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x000103f0 LW
        S.R11 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x000103f4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x000103f8 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000103fc ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00010400 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x00010404 SUB
        S.R14 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00010408 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x0001040c SUB
        S.R13 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x00010410 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00010414 SW
        S.mem[(S.R3 + (-1224))] = S.R14
        -- 0x00010418 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001041c SW
        S.mem[(S.R3 + (-1240))] = S.R10
        -- 0x00010420 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00010424 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00010428 SW
        S.mem[(S.R3 + (-1220))] = S.R13
        -- 0x0001042c SW
        S.mem[(S.R3 + (-1228))] = S.R15
        -- 0x00010430 SW
        S.mem[(S.R3 + (-1232))] = S.R10
        -- 0x00010434 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00010438 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001043c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00010440 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010444 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00010448 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x103e4] = 26

EsoDoom.AotBlocks[0x103e8] = function(S)
        -- 0x000103e8 LW
        S.R12 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x000103ec SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x000103f0 LW
        S.R11 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x000103f4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x000103f8 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000103fc ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00010400 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x00010404 SUB
        S.R14 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00010408 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x0001040c SUB
        S.R13 = BitAnd((S.R11 - S.R13), 0xFFFFFFFF)
        -- 0x00010410 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00010414 SW
        S.mem[(S.R3 + (-1224))] = S.R14
        -- 0x00010418 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001041c SW
        S.mem[(S.R3 + (-1240))] = S.R10
        -- 0x00010420 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00010424 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00010428 SW
        S.mem[(S.R3 + (-1220))] = S.R13
        -- 0x0001042c SW
        S.mem[(S.R3 + (-1228))] = S.R15
        -- 0x00010430 SW
        S.mem[(S.R3 + (-1232))] = S.R10
        -- 0x00010434 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00010438 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001043c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00010440 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010444 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00010448 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x103e8] = 25

EsoDoom.AotBlocks[0x10410] = function(S)
        -- 0x00010410 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00010414 SW
        S.mem[(S.R3 + (-1224))] = S.R14
        -- 0x00010418 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001041c SW
        S.mem[(S.R3 + (-1240))] = S.R10
        -- 0x00010420 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00010424 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00010428 SW
        S.mem[(S.R3 + (-1220))] = S.R13
        -- 0x0001042c SW
        S.mem[(S.R3 + (-1228))] = S.R15
        -- 0x00010430 SW
        S.mem[(S.R3 + (-1232))] = S.R10
        -- 0x00010434 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00010438 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001043c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00010440 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010444 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00010448 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10410] = 15

EsoDoom.AotBlocks[0x10414] = function(S)
        -- 0x00010414 SW
        S.mem[(S.R3 + (-1224))] = S.R14
        -- 0x00010418 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001041c SW
        S.mem[(S.R3 + (-1240))] = S.R10
        -- 0x00010420 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00010424 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00010428 SW
        S.mem[(S.R3 + (-1220))] = S.R13
        -- 0x0001042c SW
        S.mem[(S.R3 + (-1228))] = S.R15
        -- 0x00010430 SW
        S.mem[(S.R3 + (-1232))] = S.R10
        -- 0x00010434 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00010438 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001043c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00010440 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010444 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00010448 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10414] = 14

EsoDoom.AotBlocks[0x10428] = function(S)
        -- 0x00010428 SW
        S.mem[(S.R3 + (-1220))] = S.R13
        -- 0x0001042c SW
        S.mem[(S.R3 + (-1228))] = S.R15
        -- 0x00010430 SW
        S.mem[(S.R3 + (-1232))] = S.R10
        -- 0x00010434 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00010438 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001043c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00010440 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010444 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00010448 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10428] = 9

EsoDoom.AotBlocks[0x10434] = function(S)
        -- 0x00010434 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00010438 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001043c LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00010440 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010444 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00010448 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10434] = 6

EsoDoom.AotBlocks[0x1044c] = function(S)
        -- 0x0001044c LW
        S.R11 = S.mem[(S.R3 + (-1272))] or 0
        -- 0x00010450 LW
        S.R15 = S.mem[(S.R3 + (-1276))] or 0
        -- 0x00010454 LW
        S.R14 = S.mem[(S.R3 + (-1788))] or 0
        -- 0x00010458 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x0001045c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00010460 SW
        S.mem[(S.R3 + (-1236))] = S.R11
        -- 0x00010464 SW
        S.mem[(S.R3 + (-1240))] = S.R15
        -- 0x00010468 BNE
        if S.R14 ~= S.R0 then S.pc = 0x104b8 else S.pc = 0x1046c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1044c] = 8

EsoDoom.AotBlocks[0x1046c] = function(S)
        -- 0x0001046c LW
        S.R14 = S.mem[(S.R3 + (-1280))] or 0
        -- 0x00010470 LW
        S.R13 = S.mem[(S.R3 + (-1284))] or 0
        -- 0x00010474 LW
        S.R10 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x00010478 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001047c ADD
        S.R16 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00010480 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00010484 SW
        S.mem[(S.R3 + (-1232))] = S.R15
        -- 0x00010488 SW
        S.mem[(S.R3 + (-1224))] = S.R13
        -- 0x0001048c SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x00010490 SW
        S.mem[(S.R3 + (-1228))] = S.R16
        -- 0x00010494 JAL
        S.R1 = 0x10498
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x1046c] = 11

EsoDoom.AotBlocks[0x10474] = function(S)
        -- 0x00010474 LW
        S.R10 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x00010478 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0001047c ADD
        S.R16 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00010480 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00010484 SW
        S.mem[(S.R3 + (-1232))] = S.R15
        -- 0x00010488 SW
        S.mem[(S.R3 + (-1224))] = S.R13
        -- 0x0001048c SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x00010490 SW
        S.mem[(S.R3 + (-1228))] = S.R16
        -- 0x00010494 JAL
        S.R1 = 0x10498
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x10474] = 9

EsoDoom.AotBlocks[0x10498] = function(S)
        -- 0x00010498 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001049c LUI
        S.R10 = 0x10000
        -- 0x000104a0 SW
        S.mem[(S.R3 + (-1784))] = S.R11
        -- 0x000104a4 JAL
        S.R1 = 0x104a8
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x10498] = 4

EsoDoom.AotBlocks[0x104a8] = function(S)
        -- 0x000104a8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000104ac SW
        S.mem[(S.R3 + (-1296))] = S.R10
        -- 0x000104b0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000104b4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x104a8] = 4

EsoDoom.AotBlocks[0x104b8] = function(S)
        -- 0x000104b8 LW
        S.R14 = S.mem[(S.R3 + (-1300))] or 0
        -- 0x000104bc SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x000104c0 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x000104c4 LW
        S.R13 = S.mem[(S.R14 + (0))] or 0
        -- 0x000104c8 ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x000104cc ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x000104d0 LW
        S.R14 = S.mem[(S.R13 + (12))] or 0
        -- 0x000104d4 LW
        S.R13 = S.mem[(S.R13 + (16))] or 0
        -- 0x000104d8 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x000104dc SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 1), 0xFFFFFFFF)
        -- 0x000104e0 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x000104e4 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x000104e8 JAL
        S.pc = 0x10474
        return
end
EsoDoom.AotBlockInsnCounts[0x104b8] = 13

EsoDoom.AotBlocks[0x104ec] = function(S)
        -- 0x000104ec LW
        S.R16 = S.mem[(S.R3 + (-1304))] or 0
        -- 0x000104f0 LUI
        S.R15 = 0x66666000
        -- 0x000104f4 ADDI
        S.R15 = BitAnd((S.R15 + (1639)), 0xFFFFFFFF)
        -- 0x000104f8 ADDI
        S.R11 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x000104fc MULH
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00010500 LW
        S.R6 = S.mem[(S.R3 + (-1240))] or 0
        -- 0x00010504 LW
        S.R28 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x00010508 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x0001050c LW
        S.R30 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00010510 LW
        S.R29 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x00010514 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00010518 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0001051c SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00010520 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00010524 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00010528 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001052c ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x00010530 ADD
        S.R15 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x00010534 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00010538 SLLI
        S.R16 = BitAnd((S.R16 * 8), 0xFFFFFFFF)
        -- 0x0001053c SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00010540 ADDI
        S.R12 = BitAnd((S.R3 + (892)), 0xFFFFFFFF)
        -- 0x00010544 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00010548 ADD
        S.R13 = BitAnd((S.R12 + S.R16), 0xFFFFFFFF)
        -- 0x0001054c SUB
        S.R11 = BitAnd((S.R11 - S.R10), 0xFFFFFFFF)
        -- 0x00010550 ADD
        S.R14 = BitAnd((S.R14 + S.R30), 0xFFFFFFFF)
        -- 0x00010554 ADD
        S.R15 = BitAnd((S.R15 + S.R29), 0xFFFFFFFF)
        -- 0x00010558 SW
        S.mem[(S.R3 + (-1304))] = S.R11
        -- 0x0001055c SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x00010560 SW
        S.mem[(S.R13 + (4))] = S.R15
        -- 0x00010564 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x104ec] = 31

EsoDoom.AotBlocks[0x104f4] = function(S)
        -- 0x000104f4 ADDI
        S.R15 = BitAnd((S.R15 + (1639)), 0xFFFFFFFF)
        -- 0x000104f8 ADDI
        S.R11 = BitAnd((S.R16 + (1)), 0xFFFFFFFF)
        -- 0x000104fc MULH
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00010500 LW
        S.R6 = S.mem[(S.R3 + (-1240))] or 0
        -- 0x00010504 LW
        S.R28 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x00010508 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x0001050c LW
        S.R30 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00010510 LW
        S.R29 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x00010514 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00010518 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x0001051c SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00010520 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00010524 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00010528 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x0001052c ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x00010530 ADD
        S.R15 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x00010534 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00010538 SLLI
        S.R16 = BitAnd((S.R16 * 8), 0xFFFFFFFF)
        -- 0x0001053c SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00010540 ADDI
        S.R12 = BitAnd((S.R3 + (892)), 0xFFFFFFFF)
        -- 0x00010544 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00010548 ADD
        S.R13 = BitAnd((S.R12 + S.R16), 0xFFFFFFFF)
        -- 0x0001054c SUB
        S.R11 = BitAnd((S.R11 - S.R10), 0xFFFFFFFF)
        -- 0x00010550 ADD
        S.R14 = BitAnd((S.R14 + S.R30), 0xFFFFFFFF)
        -- 0x00010554 ADD
        S.R15 = BitAnd((S.R15 + S.R29), 0xFFFFFFFF)
        -- 0x00010558 SW
        S.mem[(S.R3 + (-1304))] = S.R11
        -- 0x0001055c SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x00010560 SW
        S.mem[(S.R13 + (4))] = S.R15
        -- 0x00010564 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x104f4] = 29

EsoDoom.AotBlocks[0x10568] = function(S)
        -- 0x00010568 LUI
        S.R13 = 0x80000000
        -- 0x0001056c LW
        S.R16 = S.mem[(S.R3 + (-172))] or 0
        -- 0x00010570 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00010574 ADDI
        S.R12 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00010578 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0001057c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00010580 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00010584 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00010588 SW
        S.mem[(S.R2 + (0))] = S.R18
        -- 0x0001058c SW
        S.mem[(S.R3 + (-1248))] = S.R13
        -- 0x00010590 SW
        S.mem[(S.R3 + (-1244))] = S.R13
        -- 0x00010594 SW
        S.mem[(S.R3 + (-1256))] = S.R12
        -- 0x00010598 SW
        S.mem[(S.R3 + (-1252))] = S.R12
        -- 0x0001059c BGE
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x106d4 else S.pc = 0x105a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x10568] = 14

EsoDoom.AotBlocks[0x105a0] = function(S)
        -- 0x000105a0 LW
        S.R15 = S.mem[(S.R3 + (-176))] or 0
        -- 0x000105a4 SLLI
        S.R16 = BitAnd((S.R16 * 8), 0xFFFFFFFF)
        -- 0x000105a8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000105ac ADD
        S.R16 = BitAnd((S.R16 + S.R15), 0xFFFFFFFF)
        -- 0x000105b0 ADDI
        S.R10 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x000105b4 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000105b8 ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000105bc ADDI
        S.R28 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000105c0 ADDI
        S.R17 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000105c4 JAL
        S.pc = 0x105dc
        return
end
EsoDoom.AotBlockInsnCounts[0x105a0] = 10

EsoDoom.AotBlocks[0x105c8] = function(S)
        -- 0x000105c8 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x105d4 else S.pc = 0x105cc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x105c8] = 1

EsoDoom.AotBlocks[0x105cc] = function(S)
        -- 0x000105cc ADDI
        S.R12 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000105d0 ADDI
        S.R29 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000105d4 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000105d8 BEQ
        if S.R16 == S.R15 then S.pc = 0x10608 else S.pc = 0x105dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x105cc] = 4

EsoDoom.AotBlocks[0x105d4] = function(S)
        -- 0x000105d4 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000105d8 BEQ
        if S.R16 == S.R15 then S.pc = 0x10608 else S.pc = 0x105dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x105d4] = 2

EsoDoom.AotBlocks[0x105dc] = function(S)
        -- 0x000105dc LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000105e0 BLT
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x10690 else S.pc = 0x105e4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x105dc] = 2

EsoDoom.AotBlocks[0x105e4] = function(S)
        -- 0x000105e4 BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x105f0 else S.pc = 0x105e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x105e4] = 1

EsoDoom.AotBlocks[0x105e8] = function(S)
        -- 0x000105e8 ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000105ec ADDI
        S.R28 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000105f0 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x000105f4 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x105c8 else S.pc = 0x105f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x105e8] = 4

EsoDoom.AotBlocks[0x105f0] = function(S)
        -- 0x000105f0 LW
        S.R14 = S.mem[(S.R15 + (4))] or 0
        -- 0x000105f4 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x105c8 else S.pc = 0x105f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x105f0] = 2

EsoDoom.AotBlocks[0x105f8] = function(S)
        -- 0x000105f8 ADDI
        S.R15 = BitAnd((S.R15 + (8)), 0xFFFFFFFF)
        -- 0x000105fc ADDI
        S.R13 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00010600 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010604 BNE
        if S.R16 ~= S.R15 then S.pc = 0x105dc else S.pc = 0x10608 end
        return
end
EsoDoom.AotBlockInsnCounts[0x105f8] = 4

EsoDoom.AotBlocks[0x10600] = function(S)
        -- 0x00010600 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010604 BNE
        if S.R16 ~= S.R15 then S.pc = 0x105dc else S.pc = 0x10608 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10600] = 2

EsoDoom.AotBlocks[0x10608] = function(S)
        -- 0x00010608 BEQ
        if S.R29 == S.R0 then S.pc = 0x1069c else S.pc = 0x1060c end
        return
end
EsoDoom.AotBlockInsnCounts[0x10608] = 1

EsoDoom.AotBlocks[0x1060c] = function(S)
        -- 0x0001060c SW
        S.mem[(S.R3 + (-1256))] = S.R12
        -- 0x00010610 BEQ
        if S.R6 == S.R0 then S.pc = 0x106a8 else S.pc = 0x10614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1060c] = 2

EsoDoom.AotBlocks[0x10610] = function(S)
        -- 0x00010610 BEQ
        if S.R6 == S.R0 then S.pc = 0x106a8 else S.pc = 0x10614 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10610] = 1

EsoDoom.AotBlocks[0x10614] = function(S)
        -- 0x00010614 SW
        S.mem[(S.R3 + (-1248))] = S.R13
        -- 0x00010618 BEQ
        if S.R28 == S.R0 then S.pc = 0x106b4 else S.pc = 0x1061c end
        return
end
EsoDoom.AotBlockInsnCounts[0x10614] = 2

EsoDoom.AotBlocks[0x1061c] = function(S)
        -- 0x0001061c SW
        S.mem[(S.R3 + (-1252))] = S.R11
        -- 0x00010620 SUB
        S.R12 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x00010624 BEQ
        if S.R17 == S.R0 then S.pc = 0x106c4 else S.pc = 0x10628 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1061c] = 3

EsoDoom.AotBlocks[0x10628] = function(S)
        -- 0x00010628 SW
        S.mem[(S.R3 + (-1244))] = S.R10
        -- 0x0001062c SUB
        S.R11 = BitAnd((S.R11 - S.R10), 0xFFFFFFFF)
        -- 0x00010630 LW
        S.R10 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x00010634 SW
        S.mem[(S.R3 + (-1260))] = S.R12
        -- 0x00010638 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0001063c JAL
        S.R1 = 0x10640
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x10628] = 6

EsoDoom.AotBlocks[0x10630] = function(S)
        -- 0x00010630 LW
        S.R10 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x00010634 SW
        S.mem[(S.R3 + (-1260))] = S.R12
        -- 0x00010638 SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x0001063c JAL
        S.R1 = 0x10640
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x10630] = 4

EsoDoom.AotBlocks[0x10640] = function(S)
        -- 0x00010640 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00010644 LW
        S.R10 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x00010648 LW
        S.R11 = S.mem[(S.R3 + (-1260))] or 0
        -- 0x0001064c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00010650 JAL
        S.R1 = 0x10654
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x10640] = 5

EsoDoom.AotBlocks[0x10654] = function(S)
        -- 0x00010654 ADDI
        S.R15 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00010658 BGE
        do local a = S.R10; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x10660 else S.pc = 0x1065c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x10654] = 2

EsoDoom.AotBlocks[0x1065c] = function(S)
        -- 0x0001065c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00010660 LW
        S.R10 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x00010664 LUI
        S.R11 = 0x200000
        -- 0x00010668 SW
        S.mem[(S.R3 + (-1264))] = S.R15
        -- 0x0001066c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00010670 JAL
        S.R1 = 0x10674
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x1065c] = 6

EsoDoom.AotBlocks[0x10660] = function(S)
        -- 0x00010660 LW
        S.R10 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x00010664 LUI
        S.R11 = 0x200000
        -- 0x00010668 SW
        S.mem[(S.R3 + (-1264))] = S.R15
        -- 0x0001066c SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00010670 JAL
        S.R1 = 0x10674
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x10660] = 5

EsoDoom.AotBlocks[0x10674] = function(S)
        -- 0x00010674 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00010678 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001067c SW
        S.mem[(S.R3 + (-1268))] = S.R10
        -- 0x00010680 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00010684 LW
        S.R18 = S.mem[(S.R2 + (0))] or 0
        -- 0x00010688 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001068c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10674] = 7

EsoDoom.AotBlocks[0x10690] = function(S)
        -- 0x00010690 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00010694 ADDI
        S.R17 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010698 JAL
        S.pc = 0x105f0
        return
end
EsoDoom.AotBlockInsnCounts[0x10690] = 3

EsoDoom.AotBlocks[0x1069c] = function(S)
        -- 0x0001069c LUI
        S.R12 = 0x80000000
        -- 0x000106a0 ADDI
        S.R12 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x000106a4 BNE
        if S.R6 ~= S.R0 then S.pc = 0x10614 else S.pc = 0x106a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1069c] = 3

EsoDoom.AotBlocks[0x106a8] = function(S)
        -- 0x000106a8 LUI
        S.R13 = 0x80000000
        -- 0x000106ac ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000106b0 BNE
        if S.R28 ~= S.R0 then S.pc = 0x1061c else S.pc = 0x106b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x106a8] = 3

EsoDoom.AotBlocks[0x106b4] = function(S)
        -- 0x000106b4 LUI
        S.R11 = 0x80000000
        -- 0x000106b8 ADDI
        S.R11 = BitAnd((S.R11 + (1)), 0xFFFFFFFF)
        -- 0x000106bc SUB
        S.R12 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x000106c0 BNE
        if S.R17 ~= S.R0 then S.pc = 0x10628 else S.pc = 0x106c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x106b4] = 4

EsoDoom.AotBlocks[0x106c4] = function(S)
        -- 0x000106c4 LUI
        S.R15 = 0x80000000
        -- 0x000106c8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000106cc ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000106d0 JAL
        S.pc = 0x10630
        return
end
EsoDoom.AotBlockInsnCounts[0x106c4] = 4

EsoDoom.AotBlocks[0x106d4] = function(S)
        -- 0x000106d4 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000106d8 ADDI
        S.R11 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000106dc JAL
        S.pc = 0x10630
        return
end
EsoDoom.AotBlockInsnCounts[0x106d4] = 3

EsoDoom.AotBlocks[0x106e0] = function(S)
        -- 0x000106e0 ADDI
        S.R15 = BitAnd((S.R3 + (-1208)), 0xFFFFFFFF)
        -- 0x000106e4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000106e8 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x000106ec OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x000106f0 BEQ
        if S.R13 == S.R0 then S.pc = 0x10704 else S.pc = 0x106f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x106e0] = 5

EsoDoom.AotBlocks[0x106f4] = function(S)
        -- 0x000106f4 LUI
        S.R13 = 0x80000000
        -- 0x000106f8 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x000106fc SW
        S.mem[(S.R3 + (-1292))] = S.R13
        -- 0x00010700 SW
        S.mem[(S.R3 + (-1788))] = S.R0
        -- 0x00010704 LW
        S.R11 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x00010708 LW
        S.R16 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x0001070c LW
        S.R6 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00010710 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00010714 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00010718 LW
        S.R17 = S.mem[(S.R3 + (-1252))] or 0
        -- 0x0001071c ADD
        S.R14 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x00010720 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00010724 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00010728 SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x0001072c ADD
        S.R16 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00010730 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x00010734 BLT
        do local a = S.R17; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x10780 else S.pc = 0x10738 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x106f4] = 17

EsoDoom.AotBlocks[0x10704] = function(S)
        -- 0x00010704 LW
        S.R11 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x00010708 LW
        S.R16 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x0001070c LW
        S.R6 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00010710 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00010714 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00010718 LW
        S.R17 = S.mem[(S.R3 + (-1252))] or 0
        -- 0x0001071c ADD
        S.R14 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x00010720 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00010724 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00010728 SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x0001072c ADD
        S.R16 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00010730 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x00010734 BLT
        do local a = S.R17; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x10780 else S.pc = 0x10738 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x10704] = 13

EsoDoom.AotBlocks[0x10708] = function(S)
        -- 0x00010708 LW
        S.R16 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x0001070c LW
        S.R6 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00010710 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00010714 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00010718 LW
        S.R17 = S.mem[(S.R3 + (-1252))] or 0
        -- 0x0001071c ADD
        S.R14 = BitAnd((S.R14 + S.R6), 0xFFFFFFFF)
        -- 0x00010720 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00010724 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00010728 SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x0001072c ADD
        S.R16 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00010730 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x00010734 BLT
        do local a = S.R17; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x10780 else S.pc = 0x10738 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x10708] = 12

EsoDoom.AotBlocks[0x10738] = function(S)
        -- 0x00010738 LW
        S.R17 = S.mem[(S.R3 + (-1244))] or 0
        -- 0x0001073c BLT
        do local a = S.R16; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x10780 else S.pc = 0x10740 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x10738] = 2

EsoDoom.AotBlocks[0x10740] = function(S)
        -- 0x00010740 LW
        S.R12 = S.mem[(S.R3 + (-1240))] or 0
        -- 0x00010744 LW
        S.R17 = S.mem[(S.R3 + (-1256))] or 0
        -- 0x00010748 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x0001074c ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00010750 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 1), 0xFFFFFFFF)
        -- 0x00010754 ADD
        S.R16 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00010758 BLT
        do local a = S.R17; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x10764 else S.pc = 0x1075c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x10740] = 7

EsoDoom.AotBlocks[0x1075c] = function(S)
        -- 0x0001075c LW
        S.R17 = S.mem[(S.R3 + (-1248))] or 0
        -- 0x00010760 BGE
        do local a = S.R16; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1076c else S.pc = 0x10764 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1075c] = 2

EsoDoom.AotBlocks[0x10764] = function(S)
        -- 0x00010764 SUB
        S.R15 = BitAnd((S.R17 - S.R13), 0xFFFFFFFF)
        -- 0x00010768 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x0001076c ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00010770 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00010774 SW
        S.mem[(S.R3 + (-1228))] = S.R11
        -- 0x00010778 SW
        S.mem[(S.R3 + (-1232))] = S.R12
        -- 0x0001077c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10764] = 7

EsoDoom.AotBlocks[0x1076c] = function(S)
        -- 0x0001076c ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x00010770 ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00010774 SW
        S.mem[(S.R3 + (-1228))] = S.R11
        -- 0x00010778 SW
        S.mem[(S.R3 + (-1232))] = S.R12
        -- 0x0001077c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1076c] = 5

EsoDoom.AotBlocks[0x10780] = function(S)
        -- 0x00010780 SUB
        S.R14 = BitAnd((S.R17 - S.R13), 0xFFFFFFFF)
        -- 0x00010784 SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x00010788 JAL
        S.pc = 0x10740
        return
end
EsoDoom.AotBlockInsnCounts[0x10780] = 3

EsoDoom.AotBlocks[0x1078c] = function(S)
        -- 0x0001078c ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00010790 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00010794 LW
        S.R10 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x00010798 LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x0001079c LUI
        S.R14 = 0x80000000
        -- 0x000107a0 LUI
        S.R13 = 0x10000
        -- 0x000107a4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000107a8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000107ac SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x000107b0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000107b4 ADDI
        S.R15 = BitAnd((S.R3 + (-1208)), 0xFFFFFFFF)
        -- 0x000107b8 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x000107bc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000107c0 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000107c4 SW
        S.mem[(S.R3 + (-1212))] = S.R13
        -- 0x000107c8 SW
        S.mem[(S.R3 + (-1292))] = S.R14
        -- 0x000107cc SW
        S.mem[(S.R3 + (-1216))] = S.R13
        -- 0x000107d0 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x000107d4 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x000107d8 SW
        S.mem[(S.R3 + (-1176))] = S.R18
        -- 0x000107dc SW
        S.mem[(S.R3 + (-1200))] = S.R0
        -- 0x000107e0 SW
        S.mem[(S.R3 + (-1196))] = S.R0
        -- 0x000107e4 JAL
        S.R1 = 0x107e8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1078c] = 23

EsoDoom.AotBlocks[0x107ac] = function(S)
        -- 0x000107ac SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x000107b0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000107b4 ADDI
        S.R15 = BitAnd((S.R3 + (-1208)), 0xFFFFFFFF)
        -- 0x000107b8 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x000107bc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x000107c0 ADDI
        S.R18 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000107c4 SW
        S.mem[(S.R3 + (-1212))] = S.R13
        -- 0x000107c8 SW
        S.mem[(S.R3 + (-1292))] = S.R14
        -- 0x000107cc SW
        S.mem[(S.R3 + (-1216))] = S.R13
        -- 0x000107d0 SW
        S.mem[(S.R15 + (4))] = S.R0
        -- 0x000107d4 SW
        S.mem[(S.R15 + (0))] = S.R0
        -- 0x000107d8 SW
        S.mem[(S.R3 + (-1176))] = S.R18
        -- 0x000107dc SW
        S.mem[(S.R3 + (-1200))] = S.R0
        -- 0x000107e0 SW
        S.mem[(S.R3 + (-1196))] = S.R0
        -- 0x000107e4 JAL
        S.R1 = 0x107e8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x107ac] = 15

EsoDoom.AotBlocks[0x107d8] = function(S)
        -- 0x000107d8 SW
        S.mem[(S.R3 + (-1176))] = S.R18
        -- 0x000107dc SW
        S.mem[(S.R3 + (-1200))] = S.R0
        -- 0x000107e0 SW
        S.mem[(S.R3 + (-1196))] = S.R0
        -- 0x000107e4 JAL
        S.R1 = 0x107e8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x107d8] = 4

EsoDoom.AotBlocks[0x107e8] = function(S)
        -- 0x000107e8 LW
        S.R15 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x000107ec LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x000107f0 SW
        S.mem[(S.R3 + (-1236))] = S.R10
        -- 0x000107f4 SLLI
        S.R10 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x000107f8 JAL
        S.R1 = 0x107fc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x107e8] = 5

EsoDoom.AotBlocks[0x107fc] = function(S)
        -- 0x000107fc LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00010800 LUI
        S.R15 = 0x498000
        -- 0x00010804 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00010808 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0001080c ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00010810 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00010814 SW
        S.mem[(S.R3 + (-1240))] = S.R10
        -- 0x00010818 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001081c BEQ
        if S.R14 == S.R0 then S.pc = 0x108b4 else S.pc = 0x10820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x107fc] = 9

EsoDoom.AotBlocks[0x10800] = function(S)
        -- 0x00010800 LUI
        S.R15 = 0x498000
        -- 0x00010804 ADDI
        S.R15 = BitAnd((S.R15 + (980)), 0xFFFFFFFF)
        -- 0x00010808 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0001080c ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00010810 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00010814 SW
        S.mem[(S.R3 + (-1240))] = S.R10
        -- 0x00010818 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001081c BEQ
        if S.R14 == S.R0 then S.pc = 0x108b4 else S.pc = 0x10820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10800] = 8

EsoDoom.AotBlocks[0x10808] = function(S)
        -- 0x00010808 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0001080c ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00010810 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00010814 SW
        S.mem[(S.R3 + (-1240))] = S.R10
        -- 0x00010818 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001081c BEQ
        if S.R14 == S.R0 then S.pc = 0x108b4 else S.pc = 0x10820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10808] = 6

EsoDoom.AotBlocks[0x10820] = function(S)
        -- 0x00010820 SLLI
        S.R15 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00010824 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00010828 LUI
        S.R14 = 0x498000
        -- 0x0001082c ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x00010830 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00010834 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00010838 SW
        S.mem[(S.R3 + (-1300))] = S.R15
        -- 0x0001083c LW
        S.R9 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x00010840 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00010844 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x00010848 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x0001084c LW
        S.R12 = S.mem[(S.R13 + (12))] or 0
        -- 0x00010850 LW
        S.R13 = S.mem[(S.R13 + (16))] or 0
        -- 0x00010854 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00010858 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0001085c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x00010860 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00010864 SUB
        S.R14 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00010868 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0001086c SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x00010870 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x00010874 JAL
        S.R1 = 0x10878
        S.pc = 0x106e0
        return
end
EsoDoom.AotBlockInsnCounts[0x10820] = 22

EsoDoom.AotBlocks[0x1083c] = function(S)
        -- 0x0001083c LW
        S.R9 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x00010840 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x00010844 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x00010848 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x0001084c LW
        S.R12 = S.mem[(S.R13 + (12))] or 0
        -- 0x00010850 LW
        S.R13 = S.mem[(S.R13 + (16))] or 0
        -- 0x00010854 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00010858 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x0001085c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x00010860 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x00010864 SUB
        S.R14 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00010868 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x0001086c SW
        S.mem[(S.R3 + (-1220))] = S.R14
        -- 0x00010870 SW
        S.mem[(S.R3 + (-1224))] = S.R15
        -- 0x00010874 JAL
        S.R1 = 0x10878
        S.pc = 0x106e0
        return
end
EsoDoom.AotBlockInsnCounts[0x1083c] = 15

EsoDoom.AotBlocks[0x10878] = function(S)
        -- 0x00010878 LW
        S.R16 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x0001087c LW
        S.R12 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x00010880 SW
        S.mem[(S.R3 + (-1276))] = S.R8
        -- 0x00010884 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00010888 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0001088c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00010890 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00010894 SW
        S.mem[(S.R3 + (-1272))] = S.R9
        -- 0x00010898 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001089c LUI
        S.R10 = 0x484000
        -- 0x000108a0 SW
        S.mem[(S.R3 + (-1280))] = S.R16
        -- 0x000108a4 SW
        S.mem[(S.R3 + (-1284))] = S.R12
        -- 0x000108a8 ADDI
        S.R10 = BitAnd((S.R10 + (36)), 0xFFFFFFFF)
        -- 0x000108ac ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000108b0 JAL
        S.pc = 0x42364
        return
end
EsoDoom.AotBlockInsnCounts[0x10878] = 15

EsoDoom.AotBlocks[0x108b4] = function(S)
        -- 0x000108b4 LUI
        S.R14 = 0x498000
        -- 0x000108b8 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x000108bc ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x000108c0 SW
        S.mem[(S.R3 + (-1300))] = S.R14
        -- 0x000108c4 BNE
        if S.R12 ~= S.R0 then S.pc = 0x10900 else S.pc = 0x108c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x108b4] = 5

EsoDoom.AotBlocks[0x108c8] = function(S)
        -- 0x000108c8 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x000108cc BNE
        if S.R12 ~= S.R0 then S.pc = 0x108e8 else S.pc = 0x108d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x108c8] = 2

EsoDoom.AotBlocks[0x108d0] = function(S)
        -- 0x000108d0 LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x000108d4 BNE
        if S.R12 ~= S.R0 then S.pc = 0x10908 else S.pc = 0x108d8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x108d0] = 2

EsoDoom.AotBlocks[0x108d8] = function(S)
        -- 0x000108d8 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x000108dc ADDI
        S.R18 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000108e0 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000108e4 BEQ
        if S.R12 == S.R0 then S.pc = 0x1083c else S.pc = 0x108e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x108d8] = 4

EsoDoom.AotBlocks[0x108e8] = function(S)
        -- 0x000108e8 SLLI
        S.R15 = BitAnd((S.R18 * 8), 0xFFFFFFFF)
        -- 0x000108ec ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x000108f0 SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000108f4 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000108f8 SW
        S.mem[(S.R3 + (-1300))] = S.R15
        -- 0x000108fc JAL
        S.pc = 0x1083c
        return
end
EsoDoom.AotBlockInsnCounts[0x108e8] = 6

EsoDoom.AotBlocks[0x10900] = function(S)
        -- 0x00010900 ADDI
        S.R18 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010904 JAL
        S.pc = 0x108e8
        return
end
EsoDoom.AotBlockInsnCounts[0x10900] = 2

EsoDoom.AotBlocks[0x10908] = function(S)
        -- 0x00010908 ADDI
        S.R18 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001090c JAL
        S.pc = 0x108e8
        return
end
EsoDoom.AotBlockInsnCounts[0x10908] = 2

EsoDoom.AotBlocks[0x10910] = function(S)
        -- 0x00010910 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00010914 SW
        S.mem[(S.R3 + (-1184))] = S.R0
        -- 0x00010918 ADDI
        S.R15 = BitAnd((S.R3 + (892)), 0xFFFFFFFF)
        -- 0x0001091c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00010920 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00010924 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00010928 ADDI
        S.R16 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x0001092c ADDI
        S.R11 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x00010930 SW
        S.mem[(S.R3 + (-1180))] = S.R0
        -- 0x00010934 SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00010938 SW
        S.mem[(S.R15 + (8))] = S.R14
        -- 0x0001093c SW
        S.mem[(S.R15 + (16))] = S.R14
        -- 0x00010940 SW
        S.mem[(S.R15 + (24))] = S.R14
        -- 0x00010944 SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x00010948 SW
        S.mem[(S.R15 + (40))] = S.R14
        -- 0x0001094c SW
        S.mem[(S.R15 + (48))] = S.R14
        -- 0x00010950 SW
        S.mem[(S.R15 + (56))] = S.R14
        -- 0x00010954 SW
        S.mem[(S.R15 + (64))] = S.R14
        -- 0x00010958 SW
        S.mem[(S.R15 + (72))] = S.R14
        -- 0x0001095c SW
        S.mem[(S.R3 + (-1188))] = S.R16
        -- 0x00010960 SW
        S.mem[(S.R3 + (-1192))] = S.R11
        -- 0x00010964 SW
        S.mem[(S.R3 + (-1304))] = S.R0
        -- 0x00010968 JAL
        S.R1 = 0x1096c
        S.pc = 0x10568
        return
end
EsoDoom.AotBlockInsnCounts[0x10910] = 23

EsoDoom.AotBlocks[0x1096c] = function(S)
        -- 0x0001096c LW
        S.R10 = S.mem[(S.R3 + (-1264))] or 0
        -- 0x00010970 LUI
        S.R11 = 0xb000
        -- 0x00010974 ADDI
        S.R11 = BitAnd((S.R11 + (819)), 0xFFFFFFFF)
        -- 0x00010978 JAL
        S.R1 = 0x1097c
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x1096c] = 4

EsoDoom.AotBlocks[0x1097c] = function(S)
        -- 0x0001097c LW
        S.R14 = S.mem[(S.R3 + (-1268))] or 0
        -- 0x00010980 SW
        S.mem[(S.R3 + (-1784))] = S.R10
        -- 0x00010984 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x109ac else S.pc = 0x10988 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1097c] = 3

EsoDoom.AotBlocks[0x10988] = function(S)
        -- 0x00010988 LW
        S.R11 = S.mem[(S.R3 + (-1264))] or 0
        -- 0x0001098c SW
        S.mem[(S.R3 + (-1784))] = S.R11
        -- 0x00010990 LUI
        S.R10 = 0x10000
        -- 0x00010994 JAL
        S.R1 = 0x10998
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x10988] = 4

EsoDoom.AotBlocks[0x10990] = function(S)
        -- 0x00010990 LUI
        S.R10 = 0x10000
        -- 0x00010994 JAL
        S.R1 = 0x10998
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x10990] = 2

EsoDoom.AotBlocks[0x10998] = function(S)
        -- 0x00010998 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001099c LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000109a0 SW
        S.mem[(S.R3 + (-1296))] = S.R10
        -- 0x000109a4 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000109a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10998] = 5

EsoDoom.AotBlocks[0x109ac] = function(S)
        -- 0x000109ac ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000109b0 JAL
        S.pc = 0x10990
        return
end
EsoDoom.AotBlockInsnCounts[0x109ac] = 2

EsoDoom.AotBlocks[0x109b4] = function(S)
        -- 0x000109b4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000109b8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x000109bc LUI
        S.R9 = 0x64000
        -- 0x000109c0 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x000109c4 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x000109c8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000109cc ADDI
        S.R9 = BitAnd((S.R9 + (-1792)), 0xFFFFFFFF)
        -- 0x000109d0 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000109d4 ADDI
        S.R18 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x000109d8 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000109dc ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000109e0 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000109e4 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000109e8 JAL
        S.R1 = 0x109ec
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x109b4] = 14

EsoDoom.AotBlocks[0x109d8] = function(S)
        -- 0x000109d8 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000109dc ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000109e0 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000109e4 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000109e8 JAL
        S.R1 = 0x109ec
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x109d8] = 5

EsoDoom.AotBlocks[0x109ec] = function(S)
        -- 0x000109ec ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000109f0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000109f4 JAL
        S.R1 = 0x109f8
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x109ec] = 3

EsoDoom.AotBlocks[0x109f8] = function(S)
        -- 0x000109f8 BNE
        if S.R8 ~= S.R18 then S.pc = 0x109d8 else S.pc = 0x109fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x109f8] = 1

EsoDoom.AotBlocks[0x109fc] = function(S)
        -- 0x000109fc LUI
        S.R10 = 0x484000
        -- 0x00010a00 ADDI
        S.R10 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x00010a04 SW
        S.mem[(S.R3 + (-1176))] = S.R0
        -- 0x00010a08 JAL
        S.R1 = 0x10a0c
        S.pc = 0x42364
        return
end
EsoDoom.AotBlockInsnCounts[0x109fc] = 4

EsoDoom.AotBlocks[0x10a0c] = function(S)
        -- 0x00010a0c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00010a10 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00010a14 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010a18 SW
        S.mem[(S.R3 + (-1792))] = S.R14
        -- 0x00010a1c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00010a20 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00010a24 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00010a28 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10a0c] = 8

EsoDoom.AotBlocks[0x10a2c] = function(S)
        -- 0x00010a2c ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00010a30 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00010a34 LW
        S.R15 = S.mem[(S.R3 + (-1792))] or 0
        -- 0x00010a38 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00010a3c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00010a40 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00010a44 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00010a48 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00010a4c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00010a50 BEQ
        if S.R15 == S.R0 then S.pc = 0x10af4 else S.pc = 0x10a54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10a2c] = 10

EsoDoom.AotBlocks[0x10a48] = function(S)
        -- 0x00010a48 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00010a4c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00010a50 BEQ
        if S.R15 == S.R0 then S.pc = 0x10af4 else S.pc = 0x10a54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10a48] = 3

EsoDoom.AotBlocks[0x10a54] = function(S)
        -- 0x00010a54 ADDI
        S.R18 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00010a58 LUI
        S.R19 = 0x64000
        -- 0x00010a5c LW
        S.R14 = S.mem[(S.R3 + (-1796))] or 0
        -- 0x00010a60 LW
        S.R15 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00010a64 SW
        S.mem[(S.R3 + (-1792))] = S.R0
        -- 0x00010a68 BNE
        if S.R14 ~= S.R15 then S.pc = 0x10a78 else S.pc = 0x10a6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x10a54] = 6

EsoDoom.AotBlocks[0x10a5c] = function(S)
        -- 0x00010a5c LW
        S.R14 = S.mem[(S.R3 + (-1796))] or 0
        -- 0x00010a60 LW
        S.R15 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00010a64 SW
        S.mem[(S.R3 + (-1792))] = S.R0
        -- 0x00010a68 BNE
        if S.R14 ~= S.R15 then S.pc = 0x10a78 else S.pc = 0x10a6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x10a5c] = 4

EsoDoom.AotBlocks[0x10a6c] = function(S)
        -- 0x00010a6c LW
        S.R14 = S.mem[(S.R3 + (-1800))] or 0
        -- 0x00010a70 LW
        S.R15 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00010a74 BEQ
        if S.R14 == S.R15 then S.pc = 0x10a8c else S.pc = 0x10a78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10a6c] = 3

EsoDoom.AotBlocks[0x10a78] = function(S)
        -- 0x00010a78 JAL
        S.R1 = 0x10a7c
        S.pc = 0x10910
        return
end
EsoDoom.AotBlockInsnCounts[0x10a78] = 1

EsoDoom.AotBlocks[0x10a7c] = function(S)
        -- 0x00010a7c LW
        S.R14 = S.mem[(S.R3 + (-728))] or 0
        -- 0x00010a80 LW
        S.R15 = S.mem[(S.R3 + (-724))] or 0
        -- 0x00010a84 SW
        S.mem[(S.R3 + (-1796))] = S.R14
        -- 0x00010a88 SW
        S.mem[(S.R3 + (-1800))] = S.R15
        -- 0x00010a8c JAL
        S.R1 = 0x10a90
        S.pc = 0x1078c
        return
end
EsoDoom.AotBlockInsnCounts[0x10a7c] = 5

EsoDoom.AotBlocks[0x10a8c] = function(S)
        -- 0x00010a8c JAL
        S.R1 = 0x10a90
        S.pc = 0x1078c
        return
end
EsoDoom.AotBlockInsnCounts[0x10a8c] = 1

EsoDoom.AotBlocks[0x10a90] = function(S)
        -- 0x00010a90 ADDI
        S.R19 = BitAnd((S.R19 + (-1792)), 0xFFFFFFFF)
        -- 0x00010a94 ADDI
        S.R9 = BitAnd((S.R3 + (972)), 0xFFFFFFFF)
        -- 0x00010a98 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010a9c ADDI
        S.R20 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00010aa0 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00010aa4 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00010aa8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00010aac ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00010ab0 JAL
        S.R1 = 0x10ab4
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x10a90] = 9

EsoDoom.AotBlocks[0x10aa0] = function(S)
        -- 0x00010aa0 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00010aa4 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00010aa8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00010aac ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00010ab0 JAL
        S.R1 = 0x10ab4
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x10aa0] = 5

EsoDoom.AotBlocks[0x10ab4] = function(S)
        -- 0x00010ab4 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00010ab8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010abc JAL
        S.R1 = 0x10ac0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x10ab4] = 3

EsoDoom.AotBlocks[0x10ac0] = function(S)
        -- 0x00010ac0 SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x00010ac4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00010ac8 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x00010acc BNE
        if S.R8 ~= S.R20 then S.pc = 0x10aa0 else S.pc = 0x10ad0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10ac0] = 4

EsoDoom.AotBlocks[0x10ad0] = function(S)
        -- 0x00010ad0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00010ad4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00010ad8 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00010adc LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00010ae0 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00010ae4 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00010ae8 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00010aec ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00010af0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10ad0] = 9

EsoDoom.AotBlocks[0x10af4] = function(S)
        -- 0x00010af4 LUI
        S.R19 = 0x64000
        -- 0x00010af8 ADDI
        S.R20 = BitAnd((S.R19 + (-1792)), 0xFFFFFFFF)
        -- 0x00010afc ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010b00 ADDI
        S.R18 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00010b04 ADDI
        S.R9 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00010b08 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00010b0c ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00010b10 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00010b14 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00010b18 JAL
        S.R1 = 0x10b1c
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x10af4] = 10

EsoDoom.AotBlocks[0x10b08] = function(S)
        -- 0x00010b08 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00010b0c ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00010b10 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00010b14 ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00010b18 JAL
        S.R1 = 0x10b1c
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x10b08] = 5

EsoDoom.AotBlocks[0x10b1c] = function(S)
        -- 0x00010b1c ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00010b20 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00010b24 JAL
        S.R1 = 0x10b28
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x10b1c] = 3

EsoDoom.AotBlocks[0x10b28] = function(S)
        -- 0x00010b28 BNE
        if S.R8 ~= S.R9 then S.pc = 0x10b08 else S.pc = 0x10b2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x10b28] = 1

EsoDoom.AotBlocks[0x10b2c] = function(S)
        -- 0x00010b2c LUI
        S.R10 = 0x484000
        -- 0x00010b30 ADDI
        S.R10 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x00010b34 SW
        S.mem[(S.R3 + (-1176))] = S.R0
        -- 0x00010b38 JAL
        S.R1 = 0x10b3c
        S.pc = 0x42364
        return
end
EsoDoom.AotBlockInsnCounts[0x10b2c] = 4

EsoDoom.AotBlocks[0x10b3c] = function(S)
        -- 0x00010b3c JAL
        S.pc = 0x10a5c
        return
end
EsoDoom.AotBlockInsnCounts[0x10b3c] = 1

EsoDoom.AotBlocks[0x10b40] = function(S)
        -- 0x00010b40 LW
        S.R13 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x00010b44 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00010b48 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00010b4c LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00010b50 ADDI
        S.R16 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00010b54 BNE
        if S.R13 ~= S.R0 then S.pc = 0x10b70 else S.pc = 0x10b58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10b40] = 6

EsoDoom.AotBlocks[0x10b58] = function(S)
        -- 0x00010b58 BEQ
        if S.R15 == S.R0 then S.pc = 0x10c70 else S.pc = 0x10b5c end
        return
end
EsoDoom.AotBlockInsnCounts[0x10b58] = 1

EsoDoom.AotBlocks[0x10b5c] = function(S)
        -- 0x00010b5c ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010b60 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00010b64 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00010b68 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00010b6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10b5c] = 5

EsoDoom.AotBlocks[0x10b60] = function(S)
        -- 0x00010b60 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00010b64 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00010b68 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00010b6c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10b60] = 4

EsoDoom.AotBlocks[0x10b70] = function(S)
        -- 0x00010b70 BNE
        if S.R15 ~= S.R0 then S.pc = 0x10c24 else S.pc = 0x10b74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10b70] = 1

EsoDoom.AotBlocks[0x10b74] = function(S)
        -- 0x00010b74 LW
        S.R12 = S.mem[(S.R3 + (-1548))] or 0
        -- 0x00010b78 LW
        S.R13 = S.mem[(S.R10 + (4))] or 0
        -- 0x00010b7c BEQ
        if S.R12 == S.R13 then S.pc = 0x10c8c else S.pc = 0x10b80 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10b74] = 3

EsoDoom.AotBlocks[0x10b80] = function(S)
        -- 0x00010b80 LW
        S.R12 = S.mem[(S.R3 + (-1552))] or 0
        -- 0x00010b84 BEQ
        if S.R12 == S.R13 then S.pc = 0x10ce8 else S.pc = 0x10b88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10b80] = 2

EsoDoom.AotBlocks[0x10b88] = function(S)
        -- 0x00010b88 LW
        S.R12 = S.mem[(S.R3 + (-1540))] or 0
        -- 0x00010b8c BEQ
        if S.R12 == S.R13 then S.pc = 0x10d50 else S.pc = 0x10b90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10b88] = 2

EsoDoom.AotBlocks[0x10b90] = function(S)
        -- 0x00010b90 LW
        S.R12 = S.mem[(S.R3 + (-1544))] or 0
        -- 0x00010b94 BEQ
        if S.R12 == S.R13 then S.pc = 0x10d14 else S.pc = 0x10b98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10b90] = 2

EsoDoom.AotBlocks[0x10b98] = function(S)
        -- 0x00010b98 LW
        S.R12 = S.mem[(S.R3 + (-1560))] or 0
        -- 0x00010b9c BEQ
        if S.R12 == S.R13 then S.pc = 0x10da8 else S.pc = 0x10ba0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10b98] = 2

EsoDoom.AotBlocks[0x10ba0] = function(S)
        -- 0x00010ba0 LW
        S.R12 = S.mem[(S.R3 + (-1556))] or 0
        -- 0x00010ba4 BEQ
        if S.R12 == S.R13 then S.pc = 0x10dc8 else S.pc = 0x10ba8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10ba0] = 2

EsoDoom.AotBlocks[0x10ba8] = function(S)
        -- 0x00010ba8 LW
        S.R12 = S.mem[(S.R3 + (-1564))] or 0
        -- 0x00010bac BEQ
        if S.R12 == S.R13 then S.pc = 0x10e40 else S.pc = 0x10bb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10ba8] = 2

EsoDoom.AotBlocks[0x10bb0] = function(S)
        -- 0x00010bb0 LW
        S.R14 = S.mem[(S.R3 + (-1568))] or 0
        -- 0x00010bb4 BEQ
        if S.R14 == S.R13 then S.pc = 0x10de8 else S.pc = 0x10bb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10bb0] = 2

EsoDoom.AotBlocks[0x10bb8] = function(S)
        -- 0x00010bb8 LW
        S.R14 = S.mem[(S.R3 + (-1572))] or 0
        -- 0x00010bbc BEQ
        if S.R14 == S.R13 then S.pc = 0x10ebc else S.pc = 0x10bc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10bb8] = 2

EsoDoom.AotBlocks[0x10bc0] = function(S)
        -- 0x00010bc0 LW
        S.R14 = S.mem[(S.R3 + (-1576))] or 0
        -- 0x00010bc4 BEQ
        if S.R14 == S.R13 then S.pc = 0x10f00 else S.pc = 0x10bc8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10bc0] = 2

EsoDoom.AotBlocks[0x10bc8] = function(S)
        -- 0x00010bc8 LW
        S.R14 = S.mem[(S.R3 + (-1580))] or 0
        -- 0x00010bcc BEQ
        if S.R14 == S.R13 then S.pc = 0x10f50 else S.pc = 0x10bd0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10bc8] = 2

EsoDoom.AotBlocks[0x10bd0] = function(S)
        -- 0x00010bd0 LW
        S.R14 = S.mem[(S.R3 + (-1584))] or 0
        -- 0x00010bd4 BNE
        if S.R14 ~= S.R13 then S.pc = 0x10c94 else S.pc = 0x10bd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10bd0] = 2

EsoDoom.AotBlocks[0x10bd8] = function(S)
        -- 0x00010bd8 LW
        S.R11 = S.mem[(S.R3 + (-1300))] or 0
        -- 0x00010bdc LUI
        S.R13 = 0x64000
        -- 0x00010be0 ADDI
        S.R15 = BitAnd((S.R3 + (892)), 0xFFFFFFFF)
        -- 0x00010be4 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00010be8 ADDI
        S.R13 = BitAnd((S.R13 + (-1708)), 0xFFFFFFFF)
        -- 0x00010bec SW
        S.mem[(S.R15 + (0))] = S.R14
        -- 0x00010bf0 SW
        S.mem[(S.R15 + (8))] = S.R14
        -- 0x00010bf4 SW
        S.mem[(S.R15 + (16))] = S.R14
        -- 0x00010bf8 SW
        S.mem[(S.R15 + (24))] = S.R14
        -- 0x00010bfc SW
        S.mem[(S.R15 + (32))] = S.R14
        -- 0x00010c00 SW
        S.mem[(S.R15 + (40))] = S.R14
        -- 0x00010c04 SW
        S.mem[(S.R15 + (48))] = S.R14
        -- 0x00010c08 SW
        S.mem[(S.R15 + (56))] = S.R14
        -- 0x00010c0c SW
        S.mem[(S.R15 + (64))] = S.R14
        -- 0x00010c10 SW
        S.mem[(S.R15 + (72))] = S.R14
        -- 0x00010c14 SW
        S.mem[(S.R11 + (224))] = S.R13
        -- 0x00010c18 SW
        S.mem[(S.R3 + (-1304))] = S.R0
        -- 0x00010c1c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010c20 JAL
        S.pc = 0x10c94
        return
end
EsoDoom.AotBlockInsnCounts[0x10bd8] = 19

EsoDoom.AotBlocks[0x10c24] = function(S)
        -- 0x00010c24 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010c28 BNE
        if S.R15 ~= S.R14 then S.pc = 0x10b5c else S.pc = 0x10c2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x10c24] = 2

EsoDoom.AotBlocks[0x10c2c] = function(S)
        -- 0x00010c2c LW
        S.R15 = S.mem[(S.R10 + (4))] or 0
        -- 0x00010c30 LW
        S.R14 = S.mem[(S.R3 + (-1548))] or 0
        -- 0x00010c34 BEQ
        if S.R14 == S.R15 then S.pc = 0x10d40 else S.pc = 0x10c38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10c2c] = 3

EsoDoom.AotBlocks[0x10c38] = function(S)
        -- 0x00010c38 LW
        S.R14 = S.mem[(S.R3 + (-1552))] or 0
        -- 0x00010c3c BEQ
        if S.R14 == S.R15 then S.pc = 0x10d40 else S.pc = 0x10c40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10c38] = 2

EsoDoom.AotBlocks[0x10c40] = function(S)
        -- 0x00010c40 LW
        S.R14 = S.mem[(S.R3 + (-1540))] or 0
        -- 0x00010c44 BEQ
        if S.R14 == S.R15 then S.pc = 0x10d98 else S.pc = 0x10c48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10c40] = 2

EsoDoom.AotBlocks[0x10c44] = function(S)
        -- 0x00010c44 BEQ
        if S.R14 == S.R15 then S.pc = 0x10d98 else S.pc = 0x10c48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10c44] = 1

EsoDoom.AotBlocks[0x10c48] = function(S)
        -- 0x00010c48 LW
        S.R14 = S.mem[(S.R3 + (-1544))] or 0
        -- 0x00010c4c BEQ
        if S.R14 == S.R15 then S.pc = 0x10d98 else S.pc = 0x10c50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10c48] = 2

EsoDoom.AotBlocks[0x10c50] = function(S)
        -- 0x00010c50 LW
        S.R14 = S.mem[(S.R3 + (-1560))] or 0
        -- 0x00010c54 BEQ
        if S.R14 == S.R15 then S.pc = 0x10c60 else S.pc = 0x10c58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10c50] = 2

EsoDoom.AotBlocks[0x10c58] = function(S)
        -- 0x00010c58 LW
        S.R14 = S.mem[(S.R3 + (-1556))] or 0
        -- 0x00010c5c BNE
        if S.R14 ~= S.R15 then S.pc = 0x10b5c else S.pc = 0x10c60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10c58] = 2

EsoDoom.AotBlocks[0x10c60] = function(S)
        -- 0x00010c60 LUI
        S.R15 = 0x10000
        -- 0x00010c64 SW
        S.mem[(S.R3 + (-1212))] = S.R15
        -- 0x00010c68 SW
        S.mem[(S.R3 + (-1216))] = S.R15
        -- 0x00010c6c JAL
        S.pc = 0x10b5c
        return
end
EsoDoom.AotBlockInsnCounts[0x10c60] = 4

EsoDoom.AotBlocks[0x10c70] = function(S)
        -- 0x00010c70 LW
        S.R14 = S.mem[(S.R10 + (4))] or 0
        -- 0x00010c74 LW
        S.R15 = S.mem[(S.R3 + (-1564))] or 0
        -- 0x00010c78 BNE
        if S.R14 ~= S.R15 then S.pc = 0x10b5c else S.pc = 0x10c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x10c70] = 3

EsoDoom.AotBlocks[0x10c7c] = function(S)
        -- 0x00010c7c JAL
        S.R1 = 0x10c80
        S.pc = 0x10a2c
        return
end
EsoDoom.AotBlockInsnCounts[0x10c7c] = 1

EsoDoom.AotBlocks[0x10c80] = function(S)
        -- 0x00010c80 SW
        S.mem[(S.R3 + (-764))] = S.R0
        -- 0x00010c84 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010c88 JAL
        S.pc = 0x10b60
        return
end
EsoDoom.AotBlockInsnCounts[0x10c80] = 3

EsoDoom.AotBlocks[0x10c8c] = function(S)
        -- 0x00010c8c LW
        S.R14 = S.mem[(S.R3 + (-1788))] or 0
        -- 0x00010c90 BEQ
        if S.R14 == S.R0 then S.pc = 0x10d78 else S.pc = 0x10c94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10c8c] = 2

EsoDoom.AotBlocks[0x10c94] = function(S)
        -- 0x00010c94 LW
        S.R14 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00010c98 BNE
        if S.R14 ~= S.R0 then S.pc = 0x10b60 else S.pc = 0x10c9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x10c94] = 2

EsoDoom.AotBlocks[0x10c9c] = function(S)
        -- 0x00010c9c LBU
        do local a = S.R16 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00010ca0 LUI
        S.R10 = 0x484000
        -- 0x00010ca4 ADDI
        S.R10 = BitAnd((S.R10 + (56)), 0xFFFFFFFF)
        -- 0x00010ca8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00010cac JAL
        S.R1 = 0x10cb0
        S.pc = 0x1c25c
        return
end
EsoDoom.AotBlockInsnCounts[0x10c9c] = 5

EsoDoom.AotBlocks[0x10cb0] = function(S)
        -- 0x00010cb0 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010cb4 BEQ
        if S.R10 == S.R0 then S.pc = 0x10b60 else S.pc = 0x10cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10cb0] = 2

EsoDoom.AotBlocks[0x10cb8] = function(S)
        -- 0x00010cb8 LW
        S.R14 = S.mem[(S.R3 + (-1168))] or 0
        -- 0x00010cbc LUI
        S.R15 = 0x55555000
        -- 0x00010cc0 ADDI
        S.R15 = BitAnd((S.R15 + (1366)), 0xFFFFFFFF)
        -- 0x00010cc4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00010cc8 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00010ccc SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00010cd0 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00010cd4 SLLI
        S.R13 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00010cd8 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00010cdc SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00010ce0 SW
        S.mem[(S.R3 + (-1168))] = S.R14
        -- 0x00010ce4 JAL
        S.pc = 0x10b5c
        return
end
EsoDoom.AotBlockInsnCounts[0x10cb8] = 12

EsoDoom.AotBlocks[0x10ce8] = function(S)
        -- 0x00010ce8 LW
        S.R14 = S.mem[(S.R3 + (-1788))] or 0
        -- 0x00010cec BNE
        if S.R14 ~= S.R0 then S.pc = 0x10c94 else S.pc = 0x10cf0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10ce8] = 2

EsoDoom.AotBlocks[0x10cf0] = function(S)
        -- 0x00010cf0 LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x00010cf4 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00010cf8 LUI
        S.R10 = 0x40000
        -- 0x00010cfc JAL
        S.R1 = 0x10d00
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x10cf0] = 4

EsoDoom.AotBlocks[0x10d00] = function(S)
        -- 0x00010d00 SUB
        S.R10 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00010d04 SW
        S.mem[(S.R3 + (-1208))] = S.R10
        -- 0x00010d08 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010d0c ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010d10 JAL
        S.pc = 0x10c94
        return
end
EsoDoom.AotBlockInsnCounts[0x10d00] = 5

EsoDoom.AotBlocks[0x10d10] = function(S)
        -- 0x00010d10 JAL
        S.pc = 0x10c94
        return
end
EsoDoom.AotBlockInsnCounts[0x10d10] = 1

EsoDoom.AotBlocks[0x10d14] = function(S)
        -- 0x00010d14 LW
        S.R14 = S.mem[(S.R3 + (-1788))] or 0
        -- 0x00010d18 BNE
        if S.R14 ~= S.R0 then S.pc = 0x10c94 else S.pc = 0x10d1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x10d14] = 2

EsoDoom.AotBlocks[0x10d1c] = function(S)
        -- 0x00010d1c LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x00010d20 SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00010d24 LUI
        S.R10 = 0x40000
        -- 0x00010d28 JAL
        S.R1 = 0x10d2c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x10d1c] = 4

EsoDoom.AotBlocks[0x10d2c] = function(S)
        -- 0x00010d2c SUB
        S.R15 = BitAnd((S.R0 - S.R10), 0xFFFFFFFF)
        -- 0x00010d30 SW
        S.mem[(S.R3 + (-1204))] = S.R15
        -- 0x00010d34 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010d38 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010d3c JAL
        S.pc = 0x10c94
        return
end
EsoDoom.AotBlockInsnCounts[0x10d2c] = 5

EsoDoom.AotBlocks[0x10d40] = function(S)
        -- 0x00010d40 LW
        S.R15 = S.mem[(S.R3 + (-1788))] or 0
        -- 0x00010d44 BNE
        if S.R15 ~= S.R0 then S.pc = 0x10b5c else S.pc = 0x10d48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10d40] = 2

EsoDoom.AotBlocks[0x10d48] = function(S)
        -- 0x00010d48 SW
        S.mem[(S.R3 + (-1208))] = S.R0
        -- 0x00010d4c JAL
        S.pc = 0x10b5c
        return
end
EsoDoom.AotBlockInsnCounts[0x10d48] = 2

EsoDoom.AotBlocks[0x10d50] = function(S)
        -- 0x00010d50 LW
        S.R14 = S.mem[(S.R3 + (-1788))] or 0
        -- 0x00010d54 BNE
        if S.R14 ~= S.R0 then S.pc = 0x10c94 else S.pc = 0x10d58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10d50] = 2

EsoDoom.AotBlocks[0x10d58] = function(S)
        -- 0x00010d58 LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x00010d5c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00010d60 LUI
        S.R10 = 0x40000
        -- 0x00010d64 JAL
        S.R1 = 0x10d68
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x10d58] = 4

EsoDoom.AotBlocks[0x10d68] = function(S)
        -- 0x00010d68 SW
        S.mem[(S.R3 + (-1204))] = S.R10
        -- 0x00010d6c LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010d70 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010d74 JAL
        S.pc = 0x10c94
        return
end
EsoDoom.AotBlockInsnCounts[0x10d68] = 4

EsoDoom.AotBlocks[0x10d78] = function(S)
        -- 0x00010d78 LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x00010d7c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00010d80 LUI
        S.R10 = 0x40000
        -- 0x00010d84 JAL
        S.R1 = 0x10d88
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x10d78] = 4

EsoDoom.AotBlocks[0x10d88] = function(S)
        -- 0x00010d88 SW
        S.mem[(S.R3 + (-1208))] = S.R10
        -- 0x00010d8c LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010d90 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010d94 JAL
        S.pc = 0x10c94
        return
end
EsoDoom.AotBlockInsnCounts[0x10d88] = 4

EsoDoom.AotBlocks[0x10d98] = function(S)
        -- 0x00010d98 LW
        S.R15 = S.mem[(S.R3 + (-1788))] or 0
        -- 0x00010d9c BNE
        if S.R15 ~= S.R0 then S.pc = 0x10b5c else S.pc = 0x10da0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10d98] = 2

EsoDoom.AotBlocks[0x10da0] = function(S)
        -- 0x00010da0 SW
        S.mem[(S.R3 + (-1204))] = S.R0
        -- 0x00010da4 JAL
        S.pc = 0x10b5c
        return
end
EsoDoom.AotBlockInsnCounts[0x10da0] = 2

EsoDoom.AotBlocks[0x10da8] = function(S)
        -- 0x00010da8 LUI
        S.R14 = 0x10000
        -- 0x00010dac LUI
        S.R15 = 0x10000
        -- 0x00010db0 ADDI
        S.R15 = BitAnd((S.R15 + (1310)), 0xFFFFFFFF)
        -- 0x00010db4 ADDI
        S.R14 = BitAnd((S.R14 + (-1286)), 0xFFFFFFFF)
        -- 0x00010db8 SW
        S.mem[(S.R3 + (-1216))] = S.R15
        -- 0x00010dbc SW
        S.mem[(S.R3 + (-1212))] = S.R14
        -- 0x00010dc0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010dc4 JAL
        S.pc = 0x10c94
        return
end
EsoDoom.AotBlockInsnCounts[0x10da8] = 8

EsoDoom.AotBlocks[0x10dc8] = function(S)
        -- 0x00010dc8 LUI
        S.R14 = 0x10000
        -- 0x00010dcc LUI
        S.R15 = 0x10000
        -- 0x00010dd0 ADDI
        S.R15 = BitAnd((S.R15 + (-1286)), 0xFFFFFFFF)
        -- 0x00010dd4 ADDI
        S.R14 = BitAnd((S.R14 + (1310)), 0xFFFFFFFF)
        -- 0x00010dd8 SW
        S.mem[(S.R3 + (-1216))] = S.R15
        -- 0x00010ddc SW
        S.mem[(S.R3 + (-1212))] = S.R14
        -- 0x00010de0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010de4 JAL
        S.pc = 0x10c94
        return
end
EsoDoom.AotBlockInsnCounts[0x10dc8] = 8

EsoDoom.AotBlocks[0x10de8] = function(S)
        -- 0x00010de8 LW
        S.R15 = S.mem[(S.R3 + (-1308))] or 0
        -- 0x00010dec SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00010df0 SLTIU
        S.R13 = (S.R15 < 0x1) and 1 or 0
        -- 0x00010df4 SW
        S.mem[(S.R3 + (-1308))] = S.R13
        -- 0x00010df8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x10ef0 else S.pc = 0x10dfc end
        return
end
EsoDoom.AotBlockInsnCounts[0x10de8] = 5

EsoDoom.AotBlocks[0x10dfc] = function(S)
        -- 0x00010dfc LW
        S.R11 = S.mem[(S.R3 + (-1264))] or 0
        -- 0x00010e00 LW
        S.R29 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00010e04 LW
        S.R6 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x00010e08 LW
        S.R12 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x00010e0c LW
        S.R14 = S.mem[(S.R3 + (-1240))] or 0
        -- 0x00010e10 LUI
        S.R10 = 0x10000
        -- 0x00010e14 SW
        S.mem[(S.R3 + (-1276))] = S.R14
        -- 0x00010e18 SW
        S.mem[(S.R3 + (-1784))] = S.R11
        -- 0x00010e1c SW
        S.mem[(S.R3 + (-1280))] = S.R29
        -- 0x00010e20 SW
        S.mem[(S.R3 + (-1284))] = S.R6
        -- 0x00010e24 SW
        S.mem[(S.R3 + (-1272))] = S.R12
        -- 0x00010e28 JAL
        S.R1 = 0x10e2c
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x10dfc] = 12

EsoDoom.AotBlocks[0x10e2c] = function(S)
        -- 0x00010e2c SW
        S.mem[(S.R3 + (-1296))] = S.R10
        -- 0x00010e30 JAL
        S.R1 = 0x10e34
        S.pc = 0x1036c
        return
end
EsoDoom.AotBlockInsnCounts[0x10e2c] = 2

EsoDoom.AotBlocks[0x10e34] = function(S)
        -- 0x00010e34 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010e38 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010e3c JAL
        S.pc = 0x10c94
        return
end
EsoDoom.AotBlockInsnCounts[0x10e34] = 3

EsoDoom.AotBlocks[0x10e40] = function(S)
        -- 0x00010e40 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010e44 SW
        S.mem[(S.R3 + (-1308))] = S.R0
        -- 0x00010e48 SW
        S.mem[(S.R3 + (-764))] = S.R13
        -- 0x00010e4c LUI
        S.R15 = 0x64000
        -- 0x00010e50 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00010e54 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00010e58 ADDI
        S.R8 = BitAnd((S.R15 + (-1792)), 0xFFFFFFFF)
        -- 0x00010e5c ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00010e60 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00010e64 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00010e68 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00010e6c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00010e70 JAL
        S.R1 = 0x10e74
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x10e40] = 13

EsoDoom.AotBlocks[0x10e5c] = function(S)
        -- 0x00010e5c ADDI
        S.R12 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00010e60 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00010e64 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00010e68 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00010e6c SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00010e70 JAL
        S.R1 = 0x10e74
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x10e5c] = 6

EsoDoom.AotBlocks[0x10e74] = function(S)
        -- 0x00010e74 ADDI
        S.R10 = BitAnd((S.R2 + (20)), 0xFFFFFFFF)
        -- 0x00010e78 JAL
        S.R1 = 0x10e7c
        S.pc = 0x4a968
        return
end
EsoDoom.AotBlockInsnCounts[0x10e74] = 2

EsoDoom.AotBlocks[0x10e7c] = function(S)
        -- 0x00010e7c LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010e80 ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00010e84 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00010e88 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00010e8c BNE
        if S.R13 ~= S.R15 then S.pc = 0x10e5c else S.pc = 0x10e90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10e7c] = 5

EsoDoom.AotBlocks[0x10e90] = function(S)
        -- 0x00010e90 LUI
        S.R10 = 0x484000
        -- 0x00010e94 ADDI
        S.R10 = BitAnd((S.R10 + (16)), 0xFFFFFFFF)
        -- 0x00010e98 SW
        S.mem[(S.R2 + (8))] = S.R16
        -- 0x00010e9c SW
        S.mem[(S.R3 + (-1176))] = S.R0
        -- 0x00010ea0 JAL
        S.R1 = 0x10ea4
        S.pc = 0x42364
        return
end
EsoDoom.AotBlockInsnCounts[0x10e90] = 5

EsoDoom.AotBlocks[0x10ea4] = function(S)
        -- 0x00010ea4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010ea8 SW
        S.mem[(S.R3 + (-1792))] = S.R14
        -- 0x00010eac LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010eb0 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00010eb4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010eb8 JAL
        S.pc = 0x10c94
        return
end
EsoDoom.AotBlockInsnCounts[0x10ea4] = 6

EsoDoom.AotBlocks[0x10ebc] = function(S)
        -- 0x00010ebc LW
        S.R14 = S.mem[(S.R3 + (-1788))] or 0
        -- 0x00010ec0 LUI
        S.R15 = 0x80000000
        -- 0x00010ec4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00010ec8 SLTIU
        S.R11 = (S.R14 < 0x1) and 1 or 0
        -- 0x00010ecc SW
        S.mem[(S.R3 + (-1292))] = S.R15
        -- 0x00010ed0 SW
        S.mem[(S.R3 + (-1788))] = S.R11
        -- 0x00010ed4 LW
        S.R15 = S.mem[(S.R3 + (-1300))] or 0
        -- 0x00010ed8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x10f28 else S.pc = 0x10edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x10ebc] = 8

EsoDoom.AotBlocks[0x10ec0] = function(S)
        -- 0x00010ec0 LUI
        S.R15 = 0x80000000
        -- 0x00010ec4 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00010ec8 SLTIU
        S.R11 = (S.R14 < 0x1) and 1 or 0
        -- 0x00010ecc SW
        S.mem[(S.R3 + (-1292))] = S.R15
        -- 0x00010ed0 SW
        S.mem[(S.R3 + (-1788))] = S.R11
        -- 0x00010ed4 LW
        S.R15 = S.mem[(S.R3 + (-1300))] or 0
        -- 0x00010ed8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x10f28 else S.pc = 0x10edc end
        return
end
EsoDoom.AotBlockInsnCounts[0x10ec0] = 7

EsoDoom.AotBlocks[0x10edc] = function(S)
        -- 0x00010edc LUI
        S.R14 = 0x64000
        -- 0x00010ee0 ADDI
        S.R14 = BitAnd((S.R14 + (-1780)), 0xFFFFFFFF)
        -- 0x00010ee4 SW
        S.mem[(S.R15 + (224))] = S.R14
        -- 0x00010ee8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010eec JAL
        S.pc = 0x10c94
        return
end
EsoDoom.AotBlockInsnCounts[0x10edc] = 5

EsoDoom.AotBlocks[0x10ef0] = function(S)
        -- 0x00010ef0 JAL
        S.R1 = 0x10ef4
        S.pc = 0x1044c
        return
end
EsoDoom.AotBlockInsnCounts[0x10ef0] = 1

EsoDoom.AotBlocks[0x10ef4] = function(S)
        -- 0x00010ef4 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010ef8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010efc JAL
        S.pc = 0x10c94
        return
end
EsoDoom.AotBlockInsnCounts[0x10ef4] = 3

EsoDoom.AotBlocks[0x10f00] = function(S)
        -- 0x00010f00 LW
        S.R15 = S.mem[(S.R3 + (-1172))] or 0
        -- 0x00010f04 LW
        S.R13 = S.mem[(S.R3 + (-1300))] or 0
        -- 0x00010f08 SLTIU
        S.R12 = (S.R15 < 0x1) and 1 or 0
        -- 0x00010f0c SW
        S.mem[(S.R3 + (-1172))] = S.R12
        -- 0x00010f10 BNE
        if S.R15 ~= S.R0 then S.pc = 0x10f3c else S.pc = 0x10f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10f00] = 5

EsoDoom.AotBlocks[0x10f14] = function(S)
        -- 0x00010f14 LUI
        S.R15 = 0x64000
        -- 0x00010f18 ADDI
        S.R15 = BitAnd((S.R15 + (-1748)), 0xFFFFFFFF)
        -- 0x00010f1c SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00010f20 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010f24 JAL
        S.pc = 0x10c94
        return
end
EsoDoom.AotBlockInsnCounts[0x10f14] = 5

EsoDoom.AotBlocks[0x10f28] = function(S)
        -- 0x00010f28 LUI
        S.R14 = 0x64000
        -- 0x00010f2c ADDI
        S.R14 = BitAnd((S.R14 + (-1764)), 0xFFFFFFFF)
        -- 0x00010f30 SW
        S.mem[(S.R15 + (224))] = S.R14
        -- 0x00010f34 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010f38 JAL
        S.pc = 0x10c94
        return
end
EsoDoom.AotBlockInsnCounts[0x10f28] = 5

EsoDoom.AotBlocks[0x10f3c] = function(S)
        -- 0x00010f3c LUI
        S.R15 = 0x64000
        -- 0x00010f40 ADDI
        S.R15 = BitAnd((S.R15 + (-1740)), 0xFFFFFFFF)
        -- 0x00010f44 SW
        S.mem[(S.R13 + (224))] = S.R15
        -- 0x00010f48 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010f4c JAL
        S.pc = 0x10c94
        return
end
EsoDoom.AotBlockInsnCounts[0x10f3c] = 5

EsoDoom.AotBlocks[0x10f50] = function(S)
        -- 0x00010f50 LW
        S.R14 = S.mem[(S.R3 + (-1304))] or 0
        -- 0x00010f54 LUI
        S.R13 = 0x64000
        -- 0x00010f58 LUI
        S.R12 = 0x64000
        -- 0x00010f5c SW
        S.mem[(S.R2 + (8))] = S.R10
        -- 0x00010f60 ADDI
        S.R13 = BitAnd((S.R13 + (-1728)), 0xFFFFFFFF)
        -- 0x00010f64 ADDI
        S.R12 = BitAnd((S.R12 + (-1716)), 0xFFFFFFFF)
        -- 0x00010f68 ADDI
        S.R10 = BitAnd((S.R3 + (872)), 0xFFFFFFFF)
        -- 0x00010f6c ADDI
        S.R11 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00010f70 JAL
        S.R1 = 0x10f74
        S.pc = 0x1f4a0
        return
end
EsoDoom.AotBlockInsnCounts[0x10f50] = 9

EsoDoom.AotBlocks[0x10f74] = function(S)
        -- 0x00010f74 LW
        S.R14 = S.mem[(S.R3 + (-1300))] or 0
        -- 0x00010f78 ADDI
        S.R15 = BitAnd((S.R3 + (872)), 0xFFFFFFFF)
        -- 0x00010f7c SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x00010f80 JAL
        S.R1 = 0x10f84
        S.pc = 0x104ec
        return
end
EsoDoom.AotBlockInsnCounts[0x10f74] = 4

EsoDoom.AotBlocks[0x10f84] = function(S)
        -- 0x00010f84 LW
        S.R16 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010f88 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00010f8c JAL
        S.pc = 0x10c94
        return
end
EsoDoom.AotBlockInsnCounts[0x10f84] = 3

EsoDoom.AotBlocks[0x10f90] = function(S)
        -- 0x00010f90 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00010f94 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00010f98 LW
        S.R11 = S.mem[(S.R3 + (-1212))] or 0
        -- 0x00010f9c LW
        S.R10 = S.mem[(S.R3 + (-1784))] or 0
        -- 0x00010fa0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00010fa4 JAL
        S.R1 = 0x10fa8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x10f90] = 6

EsoDoom.AotBlocks[0x10fa8] = function(S)
        -- 0x00010fa8 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00010fac SW
        S.mem[(S.R3 + (-1784))] = S.R10
        -- 0x00010fb0 LUI
        S.R10 = 0x10000
        -- 0x00010fb4 JAL
        S.R1 = 0x10fb8
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x10fa8] = 4

EsoDoom.AotBlocks[0x10fb8] = function(S)
        -- 0x00010fb8 LW
        S.R11 = S.mem[(S.R3 + (-1264))] or 0
        -- 0x00010fbc LW
        S.R15 = S.mem[(S.R3 + (-1784))] or 0
        -- 0x00010fc0 SW
        S.mem[(S.R3 + (-1296))] = S.R10
        -- 0x00010fc4 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x10fd0 else S.pc = 0x10fc8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x10fb8] = 4

EsoDoom.AotBlocks[0x10fc8] = function(S)
        -- 0x00010fc8 LW
        S.R11 = S.mem[(S.R3 + (-1268))] or 0
        -- 0x00010fcc BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x10fe0 else S.pc = 0x10fd0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x10fc8] = 2

EsoDoom.AotBlocks[0x10fd0] = function(S)
        -- 0x00010fd0 LUI
        S.R10 = 0x10000
        -- 0x00010fd4 SW
        S.mem[(S.R3 + (-1784))] = S.R11
        -- 0x00010fd8 JAL
        S.R1 = 0x10fdc
        S.pc = 0x1cb10
        return
end
EsoDoom.AotBlockInsnCounts[0x10fd0] = 3

EsoDoom.AotBlocks[0x10fdc] = function(S)
        -- 0x00010fdc SW
        S.mem[(S.R3 + (-1296))] = S.R10
        -- 0x00010fe0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010fe4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00010fe8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00010fec JAL
        S.pc = 0x1036c
        return
end
EsoDoom.AotBlockInsnCounts[0x10fdc] = 5

EsoDoom.AotBlocks[0x10fe0] = function(S)
        -- 0x00010fe0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00010fe4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00010fe8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00010fec JAL
        S.pc = 0x1036c
        return
end
EsoDoom.AotBlockInsnCounts[0x10fe0] = 4

EsoDoom.AotBlocks[0x10ff0] = function(S)
        -- 0x00010ff0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00010ff4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00010ff8 LW
        S.R15 = S.mem[(S.R3 + (-1300))] or 0
        -- 0x00010ffc ADDI
        S.R13 = BitAnd((S.R3 + (-1292)), 0xFFFFFFFF)
        -- 0x00011000 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00011004 LW
        S.R14 = S.mem[(S.R13 + (0))] or 0
        -- 0x00011008 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001100c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00011010 BNE
        if S.R14 ~= S.R10 then S.pc = 0x11020 else S.pc = 0x11014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x10ff0] = 9

EsoDoom.AotBlocks[0x11000] = function(S)
        -- 0x00011000 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00011004 LW
        S.R14 = S.mem[(S.R13 + (0))] or 0
        -- 0x00011008 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0001100c LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00011010 BNE
        if S.R14 ~= S.R10 then S.pc = 0x11020 else S.pc = 0x11014 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11000] = 5

EsoDoom.AotBlocks[0x11014] = function(S)
        -- 0x00011014 LW
        S.R15 = S.mem[(S.R15 + (16))] or 0
        -- 0x00011018 LW
        S.R14 = S.mem[(S.R13 + (4))] or 0
        -- 0x0001101c BEQ
        if S.R14 == S.R15 then S.pc = 0x110c4 else S.pc = 0x11020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11014] = 3

EsoDoom.AotBlocks[0x11020] = function(S)
        -- 0x00011020 LW
        S.R11 = S.mem[(S.R3 + (-1784))] or 0
        -- 0x00011024 JAL
        S.R1 = 0x11028
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x11020] = 2

EsoDoom.AotBlocks[0x11028] = function(S)
        -- 0x00011028 LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x0001102c LUI
        S.R12 = 0xffff0000
        -- 0x00011030 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R12)
        -- 0x00011034 JAL
        S.R1 = 0x11038
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x11028] = 4

EsoDoom.AotBlocks[0x11038] = function(S)
        -- 0x00011038 LW
        S.R11 = S.mem[(S.R3 + (-1300))] or 0
        -- 0x0001103c ADDI
        S.R14 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00011040 LW
        S.R10 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x00011044 LW
        S.R28 = S.mem[(S.R11 + (0))] or 0
        -- 0x00011048 LW
        S.R11 = S.mem[(S.R3 + (-1784))] or 0
        -- 0x0001104c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00011050 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x00011054 LW
        S.R10 = S.mem[(S.R28 + (16))] or 0
        -- 0x00011058 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 1), 0xFFFFFFFF)
        -- 0x0001105c SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00011060 SW
        S.mem[(S.R3 + (-1220))] = S.R15
        -- 0x00011064 JAL
        S.R1 = 0x11068
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x11038] = 12

EsoDoom.AotBlocks[0x11068] = function(S)
        -- 0x00011068 LW
        S.R11 = S.mem[(S.R3 + (-1296))] or 0
        -- 0x0001106c LUI
        S.R12 = 0xffff0000
        -- 0x00011070 AND
        S.R10 = EsoDoom.BitAnd(S.R10, S.R12)
        -- 0x00011074 JAL
        S.R1 = 0x11078
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x11068] = 4

EsoDoom.AotBlocks[0x11078] = function(S)
        -- 0x00011078 LW
        S.R12 = S.mem[(S.R3 + (-1300))] or 0
        -- 0x0001107c LW
        S.R15 = S.mem[(S.R3 + (-1240))] or 0
        -- 0x00011080 LW
        S.R11 = S.mem[(S.R12 + (0))] or 0
        -- 0x00011084 LW
        S.R12 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00011088 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x0001108c LW
        S.R28 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x00011090 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00011094 LW
        S.R6 = S.mem[(S.R11 + (12))] or 0
        -- 0x00011098 LW
        S.R17 = S.mem[(S.R11 + (16))] or 0
        -- 0x0001109c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 1), 0xFFFFFFFF)
        -- 0x000110a0 SUB
        S.R10 = BitAnd((S.R10 - S.R14), 0xFFFFFFFF)
        -- 0x000110a4 ADD
        S.R12 = BitAnd((S.R12 + S.R28), 0xFFFFFFFF)
        -- 0x000110a8 ADD
        S.R15 = BitAnd((S.R15 + S.R10), 0xFFFFFFFF)
        -- 0x000110ac ADDI
        S.R13 = BitAnd((S.R3 + (-1292)), 0xFFFFFFFF)
        -- 0x000110b0 SW
        S.mem[(S.R3 + (-1228))] = S.R12
        -- 0x000110b4 SW
        S.mem[(S.R3 + (-1292))] = S.R6
        -- 0x000110b8 SW
        S.mem[(S.R13 + (4))] = S.R17
        -- 0x000110bc SW
        S.mem[(S.R3 + (-1232))] = S.R15
        -- 0x000110c0 SW
        S.mem[(S.R3 + (-1224))] = S.R10
        -- 0x000110c4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000110c8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000110cc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000110d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11078] = 23

EsoDoom.AotBlocks[0x110c4] = function(S)
        -- 0x000110c4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000110c8 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000110cc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000110d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x110c4] = 4

EsoDoom.AotBlocks[0x110d4] = function(S)
        -- 0x000110d4 LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x000110d8 BEQ
        if S.R15 == S.R0 then S.pc = 0x11160 else S.pc = 0x110dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x110d4] = 2

EsoDoom.AotBlocks[0x110dc] = function(S)
        -- 0x000110dc LW
        S.R15 = S.mem[(S.R3 + (-1200))] or 0
        -- 0x000110e0 LW
        S.R13 = S.mem[(S.R3 + (-1788))] or 0
        -- 0x000110e4 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000110e8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000110ec SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000110f0 SW
        S.mem[(S.R3 + (-1200))] = S.R15
        -- 0x000110f4 BNE
        if S.R13 ~= S.R0 then S.pc = 0x1114c else S.pc = 0x110f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x110dc] = 7

EsoDoom.AotBlocks[0x110f8] = function(S)
        -- 0x000110f8 LW
        S.R14 = S.mem[(S.R3 + (-1216))] or 0
        -- 0x000110fc LUI
        S.R15 = 0x10000
        -- 0x00011100 BNE
        if S.R14 ~= S.R15 then S.pc = 0x11130 else S.pc = 0x11104 end
        return
end
EsoDoom.AotBlockInsnCounts[0x110f8] = 3

EsoDoom.AotBlocks[0x11104] = function(S)
        -- 0x00011104 ADDI
        S.R15 = BitAnd((S.R3 + (-1208)), 0xFFFFFFFF)
        -- 0x00011108 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001110c LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00011110 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00011114 BEQ
        if S.R15 == S.R0 then S.pc = 0x11124 else S.pc = 0x11118 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11104] = 5

EsoDoom.AotBlocks[0x11118] = function(S)
        -- 0x00011118 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001111c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00011120 JAL
        S.pc = 0x106e0
        return
end
EsoDoom.AotBlockInsnCounts[0x11118] = 3

EsoDoom.AotBlocks[0x11124] = function(S)
        -- 0x00011124 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00011128 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0001112c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11124] = 3

EsoDoom.AotBlocks[0x11130] = function(S)
        -- 0x00011130 JAL
        S.R1 = 0x11134
        S.pc = 0x10f90
        return
end
EsoDoom.AotBlockInsnCounts[0x11130] = 1

EsoDoom.AotBlocks[0x11134] = function(S)
        -- 0x00011134 ADDI
        S.R15 = BitAnd((S.R3 + (-1208)), 0xFFFFFFFF)
        -- 0x00011138 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001113c LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00011140 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00011144 BEQ
        if S.R15 == S.R0 then S.pc = 0x11124 else S.pc = 0x11148 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11134] = 5

EsoDoom.AotBlocks[0x11148] = function(S)
        -- 0x00011148 JAL
        S.pc = 0x11118
        return
end
EsoDoom.AotBlockInsnCounts[0x11148] = 1

EsoDoom.AotBlocks[0x1114c] = function(S)
        -- 0x0001114c JAL
        S.R1 = 0x11150
        S.pc = 0x10ff0
        return
end
EsoDoom.AotBlockInsnCounts[0x1114c] = 1

EsoDoom.AotBlocks[0x11150] = function(S)
        -- 0x00011150 LW
        S.R14 = S.mem[(S.R3 + (-1216))] or 0
        -- 0x00011154 LUI
        S.R15 = 0x10000
        -- 0x00011158 BEQ
        if S.R14 == S.R15 then S.pc = 0x11104 else S.pc = 0x1115c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11150] = 3

EsoDoom.AotBlocks[0x1115c] = function(S)
        -- 0x0001115c JAL
        S.pc = 0x11130
        return
end
EsoDoom.AotBlockInsnCounts[0x1115c] = 1

EsoDoom.AotBlocks[0x11160] = function(S)
        -- 0x00011160 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11160] = 1

EsoDoom.AotBlocks[0x11164] = function(S)
        -- 0x00011164 LW
        S.R13 = S.mem[(S.R10 + (4))] or 0
        -- 0x00011168 LW
        S.R14 = S.mem[(S.R3 + (-1232))] or 0
        -- 0x0001116c LW
        S.R12 = S.mem[(S.R10 + (12))] or 0
        -- 0x00011170 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x111ac else S.pc = 0x11174 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11164] = 4

EsoDoom.AotBlocks[0x11174] = function(S)
        -- 0x00011174 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x111a4 else S.pc = 0x11178 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11174] = 1

EsoDoom.AotBlocks[0x11178] = function(S)
        -- 0x00011178 LW
        S.R15 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x0001117c ADDI
        S.R6 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00011180 ADDI
        S.R30 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00011184 SLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x00011188 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001118c ADDI
        S.R29 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00011190 LW
        S.R14 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00011194 LW
        S.R13 = S.mem[(S.R10 + (0))] or 0
        -- 0x00011198 LW
        S.R12 = S.mem[(S.R10 + (8))] or 0
        -- 0x0001119c BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x111f4 else S.pc = 0x111a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11178] = 10

EsoDoom.AotBlocks[0x11190] = function(S)
        -- 0x00011190 LW
        S.R14 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00011194 LW
        S.R13 = S.mem[(S.R10 + (0))] or 0
        -- 0x00011198 LW
        S.R12 = S.mem[(S.R10 + (8))] or 0
        -- 0x0001119c BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x111f4 else S.pc = 0x111a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11190] = 4

EsoDoom.AotBlocks[0x111a0] = function(S)
        -- 0x000111a0 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11340 else S.pc = 0x111a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x111a0] = 1

EsoDoom.AotBlocks[0x111a4] = function(S)
        -- 0x000111a4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000111a8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x111a4] = 2

EsoDoom.AotBlocks[0x111ac] = function(S)
        -- 0x000111ac LW
        S.R15 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x000111b0 BGE
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x111d0 else S.pc = 0x111b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x111ac] = 2

EsoDoom.AotBlocks[0x111b4] = function(S)
        -- 0x000111b4 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11360 else S.pc = 0x111b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x111b4] = 1

EsoDoom.AotBlocks[0x111b8] = function(S)
        -- 0x000111b8 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x111a4 else S.pc = 0x111bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x111b8] = 1

EsoDoom.AotBlocks[0x111bc] = function(S)
        -- 0x000111bc ADDI
        S.R6 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000111c0 ADDI
        S.R30 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000111c4 ADDI
        S.R29 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000111c8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000111cc JAL
        S.pc = 0x11190
        return
end
EsoDoom.AotBlockInsnCounts[0x111bc] = 5

EsoDoom.AotBlocks[0x111d0] = function(S)
        -- 0x000111d0 BGE
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11348 else S.pc = 0x111d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x111d0] = 1

EsoDoom.AotBlocks[0x111d4] = function(S)
        -- 0x000111d4 LW
        S.R14 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x000111d8 LW
        S.R13 = S.mem[(S.R10 + (0))] or 0
        -- 0x000111dc LW
        S.R12 = S.mem[(S.R10 + (8))] or 0
        -- 0x000111e0 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000111e4 ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000111e8 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000111ec ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000111f0 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x111a0 else S.pc = 0x111f4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x111d4] = 8

EsoDoom.AotBlocks[0x111f4] = function(S)
        -- 0x000111f4 LW
        S.R28 = S.mem[(S.R3 + (-1228))] or 0
        -- 0x000111f8 BGE
        do local a = S.R28; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1120c else S.pc = 0x111fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x111f4] = 2

EsoDoom.AotBlocks[0x111fc] = function(S)
        -- 0x000111fc BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11374 else S.pc = 0x11200 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x111fc] = 1

EsoDoom.AotBlocks[0x11200] = function(S)
        -- 0x00011200 BLT
        do local a = S.R28; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x111a4 else S.pc = 0x11204 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11200] = 1

EsoDoom.AotBlocks[0x11204] = function(S)
        -- 0x00011204 ADDI
        S.R6 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x00011208 JAL
        S.pc = 0x1121c
        return
end
EsoDoom.AotBlockInsnCounts[0x11204] = 2

EsoDoom.AotBlocks[0x1120c] = function(S)
        -- 0x0001120c ADDI
        S.R6 = BitAnd((S.R29 + (0)), 0xFFFFFFFF)
        -- 0x00011210 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11378 else S.pc = 0x11214 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1120c] = 2

EsoDoom.AotBlocks[0x11214] = function(S)
        -- 0x00011214 BGE
        do local a = S.R28; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1121c else S.pc = 0x11218 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11214] = 1

EsoDoom.AotBlocks[0x11218] = function(S)
        -- 0x00011218 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x2), 0xFFFFFFFF)
        -- 0x0001121c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R6)
        -- 0x00011220 BNE
        if S.R15 ~= S.R0 then S.pc = 0x111a4 else S.pc = 0x11224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11218] = 3

EsoDoom.AotBlocks[0x1121c] = function(S)
        -- 0x0001121c AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R6)
        -- 0x00011220 BNE
        if S.R15 ~= S.R0 then S.pc = 0x111a4 else S.pc = 0x11224 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1121c] = 2

EsoDoom.AotBlocks[0x11224] = function(S)
        -- 0x00011224 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00011228 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0001122c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00011230 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00011234 LW
        S.R11 = S.mem[(S.R3 + (-1784))] or 0
        -- 0x00011238 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x0001123c ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00011240 SUB
        S.R10 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00011244 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00011248 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x0001124c JAL
        S.R1 = 0x11250
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x11224] = 11

EsoDoom.AotBlocks[0x11250] = function(S)
        -- 0x00011250 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00011254 LW
        S.R6 = S.mem[(S.R3 + (-1180))] or 0
        -- 0x00011258 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x0001125c LW
        S.R14 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x00011260 LW
        S.R12 = S.mem[(S.R18 + (4))] or 0
        -- 0x00011264 ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x00011268 LW
        S.R11 = S.mem[(S.R3 + (-1784))] or 0
        -- 0x0001126c SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00011270 LW
        S.R15 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x00011274 SUB
        S.R10 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00011278 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x0001127c SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00011280 JAL
        S.R1 = 0x11284
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x11250] = 13

EsoDoom.AotBlocks[0x11284] = function(S)
        -- 0x00011284 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00011288 LW
        S.R6 = S.mem[(S.R3 + (-1184))] or 0
        -- 0x0001128c SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00011290 LW
        S.R16 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00011294 LW
        S.R10 = S.mem[(S.R18 + (8))] or 0
        -- 0x00011298 LW
        S.R11 = S.mem[(S.R3 + (-1784))] or 0
        -- 0x0001129c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000112a0 ADD
        S.R15 = BitAnd((S.R15 + S.R6), 0xFFFFFFFF)
        -- 0x000112a4 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x000112a8 SUB
        S.R10 = BitAnd((S.R10 - S.R16), 0xFFFFFFFF)
        -- 0x000112ac JAL
        S.R1 = 0x112b0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x11284] = 11

EsoDoom.AotBlocks[0x112b0] = function(S)
        -- 0x000112b0 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x000112b4 LW
        S.R16 = S.mem[(S.R3 + (-1180))] or 0
        -- 0x000112b8 LW
        S.R14 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x000112bc LW
        S.R13 = S.mem[(S.R18 + (12))] or 0
        -- 0x000112c0 LW
        S.R11 = S.mem[(S.R3 + (-1784))] or 0
        -- 0x000112c4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x000112c8 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000112cc SUB
        S.R10 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x000112d0 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x000112d4 LW
        S.R9 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x000112d8 JAL
        S.R1 = 0x112dc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x112b0] = 11

EsoDoom.AotBlocks[0x112dc] = function(S)
        -- 0x000112dc LW
        S.R15 = S.mem[(S.R3 + (-1184))] or 0
        -- 0x000112e0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x000112e4 SUB
        S.R13 = BitAnd((S.R9 - S.R10), 0xFFFFFFFF)
        -- 0x000112e8 LW
        S.R30 = S.mem[(S.R8 + (4))] or 0
        -- 0x000112ec ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000112f0 SW
        S.mem[(S.R8 + (12))] = S.R13
        -- 0x000112f4 BLT
        do local a = S.R30; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x113a4 else S.pc = 0x112f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x112dc] = 7

EsoDoom.AotBlocks[0x112f8] = function(S)
        -- 0x000112f8 LW
        S.R15 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x000112fc SLT
        do local a = S.R30; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x00011300 SLTIU
        S.R15 = (S.R15 < 0x1) and 1 or 0
        -- 0x00011304 SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00011308 LW
        S.R31 = S.mem[(S.R8 + (0))] or 0
        -- 0x0001130c LW
        S.R29 = S.mem[(S.R8 + (8))] or 0
        -- 0x00011310 BLT
        do local a = S.R31; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11380 else S.pc = 0x11314 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x112f8] = 7

EsoDoom.AotBlocks[0x11308] = function(S)
        -- 0x00011308 LW
        S.R31 = S.mem[(S.R8 + (0))] or 0
        -- 0x0001130c LW
        S.R29 = S.mem[(S.R8 + (8))] or 0
        -- 0x00011310 BLT
        do local a = S.R31; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11380 else S.pc = 0x11314 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11308] = 3

EsoDoom.AotBlocks[0x11314] = function(S)
        -- 0x00011314 LW
        S.R12 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x00011318 BLT
        do local a = S.R31; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11320 else S.pc = 0x1131c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11314] = 2

EsoDoom.AotBlocks[0x1131c] = function(S)
        -- 0x0001131c ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x2), 0xFFFFFFFF)
        -- 0x00011320 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x113ac else S.pc = 0x11324 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1131c] = 2

EsoDoom.AotBlocks[0x11320] = function(S)
        -- 0x00011320 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x113ac else S.pc = 0x11324 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11320] = 1

EsoDoom.AotBlocks[0x11324] = function(S)
        -- 0x00011324 LW
        S.R12 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x00011328 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11644 else S.pc = 0x1132c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11324] = 2

EsoDoom.AotBlocks[0x1132c] = function(S)
        -- 0x0001132c BLT
        do local a = S.R29; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11670 else S.pc = 0x11330 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1132c] = 1

EsoDoom.AotBlocks[0x11330] = function(S)
        -- 0x00011330 LW
        S.R11 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x00011334 BLT
        do local a = S.R29; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x116cc else S.pc = 0x11338 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11330] = 2

EsoDoom.AotBlocks[0x11338] = function(S)
        -- 0x00011338 ADDI
        S.R6 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001133c JAL
        S.pc = 0x113c4
        return
end
EsoDoom.AotBlockInsnCounts[0x11338] = 2

EsoDoom.AotBlocks[0x11340] = function(S)
        -- 0x00011340 LW
        S.R28 = S.mem[(S.R3 + (-1228))] or 0
        -- 0x00011344 JAL
        S.pc = 0x11214
        return
end
EsoDoom.AotBlockInsnCounts[0x11340] = 2

EsoDoom.AotBlocks[0x11348] = function(S)
        -- 0x00011348 SLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = (a < b) and 1 or 0 end
        -- 0x0001134c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00011350 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00011354 ADDI
        S.R30 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00011358 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001135c JAL
        S.pc = 0x11190
        return
end
EsoDoom.AotBlockInsnCounts[0x11348] = 6

EsoDoom.AotBlocks[0x11360] = function(S)
        -- 0x00011360 ADDI
        S.R6 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00011364 ADDI
        S.R30 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00011368 ADDI
        S.R29 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001136c ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00011370 JAL
        S.pc = 0x11190
        return
end
EsoDoom.AotBlockInsnCounts[0x11360] = 5

EsoDoom.AotBlocks[0x11374] = function(S)
        -- 0x00011374 ADDI
        S.R6 = BitAnd((S.R30 + (0)), 0xFFFFFFFF)
        -- 0x00011378 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0001137c JAL
        S.pc = 0x1121c
        return
end
EsoDoom.AotBlockInsnCounts[0x11374] = 3

EsoDoom.AotBlocks[0x11378] = function(S)
        -- 0x00011378 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x0001137c JAL
        S.pc = 0x1121c
        return
end
EsoDoom.AotBlockInsnCounts[0x11378] = 2

EsoDoom.AotBlocks[0x11380] = function(S)
        -- 0x00011380 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00011384 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11658 else S.pc = 0x11388 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11380] = 2

EsoDoom.AotBlocks[0x11388] = function(S)
        -- 0x00011388 LW
        S.R12 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x0001138c BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11664 else S.pc = 0x11390 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11388] = 2

EsoDoom.AotBlocks[0x11390] = function(S)
        -- 0x00011390 BLT
        do local a = S.R29; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11510 else S.pc = 0x11394 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11390] = 1

EsoDoom.AotBlocks[0x11394] = function(S)
        -- 0x00011394 LW
        S.R11 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x00011398 BLT
        do local a = S.R29; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x116cc else S.pc = 0x1139c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11394] = 2

EsoDoom.AotBlocks[0x1139c] = function(S)
        -- 0x0001139c ADDI
        S.R6 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000113a0 JAL
        S.pc = 0x113cc
        return
end
EsoDoom.AotBlockInsnCounts[0x1139c] = 2

EsoDoom.AotBlocks[0x113a4] = function(S)
        -- 0x000113a4 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000113a8 JAL
        S.pc = 0x11308
        return
end
EsoDoom.AotBlockInsnCounts[0x113a4] = 2

EsoDoom.AotBlocks[0x113ac] = function(S)
        -- 0x000113ac ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000113b0 ADDI
        S.R6 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000113b4 BLT
        do local a = S.R29; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11650 else S.pc = 0x113b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x113ac] = 3

EsoDoom.AotBlocks[0x113b4] = function(S)
        -- 0x000113b4 BLT
        do local a = S.R29; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11650 else S.pc = 0x113b8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x113b4] = 1

EsoDoom.AotBlocks[0x113b8] = function(S)
        -- 0x000113b8 LW
        S.R13 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x000113bc BLT
        do local a = S.R29; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x113c4 else S.pc = 0x113c0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x113b8] = 2

EsoDoom.AotBlocks[0x113c0] = function(S)
        -- 0x000113c0 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x000113c4 AND
        S.R13 = EsoDoom.BitAnd(S.R6, S.R14)
        -- 0x000113c8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x11510 else S.pc = 0x113cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x113c0] = 3

EsoDoom.AotBlocks[0x113c4] = function(S)
        -- 0x000113c4 AND
        S.R13 = EsoDoom.BitAnd(S.R6, S.R14)
        -- 0x000113c8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x11510 else S.pc = 0x113cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x113c4] = 2

EsoDoom.AotBlocks[0x113cc] = function(S)
        -- 0x000113cc LW
        S.R12 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x000113d0 LW
        S.R11 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x000113d4 ADDI
        S.R17 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x000113d8 ADDI
        S.R16 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000113dc SLTI
        do local a = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R10 = (a < (1)) and 1 or 0 end
        -- 0x000113e0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R6), 0xFFFFFFFF)
        -- 0x000113e4 BEQ
        if S.R15 == S.R0 then S.pc = 0x1152c else S.pc = 0x113e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x113cc] = 7

EsoDoom.AotBlocks[0x113d4] = function(S)
        -- 0x000113d4 ADDI
        S.R17 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x000113d8 ADDI
        S.R16 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000113dc SLTI
        do local a = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R10 = (a < (1)) and 1 or 0 end
        -- 0x000113e0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R6), 0xFFFFFFFF)
        -- 0x000113e4 BEQ
        if S.R15 == S.R0 then S.pc = 0x1152c else S.pc = 0x113e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x113d4] = 5

EsoDoom.AotBlocks[0x113e0] = function(S)
        -- 0x000113e0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R6), 0xFFFFFFFF)
        -- 0x000113e4 BEQ
        if S.R15 == S.R0 then S.pc = 0x1152c else S.pc = 0x113e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x113e0] = 2

EsoDoom.AotBlocks[0x113e8] = function(S)
        -- 0x000113e8 BNE
        if S.R14 ~= S.R0 then S.pc = 0x11498 else S.pc = 0x113ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x113e8] = 1

EsoDoom.AotBlocks[0x113ec] = function(S)
        -- 0x000113ec ANDI
        S.R5 = EsoDoom.BitAnd(S.R6, 0x8)
        -- 0x000113f0 BEQ
        if S.R5 == S.R0 then S.pc = 0x11434 else S.pc = 0x113f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x113ec] = 2

EsoDoom.AotBlocks[0x113f4] = function(S)
        -- 0x000113f4 LW
        S.R30 = S.mem[(S.R8 + (4))] or 0
        -- 0x000113f8 LW
        S.R31 = S.mem[(S.R8 + (0))] or 0
        -- 0x000113fc LW
        S.R29 = S.mem[(S.R8 + (8))] or 0
        -- 0x00011400 LW
        S.R28 = S.mem[(S.R8 + (12))] or 0
        -- 0x00011404 SW
        S.mem[(S.R8 + (12))] = S.R0
        -- 0x00011408 SUB
        S.R15 = BitAnd((S.R29 - S.R31), 0xFFFFFFFF)
        -- 0x0001140c MUL
        do local a = S.R15; local b = S.R30
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00011410 SUB
        S.R30 = BitAnd((S.R30 - S.R28), 0xFFFFFFFF)
        -- 0x00011414 SLLI
        S.R6 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00011418 DIV
        do local a = S.R15; local b = S.R30; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x0001141c ADD
        S.R15 = BitAnd((S.R15 + S.R31), 0xFFFFFFFF)
        -- 0x00011420 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00011424 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11558 else S.pc = 0x11428 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x113f4] = 13

EsoDoom.AotBlocks[0x113fc] = function(S)
        -- 0x000113fc LW
        S.R29 = S.mem[(S.R8 + (8))] or 0
        -- 0x00011400 LW
        S.R28 = S.mem[(S.R8 + (12))] or 0
        -- 0x00011404 SW
        S.mem[(S.R8 + (12))] = S.R0
        -- 0x00011408 SUB
        S.R15 = BitAnd((S.R29 - S.R31), 0xFFFFFFFF)
        -- 0x0001140c MUL
        do local a = S.R15; local b = S.R30
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00011410 SUB
        S.R30 = BitAnd((S.R30 - S.R28), 0xFFFFFFFF)
        -- 0x00011414 SLLI
        S.R6 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00011418 DIV
        do local a = S.R15; local b = S.R30; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x0001141c ADD
        S.R15 = BitAnd((S.R15 + S.R31), 0xFFFFFFFF)
        -- 0x00011420 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00011424 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11558 else S.pc = 0x11428 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x113fc] = 11

EsoDoom.AotBlocks[0x11400] = function(S)
        -- 0x00011400 LW
        S.R28 = S.mem[(S.R8 + (12))] or 0
        -- 0x00011404 SW
        S.mem[(S.R8 + (12))] = S.R0
        -- 0x00011408 SUB
        S.R15 = BitAnd((S.R29 - S.R31), 0xFFFFFFFF)
        -- 0x0001140c MUL
        do local a = S.R15; local b = S.R30
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00011410 SUB
        S.R30 = BitAnd((S.R30 - S.R28), 0xFFFFFFFF)
        -- 0x00011414 SLLI
        S.R6 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00011418 DIV
        do local a = S.R15; local b = S.R30; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x0001141c ADD
        S.R15 = BitAnd((S.R15 + S.R31), 0xFFFFFFFF)
        -- 0x00011420 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00011424 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11558 else S.pc = 0x11428 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11400] = 10

EsoDoom.AotBlocks[0x11428] = function(S)
        -- 0x00011428 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x1), 0xFFFFFFFF)
        -- 0x0001142c ANDI
        S.R5 = EsoDoom.BitAnd(S.R6, 0x8)
        -- 0x00011430 BNE
        if S.R5 ~= S.R0 then S.pc = 0x113f4 else S.pc = 0x11434 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11428] = 3

EsoDoom.AotBlocks[0x11434] = function(S)
        -- 0x00011434 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x4)
        -- 0x00011438 BEQ
        if S.R15 == S.R0 then S.pc = 0x115fc else S.pc = 0x1143c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11434] = 2

EsoDoom.AotBlocks[0x1143c] = function(S)
        -- 0x0001143c LW
        S.R30 = S.mem[(S.R8 + (4))] or 0
        -- 0x00011440 LW
        S.R31 = S.mem[(S.R8 + (0))] or 0
        -- 0x00011444 LW
        S.R29 = S.mem[(S.R8 + (8))] or 0
        -- 0x00011448 LW
        S.R28 = S.mem[(S.R8 + (12))] or 0
        -- 0x0001144c ADDI
        S.R14 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x00011450 SUB
        S.R13 = BitAnd((S.R30 - S.R12), 0xFFFFFFFF)
        -- 0x00011454 SUB
        S.R15 = BitAnd((S.R29 - S.R31), 0xFFFFFFFF)
        -- 0x00011458 MUL
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001145c SUB
        S.R30 = BitAnd((S.R30 - S.R28), 0xFFFFFFFF)
        -- 0x00011460 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00011464 DIV
        do local a = S.R15; local b = S.R30; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00011468 ADD
        S.R15 = BitAnd((S.R15 + S.R31), 0xFFFFFFFF)
        -- 0x0001146c BEQ
        if S.R14 == S.R5 then S.pc = 0x115e8 else S.pc = 0x11470 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1143c] = 13

EsoDoom.AotBlocks[0x11450] = function(S)
        -- 0x00011450 SUB
        S.R13 = BitAnd((S.R30 - S.R12), 0xFFFFFFFF)
        -- 0x00011454 SUB
        S.R15 = BitAnd((S.R29 - S.R31), 0xFFFFFFFF)
        -- 0x00011458 MUL
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0001145c SUB
        S.R30 = BitAnd((S.R30 - S.R28), 0xFFFFFFFF)
        -- 0x00011460 ADDI
        S.R13 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00011464 DIV
        do local a = S.R15; local b = S.R30; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00011468 ADD
        S.R15 = BitAnd((S.R15 + S.R31), 0xFFFFFFFF)
        -- 0x0001146c BEQ
        if S.R14 == S.R5 then S.pc = 0x115e8 else S.pc = 0x11470 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11450] = 8

EsoDoom.AotBlocks[0x1146c] = function(S)
        -- 0x0001146c BEQ
        if S.R14 == S.R5 then S.pc = 0x115e8 else S.pc = 0x11470 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1146c] = 1

EsoDoom.AotBlocks[0x11470] = function(S)
        -- 0x00011470 SW
        S.mem[(S.R8 + (8))] = S.R15
        -- 0x00011474 SW
        S.mem[(S.R8 + (12))] = S.R13
        -- 0x00011478 ADDI
        S.R6 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0001147c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11678 else S.pc = 0x11480 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11470] = 4

EsoDoom.AotBlocks[0x11480] = function(S)
        -- 0x00011480 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1163c else S.pc = 0x11484 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11480] = 1

EsoDoom.AotBlocks[0x11484] = function(S)
        -- 0x00011484 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x1), 0xFFFFFFFF)
        -- 0x00011488 AND
        S.R15 = EsoDoom.BitAnd(S.R6, S.R5)
        -- 0x0001148c BNE
        if S.R15 ~= S.R0 then S.pc = 0x11510 else S.pc = 0x11490 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11484] = 3

EsoDoom.AotBlocks[0x11490] = function(S)
        -- 0x00011490 ADDI
        S.R14 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x00011494 BEQ
        if S.R14 == S.R0 then S.pc = 0x113ec else S.pc = 0x11498 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11490] = 2

EsoDoom.AotBlocks[0x11498] = function(S)
        -- 0x00011498 LW
        S.R29 = S.mem[(S.R8 + (8))] or 0
        -- 0x0001149c LW
        S.R28 = S.mem[(S.R8 + (12))] or 0
        -- 0x000114a0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x000114a4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1156c else S.pc = 0x114a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11498] = 4

EsoDoom.AotBlocks[0x114a0] = function(S)
        -- 0x000114a0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0x8)
        -- 0x000114a4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1156c else S.pc = 0x114a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x114a0] = 2

EsoDoom.AotBlocks[0x114a4] = function(S)
        -- 0x000114a4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1156c else S.pc = 0x114a8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x114a4] = 1

EsoDoom.AotBlocks[0x114a8] = function(S)
        -- 0x000114a8 LW
        S.R30 = S.mem[(S.R8 + (4))] or 0
        -- 0x000114ac LW
        S.R31 = S.mem[(S.R8 + (0))] or 0
        -- 0x000114b0 ADDI
        S.R5 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000114b4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x000114b8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x11450 else S.pc = 0x114bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x114a8] = 5

EsoDoom.AotBlocks[0x114b4] = function(S)
        -- 0x000114b4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0x4)
        -- 0x000114b8 BNE
        if S.R15 ~= S.R0 then S.pc = 0x11450 else S.pc = 0x114bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x114b4] = 2

EsoDoom.AotBlocks[0x114bc] = function(S)
        -- 0x000114bc ANDI
        S.R15 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x000114c0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1161c else S.pc = 0x114c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x114bc] = 2

EsoDoom.AotBlocks[0x114c4] = function(S)
        -- 0x000114c4 SUB
        S.R14 = BitAnd((S.R30 - S.R28), 0xFFFFFFFF)
        -- 0x000114c8 MUL
        do local a = S.R14; local b = S.R31
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000114cc SUB
        S.R15 = BitAnd((S.R29 - S.R31), 0xFFFFFFFF)
        -- 0x000114d0 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000114d4 DIV
        do local a = S.R14; local b = S.R15; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R14 = r end
        -- 0x000114d8 ADD
        S.R14 = BitAnd((S.R14 + S.R30), 0xFFFFFFFF)
        -- 0x000114dc BEQ
        if S.R5 == S.R13 then S.pc = 0x11688 else S.pc = 0x114e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x114c4] = 7

EsoDoom.AotBlocks[0x114e0] = function(S)
        -- 0x000114e0 SW
        S.mem[(S.R8 + (8))] = S.R0
        -- 0x000114e4 SW
        S.mem[(S.R8 + (12))] = S.R14
        -- 0x000114e8 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x116a8 else S.pc = 0x114ec end end
        return
end
EsoDoom.AotBlockInsnCounts[0x114e0] = 3

EsoDoom.AotBlocks[0x114ec] = function(S)
        -- 0x000114ec SLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x000114f0 SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x000114f4 SLLI
        S.R6 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000114f8 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000114fc ADDI
        S.R14 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x00011500 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11548 else S.pc = 0x11504 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x114ec] = 6

EsoDoom.AotBlocks[0x11500] = function(S)
        -- 0x00011500 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11548 else S.pc = 0x11504 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11500] = 1

EsoDoom.AotBlocks[0x11504] = function(S)
        -- 0x00011504 ORI
        S.R6 = BitAnd(EsoDoom.BitOr(S.R6, 0x2), 0xFFFFFFFF)
        -- 0x00011508 AND
        S.R15 = EsoDoom.BitAnd(S.R6, S.R14)
        -- 0x0001150c BEQ
        if S.R15 == S.R0 then S.pc = 0x113e8 else S.pc = 0x11510 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11504] = 3

EsoDoom.AotBlocks[0x11510] = function(S)
        -- 0x00011510 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00011514 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00011518 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001151c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00011520 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00011524 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00011528 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11510] = 7

EsoDoom.AotBlocks[0x11514] = function(S)
        -- 0x00011514 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00011518 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0001151c LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00011520 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00011524 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00011528 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11514] = 6

EsoDoom.AotBlocks[0x1152c] = function(S)
        -- 0x0001152c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00011530 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00011534 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00011538 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x0001153c ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00011540 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00011544 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1152c] = 7

EsoDoom.AotBlocks[0x11548] = function(S)
        -- 0x00011548 AND
        S.R15 = EsoDoom.BitAnd(S.R14, S.R6)
        -- 0x0001154c BEQ
        if S.R15 == S.R0 then S.pc = 0x113e0 else S.pc = 0x11550 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11548] = 2

EsoDoom.AotBlocks[0x11550] = function(S)
        -- 0x00011550 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00011554 JAL
        S.pc = 0x11514
        return
end
EsoDoom.AotBlockInsnCounts[0x11550] = 2

EsoDoom.AotBlocks[0x11558] = function(S)
        -- 0x00011558 ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0001155c JAL
        S.pc = 0x11500
        return
end
EsoDoom.AotBlockInsnCounts[0x11558] = 2

EsoDoom.AotBlocks[0x11560] = function(S)
        -- 0x00011560 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x116f4 else S.pc = 0x11564 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11560] = 1

EsoDoom.AotBlocks[0x11564] = function(S)
        -- 0x00011564 ANDI
        S.R15 = EsoDoom.BitAnd(S.R6, 0x8)
        -- 0x00011568 BNE
        if S.R15 ~= S.R0 then S.pc = 0x11510 else S.pc = 0x1156c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11564] = 2

EsoDoom.AotBlocks[0x1156c] = function(S)
        -- 0x0001156c LW
        S.R31 = S.mem[(S.R8 + (0))] or 0
        -- 0x00011570 LW
        S.R30 = S.mem[(S.R8 + (4))] or 0
        -- 0x00011574 ADDI
        S.R13 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00011578 SUB
        S.R15 = BitAnd((S.R29 - S.R31), 0xFFFFFFFF)
        -- 0x0001157c MUL
        do local a = S.R15; local b = S.R30
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00011580 SUB
        S.R30 = BitAnd((S.R30 - S.R28), 0xFFFFFFFF)
        -- 0x00011584 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x00011588 DIV
        do local a = S.R15; local b = S.R30; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x0001158c ADD
        S.R15 = BitAnd((S.R15 + S.R31), 0xFFFFFFFF)
        -- 0x00011590 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x00011594 SLT
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = (a < b) and 1 or 0 end
        -- 0x00011598 SLTIU
        S.R13 = (S.R13 < 0x1) and 1 or 0
        -- 0x0001159c SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000115a0 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x115d0 else S.pc = 0x115a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1156c] = 14

EsoDoom.AotBlocks[0x11594] = function(S)
        -- 0x00011594 SLT
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = (a < b) and 1 or 0 end
        -- 0x00011598 SLTIU
        S.R13 = (S.R13 < 0x1) and 1 or 0
        -- 0x0001159c SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x000115a0 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x115d0 else S.pc = 0x115a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11594] = 4

EsoDoom.AotBlocks[0x115a0] = function(S)
        -- 0x000115a0 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x115d0 else S.pc = 0x115a4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x115a0] = 1

EsoDoom.AotBlocks[0x115a4] = function(S)
        -- 0x000115a4 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x000115a8 AND
        S.R15 = EsoDoom.BitAnd(S.R14, S.R6)
        -- 0x000115ac BEQ
        if S.R15 == S.R0 then S.pc = 0x114a0 else S.pc = 0x115b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x115a4] = 3

EsoDoom.AotBlocks[0x115b0] = function(S)
        -- 0x000115b0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000115b4 JAL
        S.pc = 0x11514
        return
end
EsoDoom.AotBlockInsnCounts[0x115b0] = 2

EsoDoom.AotBlocks[0x115b8] = function(S)
        -- 0x000115b8 BNE
        if S.R6 ~= S.R0 then S.pc = 0x116d4 else S.pc = 0x115bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x115b8] = 1

EsoDoom.AotBlocks[0x115bc] = function(S)
        -- 0x000115bc SLTI
        do local a = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          S.R14 = (a < (1)) and 1 or 0 end
        -- 0x000115c0 SW
        S.mem[(S.R8 + (0))] = S.R0
        -- 0x000115c4 SW
        S.mem[(S.R8 + (4))] = S.R0
        -- 0x000115c8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000115cc ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000115d0 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11548 else S.pc = 0x115d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x115bc] = 6

EsoDoom.AotBlocks[0x115d0] = function(S)
        -- 0x000115d0 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11548 else S.pc = 0x115d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x115d0] = 1

EsoDoom.AotBlocks[0x115d4] = function(S)
        -- 0x000115d4 ORI
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, 0x2), 0xFFFFFFFF)
        -- 0x000115d8 AND
        S.R15 = EsoDoom.BitAnd(S.R14, S.R6)
        -- 0x000115dc BEQ
        if S.R15 == S.R0 then S.pc = 0x11498 else S.pc = 0x115e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x115d4] = 3

EsoDoom.AotBlocks[0x115e0] = function(S)
        -- 0x000115e0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000115e4 JAL
        S.pc = 0x11514
        return
end
EsoDoom.AotBlockInsnCounts[0x115e0] = 2

EsoDoom.AotBlocks[0x115e8] = function(S)
        -- 0x000115e8 SW
        S.mem[(S.R8 + (0))] = S.R15
        -- 0x000115ec SW
        S.mem[(S.R8 + (4))] = S.R13
        -- 0x000115f0 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000115f4 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x115a0 else S.pc = 0x115f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x115e8] = 4

EsoDoom.AotBlocks[0x115f8] = function(S)
        -- 0x000115f8 JAL
        S.pc = 0x11594
        return
end
EsoDoom.AotBlockInsnCounts[0x115f8] = 1

EsoDoom.AotBlocks[0x115fc] = function(S)
        -- 0x000115fc ANDI
        S.R5 = EsoDoom.BitAnd(S.R6, 0x2)
        -- 0x00011600 BEQ
        if S.R5 == S.R0 then S.pc = 0x115b8 else S.pc = 0x11604 end
        return
end
EsoDoom.AotBlockInsnCounts[0x115fc] = 2

EsoDoom.AotBlocks[0x11604] = function(S)
        -- 0x00011604 LW
        S.R30 = S.mem[(S.R8 + (4))] or 0
        -- 0x00011608 LW
        S.R31 = S.mem[(S.R8 + (0))] or 0
        -- 0x0001160c LW
        S.R29 = S.mem[(S.R8 + (8))] or 0
        -- 0x00011610 LW
        S.R28 = S.mem[(S.R8 + (12))] or 0
        -- 0x00011614 ADDI
        S.R5 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00011618 ADDI
        S.R14 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0001161c SUB
        S.R15 = BitAnd((S.R17 - S.R31), 0xFFFFFFFF)
        -- 0x00011620 SUB
        S.R13 = BitAnd((S.R28 - S.R30), 0xFFFFFFFF)
        -- 0x00011624 MUL
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00011628 SUB
        S.R31 = BitAnd((S.R29 - S.R31), 0xFFFFFFFF)
        -- 0x0001162c ADDI
        S.R15 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00011630 DIV
        do local a = S.R13; local b = S.R31; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R13 = r end
        -- 0x00011634 ADD
        S.R13 = BitAnd((S.R13 + S.R30), 0xFFFFFFFF)
        -- 0x00011638 JAL
        S.pc = 0x1146c
        return
end
EsoDoom.AotBlockInsnCounts[0x11604] = 14

EsoDoom.AotBlocks[0x11610] = function(S)
        -- 0x00011610 LW
        S.R28 = S.mem[(S.R8 + (12))] or 0
        -- 0x00011614 ADDI
        S.R5 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00011618 ADDI
        S.R14 = BitAnd((S.R6 + (0)), 0xFFFFFFFF)
        -- 0x0001161c SUB
        S.R15 = BitAnd((S.R17 - S.R31), 0xFFFFFFFF)
        -- 0x00011620 SUB
        S.R13 = BitAnd((S.R28 - S.R30), 0xFFFFFFFF)
        -- 0x00011624 MUL
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00011628 SUB
        S.R31 = BitAnd((S.R29 - S.R31), 0xFFFFFFFF)
        -- 0x0001162c ADDI
        S.R15 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00011630 DIV
        do local a = S.R13; local b = S.R31; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R13 = r end
        -- 0x00011634 ADD
        S.R13 = BitAnd((S.R13 + S.R30), 0xFFFFFFFF)
        -- 0x00011638 JAL
        S.pc = 0x1146c
        return
end
EsoDoom.AotBlockInsnCounts[0x11610] = 11

EsoDoom.AotBlocks[0x1161c] = function(S)
        -- 0x0001161c SUB
        S.R15 = BitAnd((S.R17 - S.R31), 0xFFFFFFFF)
        -- 0x00011620 SUB
        S.R13 = BitAnd((S.R28 - S.R30), 0xFFFFFFFF)
        -- 0x00011624 MUL
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00011628 SUB
        S.R31 = BitAnd((S.R29 - S.R31), 0xFFFFFFFF)
        -- 0x0001162c ADDI
        S.R15 = BitAnd((S.R17 + (0)), 0xFFFFFFFF)
        -- 0x00011630 DIV
        do local a = S.R13; local b = S.R31; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R13 = r end
        -- 0x00011634 ADD
        S.R13 = BitAnd((S.R13 + S.R30), 0xFFFFFFFF)
        -- 0x00011638 JAL
        S.pc = 0x1146c
        return
end
EsoDoom.AotBlockInsnCounts[0x1161c] = 8

EsoDoom.AotBlocks[0x1163c] = function(S)
        -- 0x0001163c ADDI
        S.R14 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x00011640 JAL
        S.pc = 0x11500
        return
end
EsoDoom.AotBlockInsnCounts[0x1163c] = 2

EsoDoom.AotBlocks[0x11644] = function(S)
        -- 0x00011644 ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00011648 ADDI
        S.R6 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001164c JAL
        S.pc = 0x113b4
        return
end
EsoDoom.AotBlockInsnCounts[0x11644] = 3

EsoDoom.AotBlocks[0x11650] = function(S)
        -- 0x00011650 ADDI
        S.R6 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00011654 JAL
        S.pc = 0x113c4
        return
end
EsoDoom.AotBlockInsnCounts[0x11650] = 2

EsoDoom.AotBlocks[0x11658] = function(S)
        -- 0x00011658 BLT
        do local a = S.R29; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11510 else S.pc = 0x1165c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11658] = 1

EsoDoom.AotBlocks[0x1165c] = function(S)
        -- 0x0001165c ADDI
        S.R6 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00011660 JAL
        S.pc = 0x113b8
        return
end
EsoDoom.AotBlockInsnCounts[0x1165c] = 2

EsoDoom.AotBlocks[0x11664] = function(S)
        -- 0x00011664 BLT
        do local a = S.R29; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11510 else S.pc = 0x11668 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11664] = 1

EsoDoom.AotBlocks[0x11668] = function(S)
        -- 0x00011668 ADDI
        S.R6 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x0001166c JAL
        S.pc = 0x113b8
        return
end
EsoDoom.AotBlockInsnCounts[0x11668] = 2

EsoDoom.AotBlocks[0x11670] = function(S)
        -- 0x00011670 ADDI
        S.R6 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00011674 JAL
        S.pc = 0x113cc
        return
end
EsoDoom.AotBlockInsnCounts[0x11670] = 2

EsoDoom.AotBlocks[0x11678] = function(S)
        -- 0x00011678 SLT
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x0001167c SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x00011680 SLLI
        S.R6 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00011684 JAL
        S.pc = 0x11480
        return
end
EsoDoom.AotBlockInsnCounts[0x11678] = 4

EsoDoom.AotBlocks[0x11688] = function(S)
        -- 0x00011688 SW
        S.mem[(S.R8 + (0))] = S.R0
        -- 0x0001168c SW
        S.mem[(S.R8 + (4))] = S.R14
        -- 0x00011690 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11560 else S.pc = 0x11694 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11688] = 3

EsoDoom.AotBlocks[0x11694] = function(S)
        -- 0x00011694 SLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R14 = (a < b) and 1 or 0 end
        -- 0x00011698 SLTIU
        S.R14 = (S.R14 < 0x1) and 1 or 0
        -- 0x0001169c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000116a0 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000116a4 JAL
        S.pc = 0x115d0
        return
end
EsoDoom.AotBlockInsnCounts[0x11694] = 5

EsoDoom.AotBlocks[0x116a8] = function(S)
        -- 0x000116a8 BGE
        do local a = S.R0; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x116e8 else S.pc = 0x116ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x116a8] = 1

EsoDoom.AotBlocks[0x116ac] = function(S)
        -- 0x000116ac ANDI
        S.R15 = EsoDoom.BitAnd(S.R5, 0x8)
        -- 0x000116b0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x11510 else S.pc = 0x116b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x116ac] = 2

EsoDoom.AotBlocks[0x116b4] = function(S)
        -- 0x000116b4 ADDI
        S.R6 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000116b8 BEQ
        if S.R5 == S.R0 then S.pc = 0x113fc else S.pc = 0x116bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x116b4] = 2

EsoDoom.AotBlocks[0x116bc] = function(S)
        -- 0x000116bc ADDI
        S.R28 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x000116c0 ADDI
        S.R29 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000116c4 ADDI
        S.R14 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x000116c8 JAL
        S.pc = 0x114b4
        return
end
EsoDoom.AotBlockInsnCounts[0x116bc] = 4

EsoDoom.AotBlocks[0x116cc] = function(S)
        -- 0x000116cc ADDI
        S.R6 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000116d0 JAL
        S.pc = 0x113d4
        return
end
EsoDoom.AotBlockInsnCounts[0x116cc] = 2

EsoDoom.AotBlocks[0x116d4] = function(S)
        -- 0x000116d4 LW
        S.R30 = S.mem[(S.R8 + (4))] or 0
        -- 0x000116d8 LW
        S.R31 = S.mem[(S.R8 + (0))] or 0
        -- 0x000116dc LW
        S.R29 = S.mem[(S.R8 + (8))] or 0
        -- 0x000116e0 LW
        S.R28 = S.mem[(S.R8 + (12))] or 0
        -- 0x000116e4 JAL
        S.pc = 0x114c4
        return
end
EsoDoom.AotBlockInsnCounts[0x116d4] = 5

EsoDoom.AotBlocks[0x116e8] = function(S)
        -- 0x000116e8 ADDI
        S.R14 = BitAnd((S.R5 + (0)), 0xFFFFFFFF)
        -- 0x000116ec ADDI
        S.R6 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000116f0 JAL
        S.pc = 0x11504
        return
end
EsoDoom.AotBlockInsnCounts[0x116e8] = 3

EsoDoom.AotBlocks[0x116f4] = function(S)
        -- 0x000116f4 ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000116f8 JAL
        S.pc = 0x115d4
        return
end
EsoDoom.AotBlockInsnCounts[0x116f4] = 2

EsoDoom.AotBlocks[0x116fc] = function(S)
        -- 0x000116fc LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00011700 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11734 else S.pc = 0x11704 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x116fc] = 2

EsoDoom.AotBlocks[0x11704] = function(S)
        -- 0x00011704 LW
        S.R13 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x00011708 BGE
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11734 else S.pc = 0x1170c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11704] = 2

EsoDoom.AotBlocks[0x1170c] = function(S)
        -- 0x0001170c LW
        S.R16 = S.mem[(S.R10 + (4))] or 0
        -- 0x00011710 BLT
        do local a = S.R16; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11734 else S.pc = 0x11714 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1170c] = 2

EsoDoom.AotBlocks[0x11714] = function(S)
        -- 0x00011714 LW
        S.R14 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x00011718 BGE
        do local a = S.R16; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11734 else S.pc = 0x1171c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11714] = 2

EsoDoom.AotBlocks[0x1171c] = function(S)
        -- 0x0001171c LW
        S.R12 = S.mem[(S.R10 + (8))] or 0
        -- 0x00011720 BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11734 else S.pc = 0x11724 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1171c] = 2

EsoDoom.AotBlocks[0x11724] = function(S)
        -- 0x00011724 BGE
        do local a = S.R12; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11734 else S.pc = 0x11728 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11724] = 1

EsoDoom.AotBlocks[0x11728] = function(S)
        -- 0x00011728 LW
        S.R13 = S.mem[(S.R10 + (12))] or 0
        -- 0x0001172c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11734 else S.pc = 0x11730 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11728] = 2

EsoDoom.AotBlocks[0x11730] = function(S)
        -- 0x00011730 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11754 else S.pc = 0x11734 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11730] = 1

EsoDoom.AotBlocks[0x11734] = function(S)
        -- 0x00011734 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00011738 LW
        S.R12 = S.mem[(S.R3 + (-1312))] or 0
        -- 0x0001173c LW
        S.R10 = S.mem[(S.R14 + (12))] or 0
        -- 0x00011740 LUI
        S.R11 = 0x64000
        -- 0x00011744 ADDI
        S.R14 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00011748 ADDI
        S.R11 = BitAnd((S.R11 + (-1688)), 0xFFFFFFFF)
        -- 0x0001174c SW
        S.mem[(S.R3 + (-1312))] = S.R14
        -- 0x00011750 JAL
        S.pc = 0x523dc
        return
end
EsoDoom.AotBlockInsnCounts[0x11734] = 8

EsoDoom.AotBlocks[0x11754] = function(S)
        -- 0x00011754 ANDI
        S.R14 = EsoDoom.BitAnd(S.R11, 0xff)
        -- 0x00011758 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0001175c ADDI
        S.R11 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00011760 JAL
        S.pc = 0x4b9c0
        return
end
EsoDoom.AotBlockInsnCounts[0x11754] = 4

EsoDoom.AotBlocks[0x11764] = function(S)
        -- 0x00011764 ADDI
        S.R2 = BitAnd((S.R2 + (-96)), 0xFFFFFFFF)
        -- 0x00011768 SW
        S.mem[(S.R2 + (84))] = S.R9
        -- 0x0001176c SW
        S.mem[(S.R2 + (80))] = S.R18
        -- 0x00011770 SW
        S.mem[(S.R2 + (92))] = S.R1
        -- 0x00011774 SW
        S.mem[(S.R2 + (88))] = S.R8
        -- 0x00011778 SW
        S.mem[(S.R2 + (76))] = S.R19
        -- 0x0001177c SW
        S.mem[(S.R2 + (64))] = S.R22
        -- 0x00011780 SW
        S.mem[(S.R2 + (8))] = S.R11
        -- 0x00011784 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00011788 ADDI
        S.R18 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0001178c BNE
        if S.R10 ~= S.R0 then S.pc = 0x11820 else S.pc = 0x11790 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11764] = 11

EsoDoom.AotBlocks[0x11790] = function(S)
        -- 0x00011790 LUI
        S.R8 = 0x484000
        -- 0x00011794 ADDI
        S.R8 = BitAnd((S.R8 + (412)), 0xFFFFFFFF)
        -- 0x00011798 ADDI
        S.R22 = BitAnd((S.R8 + (112)), 0xFFFFFFFF)
        -- 0x0001179c ADDI
        S.R19 = BitAnd((S.R3 + (856)), 0xFFFFFFFF)
        -- 0x000117a0 JAL
        S.pc = 0x117ac
        return
end
EsoDoom.AotBlockInsnCounts[0x11790] = 5

EsoDoom.AotBlocks[0x117a4] = function(S)
        -- 0x000117a4 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x000117a8 BEQ
        if S.R22 == S.R8 then S.pc = 0x11800 else S.pc = 0x117ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x117a4] = 2

EsoDoom.AotBlocks[0x117ac] = function(S)
        -- 0x000117ac LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x000117b0 LW
        S.R13 = S.mem[(S.R8 + (8))] or 0
        -- 0x000117b4 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x000117b8 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000117bc ADD
        S.R12 = BitAnd((S.R18 + S.R12), 0xFFFFFFFF)
        -- 0x000117c0 ADD
        S.R13 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x000117c4 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x000117c8 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x000117cc ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000117d0 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000117d4 SW
        S.mem[(S.R2 + (20))] = S.R12
        -- 0x000117d8 SW
        S.mem[(S.R2 + (24))] = S.R13
        -- 0x000117dc SW
        S.mem[(S.R2 + (28))] = S.R14
        -- 0x000117e0 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x000117e4 JAL
        S.R1 = 0x117e8
        S.pc = 0x11164
        return
end
EsoDoom.AotBlockInsnCounts[0x117ac] = 15

EsoDoom.AotBlocks[0x117e8] = function(S)
        -- 0x000117e8 BEQ
        if S.R10 == S.R0 then S.pc = 0x117a4 else S.pc = 0x117ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x117e8] = 1

EsoDoom.AotBlocks[0x117ec] = function(S)
        -- 0x000117ec LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x000117f0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000117f4 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x000117f8 JAL
        S.R1 = 0x117fc
        S.pc = 0x116fc
        return
end
EsoDoom.AotBlockInsnCounts[0x117ec] = 4

EsoDoom.AotBlocks[0x117fc] = function(S)
        -- 0x000117fc BNE
        if S.R22 ~= S.R8 then S.pc = 0x117ac else S.pc = 0x11800 end
        return
end
EsoDoom.AotBlockInsnCounts[0x117fc] = 1

EsoDoom.AotBlocks[0x11800] = function(S)
        -- 0x00011800 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x00011804 LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x00011808 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0001180c LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x00011810 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x00011814 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x00011818 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x0001181c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11800] = 8

EsoDoom.AotBlocks[0x11820] = function(S)
        -- 0x00011820 SW
        S.mem[(S.R2 + (48))] = S.R26
        -- 0x00011824 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 19), 0xFFFFFFFF)
        -- 0x00011828 LUI
        S.R26 = 0x6e000
        -- 0x0001182c LUI
        S.R15 = 0x484000
        -- 0x00011830 SLLI
        S.R22 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x00011834 ADDI
        S.R26 = BitAnd((S.R26 + (-1292)), 0xFFFFFFFF)
        -- 0x00011838 SW
        S.mem[(S.R2 + (68))] = S.R21
        -- 0x0001183c ADDI
        S.R21 = BitAnd((S.R15 + (412)), 0xFFFFFFFF)
        -- 0x00011840 ADD
        S.R15 = BitAnd((S.R26 + S.R22), 0xFFFFFFFF)
        -- 0x00011844 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00011848 ADDI
        S.R15 = BitAnd((S.R3 + (856)), 0xFFFFFFFF)
        -- 0x0001184c SW
        S.mem[(S.R2 + (56))] = S.R24
        -- 0x00011850 SW
        S.mem[(S.R2 + (60))] = S.R23
        -- 0x00011854 SW
        S.mem[(S.R2 + (52))] = S.R25
        -- 0x00011858 SW
        S.mem[(S.R2 + (44))] = S.R27
        -- 0x0001185c SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00011860 JAL
        S.pc = 0x11874
        return
end
EsoDoom.AotBlockInsnCounts[0x11820] = 17

EsoDoom.AotBlocks[0x11864] = function(S)
        -- 0x00011864 LUI
        S.R15 = 0x484000
        -- 0x00011868 ADDI
        S.R21 = BitAnd((S.R21 + (16)), 0xFFFFFFFF)
        -- 0x0001186c ADDI
        S.R15 = BitAnd((S.R15 + (524)), 0xFFFFFFFF)
        -- 0x00011870 BEQ
        if S.R15 == S.R21 then S.pc = 0x11978 else S.pc = 0x11874 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11864] = 4

EsoDoom.AotBlocks[0x11874] = function(S)
        -- 0x00011874 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00011878 LW
        S.R19 = S.mem[(S.R21 + (0))] or 0
        -- 0x0001187c LW
        S.R25 = S.mem[(S.R21 + (4))] or 0
        -- 0x00011880 ADD
        S.R14 = BitAnd((S.R14 + S.R22), 0xFFFFFFFF)
        -- 0x00011884 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00011888 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001188c JAL
        S.R1 = 0x11890
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x11874] = 7

EsoDoom.AotBlocks[0x11880] = function(S)
        -- 0x00011880 ADD
        S.R14 = BitAnd((S.R14 + S.R22), 0xFFFFFFFF)
        -- 0x00011884 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x00011888 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001188c JAL
        S.R1 = 0x11890
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x11880] = 4

EsoDoom.AotBlocks[0x11890] = function(S)
        -- 0x00011890 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00011894 ADDI
        S.R27 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00011898 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x0001189c LW
        S.R23 = S.mem[(S.R15 + (0))] or 0
        -- 0x000118a0 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000118a4 JAL
        S.R1 = 0x118a8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x11890] = 6

EsoDoom.AotBlocks[0x118a8] = function(S)
        -- 0x000118a8 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000118ac SUB
        S.R27 = BitAnd((S.R27 - S.R10), 0xFFFFFFFF)
        -- 0x000118b0 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000118b4 JAL
        S.R1 = 0x118b8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x118a8] = 4

EsoDoom.AotBlocks[0x118b8] = function(S)
        -- 0x000118b8 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000118bc ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000118c0 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000118c4 ADD
        S.R14 = BitAnd((S.R14 + S.R22), 0xFFFFFFFF)
        -- 0x000118c8 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x000118cc ADD
        S.R27 = BitAnd((S.R9 + S.R27), 0xFFFFFFFF)
        -- 0x000118d0 JAL
        S.R1 = 0x118d4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x118b8] = 7

EsoDoom.AotBlocks[0x118d4] = function(S)
        -- 0x000118d4 LW
        S.R12 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000118d8 LW
        S.R26 = S.mem[(S.R21 + (8))] or 0
        -- 0x000118dc ADD
        S.R14 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x000118e0 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x000118e4 LW
        S.R11 = S.mem[(S.R12 + (0))] or 0
        -- 0x000118e8 LW
        S.R8 = S.mem[(S.R21 + (12))] or 0
        -- 0x000118ec ADDI
        S.R10 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000118f0 ADD
        S.R19 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x000118f4 JAL
        S.R1 = 0x118f8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x118d4] = 9

EsoDoom.AotBlocks[0x118f8] = function(S)
        -- 0x000118f8 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x000118fc ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00011900 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00011904 JAL
        S.R1 = 0x11908
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x118f8] = 4

EsoDoom.AotBlocks[0x11908] = function(S)
        -- 0x00011908 ADDI
        S.R11 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x0001190c SUB
        S.R25 = BitAnd((S.R25 - S.R10), 0xFFFFFFFF)
        -- 0x00011910 ADDI
        S.R10 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x00011914 JAL
        S.R1 = 0x11918
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x11908] = 4

EsoDoom.AotBlocks[0x11918] = function(S)
        -- 0x00011918 LW
        S.R12 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0001191c ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00011920 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00011924 ADD
        S.R12 = BitAnd((S.R12 + S.R22), 0xFFFFFFFF)
        -- 0x00011928 LW
        S.R11 = S.mem[(S.R12 + (0))] or 0
        -- 0x0001192c ADD
        S.R25 = BitAnd((S.R9 + S.R25), 0xFFFFFFFF)
        -- 0x00011930 JAL
        S.R1 = 0x11934
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x11918] = 7

EsoDoom.AotBlocks[0x11934] = function(S)
        -- 0x00011934 LW
        S.R11 = S.mem[(S.R2 + (4))] or 0
        -- 0x00011938 ADD
        S.R23 = BitAnd((S.R23 + S.R10), 0xFFFFFFFF)
        -- 0x0001193c ADD
        S.R23 = BitAnd((S.R23 + S.R18), 0xFFFFFFFF)
        -- 0x00011940 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00011944 SW
        S.mem[(S.R2 + (24))] = S.R25
        -- 0x00011948 SW
        S.mem[(S.R2 + (16))] = S.R27
        -- 0x0001194c SW
        S.mem[(S.R2 + (20))] = S.R19
        -- 0x00011950 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00011954 JAL
        S.R1 = 0x11958
        S.pc = 0x11164
        return
end
EsoDoom.AotBlockInsnCounts[0x11934] = 9

EsoDoom.AotBlocks[0x11958] = function(S)
        -- 0x00011958 BEQ
        if S.R10 == S.R0 then S.pc = 0x11864 else S.pc = 0x1195c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11958] = 1

EsoDoom.AotBlocks[0x1195c] = function(S)
        -- 0x0001195c LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00011960 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x00011964 ADDI
        S.R21 = BitAnd((S.R21 + (16)), 0xFFFFFFFF)
        -- 0x00011968 JAL
        S.R1 = 0x1196c
        S.pc = 0x116fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1195c] = 4

EsoDoom.AotBlocks[0x1196c] = function(S)
        -- 0x0001196c LUI
        S.R15 = 0x484000
        -- 0x00011970 ADDI
        S.R15 = BitAnd((S.R15 + (524)), 0xFFFFFFFF)
        -- 0x00011974 BNE
        if S.R15 ~= S.R21 then S.pc = 0x11874 else S.pc = 0x11978 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1196c] = 3

EsoDoom.AotBlocks[0x11978] = function(S)
        -- 0x00011978 LW
        S.R1 = S.mem[(S.R2 + (92))] or 0
        -- 0x0001197c LW
        S.R8 = S.mem[(S.R2 + (88))] or 0
        -- 0x00011980 LW
        S.R21 = S.mem[(S.R2 + (68))] or 0
        -- 0x00011984 LW
        S.R23 = S.mem[(S.R2 + (60))] or 0
        -- 0x00011988 LW
        S.R24 = S.mem[(S.R2 + (56))] or 0
        -- 0x0001198c LW
        S.R25 = S.mem[(S.R2 + (52))] or 0
        -- 0x00011990 LW
        S.R26 = S.mem[(S.R2 + (48))] or 0
        -- 0x00011994 LW
        S.R27 = S.mem[(S.R2 + (44))] or 0
        -- 0x00011998 LW
        S.R9 = S.mem[(S.R2 + (84))] or 0
        -- 0x0001199c LW
        S.R18 = S.mem[(S.R2 + (80))] or 0
        -- 0x000119a0 LW
        S.R19 = S.mem[(S.R2 + (76))] or 0
        -- 0x000119a4 LW
        S.R22 = S.mem[(S.R2 + (64))] or 0
        -- 0x000119a8 ADDI
        S.R2 = BitAnd((S.R2 + (96)), 0xFFFFFFFF)
        -- 0x000119ac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11978] = 14

EsoDoom.AotBlocks[0x119b0] = function(S)
        -- 0x000119b0 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000119b4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000119b8 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000119bc ADDI
        S.R9 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000119c0 ADDI
        S.R11 = BitAnd((S.R3 + (856)), 0xFFFFFFFF)
        -- 0x000119c4 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000119c8 JAL
        S.R1 = 0x119cc
        S.pc = 0x11164
        return
end
EsoDoom.AotBlockInsnCounts[0x119b0] = 7

EsoDoom.AotBlocks[0x119cc] = function(S)
        -- 0x000119cc BNE
        if S.R10 ~= S.R0 then S.pc = 0x119e4 else S.pc = 0x119d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x119cc] = 1

EsoDoom.AotBlocks[0x119d0] = function(S)
        -- 0x000119d0 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000119d4 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000119d8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000119dc ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000119e0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x119d0] = 5

EsoDoom.AotBlocks[0x119e4] = function(S)
        -- 0x000119e4 ADDI
        S.R8 = BitAnd((S.R3 + (856)), 0xFFFFFFFF)
        -- 0x000119e8 LW
        S.R10 = S.mem[(S.R8 + (0))] or 0
        -- 0x000119ec BLT
        do local a = S.R10; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11a38 else S.pc = 0x119f0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x119e4] = 3

EsoDoom.AotBlocks[0x119f0] = function(S)
        -- 0x000119f0 LW
        S.R15 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x000119f4 BGE
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11a38 else S.pc = 0x119f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x119f0] = 2

EsoDoom.AotBlocks[0x119f8] = function(S)
        -- 0x000119f8 LW
        S.R11 = S.mem[(S.R8 + (4))] or 0
        -- 0x000119fc BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11a38 else S.pc = 0x11a00 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x119f8] = 2

EsoDoom.AotBlocks[0x11a00] = function(S)
        -- 0x00011a00 LW
        S.R14 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x00011a04 BGE
        do local a = S.R11; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11a38 else S.pc = 0x11a08 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11a00] = 2

EsoDoom.AotBlocks[0x11a08] = function(S)
        -- 0x00011a08 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x00011a0c BLT
        do local a = S.R12; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11a38 else S.pc = 0x11a10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11a08] = 2

EsoDoom.AotBlocks[0x11a10] = function(S)
        -- 0x00011a10 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11a38 else S.pc = 0x11a14 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11a10] = 1

EsoDoom.AotBlocks[0x11a14] = function(S)
        -- 0x00011a14 LW
        S.R13 = S.mem[(S.R8 + (12))] or 0
        -- 0x00011a18 BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11a38 else S.pc = 0x11a1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11a14] = 2

EsoDoom.AotBlocks[0x11a1c] = function(S)
        -- 0x00011a1c BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11a38 else S.pc = 0x11a20 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11a1c] = 1

EsoDoom.AotBlocks[0x11a20] = function(S)
        -- 0x00011a20 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00011a24 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00011a28 ANDI
        S.R14 = EsoDoom.BitAnd(S.R9, 0xff)
        -- 0x00011a2c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00011a30 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00011a34 JAL
        S.pc = 0x4b9c0
        return
end
EsoDoom.AotBlockInsnCounts[0x11a20] = 6

EsoDoom.AotBlocks[0x11a38] = function(S)
        -- 0x00011a38 LW
        S.R14 = S.mem[(S.R3 + (-1332))] or 0
        -- 0x00011a3c LW
        S.R12 = S.mem[(S.R3 + (-1312))] or 0
        -- 0x00011a40 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00011a44 LW
        S.R10 = S.mem[(S.R14 + (12))] or 0
        -- 0x00011a48 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00011a4c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00011a50 ADDI
        S.R14 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00011a54 LUI
        S.R11 = 0x64000
        -- 0x00011a58 SW
        S.mem[(S.R3 + (-1312))] = S.R14
        -- 0x00011a5c ADDI
        S.R11 = BitAnd((S.R11 + (-1688)), 0xFFFFFFFF)
        -- 0x00011a60 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00011a64 JAL
        S.pc = 0x523dc
        return
end
EsoDoom.AotBlockInsnCounts[0x11a38] = 12

EsoDoom.AotBlocks[0x11a3c] = function(S)
        -- 0x00011a3c LW
        S.R12 = S.mem[(S.R3 + (-1312))] or 0
        -- 0x00011a40 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00011a44 LW
        S.R10 = S.mem[(S.R14 + (12))] or 0
        -- 0x00011a48 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00011a4c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00011a50 ADDI
        S.R14 = BitAnd((S.R12 + (1)), 0xFFFFFFFF)
        -- 0x00011a54 LUI
        S.R11 = 0x64000
        -- 0x00011a58 SW
        S.mem[(S.R3 + (-1312))] = S.R14
        -- 0x00011a5c ADDI
        S.R11 = BitAnd((S.R11 + (-1688)), 0xFFFFFFFF)
        -- 0x00011a60 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00011a64 JAL
        S.pc = 0x523dc
        return
end
EsoDoom.AotBlockInsnCounts[0x11a3c] = 11

EsoDoom.AotBlocks[0x11a68] = function(S)
        -- 0x00011a68 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00011a6c SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00011a70 LW
        S.R14 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00011a74 LW
        S.R15 = S.mem[(S.R3 + (-248))] or 0
        -- 0x00011a78 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00011a7c SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00011a80 SUB
        S.R15 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00011a84 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00011a88 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00011a8c SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00011a90 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00011a94 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00011a98 SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00011a9c SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x00011aa0 SLLI
        S.R13 = BitAnd((S.R15 * 512), 0xFFFFFFFF)
        -- 0x00011aa4 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00011aa8 BEQ
        if S.R13 == S.R0 then S.pc = 0x11be8 else S.pc = 0x11aac end
        return
end
EsoDoom.AotBlockInsnCounts[0x11a68] = 17

EsoDoom.AotBlocks[0x11aac] = function(S)
        -- 0x00011aac LUI
        S.R13 = 0x80800000
        -- 0x00011ab0 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00011ab4 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00011ab8 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11c04 else S.pc = 0x11abc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11aac] = 4

EsoDoom.AotBlocks[0x11abc] = function(S)
        -- 0x00011abc LUI
        S.R9 = 0x800000
        -- 0x00011ac0 SUB
        S.R9 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x00011ac4 ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x00011ac8 LW
        S.R8 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x00011acc LW
        S.R19 = S.mem[(S.R3 + (-1240))] or 0
        -- 0x00011ad0 LW
        S.R20 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x00011ad4 ADD
        S.R19 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x00011ad8 SW
        S.mem[(S.R2 + (4))] = S.R8
        -- 0x00011adc SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00011ae0 ADD
        S.R20 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x00011ae4 BGE
        do local a = S.R9; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11b40 else S.pc = 0x11ae8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11abc] = 11

EsoDoom.AotBlocks[0x11ac8] = function(S)
        -- 0x00011ac8 LW
        S.R8 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x00011acc LW
        S.R19 = S.mem[(S.R3 + (-1240))] or 0
        -- 0x00011ad0 LW
        S.R20 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x00011ad4 ADD
        S.R19 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x00011ad8 SW
        S.mem[(S.R2 + (4))] = S.R8
        -- 0x00011adc SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00011ae0 ADD
        S.R20 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x00011ae4 BGE
        do local a = S.R9; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11b40 else S.pc = 0x11ae8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11ac8] = 8

EsoDoom.AotBlocks[0x11ae8] = function(S)
        -- 0x00011ae8 ADDI
        S.R8 = BitAnd((S.R3 + (856)), 0xFFFFFFFF)
        -- 0x00011aec LUI
        S.R19 = 0x800000
        -- 0x00011af0 JAL
        S.pc = 0x11afc
        return
end
EsoDoom.AotBlockInsnCounts[0x11ae8] = 3

EsoDoom.AotBlocks[0x11af4] = function(S)
        -- 0x00011af4 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00011af8 BGE
        do local a = S.R9; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11b28 else S.pc = 0x11afc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11af4] = 2

EsoDoom.AotBlocks[0x11afc] = function(S)
        -- 0x00011afc ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00011b00 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00011b04 SW
        S.mem[(S.R2 + (0))] = S.R9
        -- 0x00011b08 SW
        S.mem[(S.R2 + (8))] = S.R9
        -- 0x00011b0c JAL
        S.R1 = 0x11b10
        S.pc = 0x11164
        return
end
EsoDoom.AotBlockInsnCounts[0x11afc] = 5

EsoDoom.AotBlocks[0x11b10] = function(S)
        -- 0x00011b10 BEQ
        if S.R10 == S.R0 then S.pc = 0x11af4 else S.pc = 0x11b14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11b10] = 1

EsoDoom.AotBlocks[0x11b14] = function(S)
        -- 0x00011b14 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00011b18 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00011b1c ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00011b20 JAL
        S.R1 = 0x11b24
        S.pc = 0x116fc
        return
end
EsoDoom.AotBlockInsnCounts[0x11b14] = 4

EsoDoom.AotBlocks[0x11b24] = function(S)
        -- 0x00011b24 BLT
        do local a = S.R9; local b = S.R20
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11afc else S.pc = 0x11b28 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11b24] = 1

EsoDoom.AotBlocks[0x11b28] = function(S)
        -- 0x00011b28 LW
        S.R8 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x00011b2c LW
        S.R14 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x00011b30 LW
        S.R20 = S.mem[(S.R3 + (-1236))] or 0
        -- 0x00011b34 LW
        S.R19 = S.mem[(S.R3 + (-1240))] or 0
        -- 0x00011b38 ADD
        S.R20 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x00011b3c ADD
        S.R19 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x00011b40 LW
        S.R15 = S.mem[(S.R3 + (-252))] or 0
        -- 0x00011b44 SUB
        S.R15 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00011b48 SLLI
        S.R13 = BitAnd((S.R15 * 512), 0xFFFFFFFF)
        -- 0x00011b4c BEQ
        if S.R13 == S.R0 then S.pc = 0x11b6c else S.pc = 0x11b50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11b28] = 10

EsoDoom.AotBlocks[0x11b40] = function(S)
        -- 0x00011b40 LW
        S.R15 = S.mem[(S.R3 + (-252))] or 0
        -- 0x00011b44 SUB
        S.R15 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00011b48 SLLI
        S.R13 = BitAnd((S.R15 * 512), 0xFFFFFFFF)
        -- 0x00011b4c BEQ
        if S.R13 == S.R0 then S.pc = 0x11b6c else S.pc = 0x11b50 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11b40] = 4

EsoDoom.AotBlocks[0x11b50] = function(S)
        -- 0x00011b50 LUI
        S.R13 = 0x80800000
        -- 0x00011b54 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00011b58 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x00011b5c BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11bf0 else S.pc = 0x11b60 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11b50] = 4

EsoDoom.AotBlocks[0x11b60] = function(S)
        -- 0x00011b60 LUI
        S.R13 = 0x800000
        -- 0x00011b64 SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00011b68 ADD
        S.R8 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00011b6c SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00011b70 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00011b74 BGE
        do local a = S.R8; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11bb8 else S.pc = 0x11b78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11b60] = 6

EsoDoom.AotBlocks[0x11b6c] = function(S)
        -- 0x00011b6c SW
        S.mem[(S.R2 + (0))] = S.R14
        -- 0x00011b70 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00011b74 BGE
        do local a = S.R8; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11bb8 else S.pc = 0x11b78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11b6c] = 3

EsoDoom.AotBlocks[0x11b78] = function(S)
        -- 0x00011b78 ADDI
        S.R9 = BitAnd((S.R3 + (856)), 0xFFFFFFFF)
        -- 0x00011b7c LUI
        S.R20 = 0x800000
        -- 0x00011b80 JAL
        S.pc = 0x11b8c
        return
end
EsoDoom.AotBlockInsnCounts[0x11b78] = 3

EsoDoom.AotBlocks[0x11b84] = function(S)
        -- 0x00011b84 ADD
        S.R8 = BitAnd((S.R8 + S.R20), 0xFFFFFFFF)
        -- 0x00011b88 BGE
        do local a = S.R8; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11bb8 else S.pc = 0x11b8c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11b84] = 2

EsoDoom.AotBlocks[0x11b8c] = function(S)
        -- 0x00011b8c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00011b90 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x00011b94 SW
        S.mem[(S.R2 + (4))] = S.R8
        -- 0x00011b98 SW
        S.mem[(S.R2 + (12))] = S.R8
        -- 0x00011b9c JAL
        S.R1 = 0x11ba0
        S.pc = 0x11164
        return
end
EsoDoom.AotBlockInsnCounts[0x11b8c] = 5

EsoDoom.AotBlocks[0x11ba0] = function(S)
        -- 0x00011ba0 BEQ
        if S.R10 == S.R0 then S.pc = 0x11b84 else S.pc = 0x11ba4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11ba0] = 1

EsoDoom.AotBlocks[0x11ba4] = function(S)
        -- 0x00011ba4 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00011ba8 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00011bac ADD
        S.R8 = BitAnd((S.R8 + S.R20), 0xFFFFFFFF)
        -- 0x00011bb0 JAL
        S.R1 = 0x11bb4
        S.pc = 0x116fc
        return
end
EsoDoom.AotBlockInsnCounts[0x11ba4] = 4

EsoDoom.AotBlocks[0x11bb4] = function(S)
        -- 0x00011bb4 BLT
        do local a = S.R8; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11b8c else S.pc = 0x11bb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11bb4] = 1

EsoDoom.AotBlocks[0x11bb8] = function(S)
        -- 0x00011bb8 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00011bbc LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00011bc0 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00011bc4 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00011bc8 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00011bcc LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00011bd0 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00011bd4 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00011bd8 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00011bdc LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x00011be0 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00011be4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11bb8] = 12

EsoDoom.AotBlocks[0x11be8] = function(S)
        -- 0x00011be8 ADDI
        S.R9 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00011bec JAL
        S.pc = 0x11ac8
        return
end
EsoDoom.AotBlockInsnCounts[0x11be8] = 2

EsoDoom.AotBlocks[0x11bf0] = function(S)
        -- 0x00011bf0 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00011bf4 LUI
        S.R13 = 0xff800000
        -- 0x00011bf8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00011bfc ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00011c00 JAL
        S.pc = 0x11b60
        return
end
EsoDoom.AotBlockInsnCounts[0x11bf0] = 5

EsoDoom.AotBlocks[0x11c04] = function(S)
        -- 0x00011c04 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00011c08 LUI
        S.R13 = 0xff800000
        -- 0x00011c0c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00011c10 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00011c14 JAL
        S.pc = 0x11abc
        return
end
EsoDoom.AotBlockInsnCounts[0x11c04] = 5

EsoDoom.AotBlocks[0x11c18] = function(S)
        -- 0x00011c18 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00011c1c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00011c20 LW
        S.R16 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00011c24 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00011c28 BGE
        do local a = S.R0; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11d2c else S.pc = 0x11c2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11c18] = 5

EsoDoom.AotBlocks[0x11c2c] = function(S)
        -- 0x00011c2c SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00011c30 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00011c34 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00011c38 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00011c3c SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00011c40 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00011c44 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x00011c48 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00011c4c ADDI
        S.R22 = BitAnd((S.R3 + (840)), 0xFFFFFFFF)
        -- 0x00011c50 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00011c54 ADDI
        S.R19 = BitAnd((S.R0 + (39)), 0xFFFFFFFF)
        -- 0x00011c58 JAL
        S.pc = 0x11c98
        return
end
EsoDoom.AotBlockInsnCounts[0x11c2c] = 12

EsoDoom.AotBlocks[0x11c5c] = function(S)
        -- 0x00011c5c ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x80)
        -- 0x00011c60 BNE
        if S.R13 ~= S.R0 then S.pc = 0x11c90 else S.pc = 0x11c64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11c5c] = 2

EsoDoom.AotBlocks[0x11c64] = function(S)
        -- 0x00011c64 LW
        S.R13 = S.mem[(S.R15 + (52))] or 0
        -- 0x00011c68 BEQ
        if S.R13 == S.R0 then S.pc = 0x11d64 else S.pc = 0x11c6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11c64] = 2

EsoDoom.AotBlocks[0x11c6c] = function(S)
        -- 0x00011c6c LH
        do local a = S.R15 + (18); local m = a % 4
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
        -- 0x00011c70 BEQ
        if S.R12 == S.R19 then S.pc = 0x11db0 else S.pc = 0x11c74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11c6c] = 2

EsoDoom.AotBlocks[0x11c74] = function(S)
        -- 0x00011c74 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x20)
        -- 0x00011c78 BEQ
        if S.R14 == S.R0 then S.pc = 0x11d3c else S.pc = 0x11c7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11c74] = 2

EsoDoom.AotBlocks[0x11c7c] = function(S)
        -- 0x00011c7c LW
        S.R11 = S.mem[(S.R3 + (-1196))] or 0
        -- 0x00011c80 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00011c84 ADDI
        S.R11 = BitAnd((S.R11 + (176)), 0xFFFFFFFF)
        -- 0x00011c88 JAL
        S.R1 = 0x11c8c
        S.pc = 0x119b0
        return
end
EsoDoom.AotBlockInsnCounts[0x11c7c] = 4

EsoDoom.AotBlocks[0x11c8c] = function(S)
        -- 0x00011c8c LW
        S.R16 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00011c90 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00011c94 BGE
        do local a = S.R8; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11d0c else S.pc = 0x11c98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11c8c] = 3

EsoDoom.AotBlocks[0x11c90] = function(S)
        -- 0x00011c90 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00011c94 BGE
        do local a = S.R8; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x11d0c else S.pc = 0x11c98 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11c90] = 2

EsoDoom.AotBlocks[0x11c98] = function(S)
        -- 0x00011c98 LW
        S.R15 = S.mem[(S.R3 + (-216))] or 0
        -- 0x00011c9c SLLI
        S.R14 = BitAnd((S.R8 * 64), 0xFFFFFFFF)
        -- 0x00011ca0 LW
        S.R11 = S.mem[(S.R3 + (-1168))] or 0
        -- 0x00011ca4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00011ca8 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00011cac LW
        S.R13 = S.mem[(S.R15 + (4))] or 0
        -- 0x00011cb0 LH
        do local a = S.R15 + (16); local m = a % 4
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
        -- 0x00011cb4 LW
        S.R10 = S.mem[(S.R12 + (0))] or 0
        -- 0x00011cb8 LW
        S.R12 = S.mem[(S.R12 + (4))] or 0
        -- 0x00011cbc SW
        S.mem[(S.R3 + (840))] = S.R10
        -- 0x00011cc0 SW
        S.mem[(S.R22 + (4))] = S.R12
        -- 0x00011cc4 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x00011cc8 LW
        S.R13 = S.mem[(S.R13 + (4))] or 0
        -- 0x00011ccc SW
        S.mem[(S.R22 + (8))] = S.R12
        -- 0x00011cd0 SW
        S.mem[(S.R22 + (12))] = S.R13
        -- 0x00011cd4 BNE
        if S.R11 ~= S.R0 then S.pc = 0x11c64 else S.pc = 0x11cd8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11c98] = 16

EsoDoom.AotBlocks[0x11cd8] = function(S)
        -- 0x00011cd8 ANDI
        S.R13 = EsoDoom.BitAnd(S.R14, 0x100)
        -- 0x00011cdc BNE
        if S.R13 ~= S.R0 then S.pc = 0x11c5c else S.pc = 0x11ce0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11cd8] = 2

EsoDoom.AotBlocks[0x11ce0] = function(S)
        -- 0x00011ce0 LW
        S.R15 = S.mem[(S.R3 + (-1300))] or 0
        -- 0x00011ce4 LW
        S.R15 = S.mem[(S.R15 + (68))] or 0
        -- 0x00011ce8 BEQ
        if S.R15 == S.R0 then S.pc = 0x11c90 else S.pc = 0x11cec end
        return
end
EsoDoom.AotBlockInsnCounts[0x11ce0] = 3

EsoDoom.AotBlocks[0x11cec] = function(S)
        -- 0x00011cec ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x80)
        -- 0x00011cf0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x11c90 else S.pc = 0x11cf4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11cec] = 2

EsoDoom.AotBlocks[0x11cf4] = function(S)
        -- 0x00011cf4 ADDI
        S.R11 = BitAnd((S.R0 + (99)), 0xFFFFFFFF)
        -- 0x00011cf8 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00011cfc JAL
        S.R1 = 0x11d00
        S.pc = 0x119b0
        return
end
EsoDoom.AotBlockInsnCounts[0x11cf4] = 3

EsoDoom.AotBlocks[0x11d00] = function(S)
        -- 0x00011d00 LW
        S.R16 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00011d04 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00011d08 BLT
        do local a = S.R8; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x11c98 else S.pc = 0x11d0c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x11d00] = 3

EsoDoom.AotBlocks[0x11d0c] = function(S)
        -- 0x00011d0c LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00011d10 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00011d14 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00011d18 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00011d1c LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00011d20 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00011d24 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00011d28 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x00011d2c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00011d30 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00011d34 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00011d38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11d0c] = 12

EsoDoom.AotBlocks[0x11d2c] = function(S)
        -- 0x00011d2c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00011d30 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00011d34 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00011d38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11d2c] = 4

EsoDoom.AotBlocks[0x11d3c] = function(S)
        -- 0x00011d3c LW
        S.R15 = S.mem[(S.R15 + (48))] or 0
        -- 0x00011d40 LW
        S.R12 = S.mem[(S.R13 + (0))] or 0
        -- 0x00011d44 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00011d48 BEQ
        if S.R12 == S.R14 then S.pc = 0x11d88 else S.pc = 0x11d4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11d3c] = 4

EsoDoom.AotBlocks[0x11d4c] = function(S)
        -- 0x00011d4c LW
        S.R11 = S.mem[(S.R3 + (-1196))] or 0
        -- 0x00011d50 ADDI
        S.R10 = BitAnd((S.R3 + (840)), 0xFFFFFFFF)
        -- 0x00011d54 ADDI
        S.R11 = BitAnd((S.R11 + (64)), 0xFFFFFFFF)
        -- 0x00011d58 JAL
        S.R1 = 0x11d5c
        S.pc = 0x119b0
        return
end
EsoDoom.AotBlockInsnCounts[0x11d4c] = 4

EsoDoom.AotBlocks[0x11d5c] = function(S)
        -- 0x00011d5c LW
        S.R16 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00011d60 JAL
        S.pc = 0x11c90
        return
end
EsoDoom.AotBlockInsnCounts[0x11d5c] = 2

EsoDoom.AotBlocks[0x11d64] = function(S)
        -- 0x00011d64 ADDI
        S.R11 = BitAnd((S.R3 + (856)), 0xFFFFFFFF)
        -- 0x00011d68 ADDI
        S.R10 = BitAnd((S.R3 + (840)), 0xFFFFFFFF)
        -- 0x00011d6c SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x00011d70 LW
        S.R25 = S.mem[(S.R3 + (-1196))] or 0
        -- 0x00011d74 JAL
        S.R1 = 0x11d78
        S.pc = 0x11164
        return
end
EsoDoom.AotBlockInsnCounts[0x11d64] = 5

EsoDoom.AotBlocks[0x11d78] = function(S)
        -- 0x00011d78 BNE
        if S.R10 ~= S.R0 then S.pc = 0x11ddc else S.pc = 0x11d7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11d78] = 1

EsoDoom.AotBlocks[0x11d7c] = function(S)
        -- 0x00011d7c LW
        S.R16 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00011d80 LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00011d84 JAL
        S.pc = 0x11c90
        return
end
EsoDoom.AotBlockInsnCounts[0x11d7c] = 3

EsoDoom.AotBlocks[0x11d88] = function(S)
        -- 0x00011d88 LW
        S.R14 = S.mem[(S.R13 + (4))] or 0
        -- 0x00011d8c LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x00011d90 BNE
        if S.R14 ~= S.R15 then S.pc = 0x11dc4 else S.pc = 0x11d94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11d88] = 3

EsoDoom.AotBlocks[0x11d94] = function(S)
        -- 0x00011d94 BEQ
        if S.R11 == S.R0 then S.pc = 0x11c90 else S.pc = 0x11d98 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11d94] = 1

EsoDoom.AotBlocks[0x11d98] = function(S)
        -- 0x00011d98 LW
        S.R11 = S.mem[(S.R3 + (-1196))] or 0
        -- 0x00011d9c ADDI
        S.R10 = BitAnd((S.R3 + (840)), 0xFFFFFFFF)
        -- 0x00011da0 ADDI
        S.R11 = BitAnd((S.R11 + (96)), 0xFFFFFFFF)
        -- 0x00011da4 JAL
        S.R1 = 0x11da8
        S.pc = 0x119b0
        return
end
EsoDoom.AotBlockInsnCounts[0x11d98] = 4

EsoDoom.AotBlocks[0x11da8] = function(S)
        -- 0x00011da8 LW
        S.R16 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00011dac JAL
        S.pc = 0x11c90
        return
end
EsoDoom.AotBlockInsnCounts[0x11da8] = 2

EsoDoom.AotBlocks[0x11db0] = function(S)
        -- 0x00011db0 ADDI
        S.R11 = BitAnd((S.R0 + (184)), 0xFFFFFFFF)
        -- 0x00011db4 ADDI
        S.R10 = BitAnd((S.R3 + (840)), 0xFFFFFFFF)
        -- 0x00011db8 JAL
        S.R1 = 0x11dbc
        S.pc = 0x119b0
        return
end
EsoDoom.AotBlockInsnCounts[0x11db0] = 3

EsoDoom.AotBlocks[0x11dbc] = function(S)
        -- 0x00011dbc LW
        S.R16 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00011dc0 JAL
        S.pc = 0x11c90
        return
end
EsoDoom.AotBlockInsnCounts[0x11dbc] = 2

EsoDoom.AotBlocks[0x11dc4] = function(S)
        -- 0x00011dc4 LW
        S.R11 = S.mem[(S.R3 + (-1196))] or 0
        -- 0x00011dc8 ADDI
        S.R10 = BitAnd((S.R3 + (840)), 0xFFFFFFFF)
        -- 0x00011dcc ADDI
        S.R11 = BitAnd((S.R11 + (231)), 0xFFFFFFFF)
        -- 0x00011dd0 JAL
        S.R1 = 0x11dd4
        S.pc = 0x119b0
        return
end
EsoDoom.AotBlockInsnCounts[0x11dc4] = 4

EsoDoom.AotBlocks[0x11dd4] = function(S)
        -- 0x00011dd4 LW
        S.R16 = S.mem[(S.R3 + (-212))] or 0
        -- 0x00011dd8 JAL
        S.pc = 0x11c90
        return
end
EsoDoom.AotBlockInsnCounts[0x11dd4] = 2

EsoDoom.AotBlocks[0x11ddc] = function(S)
        -- 0x00011ddc ADDI
        S.R11 = BitAnd((S.R25 + (176)), 0xFFFFFFFF)
        -- 0x00011de0 ADDI
        S.R10 = BitAnd((S.R3 + (856)), 0xFFFFFFFF)
        -- 0x00011de4 JAL
        S.R1 = 0x11de8
        S.pc = 0x116fc
        return
end
EsoDoom.AotBlockInsnCounts[0x11ddc] = 3

EsoDoom.AotBlocks[0x11de8] = function(S)
        -- 0x00011de8 JAL
        S.pc = 0x11d7c
        return
end
EsoDoom.AotBlockInsnCounts[0x11de8] = 1

EsoDoom.AotBlocks[0x11dec] = function(S)
        -- 0x00011dec LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00011df0 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00011df4 SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00011df8 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00011dfc BEQ
        if S.R15 == S.R0 then S.pc = 0x11fd4 else S.pc = 0x11e00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11dec] = 5

EsoDoom.AotBlocks[0x11e00] = function(S)
        -- 0x00011e00 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00011e04 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00011e08 BNE
        if S.R15 ~= S.R0 then S.pc = 0x11ecc else S.pc = 0x11e0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11e00] = 3

EsoDoom.AotBlocks[0x11e0c] = function(S)
        -- 0x00011e0c LUI
        S.R8 = 0x498000
        -- 0x00011e10 ADDI
        S.R8 = BitAnd((S.R8 + (980)), 0xFFFFFFFF)
        -- 0x00011e14 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00011e18 BEQ
        if S.R15 == S.R0 then S.pc = 0x12070 else S.pc = 0x11e1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11e0c] = 4

EsoDoom.AotBlocks[0x11e1c] = function(S)
        -- 0x00011e1c LUI
        S.R15 = 0x498000
        -- 0x00011e20 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00011e24 LW
        S.R14 = S.mem[(S.R15 + (60))] or 0
        -- 0x00011e28 BNE
        if S.R14 ~= S.R0 then S.pc = 0x11f04 else S.pc = 0x11e2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11e1c] = 4

EsoDoom.AotBlocks[0x11e2c] = function(S)
        -- 0x00011e2c ADDI
        S.R11 = BitAnd((S.R0 + (112)), 0xFFFFFFFF)
        -- 0x00011e30 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00011e34 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00011e38 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00011e3c LW
        S.R10 = S.mem[(S.R15 + (32))] or 0
        -- 0x00011e40 JAL
        S.R1 = 0x11e44
        S.pc = 0x11764
        return
end
EsoDoom.AotBlockInsnCounts[0x11e2c] = 6

EsoDoom.AotBlocks[0x11e30] = function(S)
        -- 0x00011e30 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00011e34 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00011e38 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00011e3c LW
        S.R10 = S.mem[(S.R15 + (32))] or 0
        -- 0x00011e40 JAL
        S.R1 = 0x11e44
        S.pc = 0x11764
        return
end
EsoDoom.AotBlockInsnCounts[0x11e30] = 5

EsoDoom.AotBlocks[0x11e44] = function(S)
        -- 0x00011e44 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00011e48 BEQ
        if S.R15 == S.R0 then S.pc = 0x12070 else S.pc = 0x11e4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11e44] = 2

EsoDoom.AotBlocks[0x11e4c] = function(S)
        -- 0x00011e4c LW
        S.R14 = S.mem[(S.R3 + (-836))] or 0
        -- 0x00011e50 BNE
        if S.R14 ~= S.R0 then S.pc = 0x11f0c else S.pc = 0x11e54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11e4c] = 2

EsoDoom.AotBlocks[0x11e54] = function(S)
        -- 0x00011e54 LW
        S.R13 = S.mem[(S.R3 + (-1300))] or 0
        -- 0x00011e58 LUI
        S.R14 = 0x498000
        -- 0x00011e5c ADDI
        S.R14 = BitAnd((S.R14 + (116)), 0xFFFFFFFF)
        -- 0x00011e60 BEQ
        if S.R13 == S.R14 then S.pc = 0x11f0c else S.pc = 0x11e64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11e54] = 4

EsoDoom.AotBlocks[0x11e64] = function(S)
        -- 0x00011e64 LW
        S.R14 = S.mem[(S.R3 + (-836))] or 0
        -- 0x00011e68 BNE
        if S.R14 ~= S.R0 then S.pc = 0x11f90 else S.pc = 0x11e6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11e64] = 2

EsoDoom.AotBlocks[0x11e6c] = function(S)
        -- 0x00011e6c LW
        S.R13 = S.mem[(S.R3 + (-1300))] or 0
        -- 0x00011e70 LUI
        S.R14 = 0x498000
        -- 0x00011e74 ADDI
        S.R14 = BitAnd((S.R14 + (404)), 0xFFFFFFFF)
        -- 0x00011e78 BEQ
        if S.R13 == S.R14 then S.pc = 0x11f90 else S.pc = 0x11e7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11e6c] = 4

EsoDoom.AotBlocks[0x11e7c] = function(S)
        -- 0x00011e7c LW
        S.R15 = S.mem[(S.R3 + (-836))] or 0
        -- 0x00011e80 BEQ
        if S.R15 == S.R0 then S.pc = 0x120d0 else S.pc = 0x11e84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11e7c] = 2

EsoDoom.AotBlocks[0x11e84] = function(S)
        -- 0x00011e84 LUI
        S.R8 = 0x498000
        -- 0x00011e88 ADDI
        S.R8 = BitAnd((S.R8 + (980)), 0xFFFFFFFF)
        -- 0x00011e8c LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00011e90 BEQ
        if S.R15 == S.R0 then S.pc = 0x11fc0 else S.pc = 0x11e94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11e84] = 4

EsoDoom.AotBlocks[0x11e8c] = function(S)
        -- 0x00011e8c LW
        S.R15 = S.mem[(S.R8 + (12))] or 0
        -- 0x00011e90 BEQ
        if S.R15 == S.R0 then S.pc = 0x11fc0 else S.pc = 0x11e94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11e8c] = 2

EsoDoom.AotBlocks[0x11e94] = function(S)
        -- 0x00011e94 LUI
        S.R15 = 0x498000
        -- 0x00011e98 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00011e9c LW
        S.R14 = S.mem[(S.R15 + (924))] or 0
        -- 0x00011ea0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x12098 else S.pc = 0x11ea4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11e94] = 4

EsoDoom.AotBlocks[0x11ea4] = function(S)
        -- 0x00011ea4 ADDI
        S.R11 = BitAnd((S.R0 + (176)), 0xFFFFFFFF)
        -- 0x00011ea8 LW
        S.R15 = S.mem[(S.R15 + (864))] or 0
        -- 0x00011eac LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00011eb0 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00011eb4 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00011eb8 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00011ebc LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00011ec0 LW
        S.R10 = S.mem[(S.R15 + (32))] or 0
        -- 0x00011ec4 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00011ec8 JAL
        S.pc = 0x11764
        return
end
EsoDoom.AotBlockInsnCounts[0x11ea4] = 10

EsoDoom.AotBlocks[0x11ea8] = function(S)
        -- 0x00011ea8 LW
        S.R15 = S.mem[(S.R15 + (864))] or 0
        -- 0x00011eac LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00011eb0 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00011eb4 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00011eb8 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00011ebc LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00011ec0 LW
        S.R10 = S.mem[(S.R15 + (32))] or 0
        -- 0x00011ec4 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00011ec8 JAL
        S.pc = 0x11764
        return
end
EsoDoom.AotBlockInsnCounts[0x11ea8] = 9

EsoDoom.AotBlocks[0x11ecc] = function(S)
        -- 0x00011ecc LW
        S.R14 = S.mem[(S.R3 + (-836))] or 0
        -- 0x00011ed0 BNE
        if S.R14 ~= S.R0 then S.pc = 0x11ee4 else S.pc = 0x11ed4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11ecc] = 2

EsoDoom.AotBlocks[0x11ed4] = function(S)
        -- 0x00011ed4 LW
        S.R13 = S.mem[(S.R3 + (-1300))] or 0
        -- 0x00011ed8 LUI
        S.R14 = 0x498000
        -- 0x00011edc ADDI
        S.R14 = BitAnd((S.R14 + (-172)), 0xFFFFFFFF)
        -- 0x00011ee0 BNE
        if S.R13 ~= S.R14 then S.pc = 0x11e4c else S.pc = 0x11ee4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11ed4] = 4

EsoDoom.AotBlocks[0x11ee4] = function(S)
        -- 0x00011ee4 LUI
        S.R8 = 0x498000
        -- 0x00011ee8 ADDI
        S.R8 = BitAnd((S.R8 + (980)), 0xFFFFFFFF)
        -- 0x00011eec LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x00011ef0 BEQ
        if S.R14 == S.R0 then S.pc = 0x11e4c else S.pc = 0x11ef4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11ee4] = 4

EsoDoom.AotBlocks[0x11ef4] = function(S)
        -- 0x00011ef4 LUI
        S.R15 = 0x498000
        -- 0x00011ef8 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00011efc LW
        S.R14 = S.mem[(S.R15 + (60))] or 0
        -- 0x00011f00 BEQ
        if S.R14 == S.R0 then S.pc = 0x11e2c else S.pc = 0x11f04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11ef4] = 4

EsoDoom.AotBlocks[0x11f04] = function(S)
        -- 0x00011f04 ADDI
        S.R11 = BitAnd((S.R0 + (246)), 0xFFFFFFFF)
        -- 0x00011f08 JAL
        S.pc = 0x11e30
        return
end
EsoDoom.AotBlockInsnCounts[0x11f04] = 2

EsoDoom.AotBlocks[0x11f0c] = function(S)
        -- 0x00011f0c LUI
        S.R8 = 0x498000
        -- 0x00011f10 ADDI
        S.R8 = BitAnd((S.R8 + (980)), 0xFFFFFFFF)
        -- 0x00011f14 LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x00011f18 BEQ
        if S.R14 == S.R0 then S.pc = 0x11e64 else S.pc = 0x11f1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11f0c] = 4

EsoDoom.AotBlocks[0x11f10] = function(S)
        -- 0x00011f10 ADDI
        S.R8 = BitAnd((S.R8 + (980)), 0xFFFFFFFF)
        -- 0x00011f14 LW
        S.R14 = S.mem[(S.R8 + (4))] or 0
        -- 0x00011f18 BEQ
        if S.R14 == S.R0 then S.pc = 0x11e64 else S.pc = 0x11f1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11f10] = 3

EsoDoom.AotBlocks[0x11f1c] = function(S)
        -- 0x00011f1c LUI
        S.R15 = 0x498000
        -- 0x00011f20 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00011f24 LW
        S.R14 = S.mem[(S.R15 + (348))] or 0
        -- 0x00011f28 BNE
        if S.R14 ~= S.R0 then S.pc = 0x120a8 else S.pc = 0x11f2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11f1c] = 4

EsoDoom.AotBlocks[0x11f2c] = function(S)
        -- 0x00011f2c ADDI
        S.R11 = BitAnd((S.R0 + (96)), 0xFFFFFFFF)
        -- 0x00011f30 LW
        S.R15 = S.mem[(S.R15 + (288))] or 0
        -- 0x00011f34 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00011f38 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00011f3c LW
        S.R10 = S.mem[(S.R15 + (32))] or 0
        -- 0x00011f40 JAL
        S.R1 = 0x11f44
        S.pc = 0x11764
        return
end
EsoDoom.AotBlockInsnCounts[0x11f2c] = 6

EsoDoom.AotBlocks[0x11f30] = function(S)
        -- 0x00011f30 LW
        S.R15 = S.mem[(S.R15 + (288))] or 0
        -- 0x00011f34 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00011f38 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00011f3c LW
        S.R10 = S.mem[(S.R15 + (32))] or 0
        -- 0x00011f40 JAL
        S.R1 = 0x11f44
        S.pc = 0x11764
        return
end
EsoDoom.AotBlockInsnCounts[0x11f30] = 5

EsoDoom.AotBlocks[0x11f44] = function(S)
        -- 0x00011f44 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00011f48 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1208c else S.pc = 0x11f4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11f44] = 2

EsoDoom.AotBlocks[0x11f4c] = function(S)
        -- 0x00011f4c LW
        S.R15 = S.mem[(S.R8 + (8))] or 0
        -- 0x00011f50 BEQ
        if S.R15 == S.R0 then S.pc = 0x11e8c else S.pc = 0x11f54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11f4c] = 2

EsoDoom.AotBlocks[0x11f54] = function(S)
        -- 0x00011f54 LUI
        S.R15 = 0x498000
        -- 0x00011f58 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00011f5c LW
        S.R14 = S.mem[(S.R15 + (636))] or 0
        -- 0x00011f60 BNE
        if S.R14 ~= S.R0 then S.pc = 0x120a0 else S.pc = 0x11f64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11f54] = 4

EsoDoom.AotBlocks[0x11f64] = function(S)
        -- 0x00011f64 ADDI
        S.R11 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x00011f68 LW
        S.R15 = S.mem[(S.R15 + (576))] or 0
        -- 0x00011f6c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00011f70 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00011f74 LW
        S.R10 = S.mem[(S.R15 + (32))] or 0
        -- 0x00011f78 JAL
        S.R1 = 0x11f7c
        S.pc = 0x11764
        return
end
EsoDoom.AotBlockInsnCounts[0x11f64] = 6

EsoDoom.AotBlocks[0x11f68] = function(S)
        -- 0x00011f68 LW
        S.R15 = S.mem[(S.R15 + (576))] or 0
        -- 0x00011f6c LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00011f70 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00011f74 LW
        S.R10 = S.mem[(S.R15 + (32))] or 0
        -- 0x00011f78 JAL
        S.R1 = 0x11f7c
        S.pc = 0x11764
        return
end
EsoDoom.AotBlockInsnCounts[0x11f68] = 5

EsoDoom.AotBlocks[0x11f7c] = function(S)
        -- 0x00011f7c LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00011f80 BEQ
        if S.R15 == S.R0 then S.pc = 0x11e8c else S.pc = 0x11f84 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11f7c] = 2

EsoDoom.AotBlocks[0x11f84] = function(S)
        -- 0x00011f84 LW
        S.R15 = S.mem[(S.R3 + (-836))] or 0
        -- 0x00011f88 BEQ
        if S.R15 == S.R0 then S.pc = 0x120d0 else S.pc = 0x11f8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x11f84] = 2

EsoDoom.AotBlocks[0x11f8c] = function(S)
        -- 0x00011f8c JAL
        S.pc = 0x11e84
        return
end
EsoDoom.AotBlockInsnCounts[0x11f8c] = 1

EsoDoom.AotBlocks[0x11f90] = function(S)
        -- 0x00011f90 LUI
        S.R8 = 0x498000
        -- 0x00011f94 ADDI
        S.R8 = BitAnd((S.R8 + (980)), 0xFFFFFFFF)
        -- 0x00011f98 LW
        S.R14 = S.mem[(S.R8 + (8))] or 0
        -- 0x00011f9c BEQ
        if S.R14 == S.R0 then S.pc = 0x11e7c else S.pc = 0x11fa0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11f90] = 4

EsoDoom.AotBlocks[0x11fa0] = function(S)
        -- 0x00011fa0 LUI
        S.R15 = 0x498000
        -- 0x00011fa4 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00011fa8 LW
        S.R14 = S.mem[(S.R15 + (636))] or 0
        -- 0x00011fac BNE
        if S.R14 ~= S.R0 then S.pc = 0x120a0 else S.pc = 0x11fb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11fa0] = 4

EsoDoom.AotBlocks[0x11fb0] = function(S)
        -- 0x00011fb0 JAL
        S.pc = 0x11f64
        return
end
EsoDoom.AotBlockInsnCounts[0x11fb0] = 1

EsoDoom.AotBlocks[0x11fb4] = function(S)
        -- 0x00011fb4 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00011fb8 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00011fbc LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00011fc0 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00011fc4 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00011fc8 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00011fcc ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00011fd0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11fb4] = 8

EsoDoom.AotBlocks[0x11fc0] = function(S)
        -- 0x00011fc0 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00011fc4 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00011fc8 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00011fcc ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00011fd0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11fc0] = 5

EsoDoom.AotBlocks[0x11fd4] = function(S)
        -- 0x00011fd4 LW
        S.R15 = S.mem[(S.R3 + (-1300))] or 0
        -- 0x00011fd8 LW
        S.R14 = S.mem[(S.R3 + (-1168))] or 0
        -- 0x00011fdc LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00011fe0 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00011fe4 LW
        S.R10 = S.mem[(S.R15 + (32))] or 0
        -- 0x00011fe8 LW
        S.R9 = S.mem[(S.R15 + (12))] or 0
        -- 0x00011fec LW
        S.R18 = S.mem[(S.R15 + (16))] or 0
        -- 0x00011ff0 BEQ
        if S.R14 == S.R0 then S.pc = 0x120b0 else S.pc = 0x11ff4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11fd4] = 8

EsoDoom.AotBlocks[0x11ff4] = function(S)
        -- 0x00011ff4 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00011ff8 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00011ffc SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00012000 BNE
        if S.R10 ~= S.R0 then S.pc = 0x120e4 else S.pc = 0x12004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x11ff4] = 4

EsoDoom.AotBlocks[0x12000] = function(S)
        -- 0x00012000 BNE
        if S.R10 ~= S.R0 then S.pc = 0x120e4 else S.pc = 0x12004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12000] = 1

EsoDoom.AotBlocks[0x12004] = function(S)
        -- 0x00012004 LUI
        S.R8 = 0x484000
        -- 0x00012008 ADDI
        S.R8 = BitAnd((S.R8 + (156)), 0xFFFFFFFF)
        -- 0x0001200c ADDI
        S.R20 = BitAnd((S.R8 + (256)), 0xFFFFFFFF)
        -- 0x00012010 ADDI
        S.R19 = BitAnd((S.R3 + (856)), 0xFFFFFFFF)
        -- 0x00012014 JAL
        S.pc = 0x12020
        return
end
EsoDoom.AotBlockInsnCounts[0x12004] = 5

EsoDoom.AotBlocks[0x12018] = function(S)
        -- 0x00012018 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x0001201c BEQ
        if S.R20 == S.R8 then S.pc = 0x11fb4 else S.pc = 0x12020 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12018] = 2

EsoDoom.AotBlocks[0x12020] = function(S)
        -- 0x00012020 LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x00012024 LW
        S.R13 = S.mem[(S.R8 + (8))] or 0
        -- 0x00012028 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x0001202c LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x00012030 ADD
        S.R12 = BitAnd((S.R18 + S.R12), 0xFFFFFFFF)
        -- 0x00012034 ADD
        S.R13 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00012038 ADD
        S.R14 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x0001203c ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00012040 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00012044 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00012048 SW
        S.mem[(S.R2 + (20))] = S.R12
        -- 0x0001204c SW
        S.mem[(S.R2 + (24))] = S.R13
        -- 0x00012050 SW
        S.mem[(S.R2 + (28))] = S.R14
        -- 0x00012054 SW
        S.mem[(S.R2 + (16))] = S.R15
        -- 0x00012058 JAL
        S.R1 = 0x1205c
        S.pc = 0x11164
        return
end
EsoDoom.AotBlockInsnCounts[0x12020] = 15

EsoDoom.AotBlocks[0x1205c] = function(S)
        -- 0x0001205c BEQ
        if S.R10 == S.R0 then S.pc = 0x12018 else S.pc = 0x12060 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1205c] = 1

EsoDoom.AotBlocks[0x12060] = function(S)
        -- 0x00012060 ADDI
        S.R11 = BitAnd((S.R0 + (209)), 0xFFFFFFFF)
        -- 0x00012064 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00012068 JAL
        S.R1 = 0x1206c
        S.pc = 0x116fc
        return
end
EsoDoom.AotBlockInsnCounts[0x12060] = 3

EsoDoom.AotBlocks[0x1206c] = function(S)
        -- 0x0001206c JAL
        S.pc = 0x12018
        return
end
EsoDoom.AotBlockInsnCounts[0x1206c] = 1

EsoDoom.AotBlocks[0x12070] = function(S)
        -- 0x00012070 LW
        S.R15 = S.mem[(S.R8 + (4))] or 0
        -- 0x00012074 BEQ
        if S.R15 == S.R0 then S.pc = 0x11f44 else S.pc = 0x12078 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12070] = 2

EsoDoom.AotBlocks[0x12078] = function(S)
        -- 0x00012078 LUI
        S.R15 = 0x498000
        -- 0x0001207c ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00012080 LW
        S.R14 = S.mem[(S.R15 + (348))] or 0
        -- 0x00012084 BNE
        if S.R14 ~= S.R0 then S.pc = 0x120a8 else S.pc = 0x12088 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12078] = 4

EsoDoom.AotBlocks[0x12088] = function(S)
        -- 0x00012088 JAL
        S.pc = 0x11f2c
        return
end
EsoDoom.AotBlockInsnCounts[0x12088] = 1

EsoDoom.AotBlocks[0x1208c] = function(S)
        -- 0x0001208c LW
        S.R14 = S.mem[(S.R3 + (-836))] or 0
        -- 0x00012090 BNE
        if S.R14 ~= S.R0 then S.pc = 0x11f90 else S.pc = 0x12094 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1208c] = 2

EsoDoom.AotBlocks[0x12094] = function(S)
        -- 0x00012094 JAL
        S.pc = 0x11e6c
        return
end
EsoDoom.AotBlockInsnCounts[0x12094] = 1

EsoDoom.AotBlocks[0x12098] = function(S)
        -- 0x00012098 ADDI
        S.R11 = BitAnd((S.R0 + (246)), 0xFFFFFFFF)
        -- 0x0001209c JAL
        S.pc = 0x11ea8
        return
end
EsoDoom.AotBlockInsnCounts[0x12098] = 2

EsoDoom.AotBlocks[0x120a0] = function(S)
        -- 0x000120a0 ADDI
        S.R11 = BitAnd((S.R0 + (246)), 0xFFFFFFFF)
        -- 0x000120a4 JAL
        S.pc = 0x11f68
        return
end
EsoDoom.AotBlockInsnCounts[0x120a0] = 2

EsoDoom.AotBlocks[0x120a8] = function(S)
        -- 0x000120a8 ADDI
        S.R11 = BitAnd((S.R0 + (246)), 0xFFFFFFFF)
        -- 0x000120ac JAL
        S.pc = 0x11f30
        return
end
EsoDoom.AotBlockInsnCounts[0x120a8] = 2

EsoDoom.AotBlocks[0x120b0] = function(S)
        -- 0x000120b0 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x000120b4 ADDI
        S.R13 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000120b8 ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000120bc LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x000120c0 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x000120c4 ADDI
        S.R11 = BitAnd((S.R0 + (209)), 0xFFFFFFFF)
        -- 0x000120c8 ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x000120cc JAL
        S.pc = 0x11764
        return
end
EsoDoom.AotBlockInsnCounts[0x120b0] = 8

EsoDoom.AotBlocks[0x120d0] = function(S)
        -- 0x000120d0 LW
        S.R14 = S.mem[(S.R3 + (-1300))] or 0
        -- 0x000120d4 LUI
        S.R15 = 0x498000
        -- 0x000120d8 ADDI
        S.R15 = BitAnd((S.R15 + (692)), 0xFFFFFFFF)
        -- 0x000120dc BNE
        if S.R14 ~= S.R15 then S.pc = 0x11fc0 else S.pc = 0x120e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x120d0] = 4

EsoDoom.AotBlocks[0x120d8] = function(S)
        -- 0x000120d8 ADDI
        S.R15 = BitAnd((S.R15 + (692)), 0xFFFFFFFF)
        -- 0x000120dc BNE
        if S.R14 ~= S.R15 then S.pc = 0x11fc0 else S.pc = 0x120e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x120d8] = 2

EsoDoom.AotBlocks[0x120e0] = function(S)
        -- 0x000120e0 JAL
        S.pc = 0x11e84
        return
end
EsoDoom.AotBlockInsnCounts[0x120e0] = 1

EsoDoom.AotBlocks[0x120e4] = function(S)
        -- 0x000120e4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R10, 19), 0xFFFFFFFF)
        -- 0x000120e8 LUI
        S.R14 = 0x6e000
        -- 0x000120ec LUI
        S.R8 = 0x484000
        -- 0x000120f0 SLLI
        S.R19 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000120f4 ADDI
        S.R14 = BitAnd((S.R14 + (-1292)), 0xFFFFFFFF)
        -- 0x000120f8 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x000120fc SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00012100 SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00012104 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00012108 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x0001210c ADDI
        S.R8 = BitAnd((S.R8 + (156)), 0xFFFFFFFF)
        -- 0x00012110 ADD
        S.R26 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00012114 ADDI
        S.R25 = BitAnd((S.R3 + (856)), 0xFFFFFFFF)
        -- 0x00012118 JAL
        S.pc = 0x1212c
        return
end
EsoDoom.AotBlockInsnCounts[0x120e4] = 14

EsoDoom.AotBlocks[0x1211c] = function(S)
        -- 0x0001211c LUI
        S.R15 = 0x484000
        -- 0x00012120 ADDI
        S.R8 = BitAnd((S.R8 + (16)), 0xFFFFFFFF)
        -- 0x00012124 ADDI
        S.R15 = BitAnd((S.R15 + (412)), 0xFFFFFFFF)
        -- 0x00012128 BEQ
        if S.R8 == S.R15 then S.pc = 0x1224c else S.pc = 0x1212c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1211c] = 4

EsoDoom.AotBlocks[0x1212c] = function(S)
        -- 0x0001212c LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00012130 LW
        S.R14 = S.mem[(S.R8 + (0))] or 0
        -- 0x00012134 LW
        S.R22 = S.mem[(S.R8 + (4))] or 0
        -- 0x00012138 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0001213c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00012140 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00012144 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00012148 JAL
        S.R1 = 0x1214c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1212c] = 8

EsoDoom.AotBlocks[0x1214c] = function(S)
        -- 0x0001214c LW
        S.R21 = S.mem[(S.R26 + (0))] or 0
        -- 0x00012150 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00012154 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00012158 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001215c JAL
        S.R1 = 0x12160
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1214c] = 5

EsoDoom.AotBlocks[0x12160] = function(S)
        -- 0x00012160 SUB
        S.R13 = BitAnd((S.R23 - S.R10), 0xFFFFFFFF)
        -- 0x00012164 LW
        S.R10 = S.mem[(S.R2 + (8))] or 0
        -- 0x00012168 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001216c SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00012170 JAL
        S.R1 = 0x12174
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x12160] = 5

EsoDoom.AotBlocks[0x12174] = function(S)
        -- 0x00012174 LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00012178 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001217c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00012180 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x00012184 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00012188 JAL
        S.R1 = 0x1218c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x12174] = 6

EsoDoom.AotBlocks[0x1218c] = function(S)
        -- 0x0001218c LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x00012190 LW
        S.R12 = S.mem[(S.R8 + (8))] or 0
        -- 0x00012194 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00012198 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x0001219c LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x000121a0 LW
        S.R22 = S.mem[(S.R8 + (12))] or 0
        -- 0x000121a4 ADD
        S.R14 = BitAnd((S.R23 + S.R10), 0xFFFFFFFF)
        -- 0x000121a8 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x000121ac ADD
        S.R14 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x000121b0 ADDI
        S.R10 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x000121b4 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000121b8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x000121bc SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x000121c0 JAL
        S.R1 = 0x121c4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1218c] = 14

EsoDoom.AotBlocks[0x121bc] = function(S)
        -- 0x000121bc SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x000121c0 JAL
        S.R1 = 0x121c4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x121bc] = 2

EsoDoom.AotBlocks[0x121c4] = function(S)
        -- 0x000121c4 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000121c8 ADDI
        S.R23 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000121cc ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000121d0 JAL
        S.R1 = 0x121d4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x121c4] = 4

EsoDoom.AotBlocks[0x121d4] = function(S)
        -- 0x000121d4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000121d8 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x000121dc SUB
        S.R12 = BitAnd((S.R23 - S.R15), 0xFFFFFFFF)
        -- 0x000121e0 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000121e4 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x000121e8 JAL
        S.R1 = 0x121ec
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x121d4] = 6

EsoDoom.AotBlocks[0x121ec] = function(S)
        -- 0x000121ec LW
        S.R15 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000121f0 ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000121f4 ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x000121f8 ADD
        S.R15 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x000121fc LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00012200 JAL
        S.R1 = 0x12204
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x121ec] = 6

EsoDoom.AotBlocks[0x12204] = function(S)
        -- 0x00012204 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x00012208 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001220c LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00012210 ADD
        S.R15 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x00012214 ADD
        S.R12 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00012218 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x0001221c ADDI
        S.R11 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00012220 ADDI
        S.R10 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00012224 SW
        S.mem[(S.R2 + (24))] = S.R12
        -- 0x00012228 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x0001222c SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x00012230 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x00012234 JAL
        S.R1 = 0x12238
        S.pc = 0x11164
        return
end
EsoDoom.AotBlockInsnCounts[0x12204] = 13

EsoDoom.AotBlocks[0x12238] = function(S)
        -- 0x00012238 BEQ
        if S.R10 == S.R0 then S.pc = 0x1211c else S.pc = 0x1223c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12238] = 1

EsoDoom.AotBlocks[0x1223c] = function(S)
        -- 0x0001223c ADDI
        S.R11 = BitAnd((S.R0 + (209)), 0xFFFFFFFF)
        -- 0x00012240 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00012244 JAL
        S.R1 = 0x12248
        S.pc = 0x116fc
        return
end
EsoDoom.AotBlockInsnCounts[0x1223c] = 3

EsoDoom.AotBlocks[0x12248] = function(S)
        -- 0x00012248 JAL
        S.pc = 0x1211c
        return
end
EsoDoom.AotBlockInsnCounts[0x12248] = 1

EsoDoom.AotBlocks[0x1224c] = function(S)
        -- 0x0001224c LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00012250 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00012254 LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00012258 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001225c LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00012260 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00012264 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00012268 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x0001226c JAL
        S.pc = 0x11fc0
        return
end
EsoDoom.AotBlockInsnCounts[0x1224c] = 9

EsoDoom.AotBlocks[0x12270] = function(S)
        -- 0x00012270 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x00012274 BGE
        do local a = S.R0; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x12558 else S.pc = 0x12278 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12270] = 2

EsoDoom.AotBlocks[0x12278] = function(S)
        -- 0x00012278 ADDI
        S.R2 = BitAnd((S.R2 + (-112)), 0xFFFFFFFF)
        -- 0x0001227c LUI
        S.R15 = 0x6e000
        -- 0x00012280 SW
        S.mem[(S.R2 + (80))] = S.R22
        -- 0x00012284 ADDI
        S.R15 = BitAnd((S.R15 + (-1292)), 0xFFFFFFFF)
        -- 0x00012288 SW
        S.mem[(S.R2 + (108))] = S.R1
        -- 0x0001228c SW
        S.mem[(S.R2 + (104))] = S.R8
        -- 0x00012290 SW
        S.mem[(S.R2 + (100))] = S.R9
        -- 0x00012294 SW
        S.mem[(S.R2 + (96))] = S.R18
        -- 0x00012298 SW
        S.mem[(S.R2 + (92))] = S.R19
        -- 0x0001229c SW
        S.mem[(S.R2 + (88))] = S.R20
        -- 0x000122a0 SW
        S.mem[(S.R2 + (84))] = S.R21
        -- 0x000122a4 SW
        S.mem[(S.R2 + (76))] = S.R23
        -- 0x000122a8 SW
        S.mem[(S.R2 + (72))] = S.R24
        -- 0x000122ac SW
        S.mem[(S.R2 + (68))] = S.R25
        -- 0x000122b0 SW
        S.mem[(S.R2 + (64))] = S.R26
        -- 0x000122b4 SW
        S.mem[(S.R2 + (60))] = S.R27
        -- 0x000122b8 SW
        S.mem[(S.R2 + (16))] = S.R10
        -- 0x000122bc ADDI
        S.R22 = BitAnd((S.R3 + (856)), 0xFFFFFFFF)
        -- 0x000122c0 SW
        S.mem[(S.R2 + (24))] = S.R15
        -- 0x000122c4 SW
        S.mem[(S.R2 + (20))] = S.R0
        -- 0x000122c8 SW
        S.mem[(S.R2 + (28))] = S.R0
        -- 0x000122cc LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000122d0 LW
        S.R13 = S.mem[(S.R2 + (20))] or 0
        -- 0x000122d4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000122d8 LW
        S.R26 = S.mem[(S.R15 + (72))] or 0
        -- 0x000122dc BEQ
        if S.R26 == S.R0 then S.pc = 0x123a8 else S.pc = 0x122e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12278] = 26

EsoDoom.AotBlocks[0x122cc] = function(S)
        -- 0x000122cc LW
        S.R15 = S.mem[(S.R3 + (-192))] or 0
        -- 0x000122d0 LW
        S.R13 = S.mem[(S.R2 + (20))] or 0
        -- 0x000122d4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000122d8 LW
        S.R26 = S.mem[(S.R15 + (72))] or 0
        -- 0x000122dc BEQ
        if S.R26 == S.R0 then S.pc = 0x123a8 else S.pc = 0x122e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x122cc] = 5

EsoDoom.AotBlocks[0x122e0] = function(S)
        -- 0x000122e0 LUI
        S.R24 = 0x484000
        -- 0x000122e4 ADDI
        S.R24 = BitAnd((S.R24 + (156)), 0xFFFFFFFF)
        -- 0x000122e8 LW
        S.R15 = S.mem[(S.R3 + (-1196))] or 0
        -- 0x000122ec LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x000122f0 LW
        S.R20 = S.mem[(S.R26 + (32))] or 0
        -- 0x000122f4 LW
        S.R8 = S.mem[(S.R26 + (12))] or 0
        -- 0x000122f8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000122fc SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00012300 LW
        S.R9 = S.mem[(S.R26 + (16))] or 0
        -- 0x00012304 BNE
        if S.R20 ~= S.R0 then S.pc = 0x12400 else S.pc = 0x12308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x122e0] = 10

EsoDoom.AotBlocks[0x122e8] = function(S)
        -- 0x000122e8 LW
        S.R15 = S.mem[(S.R3 + (-1196))] or 0
        -- 0x000122ec LW
        S.R14 = S.mem[(S.R2 + (16))] or 0
        -- 0x000122f0 LW
        S.R20 = S.mem[(S.R26 + (32))] or 0
        -- 0x000122f4 LW
        S.R8 = S.mem[(S.R26 + (12))] or 0
        -- 0x000122f8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000122fc SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00012300 LW
        S.R9 = S.mem[(S.R26 + (16))] or 0
        -- 0x00012304 BNE
        if S.R20 ~= S.R0 then S.pc = 0x12400 else S.pc = 0x12308 end
        return
end
EsoDoom.AotBlockInsnCounts[0x122e8] = 8

EsoDoom.AotBlocks[0x12308] = function(S)
        -- 0x00012308 LUI
        S.R15 = 0x484000
        -- 0x0001230c ADDI
        S.R21 = BitAnd((S.R15 + (108)), 0xFFFFFFFF)
        -- 0x00012310 JAL
        S.pc = 0x1231c
        return
end
EsoDoom.AotBlockInsnCounts[0x12308] = 3

EsoDoom.AotBlocks[0x12314] = function(S)
        -- 0x00012314 ADDI
        S.R21 = BitAnd((S.R21 + (16)), 0xFFFFFFFF)
        -- 0x00012318 BEQ
        if S.R21 == S.R24 then S.pc = 0x1239c else S.pc = 0x1231c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12314] = 2

EsoDoom.AotBlocks[0x1231c] = function(S)
        -- 0x0001231c LW
        S.R11 = S.mem[(S.R21 + (0))] or 0
        -- 0x00012320 LW
        S.R19 = S.mem[(S.R21 + (4))] or 0
        -- 0x00012324 LUI
        S.R10 = 0x100000
        -- 0x00012328 JAL
        S.R1 = 0x1232c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1231c] = 4

EsoDoom.AotBlocks[0x1232c] = function(S)
        -- 0x0001232c ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00012330 ADD
        S.R18 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x00012334 LUI
        S.R10 = 0x100000
        -- 0x00012338 JAL
        S.R1 = 0x1233c
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1232c] = 4

EsoDoom.AotBlocks[0x1233c] = function(S)
        -- 0x0001233c LW
        S.R11 = S.mem[(S.R21 + (8))] or 0
        -- 0x00012340 LW
        S.R20 = S.mem[(S.R21 + (12))] or 0
        -- 0x00012344 ADD
        S.R25 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00012348 LUI
        S.R10 = 0x100000
        -- 0x0001234c JAL
        S.R1 = 0x12350
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x1233c] = 5

EsoDoom.AotBlocks[0x12350] = function(S)
        -- 0x00012350 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00012354 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00012358 LUI
        S.R10 = 0x100000
        -- 0x0001235c JAL
        S.R1 = 0x12360
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x12350] = 4

EsoDoom.AotBlocks[0x12360] = function(S)
        -- 0x00012360 ADD
        S.R15 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00012364 ADD
        S.R19 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x00012368 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0001236c ADDI
        S.R10 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00012370 SW
        S.mem[(S.R2 + (40))] = S.R19
        -- 0x00012374 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00012378 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0001237c SW
        S.mem[(S.R2 + (44))] = S.R15
        -- 0x00012380 JAL
        S.R1 = 0x12384
        S.pc = 0x11164
        return
end
EsoDoom.AotBlockInsnCounts[0x12360] = 9

EsoDoom.AotBlocks[0x12384] = function(S)
        -- 0x00012384 BEQ
        if S.R10 == S.R0 then S.pc = 0x12314 else S.pc = 0x12388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12384] = 1

EsoDoom.AotBlocks[0x12388] = function(S)
        -- 0x00012388 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001238c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00012390 ADDI
        S.R21 = BitAnd((S.R21 + (16)), 0xFFFFFFFF)
        -- 0x00012394 JAL
        S.R1 = 0x12398
        S.pc = 0x116fc
        return
end
EsoDoom.AotBlockInsnCounts[0x12388] = 4

EsoDoom.AotBlocks[0x12398] = function(S)
        -- 0x00012398 BNE
        if S.R21 ~= S.R24 then S.pc = 0x1231c else S.pc = 0x1239c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12398] = 1

EsoDoom.AotBlocks[0x1239c] = function(S)
        -- 0x0001239c LW
        S.R26 = S.mem[(S.R26 + (24))] or 0
        -- 0x000123a0 BNE
        if S.R26 ~= S.R0 then S.pc = 0x122e8 else S.pc = 0x123a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1239c] = 2

EsoDoom.AotBlocks[0x123a4] = function(S)
        -- 0x000123a4 LW
        S.R14 = S.mem[(S.R3 + (-188))] or 0
        -- 0x000123a8 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x000123ac LW
        S.R13 = S.mem[(S.R2 + (20))] or 0
        -- 0x000123b0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000123b4 ADDI
        S.R13 = BitAnd((S.R13 + (88)), 0xFFFFFFFF)
        -- 0x000123b8 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x000123bc SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x000123c0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x122cc else S.pc = 0x123c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x123a4] = 8

EsoDoom.AotBlocks[0x123a8] = function(S)
        -- 0x000123a8 LW
        S.R15 = S.mem[(S.R2 + (28))] or 0
        -- 0x000123ac LW
        S.R13 = S.mem[(S.R2 + (20))] or 0
        -- 0x000123b0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000123b4 ADDI
        S.R13 = BitAnd((S.R13 + (88)), 0xFFFFFFFF)
        -- 0x000123b8 SW
        S.mem[(S.R2 + (28))] = S.R15
        -- 0x000123bc SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x000123c0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x122cc else S.pc = 0x123c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x123a8] = 7

EsoDoom.AotBlocks[0x123c4] = function(S)
        -- 0x000123c4 LW
        S.R1 = S.mem[(S.R2 + (108))] or 0
        -- 0x000123c8 LW
        S.R8 = S.mem[(S.R2 + (104))] or 0
        -- 0x000123cc LW
        S.R9 = S.mem[(S.R2 + (100))] or 0
        -- 0x000123d0 LW
        S.R18 = S.mem[(S.R2 + (96))] or 0
        -- 0x000123d4 LW
        S.R19 = S.mem[(S.R2 + (92))] or 0
        -- 0x000123d8 LW
        S.R20 = S.mem[(S.R2 + (88))] or 0
        -- 0x000123dc LW
        S.R21 = S.mem[(S.R2 + (84))] or 0
        -- 0x000123e0 LW
        S.R22 = S.mem[(S.R2 + (80))] or 0
        -- 0x000123e4 LW
        S.R23 = S.mem[(S.R2 + (76))] or 0
        -- 0x000123e8 LW
        S.R24 = S.mem[(S.R2 + (72))] or 0
        -- 0x000123ec LW
        S.R25 = S.mem[(S.R2 + (68))] or 0
        -- 0x000123f0 LW
        S.R26 = S.mem[(S.R2 + (64))] or 0
        -- 0x000123f4 LW
        S.R27 = S.mem[(S.R2 + (60))] or 0
        -- 0x000123f8 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x000123fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x123c4] = 15

EsoDoom.AotBlocks[0x123fc] = function(S)
        -- 0x000123fc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x123fc] = 1

EsoDoom.AotBlocks[0x12400] = function(S)
        -- 0x00012400 LW
        S.R15 = S.mem[(S.R2 + (24))] or 0
        -- 0x00012404 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R20, 19), 0xFFFFFFFF)
        -- 0x00012408 SLLI
        S.R20 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x0001240c ADD
        S.R15 = BitAnd((S.R15 + S.R20), 0xFFFFFFFF)
        -- 0x00012410 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00012414 LUI
        S.R15 = 0x484000
        -- 0x00012418 ADDI
        S.R27 = BitAnd((S.R15 + (108)), 0xFFFFFFFF)
        -- 0x0001241c JAL
        S.pc = 0x12428
        return
end
EsoDoom.AotBlockInsnCounts[0x12400] = 8

EsoDoom.AotBlocks[0x12420] = function(S)
        -- 0x00012420 ADDI
        S.R27 = BitAnd((S.R27 + (16)), 0xFFFFFFFF)
        -- 0x00012424 BEQ
        if S.R24 == S.R27 then S.pc = 0x1239c else S.pc = 0x12428 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12420] = 2

EsoDoom.AotBlocks[0x12428] = function(S)
        -- 0x00012428 LW
        S.R11 = S.mem[(S.R27 + (0))] or 0
        -- 0x0001242c LW
        S.R18 = S.mem[(S.R27 + (4))] or 0
        -- 0x00012430 LUI
        S.R10 = 0x100000
        -- 0x00012434 JAL
        S.R1 = 0x12438
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x12428] = 4

EsoDoom.AotBlocks[0x12438] = function(S)
        -- 0x00012438 ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0001243c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00012440 LUI
        S.R10 = 0x100000
        -- 0x00012444 JAL
        S.R1 = 0x12448
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x12438] = 4

EsoDoom.AotBlocks[0x12448] = function(S)
        -- 0x00012448 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0001244c ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00012450 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00012454 ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x00012458 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001245c JAL
        S.R1 = 0x12460
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x12448] = 6

EsoDoom.AotBlocks[0x12460] = function(S)
        -- 0x00012460 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00012464 ADDI
        S.R18 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00012468 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0001246c LW
        S.R21 = S.mem[(S.R15 + (0))] or 0
        -- 0x00012470 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00012474 JAL
        S.R1 = 0x12478
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x12460] = 6

EsoDoom.AotBlocks[0x12470] = function(S)
        -- 0x00012470 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00012474 JAL
        S.R1 = 0x12478
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x12470] = 2

EsoDoom.AotBlocks[0x12478] = function(S)
        -- 0x00012478 ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x0001247c SUB
        S.R18 = BitAnd((S.R18 - S.R10), 0xFFFFFFFF)
        -- 0x00012480 ADDI
        S.R10 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x00012484 JAL
        S.R1 = 0x12488
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x12478] = 4

EsoDoom.AotBlocks[0x12488] = function(S)
        -- 0x00012488 LW
        S.R14 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0001248c ADDI
        S.R25 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00012490 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00012494 ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x00012498 LW
        S.R11 = S.mem[(S.R14 + (0))] or 0
        -- 0x0001249c ADD
        S.R18 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x000124a0 JAL
        S.R1 = 0x124a4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x12488] = 7

EsoDoom.AotBlocks[0x124a4] = function(S)
        -- 0x000124a4 LW
        S.R11 = S.mem[(S.R27 + (8))] or 0
        -- 0x000124a8 LW
        S.R19 = S.mem[(S.R27 + (12))] or 0
        -- 0x000124ac ADD
        S.R25 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x000124b0 LUI
        S.R10 = 0x100000
        -- 0x000124b4 JAL
        S.R1 = 0x124b8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x124a4] = 5

EsoDoom.AotBlocks[0x124b8] = function(S)
        -- 0x000124b8 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000124bc SW
        S.mem[(S.R2 + (0))] = S.R10
        -- 0x000124c0 LUI
        S.R10 = 0x100000
        -- 0x000124c4 JAL
        S.R1 = 0x124c8
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x124b8] = 4

EsoDoom.AotBlocks[0x124c8] = function(S)
        -- 0x000124c8 LW
        S.R12 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x000124cc SW
        S.mem[(S.R2 + (4))] = S.R10
        -- 0x000124d0 LW
        S.R10 = S.mem[(S.R2 + (0))] or 0
        -- 0x000124d4 ADD
        S.R12 = BitAnd((S.R12 + S.R20), 0xFFFFFFFF)
        -- 0x000124d8 LW
        S.R11 = S.mem[(S.R12 + (0))] or 0
        -- 0x000124dc ADD
        S.R25 = BitAnd((S.R25 + S.R9), 0xFFFFFFFF)
        -- 0x000124e0 JAL
        S.R1 = 0x124e4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x124c8] = 7

EsoDoom.AotBlocks[0x124e4] = function(S)
        -- 0x000124e4 ADDI
        S.R19 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000124e8 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x000124ec ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000124f0 JAL
        S.R1 = 0x124f4
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x124e4] = 4

EsoDoom.AotBlocks[0x124f4] = function(S)
        -- 0x000124f4 SUB
        S.R19 = BitAnd((S.R19 - S.R10), 0xFFFFFFFF)
        -- 0x000124f8 LW
        S.R10 = S.mem[(S.R2 + (0))] or 0
        -- 0x000124fc ADDI
        S.R11 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00012500 ADD
        S.R19 = BitAnd((S.R8 + S.R19), 0xFFFFFFFF)
        -- 0x00012504 JAL
        S.R1 = 0x12508
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x124f4] = 5

EsoDoom.AotBlocks[0x12508] = function(S)
        -- 0x00012508 LW
        S.R12 = S.mem[(S.R3 + (-1360))] or 0
        -- 0x0001250c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00012510 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x00012514 ADD
        S.R12 = BitAnd((S.R12 + S.R20), 0xFFFFFFFF)
        -- 0x00012518 LW
        S.R11 = S.mem[(S.R12 + (0))] or 0
        -- 0x0001251c JAL
        S.R1 = 0x12520
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x12508] = 6

EsoDoom.AotBlocks[0x12520] = function(S)
        -- 0x00012520 ADD
        S.R21 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x00012524 ADD
        S.R21 = BitAnd((S.R21 + S.R9), 0xFFFFFFFF)
        -- 0x00012528 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0001252c ADDI
        S.R10 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00012530 SW
        S.mem[(S.R2 + (40))] = S.R19
        -- 0x00012534 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00012538 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0001253c SW
        S.mem[(S.R2 + (44))] = S.R21
        -- 0x00012540 JAL
        S.R1 = 0x12544
        S.pc = 0x11164
        return
end
EsoDoom.AotBlockInsnCounts[0x12520] = 9

EsoDoom.AotBlocks[0x12524] = function(S)
        -- 0x00012524 ADD
        S.R21 = BitAnd((S.R21 + S.R9), 0xFFFFFFFF)
        -- 0x00012528 ADDI
        S.R11 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0001252c ADDI
        S.R10 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00012530 SW
        S.mem[(S.R2 + (40))] = S.R19
        -- 0x00012534 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00012538 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0001253c SW
        S.mem[(S.R2 + (44))] = S.R21
        -- 0x00012540 JAL
        S.R1 = 0x12544
        S.pc = 0x11164
        return
end
EsoDoom.AotBlockInsnCounts[0x12524] = 8

EsoDoom.AotBlocks[0x12544] = function(S)
        -- 0x00012544 BEQ
        if S.R10 == S.R0 then S.pc = 0x12420 else S.pc = 0x12548 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12544] = 1

EsoDoom.AotBlocks[0x12548] = function(S)
        -- 0x00012548 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001254c ADDI
        S.R10 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00012550 JAL
        S.R1 = 0x12554
        S.pc = 0x116fc
        return
end
EsoDoom.AotBlockInsnCounts[0x12548] = 3

EsoDoom.AotBlocks[0x12554] = function(S)
        -- 0x00012554 JAL
        S.pc = 0x12420
        return
end
EsoDoom.AotBlockInsnCounts[0x12554] = 1

EsoDoom.AotBlocks[0x12558] = function(S)
        -- 0x00012558 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12558] = 1

EsoDoom.AotBlocks[0x1255c] = function(S)
        -- 0x0001255c ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00012560 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00012564 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00012568 ADDI
        S.R8 = BitAnd((S.R3 + (892)), 0xFFFFFFFF)
        -- 0x0001256c SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00012570 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00012574 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00012578 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0001257c SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00012580 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x00012584 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x00012588 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x0001258c SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00012590 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00012594 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00012598 ADDI
        S.R25 = BitAnd((S.R8 + (80)), 0xFFFFFFFF)
        -- 0x0001259c ADDI
        S.R18 = BitAnd((S.R3 + (972)), 0xFFFFFFFF)
        -- 0x000125a0 ADDI
        S.R24 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000125a4 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000125a8 BEQ
        if S.R15 == S.R24 then S.pc = 0x12614 else S.pc = 0x125ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x1255c] = 20

EsoDoom.AotBlocks[0x12560] = function(S)
        -- 0x00012560 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00012564 SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00012568 ADDI
        S.R8 = BitAnd((S.R3 + (892)), 0xFFFFFFFF)
        -- 0x0001256c SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00012570 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00012574 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00012578 SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x0001257c SW
        S.mem[(S.R2 + (24))] = S.R24
        -- 0x00012580 SW
        S.mem[(S.R2 + (20))] = S.R25
        -- 0x00012584 SW
        S.mem[(S.R2 + (16))] = S.R26
        -- 0x00012588 SW
        S.mem[(S.R2 + (12))] = S.R27
        -- 0x0001258c SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00012590 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00012594 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00012598 ADDI
        S.R25 = BitAnd((S.R8 + (80)), 0xFFFFFFFF)
        -- 0x0001259c ADDI
        S.R18 = BitAnd((S.R3 + (972)), 0xFFFFFFFF)
        -- 0x000125a0 ADDI
        S.R24 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000125a4 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000125a8 BEQ
        if S.R15 == S.R24 then S.pc = 0x12614 else S.pc = 0x125ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x12560] = 19

EsoDoom.AotBlocks[0x125a4] = function(S)
        -- 0x000125a4 LW
        S.R15 = S.mem[(S.R8 + (0))] or 0
        -- 0x000125a8 BEQ
        if S.R15 == S.R24 then S.pc = 0x12614 else S.pc = 0x125ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x125a4] = 2

EsoDoom.AotBlocks[0x125ac] = function(S)
        -- 0x000125ac LW
        S.R10 = S.mem[(S.R3 + (-1220))] or 0
        -- 0x000125b0 LW
        S.R11 = S.mem[(S.R3 + (-1784))] or 0
        -- 0x000125b4 SUB
        S.R10 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x000125b8 JAL
        S.R1 = 0x125bc
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x125ac] = 4

EsoDoom.AotBlocks[0x125bc] = function(S)
        -- 0x000125bc LW
        S.R13 = S.mem[(S.R8 + (4))] or 0
        -- 0x000125c0 LW
        S.R14 = S.mem[(S.R3 + (-1224))] or 0
        -- 0x000125c4 LW
        S.R15 = S.mem[(S.R3 + (-1180))] or 0
        -- 0x000125c8 LW
        S.R11 = S.mem[(S.R3 + (-1784))] or 0
        -- 0x000125cc SRAI
        S.R9 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x000125d0 SUB
        S.R10 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x000125d4 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000125d8 LW
        S.R19 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x000125dc JAL
        S.R1 = 0x125e0
        S.pc = 0x1caf8
        return
end
EsoDoom.AotBlockInsnCounts[0x125bc] = 9

EsoDoom.AotBlocks[0x125e0] = function(S)
        -- 0x000125e0 LW
        S.R15 = S.mem[(S.R3 + (-1180))] or 0
        -- 0x000125e4 BLT
        do local a = S.R9; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12614 else S.pc = 0x125e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x125e0] = 2

EsoDoom.AotBlocks[0x125e8] = function(S)
        -- 0x000125e8 LW
        S.R15 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x000125ec SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x000125f0 ADDI
        S.R15 = BitAnd((S.R15 + (-5)), 0xFFFFFFFF)
        -- 0x000125f4 SUB
        S.R19 = BitAnd((S.R19 - S.R10), 0xFFFFFFFF)
        -- 0x000125f8 BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12614 else S.pc = 0x125fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x125e8] = 5

EsoDoom.AotBlocks[0x125f0] = function(S)
        -- 0x000125f0 ADDI
        S.R15 = BitAnd((S.R15 + (-5)), 0xFFFFFFFF)
        -- 0x000125f4 SUB
        S.R19 = BitAnd((S.R19 - S.R10), 0xFFFFFFFF)
        -- 0x000125f8 BLT
        do local a = S.R15; local b = S.R9
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12614 else S.pc = 0x125fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x125f0] = 3

EsoDoom.AotBlocks[0x125fc] = function(S)
        -- 0x000125fc LW
        S.R15 = S.mem[(S.R3 + (-1184))] or 0
        -- 0x00012600 ADD
        S.R11 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00012604 BLT
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12614 else S.pc = 0x12608 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x125fc] = 3

EsoDoom.AotBlocks[0x12608] = function(S)
        -- 0x00012608 LW
        S.R15 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x0001260c ADDI
        S.R15 = BitAnd((S.R15 + (-6)), 0xFFFFFFFF)
        -- 0x00012610 BGE
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1265c else S.pc = 0x12614 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12608] = 3

EsoDoom.AotBlocks[0x12614] = function(S)
        -- 0x00012614 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00012618 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x0001261c BNE
        if S.R8 ~= S.R25 then S.pc = 0x125a4 else S.pc = 0x12620 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12614] = 3

EsoDoom.AotBlocks[0x12620] = function(S)
        -- 0x00012620 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00012624 LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00012628 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x0001262c LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00012630 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00012634 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00012638 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x0001263c LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00012640 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00012644 LW
        S.R24 = S.mem[(S.R2 + (24))] or 0
        -- 0x00012648 LW
        S.R25 = S.mem[(S.R2 + (20))] or 0
        -- 0x0001264c LW
        S.R26 = S.mem[(S.R2 + (16))] or 0
        -- 0x00012650 LW
        S.R27 = S.mem[(S.R2 + (12))] or 0
        -- 0x00012654 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00012658 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12620] = 15

EsoDoom.AotBlocks[0x1265c] = function(S)
        -- 0x0001265c LW
        S.R12 = S.mem[(S.R18 + (0))] or 0
        -- 0x00012660 ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00012664 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00012668 JAL
        S.R1 = 0x1266c
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x1265c] = 4

EsoDoom.AotBlocks[0x1266c] = function(S)
        -- 0x0001266c ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x00012670 BNE
        if S.R8 ~= S.R25 then S.pc = 0x125a4 else S.pc = 0x12674 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1266c] = 2

EsoDoom.AotBlocks[0x12674] = function(S)
        -- 0x00012674 JAL
        S.pc = 0x12620
        return
end
EsoDoom.AotBlockInsnCounts[0x12674] = 1

EsoDoom.AotBlocks[0x12678] = function(S)
        -- 0x00012678 LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x0001267c BNE
        if S.R15 ~= S.R0 then S.pc = 0x12684 else S.pc = 0x12680 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12678] = 2

EsoDoom.AotBlocks[0x12680] = function(S)
        -- 0x00012680 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12680] = 1

EsoDoom.AotBlocks[0x12684] = function(S)
        -- 0x00012684 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00012688 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x0001268c LW
        S.R13 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x00012690 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00012694 LW
        S.R11 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x00012698 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x0001269c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000126a0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000126a4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000126a8 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000126ac JAL
        S.R1 = 0x126b0
        S.pc = 0x4b9f4
        return
end
EsoDoom.AotBlockInsnCounts[0x12684] = 11

EsoDoom.AotBlocks[0x126b0] = function(S)
        -- 0x000126b0 LW
        S.R15 = S.mem[(S.R3 + (-1172))] or 0
        -- 0x000126b4 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1271c else S.pc = 0x126b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x126b0] = 2

EsoDoom.AotBlocks[0x126b8] = function(S)
        -- 0x000126b8 JAL
        S.R1 = 0x126bc
        S.pc = 0x11c18
        return
end
EsoDoom.AotBlockInsnCounts[0x126b8] = 1

EsoDoom.AotBlocks[0x126bc] = function(S)
        -- 0x000126bc JAL
        S.R1 = 0x126c0
        S.pc = 0x11dec
        return
end
EsoDoom.AotBlockInsnCounts[0x126bc] = 1

EsoDoom.AotBlocks[0x126c0] = function(S)
        -- 0x000126c0 LW
        S.R14 = S.mem[(S.R3 + (-1168))] or 0
        -- 0x000126c4 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000126c8 BEQ
        if S.R14 == S.R15 then S.pc = 0x12728 else S.pc = 0x126cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x126c0] = 3

EsoDoom.AotBlocks[0x126cc] = function(S)
        -- 0x000126cc LW
        S.R14 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x000126d0 LW
        S.R15 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x000126d4 ADDI
        S.R12 = BitAnd((S.R0 + (96)), 0xFFFFFFFF)
        -- 0x000126d8 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000126dc SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x000126e0 ADD
        S.R11 = BitAnd((S.R11 + S.R14), 0xFFFFFFFF)
        -- 0x000126e4 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x000126e8 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x000126ec SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 1), 0xFFFFFFFF)
        -- 0x000126f0 JAL
        S.R1 = 0x126f4
        S.pc = 0x4b99c
        return
end
EsoDoom.AotBlockInsnCounts[0x126cc] = 10

EsoDoom.AotBlocks[0x126f4] = function(S)
        -- 0x000126f4 JAL
        S.R1 = 0x126f8
        S.pc = 0x1255c
        return
end
EsoDoom.AotBlockInsnCounts[0x126f4] = 1

EsoDoom.AotBlocks[0x126f8] = function(S)
        -- 0x000126f8 LW
        S.R12 = S.mem[(S.R3 + (-1188))] or 0
        -- 0x000126fc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00012700 LW
        S.R13 = S.mem[(S.R3 + (-1192))] or 0
        -- 0x00012704 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00012708 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x0001270c LW
        S.R11 = S.mem[(S.R3 + (-1184))] or 0
        -- 0x00012710 LW
        S.R10 = S.mem[(S.R3 + (-1180))] or 0
        -- 0x00012714 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00012718 JAL
        S.pc = 0x438b4
        return
end
EsoDoom.AotBlockInsnCounts[0x126f8] = 9

EsoDoom.AotBlocks[0x1270c] = function(S)
        -- 0x0001270c LW
        S.R11 = S.mem[(S.R3 + (-1184))] or 0
        -- 0x00012710 LW
        S.R10 = S.mem[(S.R3 + (-1180))] or 0
        -- 0x00012714 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00012718 JAL
        S.pc = 0x438b4
        return
end
EsoDoom.AotBlockInsnCounts[0x1270c] = 4

EsoDoom.AotBlocks[0x1271c] = function(S)
        -- 0x0001271c ADDI
        S.R10 = BitAnd((S.R0 + (104)), 0xFFFFFFFF)
        -- 0x00012720 JAL
        S.R1 = 0x12724
        S.pc = 0x11a68
        return
end
EsoDoom.AotBlockInsnCounts[0x1271c] = 2

EsoDoom.AotBlocks[0x12724] = function(S)
        -- 0x00012724 JAL
        S.pc = 0x126b8
        return
end
EsoDoom.AotBlockInsnCounts[0x12724] = 1

EsoDoom.AotBlocks[0x12728] = function(S)
        -- 0x00012728 ADDI
        S.R11 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x0001272c ADDI
        S.R10 = BitAnd((S.R0 + (112)), 0xFFFFFFFF)
        -- 0x00012730 JAL
        S.R1 = 0x12734
        S.pc = 0x12270
        return
end
EsoDoom.AotBlockInsnCounts[0x12728] = 3

EsoDoom.AotBlocks[0x12734] = function(S)
        -- 0x00012734 JAL
        S.pc = 0x126cc
        return
end
EsoDoom.AotBlockInsnCounts[0x12734] = 1

EsoDoom.AotBlocks[0x12738] = function(S)
        -- 0x00012738 LW
        S.R15 = S.mem[(S.R3 + (-1148))] or 0
        -- 0x0001273c LW
        S.R11 = S.mem[(S.R10 + (12))] or 0
        -- 0x00012740 LW
        S.R6 = S.mem[(S.R10 + (0))] or 0
        -- 0x00012744 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00012748 LW
        S.R17 = S.mem[(S.R10 + (4))] or 0
        -- 0x0001274c LW
        S.R16 = S.mem[(S.R10 + (8))] or 0
        -- 0x00012750 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00012754 LUI
        S.R14 = 0x492000
        -- 0x00012758 SLLI
        S.R13 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x0001275c ADDI
        S.R14 = BitAnd((S.R14 + (132)), 0xFFFFFFFF)
        -- 0x00012760 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00012764 SW
        S.mem[(S.R14 + (0))] = S.R6
        -- 0x00012768 SW
        S.mem[(S.R14 + (4))] = S.R17
        -- 0x0001276c SW
        S.mem[(S.R14 + (8))] = S.R16
        -- 0x00012770 SW
        S.mem[(S.R14 + (12))] = S.R11
        -- 0x00012774 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00012778 LUI
        S.R13 = 0x80000000
        -- 0x0001277c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00012780 ADDI
        S.R13 = BitAnd((S.R13 + (63)), 0xFFFFFFFF)
        -- 0x00012784 SW
        S.mem[(S.R14 + (16))] = S.R11
        -- 0x00012788 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x0001278c BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x1279c else S.pc = 0x12790 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12738] = 22

EsoDoom.AotBlocks[0x12790] = function(S)
        -- 0x00012790 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00012794 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xffffffc0), 0xFFFFFFFF)
        -- 0x00012798 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0001279c SW
        S.mem[(S.R3 + (-1148))] = S.R15
        -- 0x000127a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12790] = 5

EsoDoom.AotBlocks[0x1279c] = function(S)
        -- 0x0001279c SW
        S.mem[(S.R3 + (-1148))] = S.R15
        -- 0x000127a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1279c] = 2

EsoDoom.AotBlocks[0x127a0] = function(S)
        -- 0x000127a0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x127a0] = 1

EsoDoom.AotBlocks[0x127a4] = function(S)
        -- 0x000127a4 LW
        S.R15 = S.mem[(S.R3 + (-1152))] or 0
        -- 0x000127a8 LW
        S.R14 = S.mem[(S.R3 + (-1148))] or 0
        -- 0x000127ac BEQ
        if S.R15 == S.R14 then S.pc = 0x127f0 else S.pc = 0x127b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x127a4] = 3

EsoDoom.AotBlocks[0x127b0] = function(S)
        -- 0x000127b0 SLLI
        S.R10 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x000127b4 LUI
        S.R13 = 0x80000000
        -- 0x000127b8 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x000127bc LUI
        S.R14 = 0x492000
        -- 0x000127c0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000127c4 ADDI
        S.R13 = BitAnd((S.R13 + (63)), 0xFFFFFFFF)
        -- 0x000127c8 SLLI
        S.R10 = BitAnd((S.R10 * 4), 0xFFFFFFFF)
        -- 0x000127cc ADDI
        S.R14 = BitAnd((S.R14 + (132)), 0xFFFFFFFF)
        -- 0x000127d0 AND
        S.R15 = EsoDoom.BitAnd(S.R15, S.R13)
        -- 0x000127d4 ADD
        S.R10 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000127d8 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x127e8 else S.pc = 0x127dc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x127b0] = 11

EsoDoom.AotBlocks[0x127dc] = function(S)
        -- 0x000127dc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x000127e0 ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xffffffc0), 0xFFFFFFFF)
        -- 0x000127e4 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000127e8 SW
        S.mem[(S.R3 + (-1152))] = S.R15
        -- 0x000127ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x127dc] = 5

EsoDoom.AotBlocks[0x127e8] = function(S)
        -- 0x000127e8 SW
        S.mem[(S.R3 + (-1152))] = S.R15
        -- 0x000127ec JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x127e8] = 2

EsoDoom.AotBlocks[0x127f0] = function(S)
        -- 0x000127f0 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000127f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x127f0] = 2

EsoDoom.AotBlocks[0x127f8] = function(S)
        -- 0x000127f8 ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000127fc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00012800 BEQ
        if S.R11 == S.R15 then S.pc = 0x128bc else S.pc = 0x12804 end
        return
end
EsoDoom.AotBlockInsnCounts[0x127f8] = 3

EsoDoom.AotBlocks[0x12804] = function(S)
        -- 0x00012804 BEQ
        if S.R10 == S.R14 then S.pc = 0x12884 else S.pc = 0x12808 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12804] = 1

EsoDoom.AotBlocks[0x12808] = function(S)
        -- 0x00012808 ADDI
        S.R13 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0001280c BNE
        if S.R10 ~= S.R13 then S.pc = 0x12848 else S.pc = 0x12810 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12808] = 2

EsoDoom.AotBlocks[0x12810] = function(S)
        -- 0x00012810 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00012814 BEQ
        if S.R11 == S.R15 then S.pc = 0x128fc else S.pc = 0x12818 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12810] = 2

EsoDoom.AotBlocks[0x12818] = function(S)
        -- 0x00012818 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x0001281c BNE
        if S.R10 ~= S.R15 then S.pc = 0x12924 else S.pc = 0x12820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12818] = 2

EsoDoom.AotBlocks[0x12820] = function(S)
        -- 0x00012820 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00012824 BEQ
        if S.R11 == S.R15 then S.pc = 0x12914 else S.pc = 0x12828 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12820] = 2

EsoDoom.AotBlocks[0x12828] = function(S)
        -- 0x00012828 BNE
        if S.R11 ~= S.R0 then S.pc = 0x12878 else S.pc = 0x1282c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12828] = 1

EsoDoom.AotBlocks[0x1282c] = function(S)
        -- 0x0001282c ADDI
        S.R15 = BitAnd((S.R0 + (11)), 0xFFFFFFFF)
        -- 0x00012830 LUI
        S.R14 = 0x6b000
        -- 0x00012834 ADDI
        S.R14 = BitAnd((S.R14 + (-1404)), 0xFFFFFFFF)
        -- 0x00012838 SLLI
        S.R15 = BitAnd((S.R15 * 16), 0xFFFFFFFF)
        -- 0x0001283c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00012840 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00012844 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1282c] = 7

EsoDoom.AotBlocks[0x12830] = function(S)
        -- 0x00012830 LUI
        S.R14 = 0x6b000
        -- 0x00012834 ADDI
        S.R14 = BitAnd((S.R14 + (-1404)), 0xFFFFFFFF)
        -- 0x00012838 SLLI
        S.R15 = BitAnd((S.R15 * 16), 0xFFFFFFFF)
        -- 0x0001283c ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00012840 LW
        S.R10 = S.mem[(S.R15 + (12))] or 0
        -- 0x00012844 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12830] = 6

EsoDoom.AotBlocks[0x12848] = function(S)
        -- 0x00012848 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0001284c BEQ
        if S.R10 == S.R14 then S.pc = 0x12874 else S.pc = 0x12850 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12848] = 2

EsoDoom.AotBlocks[0x12850] = function(S)
        -- 0x00012850 BNE
        if S.R10 ~= S.R0 then S.pc = 0x1293c else S.pc = 0x12854 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12850] = 1

EsoDoom.AotBlocks[0x12854] = function(S)
        -- 0x00012854 BEQ
        if S.R11 == S.R13 then S.pc = 0x1290c else S.pc = 0x12858 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12854] = 1

EsoDoom.AotBlocks[0x12858] = function(S)
        -- 0x00012858 BEQ
        if S.R11 == S.R0 then S.pc = 0x12830 else S.pc = 0x1285c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12858] = 1

EsoDoom.AotBlocks[0x1285c] = function(S)
        -- 0x0001285c ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00012860 BNE
        if S.R10 ~= S.R15 then S.pc = 0x12878 else S.pc = 0x12864 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1285c] = 2

EsoDoom.AotBlocks[0x12864] = function(S)
        -- 0x00012864 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00012868 BNE
        if S.R11 ~= S.R15 then S.pc = 0x12878 else S.pc = 0x1286c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12864] = 2

EsoDoom.AotBlocks[0x1286c] = function(S)
        -- 0x0001286c ADDI
        S.R15 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x00012870 JAL
        S.pc = 0x12830
        return
end
EsoDoom.AotBlockInsnCounts[0x1286c] = 2

EsoDoom.AotBlocks[0x12874] = function(S)
        -- 0x00012874 BEQ
        if S.R11 == S.R10 then S.pc = 0x1290c else S.pc = 0x12878 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12874] = 1

EsoDoom.AotBlocks[0x12878] = function(S)
        -- 0x00012878 LUI
        S.R10 = 0x64000
        -- 0x0001287c ADDI
        S.R10 = BitAnd((S.R10 + (-848)), 0xFFFFFFFF)
        -- 0x00012880 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12878] = 3

EsoDoom.AotBlocks[0x12884] = function(S)
        -- 0x00012884 ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00012888 BEQ
        if S.R11 == S.R15 then S.pc = 0x12904 else S.pc = 0x1288c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12884] = 2

EsoDoom.AotBlocks[0x1288c] = function(S)
        -- 0x0001288c ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00012890 BEQ
        if S.R10 == S.R15 then S.pc = 0x128ac else S.pc = 0x12894 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1288c] = 2

EsoDoom.AotBlocks[0x12894] = function(S)
        -- 0x00012894 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00012898 BNE
        if S.R10 ~= S.R15 then S.pc = 0x12818 else S.pc = 0x1289c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12894] = 2

EsoDoom.AotBlocks[0x1289c] = function(S)
        -- 0x0001289c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000128a0 BNE
        if S.R11 ~= S.R15 then S.pc = 0x12878 else S.pc = 0x128a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1289c] = 2

EsoDoom.AotBlocks[0x128a4] = function(S)
        -- 0x000128a4 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000128a8 JAL
        S.pc = 0x12830
        return
end
EsoDoom.AotBlockInsnCounts[0x128a4] = 2

EsoDoom.AotBlocks[0x128ac] = function(S)
        -- 0x000128ac ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000128b0 BNE
        if S.R11 ~= S.R15 then S.pc = 0x12878 else S.pc = 0x128b4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x128ac] = 2

EsoDoom.AotBlocks[0x128b4] = function(S)
        -- 0x000128b4 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000128b8 JAL
        S.pc = 0x12830
        return
end
EsoDoom.AotBlockInsnCounts[0x128b4] = 2

EsoDoom.AotBlocks[0x128bc] = function(S)
        -- 0x000128bc BEQ
        if S.R10 == S.R14 then S.pc = 0x12904 else S.pc = 0x128c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x128bc] = 1

EsoDoom.AotBlocks[0x128c0] = function(S)
        -- 0x000128c0 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000128c4 BEQ
        if S.R10 == S.R15 then S.pc = 0x128fc else S.pc = 0x128c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x128c0] = 2

EsoDoom.AotBlocks[0x128c8] = function(S)
        -- 0x000128c8 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000128cc BEQ
        if S.R10 == S.R14 then S.pc = 0x1291c else S.pc = 0x128d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x128c8] = 2

EsoDoom.AotBlocks[0x128d0] = function(S)
        -- 0x000128d0 BEQ
        if S.R10 == S.R0 then S.pc = 0x12830 else S.pc = 0x128d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x128d0] = 1

EsoDoom.AotBlocks[0x128d4] = function(S)
        -- 0x000128d4 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000128d8 BEQ
        if S.R10 == S.R11 then S.pc = 0x12830 else S.pc = 0x128dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x128d4] = 2

EsoDoom.AotBlocks[0x128dc] = function(S)
        -- 0x000128dc BEQ
        if S.R10 == S.R15 then S.pc = 0x128b4 else S.pc = 0x128e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x128dc] = 1

EsoDoom.AotBlocks[0x128e0] = function(S)
        -- 0x000128e0 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000128e4 BEQ
        if S.R10 == S.R15 then S.pc = 0x12914 else S.pc = 0x128e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x128e0] = 2

EsoDoom.AotBlocks[0x128e8] = function(S)
        -- 0x000128e8 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x000128ec BEQ
        if S.R10 == S.R15 then S.pc = 0x12934 else S.pc = 0x128f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x128e8] = 2

EsoDoom.AotBlocks[0x128f0] = function(S)
        -- 0x000128f0 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000128f4 BNE
        if S.R10 ~= S.R15 then S.pc = 0x12878 else S.pc = 0x128f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x128f0] = 2

EsoDoom.AotBlocks[0x128f8] = function(S)
        -- 0x000128f8 JAL
        S.pc = 0x1286c
        return
end
EsoDoom.AotBlockInsnCounts[0x128f8] = 1

EsoDoom.AotBlocks[0x128fc] = function(S)
        -- 0x000128fc ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00012900 JAL
        S.pc = 0x12830
        return
end
EsoDoom.AotBlockInsnCounts[0x128fc] = 2

EsoDoom.AotBlocks[0x12904] = function(S)
        -- 0x00012904 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00012908 JAL
        S.pc = 0x12830
        return
end
EsoDoom.AotBlockInsnCounts[0x12904] = 2

EsoDoom.AotBlocks[0x1290c] = function(S)
        -- 0x0001290c ADDI
        S.R15 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00012910 JAL
        S.pc = 0x12830
        return
end
EsoDoom.AotBlockInsnCounts[0x1290c] = 2

EsoDoom.AotBlocks[0x12914] = function(S)
        -- 0x00012914 ADDI
        S.R15 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00012918 JAL
        S.pc = 0x12830
        return
end
EsoDoom.AotBlockInsnCounts[0x12914] = 2

EsoDoom.AotBlocks[0x1291c] = function(S)
        -- 0x0001291c ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00012920 JAL
        S.pc = 0x12830
        return
end
EsoDoom.AotBlockInsnCounts[0x1291c] = 2

EsoDoom.AotBlocks[0x12924] = function(S)
        -- 0x00012924 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00012928 BNE
        if S.R10 ~= S.R15 then S.pc = 0x1285c else S.pc = 0x1292c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12924] = 2

EsoDoom.AotBlocks[0x1292c] = function(S)
        -- 0x0001292c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00012930 BNE
        if S.R11 ~= S.R15 then S.pc = 0x12878 else S.pc = 0x12934 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1292c] = 2

EsoDoom.AotBlocks[0x12934] = function(S)
        -- 0x00012934 ADDI
        S.R15 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00012938 JAL
        S.pc = 0x12830
        return
end
EsoDoom.AotBlockInsnCounts[0x12934] = 2

EsoDoom.AotBlocks[0x1293c] = function(S)
        -- 0x0001293c BNE
        if S.R10 ~= S.R15 then S.pc = 0x1288c else S.pc = 0x12940 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1293c] = 1

EsoDoom.AotBlocks[0x12940] = function(S)
        -- 0x00012940 BNE
        if S.R11 ~= S.R0 then S.pc = 0x1285c else S.pc = 0x12944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12940] = 1

EsoDoom.AotBlocks[0x12944] = function(S)
        -- 0x00012944 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00012948 JAL
        S.pc = 0x12830
        return
end
EsoDoom.AotBlockInsnCounts[0x12944] = 2

EsoDoom.AotBlocks[0x1294c] = function(S)
        -- 0x0001294c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1294c] = 1

EsoDoom.AotBlocks[0x12950] = function(S)
        -- 0x00012950 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00012954 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00012958 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0001295c SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00012960 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00012964 LW
        S.R9 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x00012968 LW
        S.R18 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x0001296c JAL
        S.R1 = 0x12970
        S.pc = 0x4b60c
        return
end
EsoDoom.AotBlockInsnCounts[0x12950] = 8

EsoDoom.AotBlocks[0x12970] = function(S)
        -- 0x00012970 LW
        S.R15 = S.mem[(S.R3 + (-1124))] or 0
        -- 0x00012974 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00012978 JALR
        do local t = S.R15 + (0); S.R1 = 0x1297c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12970] = 3

EsoDoom.AotBlocks[0x129ac] = function(S)
        -- 0x000129ac LW
        S.R15 = S.mem[(S.R3 + (-1124))] or 0
        -- 0x000129b0 SW
        S.mem[(S.R2 + (0))] = S.R0
        -- 0x000129b4 SW
        S.mem[(S.R2 + (4))] = S.R0
        -- 0x000129b8 SW
        S.mem[(S.R2 + (8))] = S.R0
        -- 0x000129bc SW
        S.mem[(S.R2 + (12))] = S.R0
        -- 0x000129c0 LW
        S.R15 = S.mem[(S.R15 + (4))] or 0
        -- 0x000129c4 ADDI
        S.R10 = BitAnd((S.R2 + (0)), 0xFFFFFFFF)
        -- 0x000129c8 JALR
        do local t = S.R15 + (0); S.R1 = 0x129cc; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x129ac] = 8

EsoDoom.AotBlocks[0x12a64] = function(S)
        -- 0x00012a64 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x129ac else S.pc = 0x12a68 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12a64] = 1

EsoDoom.AotBlocks[0x12a68] = function(S)
        -- 0x00012a68 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00012a6c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00012a70 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00012a74 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00012a78 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00012a7c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00012a80 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12a68] = 7

EsoDoom.AotBlocks[0x12a84] = function(S)
        -- 0x00012a84 LW
        S.R15 = S.mem[(S.R3 + (-1108))] or 0
        -- 0x00012a88 BEQ
        if S.R15 == S.R0 then S.pc = 0x12a90 else S.pc = 0x12a8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12a84] = 2

EsoDoom.AotBlocks[0x12a8c] = function(S)
        -- 0x00012a8c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12a8c] = 1

EsoDoom.AotBlocks[0x12a90] = function(S)
        -- 0x00012a90 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00012a94 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00012a98 JAL
        S.R1 = 0x12a9c
        S.pc = 0x1bfe4
        return
end
EsoDoom.AotBlockInsnCounts[0x12a90] = 3

EsoDoom.AotBlocks[0x12a9c] = function(S)
        -- 0x00012a9c LW
        S.R15 = S.mem[(S.R3 + (-1772))] or 0
        -- 0x00012aa0 BEQ
        if S.R15 == S.R0 then S.pc = 0x12ab4 else S.pc = 0x12aa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12a9c] = 2

EsoDoom.AotBlocks[0x12aa4] = function(S)
        -- 0x00012aa4 LW
        S.R15 = S.mem[(S.R3 + (-1120))] or 0
        -- 0x00012aa8 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12b4c else S.pc = 0x12aac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12aa4] = 2

EsoDoom.AotBlocks[0x12aac] = function(S)
        -- 0x00012aac SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00012ab0 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00012ab4 SLLI
        S.R14 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00012ab8 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00012abc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00012ac0 LUI
        S.R15 = 0x10625000
        -- 0x00012ac4 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00012ac8 ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x00012acc MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00012ad0 LW
        S.R16 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00012ad4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00012ad8 LW
        S.R13 = S.mem[(S.R3 + (-1132))] or 0
        -- 0x00012adc LW
        S.R12 = S.mem[(S.R3 + (-1112))] or 0
        -- 0x00012ae0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x00012ae4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00012ae8 DIV
        do local a = S.R15; local b = S.R16; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00012aec SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00012af0 SW
        S.mem[(S.R3 + (-1132))] = S.R15
        -- 0x00012af4 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12b38 else S.pc = 0x12af8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12aac] = 19

EsoDoom.AotBlocks[0x12ab4] = function(S)
        -- 0x00012ab4 SLLI
        S.R14 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00012ab8 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00012abc SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00012ac0 LUI
        S.R15 = 0x10625000
        -- 0x00012ac4 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00012ac8 ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x00012acc MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00012ad0 LW
        S.R16 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00012ad4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00012ad8 LW
        S.R13 = S.mem[(S.R3 + (-1132))] or 0
        -- 0x00012adc LW
        S.R12 = S.mem[(S.R3 + (-1112))] or 0
        -- 0x00012ae0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x00012ae4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00012ae8 DIV
        do local a = S.R15; local b = S.R16; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00012aec SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00012af0 SW
        S.mem[(S.R3 + (-1132))] = S.R15
        -- 0x00012af4 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12b38 else S.pc = 0x12af8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12ab4] = 17

EsoDoom.AotBlocks[0x12af8] = function(S)
        -- 0x00012af8 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00012afc SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x00012b00 SW
        S.mem[(S.R3 + (-1112))] = S.R0
        -- 0x00012b04 SUB
        S.R9 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00012b08 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00012b0c BNE
        if S.R14 ~= S.R12 then S.pc = 0x12b18 else S.pc = 0x12b10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12af8] = 6

EsoDoom.AotBlocks[0x12b10] = function(S)
        -- 0x00012b10 JAL
        S.pc = 0x12b24
        return
end
EsoDoom.AotBlockInsnCounts[0x12b10] = 1

EsoDoom.AotBlocks[0x12b14] = function(S)
        -- 0x00012b14 BEQ
        if S.R9 == S.R8 then S.pc = 0x12b24 else S.pc = 0x12b18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12b14] = 1

EsoDoom.AotBlocks[0x12b18] = function(S)
        -- 0x00012b18 JAL
        S.R1 = 0x12b1c
        S.pc = 0x12950
        return
end
EsoDoom.AotBlockInsnCounts[0x12b18] = 1

EsoDoom.AotBlocks[0x12b1c] = function(S)
        -- 0x00012b1c ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00012b20 BNE
        if S.R10 ~= S.R0 then S.pc = 0x12b14 else S.pc = 0x12b24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12b1c] = 2

EsoDoom.AotBlocks[0x12b24] = function(S)
        -- 0x00012b24 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00012b28 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00012b2c LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00012b30 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00012b34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12b24] = 5

EsoDoom.AotBlocks[0x12b38] = function(S)
        -- 0x00012b38 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00012b3c SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00012b40 SW
        S.mem[(S.R3 + (-1112))] = S.R12
        -- 0x00012b44 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00012b48 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12b38] = 5

EsoDoom.AotBlocks[0x12b4c] = function(S)
        -- 0x00012b4c LUI
        S.R14 = 0x10000
        -- 0x00012b50 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00012b54 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00012b58 JAL
        S.pc = 0x12aac
        return
end
EsoDoom.AotBlockInsnCounts[0x12b4c] = 4

EsoDoom.AotBlocks[0x12b5c] = function(S)
        -- 0x00012b5c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00012b60 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00012b64 JAL
        S.R1 = 0x12b68
        S.pc = 0x1bfe4
        return
end
EsoDoom.AotBlockInsnCounts[0x12b5c] = 3

EsoDoom.AotBlocks[0x12b68] = function(S)
        -- 0x00012b68 LW
        S.R15 = S.mem[(S.R3 + (-1772))] or 0
        -- 0x00012b6c BEQ
        if S.R15 == S.R0 then S.pc = 0x12b80 else S.pc = 0x12b70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12b68] = 2

EsoDoom.AotBlocks[0x12b70] = function(S)
        -- 0x00012b70 LW
        S.R15 = S.mem[(S.R3 + (-1120))] or 0
        -- 0x00012b74 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12bc0 else S.pc = 0x12b78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12b70] = 2

EsoDoom.AotBlocks[0x12b78] = function(S)
        -- 0x00012b78 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00012b7c ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00012b80 SLLI
        S.R14 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00012b84 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00012b88 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00012b8c LUI
        S.R15 = 0x10625000
        -- 0x00012b90 SUB
        S.R10 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00012b94 ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x00012b98 MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00012b9c LW
        S.R13 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00012ba0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00012ba4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00012ba8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x00012bac SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00012bb0 DIV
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
        -- 0x00012bb4 SW
        S.mem[(S.R3 + (-1132))] = S.R15
        -- 0x00012bb8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00012bbc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12b78] = 18

EsoDoom.AotBlocks[0x12b80] = function(S)
        -- 0x00012b80 SLLI
        S.R14 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00012b84 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00012b88 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00012b8c LUI
        S.R15 = 0x10625000
        -- 0x00012b90 SUB
        S.R10 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00012b94 ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x00012b98 MULH
        do local a = S.R10; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00012b9c LW
        S.R13 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00012ba0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00012ba4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00012ba8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x00012bac SUB
        S.R15 = BitAnd((S.R15 - S.R10), 0xFFFFFFFF)
        -- 0x00012bb0 DIV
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
        -- 0x00012bb4 SW
        S.mem[(S.R3 + (-1132))] = S.R15
        -- 0x00012bb8 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00012bbc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12b80] = 16

EsoDoom.AotBlocks[0x12bc0] = function(S)
        -- 0x00012bc0 LUI
        S.R14 = 0x10000
        -- 0x00012bc4 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x00012bc8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00012bcc JAL
        S.pc = 0x12b78
        return
end
EsoDoom.AotBlockInsnCounts[0x12bc0] = 4

EsoDoom.AotBlocks[0x12bc8] = function(S)
        -- 0x00012bc8 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00012bcc JAL
        S.pc = 0x12b78
        return
end
EsoDoom.AotBlockInsnCounts[0x12bc8] = 2

EsoDoom.AotBlocks[0x12bd0] = function(S)
        -- 0x00012bd0 LW
        S.R12 = S.mem[(S.R3 + (-1128))] or 0
        -- 0x00012bd4 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00012bd8 SW
        S.mem[(S.R10 + (0))] = S.R15
        -- 0x00012bdc SW
        S.mem[(S.R10 + (64))] = S.R0
        -- 0x00012be0 SW
        S.mem[(S.R10 + (44))] = S.R0
        -- 0x00012be4 SW
        S.mem[(S.R10 + (68))] = S.R12
        -- 0x00012be8 SW
        S.mem[(S.R10 + (60))] = S.R15
        -- 0x00012bec SW
        S.mem[(S.R10 + (4))] = S.R15
        -- 0x00012bf0 SW
        S.mem[(S.R3 + (-1116))] = S.R15
        -- 0x00012bf4 SW
        S.mem[(S.R3 + (-1772))] = S.R0
        -- 0x00012bf8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12bd0] = 11

EsoDoom.AotBlocks[0x12bfc] = function(S)
        -- 0x00012bfc ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00012c00 LUI
        S.R15 = 0x13000
        -- 0x00012c04 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00012c08 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00012c0c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00012c10 ADDI
        S.R10 = BitAnd((S.R15 + (-1716)), 0xFFFFFFFF)
        -- 0x00012c14 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00012c18 JAL
        S.R1 = 0x12c1c
        S.pc = 0x1b8c0
        return
end
EsoDoom.AotBlockInsnCounts[0x12bfc] = 8

EsoDoom.AotBlocks[0x12c00] = function(S)
        -- 0x00012c00 LUI
        S.R15 = 0x13000
        -- 0x00012c04 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00012c08 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00012c0c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00012c10 ADDI
        S.R10 = BitAnd((S.R15 + (-1716)), 0xFFFFFFFF)
        -- 0x00012c14 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00012c18 JAL
        S.R1 = 0x12c1c
        S.pc = 0x1b8c0
        return
end
EsoDoom.AotBlockInsnCounts[0x12c00] = 7

EsoDoom.AotBlocks[0x12c1c] = function(S)
        -- 0x00012c1c LW
        S.R14 = S.mem[(S.R8 + (64))] or 0
        -- 0x00012c20 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00012c24 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00012c28 SW
        S.mem[(S.R3 + (-1128))] = S.R14
        -- 0x00012c2c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00012c30 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00012c34 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12c1c] = 7

EsoDoom.AotBlocks[0x12c38] = function(S)
        -- 0x00012c38 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x00012c3c SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00012c40 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00012c44 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00012c48 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00012c4c SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00012c50 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00012c54 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00012c58 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00012c5c SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00012c60 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00012c64 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00012c68 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00012c6c SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00012c70 JAL
        S.R1 = 0x12c74
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x12c38] = 15

EsoDoom.AotBlocks[0x12c40] = function(S)
        -- 0x00012c40 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x00012c44 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x00012c48 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00012c4c SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00012c50 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00012c54 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00012c58 SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00012c5c SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00012c60 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00012c64 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x00012c68 SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00012c6c SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00012c70 JAL
        S.R1 = 0x12c74
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x12c40] = 13

EsoDoom.AotBlocks[0x12c74] = function(S)
        -- 0x00012c74 LW
        S.R15 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00012c78 LW
        S.R14 = S.mem[(S.R3 + (-1108))] or 0
        -- 0x00012c7c DIV
        do local a = S.R10; local b = S.R15; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R20 = r end
        -- 0x00012c80 LW
        S.R22 = S.mem[(S.R3 + (-1144))] or 0
        -- 0x00012c84 SW
        S.mem[(S.R3 + (-1144))] = S.R20
        -- 0x00012c88 BEQ
        if S.R14 == S.R0 then S.pc = 0x12f30 else S.pc = 0x12c8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12c74] = 6

EsoDoom.AotBlocks[0x12c8c] = function(S)
        -- 0x00012c8c JAL
        S.R1 = 0x12c90
        S.pc = 0x12950
        return
end
EsoDoom.AotBlockInsnCounts[0x12c8c] = 1

EsoDoom.AotBlocks[0x12c90] = function(S)
        -- 0x00012c90 LW
        S.R10 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00012c94 LW
        S.R13 = S.mem[(S.R3 + (-1772))] or 0
        -- 0x00012c98 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x00012c9c LW
        S.R19 = S.mem[(S.R3 + (-1096))] or 0
        -- 0x00012ca0 DIV
        do local a = S.R15; local b = S.R10; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00012ca4 LW
        S.R14 = S.mem[(S.R3 + (-1316))] or 0
        -- 0x00012ca8 SUB
        S.R15 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x00012cac BEQ
        if S.R13 == S.R0 then S.pc = 0x12e60 else S.pc = 0x12cb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12c90] = 8

EsoDoom.AotBlocks[0x12c98] = function(S)
        -- 0x00012c98 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x00012c9c LW
        S.R19 = S.mem[(S.R3 + (-1096))] or 0
        -- 0x00012ca0 DIV
        do local a = S.R15; local b = S.R10; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00012ca4 LW
        S.R14 = S.mem[(S.R3 + (-1316))] or 0
        -- 0x00012ca8 SUB
        S.R15 = BitAnd((S.R19 - S.R15), 0xFFFFFFFF)
        -- 0x00012cac BEQ
        if S.R13 == S.R0 then S.pc = 0x12e60 else S.pc = 0x12cb0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12c98] = 6

EsoDoom.AotBlocks[0x12cb0] = function(S)
        -- 0x00012cb0 ADDI
        S.R22 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00012cb4 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x12fe8 else S.pc = 0x12cb8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12cb0] = 2

EsoDoom.AotBlocks[0x12cb8] = function(S)
        -- 0x00012cb8 LUI
        S.R15 = 0x10000
        -- 0x00012cbc ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00012cc0 LUI
        S.R26 = 0x64000
        -- 0x00012cc4 LUI
        S.R9 = 0x492000
        -- 0x00012cc8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00012ccc ADDI
        S.R15 = BitAnd((S.R26 + (-472)), 0xFFFFFFFF)
        -- 0x00012cd0 ADDI
        S.R9 = BitAnd((S.R9 + (1428)), 0xFFFFFFFF)
        -- 0x00012cd4 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00012cd8 BEQ
        if S.R14 == S.R0 then S.pc = 0x12d1c else S.pc = 0x12cdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x12cb8] = 9

EsoDoom.AotBlocks[0x12cd8] = function(S)
        -- 0x00012cd8 BEQ
        if S.R14 == S.R0 then S.pc = 0x12d1c else S.pc = 0x12cdc end
        return
end
EsoDoom.AotBlockInsnCounts[0x12cd8] = 1

EsoDoom.AotBlocks[0x12cdc] = function(S)
        -- 0x00012cdc LW
        S.R13 = S.mem[(S.R9 + (4))] or 0
        -- 0x00012ce0 LW
        S.R15 = S.mem[(S.R9 + (0))] or 0
        -- 0x00012ce4 LW
        S.R11 = S.mem[(S.R9 + (8))] or 0
        -- 0x00012ce8 LW
        S.R12 = S.mem[(S.R9 + (12))] or 0
        -- 0x00012cec OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00012cf0 LW
        S.R13 = S.mem[(S.R9 + (16))] or 0
        -- 0x00012cf4 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x00012cf8 LW
        S.R11 = S.mem[(S.R9 + (20))] or 0
        -- 0x00012cfc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00012d00 LW
        S.R12 = S.mem[(S.R9 + (24))] or 0
        -- 0x00012d04 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00012d08 LW
        S.R13 = S.mem[(S.R9 + (28))] or 0
        -- 0x00012d0c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x00012d10 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00012d14 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00012d18 BNE
        if S.R15 ~= S.R0 then S.pc = 0x12d24 else S.pc = 0x12d1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12cdc] = 16

EsoDoom.AotBlocks[0x12d1c] = function(S)
        -- 0x00012d1c LW
        S.R15 = S.mem[(S.R3 + (-1320))] or 0
        -- 0x00012d20 BNE
        if S.R15 ~= S.R0 then S.pc = 0x12d38 else S.pc = 0x12d24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12d1c] = 2

EsoDoom.AotBlocks[0x12d24] = function(S)
        -- 0x00012d24 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x00012d28 LW
        S.R13 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00012d2c DIV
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
        -- 0x00012d30 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x00012d34 BGE
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x12ff0 else S.pc = 0x12d38 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12d24] = 5

EsoDoom.AotBlocks[0x12d38] = function(S)
        -- 0x00012d38 LW
        S.R15 = S.mem[(S.R3 + (-1108))] or 0
        -- 0x00012d3c BNE
        if S.R15 ~= S.R0 then S.pc = 0x12dcc else S.pc = 0x12d40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12d38] = 2

EsoDoom.AotBlocks[0x12d40] = function(S)
        -- 0x00012d40 JAL
        S.R1 = 0x12d44
        S.pc = 0x1bfe4
        return
end
EsoDoom.AotBlockInsnCounts[0x12d40] = 1

EsoDoom.AotBlocks[0x12d44] = function(S)
        -- 0x00012d44 LW
        S.R15 = S.mem[(S.R3 + (-1772))] or 0
        -- 0x00012d48 BEQ
        if S.R15 == S.R0 then S.pc = 0x12d64 else S.pc = 0x12d4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12d44] = 2

EsoDoom.AotBlocks[0x12d4c] = function(S)
        -- 0x00012d4c LW
        S.R15 = S.mem[(S.R3 + (-1120))] or 0
        -- 0x00012d50 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x12d5c else S.pc = 0x12d54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12d4c] = 2

EsoDoom.AotBlocks[0x12d54] = function(S)
        -- 0x00012d54 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00012d58 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00012d5c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00012d60 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00012d64 SLLI
        S.R14 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00012d68 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00012d6c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00012d70 LUI
        S.R15 = 0x10625000
        -- 0x00012d74 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00012d78 ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x00012d7c MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00012d80 LW
        S.R13 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00012d84 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00012d88 LW
        S.R12 = S.mem[(S.R3 + (-1132))] or 0
        -- 0x00012d8c LW
        S.R11 = S.mem[(S.R3 + (-1112))] or 0
        -- 0x00012d90 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x00012d94 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00012d98 DIV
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
        -- 0x00012d9c SUB
        S.R14 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00012da0 SW
        S.mem[(S.R3 + (-1132))] = S.R15
        -- 0x00012da4 BLT
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12e54 else S.pc = 0x12da8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12d54] = 21

EsoDoom.AotBlocks[0x12d5c] = function(S)
        -- 0x00012d5c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00012d60 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00012d64 SLLI
        S.R14 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00012d68 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00012d6c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00012d70 LUI
        S.R15 = 0x10625000
        -- 0x00012d74 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00012d78 ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x00012d7c MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00012d80 LW
        S.R13 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00012d84 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00012d88 LW
        S.R12 = S.mem[(S.R3 + (-1132))] or 0
        -- 0x00012d8c LW
        S.R11 = S.mem[(S.R3 + (-1112))] or 0
        -- 0x00012d90 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x00012d94 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00012d98 DIV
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
        -- 0x00012d9c SUB
        S.R14 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00012da0 SW
        S.mem[(S.R3 + (-1132))] = S.R15
        -- 0x00012da4 BLT
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12e54 else S.pc = 0x12da8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12d5c] = 19

EsoDoom.AotBlocks[0x12d64] = function(S)
        -- 0x00012d64 SLLI
        S.R14 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00012d68 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x00012d6c SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00012d70 LUI
        S.R15 = 0x10625000
        -- 0x00012d74 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00012d78 ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x00012d7c MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00012d80 LW
        S.R13 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00012d84 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00012d88 LW
        S.R12 = S.mem[(S.R3 + (-1132))] or 0
        -- 0x00012d8c LW
        S.R11 = S.mem[(S.R3 + (-1112))] or 0
        -- 0x00012d90 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x00012d94 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00012d98 DIV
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
        -- 0x00012d9c SUB
        S.R14 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00012da0 SW
        S.mem[(S.R3 + (-1132))] = S.R15
        -- 0x00012da4 BLT
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12e54 else S.pc = 0x12da8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12d64] = 17

EsoDoom.AotBlocks[0x12da8] = function(S)
        -- 0x00012da8 SW
        S.mem[(S.R3 + (-1112))] = S.R0
        -- 0x00012dac SUB
        S.R19 = BitAnd((S.R14 - S.R11), 0xFFFFFFFF)
        -- 0x00012db0 ADDI
        S.R26 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00012db4 BNE
        if S.R14 ~= S.R11 then S.pc = 0x12dc0 else S.pc = 0x12db8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12da8] = 4

EsoDoom.AotBlocks[0x12db8] = function(S)
        -- 0x00012db8 JAL
        S.pc = 0x12dd0
        return
end
EsoDoom.AotBlockInsnCounts[0x12db8] = 1

EsoDoom.AotBlocks[0x12dbc] = function(S)
        -- 0x00012dbc BEQ
        if S.R19 == S.R26 then S.pc = 0x12dcc else S.pc = 0x12dc0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12dbc] = 1

EsoDoom.AotBlocks[0x12dc0] = function(S)
        -- 0x00012dc0 JAL
        S.R1 = 0x12dc4
        S.pc = 0x12950
        return
end
EsoDoom.AotBlockInsnCounts[0x12dc0] = 1

EsoDoom.AotBlocks[0x12dc4] = function(S)
        -- 0x00012dc4 ADDI
        S.R26 = BitAnd((S.R26 + (1)), 0xFFFFFFFF)
        -- 0x00012dc8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x12dbc else S.pc = 0x12dcc end
        return
end
EsoDoom.AotBlockInsnCounts[0x12dc4] = 2

EsoDoom.AotBlocks[0x12dcc] = function(S)
        -- 0x00012dcc LW
        S.R13 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00012dd0 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x00012dd4 LW
        S.R19 = S.mem[(S.R3 + (-1096))] or 0
        -- 0x00012dd8 DIV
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
        -- 0x00012ddc BLT
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12e00 else S.pc = 0x12de0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12dcc] = 5

EsoDoom.AotBlocks[0x12dd0] = function(S)
        -- 0x00012dd0 LW
        S.R15 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x00012dd4 LW
        S.R19 = S.mem[(S.R3 + (-1096))] or 0
        -- 0x00012dd8 DIV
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
        -- 0x00012ddc BLT
        do local a = S.R19; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12e00 else S.pc = 0x12de0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12dd0] = 4

EsoDoom.AotBlocks[0x12de0] = function(S)
        -- 0x00012de0 JAL
        S.R1 = 0x12de4
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x12de0] = 1

EsoDoom.AotBlocks[0x12de4] = function(S)
        -- 0x00012de4 LW
        S.R15 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00012de8 DIV
        do local a = S.R10; local b = S.R15; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R10 = r end
        -- 0x00012dec BLT
        do local a = S.R20; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12e18 else S.pc = 0x12df0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12de4] = 3

EsoDoom.AotBlocks[0x12df0] = function(S)
        -- 0x00012df0 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00012df4 JAL
        S.R1 = 0x12df8
        S.pc = 0x1c01c
        return
end
EsoDoom.AotBlockInsnCounts[0x12df0] = 2

EsoDoom.AotBlocks[0x12df8] = function(S)
        -- 0x00012df8 LW
        S.R14 = S.mem[(S.R3 + (-1316))] or 0
        -- 0x00012dfc JAL
        S.pc = 0x12cd8
        return
end
EsoDoom.AotBlockInsnCounts[0x12df8] = 2

EsoDoom.AotBlocks[0x12e00] = function(S)
        -- 0x00012e00 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x00012e04 JAL
        S.R1 = 0x12e08
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x12e00] = 2

EsoDoom.AotBlocks[0x12e08] = function(S)
        -- 0x00012e08 JAL
        S.R1 = 0x12e0c
        S.pc = 0x1bf8c
        return
end
EsoDoom.AotBlockInsnCounts[0x12e08] = 1

EsoDoom.AotBlocks[0x12e0c] = function(S)
        -- 0x00012e0c LW
        S.R15 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00012e10 DIV
        do local a = S.R10; local b = S.R15; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00012e14 BGE
        do local a = S.R20; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x12df0 else S.pc = 0x12e18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12e0c] = 3

EsoDoom.AotBlocks[0x12e18] = function(S)
        -- 0x00012e18 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00012e1c LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x00012e20 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00012e24 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00012e28 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00012e2c LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00012e30 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00012e34 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00012e38 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x00012e3c LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00012e40 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00012e44 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00012e48 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x00012e4c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00012e50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12e18] = 15

EsoDoom.AotBlocks[0x12e54] = function(S)
        -- 0x00012e54 SUB
        S.R11 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00012e58 SW
        S.mem[(S.R3 + (-1112))] = S.R11
        -- 0x00012e5c JAL
        S.pc = 0x12dd0
        return
end
EsoDoom.AotBlockInsnCounts[0x12e54] = 3

EsoDoom.AotBlocks[0x12e60] = function(S)
        -- 0x00012e60 SUB
        S.R22 = BitAnd((S.R20 - S.R22), 0xFFFFFFFF)
        -- 0x00012e64 ADDI
        S.R13 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00012e68 BGE
        do local a = S.R22; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x12fd0 else S.pc = 0x12e6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12e60] = 3

EsoDoom.AotBlocks[0x12e6c] = function(S)
        -- 0x00012e6c ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x00012e70 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x12fdc else S.pc = 0x12e74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12e6c] = 2

EsoDoom.AotBlocks[0x12e70] = function(S)
        -- 0x00012e70 BGE
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x12fdc else S.pc = 0x12e74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12e70] = 1

EsoDoom.AotBlocks[0x12e74] = function(S)
        -- 0x00012e74 BEQ
        if S.R14 == S.R0 then S.pc = 0x12cb8 else S.pc = 0x12e78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12e74] = 1

EsoDoom.AotBlocks[0x12e78] = function(S)
        -- 0x00012e78 LW
        S.R13 = S.mem[(S.R3 + (-1136))] or 0
        -- 0x00012e7c LUI
        S.R15 = 0x492000
        -- 0x00012e80 ADDI
        S.R15 = BitAnd((S.R15 + (1428)), 0xFFFFFFFF)
        -- 0x00012e84 LW
        S.R11 = S.mem[(S.R15 + (0))] or 0
        -- 0x00012e88 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x00012e8c SW
        S.mem[(S.R3 + (-1136))] = S.R13
        -- 0x00012e90 BNE
        if S.R11 ~= S.R0 then S.pc = 0x12cb8 else S.pc = 0x12e94 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12e78] = 7

EsoDoom.AotBlocks[0x12e94] = function(S)
        -- 0x00012e94 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x00012e98 BNE
        if S.R12 ~= S.R0 then S.pc = 0x12ecc else S.pc = 0x12e9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12e94] = 2

EsoDoom.AotBlocks[0x12e9c] = function(S)
        -- 0x00012e9c LW
        S.R12 = S.mem[(S.R15 + (8))] or 0
        -- 0x00012ea0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x12ecc else S.pc = 0x12ea4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12e9c] = 2

EsoDoom.AotBlocks[0x12ea4] = function(S)
        -- 0x00012ea4 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x00012ea8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x12ecc else S.pc = 0x12eac end
        return
end
EsoDoom.AotBlockInsnCounts[0x12ea4] = 2

EsoDoom.AotBlocks[0x12eac] = function(S)
        -- 0x00012eac LW
        S.R12 = S.mem[(S.R15 + (16))] or 0
        -- 0x00012eb0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x12ecc else S.pc = 0x12eb4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12eac] = 2

EsoDoom.AotBlocks[0x12eb4] = function(S)
        -- 0x00012eb4 LW
        S.R12 = S.mem[(S.R15 + (20))] or 0
        -- 0x00012eb8 BNE
        if S.R12 ~= S.R0 then S.pc = 0x12ecc else S.pc = 0x12ebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x12eb4] = 2

EsoDoom.AotBlocks[0x12ebc] = function(S)
        -- 0x00012ebc LW
        S.R12 = S.mem[(S.R15 + (24))] or 0
        -- 0x00012ec0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x12ecc else S.pc = 0x12ec4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12ebc] = 2

EsoDoom.AotBlocks[0x12ec4] = function(S)
        -- 0x00012ec4 LW
        S.R15 = S.mem[(S.R15 + (28))] or 0
        -- 0x00012ec8 BEQ
        if S.R15 == S.R0 then S.pc = 0x12cb8 else S.pc = 0x12ecc end
        return
end
EsoDoom.AotBlockInsnCounts[0x12ec4] = 2

EsoDoom.AotBlocks[0x12ecc] = function(S)
        -- 0x00012ecc LW
        S.R12 = S.mem[(S.R3 + (-1100))] or 0
        -- 0x00012ed0 BLT
        do local a = S.R12; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12ee0 else S.pc = 0x12ed4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12ecc] = 2

EsoDoom.AotBlocks[0x12ed4] = function(S)
        -- 0x00012ed4 LW
        S.R15 = S.mem[(S.R3 + (-1132))] or 0
        -- 0x00012ed8 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00012edc SW
        S.mem[(S.R3 + (-1132))] = S.R15
        -- 0x00012ee0 LW
        S.R10 = S.mem[(S.R3 + (-1140))] or 0
        -- 0x00012ee4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x00012ee8 LUI
        S.R13 = 0x492000
        -- 0x00012eec ADDI
        S.R13 = BitAnd((S.R13 + (1412)), 0xFFFFFFFF)
        -- 0x00012ef0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00012ef4 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00012ef8 SLT
        do local a = S.R12; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = (a < b) and 1 or 0 end
        -- 0x00012efc SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x00012f00 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x00012f04 SW
        S.mem[(S.R3 + (-1140))] = S.R19
        -- 0x00012f08 BEQ
        if S.R15 == S.R0 then S.pc = 0x12cb8 else S.pc = 0x12f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12ed4] = 14

EsoDoom.AotBlocks[0x12ee0] = function(S)
        -- 0x00012ee0 LW
        S.R10 = S.mem[(S.R3 + (-1140))] or 0
        -- 0x00012ee4 ANDI
        S.R15 = EsoDoom.BitAnd(S.R13, 0x3)
        -- 0x00012ee8 LUI
        S.R13 = 0x492000
        -- 0x00012eec ADDI
        S.R13 = BitAnd((S.R13 + (1412)), 0xFFFFFFFF)
        -- 0x00012ef0 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00012ef4 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00012ef8 SLT
        do local a = S.R12; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R12 = (a < b) and 1 or 0 end
        -- 0x00012efc SW
        S.mem[(S.R15 + (0))] = S.R12
        -- 0x00012f00 LW
        S.R15 = S.mem[(S.R13 + (0))] or 0
        -- 0x00012f04 SW
        S.mem[(S.R3 + (-1140))] = S.R19
        -- 0x00012f08 BEQ
        if S.R15 == S.R0 then S.pc = 0x12cb8 else S.pc = 0x12f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12ee0] = 11

EsoDoom.AotBlocks[0x12f0c] = function(S)
        -- 0x00012f0c LW
        S.R15 = S.mem[(S.R13 + (4))] or 0
        -- 0x00012f10 BEQ
        if S.R15 == S.R0 then S.pc = 0x12cb8 else S.pc = 0x12f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12f0c] = 2

EsoDoom.AotBlocks[0x12f10] = function(S)
        -- 0x00012f10 BEQ
        if S.R15 == S.R0 then S.pc = 0x12cb8 else S.pc = 0x12f14 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12f10] = 1

EsoDoom.AotBlocks[0x12f14] = function(S)
        -- 0x00012f14 LW
        S.R15 = S.mem[(S.R13 + (8))] or 0
        -- 0x00012f18 BEQ
        if S.R15 == S.R0 then S.pc = 0x12cb8 else S.pc = 0x12f1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x12f14] = 2

EsoDoom.AotBlocks[0x12f1c] = function(S)
        -- 0x00012f1c LW
        S.R15 = S.mem[(S.R13 + (12))] or 0
        -- 0x00012f20 BEQ
        if S.R15 == S.R0 then S.pc = 0x12cb8 else S.pc = 0x12f24 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12f1c] = 2

EsoDoom.AotBlocks[0x12f24] = function(S)
        -- 0x00012f24 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00012f28 SW
        S.mem[(S.R3 + (-1112))] = S.R13
        -- 0x00012f2c JAL
        S.pc = 0x12cb8
        return
end
EsoDoom.AotBlockInsnCounts[0x12f24] = 3

EsoDoom.AotBlocks[0x12f30] = function(S)
        -- 0x00012f30 JAL
        S.R1 = 0x12f34
        S.pc = 0x1bfe4
        return
end
EsoDoom.AotBlockInsnCounts[0x12f30] = 1

EsoDoom.AotBlocks[0x12f34] = function(S)
        -- 0x00012f34 LW
        S.R13 = S.mem[(S.R3 + (-1772))] or 0
        -- 0x00012f38 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00012f3c BEQ
        if S.R13 == S.R0 then S.pc = 0x12f50 else S.pc = 0x12f40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12f34] = 3

EsoDoom.AotBlocks[0x12f40] = function(S)
        -- 0x00012f40 LW
        S.R14 = S.mem[(S.R3 + (-1120))] or 0
        -- 0x00012f44 BLT
        do local a = S.R14; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x132b4 else S.pc = 0x12f48 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12f40] = 2

EsoDoom.AotBlocks[0x12f48] = function(S)
        -- 0x00012f48 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00012f4c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00012f50 SLLI
        S.R14 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00012f54 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00012f58 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00012f5c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00012f60 LUI
        S.R15 = 0x10625000
        -- 0x00012f64 ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x00012f68 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00012f6c LW
        S.R10 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00012f70 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00012f74 LW
        S.R11 = S.mem[(S.R3 + (-1132))] or 0
        -- 0x00012f78 LW
        S.R12 = S.mem[(S.R3 + (-1112))] or 0
        -- 0x00012f7c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x00012f80 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00012f84 DIV
        do local a = S.R15; local b = S.R10; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00012f88 SUB
        S.R14 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00012f8c SW
        S.mem[(S.R3 + (-1132))] = S.R15
        -- 0x00012f90 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12fc4 else S.pc = 0x12f94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12f48] = 19

EsoDoom.AotBlocks[0x12f50] = function(S)
        -- 0x00012f50 SLLI
        S.R14 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00012f54 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00012f58 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00012f5c SUB
        S.R14 = BitAnd((S.R14 - S.R15), 0xFFFFFFFF)
        -- 0x00012f60 LUI
        S.R15 = 0x10625000
        -- 0x00012f64 ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x00012f68 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00012f6c LW
        S.R10 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00012f70 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00012f74 LW
        S.R11 = S.mem[(S.R3 + (-1132))] or 0
        -- 0x00012f78 LW
        S.R12 = S.mem[(S.R3 + (-1112))] or 0
        -- 0x00012f7c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x00012f80 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00012f84 DIV
        do local a = S.R15; local b = S.R10; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x00012f88 SUB
        S.R14 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00012f8c SW
        S.mem[(S.R3 + (-1132))] = S.R15
        -- 0x00012f90 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12fc4 else S.pc = 0x12f94 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12f50] = 17

EsoDoom.AotBlocks[0x12f94] = function(S)
        -- 0x00012f94 SW
        S.mem[(S.R3 + (-1112))] = S.R0
        -- 0x00012f98 SUB
        S.R19 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00012f9c ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00012fa0 BNE
        if S.R14 ~= S.R12 then S.pc = 0x12fac else S.pc = 0x12fa4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12f94] = 4

EsoDoom.AotBlocks[0x12fa4] = function(S)
        -- 0x00012fa4 JAL
        S.pc = 0x12c98
        return
end
EsoDoom.AotBlockInsnCounts[0x12fa4] = 1

EsoDoom.AotBlocks[0x12fa8] = function(S)
        -- 0x00012fa8 BEQ
        if S.R19 == S.R8 then S.pc = 0x12fb8 else S.pc = 0x12fac end
        return
end
EsoDoom.AotBlockInsnCounts[0x12fa8] = 1

EsoDoom.AotBlocks[0x12fac] = function(S)
        -- 0x00012fac JAL
        S.R1 = 0x12fb0
        S.pc = 0x12950
        return
end
EsoDoom.AotBlockInsnCounts[0x12fac] = 1

EsoDoom.AotBlocks[0x12fb0] = function(S)
        -- 0x00012fb0 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00012fb4 BNE
        if S.R10 ~= S.R0 then S.pc = 0x12fa8 else S.pc = 0x12fb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12fb0] = 2

EsoDoom.AotBlocks[0x12fb8] = function(S)
        -- 0x00012fb8 LW
        S.R10 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00012fbc LW
        S.R13 = S.mem[(S.R3 + (-1772))] or 0
        -- 0x00012fc0 JAL
        S.pc = 0x12c98
        return
end
EsoDoom.AotBlockInsnCounts[0x12fb8] = 3

EsoDoom.AotBlocks[0x12fc4] = function(S)
        -- 0x00012fc4 SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x00012fc8 SW
        S.mem[(S.R3 + (-1112))] = S.R12
        -- 0x00012fcc JAL
        S.pc = 0x12c98
        return
end
EsoDoom.AotBlockInsnCounts[0x12fc4] = 3

EsoDoom.AotBlocks[0x12fd0] = function(S)
        -- 0x00012fd0 BGE
        do local a = S.R15; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x12e70 else S.pc = 0x12fd4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12fd0] = 1

EsoDoom.AotBlocks[0x12fd4] = function(S)
        -- 0x00012fd4 ADDI
        S.R22 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00012fd8 BLT
        do local a = S.R0; local b = S.R22
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x12e74 else S.pc = 0x12fdc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x12fd4] = 2

EsoDoom.AotBlocks[0x12fdc] = function(S)
        -- 0x00012fdc ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00012fe0 BEQ
        if S.R14 == S.R0 then S.pc = 0x12cb8 else S.pc = 0x12fe4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12fdc] = 2

EsoDoom.AotBlocks[0x12fe4] = function(S)
        -- 0x00012fe4 JAL
        S.pc = 0x12e78
        return
end
EsoDoom.AotBlockInsnCounts[0x12fe4] = 1

EsoDoom.AotBlocks[0x12fe8] = function(S)
        -- 0x00012fe8 ADDI
        S.R22 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00012fec JAL
        S.pc = 0x12cb8
        return
end
EsoDoom.AotBlockInsnCounts[0x12fe8] = 2

EsoDoom.AotBlocks[0x12ff0] = function(S)
        -- 0x00012ff0 LUI
        S.R15 = 0x80000000
        -- 0x00012ff4 ADDI
        S.R15 = BitAnd((S.R15 + (127)), 0xFFFFFFFF)
        -- 0x00012ff8 LUI
        S.R26 = 0x492000
        -- 0x00012ffc LUI
        S.R25 = 0x64000
        -- 0x00013000 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00013004 ADDI
        S.R15 = BitAnd((S.R26 + (1460)), 0xFFFFFFFF)
        -- 0x00013008 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x0001300c ADDI
        S.R15 = BitAnd((S.R25 + (-440)), 0xFFFFFFFF)
        -- 0x00013010 LUI
        S.R21 = 0x492000
        -- 0x00013014 SW
        S.mem[(S.R2 + (4))] = S.R15
        -- 0x00013018 LW
        S.R15 = S.mem[(S.R3 + (-1320))] or 0
        -- 0x0001301c ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00013020 ADDI
        S.R21 = BitAnd((S.R21 + (1428)), 0xFFFFFFFF)
        -- 0x00013024 BEQ
        if S.R14 == S.R0 then S.pc = 0x1323c else S.pc = 0x13028 end
        return
end
EsoDoom.AotBlockInsnCounts[0x12ff0] = 14

EsoDoom.AotBlocks[0x13028] = function(S)
        -- 0x00013028 BEQ
        if S.R15 == S.R0 then S.pc = 0x13074 else S.pc = 0x1302c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13028] = 1

EsoDoom.AotBlocks[0x1302c] = function(S)
        -- 0x0001302c LUI
        S.R15 = 0x492000
        -- 0x00013030 ADDI
        S.R15 = BitAnd((S.R15 + (1428)), 0xFFFFFFFF)
        -- 0x00013034 LW
        S.R12 = S.mem[(S.R15 + (4))] or 0
        -- 0x00013038 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x0001303c LW
        S.R13 = S.mem[(S.R15 + (8))] or 0
        -- 0x00013040 LW
        S.R11 = S.mem[(S.R15 + (20))] or 0
        -- 0x00013044 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00013048 LW
        S.R12 = S.mem[(S.R15 + (12))] or 0
        -- 0x0001304c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00013050 LW
        S.R13 = S.mem[(S.R15 + (16))] or 0
        -- 0x00013054 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00013058 LW
        S.R12 = S.mem[(S.R15 + (24))] or 0
        -- 0x0001305c OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R13), 0xFFFFFFFF)
        -- 0x00013060 LW
        S.R13 = S.mem[(S.R15 + (28))] or 0
        -- 0x00013064 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R14, S.R11), 0xFFFFFFFF)
        -- 0x00013068 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x0001306c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00013070 BEQ
        if S.R15 == S.R0 then S.pc = 0x12e18 else S.pc = 0x13074 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1302c] = 18

EsoDoom.AotBlocks[0x13074] = function(S)
        -- 0x00013074 LW
        S.R14 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x00013078 LW
        S.R13 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x0001307c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00013080 DIV
        do local a = S.R14; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R14 = r end
        -- 0x00013084 AND
        S.R15 = EsoDoom.BitAnd(S.R14, S.R15)
        -- 0x00013088 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x13298 else S.pc = 0x1308c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13074] = 6

EsoDoom.AotBlocks[0x1308c] = function(S)
        -- 0x0001308c BGE
        do local a = S.R0; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13190 else S.pc = 0x13090 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1308c] = 1

EsoDoom.AotBlocks[0x13090] = function(S)
        -- 0x00013090 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00013094 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00013098 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x0001309c SLLI
        S.R15 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000130a0 ADDI
        S.R9 = BitAnd((S.R15 + (128)), 0xFFFFFFFF)
        -- 0x000130a4 ADD
        S.R9 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x000130a8 ADD
        S.R26 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000130ac ADDI
        S.R25 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000130b0 BLT
        do local a = S.R19; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x13174 else S.pc = 0x130b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13090] = 9

EsoDoom.AotBlocks[0x130b4] = function(S)
        -- 0x000130b4 ADDI
        S.R12 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x000130b8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000130bc ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x000130c0 JAL
        S.R1 = 0x130c4
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x130b4] = 4

EsoDoom.AotBlocks[0x130c4] = function(S)
        -- 0x000130c4 LW
        S.R14 = S.mem[(S.R3 + (-1124))] or 0
        -- 0x000130c8 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000130cc ADDI
        S.R10 = BitAnd((S.R26 + (0)), 0xFFFFFFFF)
        -- 0x000130d0 LW
        S.R14 = S.mem[(S.R14 + (8))] or 0
        -- 0x000130d4 JALR
        do local t = S.R14 + (0); S.R1 = 0x130d8; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x130c4] = 5

EsoDoom.AotBlocks[0x130f4] = function(S)
        -- 0x000130f4 LB
        do local a = S.R26 + (21); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R13 = v end
        -- 0x000130f8 SB
        do local a = S.R26 + (20)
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
        -- 0x000130fc BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13104 else S.pc = 0x13100 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x130f4] = 3

EsoDoom.AotBlocks[0x13100] = function(S)
        -- 0x00013100 SB
        do local a = S.R26 + (21)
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
        -- 0x00013104 LB
        do local a = S.R26 + (37); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R13 = v end
        -- 0x00013108 SB
        do local a = S.R26 + (36)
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
        -- 0x0001310c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13114 else S.pc = 0x13110 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13100] = 4

EsoDoom.AotBlocks[0x13104] = function(S)
        -- 0x00013104 LB
        do local a = S.R26 + (37); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R13 = v end
        -- 0x00013108 SB
        do local a = S.R26 + (36)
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
        -- 0x0001310c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13114 else S.pc = 0x13110 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13104] = 3

EsoDoom.AotBlocks[0x13110] = function(S)
        -- 0x00013110 SB
        do local a = S.R26 + (37)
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
        -- 0x00013114 LB
        do local a = S.R26 + (53); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R13 = v end
        -- 0x00013118 SB
        do local a = S.R26 + (52)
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
        -- 0x0001311c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13124 else S.pc = 0x13120 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13110] = 4

EsoDoom.AotBlocks[0x13114] = function(S)
        -- 0x00013114 LB
        do local a = S.R26 + (53); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R13 = v end
        -- 0x00013118 SB
        do local a = S.R26 + (52)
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
        -- 0x0001311c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13124 else S.pc = 0x13120 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13114] = 3

EsoDoom.AotBlocks[0x13120] = function(S)
        -- 0x00013120 SB
        do local a = S.R26 + (53)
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
        -- 0x00013124 LB
        do local a = S.R26 + (69); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R13 = v end
        -- 0x00013128 SB
        do local a = S.R26 + (68)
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
        -- 0x0001312c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13134 else S.pc = 0x13130 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13120] = 4

EsoDoom.AotBlocks[0x13124] = function(S)
        -- 0x00013124 LB
        do local a = S.R26 + (69); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R13 = v end
        -- 0x00013128 SB
        do local a = S.R26 + (68)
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
        -- 0x0001312c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13134 else S.pc = 0x13130 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13124] = 3

EsoDoom.AotBlocks[0x13130] = function(S)
        -- 0x00013130 SB
        do local a = S.R26 + (69)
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
        -- 0x00013134 LB
        do local a = S.R26 + (85); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R13 = v end
        -- 0x00013138 SB
        do local a = S.R26 + (84)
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
        -- 0x0001313c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13144 else S.pc = 0x13140 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13130] = 4

EsoDoom.AotBlocks[0x13134] = function(S)
        -- 0x00013134 LB
        do local a = S.R26 + (85); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R13 = v end
        -- 0x00013138 SB
        do local a = S.R26 + (84)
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
        -- 0x0001313c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13144 else S.pc = 0x13140 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13134] = 3

EsoDoom.AotBlocks[0x13140] = function(S)
        -- 0x00013140 SB
        do local a = S.R26 + (85)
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
        -- 0x00013144 LB
        do local a = S.R26 + (101); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R13 = v end
        -- 0x00013148 SB
        do local a = S.R26 + (100)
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
        -- 0x0001314c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13154 else S.pc = 0x13150 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13140] = 4

EsoDoom.AotBlocks[0x13144] = function(S)
        -- 0x00013144 LB
        do local a = S.R26 + (101); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R13 = v end
        -- 0x00013148 SB
        do local a = S.R26 + (100)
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
        -- 0x0001314c BGE
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13154 else S.pc = 0x13150 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13144] = 3

EsoDoom.AotBlocks[0x13150] = function(S)
        -- 0x00013150 SB
        do local a = S.R26 + (101)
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
        -- 0x00013154 LB
        do local a = S.R26 + (117); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R13 = v end
        -- 0x00013158 SB
        do local a = S.R26 + (116)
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
        -- 0x0001315c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x13180 else S.pc = 0x13160 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13150] = 4

EsoDoom.AotBlocks[0x13154] = function(S)
        -- 0x00013154 LB
        do local a = S.R26 + (117); local m = a % 4
          local v = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256
          if v >= 0x80 then v = v + 0xFFFFFF00 end
          S.R13 = v end
        -- 0x00013158 SB
        do local a = S.R26 + (116)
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
        -- 0x0001315c BLT
        do local a = S.R13; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x13180 else S.pc = 0x13160 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13154] = 3

EsoDoom.AotBlocks[0x13160] = function(S)
        -- 0x00013160 LW
        S.R13 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00013164 ADDI
        S.R25 = BitAnd((S.R25 + (1)), 0xFFFFFFFF)
        -- 0x00013168 BGE
        do local a = S.R25; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13190 else S.pc = 0x1316c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13160] = 3

EsoDoom.AotBlocks[0x1316c] = function(S)
        -- 0x0001316c DIV
        do local a = S.R14; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R14 = r end
        -- 0x00013170 BGE
        do local a = S.R19; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x130b4 else S.pc = 0x13174 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x1316c] = 2

EsoDoom.AotBlocks[0x13174] = function(S)
        -- 0x00013174 LW
        S.R10 = S.mem[(S.R2 + (4))] or 0
        -- 0x00013178 JAL
        S.R1 = 0x1317c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x13174] = 2

EsoDoom.AotBlocks[0x1317c] = function(S)
        -- 0x0001317c JAL
        S.pc = 0x130b4
        return
end
EsoDoom.AotBlockInsnCounts[0x1317c] = 1

EsoDoom.AotBlocks[0x13180] = function(S)
        -- 0x00013180 LW
        S.R13 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00013184 SB
        do local a = S.R26 + (117)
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
        -- 0x00013188 ADDI
        S.R25 = BitAnd((S.R25 + (1)), 0xFFFFFFFF)
        -- 0x0001318c BLT
        do local a = S.R25; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x1316c else S.pc = 0x13190 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13180] = 4

EsoDoom.AotBlocks[0x13190] = function(S)
        -- 0x00013190 LW
        S.R15 = S.mem[(S.R3 + (-1108))] or 0
        -- 0x00013194 BNE
        if S.R15 ~= S.R0 then S.pc = 0x13228 else S.pc = 0x13198 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13190] = 2

EsoDoom.AotBlocks[0x13198] = function(S)
        -- 0x00013198 JAL
        S.R1 = 0x1319c
        S.pc = 0x1bfe4
        return
end
EsoDoom.AotBlockInsnCounts[0x13198] = 1

EsoDoom.AotBlocks[0x1319c] = function(S)
        -- 0x0001319c LW
        S.R15 = S.mem[(S.R3 + (-1772))] or 0
        -- 0x000131a0 BEQ
        if S.R15 == S.R0 then S.pc = 0x131c0 else S.pc = 0x131a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1319c] = 2

EsoDoom.AotBlocks[0x131a4] = function(S)
        -- 0x000131a4 LW
        S.R15 = S.mem[(S.R3 + (-1120))] or 0
        -- 0x000131a8 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x131b8 else S.pc = 0x131ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x131a4] = 2

EsoDoom.AotBlocks[0x131ac] = function(S)
        -- 0x000131ac LUI
        S.R14 = 0x10000
        -- 0x000131b0 ADDI
        S.R14 = BitAnd((S.R14 + (-1)), 0xFFFFFFFF)
        -- 0x000131b4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000131b8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000131bc ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x000131c0 SLLI
        S.R14 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x000131c4 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000131c8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000131cc LUI
        S.R15 = 0x10625000
        -- 0x000131d0 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x000131d4 ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x000131d8 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000131dc LW
        S.R16 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x000131e0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000131e4 LW
        S.R13 = S.mem[(S.R3 + (-1132))] or 0
        -- 0x000131e8 LW
        S.R12 = S.mem[(S.R3 + (-1112))] or 0
        -- 0x000131ec SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x000131f0 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000131f4 DIV
        do local a = S.R15; local b = S.R16; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x000131f8 SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000131fc SW
        S.mem[(S.R3 + (-1132))] = S.R15
        -- 0x00013200 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x132a8 else S.pc = 0x13204 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x131ac] = 22

EsoDoom.AotBlocks[0x131b8] = function(S)
        -- 0x000131b8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x000131bc ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x000131c0 SLLI
        S.R14 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x000131c4 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000131c8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000131cc LUI
        S.R15 = 0x10625000
        -- 0x000131d0 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x000131d4 ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x000131d8 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000131dc LW
        S.R16 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x000131e0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000131e4 LW
        S.R13 = S.mem[(S.R3 + (-1132))] or 0
        -- 0x000131e8 LW
        S.R12 = S.mem[(S.R3 + (-1112))] or 0
        -- 0x000131ec SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x000131f0 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000131f4 DIV
        do local a = S.R15; local b = S.R16; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x000131f8 SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000131fc SW
        S.mem[(S.R3 + (-1132))] = S.R15
        -- 0x00013200 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x132a8 else S.pc = 0x13204 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x131b8] = 19

EsoDoom.AotBlocks[0x131c0] = function(S)
        -- 0x000131c0 SLLI
        S.R14 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x000131c4 ADD
        S.R14 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000131c8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000131cc LUI
        S.R15 = 0x10625000
        -- 0x000131d0 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x000131d4 ADDI
        S.R15 = BitAnd((S.R15 + (-557)), 0xFFFFFFFF)
        -- 0x000131d8 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000131dc LW
        S.R16 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x000131e0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000131e4 LW
        S.R13 = S.mem[(S.R3 + (-1132))] or 0
        -- 0x000131e8 LW
        S.R12 = S.mem[(S.R3 + (-1112))] or 0
        -- 0x000131ec SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x000131f0 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000131f4 DIV
        do local a = S.R15; local b = S.R16; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x000131f8 SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000131fc SW
        S.mem[(S.R3 + (-1132))] = S.R15
        -- 0x00013200 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x132a8 else S.pc = 0x13204 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x131c0] = 17

EsoDoom.AotBlocks[0x131e8] = function(S)
        -- 0x000131e8 LW
        S.R12 = S.mem[(S.R3 + (-1112))] or 0
        -- 0x000131ec SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 6), 0xFFFFFFFF)
        -- 0x000131f0 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x000131f4 DIV
        do local a = S.R15; local b = S.R16; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R15 = r end
        -- 0x000131f8 SUB
        S.R14 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000131fc SW
        S.mem[(S.R3 + (-1132))] = S.R15
        -- 0x00013200 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x132a8 else S.pc = 0x13204 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x131e8] = 7

EsoDoom.AotBlocks[0x13204] = function(S)
        -- 0x00013204 SW
        S.mem[(S.R3 + (-1112))] = S.R0
        -- 0x00013208 SUB
        S.R9 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x0001320c ADDI
        S.R20 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013210 BNE
        if S.R14 ~= S.R12 then S.pc = 0x1321c else S.pc = 0x13214 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13204] = 4

EsoDoom.AotBlocks[0x13214] = function(S)
        -- 0x00013214 JAL
        S.pc = 0x13228
        return
end
EsoDoom.AotBlockInsnCounts[0x13214] = 1

EsoDoom.AotBlocks[0x13218] = function(S)
        -- 0x00013218 BEQ
        if S.R9 == S.R20 then S.pc = 0x13228 else S.pc = 0x1321c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13218] = 1

EsoDoom.AotBlocks[0x1321c] = function(S)
        -- 0x0001321c JAL
        S.R1 = 0x13220
        S.pc = 0x12950
        return
end
EsoDoom.AotBlockInsnCounts[0x1321c] = 1

EsoDoom.AotBlocks[0x13220] = function(S)
        -- 0x00013220 ADDI
        S.R20 = BitAnd((S.R20 + (1)), 0xFFFFFFFF)
        -- 0x00013224 BNE
        if S.R10 ~= S.R0 then S.pc = 0x13218 else S.pc = 0x13228 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13220] = 2

EsoDoom.AotBlocks[0x13228] = function(S)
        -- 0x00013228 BEQ
        if S.R22 == S.R0 then S.pc = 0x12e18 else S.pc = 0x1322c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13228] = 1

EsoDoom.AotBlocks[0x1322c] = function(S)
        -- 0x0001322c LW
        S.R14 = S.mem[(S.R3 + (-1316))] or 0
        -- 0x00013230 LW
        S.R15 = S.mem[(S.R3 + (-1320))] or 0
        -- 0x00013234 ADDI
        S.R22 = BitAnd((S.R22 + (-1)), 0xFFFFFFFF)
        -- 0x00013238 BNE
        if S.R14 ~= S.R0 then S.pc = 0x13028 else S.pc = 0x1323c end
        return
end
EsoDoom.AotBlockInsnCounts[0x1322c] = 4

EsoDoom.AotBlocks[0x1323c] = function(S)
        -- 0x0001323c BNE
        if S.R15 ~= S.R0 then S.pc = 0x12e18 else S.pc = 0x13240 end
        return
end
EsoDoom.AotBlockInsnCounts[0x1323c] = 1

EsoDoom.AotBlocks[0x13240] = function(S)
        -- 0x00013240 LW
        S.R14 = S.mem[(S.R3 + (-1104))] or 0
        -- 0x00013244 LW
        S.R13 = S.mem[(S.R3 + (-1116))] or 0
        -- 0x00013248 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001324c DIV
        do local a = S.R14; local b = S.R13; local r
          if b == 0 then r = 0xFFFFFFFF
          else
            if a >= 0x80000000 then a = a - 0x100000000 end
            if b >= 0x80000000 then b = b - 0x100000000 end
            local q = math.floor(a / b)
            if q < 0 then q = q + 0x100000000 end
            r = q
          end
          S.R14 = r end
        -- 0x00013250 AND
        S.R15 = EsoDoom.BitAnd(S.R14, S.R15)
        -- 0x00013254 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13264 else S.pc = 0x13258 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13240] = 6

EsoDoom.AotBlocks[0x13254] = function(S)
        -- 0x00013254 BGE
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13264 else S.pc = 0x13258 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13254] = 1

EsoDoom.AotBlocks[0x13258] = function(S)
        -- 0x00013258 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001325c ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xffffff80), 0xFFFFFFFF)
        -- 0x00013260 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00013264 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013268 SLLI
        S.R12 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001326c ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00013270 SLLI
        S.R12 = BitAnd((S.R12 * 32), 0xFFFFFFFF)
        -- 0x00013274 ADD
        S.R12 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x00013278 SW
        S.mem[(S.R12 + (132))] = S.R0
        -- 0x0001327c SW
        S.mem[(S.R12 + (136))] = S.R0
        -- 0x00013280 SW
        S.mem[(S.R12 + (140))] = S.R0
        -- 0x00013284 SW
        S.mem[(S.R12 + (144))] = S.R0
        -- 0x00013288 SW
        S.mem[(S.R12 + (148))] = S.R0
        -- 0x0001328c SW
        S.mem[(S.R12 + (152))] = S.R0
        -- 0x00013290 SW
        S.mem[(S.R12 + (156))] = S.R0
        -- 0x00013294 JAL
        S.pc = 0x1308c
        return
end
EsoDoom.AotBlockInsnCounts[0x13258] = 16

EsoDoom.AotBlocks[0x13264] = function(S)
        -- 0x00013264 LW
        S.R11 = S.mem[(S.R2 + (8))] or 0
        -- 0x00013268 SLLI
        S.R12 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0001326c ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00013270 SLLI
        S.R12 = BitAnd((S.R12 * 32), 0xFFFFFFFF)
        -- 0x00013274 ADD
        S.R12 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x00013278 SW
        S.mem[(S.R12 + (132))] = S.R0
        -- 0x0001327c SW
        S.mem[(S.R12 + (136))] = S.R0
        -- 0x00013280 SW
        S.mem[(S.R12 + (140))] = S.R0
        -- 0x00013284 SW
        S.mem[(S.R12 + (144))] = S.R0
        -- 0x00013288 SW
        S.mem[(S.R12 + (148))] = S.R0
        -- 0x0001328c SW
        S.mem[(S.R12 + (152))] = S.R0
        -- 0x00013290 SW
        S.mem[(S.R12 + (156))] = S.R0
        -- 0x00013294 JAL
        S.pc = 0x1308c
        return
end
EsoDoom.AotBlockInsnCounts[0x13264] = 13

EsoDoom.AotBlocks[0x13298] = function(S)
        -- 0x00013298 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x0001329c ORI
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, 0xffffff80), 0xFFFFFFFF)
        -- 0x000132a0 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000132a4 JAL
        S.pc = 0x1308c
        return
end
EsoDoom.AotBlockInsnCounts[0x13298] = 4

EsoDoom.AotBlocks[0x132a8] = function(S)
        -- 0x000132a8 SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x000132ac SW
        S.mem[(S.R3 + (-1112))] = S.R12
        -- 0x000132b0 JAL
        S.pc = 0x13228
        return
end
EsoDoom.AotBlockInsnCounts[0x132a8] = 3

EsoDoom.AotBlocks[0x132b4] = function(S)
        -- 0x000132b4 LUI
        S.R12 = 0x10000
        -- 0x000132b8 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x000132bc ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x000132c0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000132c4 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000132c8 JAL
        S.pc = 0x12f50
        return
end
EsoDoom.AotBlockInsnCounts[0x132b4] = 6

EsoDoom.AotBlocks[0x132cc] = function(S)
        -- 0x000132cc SW
        S.mem[(S.R3 + (-1124))] = S.R10
        -- 0x000132d0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x132cc] = 2

EsoDoom.AotBlocks[0x132d4] = function(S)
        -- 0x000132d4 LW
        S.R10 = S.mem[(S.R3 + (-1320))] or 0
        -- 0x000132d8 LW
        S.R11 = S.mem[(S.R3 + (-536))] or 0
        -- 0x000132dc LW
        S.R12 = S.mem[(S.R3 + (-816))] or 0
        -- 0x000132e0 LW
        S.R15 = S.mem[(S.R3 + (-712))] or 0
        -- 0x000132e4 LW
        S.R13 = S.mem[(S.R3 + (-736))] or 0
        -- 0x000132e8 LW
        S.R14 = S.mem[(S.R3 + (-1048))] or 0
        -- 0x000132ec OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R11), 0xFFFFFFFF)
        -- 0x000132f0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x000132f4 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x000132f8 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x000132fc OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R15), 0xFFFFFFFF)
        -- 0x00013300 SLTIU
        S.R10 = (S.R10 < 0x1) and 1 or 0
        -- 0x00013304 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x132d4] = 13

EsoDoom.AotBlocks[0x13308] = function(S)
        -- 0x00013308 LW
        S.R15 = S.mem[(S.R3 + (-1760))] or 0
        -- 0x0001330c BEQ
        if S.R15 == S.R0 then S.pc = 0x13344 else S.pc = 0x13310 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13308] = 2

EsoDoom.AotBlocks[0x13310] = function(S)
        -- 0x00013310 LW
        S.R15 = S.mem[(S.R3 + (-1060))] or 0
        -- 0x00013314 BEQ
        if S.R15 == S.R0 then S.pc = 0x13344 else S.pc = 0x13318 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13310] = 2

EsoDoom.AotBlocks[0x13318] = function(S)
        -- 0x00013318 LW
        S.R15 = S.mem[(S.R3 + (748))] or 0
        -- 0x0001331c BNE
        if S.R15 ~= S.R0 then S.pc = 0x13344 else S.pc = 0x13320 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13318] = 2

EsoDoom.AotBlocks[0x13320] = function(S)
        -- 0x00013320 LUI
        S.R10 = 0x64000
        -- 0x00013324 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00013328 ADDI
        S.R10 = BitAnd((S.R10 + (-424)), 0xFFFFFFFF)
        -- 0x0001332c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00013330 JAL
        S.R1 = 0x13334
        S.pc = 0x1c160
        return
end
EsoDoom.AotBlockInsnCounts[0x13320] = 5

EsoDoom.AotBlocks[0x13334] = function(S)
        -- 0x00013334 BGE
        do local a = S.R0; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x13348 else S.pc = 0x13338 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x13334] = 1

EsoDoom.AotBlocks[0x13338] = function(S)
        -- 0x00013338 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x0001333c ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00013340 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13338] = 3

EsoDoom.AotBlocks[0x13344] = function(S)
        -- 0x00013344 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x13344] = 1

EsoDoom.AotBlocks[0x13348] = function(S)
        -- 0x00013348 LUI
        S.R10 = 0x64000
        -- 0x0001334c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00013350 ADDI
        S.R10 = BitAnd((S.R10 + (-408)), 0xFFFFFFFF)
        -- 0x00013354 JAL
        S.R1 = 0x13358
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x13348] = 4

EsoDoom.AotBlocks[0x13358] = function(S)
        -- 0x00013358 JAL
        S.R1 = 0x1335c
        S.pc = 0x1b7c0
        return
end
EsoDoom.AotBlockInsnCounts[0x13358] = 1

EsoDoom.AotBlocks[0x1335c] = function(S)
        -- 0x0001335c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00013360 JAL
        S.R1 = 0x13364
        S.pc = 0x100b4
        return
end
EsoDoom.AotBlockInsnCounts[0x1335c] = 2

EsoDoom.AotBlocks[0x13364] = function(S)
        -- 0x00013364 LW
        S.R15 = S.mem[(S.R3 + (128))] or 0
        -- 0x00013368 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x0001336c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00013370 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00013374 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00013378 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x0001337c SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00013380 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x00013384 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00013388 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1368c else S.pc = 0x1338c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13364] = 10

EsoDoom.AotBlocks[0x13384] = function(S)
        -- 0x00013384 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00013388 BNE
        if S.R15 ~= S.R0 then S.pc = 0x1368c else S.pc = 0x1338c end
        return
end
EsoDoom.AotBlockInsnCounts[0x13384] = 2

