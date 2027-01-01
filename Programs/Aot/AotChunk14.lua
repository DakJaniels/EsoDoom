-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x40000] = function(S)
        -- 0x00040000 ADD
        S.R14 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00040004 ADD
        S.R17 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00040008 SLLI
        S.R19 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x0004000c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x00040010 ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00040014 LBU
        do local a = S.R11 + (63); local m = a % 4
          S.R19 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00040018 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0004001c ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00040020 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R28)
        -- 0x00040024 ADD
        S.R17 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00040028 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x0004002c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x00040030 SB
        do local a = S.R2 + (60)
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
        -- 0x00040034 ADD
        S.R11 = BitAnd((S.R11 + S.R17), 0xFFFFFFFF)
        -- 0x00040038 LW
        S.R21 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004003c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x00040040 SLLI
        S.R9 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040044 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x00040048 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x0004004c ADD
        S.R28 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x00040050 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040054 ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00040058 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x0004005c ADD
        S.R9 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00040060 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R10)
        -- 0x00040064 ADD
        S.R13 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00040068 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x0004006c ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00040070 SLLI
        S.R9 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x00040074 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R17, 27), 0xFFFFFFFF)
        -- 0x00040078 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0004007c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00040080 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00040084 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00040088 SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x0004008c ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040090 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x00040094 ADD
        S.R9 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00040098 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R17)
        -- 0x0004009c ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x000400a0 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R30), 0xFFFFFFFF)
        -- 0x000400a4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R28), 0xFFFFFFFF)
        -- 0x000400a8 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000400ac XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R25), 0xFFFFFFFF)
        -- 0x000400b0 SLLI
        S.R9 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x000400b4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x000400b8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x000400bc ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000400c0 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x000400c4 SLLI
        S.R17 = BitAnd((S.R17 * 1073741824), 0xFFFFFFFF)
        -- 0x000400c8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000400cc ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000400d0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000400d4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000400d8 ADD
        S.R31 = BitAnd((S.R31 + S.R11), 0xFFFFFFFF)
        -- 0x000400dc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x000400e0 ADD
        S.R9 = BitAnd((S.R31 + S.R15), 0xFFFFFFFF)
        -- 0x000400e4 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R13)
        -- 0x000400e8 ADD
        S.R9 = BitAnd((S.R9 + S.R28), 0xFFFFFFFF)
        -- 0x000400ec XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R29), 0xFFFFFFFF)
        -- 0x000400f0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x000400f4 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000400f8 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x000400fc SLLI
        S.R9 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00040100 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x00040104 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R21), 0xFFFFFFFF)
        -- 0x00040108 ADD
        S.R28 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x0004010c SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00040110 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x00040114 ADD
        S.R28 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x00040118 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0004011c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040120 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040124 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00040128 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x0004012c ADD
        S.R9 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00040130 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R14)
        -- 0x00040134 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040138 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x0004013c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R17), 0xFFFFFFFF)
        -- 0x00040140 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040144 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R7), 0xFFFFFFFF)
        -- 0x00040148 SLLI
        S.R9 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x0004014c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x00040150 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R19), 0xFFFFFFFF)
        -- 0x00040154 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00040158 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0004015c SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x00040160 ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040164 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040168 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x0004016c SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00040170 ADD
        S.R30 = BitAnd((S.R30 + S.R11), 0xFFFFFFFF)
        -- 0x00040174 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00040178 ADD
        S.R9 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x0004017c AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R28)
        -- 0x00040180 ADD
        S.R9 = BitAnd((S.R9 + S.R17), 0xFFFFFFFF)
        -- 0x00040184 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040188 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0004018c ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040190 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R22), 0xFFFFFFFF)
        -- 0x00040194 SLLI
        S.R9 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040198 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x0004019c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R31), 0xFFFFFFFF)
        -- 0x000401a0 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000401a4 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x000401a8 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x000401ac ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x000401b0 ADD
        S.R28 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x000401b4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x000401b8 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x000401bc ADD
        S.R29 = BitAnd((S.R29 + S.R11), 0xFFFFFFFF)
        -- 0x000401c0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x000401c4 ADD
        S.R15 = BitAnd((S.R29 + S.R15), 0xFFFFFFFF)
        -- 0x000401c8 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R10)
        -- 0x000401cc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x000401d0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R27), 0xFFFFFFFF)
        -- 0x000401d4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000401d8 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000401dc SLLI
        S.R13 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x000401e0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R18), 0xFFFFFFFF)
        -- 0x000401e4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R17, 27), 0xFFFFFFFF)
        -- 0x000401e8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R12), 0xFFFFFFFF)
        -- 0x000401ec ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x000401f0 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000401f4 LUI
        S.R9 = 0x6ed9f000
        -- 0x000401f8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x000401fc SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040200 ADDI
        S.R9 = BitAnd((S.R9 + (-1119)), 0xFFFFFFFF)
        -- 0x00040204 ADD
        S.R6 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00040208 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x0004020c SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x00040210 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00040214 ADD
        S.R15 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040218 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004021c XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x00040220 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R20), 0xFFFFFFFF)
        -- 0x00040224 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x00040228 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R27, S.R25), 0xFFFFFFFF)
        -- 0x0004022c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00040230 SLLI
        S.R27 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x00040234 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R5), 0xFFFFFFFF)
        -- 0x00040238 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x0004023c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040240 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040244 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00040248 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x0004024c SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040250 ADD
        S.R16 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x00040254 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x00040258 SLLI
        S.R17 = BitAnd((S.R17 * 1073741824), 0xFFFFFFFF)
        -- 0x0004025c ADD
        S.R17 = BitAnd((S.R17 + S.R14), 0xFFFFFFFF)
        -- 0x00040260 ADD
        S.R14 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040264 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x00040268 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x0004026c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00040270 ADD
        S.R28 = BitAnd((S.R28 + S.R14), 0xFFFFFFFF)
        -- 0x00040274 SLLI
        S.R27 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00040278 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R21), 0xFFFFFFFF)
        -- 0x0004027c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 27), 0xFFFFFFFF)
        -- 0x00040280 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040284 ADD
        S.R14 = BitAnd((S.R14 + S.R27), 0xFFFFFFFF)
        -- 0x00040288 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x0004028c SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040290 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040294 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x00040298 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004029c SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x000402a0 ADD
        S.R11 = BitAnd((S.R11 + S.R28), 0xFFFFFFFF)
        -- 0x000402a4 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x000402a8 ADD
        S.R28 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x000402ac XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000402b0 ADD
        S.R10 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x000402b4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R19), 0xFFFFFFFF)
        -- 0x000402b8 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x000402bc XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R6), 0xFFFFFFFF)
        -- 0x000402c0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x000402c4 ADD
        S.R27 = BitAnd((S.R27 + S.R10), 0xFFFFFFFF)
        -- 0x000402c8 SLLI
        S.R25 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000402cc SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x000402d0 ADD
        S.R10 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x000402d4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R20, 31), 0xFFFFFFFF)
        -- 0x000402d8 SLLI
        S.R20 = BitAnd((S.R20 * 2), 0xFFFFFFFF)
        -- 0x000402dc ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000402e0 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000402e4 SLLI
        S.R15 = BitAnd((S.R15 * 1073741824), 0xFFFFFFFF)
        -- 0x000402e8 ADD
        S.R10 = BitAnd((S.R10 + S.R27), 0xFFFFFFFF)
        -- 0x000402ec ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x000402f0 ADD
        S.R27 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x000402f4 ADD
        S.R27 = BitAnd((S.R27 + S.R17), 0xFFFFFFFF)
        -- 0x000402f8 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x000402fc XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040300 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R22), 0xFFFFFFFF)
        -- 0x00040304 ADD
        S.R17 = BitAnd((S.R17 + S.R27), 0xFFFFFFFF)
        -- 0x00040308 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R31), 0xFFFFFFFF)
        -- 0x0004030c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x00040310 SLLI
        S.R8 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040314 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040318 ADD
        S.R8 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x0004031c ADD
        S.R8 = BitAnd((S.R8 + S.R17), 0xFFFFFFFF)
        -- 0x00040320 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040324 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040328 ADD
        S.R28 = BitAnd((S.R28 + S.R17), 0xFFFFFFFF)
        -- 0x0004032c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00040330 SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x00040334 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00040338 ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x0004033c ADD
        S.R27 = BitAnd((S.R27 + S.R11), 0xFFFFFFFF)
        -- 0x00040340 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00040344 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040348 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R7, S.R18), 0xFFFFFFFF)
        -- 0x0004034c ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x00040350 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R12), 0xFFFFFFFF)
        -- 0x00040354 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040358 SLLI
        S.R7 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x0004035c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R13), 0xFFFFFFFF)
        -- 0x00040360 ADD
        S.R7 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00040364 ADD
        S.R7 = BitAnd((S.R7 + S.R11), 0xFFFFFFFF)
        -- 0x00040368 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R25, 31), 0xFFFFFFFF)
        -- 0x0004036c SLLI
        S.R25 = BitAnd((S.R25 * 2), 0xFFFFFFFF)
        -- 0x00040370 ADD
        S.R25 = BitAnd((S.R25 + S.R11), 0xFFFFFFFF)
        -- 0x00040374 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00040378 SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x0004037c ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040380 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00040384 ADD
        S.R11 = BitAnd((S.R25 + S.R9), 0xFFFFFFFF)
        -- 0x00040388 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004038c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R30), 0xFFFFFFFF)
        -- 0x00040390 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R8), 0xFFFFFFFF)
        -- 0x00040394 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R20), 0xFFFFFFFF)
        -- 0x00040398 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R22, S.R5), 0xFFFFFFFF)
        -- 0x0004039c ADD
        S.R27 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x000403a0 SLLI
        S.R22 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x000403a4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x000403a8 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x000403ac SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000403b0 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x000403b4 ADD
        S.R17 = BitAnd((S.R17 + S.R22), 0xFFFFFFFF)
        -- 0x000403b8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000403bc SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x000403c0 ADD
        S.R8 = BitAnd((S.R8 + S.R22), 0xFFFFFFFF)
        -- 0x000403c4 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x000403c8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R10, S.R8), 0xFFFFFFFF)
        -- 0x000403cc ADD
        S.R27 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000403d0 ADD
        S.R27 = BitAnd((S.R27 + S.R14), 0xFFFFFFFF)
        -- 0x000403d4 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R7), 0xFFFFFFFF)
        -- 0x000403d8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x000403dc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000403e0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R29), 0xFFFFFFFF)
        -- 0x000403e4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 27), 0xFFFFFFFF)
        -- 0x000403e8 SLLI
        S.R18 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000403ec XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R28), 0xFFFFFFFF)
        -- 0x000403f0 ADD
        S.R18 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x000403f4 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x000403f8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x000403fc SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00040400 ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00040404 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040408 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x0004040c ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00040410 ADD
        S.R27 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040414 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R8, S.R7), 0xFFFFFFFF)
        -- 0x00040418 ADD
        S.R27 = BitAnd((S.R27 + S.R10), 0xFFFFFFFF)
        -- 0x0004041c XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R15), 0xFFFFFFFF)
        -- 0x00040420 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R5, S.R19), 0xFFFFFFFF)
        -- 0x00040424 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040428 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R6), 0xFFFFFFFF)
        -- 0x0004042c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040430 SLLI
        S.R5 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040434 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R25), 0xFFFFFFFF)
        -- 0x00040438 ADD
        S.R5 = BitAnd((S.R27 + S.R5), 0xFFFFFFFF)
        -- 0x0004043c ADD
        S.R5 = BitAnd((S.R5 + S.R22), 0xFFFFFFFF)
        -- 0x00040440 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040444 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040448 ADD
        S.R14 = BitAnd((S.R14 + S.R22), 0xFFFFFFFF)
        -- 0x0004044c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00040450 SLLI
        S.R15 = BitAnd((S.R15 * 1073741824), 0xFFFFFFFF)
        -- 0x00040454 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x00040458 ADD
        S.R27 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x0004045c XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R7, S.R15), 0xFFFFFFFF)
        -- 0x00040460 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040464 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R16), 0xFFFFFFFF)
        -- 0x00040468 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R18), 0xFFFFFFFF)
        -- 0x0004046c XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x00040470 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R21, S.R31), 0xFFFFFFFF)
        -- 0x00040474 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040478 SLLI
        S.R21 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x0004047c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x00040480 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040484 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040488 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004048c ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040490 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040494 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040498 ADD
        S.R18 = BitAnd((S.R18 + S.R21), 0xFFFFFFFF)
        -- 0x0004049c ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000404a0 XOR
        S.R21 = BitAnd(EsoDoom.BitXor(S.R15, S.R18), 0xFFFFFFFF)
        -- 0x000404a4 ADD
        S.R22 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x000404a8 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x000404ac XOR
        S.R21 = BitAnd(EsoDoom.BitXor(S.R21, S.R5), 0xFFFFFFFF)
        -- 0x000404b0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R19, S.R12), 0xFFFFFFFF)
        -- 0x000404b4 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x000404b8 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R13), 0xFFFFFFFF)
        -- 0x000404bc SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R27, 27), 0xFFFFFFFF)
        -- 0x000404c0 SLLI
        S.R19 = BitAnd((S.R27 * 32), 0xFFFFFFFF)
        -- 0x000404c4 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R11), 0xFFFFFFFF)
        -- 0x000404c8 ADD
        S.R19 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x000404cc ADD
        S.R19 = BitAnd((S.R19 + S.R21), 0xFFFFFFFF)
        -- 0x000404d0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x000404d4 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x000404d8 ADD
        S.R8 = BitAnd((S.R8 + S.R21), 0xFFFFFFFF)
        -- 0x000404dc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x000404e0 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x000404e4 ADD
        S.R5 = BitAnd((S.R5 + S.R21), 0xFFFFFFFF)
        -- 0x000404e8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R18, S.R5), 0xFFFFFFFF)
        -- 0x000404ec ADD
        S.R21 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x000404f0 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000404f4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R20), 0xFFFFFFFF)
        -- 0x000404f8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R27), 0xFFFFFFFF)
        -- 0x000404fc XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R14), 0xFFFFFFFF)
        -- 0x00040500 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R31, S.R30), 0xFFFFFFFF)
        -- 0x00040504 ADD
        S.R22 = BitAnd((S.R22 + S.R21), 0xFFFFFFFF)
        -- 0x00040508 SLLI
        S.R31 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x0004050c SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040510 ADD
        S.R21 = BitAnd((S.R21 + S.R31), 0xFFFFFFFF)
        -- 0x00040514 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R7, 31), 0xFFFFFFFF)
        -- 0x00040518 SLLI
        S.R7 = BitAnd((S.R7 * 2), 0xFFFFFFFF)
        -- 0x0004051c ADD
        S.R7 = BitAnd((S.R7 + S.R31), 0xFFFFFFFF)
        -- 0x00040520 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R27, 2), 0xFFFFFFFF)
        -- 0x00040524 SLLI
        S.R27 = BitAnd((S.R27 * 1073741824), 0xFFFFFFFF)
        -- 0x00040528 ADD
        S.R27 = BitAnd((S.R27 + S.R31), 0xFFFFFFFF)
        -- 0x0004052c ADD
        S.R31 = BitAnd((S.R7 + S.R9), 0xFFFFFFFF)
        -- 0x00040530 ADD
        S.R18 = BitAnd((S.R31 + S.R18), 0xFFFFFFFF)
        -- 0x00040534 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R5, S.R27), 0xFFFFFFFF)
        -- 0x00040538 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x0004053c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R19), 0xFFFFFFFF)
        -- 0x00040540 ADD
        S.R31 = BitAnd((S.R31 + S.R18), 0xFFFFFFFF)
        -- 0x00040544 SLLI
        S.R22 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040548 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R28), 0xFFFFFFFF)
        -- 0x0004054c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040550 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00040554 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040558 ADD
        S.R18 = BitAnd((S.R18 + S.R31), 0xFFFFFFFF)
        -- 0x0004055c SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040560 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040564 ADD
        S.R15 = BitAnd((S.R15 + S.R31), 0xFFFFFFFF)
        -- 0x00040568 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x0004056c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040570 ADD
        S.R19 = BitAnd((S.R19 + S.R31), 0xFFFFFFFF)
        -- 0x00040574 ADD
        S.R22 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00040578 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R27, S.R19), 0xFFFFFFFF)
        -- 0x0004057c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R29), 0xFFFFFFFF)
        -- 0x00040580 ADD
        S.R22 = BitAnd((S.R22 + S.R5), 0xFFFFFFFF)
        -- 0x00040584 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R25), 0xFFFFFFFF)
        -- 0x00040588 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R21), 0xFFFFFFFF)
        -- 0x0004058c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x00040590 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040594 ADD
        S.R31 = BitAnd((S.R31 + S.R22), 0xFFFFFFFF)
        -- 0x00040598 SLLI
        S.R30 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x0004059c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x000405a0 ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x000405a4 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x000405a8 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000405ac ADD
        S.R12 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x000405b0 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000405b4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000405b8 ADD
        S.R21 = BitAnd((S.R21 + S.R30), 0xFFFFFFFF)
        -- 0x000405bc ADD
        S.R30 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000405c0 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x000405c4 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R19, S.R21), 0xFFFFFFFF)
        -- 0x000405c8 ADD
        S.R22 = BitAnd((S.R22 + S.R31), 0xFFFFFFFF)
        -- 0x000405cc XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x000405d0 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R18), 0xFFFFFFFF)
        -- 0x000405d4 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x000405d8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x000405dc ADD
        S.R27 = BitAnd((S.R27 + S.R30), 0xFFFFFFFF)
        -- 0x000405e0 SLLI
        S.R29 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000405e4 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000405e8 ADD
        S.R30 = BitAnd((S.R30 + S.R29), 0xFFFFFFFF)
        -- 0x000405ec SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x000405f0 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x000405f4 ADD
        S.R5 = BitAnd((S.R5 + S.R29), 0xFFFFFFFF)
        -- 0x000405f8 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x000405fc SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040600 ADD
        S.R18 = BitAnd((S.R18 + S.R29), 0xFFFFFFFF)
        -- 0x00040604 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00040608 ADD
        S.R29 = BitAnd((S.R5 + S.R9), 0xFFFFFFFF)
        -- 0x0004060c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R21, S.R18), 0xFFFFFFFF)
        -- 0x00040610 ADD
        S.R19 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00040614 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040618 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R22), 0xFFFFFFFF)
        -- 0x0004061c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040620 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040624 ADD
        S.R27 = BitAnd((S.R27 + S.R19), 0xFFFFFFFF)
        -- 0x00040628 SLLI
        S.R6 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x0004062c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x00040630 ADD
        S.R19 = BitAnd((S.R19 + S.R6), 0xFFFFFFFF)
        -- 0x00040634 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040638 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x0004063c ADD
        S.R31 = BitAnd((S.R31 + S.R6), 0xFFFFFFFF)
        -- 0x00040640 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040644 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040648 ADD
        S.R22 = BitAnd((S.R22 + S.R6), 0xFFFFFFFF)
        -- 0x0004064c ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040650 ADD
        S.R6 = BitAnd((S.R31 + S.R9), 0xFFFFFFFF)
        -- 0x00040654 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040658 ADD
        S.R21 = BitAnd((S.R6 + S.R21), 0xFFFFFFFF)
        -- 0x0004065c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040660 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R30), 0xFFFFFFFF)
        -- 0x00040664 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040668 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R16, S.R20), 0xFFFFFFFF)
        -- 0x0004066c ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040670 SLLI
        S.R16 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040674 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040678 ADD
        S.R21 = BitAnd((S.R21 + S.R16), 0xFFFFFFFF)
        -- 0x0004067c SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040680 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040684 ADD
        S.R29 = BitAnd((S.R29 + S.R16), 0xFFFFFFFF)
        -- 0x00040688 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x0004068c SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x00040690 ADD
        S.R30 = BitAnd((S.R30 + S.R16), 0xFFFFFFFF)
        -- 0x00040694 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040698 ADD
        S.R16 = BitAnd((S.R29 + S.R9), 0xFFFFFFFF)
        -- 0x0004069c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R22, S.R30), 0xFFFFFFFF)
        -- 0x000406a0 ADD
        S.R18 = BitAnd((S.R16 + S.R18), 0xFFFFFFFF)
        -- 0x000406a4 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R10), 0xFFFFFFFF)
        -- 0x000406a8 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R19), 0xFFFFFFFF)
        -- 0x000406ac XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x000406b0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x000406b4 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x000406b8 SLLI
        S.R13 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x000406bc SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x000406c0 ADD
        S.R18 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x000406c4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x000406c8 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x000406cc ADD
        S.R6 = BitAnd((S.R6 + S.R13), 0xFFFFFFFF)
        -- 0x000406d0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x000406d4 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x000406d8 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x000406dc ADD
        S.R19 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x000406e0 ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x000406e4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000406e8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R30, S.R19), 0xFFFFFFFF)
        -- 0x000406ec XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000406f0 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x000406f4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000406f8 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x000406fc SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040700 SLLI
        S.R20 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040704 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040708 ADD
        S.R20 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004070c ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x00040710 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040714 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040718 ADD
        S.R16 = BitAnd((S.R16 + S.R22), 0xFFFFFFFF)
        -- 0x0004071c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040720 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040724 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040728 ADD
        S.R22 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x0004072c ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x00040730 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R19, S.R21), 0xFFFFFFFF)
        -- 0x00040734 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R18), 0xFFFFFFFF)
        -- 0x00040738 ADD
        S.R30 = BitAnd((S.R30 + S.R22), 0xFFFFFFFF)
        -- 0x0004073c SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040740 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040744 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040748 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x0004074c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040750 ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x00040754 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040758 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0004075c ADD
        S.R13 = BitAnd((S.R13 + S.R30), 0xFFFFFFFF)
        -- 0x00040760 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040764 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040768 ADD
        S.R18 = BitAnd((S.R18 + S.R30), 0xFFFFFFFF)
        -- 0x0004076c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R17), 0xFFFFFFFF)
        -- 0x00040770 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R28, S.R15), 0xFFFFFFFF)
        -- 0x00040774 ADD
        S.R9 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040778 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R21, S.R18), 0xFFFFFFFF)
        -- 0x0004077c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R20), 0xFFFFFFFF)
        -- 0x00040780 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040784 ADD
        S.R9 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040788 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x0004078c SLLI
        S.R28 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040790 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040794 ADD
        S.R19 = BitAnd((S.R19 + S.R28), 0xFFFFFFFF)
        -- 0x00040798 ADD
        S.R19 = BitAnd((S.R19 + S.R9), 0xFFFFFFFF)
        -- 0x0004079c SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x000407a0 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x000407a4 ADD
        S.R30 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x000407a8 LUI
        S.R9 = 0x8f1bc000
        -- 0x000407ac ADDI
        S.R9 = BitAnd((S.R9 + (-804)), 0xFFFFFFFF)
        -- 0x000407b0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R25, S.R11), 0xFFFFFFFF)
        -- 0x000407b4 ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x000407b8 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x000407bc ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000407c0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x000407c4 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000407c8 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000407cc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x000407d0 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x000407d4 ADD
        S.R20 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x000407d8 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x000407dc AND
        S.R27 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x000407e0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x000407e4 AND
        S.R21 = EsoDoom.BitAnd(S.R21, S.R18)
        -- 0x000407e8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x000407ec OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R27), 0xFFFFFFFF)
        -- 0x000407f0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x000407f4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x000407f8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000407fc SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040800 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040804 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040808 ADD
        S.R28 = BitAnd((S.R28 + S.R25), 0xFFFFFFFF)
        -- 0x0004080c ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040810 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040814 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040818 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R20)
        -- 0x0004081c AND
        S.R18 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040820 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040824 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00040828 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004082c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x00040830 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040834 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040838 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x0004083c ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040840 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040844 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040848 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x0004084c ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x00040850 ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040854 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040858 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x0004085c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040860 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040864 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040868 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x0004086c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040870 ADD
        S.R19 = BitAnd((S.R19 + S.R20), 0xFFFFFFFF)
        -- 0x00040874 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040878 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x0004087c AND
        S.R27 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040880 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x00040884 AND
        S.R20 = EsoDoom.BitAnd(S.R20, S.R22)
        -- 0x00040888 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x0004088c OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x00040890 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040894 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040898 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x0004089c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000408a0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000408a4 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000408a8 ADD
        S.R11 = BitAnd((S.R11 + S.R25), 0xFFFFFFFF)
        -- 0x000408ac ADD
        S.R27 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000408b0 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x000408b4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000408b8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x000408bc AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x000408c0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x000408c4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x000408c8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000408cc XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x000408d0 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x000408d4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x000408d8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x000408dc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000408e0 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x000408e4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000408e8 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x000408ec ADD
        S.R14 = BitAnd((S.R14 + S.R25), 0xFFFFFFFF)
        -- 0x000408f0 ADD
        S.R25 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000408f4 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000408f8 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x000408fc SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040900 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040904 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040908 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x0004090c SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040910 ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040914 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040918 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x0004091c AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040920 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040924 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040928 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x0004092c OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x00040930 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040934 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040938 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0004093c SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040940 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040944 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040948 ADD
        S.R10 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x0004094c ADD
        S.R27 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00040950 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040954 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040958 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x0004095c AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040960 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040964 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040968 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004096c XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R16), 0xFFFFFFFF)
        -- 0x00040970 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040974 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040978 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R11), 0xFFFFFFFF)
        -- 0x0004097c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040980 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040984 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x00040988 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x0004098c ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00040990 ADD
        S.R25 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x00040994 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040998 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x0004099c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x000409a0 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x000409a4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x000409a8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x000409ac SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x000409b0 ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x000409b4 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x000409b8 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x000409bc AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x000409c0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R13), 0xFFFFFFFF)
        -- 0x000409c4 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x000409c8 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R14), 0xFFFFFFFF)
        -- 0x000409cc OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x000409d0 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x000409d4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x000409d8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R7, 31), 0xFFFFFFFF)
        -- 0x000409dc SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x000409e0 SLLI
        S.R7 = BitAnd((S.R7 * 2), 0xFFFFFFFF)
        -- 0x000409e4 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x000409e8 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x000409ec OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x000409f0 ADD
        S.R27 = BitAnd((S.R7 + S.R9), 0xFFFFFFFF)
        -- 0x000409f4 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x000409f8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x000409fc AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040a00 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040a04 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040a08 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040a0c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00040a10 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040a14 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040a18 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00040a1c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040a20 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040a24 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040a28 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040a2c ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x00040a30 ADD
        S.R25 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00040a34 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040a38 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040a3c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040a40 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040a44 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040a48 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040a4c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040a50 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040a54 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040a58 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040a5c AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040a60 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040a64 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R19)
        -- 0x00040a68 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x00040a6c OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R27), 0xFFFFFFFF)
        -- 0x00040a70 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040a74 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040a78 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040a7c SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040a80 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040a84 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040a88 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x00040a8c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040a90 ADD
        S.R27 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00040a94 ADD
        S.R27 = BitAnd((S.R27 + S.R19), 0xFFFFFFFF)
        -- 0x00040a98 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R21)
        -- 0x00040a9c AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040aa0 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x00040aa4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R19), 0xFFFFFFFF)
        -- 0x00040aa8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040aac XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x00040ab0 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040ab4 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040ab8 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x00040abc ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040ac0 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040ac4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x00040ac8 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040acc ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x00040ad0 ADD
        S.R25 = BitAnd((S.R5 + S.R9), 0xFFFFFFFF)
        -- 0x00040ad4 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040ad8 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x00040adc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040ae0 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040ae4 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x00040ae8 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040aec SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040af0 ADD
        S.R20 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x00040af4 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040af8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040afc AND
        S.R27 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040b00 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040b04 AND
        S.R21 = EsoDoom.BitAnd(S.R21, S.R18)
        -- 0x00040b08 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040b0c OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R27), 0xFFFFFFFF)
        -- 0x00040b10 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040b14 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040b18 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040b1c SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040b20 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040b24 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040b28 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040b2c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040b30 ADD
        S.R27 = BitAnd((S.R31 + S.R9), 0xFFFFFFFF)
        -- 0x00040b34 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040b38 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R20)
        -- 0x00040b3c AND
        S.R18 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040b40 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040b44 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00040b48 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040b4c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040b50 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040b54 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040b58 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040b5c ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040b60 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040b64 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040b68 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040b6c ADD
        S.R29 = BitAnd((S.R29 + S.R25), 0xFFFFFFFF)
        -- 0x00040b70 ADD
        S.R25 = BitAnd((S.R29 + S.R9), 0xFFFFFFFF)
        -- 0x00040b74 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040b78 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040b7c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040b80 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040b84 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040b88 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040b8c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040b90 ADD
        S.R19 = BitAnd((S.R19 + S.R20), 0xFFFFFFFF)
        -- 0x00040b94 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040b98 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040b9c AND
        S.R27 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040ba0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R10), 0xFFFFFFFF)
        -- 0x00040ba4 AND
        S.R20 = EsoDoom.BitAnd(S.R20, S.R22)
        -- 0x00040ba8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00040bac OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x00040bb0 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040bb4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00040bb8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040bbc SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040bc0 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040bc4 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040bc8 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x00040bcc OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040bd0 ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040bd4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040bd8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040bdc AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040be0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040be4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040be8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040bec XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x00040bf0 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040bf4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040bf8 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040bfc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040c00 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040c04 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040c08 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040c0c ADD
        S.R16 = BitAnd((S.R16 + S.R25), 0xFFFFFFFF)
        -- 0x00040c10 ADD
        S.R25 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040c14 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040c18 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040c1c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040c20 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040c24 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040c28 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040c2c SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c30 ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040c34 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040c38 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x00040c3c AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040c40 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040c44 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040c48 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040c4c OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x00040c50 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040c54 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040c58 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040c5c SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040c60 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c64 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040c68 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x00040c6c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040c70 ADD
        S.R27 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040c74 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040c78 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x00040c7c AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040c80 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00040c84 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040c88 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040c8c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00040c90 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040c94 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040c98 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040c9c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040ca0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040ca4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x00040ca8 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00040cac ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00040cb0 ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x00040cb4 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040cb8 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040cbc SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040cc0 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040cc4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040cc8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040ccc SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040cd0 ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x00040cd4 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040cd8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00040cdc AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040ce0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00040ce4 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x00040ce8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040cec OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x00040cf0 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040cf4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040cf8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040cfc SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040d00 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d04 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040d08 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x00040d0c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040d10 ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040d14 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040d18 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x00040d1c AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040d20 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040d24 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040d28 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040d2c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x00040d30 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040d34 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040d38 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x00040d3c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040d40 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040d44 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040d48 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00040d4c ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x00040d50 ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040d54 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d58 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040d5c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040d60 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040d64 ADD
        S.R22 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d68 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040d6c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d70 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040d74 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040d78 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040d7c AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040d80 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x00040d84 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040d88 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00040d8c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R27), 0xFFFFFFFF)
        -- 0x00040d90 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d94 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00040d98 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040d9c SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00040da0 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040da4 ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x00040da8 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040dac OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040db0 ADD
        S.R9 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040db4 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040db8 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R21)
        -- 0x00040dbc AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040dc0 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R19), 0xFFFFFFFF)
        -- 0x00040dc4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x00040dc8 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040dcc SLLI
        S.R19 = BitAnd((S.R25 * 32), 0xFFFFFFFF)
        -- 0x00040dd0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x00040dd4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R25, 27), 0xFFFFFFFF)
        -- 0x00040dd8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00040ddc ADD
        S.R22 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x00040de0 ADD
        S.R22 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040de4 LUI
        S.R19 = 0xca62c000
        -- 0x00040de8 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040dec SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040df0 ADDI
        S.R19 = BitAnd((S.R19 + (470)), 0xFFFFFFFF)
        -- 0x00040df4 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040df8 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x00040dfc SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040e00 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e04 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040e08 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040e0c ADD
        S.R10 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00040e10 ADD
        S.R21 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040e14 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R18, S.R20), 0xFFFFFFFF)
        -- 0x00040e18 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R25), 0xFFFFFFFF)
        -- 0x00040e1c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040e20 ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040e24 SLLI
        S.R8 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040e28 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040e2c XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00040e30 ADD
        S.R21 = BitAnd((S.R21 + S.R8), 0xFFFFFFFF)
        -- 0x00040e34 ADD
        S.R21 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x00040e38 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x00040e3c SLLI
        S.R9 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x00040e40 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040e44 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R25, 2), 0xFFFFFFFF)
        -- 0x00040e48 SLLI
        S.R25 = BitAnd((S.R25 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e4c ADD
        S.R25 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x00040e50 ADD
        S.R8 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040e54 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040e58 XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x00040e5c XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040e60 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x00040e64 ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x00040e68 SLLI
        S.R7 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040e6c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R16), 0xFFFFFFFF)
        -- 0x00040e70 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040e74 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R11), 0xFFFFFFFF)
        -- 0x00040e78 ADD
        S.R8 = BitAnd((S.R8 + S.R7), 0xFFFFFFFF)
        -- 0x00040e7c ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040e80 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R27, 31), 0xFFFFFFFF)
        -- 0x00040e84 SLLI
        S.R18 = BitAnd((S.R27 * 2), 0xFFFFFFFF)
        -- 0x00040e88 ADD
        S.R18 = BitAnd((S.R18 + S.R7), 0xFFFFFFFF)
        -- 0x00040e8c SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040e90 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e94 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x00040e98 ADD
        S.R7 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040e9c ADD
        S.R20 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040ea0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040ea4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R21), 0xFFFFFFFF)
        -- 0x00040ea8 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040eac SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00040eb0 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00040eb4 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040eb8 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00040ebc ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040ec0 ADD
        S.R20 = BitAnd((S.R20 + S.R7), 0xFFFFFFFF)
        -- 0x00040ec4 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040ec8 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040ecc ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x00040ed0 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040ed4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ed8 ADD
        S.R21 = BitAnd((S.R21 + S.R7), 0xFFFFFFFF)
        -- 0x00040edc ADD
        S.R7 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00040ee0 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040ee4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040ee8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x00040eec XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00040ef0 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x00040ef4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R9), 0xFFFFFFFF)
        -- 0x00040ef8 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x00040efc SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040f00 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040f04 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040f08 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040f0c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040f10 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040f14 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00040f18 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f1c ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040f20 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040f24 ADD
        S.R27 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x00040f28 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00040f2c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040f30 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040f34 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040f38 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040f3c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R18), 0xFFFFFFFF)
        -- 0x00040f40 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f44 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00040f48 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00040f4c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040f50 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040f54 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040f58 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x00040f5c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040f60 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f64 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040f68 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040f6c ADD
        S.R27 = BitAnd((S.R12 + S.R19), 0xFFFFFFFF)
        -- 0x00040f70 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x00040f74 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x00040f78 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040f7c XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x00040f80 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x00040f84 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R10), 0xFFFFFFFF)
        -- 0x00040f88 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f8c SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040f90 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040f94 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040f98 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x00040f9c SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040fa0 ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00040fa4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040fa8 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00040fac ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040fb0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040fb4 ADD
        S.R27 = BitAnd((S.R5 + S.R19), 0xFFFFFFFF)
        -- 0x00040fb8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00040fbc XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040fc0 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040fc4 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040fc8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040fcc XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040fd0 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040fd4 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040fd8 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040fdc ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040fe0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040fe4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040fe8 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040fec SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040ff0 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ff4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040ff8 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00040ffc ADD
        S.R27 = BitAnd((S.R31 + S.R19), 0xFFFFFFFF)
        -- 0x00041000 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00041004 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00041008 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004100c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00041010 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00041014 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00041018 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004101c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00041020 SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00041024 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00041028 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x0004102c SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00041030 ADD
        S.R29 = BitAnd((S.R29 + S.R27), 0xFFFFFFFF)
        -- 0x00041034 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00041038 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x0004103c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00041040 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00041044 ADD
        S.R27 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00041048 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x0004104c XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00041050 ADD
        S.R27 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00041054 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R9), 0xFFFFFFFF)
        -- 0x00041058 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x0004105c XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00041060 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041064 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00041068 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x0004106c ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041070 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00041074 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00041078 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x0004107c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00041080 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00041084 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041088 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x0004108c ADD
        S.R27 = BitAnd((S.R6 + S.R19), 0xFFFFFFFF)
        -- 0x00041090 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041094 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00041098 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x0004109c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R18), 0xFFFFFFFF)
        -- 0x000410a0 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x000410a4 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x000410a8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410ac SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x000410b0 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x000410b4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000410b8 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x000410bc SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x000410c0 ADD
        S.R16 = BitAnd((S.R16 + S.R27), 0xFFFFFFFF)
        -- 0x000410c4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x000410c8 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x000410cc ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x000410d0 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x000410d4 ADD
        S.R27 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000410d8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x000410dc XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x000410e0 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x000410e4 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x000410e8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x000410ec XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x000410f0 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410f4 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000410f8 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000410fc ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00041100 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00041104 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00041108 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x0004110c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00041110 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041114 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041118 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x0004111c ADD
        S.R27 = BitAnd((S.R13 + S.R19), 0xFFFFFFFF)
        -- 0x00041120 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00041124 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00041128 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x0004112c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00041130 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00041134 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00041138 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004113c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00041140 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00041144 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041148 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x0004114c SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00041150 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00041154 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00041158 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x0004115c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00041160 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00041164 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00041168 ADD
        S.R27 = BitAnd((S.R30 + S.R19), 0xFFFFFFFF)
        -- 0x0004116c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00041170 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00041174 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00041178 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x0004117c ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00041180 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00041184 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00041188 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x0004118c SLLI
        S.R5 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00041190 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041194 ADD
        S.R5 = BitAnd((S.R20 + S.R5), 0xFFFFFFFF)
        -- 0x00041198 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0004119c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000411a0 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x000411a4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000411a8 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x000411ac ADD
        S.R21 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x000411b0 ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x000411b4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000411b8 ADD
        S.R25 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x000411bc XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x000411c0 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x000411c4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R9), 0xFFFFFFFF)
        -- 0x000411c8 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000411cc SLLI
        S.R27 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x000411d0 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000411d4 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x000411d8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000411dc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x000411e0 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x000411e4 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000411e8 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x000411ec ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x000411f0 ADD
        S.R17 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000411f4 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x000411f8 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x000411fc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00041200 ADD
        S.R20 = BitAnd((S.R17 + S.R19), 0xFFFFFFFF)
        -- 0x00041204 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041208 ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x0004120c SLLI
        S.R25 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00041210 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00041214 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x00041218 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R18), 0xFFFFFFFF)
        -- 0x0004121c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x00041220 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00041224 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00041228 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x0004122c ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00041230 ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00041234 ADD
        S.R31 = BitAnd((S.R31 + S.R20), 0xFFFFFFFF)
        -- 0x00041238 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0004123c ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00041240 ADD
        S.R30 = BitAnd((S.R30 + S.R31), 0xFFFFFFFF)
        -- 0x00041244 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00041248 ADD
        S.R31 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x0004124c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R8, S.R5), 0xFFFFFFFF)
        -- 0x00041250 ADD
        S.R31 = BitAnd((S.R31 + S.R21), 0xFFFFFFFF)
        -- 0x00041254 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00041258 SLLI
        S.R21 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x0004125c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00041260 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x00041264 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R7), 0xFFFFFFFF)
        -- 0x00041268 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x0004126c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00041270 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041274 ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00041278 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R6), 0xFFFFFFFF)
        -- 0x0004127c ADD
        S.R29 = BitAnd((S.R29 + S.R31), 0xFFFFFFFF)
        -- 0x00041280 ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x00041284 ADD
        S.R28 = BitAnd((S.R28 + S.R21), 0xFFFFFFFF)
        -- 0x00041288 ADD
        S.R28 = BitAnd((S.R28 + S.R29), 0xFFFFFFFF)
        -- 0x0004128c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00041290 ADD
        S.R20 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00041294 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x00041298 ADD
        S.R20 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x0004129c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000412a0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x000412a4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000412a8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R30), 0xFFFFFFFF)
        -- 0x000412ac SLLI
        S.R18 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x000412b0 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x000412b4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000412b8 SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x000412bc ADD
        S.R30 = BitAnd((S.R30 + S.R8), 0xFFFFFFFF)
        -- 0x000412c0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x000412c4 ADD
        S.R6 = BitAnd((S.R6 + S.R20), 0xFFFFFFFF)
        -- 0x000412c8 ADD
        S.R29 = BitAnd((S.R29 + S.R18), 0xFFFFFFFF)
        -- 0x000412cc ADD
        S.R16 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000412d0 ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000412d4 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x000412d8 ADD
        S.R11 = BitAnd((S.R29 + S.R6), 0xFFFFFFFF)
        -- 0x000412dc XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R7, S.R30), 0xFFFFFFFF)
        -- 0x000412e0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x000412e4 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x000412e8 ADD
        S.R16 = BitAnd((S.R16 + S.R5), 0xFFFFFFFF)
        -- 0x000412ec XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R28), 0xFFFFFFFF)
        -- 0x000412f0 SLLI
        S.R5 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x000412f4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000412f8 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x000412fc SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00041300 SLLI
        S.R12 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x00041304 ADD
        S.R12 = BitAnd((S.R12 + S.R31), 0xFFFFFFFF)
        -- 0x00041308 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004130c ADD
        S.R16 = BitAnd((S.R16 + S.R29), 0xFFFFFFFF)
        -- 0x00041310 ADD
        S.R13 = BitAnd((S.R6 + S.R5), 0xFFFFFFFF)
        -- 0x00041314 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041318 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0004131c ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00041320 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R30, S.R12), 0xFFFFFFFF)
        -- 0x00041324 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x00041328 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004132c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00041330 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x00041334 SLLI
        S.R28 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00041338 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x0004133c SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x00041340 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00041344 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041348 ADD
        S.R11 = BitAnd((S.R11 + S.R6), 0xFFFFFFFF)
        -- 0x0004134c ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x00041350 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00041354 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041358 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004135c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x00041360 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00041364 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00041368 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x0004136c ADD
        S.R24 = BitAnd((S.R24 + S.R19), 0xFFFFFFFF)
        -- 0x00041370 ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00041374 LW
        S.R13 = S.mem[(S.R23 + (16))] or 0
        -- 0x00041378 ADD
        S.R15 = BitAnd((S.R15 + S.R24), 0xFFFFFFFF)
        -- 0x0004137c ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00041380 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00041384 ADD
        S.R16 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00041388 LW
        S.R13 = S.mem[(S.R23 + (4))] or 0
        -- 0x0004138c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x00041390 SLLI
        S.R6 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00041394 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00041398 LW
        S.R14 = S.mem[(S.R23 + (12))] or 0
        -- 0x0004139c LW
        S.R8 = S.mem[(S.R2 + (108))] or 0
        -- 0x000413a0 ADD
        S.R17 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x000413a4 ADD
        S.R12 = BitAnd((S.R10 + S.R26), 0xFFFFFFFF)
        -- 0x000413a8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000413ac ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x000413b0 SW
        S.mem[(S.R23 + (16))] = S.R16
        -- 0x000413b4 SW
        S.mem[(S.R23 + (4))] = S.R13
        -- 0x000413b8 SW
        S.mem[(S.R23 + (12))] = S.R14
        -- 0x000413bc SW
        S.mem[(S.R23 + (0))] = S.R15
        -- 0x000413c0 SW
        S.mem[(S.R23 + (8))] = S.R12
        -- 0x000413c4 LW
        S.R9 = S.mem[(S.R2 + (104))] or 0
        -- 0x000413c8 LW
        S.R18 = S.mem[(S.R2 + (100))] or 0
        -- 0x000413cc LW
        S.R19 = S.mem[(S.R2 + (96))] or 0
        -- 0x000413d0 LW
        S.R20 = S.mem[(S.R2 + (92))] or 0
        -- 0x000413d4 LW
        S.R21 = S.mem[(S.R2 + (88))] or 0
        -- 0x000413d8 LW
        S.R22 = S.mem[(S.R2 + (84))] or 0
        -- 0x000413dc LW
        S.R23 = S.mem[(S.R2 + (80))] or 0
        -- 0x000413e0 LW
        S.R24 = S.mem[(S.R2 + (76))] or 0
        -- 0x000413e4 LW
        S.R25 = S.mem[(S.R2 + (72))] or 0
        -- 0x000413e8 LW
        S.R26 = S.mem[(S.R2 + (68))] or 0
        -- 0x000413ec LW
        S.R27 = S.mem[(S.R2 + (64))] or 0
        -- 0x000413f0 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x000413f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x40000] = 1278

EsoDoom.AotBlocks[0x40004] = function(S)
        -- 0x00040004 ADD
        S.R17 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00040008 SLLI
        S.R19 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x0004000c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x00040010 ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00040014 LBU
        do local a = S.R11 + (63); local m = a % 4
          S.R19 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00040018 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0004001c ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00040020 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R28)
        -- 0x00040024 ADD
        S.R17 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00040028 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x0004002c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x00040030 SB
        do local a = S.R2 + (60)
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
        -- 0x00040034 ADD
        S.R11 = BitAnd((S.R11 + S.R17), 0xFFFFFFFF)
        -- 0x00040038 LW
        S.R21 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004003c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x00040040 SLLI
        S.R9 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040044 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x00040048 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x0004004c ADD
        S.R28 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x00040050 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040054 ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00040058 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x0004005c ADD
        S.R9 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00040060 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R10)
        -- 0x00040064 ADD
        S.R13 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00040068 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x0004006c ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00040070 SLLI
        S.R9 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x00040074 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R17, 27), 0xFFFFFFFF)
        -- 0x00040078 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0004007c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00040080 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00040084 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00040088 SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x0004008c ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040090 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x00040094 ADD
        S.R9 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00040098 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R17)
        -- 0x0004009c ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x000400a0 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R30), 0xFFFFFFFF)
        -- 0x000400a4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R28), 0xFFFFFFFF)
        -- 0x000400a8 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000400ac XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R25), 0xFFFFFFFF)
        -- 0x000400b0 SLLI
        S.R9 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x000400b4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x000400b8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x000400bc ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000400c0 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x000400c4 SLLI
        S.R17 = BitAnd((S.R17 * 1073741824), 0xFFFFFFFF)
        -- 0x000400c8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000400cc ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000400d0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000400d4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000400d8 ADD
        S.R31 = BitAnd((S.R31 + S.R11), 0xFFFFFFFF)
        -- 0x000400dc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x000400e0 ADD
        S.R9 = BitAnd((S.R31 + S.R15), 0xFFFFFFFF)
        -- 0x000400e4 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R13)
        -- 0x000400e8 ADD
        S.R9 = BitAnd((S.R9 + S.R28), 0xFFFFFFFF)
        -- 0x000400ec XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R29), 0xFFFFFFFF)
        -- 0x000400f0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x000400f4 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000400f8 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x000400fc SLLI
        S.R9 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00040100 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x00040104 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R21), 0xFFFFFFFF)
        -- 0x00040108 ADD
        S.R28 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x0004010c SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00040110 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x00040114 ADD
        S.R28 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x00040118 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0004011c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040120 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040124 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00040128 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x0004012c ADD
        S.R9 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00040130 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R14)
        -- 0x00040134 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040138 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x0004013c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R17), 0xFFFFFFFF)
        -- 0x00040140 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040144 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R7), 0xFFFFFFFF)
        -- 0x00040148 SLLI
        S.R9 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x0004014c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x00040150 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R19), 0xFFFFFFFF)
        -- 0x00040154 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00040158 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0004015c SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x00040160 ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040164 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040168 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x0004016c SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00040170 ADD
        S.R30 = BitAnd((S.R30 + S.R11), 0xFFFFFFFF)
        -- 0x00040174 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00040178 ADD
        S.R9 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x0004017c AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R28)
        -- 0x00040180 ADD
        S.R9 = BitAnd((S.R9 + S.R17), 0xFFFFFFFF)
        -- 0x00040184 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040188 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0004018c ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040190 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R22), 0xFFFFFFFF)
        -- 0x00040194 SLLI
        S.R9 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040198 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x0004019c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R31), 0xFFFFFFFF)
        -- 0x000401a0 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000401a4 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x000401a8 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x000401ac ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x000401b0 ADD
        S.R28 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x000401b4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x000401b8 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x000401bc ADD
        S.R29 = BitAnd((S.R29 + S.R11), 0xFFFFFFFF)
        -- 0x000401c0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x000401c4 ADD
        S.R15 = BitAnd((S.R29 + S.R15), 0xFFFFFFFF)
        -- 0x000401c8 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R10)
        -- 0x000401cc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x000401d0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R27), 0xFFFFFFFF)
        -- 0x000401d4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000401d8 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000401dc SLLI
        S.R13 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x000401e0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R18), 0xFFFFFFFF)
        -- 0x000401e4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R17, 27), 0xFFFFFFFF)
        -- 0x000401e8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R12), 0xFFFFFFFF)
        -- 0x000401ec ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x000401f0 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000401f4 LUI
        S.R9 = 0x6ed9f000
        -- 0x000401f8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x000401fc SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040200 ADDI
        S.R9 = BitAnd((S.R9 + (-1119)), 0xFFFFFFFF)
        -- 0x00040204 ADD
        S.R6 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00040208 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x0004020c SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x00040210 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00040214 ADD
        S.R15 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040218 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004021c XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x00040220 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R20), 0xFFFFFFFF)
        -- 0x00040224 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x00040228 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R27, S.R25), 0xFFFFFFFF)
        -- 0x0004022c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00040230 SLLI
        S.R27 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x00040234 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R5), 0xFFFFFFFF)
        -- 0x00040238 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x0004023c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040240 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040244 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00040248 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x0004024c SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040250 ADD
        S.R16 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x00040254 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x00040258 SLLI
        S.R17 = BitAnd((S.R17 * 1073741824), 0xFFFFFFFF)
        -- 0x0004025c ADD
        S.R17 = BitAnd((S.R17 + S.R14), 0xFFFFFFFF)
        -- 0x00040260 ADD
        S.R14 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040264 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x00040268 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x0004026c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00040270 ADD
        S.R28 = BitAnd((S.R28 + S.R14), 0xFFFFFFFF)
        -- 0x00040274 SLLI
        S.R27 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00040278 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R21), 0xFFFFFFFF)
        -- 0x0004027c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 27), 0xFFFFFFFF)
        -- 0x00040280 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040284 ADD
        S.R14 = BitAnd((S.R14 + S.R27), 0xFFFFFFFF)
        -- 0x00040288 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x0004028c SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040290 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040294 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x00040298 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004029c SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x000402a0 ADD
        S.R11 = BitAnd((S.R11 + S.R28), 0xFFFFFFFF)
        -- 0x000402a4 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x000402a8 ADD
        S.R28 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x000402ac XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000402b0 ADD
        S.R10 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x000402b4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R19), 0xFFFFFFFF)
        -- 0x000402b8 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x000402bc XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R6), 0xFFFFFFFF)
        -- 0x000402c0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x000402c4 ADD
        S.R27 = BitAnd((S.R27 + S.R10), 0xFFFFFFFF)
        -- 0x000402c8 SLLI
        S.R25 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000402cc SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x000402d0 ADD
        S.R10 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x000402d4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R20, 31), 0xFFFFFFFF)
        -- 0x000402d8 SLLI
        S.R20 = BitAnd((S.R20 * 2), 0xFFFFFFFF)
        -- 0x000402dc ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000402e0 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000402e4 SLLI
        S.R15 = BitAnd((S.R15 * 1073741824), 0xFFFFFFFF)
        -- 0x000402e8 ADD
        S.R10 = BitAnd((S.R10 + S.R27), 0xFFFFFFFF)
        -- 0x000402ec ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x000402f0 ADD
        S.R27 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x000402f4 ADD
        S.R27 = BitAnd((S.R27 + S.R17), 0xFFFFFFFF)
        -- 0x000402f8 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x000402fc XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040300 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R22), 0xFFFFFFFF)
        -- 0x00040304 ADD
        S.R17 = BitAnd((S.R17 + S.R27), 0xFFFFFFFF)
        -- 0x00040308 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R31), 0xFFFFFFFF)
        -- 0x0004030c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x00040310 SLLI
        S.R8 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040314 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040318 ADD
        S.R8 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x0004031c ADD
        S.R8 = BitAnd((S.R8 + S.R17), 0xFFFFFFFF)
        -- 0x00040320 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040324 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040328 ADD
        S.R28 = BitAnd((S.R28 + S.R17), 0xFFFFFFFF)
        -- 0x0004032c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00040330 SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x00040334 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00040338 ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x0004033c ADD
        S.R27 = BitAnd((S.R27 + S.R11), 0xFFFFFFFF)
        -- 0x00040340 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00040344 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040348 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R7, S.R18), 0xFFFFFFFF)
        -- 0x0004034c ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x00040350 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R12), 0xFFFFFFFF)
        -- 0x00040354 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040358 SLLI
        S.R7 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x0004035c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R13), 0xFFFFFFFF)
        -- 0x00040360 ADD
        S.R7 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00040364 ADD
        S.R7 = BitAnd((S.R7 + S.R11), 0xFFFFFFFF)
        -- 0x00040368 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R25, 31), 0xFFFFFFFF)
        -- 0x0004036c SLLI
        S.R25 = BitAnd((S.R25 * 2), 0xFFFFFFFF)
        -- 0x00040370 ADD
        S.R25 = BitAnd((S.R25 + S.R11), 0xFFFFFFFF)
        -- 0x00040374 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00040378 SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x0004037c ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040380 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00040384 ADD
        S.R11 = BitAnd((S.R25 + S.R9), 0xFFFFFFFF)
        -- 0x00040388 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004038c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R30), 0xFFFFFFFF)
        -- 0x00040390 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R8), 0xFFFFFFFF)
        -- 0x00040394 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R20), 0xFFFFFFFF)
        -- 0x00040398 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R22, S.R5), 0xFFFFFFFF)
        -- 0x0004039c ADD
        S.R27 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x000403a0 SLLI
        S.R22 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x000403a4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x000403a8 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x000403ac SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000403b0 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x000403b4 ADD
        S.R17 = BitAnd((S.R17 + S.R22), 0xFFFFFFFF)
        -- 0x000403b8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000403bc SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x000403c0 ADD
        S.R8 = BitAnd((S.R8 + S.R22), 0xFFFFFFFF)
        -- 0x000403c4 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x000403c8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R10, S.R8), 0xFFFFFFFF)
        -- 0x000403cc ADD
        S.R27 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000403d0 ADD
        S.R27 = BitAnd((S.R27 + S.R14), 0xFFFFFFFF)
        -- 0x000403d4 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R7), 0xFFFFFFFF)
        -- 0x000403d8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x000403dc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000403e0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R29), 0xFFFFFFFF)
        -- 0x000403e4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 27), 0xFFFFFFFF)
        -- 0x000403e8 SLLI
        S.R18 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000403ec XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R28), 0xFFFFFFFF)
        -- 0x000403f0 ADD
        S.R18 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x000403f4 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x000403f8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x000403fc SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00040400 ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00040404 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040408 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x0004040c ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00040410 ADD
        S.R27 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040414 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R8, S.R7), 0xFFFFFFFF)
        -- 0x00040418 ADD
        S.R27 = BitAnd((S.R27 + S.R10), 0xFFFFFFFF)
        -- 0x0004041c XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R15), 0xFFFFFFFF)
        -- 0x00040420 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R5, S.R19), 0xFFFFFFFF)
        -- 0x00040424 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040428 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R6), 0xFFFFFFFF)
        -- 0x0004042c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040430 SLLI
        S.R5 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040434 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R25), 0xFFFFFFFF)
        -- 0x00040438 ADD
        S.R5 = BitAnd((S.R27 + S.R5), 0xFFFFFFFF)
        -- 0x0004043c ADD
        S.R5 = BitAnd((S.R5 + S.R22), 0xFFFFFFFF)
        -- 0x00040440 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040444 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040448 ADD
        S.R14 = BitAnd((S.R14 + S.R22), 0xFFFFFFFF)
        -- 0x0004044c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00040450 SLLI
        S.R15 = BitAnd((S.R15 * 1073741824), 0xFFFFFFFF)
        -- 0x00040454 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x00040458 ADD
        S.R27 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x0004045c XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R7, S.R15), 0xFFFFFFFF)
        -- 0x00040460 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040464 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R16), 0xFFFFFFFF)
        -- 0x00040468 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R18), 0xFFFFFFFF)
        -- 0x0004046c XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x00040470 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R21, S.R31), 0xFFFFFFFF)
        -- 0x00040474 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040478 SLLI
        S.R21 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x0004047c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x00040480 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040484 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040488 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004048c ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040490 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040494 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040498 ADD
        S.R18 = BitAnd((S.R18 + S.R21), 0xFFFFFFFF)
        -- 0x0004049c ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000404a0 XOR
        S.R21 = BitAnd(EsoDoom.BitXor(S.R15, S.R18), 0xFFFFFFFF)
        -- 0x000404a4 ADD
        S.R22 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x000404a8 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x000404ac XOR
        S.R21 = BitAnd(EsoDoom.BitXor(S.R21, S.R5), 0xFFFFFFFF)
        -- 0x000404b0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R19, S.R12), 0xFFFFFFFF)
        -- 0x000404b4 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x000404b8 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R13), 0xFFFFFFFF)
        -- 0x000404bc SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R27, 27), 0xFFFFFFFF)
        -- 0x000404c0 SLLI
        S.R19 = BitAnd((S.R27 * 32), 0xFFFFFFFF)
        -- 0x000404c4 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R11), 0xFFFFFFFF)
        -- 0x000404c8 ADD
        S.R19 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x000404cc ADD
        S.R19 = BitAnd((S.R19 + S.R21), 0xFFFFFFFF)
        -- 0x000404d0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x000404d4 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x000404d8 ADD
        S.R8 = BitAnd((S.R8 + S.R21), 0xFFFFFFFF)
        -- 0x000404dc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x000404e0 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x000404e4 ADD
        S.R5 = BitAnd((S.R5 + S.R21), 0xFFFFFFFF)
        -- 0x000404e8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R18, S.R5), 0xFFFFFFFF)
        -- 0x000404ec ADD
        S.R21 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x000404f0 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000404f4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R20), 0xFFFFFFFF)
        -- 0x000404f8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R27), 0xFFFFFFFF)
        -- 0x000404fc XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R14), 0xFFFFFFFF)
        -- 0x00040500 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R31, S.R30), 0xFFFFFFFF)
        -- 0x00040504 ADD
        S.R22 = BitAnd((S.R22 + S.R21), 0xFFFFFFFF)
        -- 0x00040508 SLLI
        S.R31 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x0004050c SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040510 ADD
        S.R21 = BitAnd((S.R21 + S.R31), 0xFFFFFFFF)
        -- 0x00040514 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R7, 31), 0xFFFFFFFF)
        -- 0x00040518 SLLI
        S.R7 = BitAnd((S.R7 * 2), 0xFFFFFFFF)
        -- 0x0004051c ADD
        S.R7 = BitAnd((S.R7 + S.R31), 0xFFFFFFFF)
        -- 0x00040520 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R27, 2), 0xFFFFFFFF)
        -- 0x00040524 SLLI
        S.R27 = BitAnd((S.R27 * 1073741824), 0xFFFFFFFF)
        -- 0x00040528 ADD
        S.R27 = BitAnd((S.R27 + S.R31), 0xFFFFFFFF)
        -- 0x0004052c ADD
        S.R31 = BitAnd((S.R7 + S.R9), 0xFFFFFFFF)
        -- 0x00040530 ADD
        S.R18 = BitAnd((S.R31 + S.R18), 0xFFFFFFFF)
        -- 0x00040534 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R5, S.R27), 0xFFFFFFFF)
        -- 0x00040538 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x0004053c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R19), 0xFFFFFFFF)
        -- 0x00040540 ADD
        S.R31 = BitAnd((S.R31 + S.R18), 0xFFFFFFFF)
        -- 0x00040544 SLLI
        S.R22 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040548 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R28), 0xFFFFFFFF)
        -- 0x0004054c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040550 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00040554 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040558 ADD
        S.R18 = BitAnd((S.R18 + S.R31), 0xFFFFFFFF)
        -- 0x0004055c SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040560 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040564 ADD
        S.R15 = BitAnd((S.R15 + S.R31), 0xFFFFFFFF)
        -- 0x00040568 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x0004056c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040570 ADD
        S.R19 = BitAnd((S.R19 + S.R31), 0xFFFFFFFF)
        -- 0x00040574 ADD
        S.R22 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00040578 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R27, S.R19), 0xFFFFFFFF)
        -- 0x0004057c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R29), 0xFFFFFFFF)
        -- 0x00040580 ADD
        S.R22 = BitAnd((S.R22 + S.R5), 0xFFFFFFFF)
        -- 0x00040584 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R25), 0xFFFFFFFF)
        -- 0x00040588 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R21), 0xFFFFFFFF)
        -- 0x0004058c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x00040590 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040594 ADD
        S.R31 = BitAnd((S.R31 + S.R22), 0xFFFFFFFF)
        -- 0x00040598 SLLI
        S.R30 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x0004059c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x000405a0 ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x000405a4 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x000405a8 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000405ac ADD
        S.R12 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x000405b0 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000405b4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000405b8 ADD
        S.R21 = BitAnd((S.R21 + S.R30), 0xFFFFFFFF)
        -- 0x000405bc ADD
        S.R30 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000405c0 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x000405c4 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R19, S.R21), 0xFFFFFFFF)
        -- 0x000405c8 ADD
        S.R22 = BitAnd((S.R22 + S.R31), 0xFFFFFFFF)
        -- 0x000405cc XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x000405d0 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R18), 0xFFFFFFFF)
        -- 0x000405d4 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x000405d8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x000405dc ADD
        S.R27 = BitAnd((S.R27 + S.R30), 0xFFFFFFFF)
        -- 0x000405e0 SLLI
        S.R29 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000405e4 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000405e8 ADD
        S.R30 = BitAnd((S.R30 + S.R29), 0xFFFFFFFF)
        -- 0x000405ec SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x000405f0 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x000405f4 ADD
        S.R5 = BitAnd((S.R5 + S.R29), 0xFFFFFFFF)
        -- 0x000405f8 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x000405fc SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040600 ADD
        S.R18 = BitAnd((S.R18 + S.R29), 0xFFFFFFFF)
        -- 0x00040604 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00040608 ADD
        S.R29 = BitAnd((S.R5 + S.R9), 0xFFFFFFFF)
        -- 0x0004060c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R21, S.R18), 0xFFFFFFFF)
        -- 0x00040610 ADD
        S.R19 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00040614 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040618 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R22), 0xFFFFFFFF)
        -- 0x0004061c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040620 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040624 ADD
        S.R27 = BitAnd((S.R27 + S.R19), 0xFFFFFFFF)
        -- 0x00040628 SLLI
        S.R6 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x0004062c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x00040630 ADD
        S.R19 = BitAnd((S.R19 + S.R6), 0xFFFFFFFF)
        -- 0x00040634 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040638 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x0004063c ADD
        S.R31 = BitAnd((S.R31 + S.R6), 0xFFFFFFFF)
        -- 0x00040640 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040644 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040648 ADD
        S.R22 = BitAnd((S.R22 + S.R6), 0xFFFFFFFF)
        -- 0x0004064c ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040650 ADD
        S.R6 = BitAnd((S.R31 + S.R9), 0xFFFFFFFF)
        -- 0x00040654 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040658 ADD
        S.R21 = BitAnd((S.R6 + S.R21), 0xFFFFFFFF)
        -- 0x0004065c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040660 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R30), 0xFFFFFFFF)
        -- 0x00040664 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040668 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R16, S.R20), 0xFFFFFFFF)
        -- 0x0004066c ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040670 SLLI
        S.R16 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040674 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040678 ADD
        S.R21 = BitAnd((S.R21 + S.R16), 0xFFFFFFFF)
        -- 0x0004067c SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040680 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040684 ADD
        S.R29 = BitAnd((S.R29 + S.R16), 0xFFFFFFFF)
        -- 0x00040688 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x0004068c SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x00040690 ADD
        S.R30 = BitAnd((S.R30 + S.R16), 0xFFFFFFFF)
        -- 0x00040694 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040698 ADD
        S.R16 = BitAnd((S.R29 + S.R9), 0xFFFFFFFF)
        -- 0x0004069c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R22, S.R30), 0xFFFFFFFF)
        -- 0x000406a0 ADD
        S.R18 = BitAnd((S.R16 + S.R18), 0xFFFFFFFF)
        -- 0x000406a4 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R10), 0xFFFFFFFF)
        -- 0x000406a8 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R19), 0xFFFFFFFF)
        -- 0x000406ac XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x000406b0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x000406b4 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x000406b8 SLLI
        S.R13 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x000406bc SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x000406c0 ADD
        S.R18 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x000406c4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x000406c8 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x000406cc ADD
        S.R6 = BitAnd((S.R6 + S.R13), 0xFFFFFFFF)
        -- 0x000406d0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x000406d4 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x000406d8 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x000406dc ADD
        S.R19 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x000406e0 ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x000406e4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000406e8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R30, S.R19), 0xFFFFFFFF)
        -- 0x000406ec XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000406f0 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x000406f4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000406f8 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x000406fc SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040700 SLLI
        S.R20 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040704 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040708 ADD
        S.R20 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004070c ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x00040710 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040714 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040718 ADD
        S.R16 = BitAnd((S.R16 + S.R22), 0xFFFFFFFF)
        -- 0x0004071c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040720 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040724 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040728 ADD
        S.R22 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x0004072c ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x00040730 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R19, S.R21), 0xFFFFFFFF)
        -- 0x00040734 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R18), 0xFFFFFFFF)
        -- 0x00040738 ADD
        S.R30 = BitAnd((S.R30 + S.R22), 0xFFFFFFFF)
        -- 0x0004073c SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040740 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040744 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040748 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x0004074c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040750 ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x00040754 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040758 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0004075c ADD
        S.R13 = BitAnd((S.R13 + S.R30), 0xFFFFFFFF)
        -- 0x00040760 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040764 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040768 ADD
        S.R18 = BitAnd((S.R18 + S.R30), 0xFFFFFFFF)
        -- 0x0004076c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R17), 0xFFFFFFFF)
        -- 0x00040770 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R28, S.R15), 0xFFFFFFFF)
        -- 0x00040774 ADD
        S.R9 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040778 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R21, S.R18), 0xFFFFFFFF)
        -- 0x0004077c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R20), 0xFFFFFFFF)
        -- 0x00040780 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040784 ADD
        S.R9 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040788 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x0004078c SLLI
        S.R28 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040790 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040794 ADD
        S.R19 = BitAnd((S.R19 + S.R28), 0xFFFFFFFF)
        -- 0x00040798 ADD
        S.R19 = BitAnd((S.R19 + S.R9), 0xFFFFFFFF)
        -- 0x0004079c SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x000407a0 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x000407a4 ADD
        S.R30 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x000407a8 LUI
        S.R9 = 0x8f1bc000
        -- 0x000407ac ADDI
        S.R9 = BitAnd((S.R9 + (-804)), 0xFFFFFFFF)
        -- 0x000407b0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R25, S.R11), 0xFFFFFFFF)
        -- 0x000407b4 ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x000407b8 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x000407bc ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000407c0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x000407c4 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000407c8 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000407cc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x000407d0 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x000407d4 ADD
        S.R20 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x000407d8 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x000407dc AND
        S.R27 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x000407e0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x000407e4 AND
        S.R21 = EsoDoom.BitAnd(S.R21, S.R18)
        -- 0x000407e8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x000407ec OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R27), 0xFFFFFFFF)
        -- 0x000407f0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x000407f4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x000407f8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000407fc SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040800 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040804 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040808 ADD
        S.R28 = BitAnd((S.R28 + S.R25), 0xFFFFFFFF)
        -- 0x0004080c ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040810 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040814 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040818 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R20)
        -- 0x0004081c AND
        S.R18 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040820 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040824 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00040828 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004082c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x00040830 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040834 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040838 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x0004083c ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040840 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040844 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040848 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x0004084c ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x00040850 ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040854 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040858 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x0004085c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040860 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040864 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040868 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x0004086c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040870 ADD
        S.R19 = BitAnd((S.R19 + S.R20), 0xFFFFFFFF)
        -- 0x00040874 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040878 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x0004087c AND
        S.R27 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040880 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x00040884 AND
        S.R20 = EsoDoom.BitAnd(S.R20, S.R22)
        -- 0x00040888 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x0004088c OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x00040890 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040894 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040898 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x0004089c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000408a0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000408a4 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000408a8 ADD
        S.R11 = BitAnd((S.R11 + S.R25), 0xFFFFFFFF)
        -- 0x000408ac ADD
        S.R27 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000408b0 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x000408b4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000408b8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x000408bc AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x000408c0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x000408c4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x000408c8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000408cc XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x000408d0 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x000408d4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x000408d8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x000408dc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000408e0 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x000408e4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000408e8 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x000408ec ADD
        S.R14 = BitAnd((S.R14 + S.R25), 0xFFFFFFFF)
        -- 0x000408f0 ADD
        S.R25 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000408f4 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000408f8 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x000408fc SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040900 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040904 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040908 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x0004090c SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040910 ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040914 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040918 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x0004091c AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040920 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040924 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040928 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x0004092c OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x00040930 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040934 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040938 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0004093c SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040940 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040944 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040948 ADD
        S.R10 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x0004094c ADD
        S.R27 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00040950 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040954 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040958 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x0004095c AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040960 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040964 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040968 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004096c XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R16), 0xFFFFFFFF)
        -- 0x00040970 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040974 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040978 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R11), 0xFFFFFFFF)
        -- 0x0004097c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040980 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040984 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x00040988 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x0004098c ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00040990 ADD
        S.R25 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x00040994 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040998 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x0004099c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x000409a0 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x000409a4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x000409a8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x000409ac SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x000409b0 ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x000409b4 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x000409b8 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x000409bc AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x000409c0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R13), 0xFFFFFFFF)
        -- 0x000409c4 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x000409c8 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R14), 0xFFFFFFFF)
        -- 0x000409cc OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x000409d0 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x000409d4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x000409d8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R7, 31), 0xFFFFFFFF)
        -- 0x000409dc SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x000409e0 SLLI
        S.R7 = BitAnd((S.R7 * 2), 0xFFFFFFFF)
        -- 0x000409e4 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x000409e8 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x000409ec OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x000409f0 ADD
        S.R27 = BitAnd((S.R7 + S.R9), 0xFFFFFFFF)
        -- 0x000409f4 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x000409f8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x000409fc AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040a00 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040a04 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040a08 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040a0c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00040a10 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040a14 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040a18 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00040a1c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040a20 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040a24 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040a28 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040a2c ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x00040a30 ADD
        S.R25 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00040a34 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040a38 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040a3c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040a40 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040a44 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040a48 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040a4c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040a50 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040a54 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040a58 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040a5c AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040a60 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040a64 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R19)
        -- 0x00040a68 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x00040a6c OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R27), 0xFFFFFFFF)
        -- 0x00040a70 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040a74 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040a78 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040a7c SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040a80 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040a84 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040a88 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x00040a8c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040a90 ADD
        S.R27 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00040a94 ADD
        S.R27 = BitAnd((S.R27 + S.R19), 0xFFFFFFFF)
        -- 0x00040a98 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R21)
        -- 0x00040a9c AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040aa0 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x00040aa4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R19), 0xFFFFFFFF)
        -- 0x00040aa8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040aac XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x00040ab0 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040ab4 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040ab8 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x00040abc ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040ac0 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040ac4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x00040ac8 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040acc ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x00040ad0 ADD
        S.R25 = BitAnd((S.R5 + S.R9), 0xFFFFFFFF)
        -- 0x00040ad4 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040ad8 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x00040adc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040ae0 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040ae4 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x00040ae8 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040aec SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040af0 ADD
        S.R20 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x00040af4 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040af8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040afc AND
        S.R27 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040b00 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040b04 AND
        S.R21 = EsoDoom.BitAnd(S.R21, S.R18)
        -- 0x00040b08 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040b0c OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R27), 0xFFFFFFFF)
        -- 0x00040b10 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040b14 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040b18 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040b1c SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040b20 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040b24 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040b28 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040b2c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040b30 ADD
        S.R27 = BitAnd((S.R31 + S.R9), 0xFFFFFFFF)
        -- 0x00040b34 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040b38 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R20)
        -- 0x00040b3c AND
        S.R18 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040b40 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040b44 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00040b48 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040b4c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040b50 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040b54 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040b58 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040b5c ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040b60 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040b64 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040b68 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040b6c ADD
        S.R29 = BitAnd((S.R29 + S.R25), 0xFFFFFFFF)
        -- 0x00040b70 ADD
        S.R25 = BitAnd((S.R29 + S.R9), 0xFFFFFFFF)
        -- 0x00040b74 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040b78 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040b7c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040b80 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040b84 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040b88 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040b8c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040b90 ADD
        S.R19 = BitAnd((S.R19 + S.R20), 0xFFFFFFFF)
        -- 0x00040b94 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040b98 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040b9c AND
        S.R27 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040ba0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R10), 0xFFFFFFFF)
        -- 0x00040ba4 AND
        S.R20 = EsoDoom.BitAnd(S.R20, S.R22)
        -- 0x00040ba8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00040bac OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x00040bb0 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040bb4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00040bb8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040bbc SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040bc0 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040bc4 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040bc8 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x00040bcc OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040bd0 ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040bd4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040bd8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040bdc AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040be0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040be4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040be8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040bec XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x00040bf0 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040bf4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040bf8 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040bfc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040c00 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040c04 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040c08 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040c0c ADD
        S.R16 = BitAnd((S.R16 + S.R25), 0xFFFFFFFF)
        -- 0x00040c10 ADD
        S.R25 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040c14 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040c18 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040c1c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040c20 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040c24 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040c28 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040c2c SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c30 ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040c34 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040c38 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x00040c3c AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040c40 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040c44 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040c48 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040c4c OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x00040c50 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040c54 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040c58 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040c5c SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040c60 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c64 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040c68 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x00040c6c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040c70 ADD
        S.R27 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040c74 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040c78 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x00040c7c AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040c80 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00040c84 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040c88 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040c8c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00040c90 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040c94 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040c98 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040c9c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040ca0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040ca4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x00040ca8 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00040cac ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00040cb0 ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x00040cb4 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040cb8 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040cbc SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040cc0 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040cc4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040cc8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040ccc SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040cd0 ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x00040cd4 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040cd8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00040cdc AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040ce0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00040ce4 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x00040ce8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040cec OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x00040cf0 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040cf4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040cf8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040cfc SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040d00 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d04 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040d08 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x00040d0c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040d10 ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040d14 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040d18 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x00040d1c AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040d20 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040d24 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040d28 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040d2c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x00040d30 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040d34 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040d38 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x00040d3c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040d40 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040d44 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040d48 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00040d4c ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x00040d50 ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040d54 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d58 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040d5c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040d60 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040d64 ADD
        S.R22 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d68 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040d6c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d70 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040d74 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040d78 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040d7c AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040d80 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x00040d84 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040d88 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00040d8c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R27), 0xFFFFFFFF)
        -- 0x00040d90 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d94 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00040d98 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040d9c SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00040da0 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040da4 ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x00040da8 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040dac OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040db0 ADD
        S.R9 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040db4 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040db8 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R21)
        -- 0x00040dbc AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040dc0 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R19), 0xFFFFFFFF)
        -- 0x00040dc4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x00040dc8 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040dcc SLLI
        S.R19 = BitAnd((S.R25 * 32), 0xFFFFFFFF)
        -- 0x00040dd0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x00040dd4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R25, 27), 0xFFFFFFFF)
        -- 0x00040dd8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00040ddc ADD
        S.R22 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x00040de0 ADD
        S.R22 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040de4 LUI
        S.R19 = 0xca62c000
        -- 0x00040de8 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040dec SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040df0 ADDI
        S.R19 = BitAnd((S.R19 + (470)), 0xFFFFFFFF)
        -- 0x00040df4 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040df8 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x00040dfc SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040e00 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e04 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040e08 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040e0c ADD
        S.R10 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00040e10 ADD
        S.R21 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040e14 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R18, S.R20), 0xFFFFFFFF)
        -- 0x00040e18 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R25), 0xFFFFFFFF)
        -- 0x00040e1c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040e20 ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040e24 SLLI
        S.R8 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040e28 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040e2c XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00040e30 ADD
        S.R21 = BitAnd((S.R21 + S.R8), 0xFFFFFFFF)
        -- 0x00040e34 ADD
        S.R21 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x00040e38 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x00040e3c SLLI
        S.R9 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x00040e40 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040e44 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R25, 2), 0xFFFFFFFF)
        -- 0x00040e48 SLLI
        S.R25 = BitAnd((S.R25 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e4c ADD
        S.R25 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x00040e50 ADD
        S.R8 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040e54 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040e58 XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x00040e5c XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040e60 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x00040e64 ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x00040e68 SLLI
        S.R7 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040e6c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R16), 0xFFFFFFFF)
        -- 0x00040e70 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040e74 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R11), 0xFFFFFFFF)
        -- 0x00040e78 ADD
        S.R8 = BitAnd((S.R8 + S.R7), 0xFFFFFFFF)
        -- 0x00040e7c ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040e80 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R27, 31), 0xFFFFFFFF)
        -- 0x00040e84 SLLI
        S.R18 = BitAnd((S.R27 * 2), 0xFFFFFFFF)
        -- 0x00040e88 ADD
        S.R18 = BitAnd((S.R18 + S.R7), 0xFFFFFFFF)
        -- 0x00040e8c SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040e90 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e94 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x00040e98 ADD
        S.R7 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040e9c ADD
        S.R20 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040ea0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040ea4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R21), 0xFFFFFFFF)
        -- 0x00040ea8 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040eac SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00040eb0 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00040eb4 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040eb8 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00040ebc ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040ec0 ADD
        S.R20 = BitAnd((S.R20 + S.R7), 0xFFFFFFFF)
        -- 0x00040ec4 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040ec8 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040ecc ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x00040ed0 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040ed4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ed8 ADD
        S.R21 = BitAnd((S.R21 + S.R7), 0xFFFFFFFF)
        -- 0x00040edc ADD
        S.R7 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00040ee0 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040ee4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040ee8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x00040eec XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00040ef0 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x00040ef4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R9), 0xFFFFFFFF)
        -- 0x00040ef8 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x00040efc SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040f00 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040f04 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040f08 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040f0c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040f10 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040f14 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00040f18 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f1c ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040f20 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040f24 ADD
        S.R27 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x00040f28 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00040f2c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040f30 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040f34 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040f38 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040f3c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R18), 0xFFFFFFFF)
        -- 0x00040f40 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f44 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00040f48 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00040f4c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040f50 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040f54 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040f58 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x00040f5c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040f60 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f64 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040f68 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040f6c ADD
        S.R27 = BitAnd((S.R12 + S.R19), 0xFFFFFFFF)
        -- 0x00040f70 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x00040f74 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x00040f78 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040f7c XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x00040f80 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x00040f84 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R10), 0xFFFFFFFF)
        -- 0x00040f88 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f8c SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040f90 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040f94 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040f98 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x00040f9c SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040fa0 ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00040fa4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040fa8 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00040fac ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040fb0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040fb4 ADD
        S.R27 = BitAnd((S.R5 + S.R19), 0xFFFFFFFF)
        -- 0x00040fb8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00040fbc XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040fc0 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040fc4 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040fc8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040fcc XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040fd0 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040fd4 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040fd8 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040fdc ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040fe0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040fe4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040fe8 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040fec SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040ff0 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ff4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040ff8 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00040ffc ADD
        S.R27 = BitAnd((S.R31 + S.R19), 0xFFFFFFFF)
        -- 0x00041000 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00041004 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00041008 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004100c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00041010 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00041014 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00041018 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004101c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00041020 SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00041024 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00041028 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x0004102c SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00041030 ADD
        S.R29 = BitAnd((S.R29 + S.R27), 0xFFFFFFFF)
        -- 0x00041034 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00041038 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x0004103c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00041040 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00041044 ADD
        S.R27 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00041048 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x0004104c XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00041050 ADD
        S.R27 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00041054 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R9), 0xFFFFFFFF)
        -- 0x00041058 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x0004105c XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00041060 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041064 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00041068 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x0004106c ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041070 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00041074 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00041078 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x0004107c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00041080 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00041084 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041088 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x0004108c ADD
        S.R27 = BitAnd((S.R6 + S.R19), 0xFFFFFFFF)
        -- 0x00041090 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041094 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00041098 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x0004109c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R18), 0xFFFFFFFF)
        -- 0x000410a0 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x000410a4 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x000410a8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410ac SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x000410b0 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x000410b4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000410b8 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x000410bc SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x000410c0 ADD
        S.R16 = BitAnd((S.R16 + S.R27), 0xFFFFFFFF)
        -- 0x000410c4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x000410c8 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x000410cc ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x000410d0 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x000410d4 ADD
        S.R27 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000410d8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x000410dc XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x000410e0 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x000410e4 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x000410e8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x000410ec XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x000410f0 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410f4 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000410f8 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000410fc ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00041100 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00041104 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00041108 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x0004110c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00041110 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041114 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041118 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x0004111c ADD
        S.R27 = BitAnd((S.R13 + S.R19), 0xFFFFFFFF)
        -- 0x00041120 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00041124 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00041128 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x0004112c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00041130 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00041134 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00041138 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004113c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00041140 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00041144 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041148 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x0004114c SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00041150 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00041154 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00041158 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x0004115c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00041160 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00041164 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00041168 ADD
        S.R27 = BitAnd((S.R30 + S.R19), 0xFFFFFFFF)
        -- 0x0004116c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00041170 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00041174 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00041178 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x0004117c ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00041180 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00041184 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00041188 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x0004118c SLLI
        S.R5 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00041190 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041194 ADD
        S.R5 = BitAnd((S.R20 + S.R5), 0xFFFFFFFF)
        -- 0x00041198 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0004119c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000411a0 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x000411a4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000411a8 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x000411ac ADD
        S.R21 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x000411b0 ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x000411b4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000411b8 ADD
        S.R25 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x000411bc XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x000411c0 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x000411c4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R9), 0xFFFFFFFF)
        -- 0x000411c8 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000411cc SLLI
        S.R27 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x000411d0 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000411d4 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x000411d8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000411dc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x000411e0 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x000411e4 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000411e8 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x000411ec ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x000411f0 ADD
        S.R17 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000411f4 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x000411f8 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x000411fc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00041200 ADD
        S.R20 = BitAnd((S.R17 + S.R19), 0xFFFFFFFF)
        -- 0x00041204 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041208 ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x0004120c SLLI
        S.R25 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00041210 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00041214 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x00041218 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R18), 0xFFFFFFFF)
        -- 0x0004121c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x00041220 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00041224 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00041228 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x0004122c ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00041230 ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00041234 ADD
        S.R31 = BitAnd((S.R31 + S.R20), 0xFFFFFFFF)
        -- 0x00041238 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0004123c ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00041240 ADD
        S.R30 = BitAnd((S.R30 + S.R31), 0xFFFFFFFF)
        -- 0x00041244 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00041248 ADD
        S.R31 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x0004124c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R8, S.R5), 0xFFFFFFFF)
        -- 0x00041250 ADD
        S.R31 = BitAnd((S.R31 + S.R21), 0xFFFFFFFF)
        -- 0x00041254 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00041258 SLLI
        S.R21 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x0004125c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00041260 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x00041264 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R7), 0xFFFFFFFF)
        -- 0x00041268 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x0004126c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00041270 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041274 ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00041278 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R6), 0xFFFFFFFF)
        -- 0x0004127c ADD
        S.R29 = BitAnd((S.R29 + S.R31), 0xFFFFFFFF)
        -- 0x00041280 ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x00041284 ADD
        S.R28 = BitAnd((S.R28 + S.R21), 0xFFFFFFFF)
        -- 0x00041288 ADD
        S.R28 = BitAnd((S.R28 + S.R29), 0xFFFFFFFF)
        -- 0x0004128c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00041290 ADD
        S.R20 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00041294 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x00041298 ADD
        S.R20 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x0004129c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000412a0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x000412a4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000412a8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R30), 0xFFFFFFFF)
        -- 0x000412ac SLLI
        S.R18 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x000412b0 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x000412b4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000412b8 SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x000412bc ADD
        S.R30 = BitAnd((S.R30 + S.R8), 0xFFFFFFFF)
        -- 0x000412c0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x000412c4 ADD
        S.R6 = BitAnd((S.R6 + S.R20), 0xFFFFFFFF)
        -- 0x000412c8 ADD
        S.R29 = BitAnd((S.R29 + S.R18), 0xFFFFFFFF)
        -- 0x000412cc ADD
        S.R16 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000412d0 ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000412d4 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x000412d8 ADD
        S.R11 = BitAnd((S.R29 + S.R6), 0xFFFFFFFF)
        -- 0x000412dc XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R7, S.R30), 0xFFFFFFFF)
        -- 0x000412e0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x000412e4 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x000412e8 ADD
        S.R16 = BitAnd((S.R16 + S.R5), 0xFFFFFFFF)
        -- 0x000412ec XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R28), 0xFFFFFFFF)
        -- 0x000412f0 SLLI
        S.R5 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x000412f4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000412f8 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x000412fc SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00041300 SLLI
        S.R12 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x00041304 ADD
        S.R12 = BitAnd((S.R12 + S.R31), 0xFFFFFFFF)
        -- 0x00041308 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004130c ADD
        S.R16 = BitAnd((S.R16 + S.R29), 0xFFFFFFFF)
        -- 0x00041310 ADD
        S.R13 = BitAnd((S.R6 + S.R5), 0xFFFFFFFF)
        -- 0x00041314 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041318 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0004131c ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00041320 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R30, S.R12), 0xFFFFFFFF)
        -- 0x00041324 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x00041328 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004132c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00041330 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x00041334 SLLI
        S.R28 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00041338 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x0004133c SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x00041340 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00041344 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041348 ADD
        S.R11 = BitAnd((S.R11 + S.R6), 0xFFFFFFFF)
        -- 0x0004134c ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x00041350 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00041354 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041358 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004135c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x00041360 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00041364 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00041368 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x0004136c ADD
        S.R24 = BitAnd((S.R24 + S.R19), 0xFFFFFFFF)
        -- 0x00041370 ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00041374 LW
        S.R13 = S.mem[(S.R23 + (16))] or 0
        -- 0x00041378 ADD
        S.R15 = BitAnd((S.R15 + S.R24), 0xFFFFFFFF)
        -- 0x0004137c ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00041380 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00041384 ADD
        S.R16 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00041388 LW
        S.R13 = S.mem[(S.R23 + (4))] or 0
        -- 0x0004138c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x00041390 SLLI
        S.R6 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00041394 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00041398 LW
        S.R14 = S.mem[(S.R23 + (12))] or 0
        -- 0x0004139c LW
        S.R8 = S.mem[(S.R2 + (108))] or 0
        -- 0x000413a0 ADD
        S.R17 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x000413a4 ADD
        S.R12 = BitAnd((S.R10 + S.R26), 0xFFFFFFFF)
        -- 0x000413a8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000413ac ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x000413b0 SW
        S.mem[(S.R23 + (16))] = S.R16
        -- 0x000413b4 SW
        S.mem[(S.R23 + (4))] = S.R13
        -- 0x000413b8 SW
        S.mem[(S.R23 + (12))] = S.R14
        -- 0x000413bc SW
        S.mem[(S.R23 + (0))] = S.R15
        -- 0x000413c0 SW
        S.mem[(S.R23 + (8))] = S.R12
        -- 0x000413c4 LW
        S.R9 = S.mem[(S.R2 + (104))] or 0
        -- 0x000413c8 LW
        S.R18 = S.mem[(S.R2 + (100))] or 0
        -- 0x000413cc LW
        S.R19 = S.mem[(S.R2 + (96))] or 0
        -- 0x000413d0 LW
        S.R20 = S.mem[(S.R2 + (92))] or 0
        -- 0x000413d4 LW
        S.R21 = S.mem[(S.R2 + (88))] or 0
        -- 0x000413d8 LW
        S.R22 = S.mem[(S.R2 + (84))] or 0
        -- 0x000413dc LW
        S.R23 = S.mem[(S.R2 + (80))] or 0
        -- 0x000413e0 LW
        S.R24 = S.mem[(S.R2 + (76))] or 0
        -- 0x000413e4 LW
        S.R25 = S.mem[(S.R2 + (72))] or 0
        -- 0x000413e8 LW
        S.R26 = S.mem[(S.R2 + (68))] or 0
        -- 0x000413ec LW
        S.R27 = S.mem[(S.R2 + (64))] or 0
        -- 0x000413f0 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x000413f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x40004] = 1277

EsoDoom.AotBlocks[0x40008] = function(S)
        -- 0x00040008 SLLI
        S.R19 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x0004000c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x00040010 ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00040014 LBU
        do local a = S.R11 + (63); local m = a % 4
          S.R19 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00040018 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0004001c ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00040020 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R28)
        -- 0x00040024 ADD
        S.R17 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00040028 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x0004002c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x00040030 SB
        do local a = S.R2 + (60)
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
        -- 0x00040034 ADD
        S.R11 = BitAnd((S.R11 + S.R17), 0xFFFFFFFF)
        -- 0x00040038 LW
        S.R21 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004003c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x00040040 SLLI
        S.R9 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040044 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x00040048 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x0004004c ADD
        S.R28 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x00040050 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040054 ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00040058 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x0004005c ADD
        S.R9 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00040060 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R10)
        -- 0x00040064 ADD
        S.R13 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00040068 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x0004006c ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00040070 SLLI
        S.R9 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x00040074 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R17, 27), 0xFFFFFFFF)
        -- 0x00040078 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0004007c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00040080 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00040084 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00040088 SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x0004008c ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040090 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x00040094 ADD
        S.R9 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00040098 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R17)
        -- 0x0004009c ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x000400a0 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R30), 0xFFFFFFFF)
        -- 0x000400a4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R28), 0xFFFFFFFF)
        -- 0x000400a8 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000400ac XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R25), 0xFFFFFFFF)
        -- 0x000400b0 SLLI
        S.R9 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x000400b4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x000400b8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x000400bc ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000400c0 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x000400c4 SLLI
        S.R17 = BitAnd((S.R17 * 1073741824), 0xFFFFFFFF)
        -- 0x000400c8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000400cc ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000400d0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000400d4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000400d8 ADD
        S.R31 = BitAnd((S.R31 + S.R11), 0xFFFFFFFF)
        -- 0x000400dc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x000400e0 ADD
        S.R9 = BitAnd((S.R31 + S.R15), 0xFFFFFFFF)
        -- 0x000400e4 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R13)
        -- 0x000400e8 ADD
        S.R9 = BitAnd((S.R9 + S.R28), 0xFFFFFFFF)
        -- 0x000400ec XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R29), 0xFFFFFFFF)
        -- 0x000400f0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x000400f4 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000400f8 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x000400fc SLLI
        S.R9 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00040100 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x00040104 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R21), 0xFFFFFFFF)
        -- 0x00040108 ADD
        S.R28 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x0004010c SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00040110 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x00040114 ADD
        S.R28 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x00040118 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0004011c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040120 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040124 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00040128 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x0004012c ADD
        S.R9 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00040130 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R14)
        -- 0x00040134 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040138 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x0004013c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R17), 0xFFFFFFFF)
        -- 0x00040140 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040144 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R7), 0xFFFFFFFF)
        -- 0x00040148 SLLI
        S.R9 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x0004014c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x00040150 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R19), 0xFFFFFFFF)
        -- 0x00040154 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00040158 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0004015c SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x00040160 ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040164 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040168 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x0004016c SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00040170 ADD
        S.R30 = BitAnd((S.R30 + S.R11), 0xFFFFFFFF)
        -- 0x00040174 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00040178 ADD
        S.R9 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x0004017c AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R28)
        -- 0x00040180 ADD
        S.R9 = BitAnd((S.R9 + S.R17), 0xFFFFFFFF)
        -- 0x00040184 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040188 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0004018c ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040190 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R22), 0xFFFFFFFF)
        -- 0x00040194 SLLI
        S.R9 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040198 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x0004019c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R31), 0xFFFFFFFF)
        -- 0x000401a0 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000401a4 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x000401a8 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x000401ac ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x000401b0 ADD
        S.R28 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x000401b4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x000401b8 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x000401bc ADD
        S.R29 = BitAnd((S.R29 + S.R11), 0xFFFFFFFF)
        -- 0x000401c0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x000401c4 ADD
        S.R15 = BitAnd((S.R29 + S.R15), 0xFFFFFFFF)
        -- 0x000401c8 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R10)
        -- 0x000401cc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x000401d0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R27), 0xFFFFFFFF)
        -- 0x000401d4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000401d8 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000401dc SLLI
        S.R13 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x000401e0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R18), 0xFFFFFFFF)
        -- 0x000401e4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R17, 27), 0xFFFFFFFF)
        -- 0x000401e8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R12), 0xFFFFFFFF)
        -- 0x000401ec ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x000401f0 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000401f4 LUI
        S.R9 = 0x6ed9f000
        -- 0x000401f8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x000401fc SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040200 ADDI
        S.R9 = BitAnd((S.R9 + (-1119)), 0xFFFFFFFF)
        -- 0x00040204 ADD
        S.R6 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00040208 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x0004020c SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x00040210 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00040214 ADD
        S.R15 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040218 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004021c XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x00040220 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R20), 0xFFFFFFFF)
        -- 0x00040224 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x00040228 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R27, S.R25), 0xFFFFFFFF)
        -- 0x0004022c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00040230 SLLI
        S.R27 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x00040234 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R5), 0xFFFFFFFF)
        -- 0x00040238 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x0004023c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040240 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040244 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00040248 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x0004024c SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040250 ADD
        S.R16 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x00040254 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x00040258 SLLI
        S.R17 = BitAnd((S.R17 * 1073741824), 0xFFFFFFFF)
        -- 0x0004025c ADD
        S.R17 = BitAnd((S.R17 + S.R14), 0xFFFFFFFF)
        -- 0x00040260 ADD
        S.R14 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040264 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x00040268 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x0004026c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00040270 ADD
        S.R28 = BitAnd((S.R28 + S.R14), 0xFFFFFFFF)
        -- 0x00040274 SLLI
        S.R27 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00040278 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R21), 0xFFFFFFFF)
        -- 0x0004027c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 27), 0xFFFFFFFF)
        -- 0x00040280 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040284 ADD
        S.R14 = BitAnd((S.R14 + S.R27), 0xFFFFFFFF)
        -- 0x00040288 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x0004028c SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040290 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040294 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x00040298 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004029c SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x000402a0 ADD
        S.R11 = BitAnd((S.R11 + S.R28), 0xFFFFFFFF)
        -- 0x000402a4 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x000402a8 ADD
        S.R28 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x000402ac XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000402b0 ADD
        S.R10 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x000402b4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R19), 0xFFFFFFFF)
        -- 0x000402b8 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x000402bc XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R6), 0xFFFFFFFF)
        -- 0x000402c0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x000402c4 ADD
        S.R27 = BitAnd((S.R27 + S.R10), 0xFFFFFFFF)
        -- 0x000402c8 SLLI
        S.R25 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000402cc SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x000402d0 ADD
        S.R10 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x000402d4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R20, 31), 0xFFFFFFFF)
        -- 0x000402d8 SLLI
        S.R20 = BitAnd((S.R20 * 2), 0xFFFFFFFF)
        -- 0x000402dc ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000402e0 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000402e4 SLLI
        S.R15 = BitAnd((S.R15 * 1073741824), 0xFFFFFFFF)
        -- 0x000402e8 ADD
        S.R10 = BitAnd((S.R10 + S.R27), 0xFFFFFFFF)
        -- 0x000402ec ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x000402f0 ADD
        S.R27 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x000402f4 ADD
        S.R27 = BitAnd((S.R27 + S.R17), 0xFFFFFFFF)
        -- 0x000402f8 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x000402fc XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040300 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R22), 0xFFFFFFFF)
        -- 0x00040304 ADD
        S.R17 = BitAnd((S.R17 + S.R27), 0xFFFFFFFF)
        -- 0x00040308 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R31), 0xFFFFFFFF)
        -- 0x0004030c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x00040310 SLLI
        S.R8 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040314 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040318 ADD
        S.R8 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x0004031c ADD
        S.R8 = BitAnd((S.R8 + S.R17), 0xFFFFFFFF)
        -- 0x00040320 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040324 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040328 ADD
        S.R28 = BitAnd((S.R28 + S.R17), 0xFFFFFFFF)
        -- 0x0004032c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00040330 SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x00040334 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00040338 ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x0004033c ADD
        S.R27 = BitAnd((S.R27 + S.R11), 0xFFFFFFFF)
        -- 0x00040340 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00040344 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040348 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R7, S.R18), 0xFFFFFFFF)
        -- 0x0004034c ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x00040350 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R12), 0xFFFFFFFF)
        -- 0x00040354 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040358 SLLI
        S.R7 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x0004035c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R13), 0xFFFFFFFF)
        -- 0x00040360 ADD
        S.R7 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00040364 ADD
        S.R7 = BitAnd((S.R7 + S.R11), 0xFFFFFFFF)
        -- 0x00040368 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R25, 31), 0xFFFFFFFF)
        -- 0x0004036c SLLI
        S.R25 = BitAnd((S.R25 * 2), 0xFFFFFFFF)
        -- 0x00040370 ADD
        S.R25 = BitAnd((S.R25 + S.R11), 0xFFFFFFFF)
        -- 0x00040374 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00040378 SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x0004037c ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040380 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00040384 ADD
        S.R11 = BitAnd((S.R25 + S.R9), 0xFFFFFFFF)
        -- 0x00040388 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004038c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R30), 0xFFFFFFFF)
        -- 0x00040390 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R8), 0xFFFFFFFF)
        -- 0x00040394 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R20), 0xFFFFFFFF)
        -- 0x00040398 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R22, S.R5), 0xFFFFFFFF)
        -- 0x0004039c ADD
        S.R27 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x000403a0 SLLI
        S.R22 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x000403a4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x000403a8 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x000403ac SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000403b0 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x000403b4 ADD
        S.R17 = BitAnd((S.R17 + S.R22), 0xFFFFFFFF)
        -- 0x000403b8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000403bc SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x000403c0 ADD
        S.R8 = BitAnd((S.R8 + S.R22), 0xFFFFFFFF)
        -- 0x000403c4 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x000403c8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R10, S.R8), 0xFFFFFFFF)
        -- 0x000403cc ADD
        S.R27 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000403d0 ADD
        S.R27 = BitAnd((S.R27 + S.R14), 0xFFFFFFFF)
        -- 0x000403d4 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R7), 0xFFFFFFFF)
        -- 0x000403d8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x000403dc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000403e0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R29), 0xFFFFFFFF)
        -- 0x000403e4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 27), 0xFFFFFFFF)
        -- 0x000403e8 SLLI
        S.R18 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000403ec XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R28), 0xFFFFFFFF)
        -- 0x000403f0 ADD
        S.R18 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x000403f4 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x000403f8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x000403fc SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00040400 ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00040404 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040408 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x0004040c ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00040410 ADD
        S.R27 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040414 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R8, S.R7), 0xFFFFFFFF)
        -- 0x00040418 ADD
        S.R27 = BitAnd((S.R27 + S.R10), 0xFFFFFFFF)
        -- 0x0004041c XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R15), 0xFFFFFFFF)
        -- 0x00040420 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R5, S.R19), 0xFFFFFFFF)
        -- 0x00040424 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040428 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R6), 0xFFFFFFFF)
        -- 0x0004042c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040430 SLLI
        S.R5 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040434 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R25), 0xFFFFFFFF)
        -- 0x00040438 ADD
        S.R5 = BitAnd((S.R27 + S.R5), 0xFFFFFFFF)
        -- 0x0004043c ADD
        S.R5 = BitAnd((S.R5 + S.R22), 0xFFFFFFFF)
        -- 0x00040440 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040444 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040448 ADD
        S.R14 = BitAnd((S.R14 + S.R22), 0xFFFFFFFF)
        -- 0x0004044c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00040450 SLLI
        S.R15 = BitAnd((S.R15 * 1073741824), 0xFFFFFFFF)
        -- 0x00040454 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x00040458 ADD
        S.R27 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x0004045c XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R7, S.R15), 0xFFFFFFFF)
        -- 0x00040460 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040464 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R16), 0xFFFFFFFF)
        -- 0x00040468 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R18), 0xFFFFFFFF)
        -- 0x0004046c XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x00040470 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R21, S.R31), 0xFFFFFFFF)
        -- 0x00040474 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040478 SLLI
        S.R21 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x0004047c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x00040480 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040484 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040488 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004048c ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040490 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040494 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040498 ADD
        S.R18 = BitAnd((S.R18 + S.R21), 0xFFFFFFFF)
        -- 0x0004049c ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000404a0 XOR
        S.R21 = BitAnd(EsoDoom.BitXor(S.R15, S.R18), 0xFFFFFFFF)
        -- 0x000404a4 ADD
        S.R22 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x000404a8 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x000404ac XOR
        S.R21 = BitAnd(EsoDoom.BitXor(S.R21, S.R5), 0xFFFFFFFF)
        -- 0x000404b0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R19, S.R12), 0xFFFFFFFF)
        -- 0x000404b4 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x000404b8 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R13), 0xFFFFFFFF)
        -- 0x000404bc SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R27, 27), 0xFFFFFFFF)
        -- 0x000404c0 SLLI
        S.R19 = BitAnd((S.R27 * 32), 0xFFFFFFFF)
        -- 0x000404c4 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R11), 0xFFFFFFFF)
        -- 0x000404c8 ADD
        S.R19 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x000404cc ADD
        S.R19 = BitAnd((S.R19 + S.R21), 0xFFFFFFFF)
        -- 0x000404d0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x000404d4 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x000404d8 ADD
        S.R8 = BitAnd((S.R8 + S.R21), 0xFFFFFFFF)
        -- 0x000404dc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x000404e0 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x000404e4 ADD
        S.R5 = BitAnd((S.R5 + S.R21), 0xFFFFFFFF)
        -- 0x000404e8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R18, S.R5), 0xFFFFFFFF)
        -- 0x000404ec ADD
        S.R21 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x000404f0 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000404f4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R20), 0xFFFFFFFF)
        -- 0x000404f8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R27), 0xFFFFFFFF)
        -- 0x000404fc XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R14), 0xFFFFFFFF)
        -- 0x00040500 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R31, S.R30), 0xFFFFFFFF)
        -- 0x00040504 ADD
        S.R22 = BitAnd((S.R22 + S.R21), 0xFFFFFFFF)
        -- 0x00040508 SLLI
        S.R31 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x0004050c SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040510 ADD
        S.R21 = BitAnd((S.R21 + S.R31), 0xFFFFFFFF)
        -- 0x00040514 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R7, 31), 0xFFFFFFFF)
        -- 0x00040518 SLLI
        S.R7 = BitAnd((S.R7 * 2), 0xFFFFFFFF)
        -- 0x0004051c ADD
        S.R7 = BitAnd((S.R7 + S.R31), 0xFFFFFFFF)
        -- 0x00040520 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R27, 2), 0xFFFFFFFF)
        -- 0x00040524 SLLI
        S.R27 = BitAnd((S.R27 * 1073741824), 0xFFFFFFFF)
        -- 0x00040528 ADD
        S.R27 = BitAnd((S.R27 + S.R31), 0xFFFFFFFF)
        -- 0x0004052c ADD
        S.R31 = BitAnd((S.R7 + S.R9), 0xFFFFFFFF)
        -- 0x00040530 ADD
        S.R18 = BitAnd((S.R31 + S.R18), 0xFFFFFFFF)
        -- 0x00040534 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R5, S.R27), 0xFFFFFFFF)
        -- 0x00040538 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x0004053c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R19), 0xFFFFFFFF)
        -- 0x00040540 ADD
        S.R31 = BitAnd((S.R31 + S.R18), 0xFFFFFFFF)
        -- 0x00040544 SLLI
        S.R22 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040548 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R28), 0xFFFFFFFF)
        -- 0x0004054c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040550 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00040554 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040558 ADD
        S.R18 = BitAnd((S.R18 + S.R31), 0xFFFFFFFF)
        -- 0x0004055c SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040560 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040564 ADD
        S.R15 = BitAnd((S.R15 + S.R31), 0xFFFFFFFF)
        -- 0x00040568 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x0004056c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040570 ADD
        S.R19 = BitAnd((S.R19 + S.R31), 0xFFFFFFFF)
        -- 0x00040574 ADD
        S.R22 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00040578 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R27, S.R19), 0xFFFFFFFF)
        -- 0x0004057c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R29), 0xFFFFFFFF)
        -- 0x00040580 ADD
        S.R22 = BitAnd((S.R22 + S.R5), 0xFFFFFFFF)
        -- 0x00040584 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R25), 0xFFFFFFFF)
        -- 0x00040588 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R21), 0xFFFFFFFF)
        -- 0x0004058c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x00040590 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040594 ADD
        S.R31 = BitAnd((S.R31 + S.R22), 0xFFFFFFFF)
        -- 0x00040598 SLLI
        S.R30 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x0004059c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x000405a0 ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x000405a4 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x000405a8 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000405ac ADD
        S.R12 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x000405b0 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000405b4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000405b8 ADD
        S.R21 = BitAnd((S.R21 + S.R30), 0xFFFFFFFF)
        -- 0x000405bc ADD
        S.R30 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000405c0 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x000405c4 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R19, S.R21), 0xFFFFFFFF)
        -- 0x000405c8 ADD
        S.R22 = BitAnd((S.R22 + S.R31), 0xFFFFFFFF)
        -- 0x000405cc XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x000405d0 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R18), 0xFFFFFFFF)
        -- 0x000405d4 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x000405d8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x000405dc ADD
        S.R27 = BitAnd((S.R27 + S.R30), 0xFFFFFFFF)
        -- 0x000405e0 SLLI
        S.R29 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000405e4 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000405e8 ADD
        S.R30 = BitAnd((S.R30 + S.R29), 0xFFFFFFFF)
        -- 0x000405ec SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x000405f0 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x000405f4 ADD
        S.R5 = BitAnd((S.R5 + S.R29), 0xFFFFFFFF)
        -- 0x000405f8 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x000405fc SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040600 ADD
        S.R18 = BitAnd((S.R18 + S.R29), 0xFFFFFFFF)
        -- 0x00040604 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00040608 ADD
        S.R29 = BitAnd((S.R5 + S.R9), 0xFFFFFFFF)
        -- 0x0004060c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R21, S.R18), 0xFFFFFFFF)
        -- 0x00040610 ADD
        S.R19 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00040614 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040618 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R22), 0xFFFFFFFF)
        -- 0x0004061c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040620 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040624 ADD
        S.R27 = BitAnd((S.R27 + S.R19), 0xFFFFFFFF)
        -- 0x00040628 SLLI
        S.R6 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x0004062c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x00040630 ADD
        S.R19 = BitAnd((S.R19 + S.R6), 0xFFFFFFFF)
        -- 0x00040634 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040638 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x0004063c ADD
        S.R31 = BitAnd((S.R31 + S.R6), 0xFFFFFFFF)
        -- 0x00040640 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040644 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040648 ADD
        S.R22 = BitAnd((S.R22 + S.R6), 0xFFFFFFFF)
        -- 0x0004064c ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040650 ADD
        S.R6 = BitAnd((S.R31 + S.R9), 0xFFFFFFFF)
        -- 0x00040654 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040658 ADD
        S.R21 = BitAnd((S.R6 + S.R21), 0xFFFFFFFF)
        -- 0x0004065c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040660 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R30), 0xFFFFFFFF)
        -- 0x00040664 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040668 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R16, S.R20), 0xFFFFFFFF)
        -- 0x0004066c ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040670 SLLI
        S.R16 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040674 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040678 ADD
        S.R21 = BitAnd((S.R21 + S.R16), 0xFFFFFFFF)
        -- 0x0004067c SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040680 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040684 ADD
        S.R29 = BitAnd((S.R29 + S.R16), 0xFFFFFFFF)
        -- 0x00040688 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x0004068c SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x00040690 ADD
        S.R30 = BitAnd((S.R30 + S.R16), 0xFFFFFFFF)
        -- 0x00040694 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040698 ADD
        S.R16 = BitAnd((S.R29 + S.R9), 0xFFFFFFFF)
        -- 0x0004069c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R22, S.R30), 0xFFFFFFFF)
        -- 0x000406a0 ADD
        S.R18 = BitAnd((S.R16 + S.R18), 0xFFFFFFFF)
        -- 0x000406a4 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R10), 0xFFFFFFFF)
        -- 0x000406a8 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R19), 0xFFFFFFFF)
        -- 0x000406ac XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x000406b0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x000406b4 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x000406b8 SLLI
        S.R13 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x000406bc SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x000406c0 ADD
        S.R18 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x000406c4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x000406c8 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x000406cc ADD
        S.R6 = BitAnd((S.R6 + S.R13), 0xFFFFFFFF)
        -- 0x000406d0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x000406d4 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x000406d8 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x000406dc ADD
        S.R19 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x000406e0 ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x000406e4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000406e8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R30, S.R19), 0xFFFFFFFF)
        -- 0x000406ec XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000406f0 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x000406f4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000406f8 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x000406fc SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040700 SLLI
        S.R20 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040704 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040708 ADD
        S.R20 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004070c ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x00040710 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040714 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040718 ADD
        S.R16 = BitAnd((S.R16 + S.R22), 0xFFFFFFFF)
        -- 0x0004071c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040720 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040724 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040728 ADD
        S.R22 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x0004072c ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x00040730 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R19, S.R21), 0xFFFFFFFF)
        -- 0x00040734 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R18), 0xFFFFFFFF)
        -- 0x00040738 ADD
        S.R30 = BitAnd((S.R30 + S.R22), 0xFFFFFFFF)
        -- 0x0004073c SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040740 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040744 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040748 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x0004074c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040750 ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x00040754 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040758 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0004075c ADD
        S.R13 = BitAnd((S.R13 + S.R30), 0xFFFFFFFF)
        -- 0x00040760 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040764 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040768 ADD
        S.R18 = BitAnd((S.R18 + S.R30), 0xFFFFFFFF)
        -- 0x0004076c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R17), 0xFFFFFFFF)
        -- 0x00040770 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R28, S.R15), 0xFFFFFFFF)
        -- 0x00040774 ADD
        S.R9 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040778 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R21, S.R18), 0xFFFFFFFF)
        -- 0x0004077c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R20), 0xFFFFFFFF)
        -- 0x00040780 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040784 ADD
        S.R9 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040788 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x0004078c SLLI
        S.R28 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040790 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040794 ADD
        S.R19 = BitAnd((S.R19 + S.R28), 0xFFFFFFFF)
        -- 0x00040798 ADD
        S.R19 = BitAnd((S.R19 + S.R9), 0xFFFFFFFF)
        -- 0x0004079c SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x000407a0 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x000407a4 ADD
        S.R30 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x000407a8 LUI
        S.R9 = 0x8f1bc000
        -- 0x000407ac ADDI
        S.R9 = BitAnd((S.R9 + (-804)), 0xFFFFFFFF)
        -- 0x000407b0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R25, S.R11), 0xFFFFFFFF)
        -- 0x000407b4 ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x000407b8 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x000407bc ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000407c0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x000407c4 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000407c8 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000407cc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x000407d0 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x000407d4 ADD
        S.R20 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x000407d8 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x000407dc AND
        S.R27 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x000407e0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x000407e4 AND
        S.R21 = EsoDoom.BitAnd(S.R21, S.R18)
        -- 0x000407e8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x000407ec OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R27), 0xFFFFFFFF)
        -- 0x000407f0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x000407f4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x000407f8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000407fc SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040800 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040804 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040808 ADD
        S.R28 = BitAnd((S.R28 + S.R25), 0xFFFFFFFF)
        -- 0x0004080c ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040810 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040814 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040818 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R20)
        -- 0x0004081c AND
        S.R18 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040820 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040824 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00040828 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004082c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x00040830 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040834 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040838 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x0004083c ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040840 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040844 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040848 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x0004084c ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x00040850 ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040854 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040858 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x0004085c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040860 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040864 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040868 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x0004086c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040870 ADD
        S.R19 = BitAnd((S.R19 + S.R20), 0xFFFFFFFF)
        -- 0x00040874 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040878 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x0004087c AND
        S.R27 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040880 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x00040884 AND
        S.R20 = EsoDoom.BitAnd(S.R20, S.R22)
        -- 0x00040888 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x0004088c OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x00040890 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040894 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040898 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x0004089c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000408a0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000408a4 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000408a8 ADD
        S.R11 = BitAnd((S.R11 + S.R25), 0xFFFFFFFF)
        -- 0x000408ac ADD
        S.R27 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000408b0 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x000408b4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000408b8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x000408bc AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x000408c0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x000408c4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x000408c8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000408cc XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x000408d0 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x000408d4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x000408d8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x000408dc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000408e0 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x000408e4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000408e8 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x000408ec ADD
        S.R14 = BitAnd((S.R14 + S.R25), 0xFFFFFFFF)
        -- 0x000408f0 ADD
        S.R25 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000408f4 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000408f8 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x000408fc SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040900 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040904 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040908 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x0004090c SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040910 ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040914 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040918 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x0004091c AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040920 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040924 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040928 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x0004092c OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x00040930 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040934 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040938 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0004093c SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040940 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040944 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040948 ADD
        S.R10 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x0004094c ADD
        S.R27 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00040950 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040954 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040958 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x0004095c AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040960 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040964 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040968 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004096c XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R16), 0xFFFFFFFF)
        -- 0x00040970 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040974 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040978 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R11), 0xFFFFFFFF)
        -- 0x0004097c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040980 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040984 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x00040988 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x0004098c ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00040990 ADD
        S.R25 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x00040994 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040998 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x0004099c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x000409a0 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x000409a4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x000409a8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x000409ac SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x000409b0 ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x000409b4 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x000409b8 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x000409bc AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x000409c0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R13), 0xFFFFFFFF)
        -- 0x000409c4 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x000409c8 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R14), 0xFFFFFFFF)
        -- 0x000409cc OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x000409d0 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x000409d4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x000409d8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R7, 31), 0xFFFFFFFF)
        -- 0x000409dc SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x000409e0 SLLI
        S.R7 = BitAnd((S.R7 * 2), 0xFFFFFFFF)
        -- 0x000409e4 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x000409e8 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x000409ec OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x000409f0 ADD
        S.R27 = BitAnd((S.R7 + S.R9), 0xFFFFFFFF)
        -- 0x000409f4 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x000409f8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x000409fc AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040a00 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040a04 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040a08 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040a0c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00040a10 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040a14 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040a18 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00040a1c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040a20 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040a24 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040a28 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040a2c ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x00040a30 ADD
        S.R25 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00040a34 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040a38 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040a3c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040a40 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040a44 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040a48 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040a4c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040a50 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040a54 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040a58 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040a5c AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040a60 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040a64 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R19)
        -- 0x00040a68 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x00040a6c OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R27), 0xFFFFFFFF)
        -- 0x00040a70 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040a74 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040a78 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040a7c SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040a80 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040a84 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040a88 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x00040a8c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040a90 ADD
        S.R27 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00040a94 ADD
        S.R27 = BitAnd((S.R27 + S.R19), 0xFFFFFFFF)
        -- 0x00040a98 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R21)
        -- 0x00040a9c AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040aa0 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x00040aa4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R19), 0xFFFFFFFF)
        -- 0x00040aa8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040aac XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x00040ab0 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040ab4 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040ab8 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x00040abc ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040ac0 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040ac4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x00040ac8 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040acc ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x00040ad0 ADD
        S.R25 = BitAnd((S.R5 + S.R9), 0xFFFFFFFF)
        -- 0x00040ad4 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040ad8 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x00040adc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040ae0 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040ae4 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x00040ae8 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040aec SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040af0 ADD
        S.R20 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x00040af4 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040af8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040afc AND
        S.R27 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040b00 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040b04 AND
        S.R21 = EsoDoom.BitAnd(S.R21, S.R18)
        -- 0x00040b08 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040b0c OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R27), 0xFFFFFFFF)
        -- 0x00040b10 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040b14 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040b18 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040b1c SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040b20 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040b24 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040b28 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040b2c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040b30 ADD
        S.R27 = BitAnd((S.R31 + S.R9), 0xFFFFFFFF)
        -- 0x00040b34 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040b38 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R20)
        -- 0x00040b3c AND
        S.R18 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040b40 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040b44 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00040b48 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040b4c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040b50 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040b54 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040b58 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040b5c ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040b60 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040b64 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040b68 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040b6c ADD
        S.R29 = BitAnd((S.R29 + S.R25), 0xFFFFFFFF)
        -- 0x00040b70 ADD
        S.R25 = BitAnd((S.R29 + S.R9), 0xFFFFFFFF)
        -- 0x00040b74 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040b78 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040b7c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040b80 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040b84 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040b88 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040b8c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040b90 ADD
        S.R19 = BitAnd((S.R19 + S.R20), 0xFFFFFFFF)
        -- 0x00040b94 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040b98 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040b9c AND
        S.R27 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040ba0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R10), 0xFFFFFFFF)
        -- 0x00040ba4 AND
        S.R20 = EsoDoom.BitAnd(S.R20, S.R22)
        -- 0x00040ba8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00040bac OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x00040bb0 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040bb4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00040bb8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040bbc SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040bc0 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040bc4 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040bc8 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x00040bcc OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040bd0 ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040bd4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040bd8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040bdc AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040be0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040be4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040be8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040bec XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x00040bf0 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040bf4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040bf8 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040bfc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040c00 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040c04 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040c08 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040c0c ADD
        S.R16 = BitAnd((S.R16 + S.R25), 0xFFFFFFFF)
        -- 0x00040c10 ADD
        S.R25 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040c14 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040c18 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040c1c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040c20 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040c24 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040c28 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040c2c SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c30 ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040c34 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040c38 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x00040c3c AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040c40 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040c44 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040c48 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040c4c OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x00040c50 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040c54 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040c58 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040c5c SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040c60 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c64 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040c68 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x00040c6c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040c70 ADD
        S.R27 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040c74 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040c78 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x00040c7c AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040c80 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00040c84 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040c88 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040c8c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00040c90 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040c94 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040c98 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040c9c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040ca0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040ca4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x00040ca8 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00040cac ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00040cb0 ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x00040cb4 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040cb8 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040cbc SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040cc0 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040cc4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040cc8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040ccc SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040cd0 ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x00040cd4 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040cd8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00040cdc AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040ce0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00040ce4 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x00040ce8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040cec OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x00040cf0 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040cf4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040cf8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040cfc SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040d00 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d04 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040d08 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x00040d0c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040d10 ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040d14 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040d18 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x00040d1c AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040d20 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040d24 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040d28 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040d2c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x00040d30 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040d34 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040d38 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x00040d3c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040d40 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040d44 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040d48 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00040d4c ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x00040d50 ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040d54 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d58 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040d5c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040d60 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040d64 ADD
        S.R22 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d68 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040d6c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d70 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040d74 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040d78 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040d7c AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040d80 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x00040d84 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040d88 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00040d8c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R27), 0xFFFFFFFF)
        -- 0x00040d90 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d94 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00040d98 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040d9c SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00040da0 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040da4 ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x00040da8 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040dac OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040db0 ADD
        S.R9 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040db4 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040db8 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R21)
        -- 0x00040dbc AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040dc0 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R19), 0xFFFFFFFF)
        -- 0x00040dc4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x00040dc8 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040dcc SLLI
        S.R19 = BitAnd((S.R25 * 32), 0xFFFFFFFF)
        -- 0x00040dd0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x00040dd4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R25, 27), 0xFFFFFFFF)
        -- 0x00040dd8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00040ddc ADD
        S.R22 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x00040de0 ADD
        S.R22 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040de4 LUI
        S.R19 = 0xca62c000
        -- 0x00040de8 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040dec SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040df0 ADDI
        S.R19 = BitAnd((S.R19 + (470)), 0xFFFFFFFF)
        -- 0x00040df4 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040df8 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x00040dfc SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040e00 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e04 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040e08 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040e0c ADD
        S.R10 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00040e10 ADD
        S.R21 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040e14 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R18, S.R20), 0xFFFFFFFF)
        -- 0x00040e18 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R25), 0xFFFFFFFF)
        -- 0x00040e1c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040e20 ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040e24 SLLI
        S.R8 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040e28 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040e2c XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00040e30 ADD
        S.R21 = BitAnd((S.R21 + S.R8), 0xFFFFFFFF)
        -- 0x00040e34 ADD
        S.R21 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x00040e38 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x00040e3c SLLI
        S.R9 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x00040e40 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040e44 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R25, 2), 0xFFFFFFFF)
        -- 0x00040e48 SLLI
        S.R25 = BitAnd((S.R25 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e4c ADD
        S.R25 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x00040e50 ADD
        S.R8 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040e54 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040e58 XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x00040e5c XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040e60 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x00040e64 ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x00040e68 SLLI
        S.R7 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040e6c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R16), 0xFFFFFFFF)
        -- 0x00040e70 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040e74 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R11), 0xFFFFFFFF)
        -- 0x00040e78 ADD
        S.R8 = BitAnd((S.R8 + S.R7), 0xFFFFFFFF)
        -- 0x00040e7c ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040e80 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R27, 31), 0xFFFFFFFF)
        -- 0x00040e84 SLLI
        S.R18 = BitAnd((S.R27 * 2), 0xFFFFFFFF)
        -- 0x00040e88 ADD
        S.R18 = BitAnd((S.R18 + S.R7), 0xFFFFFFFF)
        -- 0x00040e8c SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040e90 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e94 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x00040e98 ADD
        S.R7 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040e9c ADD
        S.R20 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040ea0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040ea4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R21), 0xFFFFFFFF)
        -- 0x00040ea8 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040eac SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00040eb0 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00040eb4 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040eb8 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00040ebc ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040ec0 ADD
        S.R20 = BitAnd((S.R20 + S.R7), 0xFFFFFFFF)
        -- 0x00040ec4 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040ec8 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040ecc ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x00040ed0 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040ed4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ed8 ADD
        S.R21 = BitAnd((S.R21 + S.R7), 0xFFFFFFFF)
        -- 0x00040edc ADD
        S.R7 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00040ee0 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040ee4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040ee8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x00040eec XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00040ef0 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x00040ef4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R9), 0xFFFFFFFF)
        -- 0x00040ef8 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x00040efc SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040f00 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040f04 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040f08 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040f0c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040f10 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040f14 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00040f18 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f1c ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040f20 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040f24 ADD
        S.R27 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x00040f28 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00040f2c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040f30 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040f34 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040f38 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040f3c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R18), 0xFFFFFFFF)
        -- 0x00040f40 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f44 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00040f48 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00040f4c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040f50 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040f54 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040f58 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x00040f5c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040f60 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f64 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040f68 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040f6c ADD
        S.R27 = BitAnd((S.R12 + S.R19), 0xFFFFFFFF)
        -- 0x00040f70 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x00040f74 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x00040f78 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040f7c XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x00040f80 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x00040f84 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R10), 0xFFFFFFFF)
        -- 0x00040f88 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f8c SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040f90 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040f94 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040f98 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x00040f9c SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040fa0 ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00040fa4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040fa8 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00040fac ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040fb0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040fb4 ADD
        S.R27 = BitAnd((S.R5 + S.R19), 0xFFFFFFFF)
        -- 0x00040fb8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00040fbc XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040fc0 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040fc4 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040fc8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040fcc XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040fd0 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040fd4 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040fd8 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040fdc ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040fe0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040fe4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040fe8 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040fec SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040ff0 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ff4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040ff8 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00040ffc ADD
        S.R27 = BitAnd((S.R31 + S.R19), 0xFFFFFFFF)
        -- 0x00041000 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00041004 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00041008 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004100c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00041010 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00041014 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00041018 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004101c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00041020 SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00041024 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00041028 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x0004102c SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00041030 ADD
        S.R29 = BitAnd((S.R29 + S.R27), 0xFFFFFFFF)
        -- 0x00041034 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00041038 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x0004103c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00041040 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00041044 ADD
        S.R27 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00041048 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x0004104c XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00041050 ADD
        S.R27 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00041054 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R9), 0xFFFFFFFF)
        -- 0x00041058 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x0004105c XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00041060 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041064 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00041068 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x0004106c ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041070 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00041074 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00041078 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x0004107c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00041080 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00041084 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041088 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x0004108c ADD
        S.R27 = BitAnd((S.R6 + S.R19), 0xFFFFFFFF)
        -- 0x00041090 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041094 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00041098 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x0004109c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R18), 0xFFFFFFFF)
        -- 0x000410a0 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x000410a4 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x000410a8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410ac SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x000410b0 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x000410b4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000410b8 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x000410bc SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x000410c0 ADD
        S.R16 = BitAnd((S.R16 + S.R27), 0xFFFFFFFF)
        -- 0x000410c4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x000410c8 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x000410cc ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x000410d0 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x000410d4 ADD
        S.R27 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000410d8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x000410dc XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x000410e0 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x000410e4 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x000410e8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x000410ec XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x000410f0 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410f4 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000410f8 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000410fc ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00041100 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00041104 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00041108 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x0004110c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00041110 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041114 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041118 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x0004111c ADD
        S.R27 = BitAnd((S.R13 + S.R19), 0xFFFFFFFF)
        -- 0x00041120 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00041124 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00041128 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x0004112c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00041130 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00041134 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00041138 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004113c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00041140 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00041144 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041148 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x0004114c SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00041150 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00041154 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00041158 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x0004115c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00041160 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00041164 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00041168 ADD
        S.R27 = BitAnd((S.R30 + S.R19), 0xFFFFFFFF)
        -- 0x0004116c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00041170 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00041174 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00041178 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x0004117c ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00041180 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00041184 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00041188 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x0004118c SLLI
        S.R5 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00041190 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041194 ADD
        S.R5 = BitAnd((S.R20 + S.R5), 0xFFFFFFFF)
        -- 0x00041198 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0004119c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000411a0 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x000411a4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000411a8 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x000411ac ADD
        S.R21 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x000411b0 ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x000411b4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000411b8 ADD
        S.R25 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x000411bc XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x000411c0 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x000411c4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R9), 0xFFFFFFFF)
        -- 0x000411c8 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000411cc SLLI
        S.R27 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x000411d0 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000411d4 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x000411d8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000411dc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x000411e0 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x000411e4 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000411e8 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x000411ec ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x000411f0 ADD
        S.R17 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000411f4 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x000411f8 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x000411fc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00041200 ADD
        S.R20 = BitAnd((S.R17 + S.R19), 0xFFFFFFFF)
        -- 0x00041204 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041208 ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x0004120c SLLI
        S.R25 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00041210 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00041214 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x00041218 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R18), 0xFFFFFFFF)
        -- 0x0004121c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x00041220 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00041224 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00041228 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x0004122c ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00041230 ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00041234 ADD
        S.R31 = BitAnd((S.R31 + S.R20), 0xFFFFFFFF)
        -- 0x00041238 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0004123c ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00041240 ADD
        S.R30 = BitAnd((S.R30 + S.R31), 0xFFFFFFFF)
        -- 0x00041244 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00041248 ADD
        S.R31 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x0004124c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R8, S.R5), 0xFFFFFFFF)
        -- 0x00041250 ADD
        S.R31 = BitAnd((S.R31 + S.R21), 0xFFFFFFFF)
        -- 0x00041254 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00041258 SLLI
        S.R21 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x0004125c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00041260 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x00041264 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R7), 0xFFFFFFFF)
        -- 0x00041268 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x0004126c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00041270 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041274 ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00041278 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R6), 0xFFFFFFFF)
        -- 0x0004127c ADD
        S.R29 = BitAnd((S.R29 + S.R31), 0xFFFFFFFF)
        -- 0x00041280 ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x00041284 ADD
        S.R28 = BitAnd((S.R28 + S.R21), 0xFFFFFFFF)
        -- 0x00041288 ADD
        S.R28 = BitAnd((S.R28 + S.R29), 0xFFFFFFFF)
        -- 0x0004128c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00041290 ADD
        S.R20 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00041294 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x00041298 ADD
        S.R20 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x0004129c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000412a0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x000412a4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000412a8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R30), 0xFFFFFFFF)
        -- 0x000412ac SLLI
        S.R18 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x000412b0 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x000412b4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000412b8 SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x000412bc ADD
        S.R30 = BitAnd((S.R30 + S.R8), 0xFFFFFFFF)
        -- 0x000412c0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x000412c4 ADD
        S.R6 = BitAnd((S.R6 + S.R20), 0xFFFFFFFF)
        -- 0x000412c8 ADD
        S.R29 = BitAnd((S.R29 + S.R18), 0xFFFFFFFF)
        -- 0x000412cc ADD
        S.R16 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000412d0 ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000412d4 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x000412d8 ADD
        S.R11 = BitAnd((S.R29 + S.R6), 0xFFFFFFFF)
        -- 0x000412dc XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R7, S.R30), 0xFFFFFFFF)
        -- 0x000412e0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x000412e4 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x000412e8 ADD
        S.R16 = BitAnd((S.R16 + S.R5), 0xFFFFFFFF)
        -- 0x000412ec XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R28), 0xFFFFFFFF)
        -- 0x000412f0 SLLI
        S.R5 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x000412f4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000412f8 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x000412fc SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00041300 SLLI
        S.R12 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x00041304 ADD
        S.R12 = BitAnd((S.R12 + S.R31), 0xFFFFFFFF)
        -- 0x00041308 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004130c ADD
        S.R16 = BitAnd((S.R16 + S.R29), 0xFFFFFFFF)
        -- 0x00041310 ADD
        S.R13 = BitAnd((S.R6 + S.R5), 0xFFFFFFFF)
        -- 0x00041314 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041318 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0004131c ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00041320 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R30, S.R12), 0xFFFFFFFF)
        -- 0x00041324 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x00041328 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004132c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00041330 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x00041334 SLLI
        S.R28 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00041338 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x0004133c SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x00041340 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00041344 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041348 ADD
        S.R11 = BitAnd((S.R11 + S.R6), 0xFFFFFFFF)
        -- 0x0004134c ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x00041350 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00041354 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041358 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004135c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x00041360 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00041364 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00041368 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x0004136c ADD
        S.R24 = BitAnd((S.R24 + S.R19), 0xFFFFFFFF)
        -- 0x00041370 ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00041374 LW
        S.R13 = S.mem[(S.R23 + (16))] or 0
        -- 0x00041378 ADD
        S.R15 = BitAnd((S.R15 + S.R24), 0xFFFFFFFF)
        -- 0x0004137c ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00041380 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00041384 ADD
        S.R16 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00041388 LW
        S.R13 = S.mem[(S.R23 + (4))] or 0
        -- 0x0004138c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x00041390 SLLI
        S.R6 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00041394 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00041398 LW
        S.R14 = S.mem[(S.R23 + (12))] or 0
        -- 0x0004139c LW
        S.R8 = S.mem[(S.R2 + (108))] or 0
        -- 0x000413a0 ADD
        S.R17 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x000413a4 ADD
        S.R12 = BitAnd((S.R10 + S.R26), 0xFFFFFFFF)
        -- 0x000413a8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000413ac ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x000413b0 SW
        S.mem[(S.R23 + (16))] = S.R16
        -- 0x000413b4 SW
        S.mem[(S.R23 + (4))] = S.R13
        -- 0x000413b8 SW
        S.mem[(S.R23 + (12))] = S.R14
        -- 0x000413bc SW
        S.mem[(S.R23 + (0))] = S.R15
        -- 0x000413c0 SW
        S.mem[(S.R23 + (8))] = S.R12
        -- 0x000413c4 LW
        S.R9 = S.mem[(S.R2 + (104))] or 0
        -- 0x000413c8 LW
        S.R18 = S.mem[(S.R2 + (100))] or 0
        -- 0x000413cc LW
        S.R19 = S.mem[(S.R2 + (96))] or 0
        -- 0x000413d0 LW
        S.R20 = S.mem[(S.R2 + (92))] or 0
        -- 0x000413d4 LW
        S.R21 = S.mem[(S.R2 + (88))] or 0
        -- 0x000413d8 LW
        S.R22 = S.mem[(S.R2 + (84))] or 0
        -- 0x000413dc LW
        S.R23 = S.mem[(S.R2 + (80))] or 0
        -- 0x000413e0 LW
        S.R24 = S.mem[(S.R2 + (76))] or 0
        -- 0x000413e4 LW
        S.R25 = S.mem[(S.R2 + (72))] or 0
        -- 0x000413e8 LW
        S.R26 = S.mem[(S.R2 + (68))] or 0
        -- 0x000413ec LW
        S.R27 = S.mem[(S.R2 + (64))] or 0
        -- 0x000413f0 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x000413f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x40008] = 1276

EsoDoom.AotBlocks[0x4000c] = function(S)
        -- 0x0004000c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x00040010 ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00040014 LBU
        do local a = S.R11 + (63); local m = a % 4
          S.R19 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00040018 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0004001c ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00040020 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R28)
        -- 0x00040024 ADD
        S.R17 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00040028 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x0004002c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x00040030 SB
        do local a = S.R2 + (60)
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
        -- 0x00040034 ADD
        S.R11 = BitAnd((S.R11 + S.R17), 0xFFFFFFFF)
        -- 0x00040038 LW
        S.R21 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004003c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x00040040 SLLI
        S.R9 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040044 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x00040048 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x0004004c ADD
        S.R28 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x00040050 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040054 ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00040058 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x0004005c ADD
        S.R9 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00040060 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R10)
        -- 0x00040064 ADD
        S.R13 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00040068 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x0004006c ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00040070 SLLI
        S.R9 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x00040074 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R17, 27), 0xFFFFFFFF)
        -- 0x00040078 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0004007c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00040080 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00040084 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00040088 SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x0004008c ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040090 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x00040094 ADD
        S.R9 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00040098 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R17)
        -- 0x0004009c ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x000400a0 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R30), 0xFFFFFFFF)
        -- 0x000400a4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R28), 0xFFFFFFFF)
        -- 0x000400a8 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000400ac XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R25), 0xFFFFFFFF)
        -- 0x000400b0 SLLI
        S.R9 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x000400b4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x000400b8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x000400bc ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000400c0 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x000400c4 SLLI
        S.R17 = BitAnd((S.R17 * 1073741824), 0xFFFFFFFF)
        -- 0x000400c8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000400cc ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000400d0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000400d4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000400d8 ADD
        S.R31 = BitAnd((S.R31 + S.R11), 0xFFFFFFFF)
        -- 0x000400dc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x000400e0 ADD
        S.R9 = BitAnd((S.R31 + S.R15), 0xFFFFFFFF)
        -- 0x000400e4 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R13)
        -- 0x000400e8 ADD
        S.R9 = BitAnd((S.R9 + S.R28), 0xFFFFFFFF)
        -- 0x000400ec XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R29), 0xFFFFFFFF)
        -- 0x000400f0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x000400f4 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000400f8 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x000400fc SLLI
        S.R9 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00040100 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x00040104 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R21), 0xFFFFFFFF)
        -- 0x00040108 ADD
        S.R28 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x0004010c SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00040110 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x00040114 ADD
        S.R28 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x00040118 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0004011c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040120 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040124 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00040128 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x0004012c ADD
        S.R9 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00040130 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R14)
        -- 0x00040134 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040138 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x0004013c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R17), 0xFFFFFFFF)
        -- 0x00040140 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040144 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R7), 0xFFFFFFFF)
        -- 0x00040148 SLLI
        S.R9 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x0004014c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x00040150 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R19), 0xFFFFFFFF)
        -- 0x00040154 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00040158 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0004015c SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x00040160 ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040164 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040168 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x0004016c SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00040170 ADD
        S.R30 = BitAnd((S.R30 + S.R11), 0xFFFFFFFF)
        -- 0x00040174 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00040178 ADD
        S.R9 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x0004017c AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R28)
        -- 0x00040180 ADD
        S.R9 = BitAnd((S.R9 + S.R17), 0xFFFFFFFF)
        -- 0x00040184 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040188 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0004018c ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040190 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R22), 0xFFFFFFFF)
        -- 0x00040194 SLLI
        S.R9 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040198 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x0004019c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R31), 0xFFFFFFFF)
        -- 0x000401a0 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000401a4 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x000401a8 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x000401ac ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x000401b0 ADD
        S.R28 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x000401b4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x000401b8 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x000401bc ADD
        S.R29 = BitAnd((S.R29 + S.R11), 0xFFFFFFFF)
        -- 0x000401c0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x000401c4 ADD
        S.R15 = BitAnd((S.R29 + S.R15), 0xFFFFFFFF)
        -- 0x000401c8 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R10)
        -- 0x000401cc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x000401d0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R27), 0xFFFFFFFF)
        -- 0x000401d4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000401d8 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000401dc SLLI
        S.R13 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x000401e0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R18), 0xFFFFFFFF)
        -- 0x000401e4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R17, 27), 0xFFFFFFFF)
        -- 0x000401e8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R12), 0xFFFFFFFF)
        -- 0x000401ec ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x000401f0 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000401f4 LUI
        S.R9 = 0x6ed9f000
        -- 0x000401f8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x000401fc SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040200 ADDI
        S.R9 = BitAnd((S.R9 + (-1119)), 0xFFFFFFFF)
        -- 0x00040204 ADD
        S.R6 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00040208 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x0004020c SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x00040210 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00040214 ADD
        S.R15 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040218 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004021c XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x00040220 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R20), 0xFFFFFFFF)
        -- 0x00040224 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x00040228 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R27, S.R25), 0xFFFFFFFF)
        -- 0x0004022c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00040230 SLLI
        S.R27 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x00040234 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R5), 0xFFFFFFFF)
        -- 0x00040238 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x0004023c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040240 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040244 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00040248 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x0004024c SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040250 ADD
        S.R16 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x00040254 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x00040258 SLLI
        S.R17 = BitAnd((S.R17 * 1073741824), 0xFFFFFFFF)
        -- 0x0004025c ADD
        S.R17 = BitAnd((S.R17 + S.R14), 0xFFFFFFFF)
        -- 0x00040260 ADD
        S.R14 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040264 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x00040268 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x0004026c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00040270 ADD
        S.R28 = BitAnd((S.R28 + S.R14), 0xFFFFFFFF)
        -- 0x00040274 SLLI
        S.R27 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00040278 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R21), 0xFFFFFFFF)
        -- 0x0004027c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 27), 0xFFFFFFFF)
        -- 0x00040280 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040284 ADD
        S.R14 = BitAnd((S.R14 + S.R27), 0xFFFFFFFF)
        -- 0x00040288 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x0004028c SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040290 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040294 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x00040298 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004029c SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x000402a0 ADD
        S.R11 = BitAnd((S.R11 + S.R28), 0xFFFFFFFF)
        -- 0x000402a4 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x000402a8 ADD
        S.R28 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x000402ac XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000402b0 ADD
        S.R10 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x000402b4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R19), 0xFFFFFFFF)
        -- 0x000402b8 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x000402bc XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R6), 0xFFFFFFFF)
        -- 0x000402c0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x000402c4 ADD
        S.R27 = BitAnd((S.R27 + S.R10), 0xFFFFFFFF)
        -- 0x000402c8 SLLI
        S.R25 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000402cc SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x000402d0 ADD
        S.R10 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x000402d4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R20, 31), 0xFFFFFFFF)
        -- 0x000402d8 SLLI
        S.R20 = BitAnd((S.R20 * 2), 0xFFFFFFFF)
        -- 0x000402dc ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000402e0 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000402e4 SLLI
        S.R15 = BitAnd((S.R15 * 1073741824), 0xFFFFFFFF)
        -- 0x000402e8 ADD
        S.R10 = BitAnd((S.R10 + S.R27), 0xFFFFFFFF)
        -- 0x000402ec ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x000402f0 ADD
        S.R27 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x000402f4 ADD
        S.R27 = BitAnd((S.R27 + S.R17), 0xFFFFFFFF)
        -- 0x000402f8 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x000402fc XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040300 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R22), 0xFFFFFFFF)
        -- 0x00040304 ADD
        S.R17 = BitAnd((S.R17 + S.R27), 0xFFFFFFFF)
        -- 0x00040308 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R31), 0xFFFFFFFF)
        -- 0x0004030c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x00040310 SLLI
        S.R8 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040314 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040318 ADD
        S.R8 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x0004031c ADD
        S.R8 = BitAnd((S.R8 + S.R17), 0xFFFFFFFF)
        -- 0x00040320 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040324 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040328 ADD
        S.R28 = BitAnd((S.R28 + S.R17), 0xFFFFFFFF)
        -- 0x0004032c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00040330 SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x00040334 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00040338 ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x0004033c ADD
        S.R27 = BitAnd((S.R27 + S.R11), 0xFFFFFFFF)
        -- 0x00040340 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00040344 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040348 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R7, S.R18), 0xFFFFFFFF)
        -- 0x0004034c ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x00040350 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R12), 0xFFFFFFFF)
        -- 0x00040354 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040358 SLLI
        S.R7 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x0004035c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R13), 0xFFFFFFFF)
        -- 0x00040360 ADD
        S.R7 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00040364 ADD
        S.R7 = BitAnd((S.R7 + S.R11), 0xFFFFFFFF)
        -- 0x00040368 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R25, 31), 0xFFFFFFFF)
        -- 0x0004036c SLLI
        S.R25 = BitAnd((S.R25 * 2), 0xFFFFFFFF)
        -- 0x00040370 ADD
        S.R25 = BitAnd((S.R25 + S.R11), 0xFFFFFFFF)
        -- 0x00040374 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00040378 SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x0004037c ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040380 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00040384 ADD
        S.R11 = BitAnd((S.R25 + S.R9), 0xFFFFFFFF)
        -- 0x00040388 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004038c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R30), 0xFFFFFFFF)
        -- 0x00040390 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R8), 0xFFFFFFFF)
        -- 0x00040394 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R20), 0xFFFFFFFF)
        -- 0x00040398 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R22, S.R5), 0xFFFFFFFF)
        -- 0x0004039c ADD
        S.R27 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x000403a0 SLLI
        S.R22 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x000403a4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x000403a8 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x000403ac SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000403b0 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x000403b4 ADD
        S.R17 = BitAnd((S.R17 + S.R22), 0xFFFFFFFF)
        -- 0x000403b8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000403bc SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x000403c0 ADD
        S.R8 = BitAnd((S.R8 + S.R22), 0xFFFFFFFF)
        -- 0x000403c4 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x000403c8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R10, S.R8), 0xFFFFFFFF)
        -- 0x000403cc ADD
        S.R27 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000403d0 ADD
        S.R27 = BitAnd((S.R27 + S.R14), 0xFFFFFFFF)
        -- 0x000403d4 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R7), 0xFFFFFFFF)
        -- 0x000403d8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x000403dc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000403e0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R29), 0xFFFFFFFF)
        -- 0x000403e4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 27), 0xFFFFFFFF)
        -- 0x000403e8 SLLI
        S.R18 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000403ec XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R28), 0xFFFFFFFF)
        -- 0x000403f0 ADD
        S.R18 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x000403f4 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x000403f8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x000403fc SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00040400 ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00040404 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040408 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x0004040c ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00040410 ADD
        S.R27 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040414 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R8, S.R7), 0xFFFFFFFF)
        -- 0x00040418 ADD
        S.R27 = BitAnd((S.R27 + S.R10), 0xFFFFFFFF)
        -- 0x0004041c XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R15), 0xFFFFFFFF)
        -- 0x00040420 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R5, S.R19), 0xFFFFFFFF)
        -- 0x00040424 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040428 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R6), 0xFFFFFFFF)
        -- 0x0004042c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040430 SLLI
        S.R5 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040434 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R25), 0xFFFFFFFF)
        -- 0x00040438 ADD
        S.R5 = BitAnd((S.R27 + S.R5), 0xFFFFFFFF)
        -- 0x0004043c ADD
        S.R5 = BitAnd((S.R5 + S.R22), 0xFFFFFFFF)
        -- 0x00040440 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040444 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040448 ADD
        S.R14 = BitAnd((S.R14 + S.R22), 0xFFFFFFFF)
        -- 0x0004044c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00040450 SLLI
        S.R15 = BitAnd((S.R15 * 1073741824), 0xFFFFFFFF)
        -- 0x00040454 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x00040458 ADD
        S.R27 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x0004045c XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R7, S.R15), 0xFFFFFFFF)
        -- 0x00040460 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040464 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R16), 0xFFFFFFFF)
        -- 0x00040468 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R18), 0xFFFFFFFF)
        -- 0x0004046c XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x00040470 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R21, S.R31), 0xFFFFFFFF)
        -- 0x00040474 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040478 SLLI
        S.R21 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x0004047c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x00040480 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040484 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040488 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004048c ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040490 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040494 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040498 ADD
        S.R18 = BitAnd((S.R18 + S.R21), 0xFFFFFFFF)
        -- 0x0004049c ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000404a0 XOR
        S.R21 = BitAnd(EsoDoom.BitXor(S.R15, S.R18), 0xFFFFFFFF)
        -- 0x000404a4 ADD
        S.R22 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x000404a8 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x000404ac XOR
        S.R21 = BitAnd(EsoDoom.BitXor(S.R21, S.R5), 0xFFFFFFFF)
        -- 0x000404b0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R19, S.R12), 0xFFFFFFFF)
        -- 0x000404b4 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x000404b8 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R13), 0xFFFFFFFF)
        -- 0x000404bc SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R27, 27), 0xFFFFFFFF)
        -- 0x000404c0 SLLI
        S.R19 = BitAnd((S.R27 * 32), 0xFFFFFFFF)
        -- 0x000404c4 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R11), 0xFFFFFFFF)
        -- 0x000404c8 ADD
        S.R19 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x000404cc ADD
        S.R19 = BitAnd((S.R19 + S.R21), 0xFFFFFFFF)
        -- 0x000404d0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x000404d4 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x000404d8 ADD
        S.R8 = BitAnd((S.R8 + S.R21), 0xFFFFFFFF)
        -- 0x000404dc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x000404e0 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x000404e4 ADD
        S.R5 = BitAnd((S.R5 + S.R21), 0xFFFFFFFF)
        -- 0x000404e8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R18, S.R5), 0xFFFFFFFF)
        -- 0x000404ec ADD
        S.R21 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x000404f0 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000404f4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R20), 0xFFFFFFFF)
        -- 0x000404f8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R27), 0xFFFFFFFF)
        -- 0x000404fc XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R14), 0xFFFFFFFF)
        -- 0x00040500 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R31, S.R30), 0xFFFFFFFF)
        -- 0x00040504 ADD
        S.R22 = BitAnd((S.R22 + S.R21), 0xFFFFFFFF)
        -- 0x00040508 SLLI
        S.R31 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x0004050c SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040510 ADD
        S.R21 = BitAnd((S.R21 + S.R31), 0xFFFFFFFF)
        -- 0x00040514 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R7, 31), 0xFFFFFFFF)
        -- 0x00040518 SLLI
        S.R7 = BitAnd((S.R7 * 2), 0xFFFFFFFF)
        -- 0x0004051c ADD
        S.R7 = BitAnd((S.R7 + S.R31), 0xFFFFFFFF)
        -- 0x00040520 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R27, 2), 0xFFFFFFFF)
        -- 0x00040524 SLLI
        S.R27 = BitAnd((S.R27 * 1073741824), 0xFFFFFFFF)
        -- 0x00040528 ADD
        S.R27 = BitAnd((S.R27 + S.R31), 0xFFFFFFFF)
        -- 0x0004052c ADD
        S.R31 = BitAnd((S.R7 + S.R9), 0xFFFFFFFF)
        -- 0x00040530 ADD
        S.R18 = BitAnd((S.R31 + S.R18), 0xFFFFFFFF)
        -- 0x00040534 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R5, S.R27), 0xFFFFFFFF)
        -- 0x00040538 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x0004053c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R19), 0xFFFFFFFF)
        -- 0x00040540 ADD
        S.R31 = BitAnd((S.R31 + S.R18), 0xFFFFFFFF)
        -- 0x00040544 SLLI
        S.R22 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040548 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R28), 0xFFFFFFFF)
        -- 0x0004054c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040550 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00040554 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040558 ADD
        S.R18 = BitAnd((S.R18 + S.R31), 0xFFFFFFFF)
        -- 0x0004055c SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040560 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040564 ADD
        S.R15 = BitAnd((S.R15 + S.R31), 0xFFFFFFFF)
        -- 0x00040568 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x0004056c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040570 ADD
        S.R19 = BitAnd((S.R19 + S.R31), 0xFFFFFFFF)
        -- 0x00040574 ADD
        S.R22 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00040578 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R27, S.R19), 0xFFFFFFFF)
        -- 0x0004057c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R29), 0xFFFFFFFF)
        -- 0x00040580 ADD
        S.R22 = BitAnd((S.R22 + S.R5), 0xFFFFFFFF)
        -- 0x00040584 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R25), 0xFFFFFFFF)
        -- 0x00040588 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R21), 0xFFFFFFFF)
        -- 0x0004058c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x00040590 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040594 ADD
        S.R31 = BitAnd((S.R31 + S.R22), 0xFFFFFFFF)
        -- 0x00040598 SLLI
        S.R30 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x0004059c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x000405a0 ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x000405a4 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x000405a8 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000405ac ADD
        S.R12 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x000405b0 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000405b4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000405b8 ADD
        S.R21 = BitAnd((S.R21 + S.R30), 0xFFFFFFFF)
        -- 0x000405bc ADD
        S.R30 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000405c0 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x000405c4 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R19, S.R21), 0xFFFFFFFF)
        -- 0x000405c8 ADD
        S.R22 = BitAnd((S.R22 + S.R31), 0xFFFFFFFF)
        -- 0x000405cc XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x000405d0 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R18), 0xFFFFFFFF)
        -- 0x000405d4 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x000405d8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x000405dc ADD
        S.R27 = BitAnd((S.R27 + S.R30), 0xFFFFFFFF)
        -- 0x000405e0 SLLI
        S.R29 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000405e4 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000405e8 ADD
        S.R30 = BitAnd((S.R30 + S.R29), 0xFFFFFFFF)
        -- 0x000405ec SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x000405f0 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x000405f4 ADD
        S.R5 = BitAnd((S.R5 + S.R29), 0xFFFFFFFF)
        -- 0x000405f8 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x000405fc SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040600 ADD
        S.R18 = BitAnd((S.R18 + S.R29), 0xFFFFFFFF)
        -- 0x00040604 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00040608 ADD
        S.R29 = BitAnd((S.R5 + S.R9), 0xFFFFFFFF)
        -- 0x0004060c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R21, S.R18), 0xFFFFFFFF)
        -- 0x00040610 ADD
        S.R19 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00040614 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040618 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R22), 0xFFFFFFFF)
        -- 0x0004061c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040620 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040624 ADD
        S.R27 = BitAnd((S.R27 + S.R19), 0xFFFFFFFF)
        -- 0x00040628 SLLI
        S.R6 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x0004062c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x00040630 ADD
        S.R19 = BitAnd((S.R19 + S.R6), 0xFFFFFFFF)
        -- 0x00040634 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040638 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x0004063c ADD
        S.R31 = BitAnd((S.R31 + S.R6), 0xFFFFFFFF)
        -- 0x00040640 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040644 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040648 ADD
        S.R22 = BitAnd((S.R22 + S.R6), 0xFFFFFFFF)
        -- 0x0004064c ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040650 ADD
        S.R6 = BitAnd((S.R31 + S.R9), 0xFFFFFFFF)
        -- 0x00040654 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040658 ADD
        S.R21 = BitAnd((S.R6 + S.R21), 0xFFFFFFFF)
        -- 0x0004065c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040660 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R30), 0xFFFFFFFF)
        -- 0x00040664 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040668 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R16, S.R20), 0xFFFFFFFF)
        -- 0x0004066c ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040670 SLLI
        S.R16 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040674 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040678 ADD
        S.R21 = BitAnd((S.R21 + S.R16), 0xFFFFFFFF)
        -- 0x0004067c SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040680 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040684 ADD
        S.R29 = BitAnd((S.R29 + S.R16), 0xFFFFFFFF)
        -- 0x00040688 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x0004068c SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x00040690 ADD
        S.R30 = BitAnd((S.R30 + S.R16), 0xFFFFFFFF)
        -- 0x00040694 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040698 ADD
        S.R16 = BitAnd((S.R29 + S.R9), 0xFFFFFFFF)
        -- 0x0004069c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R22, S.R30), 0xFFFFFFFF)
        -- 0x000406a0 ADD
        S.R18 = BitAnd((S.R16 + S.R18), 0xFFFFFFFF)
        -- 0x000406a4 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R10), 0xFFFFFFFF)
        -- 0x000406a8 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R19), 0xFFFFFFFF)
        -- 0x000406ac XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x000406b0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x000406b4 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x000406b8 SLLI
        S.R13 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x000406bc SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x000406c0 ADD
        S.R18 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x000406c4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x000406c8 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x000406cc ADD
        S.R6 = BitAnd((S.R6 + S.R13), 0xFFFFFFFF)
        -- 0x000406d0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x000406d4 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x000406d8 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x000406dc ADD
        S.R19 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x000406e0 ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x000406e4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000406e8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R30, S.R19), 0xFFFFFFFF)
        -- 0x000406ec XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000406f0 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x000406f4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000406f8 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x000406fc SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040700 SLLI
        S.R20 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040704 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040708 ADD
        S.R20 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004070c ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x00040710 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040714 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040718 ADD
        S.R16 = BitAnd((S.R16 + S.R22), 0xFFFFFFFF)
        -- 0x0004071c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040720 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040724 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040728 ADD
        S.R22 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x0004072c ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x00040730 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R19, S.R21), 0xFFFFFFFF)
        -- 0x00040734 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R18), 0xFFFFFFFF)
        -- 0x00040738 ADD
        S.R30 = BitAnd((S.R30 + S.R22), 0xFFFFFFFF)
        -- 0x0004073c SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040740 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040744 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040748 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x0004074c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040750 ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x00040754 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040758 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0004075c ADD
        S.R13 = BitAnd((S.R13 + S.R30), 0xFFFFFFFF)
        -- 0x00040760 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040764 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040768 ADD
        S.R18 = BitAnd((S.R18 + S.R30), 0xFFFFFFFF)
        -- 0x0004076c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R17), 0xFFFFFFFF)
        -- 0x00040770 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R28, S.R15), 0xFFFFFFFF)
        -- 0x00040774 ADD
        S.R9 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040778 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R21, S.R18), 0xFFFFFFFF)
        -- 0x0004077c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R20), 0xFFFFFFFF)
        -- 0x00040780 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040784 ADD
        S.R9 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040788 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x0004078c SLLI
        S.R28 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040790 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040794 ADD
        S.R19 = BitAnd((S.R19 + S.R28), 0xFFFFFFFF)
        -- 0x00040798 ADD
        S.R19 = BitAnd((S.R19 + S.R9), 0xFFFFFFFF)
        -- 0x0004079c SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x000407a0 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x000407a4 ADD
        S.R30 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x000407a8 LUI
        S.R9 = 0x8f1bc000
        -- 0x000407ac ADDI
        S.R9 = BitAnd((S.R9 + (-804)), 0xFFFFFFFF)
        -- 0x000407b0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R25, S.R11), 0xFFFFFFFF)
        -- 0x000407b4 ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x000407b8 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x000407bc ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000407c0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x000407c4 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000407c8 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000407cc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x000407d0 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x000407d4 ADD
        S.R20 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x000407d8 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x000407dc AND
        S.R27 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x000407e0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x000407e4 AND
        S.R21 = EsoDoom.BitAnd(S.R21, S.R18)
        -- 0x000407e8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x000407ec OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R27), 0xFFFFFFFF)
        -- 0x000407f0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x000407f4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x000407f8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000407fc SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040800 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040804 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040808 ADD
        S.R28 = BitAnd((S.R28 + S.R25), 0xFFFFFFFF)
        -- 0x0004080c ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040810 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040814 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040818 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R20)
        -- 0x0004081c AND
        S.R18 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040820 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040824 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00040828 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004082c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x00040830 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040834 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040838 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x0004083c ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040840 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040844 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040848 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x0004084c ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x00040850 ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040854 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040858 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x0004085c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040860 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040864 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040868 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x0004086c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040870 ADD
        S.R19 = BitAnd((S.R19 + S.R20), 0xFFFFFFFF)
        -- 0x00040874 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040878 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x0004087c AND
        S.R27 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040880 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x00040884 AND
        S.R20 = EsoDoom.BitAnd(S.R20, S.R22)
        -- 0x00040888 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x0004088c OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x00040890 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040894 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040898 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x0004089c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000408a0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000408a4 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000408a8 ADD
        S.R11 = BitAnd((S.R11 + S.R25), 0xFFFFFFFF)
        -- 0x000408ac ADD
        S.R27 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000408b0 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x000408b4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000408b8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x000408bc AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x000408c0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x000408c4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x000408c8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000408cc XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x000408d0 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x000408d4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x000408d8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x000408dc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000408e0 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x000408e4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000408e8 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x000408ec ADD
        S.R14 = BitAnd((S.R14 + S.R25), 0xFFFFFFFF)
        -- 0x000408f0 ADD
        S.R25 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000408f4 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000408f8 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x000408fc SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040900 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040904 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040908 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x0004090c SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040910 ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040914 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040918 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x0004091c AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040920 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040924 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040928 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x0004092c OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x00040930 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040934 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040938 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0004093c SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040940 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040944 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040948 ADD
        S.R10 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x0004094c ADD
        S.R27 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00040950 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040954 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040958 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x0004095c AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040960 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040964 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040968 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004096c XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R16), 0xFFFFFFFF)
        -- 0x00040970 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040974 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040978 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R11), 0xFFFFFFFF)
        -- 0x0004097c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040980 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040984 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x00040988 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x0004098c ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00040990 ADD
        S.R25 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x00040994 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040998 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x0004099c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x000409a0 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x000409a4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x000409a8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x000409ac SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x000409b0 ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x000409b4 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x000409b8 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x000409bc AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x000409c0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R13), 0xFFFFFFFF)
        -- 0x000409c4 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x000409c8 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R14), 0xFFFFFFFF)
        -- 0x000409cc OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x000409d0 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x000409d4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x000409d8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R7, 31), 0xFFFFFFFF)
        -- 0x000409dc SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x000409e0 SLLI
        S.R7 = BitAnd((S.R7 * 2), 0xFFFFFFFF)
        -- 0x000409e4 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x000409e8 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x000409ec OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x000409f0 ADD
        S.R27 = BitAnd((S.R7 + S.R9), 0xFFFFFFFF)
        -- 0x000409f4 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x000409f8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x000409fc AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040a00 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040a04 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040a08 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040a0c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00040a10 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040a14 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040a18 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00040a1c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040a20 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040a24 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040a28 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040a2c ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x00040a30 ADD
        S.R25 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00040a34 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040a38 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040a3c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040a40 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040a44 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040a48 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040a4c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040a50 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040a54 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040a58 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040a5c AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040a60 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040a64 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R19)
        -- 0x00040a68 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x00040a6c OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R27), 0xFFFFFFFF)
        -- 0x00040a70 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040a74 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040a78 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040a7c SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040a80 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040a84 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040a88 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x00040a8c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040a90 ADD
        S.R27 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00040a94 ADD
        S.R27 = BitAnd((S.R27 + S.R19), 0xFFFFFFFF)
        -- 0x00040a98 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R21)
        -- 0x00040a9c AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040aa0 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x00040aa4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R19), 0xFFFFFFFF)
        -- 0x00040aa8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040aac XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x00040ab0 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040ab4 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040ab8 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x00040abc ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040ac0 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040ac4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x00040ac8 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040acc ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x00040ad0 ADD
        S.R25 = BitAnd((S.R5 + S.R9), 0xFFFFFFFF)
        -- 0x00040ad4 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040ad8 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x00040adc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040ae0 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040ae4 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x00040ae8 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040aec SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040af0 ADD
        S.R20 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x00040af4 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040af8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040afc AND
        S.R27 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040b00 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040b04 AND
        S.R21 = EsoDoom.BitAnd(S.R21, S.R18)
        -- 0x00040b08 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040b0c OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R27), 0xFFFFFFFF)
        -- 0x00040b10 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040b14 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040b18 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040b1c SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040b20 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040b24 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040b28 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040b2c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040b30 ADD
        S.R27 = BitAnd((S.R31 + S.R9), 0xFFFFFFFF)
        -- 0x00040b34 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040b38 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R20)
        -- 0x00040b3c AND
        S.R18 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040b40 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040b44 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00040b48 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040b4c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040b50 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040b54 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040b58 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040b5c ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040b60 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040b64 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040b68 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040b6c ADD
        S.R29 = BitAnd((S.R29 + S.R25), 0xFFFFFFFF)
        -- 0x00040b70 ADD
        S.R25 = BitAnd((S.R29 + S.R9), 0xFFFFFFFF)
        -- 0x00040b74 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040b78 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040b7c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040b80 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040b84 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040b88 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040b8c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040b90 ADD
        S.R19 = BitAnd((S.R19 + S.R20), 0xFFFFFFFF)
        -- 0x00040b94 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040b98 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040b9c AND
        S.R27 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040ba0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R10), 0xFFFFFFFF)
        -- 0x00040ba4 AND
        S.R20 = EsoDoom.BitAnd(S.R20, S.R22)
        -- 0x00040ba8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00040bac OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x00040bb0 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040bb4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00040bb8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040bbc SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040bc0 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040bc4 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040bc8 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x00040bcc OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040bd0 ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040bd4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040bd8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040bdc AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040be0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040be4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040be8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040bec XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x00040bf0 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040bf4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040bf8 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040bfc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040c00 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040c04 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040c08 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040c0c ADD
        S.R16 = BitAnd((S.R16 + S.R25), 0xFFFFFFFF)
        -- 0x00040c10 ADD
        S.R25 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040c14 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040c18 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040c1c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040c20 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040c24 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040c28 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040c2c SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c30 ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040c34 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040c38 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x00040c3c AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040c40 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040c44 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040c48 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040c4c OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x00040c50 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040c54 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040c58 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040c5c SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040c60 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c64 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040c68 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x00040c6c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040c70 ADD
        S.R27 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040c74 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040c78 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x00040c7c AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040c80 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00040c84 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040c88 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040c8c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00040c90 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040c94 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040c98 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040c9c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040ca0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040ca4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x00040ca8 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00040cac ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00040cb0 ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x00040cb4 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040cb8 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040cbc SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040cc0 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040cc4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040cc8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040ccc SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040cd0 ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x00040cd4 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040cd8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00040cdc AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040ce0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00040ce4 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x00040ce8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040cec OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x00040cf0 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040cf4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040cf8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040cfc SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040d00 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d04 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040d08 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x00040d0c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040d10 ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040d14 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040d18 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x00040d1c AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040d20 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040d24 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040d28 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040d2c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x00040d30 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040d34 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040d38 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x00040d3c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040d40 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040d44 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040d48 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00040d4c ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x00040d50 ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040d54 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d58 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040d5c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040d60 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040d64 ADD
        S.R22 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d68 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040d6c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d70 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040d74 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040d78 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040d7c AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040d80 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x00040d84 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040d88 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00040d8c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R27), 0xFFFFFFFF)
        -- 0x00040d90 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d94 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00040d98 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040d9c SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00040da0 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040da4 ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x00040da8 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040dac OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040db0 ADD
        S.R9 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040db4 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040db8 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R21)
        -- 0x00040dbc AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040dc0 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R19), 0xFFFFFFFF)
        -- 0x00040dc4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x00040dc8 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040dcc SLLI
        S.R19 = BitAnd((S.R25 * 32), 0xFFFFFFFF)
        -- 0x00040dd0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x00040dd4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R25, 27), 0xFFFFFFFF)
        -- 0x00040dd8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00040ddc ADD
        S.R22 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x00040de0 ADD
        S.R22 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040de4 LUI
        S.R19 = 0xca62c000
        -- 0x00040de8 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040dec SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040df0 ADDI
        S.R19 = BitAnd((S.R19 + (470)), 0xFFFFFFFF)
        -- 0x00040df4 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040df8 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x00040dfc SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040e00 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e04 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040e08 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040e0c ADD
        S.R10 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00040e10 ADD
        S.R21 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040e14 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R18, S.R20), 0xFFFFFFFF)
        -- 0x00040e18 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R25), 0xFFFFFFFF)
        -- 0x00040e1c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040e20 ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040e24 SLLI
        S.R8 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040e28 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040e2c XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00040e30 ADD
        S.R21 = BitAnd((S.R21 + S.R8), 0xFFFFFFFF)
        -- 0x00040e34 ADD
        S.R21 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x00040e38 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x00040e3c SLLI
        S.R9 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x00040e40 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040e44 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R25, 2), 0xFFFFFFFF)
        -- 0x00040e48 SLLI
        S.R25 = BitAnd((S.R25 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e4c ADD
        S.R25 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x00040e50 ADD
        S.R8 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040e54 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040e58 XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x00040e5c XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040e60 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x00040e64 ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x00040e68 SLLI
        S.R7 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040e6c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R16), 0xFFFFFFFF)
        -- 0x00040e70 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040e74 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R11), 0xFFFFFFFF)
        -- 0x00040e78 ADD
        S.R8 = BitAnd((S.R8 + S.R7), 0xFFFFFFFF)
        -- 0x00040e7c ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040e80 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R27, 31), 0xFFFFFFFF)
        -- 0x00040e84 SLLI
        S.R18 = BitAnd((S.R27 * 2), 0xFFFFFFFF)
        -- 0x00040e88 ADD
        S.R18 = BitAnd((S.R18 + S.R7), 0xFFFFFFFF)
        -- 0x00040e8c SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040e90 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e94 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x00040e98 ADD
        S.R7 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040e9c ADD
        S.R20 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040ea0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040ea4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R21), 0xFFFFFFFF)
        -- 0x00040ea8 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040eac SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00040eb0 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00040eb4 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040eb8 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00040ebc ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040ec0 ADD
        S.R20 = BitAnd((S.R20 + S.R7), 0xFFFFFFFF)
        -- 0x00040ec4 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040ec8 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040ecc ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x00040ed0 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040ed4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ed8 ADD
        S.R21 = BitAnd((S.R21 + S.R7), 0xFFFFFFFF)
        -- 0x00040edc ADD
        S.R7 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00040ee0 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040ee4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040ee8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x00040eec XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00040ef0 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x00040ef4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R9), 0xFFFFFFFF)
        -- 0x00040ef8 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x00040efc SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040f00 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040f04 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040f08 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040f0c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040f10 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040f14 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00040f18 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f1c ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040f20 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040f24 ADD
        S.R27 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x00040f28 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00040f2c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040f30 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040f34 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040f38 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040f3c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R18), 0xFFFFFFFF)
        -- 0x00040f40 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f44 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00040f48 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00040f4c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040f50 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040f54 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040f58 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x00040f5c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040f60 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f64 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040f68 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040f6c ADD
        S.R27 = BitAnd((S.R12 + S.R19), 0xFFFFFFFF)
        -- 0x00040f70 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x00040f74 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x00040f78 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040f7c XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x00040f80 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x00040f84 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R10), 0xFFFFFFFF)
        -- 0x00040f88 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f8c SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040f90 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040f94 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040f98 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x00040f9c SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040fa0 ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00040fa4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040fa8 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00040fac ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040fb0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040fb4 ADD
        S.R27 = BitAnd((S.R5 + S.R19), 0xFFFFFFFF)
        -- 0x00040fb8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00040fbc XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040fc0 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040fc4 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040fc8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040fcc XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040fd0 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040fd4 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040fd8 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040fdc ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040fe0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040fe4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040fe8 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040fec SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040ff0 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ff4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040ff8 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00040ffc ADD
        S.R27 = BitAnd((S.R31 + S.R19), 0xFFFFFFFF)
        -- 0x00041000 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00041004 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00041008 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004100c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00041010 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00041014 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00041018 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004101c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00041020 SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00041024 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00041028 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x0004102c SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00041030 ADD
        S.R29 = BitAnd((S.R29 + S.R27), 0xFFFFFFFF)
        -- 0x00041034 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00041038 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x0004103c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00041040 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00041044 ADD
        S.R27 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00041048 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x0004104c XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00041050 ADD
        S.R27 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00041054 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R9), 0xFFFFFFFF)
        -- 0x00041058 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x0004105c XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00041060 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041064 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00041068 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x0004106c ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041070 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00041074 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00041078 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x0004107c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00041080 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00041084 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041088 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x0004108c ADD
        S.R27 = BitAnd((S.R6 + S.R19), 0xFFFFFFFF)
        -- 0x00041090 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041094 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00041098 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x0004109c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R18), 0xFFFFFFFF)
        -- 0x000410a0 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x000410a4 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x000410a8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410ac SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x000410b0 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x000410b4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000410b8 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x000410bc SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x000410c0 ADD
        S.R16 = BitAnd((S.R16 + S.R27), 0xFFFFFFFF)
        -- 0x000410c4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x000410c8 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x000410cc ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x000410d0 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x000410d4 ADD
        S.R27 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000410d8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x000410dc XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x000410e0 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x000410e4 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x000410e8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x000410ec XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x000410f0 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410f4 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000410f8 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000410fc ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00041100 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00041104 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00041108 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x0004110c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00041110 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041114 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041118 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x0004111c ADD
        S.R27 = BitAnd((S.R13 + S.R19), 0xFFFFFFFF)
        -- 0x00041120 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00041124 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00041128 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x0004112c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00041130 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00041134 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00041138 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004113c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00041140 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00041144 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041148 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x0004114c SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00041150 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00041154 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00041158 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x0004115c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00041160 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00041164 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00041168 ADD
        S.R27 = BitAnd((S.R30 + S.R19), 0xFFFFFFFF)
        -- 0x0004116c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00041170 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00041174 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00041178 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x0004117c ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00041180 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00041184 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00041188 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x0004118c SLLI
        S.R5 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00041190 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041194 ADD
        S.R5 = BitAnd((S.R20 + S.R5), 0xFFFFFFFF)
        -- 0x00041198 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0004119c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000411a0 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x000411a4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000411a8 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x000411ac ADD
        S.R21 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x000411b0 ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x000411b4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000411b8 ADD
        S.R25 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x000411bc XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x000411c0 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x000411c4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R9), 0xFFFFFFFF)
        -- 0x000411c8 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000411cc SLLI
        S.R27 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x000411d0 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000411d4 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x000411d8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000411dc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x000411e0 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x000411e4 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000411e8 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x000411ec ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x000411f0 ADD
        S.R17 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000411f4 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x000411f8 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x000411fc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00041200 ADD
        S.R20 = BitAnd((S.R17 + S.R19), 0xFFFFFFFF)
        -- 0x00041204 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041208 ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x0004120c SLLI
        S.R25 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00041210 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00041214 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x00041218 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R18), 0xFFFFFFFF)
        -- 0x0004121c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x00041220 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00041224 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00041228 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x0004122c ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00041230 ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00041234 ADD
        S.R31 = BitAnd((S.R31 + S.R20), 0xFFFFFFFF)
        -- 0x00041238 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0004123c ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00041240 ADD
        S.R30 = BitAnd((S.R30 + S.R31), 0xFFFFFFFF)
        -- 0x00041244 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00041248 ADD
        S.R31 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x0004124c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R8, S.R5), 0xFFFFFFFF)
        -- 0x00041250 ADD
        S.R31 = BitAnd((S.R31 + S.R21), 0xFFFFFFFF)
        -- 0x00041254 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00041258 SLLI
        S.R21 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x0004125c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00041260 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x00041264 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R7), 0xFFFFFFFF)
        -- 0x00041268 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x0004126c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00041270 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041274 ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00041278 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R6), 0xFFFFFFFF)
        -- 0x0004127c ADD
        S.R29 = BitAnd((S.R29 + S.R31), 0xFFFFFFFF)
        -- 0x00041280 ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x00041284 ADD
        S.R28 = BitAnd((S.R28 + S.R21), 0xFFFFFFFF)
        -- 0x00041288 ADD
        S.R28 = BitAnd((S.R28 + S.R29), 0xFFFFFFFF)
        -- 0x0004128c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00041290 ADD
        S.R20 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00041294 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x00041298 ADD
        S.R20 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x0004129c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000412a0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x000412a4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000412a8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R30), 0xFFFFFFFF)
        -- 0x000412ac SLLI
        S.R18 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x000412b0 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x000412b4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000412b8 SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x000412bc ADD
        S.R30 = BitAnd((S.R30 + S.R8), 0xFFFFFFFF)
        -- 0x000412c0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x000412c4 ADD
        S.R6 = BitAnd((S.R6 + S.R20), 0xFFFFFFFF)
        -- 0x000412c8 ADD
        S.R29 = BitAnd((S.R29 + S.R18), 0xFFFFFFFF)
        -- 0x000412cc ADD
        S.R16 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000412d0 ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000412d4 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x000412d8 ADD
        S.R11 = BitAnd((S.R29 + S.R6), 0xFFFFFFFF)
        -- 0x000412dc XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R7, S.R30), 0xFFFFFFFF)
        -- 0x000412e0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x000412e4 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x000412e8 ADD
        S.R16 = BitAnd((S.R16 + S.R5), 0xFFFFFFFF)
        -- 0x000412ec XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R28), 0xFFFFFFFF)
        -- 0x000412f0 SLLI
        S.R5 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x000412f4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000412f8 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x000412fc SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00041300 SLLI
        S.R12 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x00041304 ADD
        S.R12 = BitAnd((S.R12 + S.R31), 0xFFFFFFFF)
        -- 0x00041308 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004130c ADD
        S.R16 = BitAnd((S.R16 + S.R29), 0xFFFFFFFF)
        -- 0x00041310 ADD
        S.R13 = BitAnd((S.R6 + S.R5), 0xFFFFFFFF)
        -- 0x00041314 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041318 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0004131c ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00041320 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R30, S.R12), 0xFFFFFFFF)
        -- 0x00041324 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x00041328 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004132c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00041330 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x00041334 SLLI
        S.R28 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00041338 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x0004133c SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x00041340 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00041344 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041348 ADD
        S.R11 = BitAnd((S.R11 + S.R6), 0xFFFFFFFF)
        -- 0x0004134c ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x00041350 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00041354 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041358 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004135c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x00041360 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00041364 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00041368 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x0004136c ADD
        S.R24 = BitAnd((S.R24 + S.R19), 0xFFFFFFFF)
        -- 0x00041370 ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00041374 LW
        S.R13 = S.mem[(S.R23 + (16))] or 0
        -- 0x00041378 ADD
        S.R15 = BitAnd((S.R15 + S.R24), 0xFFFFFFFF)
        -- 0x0004137c ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00041380 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00041384 ADD
        S.R16 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00041388 LW
        S.R13 = S.mem[(S.R23 + (4))] or 0
        -- 0x0004138c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x00041390 SLLI
        S.R6 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00041394 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00041398 LW
        S.R14 = S.mem[(S.R23 + (12))] or 0
        -- 0x0004139c LW
        S.R8 = S.mem[(S.R2 + (108))] or 0
        -- 0x000413a0 ADD
        S.R17 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x000413a4 ADD
        S.R12 = BitAnd((S.R10 + S.R26), 0xFFFFFFFF)
        -- 0x000413a8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000413ac ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x000413b0 SW
        S.mem[(S.R23 + (16))] = S.R16
        -- 0x000413b4 SW
        S.mem[(S.R23 + (4))] = S.R13
        -- 0x000413b8 SW
        S.mem[(S.R23 + (12))] = S.R14
        -- 0x000413bc SW
        S.mem[(S.R23 + (0))] = S.R15
        -- 0x000413c0 SW
        S.mem[(S.R23 + (8))] = S.R12
        -- 0x000413c4 LW
        S.R9 = S.mem[(S.R2 + (104))] or 0
        -- 0x000413c8 LW
        S.R18 = S.mem[(S.R2 + (100))] or 0
        -- 0x000413cc LW
        S.R19 = S.mem[(S.R2 + (96))] or 0
        -- 0x000413d0 LW
        S.R20 = S.mem[(S.R2 + (92))] or 0
        -- 0x000413d4 LW
        S.R21 = S.mem[(S.R2 + (88))] or 0
        -- 0x000413d8 LW
        S.R22 = S.mem[(S.R2 + (84))] or 0
        -- 0x000413dc LW
        S.R23 = S.mem[(S.R2 + (80))] or 0
        -- 0x000413e0 LW
        S.R24 = S.mem[(S.R2 + (76))] or 0
        -- 0x000413e4 LW
        S.R25 = S.mem[(S.R2 + (72))] or 0
        -- 0x000413e8 LW
        S.R26 = S.mem[(S.R2 + (68))] or 0
        -- 0x000413ec LW
        S.R27 = S.mem[(S.R2 + (64))] or 0
        -- 0x000413f0 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x000413f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4000c] = 1275

EsoDoom.AotBlocks[0x40010] = function(S)
        -- 0x00040010 ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00040014 LBU
        do local a = S.R11 + (63); local m = a % 4
          S.R19 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00040018 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x0004001c ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00040020 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R28)
        -- 0x00040024 ADD
        S.R17 = BitAnd((S.R5 + S.R15), 0xFFFFFFFF)
        -- 0x00040028 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x0004002c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x00040030 SB
        do local a = S.R2 + (60)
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
        -- 0x00040034 ADD
        S.R11 = BitAnd((S.R11 + S.R17), 0xFFFFFFFF)
        -- 0x00040038 LW
        S.R21 = S.mem[(S.R2 + (56))] or 0
        -- 0x0004003c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x00040040 SLLI
        S.R9 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040044 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x00040048 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x0004004c ADD
        S.R28 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x00040050 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040054 ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x00040058 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x0004005c ADD
        S.R9 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x00040060 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R10)
        -- 0x00040064 ADD
        S.R13 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00040068 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x0004006c ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00040070 SLLI
        S.R9 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x00040074 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R17, 27), 0xFFFFFFFF)
        -- 0x00040078 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0004007c LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x00040080 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00040084 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00040088 SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x0004008c ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040090 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x00040094 ADD
        S.R9 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00040098 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R17)
        -- 0x0004009c ADD
        S.R9 = BitAnd((S.R9 + S.R14), 0xFFFFFFFF)
        -- 0x000400a0 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R30), 0xFFFFFFFF)
        -- 0x000400a4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R28), 0xFFFFFFFF)
        -- 0x000400a8 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000400ac XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R25), 0xFFFFFFFF)
        -- 0x000400b0 SLLI
        S.R9 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x000400b4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x000400b8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x000400bc ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000400c0 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x000400c4 SLLI
        S.R17 = BitAnd((S.R17 * 1073741824), 0xFFFFFFFF)
        -- 0x000400c8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000400cc ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000400d0 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000400d4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000400d8 ADD
        S.R31 = BitAnd((S.R31 + S.R11), 0xFFFFFFFF)
        -- 0x000400dc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x000400e0 ADD
        S.R9 = BitAnd((S.R31 + S.R15), 0xFFFFFFFF)
        -- 0x000400e4 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R13)
        -- 0x000400e8 ADD
        S.R9 = BitAnd((S.R9 + S.R28), 0xFFFFFFFF)
        -- 0x000400ec XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R29), 0xFFFFFFFF)
        -- 0x000400f0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x000400f4 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000400f8 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x000400fc SLLI
        S.R9 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00040100 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x00040104 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R21), 0xFFFFFFFF)
        -- 0x00040108 ADD
        S.R28 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x0004010c SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00040110 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x00040114 ADD
        S.R28 = BitAnd((S.R28 + S.R11), 0xFFFFFFFF)
        -- 0x00040118 ADD
        S.R13 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x0004011c SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040120 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040124 ADD
        S.R12 = BitAnd((S.R12 + S.R11), 0xFFFFFFFF)
        -- 0x00040128 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x0004012c ADD
        S.R9 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00040130 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R14)
        -- 0x00040134 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040138 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x0004013c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R17), 0xFFFFFFFF)
        -- 0x00040140 ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040144 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R7), 0xFFFFFFFF)
        -- 0x00040148 SLLI
        S.R9 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x0004014c SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x00040150 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R19), 0xFFFFFFFF)
        -- 0x00040154 ADD
        S.R10 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00040158 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x0004015c SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x00040160 ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040164 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040168 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x0004016c SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00040170 ADD
        S.R30 = BitAnd((S.R30 + S.R11), 0xFFFFFFFF)
        -- 0x00040174 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R13, S.R14), 0xFFFFFFFF)
        -- 0x00040178 ADD
        S.R9 = BitAnd((S.R30 + S.R15), 0xFFFFFFFF)
        -- 0x0004017c AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R28)
        -- 0x00040180 ADD
        S.R9 = BitAnd((S.R9 + S.R17), 0xFFFFFFFF)
        -- 0x00040184 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040188 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R13), 0xFFFFFFFF)
        -- 0x0004018c ADD
        S.R11 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040190 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R22), 0xFFFFFFFF)
        -- 0x00040194 SLLI
        S.R9 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040198 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x0004019c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R31), 0xFFFFFFFF)
        -- 0x000401a0 ADD
        S.R17 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000401a4 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x000401a8 SLLI
        S.R28 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x000401ac ADD
        S.R17 = BitAnd((S.R17 + S.R11), 0xFFFFFFFF)
        -- 0x000401b0 ADD
        S.R28 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x000401b4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x000401b8 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x000401bc ADD
        S.R29 = BitAnd((S.R29 + S.R11), 0xFFFFFFFF)
        -- 0x000401c0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x000401c4 ADD
        S.R15 = BitAnd((S.R29 + S.R15), 0xFFFFFFFF)
        -- 0x000401c8 AND
        S.R11 = EsoDoom.BitAnd(S.R11, S.R10)
        -- 0x000401cc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x000401d0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R27), 0xFFFFFFFF)
        -- 0x000401d4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000401d8 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000401dc SLLI
        S.R13 = BitAnd((S.R17 * 32), 0xFFFFFFFF)
        -- 0x000401e0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R18), 0xFFFFFFFF)
        -- 0x000401e4 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R17, 27), 0xFFFFFFFF)
        -- 0x000401e8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R12), 0xFFFFFFFF)
        -- 0x000401ec ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x000401f0 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x000401f4 LUI
        S.R9 = 0x6ed9f000
        -- 0x000401f8 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x000401fc SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040200 ADDI
        S.R9 = BitAnd((S.R9 + (-1119)), 0xFFFFFFFF)
        -- 0x00040204 ADD
        S.R6 = BitAnd((S.R6 + S.R15), 0xFFFFFFFF)
        -- 0x00040208 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x0004020c SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x00040210 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00040214 ADD
        S.R15 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040218 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x0004021c XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R28, S.R10), 0xFFFFFFFF)
        -- 0x00040220 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R20), 0xFFFFFFFF)
        -- 0x00040224 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R17), 0xFFFFFFFF)
        -- 0x00040228 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R27, S.R25), 0xFFFFFFFF)
        -- 0x0004022c ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00040230 SLLI
        S.R27 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x00040234 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R5), 0xFFFFFFFF)
        -- 0x00040238 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x0004023c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040240 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040244 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00040248 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x0004024c SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040250 ADD
        S.R16 = BitAnd((S.R16 + S.R14), 0xFFFFFFFF)
        -- 0x00040254 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R17, 2), 0xFFFFFFFF)
        -- 0x00040258 SLLI
        S.R17 = BitAnd((S.R17 * 1073741824), 0xFFFFFFFF)
        -- 0x0004025c ADD
        S.R17 = BitAnd((S.R17 + S.R14), 0xFFFFFFFF)
        -- 0x00040260 ADD
        S.R14 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040264 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x00040268 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x0004026c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00040270 ADD
        S.R28 = BitAnd((S.R28 + S.R14), 0xFFFFFFFF)
        -- 0x00040274 SLLI
        S.R27 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x00040278 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R21), 0xFFFFFFFF)
        -- 0x0004027c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 27), 0xFFFFFFFF)
        -- 0x00040280 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040284 ADD
        S.R14 = BitAnd((S.R14 + S.R27), 0xFFFFFFFF)
        -- 0x00040288 ADD
        S.R14 = BitAnd((S.R14 + S.R28), 0xFFFFFFFF)
        -- 0x0004028c SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040290 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040294 ADD
        S.R13 = BitAnd((S.R13 + S.R28), 0xFFFFFFFF)
        -- 0x00040298 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004029c SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x000402a0 ADD
        S.R11 = BitAnd((S.R11 + S.R28), 0xFFFFFFFF)
        -- 0x000402a4 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x000402a8 ADD
        S.R28 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x000402ac XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000402b0 ADD
        S.R10 = BitAnd((S.R28 + S.R10), 0xFFFFFFFF)
        -- 0x000402b4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R19), 0xFFFFFFFF)
        -- 0x000402b8 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R15), 0xFFFFFFFF)
        -- 0x000402bc XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R6), 0xFFFFFFFF)
        -- 0x000402c0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x000402c4 ADD
        S.R27 = BitAnd((S.R27 + S.R10), 0xFFFFFFFF)
        -- 0x000402c8 SLLI
        S.R25 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000402cc SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x000402d0 ADD
        S.R10 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x000402d4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R20, 31), 0xFFFFFFFF)
        -- 0x000402d8 SLLI
        S.R20 = BitAnd((S.R20 * 2), 0xFFFFFFFF)
        -- 0x000402dc ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000402e0 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x000402e4 SLLI
        S.R15 = BitAnd((S.R15 * 1073741824), 0xFFFFFFFF)
        -- 0x000402e8 ADD
        S.R10 = BitAnd((S.R10 + S.R27), 0xFFFFFFFF)
        -- 0x000402ec ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x000402f0 ADD
        S.R27 = BitAnd((S.R20 + S.R9), 0xFFFFFFFF)
        -- 0x000402f4 ADD
        S.R27 = BitAnd((S.R27 + S.R17), 0xFFFFFFFF)
        -- 0x000402f8 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x000402fc XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040300 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R22), 0xFFFFFFFF)
        -- 0x00040304 ADD
        S.R17 = BitAnd((S.R17 + S.R27), 0xFFFFFFFF)
        -- 0x00040308 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R31), 0xFFFFFFFF)
        -- 0x0004030c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R10, 27), 0xFFFFFFFF)
        -- 0x00040310 SLLI
        S.R8 = BitAnd((S.R10 * 32), 0xFFFFFFFF)
        -- 0x00040314 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040318 ADD
        S.R8 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x0004031c ADD
        S.R8 = BitAnd((S.R8 + S.R17), 0xFFFFFFFF)
        -- 0x00040320 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040324 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040328 ADD
        S.R28 = BitAnd((S.R28 + S.R17), 0xFFFFFFFF)
        -- 0x0004032c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 2), 0xFFFFFFFF)
        -- 0x00040330 SLLI
        S.R14 = BitAnd((S.R14 * 1073741824), 0xFFFFFFFF)
        -- 0x00040334 ADD
        S.R14 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00040338 ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x0004033c ADD
        S.R27 = BitAnd((S.R27 + S.R11), 0xFFFFFFFF)
        -- 0x00040340 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00040344 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040348 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R7, S.R18), 0xFFFFFFFF)
        -- 0x0004034c ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x00040350 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R12), 0xFFFFFFFF)
        -- 0x00040354 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040358 SLLI
        S.R7 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x0004035c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R13), 0xFFFFFFFF)
        -- 0x00040360 ADD
        S.R7 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00040364 ADD
        S.R7 = BitAnd((S.R7 + S.R11), 0xFFFFFFFF)
        -- 0x00040368 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R25, 31), 0xFFFFFFFF)
        -- 0x0004036c SLLI
        S.R25 = BitAnd((S.R25 * 2), 0xFFFFFFFF)
        -- 0x00040370 ADD
        S.R25 = BitAnd((S.R25 + S.R11), 0xFFFFFFFF)
        -- 0x00040374 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R10, 2), 0xFFFFFFFF)
        -- 0x00040378 SLLI
        S.R10 = BitAnd((S.R10 * 1073741824), 0xFFFFFFFF)
        -- 0x0004037c ADD
        S.R10 = BitAnd((S.R10 + S.R11), 0xFFFFFFFF)
        -- 0x00040380 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R14, S.R10), 0xFFFFFFFF)
        -- 0x00040384 ADD
        S.R11 = BitAnd((S.R25 + S.R9), 0xFFFFFFFF)
        -- 0x00040388 ADD
        S.R15 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004038c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R30), 0xFFFFFFFF)
        -- 0x00040390 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R8), 0xFFFFFFFF)
        -- 0x00040394 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R20), 0xFFFFFFFF)
        -- 0x00040398 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R22, S.R5), 0xFFFFFFFF)
        -- 0x0004039c ADD
        S.R27 = BitAnd((S.R27 + S.R15), 0xFFFFFFFF)
        -- 0x000403a0 SLLI
        S.R22 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x000403a4 SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x000403a8 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x000403ac SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000403b0 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x000403b4 ADD
        S.R17 = BitAnd((S.R17 + S.R22), 0xFFFFFFFF)
        -- 0x000403b8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000403bc SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x000403c0 ADD
        S.R8 = BitAnd((S.R8 + S.R22), 0xFFFFFFFF)
        -- 0x000403c4 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x000403c8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R10, S.R8), 0xFFFFFFFF)
        -- 0x000403cc ADD
        S.R27 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x000403d0 ADD
        S.R27 = BitAnd((S.R27 + S.R14), 0xFFFFFFFF)
        -- 0x000403d4 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R7), 0xFFFFFFFF)
        -- 0x000403d8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x000403dc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000403e0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R29), 0xFFFFFFFF)
        -- 0x000403e4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 27), 0xFFFFFFFF)
        -- 0x000403e8 SLLI
        S.R18 = BitAnd((S.R15 * 32), 0xFFFFFFFF)
        -- 0x000403ec XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R28), 0xFFFFFFFF)
        -- 0x000403f0 ADD
        S.R18 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x000403f4 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x000403f8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x000403fc SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00040400 ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00040404 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040408 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x0004040c ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00040410 ADD
        S.R27 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040414 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R8, S.R7), 0xFFFFFFFF)
        -- 0x00040418 ADD
        S.R27 = BitAnd((S.R27 + S.R10), 0xFFFFFFFF)
        -- 0x0004041c XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R15), 0xFFFFFFFF)
        -- 0x00040420 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R5, S.R19), 0xFFFFFFFF)
        -- 0x00040424 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040428 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R6), 0xFFFFFFFF)
        -- 0x0004042c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040430 SLLI
        S.R5 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040434 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R25), 0xFFFFFFFF)
        -- 0x00040438 ADD
        S.R5 = BitAnd((S.R27 + S.R5), 0xFFFFFFFF)
        -- 0x0004043c ADD
        S.R5 = BitAnd((S.R5 + S.R22), 0xFFFFFFFF)
        -- 0x00040440 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040444 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040448 ADD
        S.R14 = BitAnd((S.R14 + S.R22), 0xFFFFFFFF)
        -- 0x0004044c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R15, 2), 0xFFFFFFFF)
        -- 0x00040450 SLLI
        S.R15 = BitAnd((S.R15 * 1073741824), 0xFFFFFFFF)
        -- 0x00040454 ADD
        S.R15 = BitAnd((S.R15 + S.R22), 0xFFFFFFFF)
        -- 0x00040458 ADD
        S.R27 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x0004045c XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R7, S.R15), 0xFFFFFFFF)
        -- 0x00040460 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040464 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R16), 0xFFFFFFFF)
        -- 0x00040468 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R18), 0xFFFFFFFF)
        -- 0x0004046c XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x00040470 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R21, S.R31), 0xFFFFFFFF)
        -- 0x00040474 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040478 SLLI
        S.R21 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x0004047c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x00040480 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040484 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040488 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x0004048c ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040490 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040494 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040498 ADD
        S.R18 = BitAnd((S.R18 + S.R21), 0xFFFFFFFF)
        -- 0x0004049c ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000404a0 XOR
        S.R21 = BitAnd(EsoDoom.BitXor(S.R15, S.R18), 0xFFFFFFFF)
        -- 0x000404a4 ADD
        S.R22 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x000404a8 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x000404ac XOR
        S.R21 = BitAnd(EsoDoom.BitXor(S.R21, S.R5), 0xFFFFFFFF)
        -- 0x000404b0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R19, S.R12), 0xFFFFFFFF)
        -- 0x000404b4 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x000404b8 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R13), 0xFFFFFFFF)
        -- 0x000404bc SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R27, 27), 0xFFFFFFFF)
        -- 0x000404c0 SLLI
        S.R19 = BitAnd((S.R27 * 32), 0xFFFFFFFF)
        -- 0x000404c4 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R11), 0xFFFFFFFF)
        -- 0x000404c8 ADD
        S.R19 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x000404cc ADD
        S.R19 = BitAnd((S.R19 + S.R21), 0xFFFFFFFF)
        -- 0x000404d0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x000404d4 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x000404d8 ADD
        S.R8 = BitAnd((S.R8 + S.R21), 0xFFFFFFFF)
        -- 0x000404dc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x000404e0 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x000404e4 ADD
        S.R5 = BitAnd((S.R5 + S.R21), 0xFFFFFFFF)
        -- 0x000404e8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R18, S.R5), 0xFFFFFFFF)
        -- 0x000404ec ADD
        S.R21 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x000404f0 ADD
        S.R21 = BitAnd((S.R21 + S.R15), 0xFFFFFFFF)
        -- 0x000404f4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R20), 0xFFFFFFFF)
        -- 0x000404f8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R27), 0xFFFFFFFF)
        -- 0x000404fc XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R14), 0xFFFFFFFF)
        -- 0x00040500 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R31, S.R30), 0xFFFFFFFF)
        -- 0x00040504 ADD
        S.R22 = BitAnd((S.R22 + S.R21), 0xFFFFFFFF)
        -- 0x00040508 SLLI
        S.R31 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x0004050c SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040510 ADD
        S.R21 = BitAnd((S.R21 + S.R31), 0xFFFFFFFF)
        -- 0x00040514 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R7, 31), 0xFFFFFFFF)
        -- 0x00040518 SLLI
        S.R7 = BitAnd((S.R7 * 2), 0xFFFFFFFF)
        -- 0x0004051c ADD
        S.R7 = BitAnd((S.R7 + S.R31), 0xFFFFFFFF)
        -- 0x00040520 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R27, 2), 0xFFFFFFFF)
        -- 0x00040524 SLLI
        S.R27 = BitAnd((S.R27 * 1073741824), 0xFFFFFFFF)
        -- 0x00040528 ADD
        S.R27 = BitAnd((S.R27 + S.R31), 0xFFFFFFFF)
        -- 0x0004052c ADD
        S.R31 = BitAnd((S.R7 + S.R9), 0xFFFFFFFF)
        -- 0x00040530 ADD
        S.R18 = BitAnd((S.R31 + S.R18), 0xFFFFFFFF)
        -- 0x00040534 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R5, S.R27), 0xFFFFFFFF)
        -- 0x00040538 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x0004053c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R19), 0xFFFFFFFF)
        -- 0x00040540 ADD
        S.R31 = BitAnd((S.R31 + S.R18), 0xFFFFFFFF)
        -- 0x00040544 SLLI
        S.R22 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040548 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R28), 0xFFFFFFFF)
        -- 0x0004054c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040550 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00040554 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040558 ADD
        S.R18 = BitAnd((S.R18 + S.R31), 0xFFFFFFFF)
        -- 0x0004055c SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040560 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040564 ADD
        S.R15 = BitAnd((S.R15 + S.R31), 0xFFFFFFFF)
        -- 0x00040568 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x0004056c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040570 ADD
        S.R19 = BitAnd((S.R19 + S.R31), 0xFFFFFFFF)
        -- 0x00040574 ADD
        S.R22 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00040578 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R27, S.R19), 0xFFFFFFFF)
        -- 0x0004057c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R29), 0xFFFFFFFF)
        -- 0x00040580 ADD
        S.R22 = BitAnd((S.R22 + S.R5), 0xFFFFFFFF)
        -- 0x00040584 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R25), 0xFFFFFFFF)
        -- 0x00040588 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R21), 0xFFFFFFFF)
        -- 0x0004058c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x00040590 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040594 ADD
        S.R31 = BitAnd((S.R31 + S.R22), 0xFFFFFFFF)
        -- 0x00040598 SLLI
        S.R30 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x0004059c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x000405a0 ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x000405a4 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x000405a8 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x000405ac ADD
        S.R12 = BitAnd((S.R12 + S.R30), 0xFFFFFFFF)
        -- 0x000405b0 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000405b4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000405b8 ADD
        S.R21 = BitAnd((S.R21 + S.R30), 0xFFFFFFFF)
        -- 0x000405bc ADD
        S.R30 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000405c0 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x000405c4 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R19, S.R21), 0xFFFFFFFF)
        -- 0x000405c8 ADD
        S.R22 = BitAnd((S.R22 + S.R31), 0xFFFFFFFF)
        -- 0x000405cc XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x000405d0 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R18), 0xFFFFFFFF)
        -- 0x000405d4 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x000405d8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x000405dc ADD
        S.R27 = BitAnd((S.R27 + S.R30), 0xFFFFFFFF)
        -- 0x000405e0 SLLI
        S.R29 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000405e4 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000405e8 ADD
        S.R30 = BitAnd((S.R30 + S.R29), 0xFFFFFFFF)
        -- 0x000405ec SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x000405f0 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x000405f4 ADD
        S.R5 = BitAnd((S.R5 + S.R29), 0xFFFFFFFF)
        -- 0x000405f8 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x000405fc SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040600 ADD
        S.R18 = BitAnd((S.R18 + S.R29), 0xFFFFFFFF)
        -- 0x00040604 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00040608 ADD
        S.R29 = BitAnd((S.R5 + S.R9), 0xFFFFFFFF)
        -- 0x0004060c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R21, S.R18), 0xFFFFFFFF)
        -- 0x00040610 ADD
        S.R19 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00040614 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040618 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R22), 0xFFFFFFFF)
        -- 0x0004061c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040620 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040624 ADD
        S.R27 = BitAnd((S.R27 + S.R19), 0xFFFFFFFF)
        -- 0x00040628 SLLI
        S.R6 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x0004062c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x00040630 ADD
        S.R19 = BitAnd((S.R19 + S.R6), 0xFFFFFFFF)
        -- 0x00040634 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040638 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x0004063c ADD
        S.R31 = BitAnd((S.R31 + S.R6), 0xFFFFFFFF)
        -- 0x00040640 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040644 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040648 ADD
        S.R22 = BitAnd((S.R22 + S.R6), 0xFFFFFFFF)
        -- 0x0004064c ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040650 ADD
        S.R6 = BitAnd((S.R31 + S.R9), 0xFFFFFFFF)
        -- 0x00040654 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040658 ADD
        S.R21 = BitAnd((S.R6 + S.R21), 0xFFFFFFFF)
        -- 0x0004065c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040660 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R30), 0xFFFFFFFF)
        -- 0x00040664 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040668 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R16, S.R20), 0xFFFFFFFF)
        -- 0x0004066c ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040670 SLLI
        S.R16 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040674 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040678 ADD
        S.R21 = BitAnd((S.R21 + S.R16), 0xFFFFFFFF)
        -- 0x0004067c SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040680 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040684 ADD
        S.R29 = BitAnd((S.R29 + S.R16), 0xFFFFFFFF)
        -- 0x00040688 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x0004068c SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x00040690 ADD
        S.R30 = BitAnd((S.R30 + S.R16), 0xFFFFFFFF)
        -- 0x00040694 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040698 ADD
        S.R16 = BitAnd((S.R29 + S.R9), 0xFFFFFFFF)
        -- 0x0004069c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R22, S.R30), 0xFFFFFFFF)
        -- 0x000406a0 ADD
        S.R18 = BitAnd((S.R16 + S.R18), 0xFFFFFFFF)
        -- 0x000406a4 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R10), 0xFFFFFFFF)
        -- 0x000406a8 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R19), 0xFFFFFFFF)
        -- 0x000406ac XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x000406b0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x000406b4 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x000406b8 SLLI
        S.R13 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x000406bc SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x000406c0 ADD
        S.R18 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x000406c4 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x000406c8 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x000406cc ADD
        S.R6 = BitAnd((S.R6 + S.R13), 0xFFFFFFFF)
        -- 0x000406d0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x000406d4 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x000406d8 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x000406dc ADD
        S.R19 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x000406e0 ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x000406e4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000406e8 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R30, S.R19), 0xFFFFFFFF)
        -- 0x000406ec XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000406f0 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x000406f4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000406f8 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x000406fc SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040700 SLLI
        S.R20 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040704 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040708 ADD
        S.R20 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004070c ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x00040710 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040714 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040718 ADD
        S.R16 = BitAnd((S.R16 + S.R22), 0xFFFFFFFF)
        -- 0x0004071c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040720 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040724 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040728 ADD
        S.R22 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x0004072c ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x00040730 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R19, S.R21), 0xFFFFFFFF)
        -- 0x00040734 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R18), 0xFFFFFFFF)
        -- 0x00040738 ADD
        S.R30 = BitAnd((S.R30 + S.R22), 0xFFFFFFFF)
        -- 0x0004073c SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040740 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040744 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040748 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x0004074c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040750 ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x00040754 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040758 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x0004075c ADD
        S.R13 = BitAnd((S.R13 + S.R30), 0xFFFFFFFF)
        -- 0x00040760 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040764 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040768 ADD
        S.R18 = BitAnd((S.R18 + S.R30), 0xFFFFFFFF)
        -- 0x0004076c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R17), 0xFFFFFFFF)
        -- 0x00040770 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R28, S.R15), 0xFFFFFFFF)
        -- 0x00040774 ADD
        S.R9 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040778 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R21, S.R18), 0xFFFFFFFF)
        -- 0x0004077c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R20), 0xFFFFFFFF)
        -- 0x00040780 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040784 ADD
        S.R9 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040788 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x0004078c SLLI
        S.R28 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040790 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040794 ADD
        S.R19 = BitAnd((S.R19 + S.R28), 0xFFFFFFFF)
        -- 0x00040798 ADD
        S.R19 = BitAnd((S.R19 + S.R9), 0xFFFFFFFF)
        -- 0x0004079c SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x000407a0 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x000407a4 ADD
        S.R30 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x000407a8 LUI
        S.R9 = 0x8f1bc000
        -- 0x000407ac ADDI
        S.R9 = BitAnd((S.R9 + (-804)), 0xFFFFFFFF)
        -- 0x000407b0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R25, S.R11), 0xFFFFFFFF)
        -- 0x000407b4 ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x000407b8 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x000407bc ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000407c0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x000407c4 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000407c8 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000407cc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x000407d0 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x000407d4 ADD
        S.R20 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x000407d8 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x000407dc AND
        S.R27 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x000407e0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x000407e4 AND
        S.R21 = EsoDoom.BitAnd(S.R21, S.R18)
        -- 0x000407e8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x000407ec OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R27), 0xFFFFFFFF)
        -- 0x000407f0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x000407f4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x000407f8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000407fc SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040800 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040804 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040808 ADD
        S.R28 = BitAnd((S.R28 + S.R25), 0xFFFFFFFF)
        -- 0x0004080c ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040810 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040814 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040818 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R20)
        -- 0x0004081c AND
        S.R18 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040820 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040824 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00040828 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004082c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x00040830 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040834 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040838 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x0004083c ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040840 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040844 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040848 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x0004084c ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x00040850 ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040854 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040858 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x0004085c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040860 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040864 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040868 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x0004086c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040870 ADD
        S.R19 = BitAnd((S.R19 + S.R20), 0xFFFFFFFF)
        -- 0x00040874 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040878 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x0004087c AND
        S.R27 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040880 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x00040884 AND
        S.R20 = EsoDoom.BitAnd(S.R20, S.R22)
        -- 0x00040888 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x0004088c OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x00040890 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040894 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040898 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x0004089c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000408a0 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000408a4 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000408a8 ADD
        S.R11 = BitAnd((S.R11 + S.R25), 0xFFFFFFFF)
        -- 0x000408ac ADD
        S.R27 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000408b0 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x000408b4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000408b8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x000408bc AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x000408c0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x000408c4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x000408c8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000408cc XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x000408d0 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x000408d4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x000408d8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x000408dc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000408e0 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x000408e4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x000408e8 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x000408ec ADD
        S.R14 = BitAnd((S.R14 + S.R25), 0xFFFFFFFF)
        -- 0x000408f0 ADD
        S.R25 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x000408f4 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000408f8 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x000408fc SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040900 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040904 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040908 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x0004090c SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040910 ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040914 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040918 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x0004091c AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040920 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040924 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040928 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x0004092c OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x00040930 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040934 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040938 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x0004093c SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040940 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040944 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040948 ADD
        S.R10 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x0004094c ADD
        S.R27 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x00040950 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040954 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040958 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x0004095c AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040960 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040964 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040968 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004096c XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R16), 0xFFFFFFFF)
        -- 0x00040970 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040974 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040978 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R11), 0xFFFFFFFF)
        -- 0x0004097c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040980 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040984 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x00040988 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x0004098c ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00040990 ADD
        S.R25 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x00040994 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040998 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x0004099c SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x000409a0 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x000409a4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x000409a8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x000409ac SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x000409b0 ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x000409b4 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x000409b8 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x000409bc AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x000409c0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R13), 0xFFFFFFFF)
        -- 0x000409c4 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x000409c8 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R14), 0xFFFFFFFF)
        -- 0x000409cc OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x000409d0 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x000409d4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x000409d8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R7, 31), 0xFFFFFFFF)
        -- 0x000409dc SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x000409e0 SLLI
        S.R7 = BitAnd((S.R7 * 2), 0xFFFFFFFF)
        -- 0x000409e4 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x000409e8 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x000409ec OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x000409f0 ADD
        S.R27 = BitAnd((S.R7 + S.R9), 0xFFFFFFFF)
        -- 0x000409f4 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x000409f8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x000409fc AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040a00 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040a04 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040a08 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040a0c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00040a10 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040a14 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040a18 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00040a1c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040a20 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040a24 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040a28 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040a2c ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x00040a30 ADD
        S.R25 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00040a34 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040a38 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040a3c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040a40 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040a44 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040a48 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040a4c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040a50 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040a54 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040a58 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040a5c AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040a60 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040a64 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R19)
        -- 0x00040a68 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x00040a6c OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R27), 0xFFFFFFFF)
        -- 0x00040a70 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040a74 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040a78 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040a7c SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040a80 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040a84 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040a88 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x00040a8c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040a90 ADD
        S.R27 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x00040a94 ADD
        S.R27 = BitAnd((S.R27 + S.R19), 0xFFFFFFFF)
        -- 0x00040a98 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R21)
        -- 0x00040a9c AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040aa0 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x00040aa4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R19), 0xFFFFFFFF)
        -- 0x00040aa8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040aac XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x00040ab0 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040ab4 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040ab8 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x00040abc ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040ac0 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040ac4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x00040ac8 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040acc ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x00040ad0 ADD
        S.R25 = BitAnd((S.R5 + S.R9), 0xFFFFFFFF)
        -- 0x00040ad4 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040ad8 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x00040adc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040ae0 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040ae4 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x00040ae8 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040aec SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040af0 ADD
        S.R20 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x00040af4 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040af8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040afc AND
        S.R27 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040b00 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040b04 AND
        S.R21 = EsoDoom.BitAnd(S.R21, S.R18)
        -- 0x00040b08 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040b0c OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R27), 0xFFFFFFFF)
        -- 0x00040b10 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040b14 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040b18 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040b1c SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040b20 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040b24 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040b28 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040b2c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040b30 ADD
        S.R27 = BitAnd((S.R31 + S.R9), 0xFFFFFFFF)
        -- 0x00040b34 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040b38 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R20)
        -- 0x00040b3c AND
        S.R18 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040b40 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040b44 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00040b48 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040b4c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040b50 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040b54 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040b58 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040b5c ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040b60 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040b64 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040b68 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040b6c ADD
        S.R29 = BitAnd((S.R29 + S.R25), 0xFFFFFFFF)
        -- 0x00040b70 ADD
        S.R25 = BitAnd((S.R29 + S.R9), 0xFFFFFFFF)
        -- 0x00040b74 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040b78 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040b7c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040b80 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040b84 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040b88 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040b8c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040b90 ADD
        S.R19 = BitAnd((S.R19 + S.R20), 0xFFFFFFFF)
        -- 0x00040b94 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040b98 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040b9c AND
        S.R27 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040ba0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R10), 0xFFFFFFFF)
        -- 0x00040ba4 AND
        S.R20 = EsoDoom.BitAnd(S.R20, S.R22)
        -- 0x00040ba8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00040bac OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x00040bb0 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040bb4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00040bb8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040bbc SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040bc0 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040bc4 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040bc8 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x00040bcc OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040bd0 ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040bd4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040bd8 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040bdc AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040be0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040be4 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040be8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040bec XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x00040bf0 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040bf4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040bf8 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040bfc ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040c00 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040c04 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040c08 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040c0c ADD
        S.R16 = BitAnd((S.R16 + S.R25), 0xFFFFFFFF)
        -- 0x00040c10 ADD
        S.R25 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040c14 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040c18 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040c1c SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040c20 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040c24 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040c28 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040c2c SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c30 ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040c34 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040c38 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x00040c3c AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040c40 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040c44 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040c48 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040c4c OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x00040c50 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040c54 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040c58 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040c5c SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040c60 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c64 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040c68 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x00040c6c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040c70 ADD
        S.R27 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040c74 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040c78 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x00040c7c AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040c80 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00040c84 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040c88 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040c8c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00040c90 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040c94 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040c98 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040c9c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040ca0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040ca4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x00040ca8 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00040cac ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00040cb0 ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x00040cb4 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040cb8 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040cbc SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040cc0 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040cc4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040cc8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040ccc SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040cd0 ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x00040cd4 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040cd8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00040cdc AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040ce0 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00040ce4 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x00040ce8 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040cec OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x00040cf0 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040cf4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040cf8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040cfc SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040d00 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d04 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040d08 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x00040d0c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040d10 ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040d14 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040d18 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x00040d1c AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040d20 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040d24 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040d28 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040d2c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x00040d30 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040d34 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040d38 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x00040d3c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040d40 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040d44 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040d48 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00040d4c ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x00040d50 ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040d54 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d58 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040d5c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040d60 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040d64 ADD
        S.R22 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d68 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040d6c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d70 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040d74 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040d78 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040d7c AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040d80 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x00040d84 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040d88 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00040d8c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R27), 0xFFFFFFFF)
        -- 0x00040d90 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040d94 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00040d98 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040d9c SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00040da0 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040da4 ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x00040da8 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040dac OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040db0 ADD
        S.R9 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040db4 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040db8 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R21)
        -- 0x00040dbc AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040dc0 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R19), 0xFFFFFFFF)
        -- 0x00040dc4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x00040dc8 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040dcc SLLI
        S.R19 = BitAnd((S.R25 * 32), 0xFFFFFFFF)
        -- 0x00040dd0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x00040dd4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R25, 27), 0xFFFFFFFF)
        -- 0x00040dd8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00040ddc ADD
        S.R22 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x00040de0 ADD
        S.R22 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040de4 LUI
        S.R19 = 0xca62c000
        -- 0x00040de8 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040dec SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040df0 ADDI
        S.R19 = BitAnd((S.R19 + (470)), 0xFFFFFFFF)
        -- 0x00040df4 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040df8 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x00040dfc SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040e00 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e04 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040e08 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040e0c ADD
        S.R10 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00040e10 ADD
        S.R21 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040e14 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R18, S.R20), 0xFFFFFFFF)
        -- 0x00040e18 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R25), 0xFFFFFFFF)
        -- 0x00040e1c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040e20 ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040e24 SLLI
        S.R8 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040e28 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040e2c XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00040e30 ADD
        S.R21 = BitAnd((S.R21 + S.R8), 0xFFFFFFFF)
        -- 0x00040e34 ADD
        S.R21 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x00040e38 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x00040e3c SLLI
        S.R9 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x00040e40 ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040e44 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R25, 2), 0xFFFFFFFF)
        -- 0x00040e48 SLLI
        S.R25 = BitAnd((S.R25 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e4c ADD
        S.R25 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x00040e50 ADD
        S.R8 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040e54 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040e58 XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x00040e5c XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040e60 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x00040e64 ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x00040e68 SLLI
        S.R7 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040e6c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R16), 0xFFFFFFFF)
        -- 0x00040e70 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040e74 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R11), 0xFFFFFFFF)
        -- 0x00040e78 ADD
        S.R8 = BitAnd((S.R8 + S.R7), 0xFFFFFFFF)
        -- 0x00040e7c ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040e80 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R27, 31), 0xFFFFFFFF)
        -- 0x00040e84 SLLI
        S.R18 = BitAnd((S.R27 * 2), 0xFFFFFFFF)
        -- 0x00040e88 ADD
        S.R18 = BitAnd((S.R18 + S.R7), 0xFFFFFFFF)
        -- 0x00040e8c SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040e90 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e94 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x00040e98 ADD
        S.R7 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040e9c ADD
        S.R20 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040ea0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040ea4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R21), 0xFFFFFFFF)
        -- 0x00040ea8 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040eac SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00040eb0 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00040eb4 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040eb8 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00040ebc ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040ec0 ADD
        S.R20 = BitAnd((S.R20 + S.R7), 0xFFFFFFFF)
        -- 0x00040ec4 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040ec8 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040ecc ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x00040ed0 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040ed4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ed8 ADD
        S.R21 = BitAnd((S.R21 + S.R7), 0xFFFFFFFF)
        -- 0x00040edc ADD
        S.R7 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00040ee0 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040ee4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040ee8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x00040eec XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00040ef0 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x00040ef4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R9), 0xFFFFFFFF)
        -- 0x00040ef8 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x00040efc SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040f00 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040f04 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040f08 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040f0c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040f10 ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040f14 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00040f18 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f1c ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040f20 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040f24 ADD
        S.R27 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x00040f28 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00040f2c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040f30 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040f34 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040f38 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040f3c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R18), 0xFFFFFFFF)
        -- 0x00040f40 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f44 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00040f48 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00040f4c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040f50 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040f54 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040f58 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x00040f5c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040f60 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f64 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040f68 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040f6c ADD
        S.R27 = BitAnd((S.R12 + S.R19), 0xFFFFFFFF)
        -- 0x00040f70 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x00040f74 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x00040f78 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040f7c XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x00040f80 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x00040f84 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R10), 0xFFFFFFFF)
        -- 0x00040f88 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f8c SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040f90 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040f94 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040f98 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x00040f9c SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040fa0 ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00040fa4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040fa8 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00040fac ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040fb0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040fb4 ADD
        S.R27 = BitAnd((S.R5 + S.R19), 0xFFFFFFFF)
        -- 0x00040fb8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00040fbc XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040fc0 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040fc4 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040fc8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040fcc XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040fd0 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040fd4 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040fd8 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040fdc ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040fe0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040fe4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040fe8 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040fec SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040ff0 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ff4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040ff8 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00040ffc ADD
        S.R27 = BitAnd((S.R31 + S.R19), 0xFFFFFFFF)
        -- 0x00041000 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00041004 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00041008 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004100c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00041010 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00041014 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00041018 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004101c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00041020 SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00041024 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00041028 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x0004102c SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00041030 ADD
        S.R29 = BitAnd((S.R29 + S.R27), 0xFFFFFFFF)
        -- 0x00041034 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00041038 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x0004103c ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00041040 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00041044 ADD
        S.R27 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00041048 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x0004104c XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00041050 ADD
        S.R27 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00041054 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R9), 0xFFFFFFFF)
        -- 0x00041058 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x0004105c XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00041060 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041064 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00041068 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x0004106c ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041070 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00041074 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00041078 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x0004107c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00041080 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00041084 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041088 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x0004108c ADD
        S.R27 = BitAnd((S.R6 + S.R19), 0xFFFFFFFF)
        -- 0x00041090 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041094 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00041098 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x0004109c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R18), 0xFFFFFFFF)
        -- 0x000410a0 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x000410a4 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x000410a8 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410ac SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x000410b0 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x000410b4 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000410b8 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x000410bc SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x000410c0 ADD
        S.R16 = BitAnd((S.R16 + S.R27), 0xFFFFFFFF)
        -- 0x000410c4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x000410c8 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x000410cc ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x000410d0 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x000410d4 ADD
        S.R27 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000410d8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x000410dc XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x000410e0 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x000410e4 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x000410e8 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x000410ec XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x000410f0 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410f4 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000410f8 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000410fc ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00041100 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00041104 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00041108 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x0004110c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00041110 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041114 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041118 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x0004111c ADD
        S.R27 = BitAnd((S.R13 + S.R19), 0xFFFFFFFF)
        -- 0x00041120 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00041124 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00041128 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x0004112c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00041130 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00041134 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00041138 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x0004113c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00041140 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00041144 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041148 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x0004114c SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00041150 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00041154 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00041158 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x0004115c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00041160 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00041164 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00041168 ADD
        S.R27 = BitAnd((S.R30 + S.R19), 0xFFFFFFFF)
        -- 0x0004116c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00041170 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00041174 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00041178 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x0004117c ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00041180 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00041184 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00041188 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x0004118c SLLI
        S.R5 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00041190 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041194 ADD
        S.R5 = BitAnd((S.R20 + S.R5), 0xFFFFFFFF)
        -- 0x00041198 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x0004119c SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000411a0 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x000411a4 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000411a8 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x000411ac ADD
        S.R21 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x000411b0 ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x000411b4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000411b8 ADD
        S.R25 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x000411bc XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x000411c0 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x000411c4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R9), 0xFFFFFFFF)
        -- 0x000411c8 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000411cc SLLI
        S.R27 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x000411d0 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000411d4 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x000411d8 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000411dc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x000411e0 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x000411e4 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000411e8 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x000411ec ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x000411f0 ADD
        S.R17 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000411f4 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x000411f8 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x000411fc XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00041200 ADD
        S.R20 = BitAnd((S.R17 + S.R19), 0xFFFFFFFF)
        -- 0x00041204 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041208 ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x0004120c SLLI
        S.R25 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00041210 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00041214 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x00041218 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R18), 0xFFFFFFFF)
        -- 0x0004121c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x00041220 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00041224 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00041228 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x0004122c ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00041230 ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00041234 ADD
        S.R31 = BitAnd((S.R31 + S.R20), 0xFFFFFFFF)
        -- 0x00041238 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x0004123c ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00041240 ADD
        S.R30 = BitAnd((S.R30 + S.R31), 0xFFFFFFFF)
        -- 0x00041244 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00041248 ADD
        S.R31 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x0004124c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R8, S.R5), 0xFFFFFFFF)
        -- 0x00041250 ADD
        S.R31 = BitAnd((S.R31 + S.R21), 0xFFFFFFFF)
        -- 0x00041254 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00041258 SLLI
        S.R21 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x0004125c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00041260 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x00041264 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R7), 0xFFFFFFFF)
        -- 0x00041268 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x0004126c SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00041270 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041274 ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00041278 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R6), 0xFFFFFFFF)
        -- 0x0004127c ADD
        S.R29 = BitAnd((S.R29 + S.R31), 0xFFFFFFFF)
        -- 0x00041280 ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x00041284 ADD
        S.R28 = BitAnd((S.R28 + S.R21), 0xFFFFFFFF)
        -- 0x00041288 ADD
        S.R28 = BitAnd((S.R28 + S.R29), 0xFFFFFFFF)
        -- 0x0004128c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00041290 ADD
        S.R20 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00041294 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x00041298 ADD
        S.R20 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x0004129c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000412a0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x000412a4 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000412a8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R30), 0xFFFFFFFF)
        -- 0x000412ac SLLI
        S.R18 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x000412b0 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x000412b4 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000412b8 SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x000412bc ADD
        S.R30 = BitAnd((S.R30 + S.R8), 0xFFFFFFFF)
        -- 0x000412c0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x000412c4 ADD
        S.R6 = BitAnd((S.R6 + S.R20), 0xFFFFFFFF)
        -- 0x000412c8 ADD
        S.R29 = BitAnd((S.R29 + S.R18), 0xFFFFFFFF)
        -- 0x000412cc ADD
        S.R16 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000412d0 ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000412d4 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x000412d8 ADD
        S.R11 = BitAnd((S.R29 + S.R6), 0xFFFFFFFF)
        -- 0x000412dc XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R7, S.R30), 0xFFFFFFFF)
        -- 0x000412e0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x000412e4 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x000412e8 ADD
        S.R16 = BitAnd((S.R16 + S.R5), 0xFFFFFFFF)
        -- 0x000412ec XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R28), 0xFFFFFFFF)
        -- 0x000412f0 SLLI
        S.R5 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x000412f4 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x000412f8 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x000412fc SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00041300 SLLI
        S.R12 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x00041304 ADD
        S.R12 = BitAnd((S.R12 + S.R31), 0xFFFFFFFF)
        -- 0x00041308 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x0004130c ADD
        S.R16 = BitAnd((S.R16 + S.R29), 0xFFFFFFFF)
        -- 0x00041310 ADD
        S.R13 = BitAnd((S.R6 + S.R5), 0xFFFFFFFF)
        -- 0x00041314 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041318 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x0004131c ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00041320 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R30, S.R12), 0xFFFFFFFF)
        -- 0x00041324 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x00041328 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x0004132c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00041330 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x00041334 SLLI
        S.R28 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00041338 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x0004133c SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x00041340 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00041344 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041348 ADD
        S.R11 = BitAnd((S.R11 + S.R6), 0xFFFFFFFF)
        -- 0x0004134c ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x00041350 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00041354 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041358 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x0004135c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x00041360 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00041364 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00041368 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x0004136c ADD
        S.R24 = BitAnd((S.R24 + S.R19), 0xFFFFFFFF)
        -- 0x00041370 ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00041374 LW
        S.R13 = S.mem[(S.R23 + (16))] or 0
        -- 0x00041378 ADD
        S.R15 = BitAnd((S.R15 + S.R24), 0xFFFFFFFF)
        -- 0x0004137c ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x00041380 ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x00041384 ADD
        S.R16 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x00041388 LW
        S.R13 = S.mem[(S.R23 + (4))] or 0
        -- 0x0004138c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x00041390 SLLI
        S.R6 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x00041394 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00041398 LW
        S.R14 = S.mem[(S.R23 + (12))] or 0
        -- 0x0004139c LW
        S.R8 = S.mem[(S.R2 + (108))] or 0
        -- 0x000413a0 ADD
        S.R17 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x000413a4 ADD
        S.R12 = BitAnd((S.R10 + S.R26), 0xFFFFFFFF)
        -- 0x000413a8 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000413ac ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x000413b0 SW
        S.mem[(S.R23 + (16))] = S.R16
        -- 0x000413b4 SW
        S.mem[(S.R23 + (4))] = S.R13
        -- 0x000413b8 SW
        S.mem[(S.R23 + (12))] = S.R14
        -- 0x000413bc SW
        S.mem[(S.R23 + (0))] = S.R15
        -- 0x000413c0 SW
        S.mem[(S.R23 + (8))] = S.R12
        -- 0x000413c4 LW
        S.R9 = S.mem[(S.R2 + (104))] or 0
        -- 0x000413c8 LW
        S.R18 = S.mem[(S.R2 + (100))] or 0
        -- 0x000413cc LW
        S.R19 = S.mem[(S.R2 + (96))] or 0
        -- 0x000413d0 LW
        S.R20 = S.mem[(S.R2 + (92))] or 0
        -- 0x000413d4 LW
        S.R21 = S.mem[(S.R2 + (88))] or 0
        -- 0x000413d8 LW
        S.R22 = S.mem[(S.R2 + (84))] or 0
        -- 0x000413dc LW
        S.R23 = S.mem[(S.R2 + (80))] or 0
        -- 0x000413e0 LW
        S.R24 = S.mem[(S.R2 + (76))] or 0
        -- 0x000413e4 LW
        S.R25 = S.mem[(S.R2 + (72))] or 0
        -- 0x000413e8 LW
        S.R26 = S.mem[(S.R2 + (68))] or 0
        -- 0x000413ec LW
        S.R27 = S.mem[(S.R2 + (64))] or 0
        -- 0x000413f0 ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x000413f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x40010] = 1274

