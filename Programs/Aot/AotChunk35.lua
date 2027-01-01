-- Split AOT blocks for ESO Lua source size limits.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}
local BitAnd = BitAnd

EsoDoom.AotBlocks[0x40500] = function(S)
        -- 0x00040500 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040504 ADD
        S.R30 = BitAnd((S.R30 + S.R29), 0xFFFFFFFF)
        -- 0x00040508 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x0004050c SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040510 ADD
        S.R5 = BitAnd((S.R5 + S.R29), 0xFFFFFFFF)
        -- 0x00040514 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040518 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x0004051c ADD
        S.R18 = BitAnd((S.R18 + S.R29), 0xFFFFFFFF)
        -- 0x00040520 ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00040524 ADD
        S.R29 = BitAnd((S.R5 + S.R9), 0xFFFFFFFF)
        -- 0x00040528 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R21, S.R18), 0xFFFFFFFF)
        -- 0x0004052c ADD
        S.R19 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00040530 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040534 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R22), 0xFFFFFFFF)
        -- 0x00040538 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x0004053c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040540 ADD
        S.R27 = BitAnd((S.R27 + S.R19), 0xFFFFFFFF)
        -- 0x00040544 SLLI
        S.R6 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x00040548 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x0004054c ADD
        S.R19 = BitAnd((S.R19 + S.R6), 0xFFFFFFFF)
        -- 0x00040550 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040554 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040558 ADD
        S.R31 = BitAnd((S.R31 + S.R6), 0xFFFFFFFF)
        -- 0x0004055c SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040560 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040564 ADD
        S.R22 = BitAnd((S.R22 + S.R6), 0xFFFFFFFF)
        -- 0x00040568 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x0004056c ADD
        S.R6 = BitAnd((S.R31 + S.R9), 0xFFFFFFFF)
        -- 0x00040570 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040574 ADD
        S.R21 = BitAnd((S.R6 + S.R21), 0xFFFFFFFF)
        -- 0x00040578 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x0004057c XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R30), 0xFFFFFFFF)
        -- 0x00040580 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040584 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R16, S.R20), 0xFFFFFFFF)
        -- 0x00040588 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x0004058c SLLI
        S.R16 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040590 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040594 ADD
        S.R21 = BitAnd((S.R21 + S.R16), 0xFFFFFFFF)
        -- 0x00040598 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x0004059c SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x000405a0 ADD
        S.R29 = BitAnd((S.R29 + S.R16), 0xFFFFFFFF)
        -- 0x000405a4 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x000405a8 SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x000405ac ADD
        S.R30 = BitAnd((S.R30 + S.R16), 0xFFFFFFFF)
        -- 0x000405b0 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000405b4 ADD
        S.R16 = BitAnd((S.R29 + S.R9), 0xFFFFFFFF)
        -- 0x000405b8 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R22, S.R30), 0xFFFFFFFF)
        -- 0x000405bc ADD
        S.R18 = BitAnd((S.R16 + S.R18), 0xFFFFFFFF)
        -- 0x000405c0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R10), 0xFFFFFFFF)
        -- 0x000405c4 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R19), 0xFFFFFFFF)
        -- 0x000405c8 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x000405cc XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x000405d0 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x000405d4 SLLI
        S.R13 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x000405d8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x000405dc ADD
        S.R18 = BitAnd((S.R18 + S.R13), 0xFFFFFFFF)
        -- 0x000405e0 SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x000405e4 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x000405e8 ADD
        S.R6 = BitAnd((S.R6 + S.R13), 0xFFFFFFFF)
        -- 0x000405ec SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x000405f0 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x000405f4 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x000405f8 ADD
        S.R19 = BitAnd((S.R19 + S.R13), 0xFFFFFFFF)
        -- 0x000405fc ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040600 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040604 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R30, S.R19), 0xFFFFFFFF)
        -- 0x00040608 XOR
        S.R22 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x0004060c XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x00040610 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040614 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x00040618 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x0004061c SLLI
        S.R20 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040620 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040624 ADD
        S.R20 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040628 ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x0004062c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040630 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040634 ADD
        S.R16 = BitAnd((S.R16 + S.R22), 0xFFFFFFFF)
        -- 0x00040638 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x0004063c SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040640 ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040644 ADD
        S.R22 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040648 ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x0004064c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R19, S.R21), 0xFFFFFFFF)
        -- 0x00040650 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R18), 0xFFFFFFFF)
        -- 0x00040654 ADD
        S.R30 = BitAnd((S.R30 + S.R22), 0xFFFFFFFF)
        -- 0x00040658 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x0004065c XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040660 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040664 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040668 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x0004066c ADD
        S.R22 = BitAnd((S.R22 + S.R30), 0xFFFFFFFF)
        -- 0x00040670 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040674 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040678 ADD
        S.R13 = BitAnd((S.R13 + S.R30), 0xFFFFFFFF)
        -- 0x0004067c SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040680 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040684 ADD
        S.R18 = BitAnd((S.R18 + S.R30), 0xFFFFFFFF)
        -- 0x00040688 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R17), 0xFFFFFFFF)
        -- 0x0004068c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R28, S.R15), 0xFFFFFFFF)
        -- 0x00040690 ADD
        S.R9 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040694 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R21, S.R18), 0xFFFFFFFF)
        -- 0x00040698 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R20), 0xFFFFFFFF)
        -- 0x0004069c ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x000406a0 ADD
        S.R9 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x000406a4 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000406a8 SLLI
        S.R28 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000406ac XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x000406b0 ADD
        S.R19 = BitAnd((S.R19 + S.R28), 0xFFFFFFFF)
        -- 0x000406b4 ADD
        S.R19 = BitAnd((S.R19 + S.R9), 0xFFFFFFFF)
        -- 0x000406b8 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x000406bc SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x000406c0 ADD
        S.R30 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x000406c4 LUI
        S.R9 = 0x8f1bc000
        -- 0x000406c8 ADDI
        S.R9 = BitAnd((S.R9 + (-804)), 0xFFFFFFFF)
        -- 0x000406cc XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R25, S.R11), 0xFFFFFFFF)
        -- 0x000406d0 ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x000406d4 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x000406d8 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000406dc SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x000406e0 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000406e4 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000406e8 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x000406ec SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x000406f0 ADD
        S.R20 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x000406f4 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x000406f8 AND
        S.R27 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x000406fc XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00040700 AND
        S.R21 = EsoDoom.BitAnd(S.R21, S.R18)
        -- 0x00040704 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040708 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R27), 0xFFFFFFFF)
        -- 0x0004070c ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040710 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040714 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040718 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x0004071c SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040720 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040724 ADD
        S.R28 = BitAnd((S.R28 + S.R25), 0xFFFFFFFF)
        -- 0x00040728 ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x0004072c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040730 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040734 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R20)
        -- 0x00040738 AND
        S.R18 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x0004073c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040740 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00040744 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040748 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x0004074c SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040750 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040754 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x00040758 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x0004075c ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040760 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040764 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00040768 ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x0004076c ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040770 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040774 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040778 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x0004077c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040780 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040784 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040788 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x0004078c ADD
        S.R19 = BitAnd((S.R19 + S.R20), 0xFFFFFFFF)
        -- 0x00040790 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040794 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040798 AND
        S.R27 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x0004079c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x000407a0 AND
        S.R20 = EsoDoom.BitAnd(S.R20, S.R22)
        -- 0x000407a4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x000407a8 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x000407ac ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000407b0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000407b4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x000407b8 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000407bc SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000407c0 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x000407c4 ADD
        S.R11 = BitAnd((S.R11 + S.R25), 0xFFFFFFFF)
        -- 0x000407c8 ADD
        S.R27 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x000407cc OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x000407d0 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x000407d4 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x000407d8 AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x000407dc XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x000407e0 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x000407e4 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000407e8 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x000407ec SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x000407f0 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x000407f4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x000407f8 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x000407fc ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040800 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040804 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040808 ADD
        S.R14 = BitAnd((S.R14 + S.R25), 0xFFFFFFFF)
        -- 0x0004080c ADD
        S.R25 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040810 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040814 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040818 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x0004081c ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040820 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040824 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040828 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x0004082c ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040830 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040834 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x00040838 AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x0004083c XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040840 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040844 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R17), 0xFFFFFFFF)
        -- 0x00040848 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x0004084c ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040850 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040854 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040858 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x0004085c SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040860 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040864 ADD
        S.R10 = BitAnd((S.R10 + S.R25), 0xFFFFFFFF)
        -- 0x00040868 ADD
        S.R27 = BitAnd((S.R10 + S.R9), 0xFFFFFFFF)
        -- 0x0004086c OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040870 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040874 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x00040878 AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x0004087c XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040880 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040884 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040888 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R16), 0xFFFFFFFF)
        -- 0x0004088c SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040890 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040894 XOR
        S.R8 = BitAnd(EsoDoom.BitXor(S.R8, S.R11), 0xFFFFFFFF)
        -- 0x00040898 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x0004089c ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x000408a0 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 31), 0xFFFFFFFF)
        -- 0x000408a4 SLLI
        S.R8 = BitAnd((S.R8 * 2), 0xFFFFFFFF)
        -- 0x000408a8 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x000408ac ADD
        S.R25 = BitAnd((S.R8 + S.R9), 0xFFFFFFFF)
        -- 0x000408b0 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x000408b4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x000408b8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x000408bc ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x000408c0 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x000408c4 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x000408c8 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x000408cc ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x000408d0 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x000408d4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x000408d8 AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x000408dc XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R13), 0xFFFFFFFF)
        -- 0x000408e0 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x000408e4 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R14), 0xFFFFFFFF)
        -- 0x000408e8 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x000408ec ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x000408f0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x000408f4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R7, 31), 0xFFFFFFFF)
        -- 0x000408f8 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x000408fc SLLI
        S.R7 = BitAnd((S.R7 * 2), 0xFFFFFFFF)
        -- 0x00040900 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040904 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040908 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x0004090c ADD
        S.R27 = BitAnd((S.R7 + S.R9), 0xFFFFFFFF)
        -- 0x00040910 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040914 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x00040918 AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x0004091c XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040920 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040924 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040928 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x0004092c SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040930 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040934 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R10), 0xFFFFFFFF)
        -- 0x00040938 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x0004093c ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040940 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040944 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040948 ADD
        S.R15 = BitAnd((S.R15 + S.R25), 0xFFFFFFFF)
        -- 0x0004094c ADD
        S.R25 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00040950 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040954 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040958 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x0004095c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040960 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040964 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040968 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x0004096c ADD
        S.R21 = BitAnd((S.R21 + S.R22), 0xFFFFFFFF)
        -- 0x00040970 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040974 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040978 AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x0004097c XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040980 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R19)
        -- 0x00040984 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R8), 0xFFFFFFFF)
        -- 0x00040988 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R27), 0xFFFFFFFF)
        -- 0x0004098c ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040990 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040994 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040998 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x0004099c SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x000409a0 ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x000409a4 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x000409a8 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x000409ac ADD
        S.R27 = BitAnd((S.R12 + S.R9), 0xFFFFFFFF)
        -- 0x000409b0 ADD
        S.R27 = BitAnd((S.R27 + S.R19), 0xFFFFFFFF)
        -- 0x000409b4 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R21)
        -- 0x000409b8 AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x000409bc XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x000409c0 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R19), 0xFFFFFFFF)
        -- 0x000409c4 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000409c8 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x000409cc SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x000409d0 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x000409d4 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x000409d8 ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x000409dc ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x000409e0 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x000409e4 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x000409e8 ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x000409ec ADD
        S.R25 = BitAnd((S.R5 + S.R9), 0xFFFFFFFF)
        -- 0x000409f0 SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x000409f4 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x000409f8 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x000409fc ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040a00 ADD
        S.R25 = BitAnd((S.R25 + S.R21), 0xFFFFFFFF)
        -- 0x00040a04 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040a08 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040a0c ADD
        S.R20 = BitAnd((S.R20 + S.R21), 0xFFFFFFFF)
        -- 0x00040a10 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040a14 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040a18 AND
        S.R27 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040a1c XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040a20 AND
        S.R21 = EsoDoom.BitAnd(S.R21, S.R18)
        -- 0x00040a24 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040a28 OR
        S.R21 = BitAnd(EsoDoom.BitOr(S.R21, S.R27), 0xFFFFFFFF)
        -- 0x00040a2c ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040a30 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040a34 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040a38 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040a3c SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040a40 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040a44 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040a48 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040a4c ADD
        S.R27 = BitAnd((S.R31 + S.R9), 0xFFFFFFFF)
        -- 0x00040a50 ADD
        S.R27 = BitAnd((S.R27 + S.R18), 0xFFFFFFFF)
        -- 0x00040a54 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R20)
        -- 0x00040a58 AND
        S.R18 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040a5c XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040a60 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R18), 0xFFFFFFFF)
        -- 0x00040a64 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040a68 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040a6c SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040a70 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040a74 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040a78 ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040a7c ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040a80 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040a84 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040a88 ADD
        S.R29 = BitAnd((S.R29 + S.R25), 0xFFFFFFFF)
        -- 0x00040a8c ADD
        S.R25 = BitAnd((S.R29 + S.R9), 0xFFFFFFFF)
        -- 0x00040a90 SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040a94 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040a98 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040a9c ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040aa0 ADD
        S.R25 = BitAnd((S.R25 + S.R20), 0xFFFFFFFF)
        -- 0x00040aa4 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040aa8 SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040aac ADD
        S.R19 = BitAnd((S.R19 + S.R20), 0xFFFFFFFF)
        -- 0x00040ab0 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040ab4 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040ab8 AND
        S.R27 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040abc XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R10), 0xFFFFFFFF)
        -- 0x00040ac0 AND
        S.R20 = EsoDoom.BitAnd(S.R20, S.R22)
        -- 0x00040ac4 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00040ac8 OR
        S.R20 = BitAnd(EsoDoom.BitOr(S.R20, S.R27), 0xFFFFFFFF)
        -- 0x00040acc ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040ad0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00040ad4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040ad8 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040adc SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ae0 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040ae4 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x00040ae8 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040aec ADD
        S.R27 = BitAnd((S.R6 + S.R9), 0xFFFFFFFF)
        -- 0x00040af0 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040af4 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040af8 AND
        S.R22 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040afc XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040b00 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040b04 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040b08 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R8), 0xFFFFFFFF)
        -- 0x00040b0c SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040b10 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040b14 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040b18 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040b1c ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040b20 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040b24 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040b28 ADD
        S.R16 = BitAnd((S.R16 + S.R25), 0xFFFFFFFF)
        -- 0x00040b2c ADD
        S.R25 = BitAnd((S.R16 + S.R9), 0xFFFFFFFF)
        -- 0x00040b30 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040b34 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040b38 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040b3c ADD
        S.R19 = BitAnd((S.R19 + S.R27), 0xFFFFFFFF)
        -- 0x00040b40 ADD
        S.R25 = BitAnd((S.R25 + S.R19), 0xFFFFFFFF)
        -- 0x00040b44 SRLI
        S.R19 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040b48 SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040b4c ADD
        S.R18 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040b50 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040b54 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x00040b58 AND
        S.R27 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040b5c XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R7), 0xFFFFFFFF)
        -- 0x00040b60 AND
        S.R19 = EsoDoom.BitAnd(S.R19, S.R21)
        -- 0x00040b64 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00040b68 OR
        S.R19 = BitAnd(EsoDoom.BitOr(S.R19, S.R27), 0xFFFFFFFF)
        -- 0x00040b6c ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040b70 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00040b74 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040b78 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00040b7c SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040b80 ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040b84 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x00040b88 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R22, S.R20), 0xFFFFFFFF)
        -- 0x00040b8c ADD
        S.R27 = BitAnd((S.R13 + S.R9), 0xFFFFFFFF)
        -- 0x00040b90 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040b94 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R18)
        -- 0x00040b98 AND
        S.R21 = EsoDoom.BitAnd(S.R22, S.R20)
        -- 0x00040b9c XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00040ba0 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040ba4 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040ba8 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x00040bac SLLI
        S.R27 = BitAnd((S.R19 * 32), 0xFFFFFFFF)
        -- 0x00040bb0 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R19, 27), 0xFFFFFFFF)
        -- 0x00040bb4 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00040bb8 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040bbc ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040bc0 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x00040bc4 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00040bc8 ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00040bcc ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x00040bd0 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040bd4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040bd8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040bdc ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040be0 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040be4 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040be8 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040bec ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x00040bf0 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040bf4 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00040bf8 AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040bfc XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00040c00 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x00040c04 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040c08 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x00040c0c ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040c10 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040c14 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040c18 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040c1c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c20 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040c24 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x00040c28 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040c2c ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040c30 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040c34 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x00040c38 AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040c3c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040c40 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040c44 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040c48 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x00040c4c SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040c50 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040c54 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x00040c58 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040c5c ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040c60 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040c64 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00040c68 ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x00040c6c ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040c70 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040c74 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040c78 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040c7c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040c80 ADD
        S.R22 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040c84 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040c88 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c8c ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040c90 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040c94 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040c98 AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040c9c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x00040ca0 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040ca4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00040ca8 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R27), 0xFFFFFFFF)
        -- 0x00040cac ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040cb0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00040cb4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040cb8 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00040cbc SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040cc0 ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x00040cc4 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040cc8 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040ccc ADD
        S.R9 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040cd0 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040cd4 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R21)
        -- 0x00040cd8 AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040cdc OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R19), 0xFFFFFFFF)
        -- 0x00040ce0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x00040ce4 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040ce8 SLLI
        S.R19 = BitAnd((S.R25 * 32), 0xFFFFFFFF)
        -- 0x00040cec XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x00040cf0 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R25, 27), 0xFFFFFFFF)
        -- 0x00040cf4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00040cf8 ADD
        S.R22 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x00040cfc ADD
        S.R22 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040d00 LUI
        S.R19 = 0xca62c000
        -- 0x00040d04 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040d08 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040d0c ADDI
        S.R19 = BitAnd((S.R19 + (470)), 0xFFFFFFFF)
        -- 0x00040d10 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040d14 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x00040d18 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040d1c SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d20 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040d24 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040d28 ADD
        S.R10 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00040d2c ADD
        S.R21 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040d30 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R18, S.R20), 0xFFFFFFFF)
        -- 0x00040d34 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R25), 0xFFFFFFFF)
        -- 0x00040d38 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040d3c ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040d40 SLLI
        S.R8 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040d44 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040d48 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00040d4c ADD
        S.R21 = BitAnd((S.R21 + S.R8), 0xFFFFFFFF)
        -- 0x00040d50 ADD
        S.R21 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x00040d54 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x00040d58 SLLI
        S.R9 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x00040d5c ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040d60 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R25, 2), 0xFFFFFFFF)
        -- 0x00040d64 SLLI
        S.R25 = BitAnd((S.R25 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d68 ADD
        S.R25 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x00040d6c ADD
        S.R8 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040d70 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040d74 XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x00040d78 XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040d7c XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x00040d80 ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x00040d84 SLLI
        S.R7 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040d88 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R16), 0xFFFFFFFF)
        -- 0x00040d8c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040d90 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R11), 0xFFFFFFFF)
        -- 0x00040d94 ADD
        S.R8 = BitAnd((S.R8 + S.R7), 0xFFFFFFFF)
        -- 0x00040d98 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040d9c SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R27, 31), 0xFFFFFFFF)
        -- 0x00040da0 SLLI
        S.R18 = BitAnd((S.R27 * 2), 0xFFFFFFFF)
        -- 0x00040da4 ADD
        S.R18 = BitAnd((S.R18 + S.R7), 0xFFFFFFFF)
        -- 0x00040da8 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040dac SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040db0 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x00040db4 ADD
        S.R7 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040db8 ADD
        S.R20 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040dbc XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040dc0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R21), 0xFFFFFFFF)
        -- 0x00040dc4 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040dc8 SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00040dcc XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00040dd0 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040dd4 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00040dd8 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040ddc ADD
        S.R20 = BitAnd((S.R20 + S.R7), 0xFFFFFFFF)
        -- 0x00040de0 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040de4 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040de8 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x00040dec SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040df0 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040df4 ADD
        S.R21 = BitAnd((S.R21 + S.R7), 0xFFFFFFFF)
        -- 0x00040df8 ADD
        S.R7 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00040dfc ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040e00 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040e04 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x00040e08 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00040e0c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x00040e10 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R9), 0xFFFFFFFF)
        -- 0x00040e14 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x00040e18 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040e1c SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040e20 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040e24 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040e28 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040e2c ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040e30 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00040e34 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e38 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040e3c ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040e40 ADD
        S.R27 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x00040e44 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00040e48 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040e4c ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040e50 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040e54 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040e58 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R18), 0xFFFFFFFF)
        -- 0x00040e5c ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040e60 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00040e64 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00040e68 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040e6c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040e70 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040e74 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x00040e78 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040e7c SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e80 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040e84 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040e88 ADD
        S.R27 = BitAnd((S.R12 + S.R19), 0xFFFFFFFF)
        -- 0x00040e8c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x00040e90 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x00040e94 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040e98 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x00040e9c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x00040ea0 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R10), 0xFFFFFFFF)
        -- 0x00040ea4 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040ea8 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040eac SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040eb0 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040eb4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x00040eb8 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040ebc ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00040ec0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040ec4 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ec8 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040ecc ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040ed0 ADD
        S.R27 = BitAnd((S.R5 + S.R19), 0xFFFFFFFF)
        -- 0x00040ed4 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00040ed8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040edc ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040ee0 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040ee4 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040ee8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040eec ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040ef0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040ef4 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040ef8 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040efc SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040f00 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040f04 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040f08 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040f0c SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f10 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040f14 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00040f18 ADD
        S.R27 = BitAnd((S.R31 + S.R19), 0xFFFFFFFF)
        -- 0x00040f1c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00040f20 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040f24 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040f28 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040f2c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040f30 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040f34 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f38 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040f3c SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00040f40 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040f44 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040f48 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040f4c ADD
        S.R29 = BitAnd((S.R29 + S.R27), 0xFFFFFFFF)
        -- 0x00040f50 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040f54 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f58 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040f5c ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040f60 ADD
        S.R27 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00040f64 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x00040f68 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040f6c ADD
        S.R27 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00040f70 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R9), 0xFFFFFFFF)
        -- 0x00040f74 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x00040f78 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00040f7c ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f80 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040f84 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040f88 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040f8c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00040f90 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040f94 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x00040f98 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00040f9c SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00040fa0 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040fa4 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040fa8 ADD
        S.R27 = BitAnd((S.R6 + S.R19), 0xFFFFFFFF)
        -- 0x00040fac XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00040fb0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040fb4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040fb8 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R18), 0xFFFFFFFF)
        -- 0x00040fbc XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040fc0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040fc4 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040fc8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00040fcc SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00040fd0 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040fd4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040fd8 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040fdc ADD
        S.R16 = BitAnd((S.R16 + S.R27), 0xFFFFFFFF)
        -- 0x00040fe0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040fe4 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040fe8 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040fec ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040ff0 ADD
        S.R27 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x00040ff4 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x00040ff8 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x00040ffc ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00041000 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x00041004 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x00041008 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x0004100c ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041010 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00041014 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00041018 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x0004101c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00041020 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00041024 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x00041028 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x0004102c SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041030 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041034 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00041038 ADD
        S.R27 = BitAnd((S.R13 + S.R19), 0xFFFFFFFF)
        -- 0x0004103c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00041040 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00041044 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00041048 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x0004104c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00041050 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00041054 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041058 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x0004105c SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00041060 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041064 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x00041068 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x0004106c ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00041070 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00041074 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00041078 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x0004107c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00041080 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00041084 ADD
        S.R27 = BitAnd((S.R30 + S.R19), 0xFFFFFFFF)
        -- 0x00041088 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x0004108c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00041090 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00041094 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00041098 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004109c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x000410a0 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x000410a4 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x000410a8 SLLI
        S.R5 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x000410ac ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410b0 ADD
        S.R5 = BitAnd((S.R20 + S.R5), 0xFFFFFFFF)
        -- 0x000410b4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000410b8 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000410bc SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x000410c0 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000410c4 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x000410c8 ADD
        S.R21 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x000410cc ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x000410d0 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000410d4 ADD
        S.R25 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x000410d8 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x000410dc ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x000410e0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R9), 0xFFFFFFFF)
        -- 0x000410e4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000410e8 SLLI
        S.R27 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x000410ec ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000410f0 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x000410f4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000410f8 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x000410fc SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00041100 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00041104 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00041108 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x0004110c ADD
        S.R17 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x00041110 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041114 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00041118 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x0004111c ADD
        S.R20 = BitAnd((S.R17 + S.R19), 0xFFFFFFFF)
        -- 0x00041120 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041124 ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x00041128 SLLI
        S.R25 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x0004112c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00041130 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x00041134 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R18), 0xFFFFFFFF)
        -- 0x00041138 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x0004113c SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00041140 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00041144 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x00041148 ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x0004114c ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00041150 ADD
        S.R31 = BitAnd((S.R31 + S.R20), 0xFFFFFFFF)
        -- 0x00041154 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x00041158 ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x0004115c ADD
        S.R30 = BitAnd((S.R30 + S.R31), 0xFFFFFFFF)
        -- 0x00041160 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00041164 ADD
        S.R31 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x00041168 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R8, S.R5), 0xFFFFFFFF)
        -- 0x0004116c ADD
        S.R31 = BitAnd((S.R31 + S.R21), 0xFFFFFFFF)
        -- 0x00041170 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00041174 SLLI
        S.R21 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x00041178 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x0004117c XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x00041180 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R7), 0xFFFFFFFF)
        -- 0x00041184 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x00041188 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0004118c SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041190 ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00041194 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R6), 0xFFFFFFFF)
        -- 0x00041198 ADD
        S.R29 = BitAnd((S.R29 + S.R31), 0xFFFFFFFF)
        -- 0x0004119c ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x000411a0 ADD
        S.R28 = BitAnd((S.R28 + S.R21), 0xFFFFFFFF)
        -- 0x000411a4 ADD
        S.R28 = BitAnd((S.R28 + S.R29), 0xFFFFFFFF)
        -- 0x000411a8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x000411ac ADD
        S.R20 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x000411b0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x000411b4 ADD
        S.R20 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x000411b8 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000411bc SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x000411c0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000411c4 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R30), 0xFFFFFFFF)
        -- 0x000411c8 SLLI
        S.R18 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x000411cc SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x000411d0 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000411d4 SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x000411d8 ADD
        S.R30 = BitAnd((S.R30 + S.R8), 0xFFFFFFFF)
        -- 0x000411dc XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x000411e0 ADD
        S.R6 = BitAnd((S.R6 + S.R20), 0xFFFFFFFF)
        -- 0x000411e4 ADD
        S.R29 = BitAnd((S.R29 + S.R18), 0xFFFFFFFF)
        -- 0x000411e8 ADD
        S.R16 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000411ec ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000411f0 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x000411f4 ADD
        S.R11 = BitAnd((S.R29 + S.R6), 0xFFFFFFFF)
        -- 0x000411f8 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R7, S.R30), 0xFFFFFFFF)
        -- 0x000411fc XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00041200 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x00041204 ADD
        S.R16 = BitAnd((S.R16 + S.R5), 0xFFFFFFFF)
        -- 0x00041208 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R28), 0xFFFFFFFF)
        -- 0x0004120c SLLI
        S.R5 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x00041210 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00041214 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x00041218 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x0004121c SLLI
        S.R12 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x00041220 ADD
        S.R12 = BitAnd((S.R12 + S.R31), 0xFFFFFFFF)
        -- 0x00041224 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00041228 ADD
        S.R16 = BitAnd((S.R16 + S.R29), 0xFFFFFFFF)
        -- 0x0004122c ADD
        S.R13 = BitAnd((S.R6 + S.R5), 0xFFFFFFFF)
        -- 0x00041230 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041234 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x00041238 ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x0004123c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R30, S.R12), 0xFFFFFFFF)
        -- 0x00041240 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x00041244 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x00041248 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0004124c SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x00041250 SLLI
        S.R28 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00041254 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x00041258 SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x0004125c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00041260 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041264 ADD
        S.R11 = BitAnd((S.R11 + S.R6), 0xFFFFFFFF)
        -- 0x00041268 ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x0004126c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00041270 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041274 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x00041278 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x0004127c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00041280 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00041284 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x00041288 ADD
        S.R24 = BitAnd((S.R24 + S.R19), 0xFFFFFFFF)
        -- 0x0004128c ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00041290 LW
        S.R13 = S.mem[(S.R23 + (16))] or 0
        -- 0x00041294 ADD
        S.R15 = BitAnd((S.R15 + S.R24), 0xFFFFFFFF)
        -- 0x00041298 ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x0004129c ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000412a0 ADD
        S.R16 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x000412a4 LW
        S.R13 = S.mem[(S.R23 + (4))] or 0
        -- 0x000412a8 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x000412ac SLLI
        S.R6 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000412b0 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000412b4 LW
        S.R14 = S.mem[(S.R23 + (12))] or 0
        -- 0x000412b8 LW
        S.R8 = S.mem[(S.R2 + (108))] or 0
        -- 0x000412bc ADD
        S.R17 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x000412c0 ADD
        S.R12 = BitAnd((S.R10 + S.R26), 0xFFFFFFFF)
        -- 0x000412c4 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000412c8 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x000412cc SW
        S.mem[(S.R23 + (16))] = S.R16
        -- 0x000412d0 SW
        S.mem[(S.R23 + (4))] = S.R13
        -- 0x000412d4 SW
        S.mem[(S.R23 + (12))] = S.R14
        -- 0x000412d8 SW
        S.mem[(S.R23 + (0))] = S.R15
        -- 0x000412dc SW
        S.mem[(S.R23 + (8))] = S.R12
        -- 0x000412e0 LW
        S.R9 = S.mem[(S.R2 + (104))] or 0
        -- 0x000412e4 LW
        S.R18 = S.mem[(S.R2 + (100))] or 0
        -- 0x000412e8 LW
        S.R19 = S.mem[(S.R2 + (96))] or 0
        -- 0x000412ec LW
        S.R20 = S.mem[(S.R2 + (92))] or 0
        -- 0x000412f0 LW
        S.R21 = S.mem[(S.R2 + (88))] or 0
        -- 0x000412f4 LW
        S.R22 = S.mem[(S.R2 + (84))] or 0
        -- 0x000412f8 LW
        S.R23 = S.mem[(S.R2 + (80))] or 0
        -- 0x000412fc LW
        S.R24 = S.mem[(S.R2 + (76))] or 0
        -- 0x00041300 LW
        S.R25 = S.mem[(S.R2 + (72))] or 0
        -- 0x00041304 LW
        S.R26 = S.mem[(S.R2 + (68))] or 0
        -- 0x00041308 LW
        S.R27 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004130c ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x00041310 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x40500] = 901

EsoDoom.AotBlocks[0x40bbc] = function(S)
        -- 0x00040bbc ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040bc0 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x00040bc4 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x00040bc8 ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x00040bcc ADD
        S.R25 = BitAnd((S.R30 + S.R9), 0xFFFFFFFF)
        -- 0x00040bd0 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040bd4 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040bd8 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040bdc ADD
        S.R18 = BitAnd((S.R18 + S.R27), 0xFFFFFFFF)
        -- 0x00040be0 ADD
        S.R25 = BitAnd((S.R25 + S.R18), 0xFFFFFFFF)
        -- 0x00040be4 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040be8 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040bec ADD
        S.R22 = BitAnd((S.R22 + S.R18), 0xFFFFFFFF)
        -- 0x00040bf0 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R19, S.R22), 0xFFFFFFFF)
        -- 0x00040bf4 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00040bf8 AND
        S.R27 = EsoDoom.BitAnd(S.R19, S.R22)
        -- 0x00040bfc XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00040c00 AND
        S.R18 = EsoDoom.BitAnd(S.R18, S.R20)
        -- 0x00040c04 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00040c08 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R27), 0xFFFFFFFF)
        -- 0x00040c0c ADD
        S.R18 = BitAnd((S.R18 + S.R25), 0xFFFFFFFF)
        -- 0x00040c10 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x00040c14 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R19, 2), 0xFFFFFFFF)
        -- 0x00040c18 SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x00040c1c SLLI
        S.R19 = BitAnd((S.R19 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c20 ADD
        S.R19 = BitAnd((S.R19 + S.R25), 0xFFFFFFFF)
        -- 0x00040c24 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x00040c28 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R21, S.R19), 0xFFFFFFFF)
        -- 0x00040c2c ADD
        S.R27 = BitAnd((S.R28 + S.R9), 0xFFFFFFFF)
        -- 0x00040c30 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040c34 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R22)
        -- 0x00040c38 AND
        S.R20 = EsoDoom.BitAnd(S.R21, S.R19)
        -- 0x00040c3c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00040c40 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040c44 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040c48 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x00040c4c SLLI
        S.R27 = BitAnd((S.R18 * 32), 0xFFFFFFFF)
        -- 0x00040c50 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R18, 27), 0xFFFFFFFF)
        -- 0x00040c54 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x00040c58 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040c5c ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040c60 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00040c64 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00040c68 ADD
        S.R17 = BitAnd((S.R17 + S.R25), 0xFFFFFFFF)
        -- 0x00040c6c ADD
        S.R25 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00040c70 ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040c74 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040c78 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040c7c ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040c80 ADD
        S.R22 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040c84 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040c88 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040c8c ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040c90 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R18, S.R21), 0xFFFFFFFF)
        -- 0x00040c94 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00040c98 AND
        S.R27 = EsoDoom.BitAnd(S.R18, S.R21)
        -- 0x00040c9c XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x00040ca0 AND
        S.R25 = EsoDoom.BitAnd(S.R25, S.R19)
        -- 0x00040ca4 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x00040ca8 OR
        S.R25 = BitAnd(EsoDoom.BitOr(S.R25, S.R27), 0xFFFFFFFF)
        -- 0x00040cac ADD
        S.R25 = BitAnd((S.R25 + S.R22), 0xFFFFFFFF)
        -- 0x00040cb0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00040cb4 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R18, 2), 0xFFFFFFFF)
        -- 0x00040cb8 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00040cbc SLLI
        S.R18 = BitAnd((S.R18 * 1073741824), 0xFFFFFFFF)
        -- 0x00040cc0 ADD
        S.R11 = BitAnd((S.R11 + S.R27), 0xFFFFFFFF)
        -- 0x00040cc4 ADD
        S.R18 = BitAnd((S.R18 + S.R22), 0xFFFFFFFF)
        -- 0x00040cc8 OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R20, S.R18), 0xFFFFFFFF)
        -- 0x00040ccc ADD
        S.R9 = BitAnd((S.R11 + S.R9), 0xFFFFFFFF)
        -- 0x00040cd0 ADD
        S.R9 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040cd4 AND
        S.R22 = EsoDoom.BitAnd(S.R22, S.R21)
        -- 0x00040cd8 AND
        S.R19 = EsoDoom.BitAnd(S.R20, S.R18)
        -- 0x00040cdc OR
        S.R22 = BitAnd(EsoDoom.BitOr(S.R22, S.R19), 0xFFFFFFFF)
        -- 0x00040ce0 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R8), 0xFFFFFFFF)
        -- 0x00040ce4 ADD
        S.R9 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040ce8 SLLI
        S.R19 = BitAnd((S.R25 * 32), 0xFFFFFFFF)
        -- 0x00040cec XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x00040cf0 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R25, 27), 0xFFFFFFFF)
        -- 0x00040cf4 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00040cf8 ADD
        S.R22 = BitAnd((S.R22 + S.R19), 0xFFFFFFFF)
        -- 0x00040cfc ADD
        S.R22 = BitAnd((S.R22 + S.R9), 0xFFFFFFFF)
        -- 0x00040d00 LUI
        S.R19 = 0xca62c000
        -- 0x00040d04 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00040d08 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00040d0c ADDI
        S.R19 = BitAnd((S.R19 + (470)), 0xFFFFFFFF)
        -- 0x00040d10 ADD
        S.R14 = BitAnd((S.R14 + S.R9), 0xFFFFFFFF)
        -- 0x00040d14 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R7), 0xFFFFFFFF)
        -- 0x00040d18 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040d1c SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d20 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040d24 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R10, S.R6), 0xFFFFFFFF)
        -- 0x00040d28 ADD
        S.R10 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x00040d2c ADD
        S.R21 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040d30 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R18, S.R20), 0xFFFFFFFF)
        -- 0x00040d34 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R25), 0xFFFFFFFF)
        -- 0x00040d38 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R8, S.R15), 0xFFFFFFFF)
        -- 0x00040d3c ADD
        S.R10 = BitAnd((S.R10 + S.R21), 0xFFFFFFFF)
        -- 0x00040d40 SLLI
        S.R8 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040d44 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040d48 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x00040d4c ADD
        S.R21 = BitAnd((S.R21 + S.R8), 0xFFFFFFFF)
        -- 0x00040d50 ADD
        S.R21 = BitAnd((S.R21 + S.R10), 0xFFFFFFFF)
        -- 0x00040d54 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x00040d58 SLLI
        S.R9 = BitAnd((S.R9 * 2), 0xFFFFFFFF)
        -- 0x00040d5c ADD
        S.R9 = BitAnd((S.R9 + S.R10), 0xFFFFFFFF)
        -- 0x00040d60 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R25, 2), 0xFFFFFFFF)
        -- 0x00040d64 SLLI
        S.R25 = BitAnd((S.R25 * 1073741824), 0xFFFFFFFF)
        -- 0x00040d68 ADD
        S.R25 = BitAnd((S.R25 + S.R10), 0xFFFFFFFF)
        -- 0x00040d6c ADD
        S.R8 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00040d70 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040d74 XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R20, S.R25), 0xFFFFFFFF)
        -- 0x00040d78 XOR
        S.R18 = BitAnd(EsoDoom.BitXor(S.R18, S.R22), 0xFFFFFFFF)
        -- 0x00040d7c XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R7, S.R12), 0xFFFFFFFF)
        -- 0x00040d80 ADD
        S.R18 = BitAnd((S.R18 + S.R8), 0xFFFFFFFF)
        -- 0x00040d84 SLLI
        S.R7 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040d88 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R16), 0xFFFFFFFF)
        -- 0x00040d8c SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040d90 XOR
        S.R27 = BitAnd(EsoDoom.BitXor(S.R27, S.R11), 0xFFFFFFFF)
        -- 0x00040d94 ADD
        S.R8 = BitAnd((S.R8 + S.R7), 0xFFFFFFFF)
        -- 0x00040d98 ADD
        S.R8 = BitAnd((S.R8 + S.R18), 0xFFFFFFFF)
        -- 0x00040d9c SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R27, 31), 0xFFFFFFFF)
        -- 0x00040da0 SLLI
        S.R18 = BitAnd((S.R27 * 2), 0xFFFFFFFF)
        -- 0x00040da4 ADD
        S.R18 = BitAnd((S.R18 + S.R7), 0xFFFFFFFF)
        -- 0x00040da8 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040dac SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040db0 ADD
        S.R22 = BitAnd((S.R22 + S.R7), 0xFFFFFFFF)
        -- 0x00040db4 ADD
        S.R7 = BitAnd((S.R18 + S.R19), 0xFFFFFFFF)
        -- 0x00040db8 ADD
        S.R20 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040dbc XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040dc0 XOR
        S.R7 = BitAnd(EsoDoom.BitXor(S.R7, S.R21), 0xFFFFFFFF)
        -- 0x00040dc4 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00040dc8 SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00040dcc XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00040dd0 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040dd4 XOR
        S.R10 = BitAnd(EsoDoom.BitXor(S.R10, S.R14), 0xFFFFFFFF)
        -- 0x00040dd8 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040ddc ADD
        S.R20 = BitAnd((S.R20 + S.R7), 0xFFFFFFFF)
        -- 0x00040de0 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00040de4 SLLI
        S.R10 = BitAnd((S.R10 * 2), 0xFFFFFFFF)
        -- 0x00040de8 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x00040dec SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040df0 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040df4 ADD
        S.R21 = BitAnd((S.R21 + S.R7), 0xFFFFFFFF)
        -- 0x00040df8 ADD
        S.R7 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x00040dfc ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040e00 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R5), 0xFFFFFFFF)
        -- 0x00040e04 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x00040e08 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00040e0c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x00040e10 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R9), 0xFFFFFFFF)
        -- 0x00040e14 ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x00040e18 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040e1c SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040e20 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040e24 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00040e28 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00040e2c ADD
        S.R15 = BitAnd((S.R15 + S.R27), 0xFFFFFFFF)
        -- 0x00040e30 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00040e34 SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e38 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040e3c ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040e40 ADD
        S.R27 = BitAnd((S.R15 + S.R19), 0xFFFFFFFF)
        -- 0x00040e44 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00040e48 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R31), 0xFFFFFFFF)
        -- 0x00040e4c ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040e50 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R28), 0xFFFFFFFF)
        -- 0x00040e54 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040e58 XOR
        S.R12 = BitAnd(EsoDoom.BitXor(S.R12, S.R18), 0xFFFFFFFF)
        -- 0x00040e5c ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040e60 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00040e64 SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00040e68 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040e6c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R12, 31), 0xFFFFFFFF)
        -- 0x00040e70 SLLI
        S.R12 = BitAnd((S.R12 * 2), 0xFFFFFFFF)
        -- 0x00040e74 ADD
        S.R12 = BitAnd((S.R12 + S.R27), 0xFFFFFFFF)
        -- 0x00040e78 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040e7c SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040e80 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040e84 ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040e88 ADD
        S.R27 = BitAnd((S.R12 + S.R19), 0xFFFFFFFF)
        -- 0x00040e8c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x00040e90 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R29), 0xFFFFFFFF)
        -- 0x00040e94 ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00040e98 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R17), 0xFFFFFFFF)
        -- 0x00040e9c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x00040ea0 XOR
        S.R5 = BitAnd(EsoDoom.BitXor(S.R5, S.R10), 0xFFFFFFFF)
        -- 0x00040ea4 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040ea8 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00040eac SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00040eb0 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040eb4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 31), 0xFFFFFFFF)
        -- 0x00040eb8 SLLI
        S.R5 = BitAnd((S.R5 * 2), 0xFFFFFFFF)
        -- 0x00040ebc ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x00040ec0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x00040ec4 SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00040ec8 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040ecc ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00040ed0 ADD
        S.R27 = BitAnd((S.R5 + S.R19), 0xFFFFFFFF)
        -- 0x00040ed4 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00040ed8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R6), 0xFFFFFFFF)
        -- 0x00040edc ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00040ee0 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R11), 0xFFFFFFFF)
        -- 0x00040ee4 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00040ee8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R15), 0xFFFFFFFF)
        -- 0x00040eec ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040ef0 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x00040ef4 SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00040ef8 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040efc SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x00040f00 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x00040f04 ADD
        S.R31 = BitAnd((S.R31 + S.R27), 0xFFFFFFFF)
        -- 0x00040f08 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00040f0c SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f10 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040f14 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00040f18 ADD
        S.R27 = BitAnd((S.R31 + S.R19), 0xFFFFFFFF)
        -- 0x00040f1c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x00040f20 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R16), 0xFFFFFFFF)
        -- 0x00040f24 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x00040f28 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R14), 0xFFFFFFFF)
        -- 0x00040f2c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x00040f30 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R12), 0xFFFFFFFF)
        -- 0x00040f34 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f38 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x00040f3c SLLI
        S.R27 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x00040f40 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040f44 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R29, 31), 0xFFFFFFFF)
        -- 0x00040f48 SLLI
        S.R29 = BitAnd((S.R29 * 2), 0xFFFFFFFF)
        -- 0x00040f4c ADD
        S.R29 = BitAnd((S.R29 + S.R27), 0xFFFFFFFF)
        -- 0x00040f50 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x00040f54 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x00040f58 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x00040f5c ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x00040f60 ADD
        S.R27 = BitAnd((S.R29 + S.R19), 0xFFFFFFFF)
        -- 0x00040f64 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x00040f68 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R13), 0xFFFFFFFF)
        -- 0x00040f6c ADD
        S.R27 = BitAnd((S.R27 + S.R7), 0xFFFFFFFF)
        -- 0x00040f70 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R9), 0xFFFFFFFF)
        -- 0x00040f74 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R8), 0xFFFFFFFF)
        -- 0x00040f78 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R5), 0xFFFFFFFF)
        -- 0x00040f7c ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040f80 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R20, 27), 0xFFFFFFFF)
        -- 0x00040f84 SLLI
        S.R27 = BitAnd((S.R20 * 32), 0xFFFFFFFF)
        -- 0x00040f88 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00040f8c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R6, 31), 0xFFFFFFFF)
        -- 0x00040f90 SLLI
        S.R6 = BitAnd((S.R6 * 2), 0xFFFFFFFF)
        -- 0x00040f94 ADD
        S.R6 = BitAnd((S.R6 + S.R27), 0xFFFFFFFF)
        -- 0x00040f98 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00040f9c SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00040fa0 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00040fa4 ADD
        S.R7 = BitAnd((S.R7 + S.R25), 0xFFFFFFFF)
        -- 0x00040fa8 ADD
        S.R27 = BitAnd((S.R6 + S.R19), 0xFFFFFFFF)
        -- 0x00040fac XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00040fb0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R30), 0xFFFFFFFF)
        -- 0x00040fb4 ADD
        S.R27 = BitAnd((S.R27 + S.R22), 0xFFFFFFFF)
        -- 0x00040fb8 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R18), 0xFFFFFFFF)
        -- 0x00040fbc XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R20), 0xFFFFFFFF)
        -- 0x00040fc0 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R31), 0xFFFFFFFF)
        -- 0x00040fc4 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00040fc8 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00040fcc SLLI
        S.R27 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x00040fd0 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x00040fd4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R16, 31), 0xFFFFFFFF)
        -- 0x00040fd8 SLLI
        S.R16 = BitAnd((S.R16 * 2), 0xFFFFFFFF)
        -- 0x00040fdc ADD
        S.R16 = BitAnd((S.R16 + S.R27), 0xFFFFFFFF)
        -- 0x00040fe0 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R20, 2), 0xFFFFFFFF)
        -- 0x00040fe4 SLLI
        S.R20 = BitAnd((S.R20 * 1073741824), 0xFFFFFFFF)
        -- 0x00040fe8 ADD
        S.R20 = BitAnd((S.R20 + S.R27), 0xFFFFFFFF)
        -- 0x00040fec ADD
        S.R22 = BitAnd((S.R22 + S.R25), 0xFFFFFFFF)
        -- 0x00040ff0 ADD
        S.R27 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x00040ff4 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R8, S.R20), 0xFFFFFFFF)
        -- 0x00040ff8 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R28), 0xFFFFFFFF)
        -- 0x00040ffc ADD
        S.R27 = BitAnd((S.R27 + S.R21), 0xFFFFFFFF)
        -- 0x00041000 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x00041004 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x00041008 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x0004100c ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041010 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00041014 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00041018 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x0004101c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00041020 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00041024 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x00041028 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x0004102c SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041030 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041034 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00041038 ADD
        S.R27 = BitAnd((S.R13 + S.R19), 0xFFFFFFFF)
        -- 0x0004103c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00041040 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00041044 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00041048 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x0004104c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00041050 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00041054 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041058 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x0004105c SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00041060 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041064 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x00041068 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x0004106c ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00041070 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00041074 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00041078 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x0004107c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00041080 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00041084 ADD
        S.R27 = BitAnd((S.R30 + S.R19), 0xFFFFFFFF)
        -- 0x00041088 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x0004108c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00041090 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00041094 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00041098 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004109c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x000410a0 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x000410a4 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x000410a8 SLLI
        S.R5 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x000410ac ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410b0 ADD
        S.R5 = BitAnd((S.R20 + S.R5), 0xFFFFFFFF)
        -- 0x000410b4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000410b8 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000410bc SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x000410c0 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000410c4 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x000410c8 ADD
        S.R21 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x000410cc ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x000410d0 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000410d4 ADD
        S.R25 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x000410d8 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x000410dc ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x000410e0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R9), 0xFFFFFFFF)
        -- 0x000410e4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000410e8 SLLI
        S.R27 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x000410ec ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000410f0 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x000410f4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000410f8 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x000410fc SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00041100 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00041104 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00041108 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x0004110c ADD
        S.R17 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x00041110 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041114 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00041118 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x0004111c ADD
        S.R20 = BitAnd((S.R17 + S.R19), 0xFFFFFFFF)
        -- 0x00041120 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041124 ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x00041128 SLLI
        S.R25 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x0004112c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00041130 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x00041134 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R18), 0xFFFFFFFF)
        -- 0x00041138 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x0004113c SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00041140 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00041144 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x00041148 ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x0004114c ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00041150 ADD
        S.R31 = BitAnd((S.R31 + S.R20), 0xFFFFFFFF)
        -- 0x00041154 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x00041158 ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x0004115c ADD
        S.R30 = BitAnd((S.R30 + S.R31), 0xFFFFFFFF)
        -- 0x00041160 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00041164 ADD
        S.R31 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x00041168 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R8, S.R5), 0xFFFFFFFF)
        -- 0x0004116c ADD
        S.R31 = BitAnd((S.R31 + S.R21), 0xFFFFFFFF)
        -- 0x00041170 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00041174 SLLI
        S.R21 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x00041178 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x0004117c XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x00041180 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R7), 0xFFFFFFFF)
        -- 0x00041184 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x00041188 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0004118c SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041190 ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00041194 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R6), 0xFFFFFFFF)
        -- 0x00041198 ADD
        S.R29 = BitAnd((S.R29 + S.R31), 0xFFFFFFFF)
        -- 0x0004119c ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x000411a0 ADD
        S.R28 = BitAnd((S.R28 + S.R21), 0xFFFFFFFF)
        -- 0x000411a4 ADD
        S.R28 = BitAnd((S.R28 + S.R29), 0xFFFFFFFF)
        -- 0x000411a8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x000411ac ADD
        S.R20 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x000411b0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x000411b4 ADD
        S.R20 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x000411b8 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000411bc SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x000411c0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000411c4 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R30), 0xFFFFFFFF)
        -- 0x000411c8 SLLI
        S.R18 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x000411cc SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x000411d0 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000411d4 SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x000411d8 ADD
        S.R30 = BitAnd((S.R30 + S.R8), 0xFFFFFFFF)
        -- 0x000411dc XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x000411e0 ADD
        S.R6 = BitAnd((S.R6 + S.R20), 0xFFFFFFFF)
        -- 0x000411e4 ADD
        S.R29 = BitAnd((S.R29 + S.R18), 0xFFFFFFFF)
        -- 0x000411e8 ADD
        S.R16 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000411ec ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000411f0 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x000411f4 ADD
        S.R11 = BitAnd((S.R29 + S.R6), 0xFFFFFFFF)
        -- 0x000411f8 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R7, S.R30), 0xFFFFFFFF)
        -- 0x000411fc XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00041200 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x00041204 ADD
        S.R16 = BitAnd((S.R16 + S.R5), 0xFFFFFFFF)
        -- 0x00041208 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R28), 0xFFFFFFFF)
        -- 0x0004120c SLLI
        S.R5 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x00041210 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00041214 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x00041218 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x0004121c SLLI
        S.R12 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x00041220 ADD
        S.R12 = BitAnd((S.R12 + S.R31), 0xFFFFFFFF)
        -- 0x00041224 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00041228 ADD
        S.R16 = BitAnd((S.R16 + S.R29), 0xFFFFFFFF)
        -- 0x0004122c ADD
        S.R13 = BitAnd((S.R6 + S.R5), 0xFFFFFFFF)
        -- 0x00041230 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041234 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x00041238 ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x0004123c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R30, S.R12), 0xFFFFFFFF)
        -- 0x00041240 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x00041244 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x00041248 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0004124c SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x00041250 SLLI
        S.R28 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00041254 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x00041258 SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x0004125c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00041260 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041264 ADD
        S.R11 = BitAnd((S.R11 + S.R6), 0xFFFFFFFF)
        -- 0x00041268 ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x0004126c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00041270 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041274 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x00041278 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x0004127c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00041280 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00041284 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x00041288 ADD
        S.R24 = BitAnd((S.R24 + S.R19), 0xFFFFFFFF)
        -- 0x0004128c ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00041290 LW
        S.R13 = S.mem[(S.R23 + (16))] or 0
        -- 0x00041294 ADD
        S.R15 = BitAnd((S.R15 + S.R24), 0xFFFFFFFF)
        -- 0x00041298 ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x0004129c ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000412a0 ADD
        S.R16 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x000412a4 LW
        S.R13 = S.mem[(S.R23 + (4))] or 0
        -- 0x000412a8 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x000412ac SLLI
        S.R6 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000412b0 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000412b4 LW
        S.R14 = S.mem[(S.R23 + (12))] or 0
        -- 0x000412b8 LW
        S.R8 = S.mem[(S.R2 + (108))] or 0
        -- 0x000412bc ADD
        S.R17 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x000412c0 ADD
        S.R12 = BitAnd((S.R10 + S.R26), 0xFFFFFFFF)
        -- 0x000412c4 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000412c8 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x000412cc SW
        S.mem[(S.R23 + (16))] = S.R16
        -- 0x000412d0 SW
        S.mem[(S.R23 + (4))] = S.R13
        -- 0x000412d4 SW
        S.mem[(S.R23 + (12))] = S.R14
        -- 0x000412d8 SW
        S.mem[(S.R23 + (0))] = S.R15
        -- 0x000412dc SW
        S.mem[(S.R23 + (8))] = S.R12
        -- 0x000412e0 LW
        S.R9 = S.mem[(S.R2 + (104))] or 0
        -- 0x000412e4 LW
        S.R18 = S.mem[(S.R2 + (100))] or 0
        -- 0x000412e8 LW
        S.R19 = S.mem[(S.R2 + (96))] or 0
        -- 0x000412ec LW
        S.R20 = S.mem[(S.R2 + (92))] or 0
        -- 0x000412f0 LW
        S.R21 = S.mem[(S.R2 + (88))] or 0
        -- 0x000412f4 LW
        S.R22 = S.mem[(S.R2 + (84))] or 0
        -- 0x000412f8 LW
        S.R23 = S.mem[(S.R2 + (80))] or 0
        -- 0x000412fc LW
        S.R24 = S.mem[(S.R2 + (76))] or 0
        -- 0x00041300 LW
        S.R25 = S.mem[(S.R2 + (72))] or 0
        -- 0x00041304 LW
        S.R26 = S.mem[(S.R2 + (68))] or 0
        -- 0x00041308 LW
        S.R27 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004130c ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x00041310 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x40bbc] = 470

EsoDoom.AotBlocks[0x41000] = function(S)
        -- 0x00041000 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R10), 0xFFFFFFFF)
        -- 0x00041004 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R7), 0xFFFFFFFF)
        -- 0x00041008 XOR
        S.R13 = BitAnd(EsoDoom.BitXor(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x0004100c ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041010 SRLI
        S.R21 = BitAnd(EsoDoom.BitRShift(S.R22, 27), 0xFFFFFFFF)
        -- 0x00041014 SLLI
        S.R27 = BitAnd((S.R22 * 32), 0xFFFFFFFF)
        -- 0x00041018 ADD
        S.R21 = BitAnd((S.R21 + S.R27), 0xFFFFFFFF)
        -- 0x0004101c SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00041020 SLLI
        S.R13 = BitAnd((S.R13 * 2), 0xFFFFFFFF)
        -- 0x00041024 ADD
        S.R13 = BitAnd((S.R13 + S.R27), 0xFFFFFFFF)
        -- 0x00041028 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x0004102c SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041030 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041034 ADD
        S.R21 = BitAnd((S.R21 + S.R25), 0xFFFFFFFF)
        -- 0x00041038 ADD
        S.R27 = BitAnd((S.R13 + S.R19), 0xFFFFFFFF)
        -- 0x0004103c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R20, S.R7), 0xFFFFFFFF)
        -- 0x00041040 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R17), 0xFFFFFFFF)
        -- 0x00041044 ADD
        S.R27 = BitAnd((S.R27 + S.R8), 0xFFFFFFFF)
        -- 0x00041048 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R15), 0xFFFFFFFF)
        -- 0x0004104c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R22), 0xFFFFFFFF)
        -- 0x00041050 XOR
        S.R30 = BitAnd(EsoDoom.BitXor(S.R30, S.R6), 0xFFFFFFFF)
        -- 0x00041054 ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x00041058 SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R21, 27), 0xFFFFFFFF)
        -- 0x0004105c SLLI
        S.R27 = BitAnd((S.R21 * 32), 0xFFFFFFFF)
        -- 0x00041060 ADD
        S.R8 = BitAnd((S.R8 + S.R27), 0xFFFFFFFF)
        -- 0x00041064 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R30, 31), 0xFFFFFFFF)
        -- 0x00041068 SLLI
        S.R30 = BitAnd((S.R30 * 2), 0xFFFFFFFF)
        -- 0x0004106c ADD
        S.R30 = BitAnd((S.R30 + S.R27), 0xFFFFFFFF)
        -- 0x00041070 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R22, 2), 0xFFFFFFFF)
        -- 0x00041074 SLLI
        S.R22 = BitAnd((S.R22 * 1073741824), 0xFFFFFFFF)
        -- 0x00041078 ADD
        S.R22 = BitAnd((S.R22 + S.R27), 0xFFFFFFFF)
        -- 0x0004107c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R11), 0xFFFFFFFF)
        -- 0x00041080 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x00041084 ADD
        S.R27 = BitAnd((S.R30 + S.R19), 0xFFFFFFFF)
        -- 0x00041088 XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R7, S.R22), 0xFFFFFFFF)
        -- 0x0004108c XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R12), 0xFFFFFFFF)
        -- 0x00041090 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00041094 XOR
        S.R28 = BitAnd(EsoDoom.BitXor(S.R28, S.R16), 0xFFFFFFFF)
        -- 0x00041098 ADD
        S.R27 = BitAnd((S.R27 + S.R20), 0xFFFFFFFF)
        -- 0x0004109c XOR
        S.R25 = BitAnd(EsoDoom.BitXor(S.R25, S.R21), 0xFFFFFFFF)
        -- 0x000410a0 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R8, 27), 0xFFFFFFFF)
        -- 0x000410a4 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R5), 0xFFFFFFFF)
        -- 0x000410a8 SLLI
        S.R5 = BitAnd((S.R8 * 32), 0xFFFFFFFF)
        -- 0x000410ac ADD
        S.R25 = BitAnd((S.R25 + S.R27), 0xFFFFFFFF)
        -- 0x000410b0 ADD
        S.R5 = BitAnd((S.R20 + S.R5), 0xFFFFFFFF)
        -- 0x000410b4 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R28, 31), 0xFFFFFFFF)
        -- 0x000410b8 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R21, 2), 0xFFFFFFFF)
        -- 0x000410bc SLLI
        S.R28 = BitAnd((S.R28 * 2), 0xFFFFFFFF)
        -- 0x000410c0 SLLI
        S.R21 = BitAnd((S.R21 * 1073741824), 0xFFFFFFFF)
        -- 0x000410c4 ADD
        S.R28 = BitAnd((S.R28 + S.R27), 0xFFFFFFFF)
        -- 0x000410c8 ADD
        S.R21 = BitAnd((S.R21 + S.R20), 0xFFFFFFFF)
        -- 0x000410cc ADD
        S.R5 = BitAnd((S.R5 + S.R25), 0xFFFFFFFF)
        -- 0x000410d0 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R22, S.R21), 0xFFFFFFFF)
        -- 0x000410d4 ADD
        S.R25 = BitAnd((S.R28 + S.R19), 0xFFFFFFFF)
        -- 0x000410d8 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x000410dc ADD
        S.R25 = BitAnd((S.R25 + S.R7), 0xFFFFFFFF)
        -- 0x000410e0 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R9), 0xFFFFFFFF)
        -- 0x000410e4 XOR
        S.R20 = BitAnd(EsoDoom.BitXor(S.R20, S.R8), 0xFFFFFFFF)
        -- 0x000410e8 SLLI
        S.R27 = BitAnd((S.R5 * 32), 0xFFFFFFFF)
        -- 0x000410ec ADD
        S.R20 = BitAnd((S.R20 + S.R25), 0xFFFFFFFF)
        -- 0x000410f0 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R5, 27), 0xFFFFFFFF)
        -- 0x000410f4 SRLI
        S.R25 = BitAnd(EsoDoom.BitRShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x000410f8 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R31), 0xFFFFFFFF)
        -- 0x000410fc SLLI
        S.R8 = BitAnd((S.R8 * 1073741824), 0xFFFFFFFF)
        -- 0x00041100 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00041104 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x00041108 ADD
        S.R8 = BitAnd((S.R8 + S.R25), 0xFFFFFFFF)
        -- 0x0004110c ADD
        S.R17 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x00041110 ADD
        S.R7 = BitAnd((S.R7 + S.R27), 0xFFFFFFFF)
        -- 0x00041114 ADD
        S.R7 = BitAnd((S.R7 + S.R20), 0xFFFFFFFF)
        -- 0x00041118 XOR
        S.R11 = BitAnd(EsoDoom.BitXor(S.R11, S.R30), 0xFFFFFFFF)
        -- 0x0004111c ADD
        S.R20 = BitAnd((S.R17 + S.R19), 0xFFFFFFFF)
        -- 0x00041120 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R21, S.R8), 0xFFFFFFFF)
        -- 0x00041124 ADD
        S.R20 = BitAnd((S.R20 + S.R22), 0xFFFFFFFF)
        -- 0x00041128 SLLI
        S.R25 = BitAnd((S.R7 * 32), 0xFFFFFFFF)
        -- 0x0004112c SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R11, 31), 0xFFFFFFFF)
        -- 0x00041130 SRLI
        S.R27 = BitAnd(EsoDoom.BitRShift(S.R5, 2), 0xFFFFFFFF)
        -- 0x00041134 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R18), 0xFFFFFFFF)
        -- 0x00041138 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R31, S.R5), 0xFFFFFFFF)
        -- 0x0004113c SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R7, 27), 0xFFFFFFFF)
        -- 0x00041140 SLLI
        S.R11 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00041144 SLLI
        S.R5 = BitAnd((S.R5 * 1073741824), 0xFFFFFFFF)
        -- 0x00041148 ADD
        S.R5 = BitAnd((S.R5 + S.R27), 0xFFFFFFFF)
        -- 0x0004114c ADD
        S.R11 = BitAnd((S.R11 + S.R22), 0xFFFFFFFF)
        -- 0x00041150 ADD
        S.R31 = BitAnd((S.R31 + S.R20), 0xFFFFFFFF)
        -- 0x00041154 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R29), 0xFFFFFFFF)
        -- 0x00041158 ADD
        S.R30 = BitAnd((S.R30 + S.R25), 0xFFFFFFFF)
        -- 0x0004115c ADD
        S.R30 = BitAnd((S.R30 + S.R31), 0xFFFFFFFF)
        -- 0x00041160 XOR
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00041164 ADD
        S.R31 = BitAnd((S.R11 + S.R19), 0xFFFFFFFF)
        -- 0x00041168 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R8, S.R5), 0xFFFFFFFF)
        -- 0x0004116c ADD
        S.R31 = BitAnd((S.R31 + S.R21), 0xFFFFFFFF)
        -- 0x00041170 SRLI
        S.R20 = BitAnd(EsoDoom.BitRShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00041174 SLLI
        S.R21 = BitAnd((S.R30 * 32), 0xFFFFFFFF)
        -- 0x00041178 SRLI
        S.R22 = BitAnd(EsoDoom.BitRShift(S.R7, 2), 0xFFFFFFFF)
        -- 0x0004117c XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R10), 0xFFFFFFFF)
        -- 0x00041180 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R7), 0xFFFFFFFF)
        -- 0x00041184 SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R30, 27), 0xFFFFFFFF)
        -- 0x00041188 SLLI
        S.R14 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x0004118c SLLI
        S.R7 = BitAnd((S.R7 * 1073741824), 0xFFFFFFFF)
        -- 0x00041190 ADD
        S.R7 = BitAnd((S.R7 + S.R22), 0xFFFFFFFF)
        -- 0x00041194 XOR
        S.R9 = BitAnd(EsoDoom.BitXor(S.R9, S.R6), 0xFFFFFFFF)
        -- 0x00041198 ADD
        S.R29 = BitAnd((S.R29 + S.R31), 0xFFFFFFFF)
        -- 0x0004119c ADD
        S.R14 = BitAnd((S.R14 + S.R20), 0xFFFFFFFF)
        -- 0x000411a0 ADD
        S.R28 = BitAnd((S.R28 + S.R21), 0xFFFFFFFF)
        -- 0x000411a4 ADD
        S.R28 = BitAnd((S.R28 + S.R29), 0xFFFFFFFF)
        -- 0x000411a8 XOR
        S.R31 = BitAnd(EsoDoom.BitXor(S.R9, S.R17), 0xFFFFFFFF)
        -- 0x000411ac ADD
        S.R20 = BitAnd((S.R14 + S.R19), 0xFFFFFFFF)
        -- 0x000411b0 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R5, S.R7), 0xFFFFFFFF)
        -- 0x000411b4 ADD
        S.R20 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x000411b8 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R31, 31), 0xFFFFFFFF)
        -- 0x000411bc SRLI
        S.R8 = BitAnd(EsoDoom.BitRShift(S.R30, 2), 0xFFFFFFFF)
        -- 0x000411c0 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x000411c4 XOR
        S.R6 = BitAnd(EsoDoom.BitXor(S.R6, S.R30), 0xFFFFFFFF)
        -- 0x000411c8 SLLI
        S.R18 = BitAnd((S.R28 * 32), 0xFFFFFFFF)
        -- 0x000411cc SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R28, 27), 0xFFFFFFFF)
        -- 0x000411d0 SLLI
        S.R31 = BitAnd((S.R31 * 2), 0xFFFFFFFF)
        -- 0x000411d4 SLLI
        S.R30 = BitAnd((S.R30 * 1073741824), 0xFFFFFFFF)
        -- 0x000411d8 ADD
        S.R30 = BitAnd((S.R30 + S.R8), 0xFFFFFFFF)
        -- 0x000411dc XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x000411e0 ADD
        S.R6 = BitAnd((S.R6 + S.R20), 0xFFFFFFFF)
        -- 0x000411e4 ADD
        S.R29 = BitAnd((S.R29 + S.R18), 0xFFFFFFFF)
        -- 0x000411e8 ADD
        S.R16 = BitAnd((S.R17 + S.R31), 0xFFFFFFFF)
        -- 0x000411ec ADD
        S.R16 = BitAnd((S.R16 + S.R19), 0xFFFFFFFF)
        -- 0x000411f0 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R15, S.R11), 0xFFFFFFFF)
        -- 0x000411f4 ADD
        S.R11 = BitAnd((S.R29 + S.R6), 0xFFFFFFFF)
        -- 0x000411f8 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R7, S.R30), 0xFFFFFFFF)
        -- 0x000411fc XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R10, S.R12), 0xFFFFFFFF)
        -- 0x00041200 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 27), 0xFFFFFFFF)
        -- 0x00041204 ADD
        S.R16 = BitAnd((S.R16 + S.R5), 0xFFFFFFFF)
        -- 0x00041208 XOR
        S.R29 = BitAnd(EsoDoom.BitXor(S.R29, S.R28), 0xFFFFFFFF)
        -- 0x0004120c SLLI
        S.R5 = BitAnd((S.R11 * 32), 0xFFFFFFFF)
        -- 0x00041210 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R17, 31), 0xFFFFFFFF)
        -- 0x00041214 SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R28, 2), 0xFFFFFFFF)
        -- 0x00041218 SLLI
        S.R17 = BitAnd((S.R17 * 2), 0xFFFFFFFF)
        -- 0x0004121c SLLI
        S.R12 = BitAnd((S.R28 * 1073741824), 0xFFFFFFFF)
        -- 0x00041220 ADD
        S.R12 = BitAnd((S.R12 + S.R31), 0xFFFFFFFF)
        -- 0x00041224 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00041228 ADD
        S.R16 = BitAnd((S.R16 + S.R29), 0xFFFFFFFF)
        -- 0x0004122c ADD
        S.R13 = BitAnd((S.R6 + S.R5), 0xFFFFFFFF)
        -- 0x00041230 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041234 ADD
        S.R13 = BitAnd((S.R13 + S.R16), 0xFFFFFFFF)
        -- 0x00041238 ADD
        S.R10 = BitAnd((S.R10 + S.R19), 0xFFFFFFFF)
        -- 0x0004123c XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R30, S.R12), 0xFFFFFFFF)
        -- 0x00041240 XOR
        S.R17 = BitAnd(EsoDoom.BitXor(S.R17, S.R11), 0xFFFFFFFF)
        -- 0x00041244 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R11, 2), 0xFFFFFFFF)
        -- 0x00041248 XOR
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x0004124c SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R13, 27), 0xFFFFFFFF)
        -- 0x00041250 SLLI
        S.R28 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x00041254 ADD
        S.R10 = BitAnd((S.R10 + S.R7), 0xFFFFFFFF)
        -- 0x00041258 SLLI
        S.R11 = BitAnd((S.R11 * 1073741824), 0xFFFFFFFF)
        -- 0x0004125c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 31), 0xFFFFFFFF)
        -- 0x00041260 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00041264 ADD
        S.R11 = BitAnd((S.R11 + S.R6), 0xFFFFFFFF)
        -- 0x00041268 ADD
        S.R16 = BitAnd((S.R16 + S.R28), 0xFFFFFFFF)
        -- 0x0004126c SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00041270 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041274 ADD
        S.R14 = BitAnd((S.R16 + S.R10), 0xFFFFFFFF)
        -- 0x00041278 XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R12, S.R11), 0xFFFFFFFF)
        -- 0x0004127c XOR
        S.R16 = BitAnd(EsoDoom.BitXor(S.R16, S.R13), 0xFFFFFFFF)
        -- 0x00041280 SRLI
        S.R10 = BitAnd(EsoDoom.BitRShift(S.R13, 2), 0xFFFFFFFF)
        -- 0x00041284 SLLI
        S.R13 = BitAnd((S.R13 * 1073741824), 0xFFFFFFFF)
        -- 0x00041288 ADD
        S.R24 = BitAnd((S.R24 + S.R19), 0xFFFFFFFF)
        -- 0x0004128c ADD
        S.R10 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00041290 LW
        S.R13 = S.mem[(S.R23 + (16))] or 0
        -- 0x00041294 ADD
        S.R15 = BitAnd((S.R15 + S.R24), 0xFFFFFFFF)
        -- 0x00041298 ADD
        S.R15 = BitAnd((S.R15 + S.R30), 0xFFFFFFFF)
        -- 0x0004129c ADD
        S.R15 = BitAnd((S.R15 + S.R16), 0xFFFFFFFF)
        -- 0x000412a0 ADD
        S.R16 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x000412a4 LW
        S.R13 = S.mem[(S.R23 + (4))] or 0
        -- 0x000412a8 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 27), 0xFFFFFFFF)
        -- 0x000412ac SLLI
        S.R6 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000412b0 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000412b4 LW
        S.R14 = S.mem[(S.R23 + (12))] or 0
        -- 0x000412b8 LW
        S.R8 = S.mem[(S.R2 + (108))] or 0
        -- 0x000412bc ADD
        S.R17 = BitAnd((S.R17 + S.R6), 0xFFFFFFFF)
        -- 0x000412c0 ADD
        S.R12 = BitAnd((S.R10 + S.R26), 0xFFFFFFFF)
        -- 0x000412c4 ADD
        S.R14 = BitAnd((S.R14 + S.R11), 0xFFFFFFFF)
        -- 0x000412c8 ADD
        S.R15 = BitAnd((S.R15 + S.R17), 0xFFFFFFFF)
        -- 0x000412cc SW
        S.mem[(S.R23 + (16))] = S.R16
        -- 0x000412d0 SW
        S.mem[(S.R23 + (4))] = S.R13
        -- 0x000412d4 SW
        S.mem[(S.R23 + (12))] = S.R14
        -- 0x000412d8 SW
        S.mem[(S.R23 + (0))] = S.R15
        -- 0x000412dc SW
        S.mem[(S.R23 + (8))] = S.R12
        -- 0x000412e0 LW
        S.R9 = S.mem[(S.R2 + (104))] or 0
        -- 0x000412e4 LW
        S.R18 = S.mem[(S.R2 + (100))] or 0
        -- 0x000412e8 LW
        S.R19 = S.mem[(S.R2 + (96))] or 0
        -- 0x000412ec LW
        S.R20 = S.mem[(S.R2 + (92))] or 0
        -- 0x000412f0 LW
        S.R21 = S.mem[(S.R2 + (88))] or 0
        -- 0x000412f4 LW
        S.R22 = S.mem[(S.R2 + (84))] or 0
        -- 0x000412f8 LW
        S.R23 = S.mem[(S.R2 + (80))] or 0
        -- 0x000412fc LW
        S.R24 = S.mem[(S.R2 + (76))] or 0
        -- 0x00041300 LW
        S.R25 = S.mem[(S.R2 + (72))] or 0
        -- 0x00041304 LW
        S.R26 = S.mem[(S.R2 + (68))] or 0
        -- 0x00041308 LW
        S.R27 = S.mem[(S.R2 + (64))] or 0
        -- 0x0004130c ADDI
        S.R2 = BitAnd((S.R2 + (112)), 0xFFFFFFFF)
        -- 0x00041310 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41000] = 197

EsoDoom.AotBlocks[0x41314] = function(S)
        -- 0x00041314 LUI
        S.R11 = 0x67452000
        -- 0x00041318 LUI
        S.R12 = 0xefcdb000
        -- 0x0004131c LUI
        S.R13 = 0x98bae000
        -- 0x00041320 LUI
        S.R14 = 0x10325000
        -- 0x00041324 LUI
        S.R15 = 0xc3d2e000
        -- 0x00041328 ADDI
        S.R11 = BitAnd((S.R11 + (769)), 0xFFFFFFFF)
        -- 0x0004132c ADDI
        S.R12 = BitAnd((S.R12 + (-1143)), 0xFFFFFFFF)
        -- 0x00041330 ADDI
        S.R13 = BitAnd((S.R13 + (-770)), 0xFFFFFFFF)
        -- 0x00041334 ADDI
        S.R14 = BitAnd((S.R14 + (1142)), 0xFFFFFFFF)
        -- 0x00041338 ADDI
        S.R15 = BitAnd((S.R15 + (496)), 0xFFFFFFFF)
        -- 0x0004133c SW
        S.mem[(S.R10 + (20))] = S.R0
        -- 0x00041340 SW
        S.mem[(S.R10 + (88))] = S.R0
        -- 0x00041344 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x00041348 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x0004134c SW
        S.mem[(S.R10 + (8))] = S.R13
        -- 0x00041350 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x00041354 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00041358 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41314] = 18

EsoDoom.AotBlocks[0x4135c] = function(S)
        -- 0x0004135c LW
        S.R15 = S.mem[(S.R10 + (88))] or 0
        -- 0x00041360 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00041364 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00041368 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x0004136c SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00041370 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00041374 ADDI
        S.R14 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x00041378 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004137c ADDI
        S.R19 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00041380 ADDI
        S.R9 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00041384 BEQ
        if S.R15 == S.R14 then S.pc = 0x413f8 else S.pc = 0x41388 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4135c] = 11

EsoDoom.AotBlocks[0x41388] = function(S)
        -- 0x00041388 BEQ
        if S.R11 == S.R0 then S.pc = 0x413e0 else S.pc = 0x4138c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41388] = 1

EsoDoom.AotBlocks[0x4138c] = function(S)
        -- 0x0004138c BEQ
        if S.R15 == S.R0 then S.pc = 0x41414 else S.pc = 0x41390 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4138c] = 1

EsoDoom.AotBlocks[0x41390] = function(S)
        -- 0x00041390 ADDI
        S.R12 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00041394 BEQ
        if S.R9 == S.R0 then S.pc = 0x413e0 else S.pc = 0x41398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41390] = 2

EsoDoom.AotBlocks[0x41398] = function(S)
        -- 0x00041398 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x414c4 else S.pc = 0x4139c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41398] = 1

EsoDoom.AotBlocks[0x4139c] = function(S)
        -- 0x0004139c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000413a0 SW
        S.mem[(S.R8 + (88))] = S.R15
        -- 0x000413a4 LBU
        do local a = S.R19 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000413a8 ADD
        S.R14 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000413ac ADDI
        S.R9 = BitAnd((S.R9 + (-1)), 0xFFFFFFFF)
        -- 0x000413b0 SB
        do local a = S.R14 + (23)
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
        -- 0x000413b4 ADDI
        S.R19 = BitAnd((S.R19 + (1)), 0xFFFFFFFF)
        -- 0x000413b8 BNE
        if S.R9 ~= S.R0 then S.pc = 0x41398 else S.pc = 0x413bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x4139c] = 8

EsoDoom.AotBlocks[0x413bc] = function(S)
        -- 0x000413bc ADDI
        S.R14 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x000413c0 BNE
        if S.R15 ~= S.R14 then S.pc = 0x413e0 else S.pc = 0x413c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x413bc] = 2

EsoDoom.AotBlocks[0x413c4] = function(S)
        -- 0x000413c4 ADDI
        S.R11 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x000413c8 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000413cc JAL
        S.R1 = 0x413d0
        S.pc = 0x3f9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x413c4] = 3

EsoDoom.AotBlocks[0x413d0] = function(S)
        -- 0x000413d0 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x000413d4 SW
        S.mem[(S.R8 + (88))] = S.R0
        -- 0x000413d8 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x000413dc SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x000413e0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000413e4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000413e8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000413ec LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000413f0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000413f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x413d0] = 10

EsoDoom.AotBlocks[0x413e0] = function(S)
        -- 0x000413e0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000413e4 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000413e8 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000413ec LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000413f0 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000413f4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x413e0] = 6

EsoDoom.AotBlocks[0x413f8] = function(S)
        -- 0x000413f8 ADDI
        S.R11 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x000413fc JAL
        S.R1 = 0x41400
        S.pc = 0x3f9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x413f8] = 2

EsoDoom.AotBlocks[0x41400] = function(S)
        -- 0x00041400 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x00041404 SW
        S.mem[(S.R8 + (88))] = S.R0
        -- 0x00041408 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x0004140c SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x00041410 BEQ
        if S.R19 == S.R0 then S.pc = 0x413e0 else S.pc = 0x41414 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41400] = 5

EsoDoom.AotBlocks[0x41410] = function(S)
        -- 0x00041410 BEQ
        if S.R19 == S.R0 then S.pc = 0x413e0 else S.pc = 0x41414 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41410] = 1

EsoDoom.AotBlocks[0x41414] = function(S)
        -- 0x00041414 ADDI
        S.R15 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00041418 BGEU
        if S.R15 >= S.R9 then S.pc = 0x41474 else S.pc = 0x4141c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41414] = 2

EsoDoom.AotBlocks[0x4141c] = function(S)
        -- 0x0004141c SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00041420 SW
        S.mem[(S.R2 + (8))] = S.R20
        -- 0x00041424 SW
        S.mem[(S.R2 + (4))] = S.R21
        -- 0x00041428 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x0004142c ADD
        S.R21 = BitAnd((S.R9 + S.R19), 0xFFFFFFFF)
        -- 0x00041430 ADDI
        S.R20 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00041434 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00041438 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004143c JAL
        S.R1 = 0x41440
        S.pc = 0x3f9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4141c] = 9

EsoDoom.AotBlocks[0x41434] = function(S)
        -- 0x00041434 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00041438 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004143c JAL
        S.R1 = 0x41440
        S.pc = 0x3f9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x41434] = 3

EsoDoom.AotBlocks[0x41440] = function(S)
        -- 0x00041440 LW
        S.R15 = S.mem[(S.R8 + (20))] or 0
        -- 0x00041444 ADDI
        S.R18 = BitAnd((S.R18 + (64)), 0xFFFFFFFF)
        -- 0x00041448 SW
        S.mem[(S.R8 + (88))] = S.R0
        -- 0x0004144c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00041450 SW
        S.mem[(S.R8 + (20))] = S.R15
        -- 0x00041454 SUB
        S.R15 = BitAnd((S.R21 - S.R18), 0xFFFFFFFF)
        -- 0x00041458 BLTU
        if S.R20 < S.R15 then S.pc = 0x41434 else S.pc = 0x4145c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41440] = 7

EsoDoom.AotBlocks[0x4145c] = function(S)
        -- 0x0004145c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00041460 LW
        S.R20 = S.mem[(S.R2 + (8))] or 0
        -- 0x00041464 LW
        S.R21 = S.mem[(S.R2 + (4))] or 0
        -- 0x00041468 ANDI
        S.R15 = EsoDoom.BitAnd(S.R9, 0xffffffc0)
        -- 0x0004146c ADD
        S.R19 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00041470 ANDI
        S.R9 = EsoDoom.BitAnd(S.R9, 0x3f)
        -- 0x00041474 BEQ
        if S.R9 == S.R0 then S.pc = 0x413e0 else S.pc = 0x41478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4145c] = 7

EsoDoom.AotBlocks[0x41474] = function(S)
        -- 0x00041474 BEQ
        if S.R9 == S.R0 then S.pc = 0x413e0 else S.pc = 0x41478 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41474] = 1

EsoDoom.AotBlocks[0x41478] = function(S)
        -- 0x00041478 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004147c ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00041480 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00041484 ADDI
        S.R12 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00041488 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x413e0 else S.pc = 0x4148c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41478] = 5

EsoDoom.AotBlocks[0x4147c] = function(S)
        -- 0x0004147c ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x00041480 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00041484 ADDI
        S.R12 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00041488 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x413e0 else S.pc = 0x4148c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4147c] = 4

EsoDoom.AotBlocks[0x41488] = function(S)
        -- 0x00041488 BLT
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x413e0 else S.pc = 0x4148c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41488] = 1

EsoDoom.AotBlocks[0x4148c] = function(S)
        -- 0x0004148c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00041490 SUB
        S.R14 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00041494 SW
        S.mem[(S.R8 + (88))] = S.R15
        -- 0x00041498 ADD
        S.R14 = BitAnd((S.R19 + S.R14), 0xFFFFFFFF)
        -- 0x0004149c LBU
        do local a = S.R14 + (-1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000414a0 ADD
        S.R14 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x000414a4 SB
        do local a = S.R14 + (23)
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
        -- 0x000414a8 BNE
        if S.R15 ~= S.R9 then S.pc = 0x41488 else S.pc = 0x414ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x4148c] = 8

EsoDoom.AotBlocks[0x414ac] = function(S)
        -- 0x000414ac LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000414b0 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x000414b4 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x000414b8 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x000414bc ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x000414c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x414ac] = 6

EsoDoom.AotBlocks[0x414c4] = function(S)
        -- 0x000414c4 ADDI
        S.R14 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x000414c8 BEQ
        if S.R15 == S.R14 then S.pc = 0x414d8 else S.pc = 0x414cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x414c4] = 2

EsoDoom.AotBlocks[0x414cc] = function(S)
        -- 0x000414cc ADDI
        S.R14 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x000414d0 BLTU
        if S.R14 < S.R9 then S.pc = 0x4141c else S.pc = 0x414d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x414cc] = 2

EsoDoom.AotBlocks[0x414d4] = function(S)
        -- 0x000414d4 JAL
        S.pc = 0x4147c
        return
end
EsoDoom.AotBlockInsnCounts[0x414d4] = 1

EsoDoom.AotBlocks[0x414d8] = function(S)
        -- 0x000414d8 ADDI
        S.R11 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x000414dc ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000414e0 JAL
        S.R1 = 0x414e4
        S.pc = 0x3f9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x414d8] = 3

EsoDoom.AotBlocks[0x414e4] = function(S)
        -- 0x000414e4 LW
        S.R14 = S.mem[(S.R8 + (20))] or 0
        -- 0x000414e8 SW
        S.mem[(S.R8 + (88))] = S.R0
        -- 0x000414ec ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000414f0 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000414f4 SW
        S.mem[(S.R8 + (20))] = S.R14
        -- 0x000414f8 JAL
        S.pc = 0x414cc
        return
end
EsoDoom.AotBlockInsnCounts[0x414e4] = 6

EsoDoom.AotBlocks[0x414fc] = function(S)
        -- 0x000414fc LW
        S.R15 = S.mem[(S.R11 + (88))] or 0
        -- 0x00041500 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00041504 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00041508 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0004150c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00041510 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00041514 SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00041518 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x0004151c ADDI
        S.R14 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x00041520 ADDI
        S.R8 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00041524 ADDI
        S.R20 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00041528 BEQ
        if S.R15 == S.R14 then S.pc = 0x4174c else S.pc = 0x4152c end
        return
end
EsoDoom.AotBlockInsnCounts[0x414fc] = 12

EsoDoom.AotBlocks[0x4152c] = function(S)
        -- 0x0004152c LW
        S.R13 = S.mem[(S.R11 + (20))] or 0
        -- 0x00041530 ADDI
        S.R12 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00041534 SLLI
        S.R9 = BitAnd((S.R13 * 64), 0xFFFFFFFF)
        -- 0x00041538 ADD
        S.R9 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x0004153c SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 26), 0xFFFFFFFF)
        -- 0x00041540 BGEU
        if S.R9 >= S.R15 then S.pc = 0x41548 else S.pc = 0x41544 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4152c] = 6

EsoDoom.AotBlocks[0x41544] = function(S)
        -- 0x00041544 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00041548 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R9, 29), 0xFFFFFFFF)
        -- 0x0004154c SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00041550 ADDI
        S.R11 = BitAnd((S.R0 + (55)), 0xFFFFFFFF)
        -- 0x00041554 SW
        S.mem[(S.R8 + (88))] = S.R12
        -- 0x00041558 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R14), 0xFFFFFFFF)
        -- 0x0004155c SLLI
        S.R9 = BitAnd((S.R9 * 8), 0xFFFFFFFF)
        -- 0x00041560 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x41710 else S.pc = 0x41564 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41544] = 8

EsoDoom.AotBlocks[0x41548] = function(S)
        -- 0x00041548 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R9, 29), 0xFFFFFFFF)
        -- 0x0004154c SLLI
        S.R14 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00041550 ADDI
        S.R11 = BitAnd((S.R0 + (55)), 0xFFFFFFFF)
        -- 0x00041554 SW
        S.mem[(S.R8 + (88))] = S.R12
        -- 0x00041558 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R14), 0xFFFFFFFF)
        -- 0x0004155c SLLI
        S.R9 = BitAnd((S.R9 * 8), 0xFFFFFFFF)
        -- 0x00041560 BGE
        do local a = S.R11; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x41710 else S.pc = 0x41564 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41548] = 7

EsoDoom.AotBlocks[0x41564] = function(S)
        -- 0x00041564 ADD
        S.R14 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00041568 ADDI
        S.R11 = BitAnd((S.R0 + (-128)), 0xFFFFFFFF)
        -- 0x0004156c SB
        do local a = S.R14 + (24)
          local v = S.R11; local m = a % 4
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
        -- 0x00041570 ADDI
        S.R14 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x00041574 BLT
        do local a = S.R14; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x41790 else S.pc = 0x41578 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41564] = 5

EsoDoom.AotBlocks[0x41578] = function(S)
        -- 0x00041578 ADDI
        S.R14 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x0004157c ADDI
        S.R15 = BitAnd((S.R15 + (25)), 0xFFFFFFFF)
        -- 0x00041580 SUB
        S.R14 = BitAnd((S.R14 - S.R12), 0xFFFFFFFF)
        -- 0x00041584 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00041588 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x0004158c BLTU
        if S.R14 < S.R12 then S.pc = 0x415a8 else S.pc = 0x41590 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41578] = 6

EsoDoom.AotBlocks[0x41590] = function(S)
        -- 0x00041590 SB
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
        -- 0x00041594 SB
        do local a = S.R15 + (1)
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
        -- 0x00041598 SB
        do local a = S.R15 + (2)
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
        -- 0x0004159c SB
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
        -- 0x000415a0 ADDI
        S.R14 = BitAnd((S.R14 + (-4)), 0xFFFFFFFF)
        -- 0x000415a4 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000415a8 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000415ac BLTU
        if S.R14 < S.R12 then S.pc = 0x415c0 else S.pc = 0x415b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41590] = 8

EsoDoom.AotBlocks[0x415a8] = function(S)
        -- 0x000415a8 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000415ac BLTU
        if S.R14 < S.R12 then S.pc = 0x415c0 else S.pc = 0x415b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x415a8] = 2

EsoDoom.AotBlocks[0x415b0] = function(S)
        -- 0x000415b0 SB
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
        -- 0x000415b4 SB
        do local a = S.R15 + (1)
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
        -- 0x000415b8 ADDI
        S.R14 = BitAnd((S.R14 + (-2)), 0xFFFFFFFF)
        -- 0x000415bc ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x000415c0 BEQ
        if S.R14 == S.R0 then S.pc = 0x415c8 else S.pc = 0x415c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x415b0] = 5

EsoDoom.AotBlocks[0x415c0] = function(S)
        -- 0x000415c0 BEQ
        if S.R14 == S.R0 then S.pc = 0x415c8 else S.pc = 0x415c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x415c0] = 1

EsoDoom.AotBlocks[0x415c4] = function(S)
        -- 0x000415c4 SB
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
        -- 0x000415c8 ADDI
        S.R19 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x000415cc ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000415d0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000415d4 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000415d8 JAL
        S.R1 = 0x415dc
        S.pc = 0x3f9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x415c4] = 6

EsoDoom.AotBlocks[0x415c8] = function(S)
        -- 0x000415c8 ADDI
        S.R19 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x000415cc ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000415d0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000415d4 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000415d8 JAL
        S.R1 = 0x415dc
        S.pc = 0x3f9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x415c8] = 5

EsoDoom.AotBlocks[0x415dc] = function(S)
        -- 0x000415dc LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x000415e0 SW
        S.mem[(S.R8 + (88))] = S.R0
        -- 0x000415e4 ADDI
        S.R13 = BitAnd((S.R13 + (1)), 0xFFFFFFFF)
        -- 0x000415e8 SW
        S.mem[(S.R8 + (20))] = S.R13
        -- 0x000415ec ADDI
        S.R12 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x000415f0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000415f4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000415f8 JAL
        S.R1 = 0x415fc
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x415dc] = 8

EsoDoom.AotBlocks[0x415ec] = function(S)
        -- 0x000415ec ADDI
        S.R12 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x000415f0 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000415f4 ADDI
        S.R10 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000415f8 JAL
        S.R1 = 0x415fc
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x415ec] = 4

EsoDoom.AotBlocks[0x415fc] = function(S)
        -- 0x000415fc SLLI
        S.R15 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x00041600 SLLI
        S.R13 = BitAnd((S.R9 * 65536), 0xFFFFFFFF)
        -- 0x00041604 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R15, 24), 0xFFFFFFFF)
        -- 0x00041608 SLLI
        S.R18 = BitAnd((S.R18 * 256), 0xFFFFFFFF)
        -- 0x0004160c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R13, 24), 0xFFFFFFFF)
        -- 0x00041610 SLLI
        S.R13 = BitAnd((S.R9 * 256), 0xFFFFFFFF)
        -- 0x00041614 ADD
        S.R14 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x00041618 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x0004161c SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R9, 24), 0xFFFFFFFF)
        -- 0x00041620 SRLI
        S.R9 = BitAnd(EsoDoom.BitRShift(S.R9, 16), 0xFFFFFFFF)
        -- 0x00041624 SH
        do local a = S.R8 + (82)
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
        -- 0x00041628 SH
        do local a = S.R8 + (86)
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
        -- 0x0004162c SB
        do local a = S.R8 + (84)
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
        -- 0x00041630 SB
        do local a = S.R8 + (85)
          local v = S.R9; local m = a % 4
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
        -- 0x00041634 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00041638 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004163c SH
        do local a = S.R8 + (80)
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
        -- 0x00041640 JAL
        S.R1 = 0x41644
        S.pc = 0x3f9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x415fc] = 18

EsoDoom.AotBlocks[0x41644] = function(S)
        -- 0x00041644 LW
        S.R16 = S.mem[(S.R8 + (0))] or 0
        -- 0x00041648 LW
        S.R12 = S.mem[(S.R8 + (4))] or 0
        -- 0x0004164c LW
        S.R13 = S.mem[(S.R8 + (8))] or 0
        -- 0x00041650 LW
        S.R14 = S.mem[(S.R8 + (12))] or 0
        -- 0x00041654 LW
        S.R15 = S.mem[(S.R8 + (16))] or 0
        -- 0x00041658 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R16, 24), 0xFFFFFFFF)
        -- 0x0004165c SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x00041660 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R16, 8), 0xFFFFFFFF)
        -- 0x00041664 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R12, 24), 0xFFFFFFFF)
        -- 0x00041668 SB
        do local a = S.R8 + (27)
          local v = S.R16; local m = a % 4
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
        -- 0x0004166c SB
        do local a = S.R8 + (24)
          local v = S.R29; local m = a % 4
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
        -- 0x00041670 SB
        do local a = S.R8 + (25)
          local v = S.R28; local m = a % 4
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
        -- 0x00041674 SB
        do local a = S.R8 + (26)
          local v = S.R6; local m = a % 4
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
        -- 0x00041678 SB
        do local a = S.R8 + (31)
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
        -- 0x0004167c SB
        do local a = S.R8 + (28)
          local v = S.R17; local m = a % 4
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
        -- 0x00041680 SB
        do local a = S.R8 + (35)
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
        -- 0x00041684 SRLI
        S.R7 = BitAnd(EsoDoom.BitRShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00041688 SRLI
        S.R5 = BitAnd(EsoDoom.BitRShift(S.R12, 8), 0xFFFFFFFF)
        -- 0x0004168c SRLI
        S.R31 = BitAnd(EsoDoom.BitRShift(S.R13, 24), 0xFFFFFFFF)
        -- 0x00041690 SRLI
        S.R30 = BitAnd(EsoDoom.BitRShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00041694 SRLI
        S.R29 = BitAnd(EsoDoom.BitRShift(S.R13, 8), 0xFFFFFFFF)
        -- 0x00041698 SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x0004169c SRLI
        S.R28 = BitAnd(EsoDoom.BitRShift(S.R14, 24), 0xFFFFFFFF)
        -- 0x000416a0 SRLI
        S.R6 = BitAnd(EsoDoom.BitRShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x000416a4 SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R14, 8), 0xFFFFFFFF)
        -- 0x000416a8 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R15, 24), 0xFFFFFFFF)
        -- 0x000416ac SRLI
        S.R13 = BitAnd(EsoDoom.BitRShift(S.R15, 8), 0xFFFFFFFF)
        -- 0x000416b0 SB
        do local a = S.R8 + (41)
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
        -- 0x000416b4 SB
        do local a = S.R8 + (29)
          local v = S.R7; local m = a % 4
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
        -- 0x000416b8 SB
        do local a = S.R8 + (30)
          local v = S.R5; local m = a % 4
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
        -- 0x000416bc SB
        do local a = S.R8 + (32)
          local v = S.R31; local m = a % 4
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
        -- 0x000416c0 SB
        do local a = S.R8 + (33)
          local v = S.R30; local m = a % 4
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
        -- 0x000416c4 SB
        do local a = S.R8 + (34)
          local v = S.R29; local m = a % 4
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
        -- 0x000416c8 SB
        do local a = S.R8 + (39)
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
        -- 0x000416cc SB
        do local a = S.R8 + (36)
          local v = S.R28; local m = a % 4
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
        -- 0x000416d0 SB
        do local a = S.R8 + (37)
          local v = S.R6; local m = a % 4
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
        -- 0x000416d4 SB
        do local a = S.R8 + (38)
          local v = S.R17; local m = a % 4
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
        -- 0x000416d8 SB
        do local a = S.R8 + (43)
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
        -- 0x000416dc SB
        do local a = S.R8 + (40)
          local v = S.R16; local m = a % 4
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
        -- 0x000416e0 SB
        do local a = S.R8 + (42)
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
        -- 0x000416e4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000416e8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000416ec LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000416f0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000416f4 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000416f8 ADDI
        S.R10 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x000416fc LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00041700 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00041704 ADDI
        S.R12 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00041708 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x0004170c JAL
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x41644] = 51

EsoDoom.AotBlocks[0x41710] = function(S)
        -- 0x00041710 ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00041714 ADDI
        S.R14 = BitAnd((S.R0 + (-128)), 0xFFFFFFFF)
        -- 0x00041718 SB
        do local a = S.R15 + (24)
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
        -- 0x0004171c ADDI
        S.R15 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x00041720 ADDI
        S.R19 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x00041724 BEQ
        if S.R12 == S.R15 then S.pc = 0x415fc else S.pc = 0x41728 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41710] = 6

EsoDoom.AotBlocks[0x41728] = function(S)
        -- 0x00041728 ADDI
        S.R15 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x0004172c ADDI
        S.R10 = BitAnd((S.R12 + (24)), 0xFFFFFFFF)
        -- 0x00041730 ADD
        S.R10 = BitAnd((S.R8 + S.R10), 0xFFFFFFFF)
        -- 0x00041734 SUB
        S.R12 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00041738 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004173c JAL
        S.R1 = 0x41740
        S.pc = 0x547f8
        return
end
EsoDoom.AotBlockInsnCounts[0x41728] = 6

EsoDoom.AotBlocks[0x41740] = function(S)
        -- 0x00041740 ADDI
        S.R15 = BitAnd((S.R0 + (56)), 0xFFFFFFFF)
        -- 0x00041744 SW
        S.mem[(S.R8 + (88))] = S.R15
        -- 0x00041748 JAL
        S.pc = 0x415fc
        return
end
EsoDoom.AotBlockInsnCounts[0x41740] = 3

EsoDoom.AotBlocks[0x4174c] = function(S)
        -- 0x0004174c ADDI
        S.R19 = BitAnd((S.R11 + (24)), 0xFFFFFFFF)
        -- 0x00041750 ADDI
        S.R11 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00041754 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00041758 JAL
        S.R1 = 0x4175c
        S.pc = 0x3f9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x4174c] = 4

EsoDoom.AotBlocks[0x4175c] = function(S)
        -- 0x0004175c LW
        S.R9 = S.mem[(S.R8 + (20))] or 0
        -- 0x00041760 ADDI
        S.R15 = BitAnd((S.R0 + (-128)), 0xFFFFFFFF)
        -- 0x00041764 SB
        do local a = S.R8 + (24)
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
        -- 0x00041768 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x0004176c SRLI
        S.R15 = BitAnd(EsoDoom.BitRShift(S.R9, 26), 0xFFFFFFFF)
        -- 0x00041770 SLLI
        S.R18 = BitAnd((S.R9 * 64), 0xFFFFFFFF)
        -- 0x00041774 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00041778 SRLI
        S.R18 = BitAnd(EsoDoom.BitRShift(S.R18, 29), 0xFFFFFFFF)
        -- 0x0004177c SW
        S.mem[(S.R8 + (20))] = S.R9
        -- 0x00041780 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R15), 0xFFFFFFFF)
        -- 0x00041784 SLLI
        S.R9 = BitAnd((S.R9 * 512), 0xFFFFFFFF)
        -- 0x00041788 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004178c JAL
        S.pc = 0x41728
        return
end
EsoDoom.AotBlockInsnCounts[0x4175c] = 13

EsoDoom.AotBlocks[0x41790] = function(S)
        -- 0x00041790 ADDI
        S.R15 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x00041794 ADDI
        S.R19 = BitAnd((S.R8 + (24)), 0xFFFFFFFF)
        -- 0x00041798 BNE
        if S.R12 ~= S.R15 then S.pc = 0x415ec else S.pc = 0x4179c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41790] = 3

EsoDoom.AotBlocks[0x4179c] = function(S)
        -- 0x0004179c JAL
        S.pc = 0x415c8
        return
end
EsoDoom.AotBlockInsnCounts[0x4179c] = 1

EsoDoom.AotBlocks[0x417a0] = function(S)
        -- 0x000417a0 SLLI
        S.R13 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x000417a4 SRLI
        S.R14 = BitAnd(EsoDoom.BitRShift(S.R13, 24), 0xFFFFFFFF)
        -- 0x000417a8 SLLI
        S.R13 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x000417ac ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x000417b0 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x000417b4 SH
        do local a = S.R2 + (30)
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
        -- 0x000417b8 LW
        S.R14 = S.mem[(S.R10 + (88))] or 0
        -- 0x000417bc SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R11, 24), 0xFFFFFFFF)
        -- 0x000417c0 SRLI
        S.R16 = BitAnd(EsoDoom.BitRShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x000417c4 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000417c8 SB
        do local a = S.R2 + (28)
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
        -- 0x000417cc SB
        do local a = S.R2 + (29)
          local v = S.R16; local m = a % 4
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
        -- 0x000417d0 ADDI
        S.R13 = BitAnd((S.R0 + (64)), 0xFFFFFFFF)
        -- 0x000417d4 ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000417d8 BEQ
        if S.R14 == S.R13 then S.pc = 0x41854 else S.pc = 0x417dc end
        return
end
EsoDoom.AotBlockInsnCounts[0x417a0] = 15

EsoDoom.AotBlocks[0x417dc] = function(S)
        -- 0x000417dc BEQ
        if S.R14 == S.R0 then S.pc = 0x41870 else S.pc = 0x417e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x417dc] = 1

EsoDoom.AotBlocks[0x417e0] = function(S)
        -- 0x000417e0 ADDI
        S.R6 = BitAnd((S.R0 + (63)), 0xFFFFFFFF)
        -- 0x000417e4 BLT
        do local a = S.R6; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x418a8 else S.pc = 0x417e8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x417e0] = 2

EsoDoom.AotBlocks[0x417e8] = function(S)
        -- 0x000417e8 ADD
        S.R6 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x000417ec SB
        do local a = S.R6 + (24)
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
        -- 0x000417f0 ADDI
        S.R12 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000417f4 BEQ
        if S.R12 == S.R13 then S.pc = 0x41904 else S.pc = 0x417f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x417e8] = 4

EsoDoom.AotBlocks[0x417f8] = function(S)
        -- 0x000417f8 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x000417fc SB
        do local a = S.R12 + (24)
          local v = S.R16; local m = a % 4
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
        -- 0x00041800 ADDI
        S.R12 = BitAnd((S.R14 + (2)), 0xFFFFFFFF)
        -- 0x00041804 BEQ
        if S.R12 == S.R13 then S.pc = 0x418b4 else S.pc = 0x41808 end
        return
end
EsoDoom.AotBlockInsnCounts[0x417f8] = 4

EsoDoom.AotBlocks[0x41808] = function(S)
        -- 0x00041808 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x0004180c SRLI
        S.R17 = BitAnd(EsoDoom.BitRShift(S.R11, 8), 0xFFFFFFFF)
        -- 0x00041810 SB
        do local a = S.R12 + (24)
          local v = S.R17; local m = a % 4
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
        -- 0x00041814 ADDI
        S.R12 = BitAnd((S.R14 + (3)), 0xFFFFFFFF)
        -- 0x00041818 BEQ
        if S.R12 == S.R13 then S.pc = 0x41934 else S.pc = 0x4181c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41808] = 5

EsoDoom.AotBlocks[0x4181c] = function(S)
        -- 0x0004181c ADDI
        S.R14 = BitAnd((S.R14 + (4)), 0xFFFFFFFF)
        -- 0x00041820 SW
        S.mem[(S.R10 + (88))] = S.R14
        -- 0x00041824 ADD
        S.R12 = BitAnd((S.R10 + S.R12), 0xFFFFFFFF)
        -- 0x00041828 SB
        do local a = S.R12 + (24)
          local v = S.R11; local m = a % 4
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
        -- 0x0004182c BNE
        if S.R14 ~= S.R13 then S.pc = 0x418a8 else S.pc = 0x41830 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4181c] = 5

EsoDoom.AotBlocks[0x41830] = function(S)
        -- 0x00041830 ADDI
        S.R11 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x00041834 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x00041838 JAL
        S.R1 = 0x4183c
        S.pc = 0x3f9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x41830] = 3

EsoDoom.AotBlocks[0x4183c] = function(S)
        -- 0x0004183c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041840 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x00041844 SW
        S.mem[(S.R15 + (88))] = S.R0
        -- 0x00041848 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004184c SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x00041850 JAL
        S.pc = 0x418a8
        return
end
EsoDoom.AotBlockInsnCounts[0x4183c] = 6

EsoDoom.AotBlocks[0x41854] = function(S)
        -- 0x00041854 ADDI
        S.R11 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x00041858 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004185c JAL
        S.R1 = 0x41860
        S.pc = 0x3f9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x41854] = 3

EsoDoom.AotBlocks[0x41860] = function(S)
        -- 0x00041860 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041864 LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x00041868 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x0004186c SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x00041870 LHU
        do local a = S.R2 + (28); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R12 = h end
        -- 0x00041874 ADDI
        S.R13 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x00041878 ADDI
        S.R14 = BitAnd((S.R2 + (30)), 0xFFFFFFFF)
        -- 0x0004187c SH
        do local a = S.R15 + (24)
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
        -- 0x00041880 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00041884 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041888 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0004188c SW
        S.mem[(S.R15 + (88))] = S.R14
        -- 0x00041890 SB
        do local a = S.R15 + (26)
          local v = S.R11; local m = a % 4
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
        -- 0x00041894 BEQ
        if S.R12 == S.R14 then S.pc = 0x418a8 else S.pc = 0x41898 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41860] = 14

EsoDoom.AotBlocks[0x41870] = function(S)
        -- 0x00041870 LHU
        do local a = S.R2 + (28); local m = a % 4
          local h
          if m == 3 then
            local p1 = math.floor((S.mem[a-3] or 0) / 16777216)
            local p2 = ((S.mem[a+1] or 0) % 256) * 256
            h = p1 + p2
          else
            h = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 65536
          end
          S.R12 = h end
        -- 0x00041874 ADDI
        S.R13 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x00041878 ADDI
        S.R14 = BitAnd((S.R2 + (30)), 0xFFFFFFFF)
        -- 0x0004187c SH
        do local a = S.R15 + (24)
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
        -- 0x00041880 ADDI
        S.R12 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00041884 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041888 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0004188c SW
        S.mem[(S.R15 + (88))] = S.R14
        -- 0x00041890 SB
        do local a = S.R15 + (26)
          local v = S.R11; local m = a % 4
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
        -- 0x00041894 BEQ
        if S.R12 == S.R14 then S.pc = 0x418a8 else S.pc = 0x41898 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41870] = 10

EsoDoom.AotBlocks[0x41884] = function(S)
        -- 0x00041884 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041888 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0004188c SW
        S.mem[(S.R15 + (88))] = S.R14
        -- 0x00041890 SB
        do local a = S.R15 + (26)
          local v = S.R11; local m = a % 4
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
        -- 0x00041894 BEQ
        if S.R12 == S.R14 then S.pc = 0x418a8 else S.pc = 0x41898 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41884] = 5

EsoDoom.AotBlocks[0x41898] = function(S)
        -- 0x00041898 LBU
        do local a = S.R13 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004189c ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x000418a0 SW
        S.mem[(S.R15 + (88))] = S.R13
        -- 0x000418a4 SB
        do local a = S.R15 + (27)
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
        -- 0x000418a8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000418ac ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000418b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41898] = 7

EsoDoom.AotBlocks[0x418a8] = function(S)
        -- 0x000418a8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000418ac ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000418b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x418a8] = 3

EsoDoom.AotBlocks[0x418b4] = function(S)
        -- 0x000418b4 ADDI
        S.R11 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x000418b8 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x000418bc JAL
        S.R1 = 0x418c0
        S.pc = 0x3f9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x418b4] = 3

EsoDoom.AotBlocks[0x418c0] = function(S)
        -- 0x000418c0 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000418c4 LBU
        do local a = S.R2 + (30); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000418c8 ADDI
        S.R13 = BitAnd((S.R2 + (30)), 0xFFFFFFFF)
        -- 0x000418cc LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x000418d0 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000418d4 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x000418d8 SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x000418dc ADDI
        S.R14 = BitAnd((S.R2 + (31)), 0xFFFFFFFF)
        -- 0x000418e0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000418e4 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000418e8 SB
        do local a = S.R15 + (24)
          local v = S.R11; local m = a % 4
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
        -- 0x000418ec SB
        do local a = S.R15 + (25)
          local v = S.R10; local m = a % 4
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
        -- 0x000418f0 SW
        S.mem[(S.R15 + (88))] = S.R14
        -- 0x000418f4 BEQ
        if S.R12 == S.R14 then S.pc = 0x418a8 else S.pc = 0x418f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x418c0] = 14

EsoDoom.AotBlocks[0x418e0] = function(S)
        -- 0x000418e0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000418e4 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000418e8 SB
        do local a = S.R15 + (24)
          local v = S.R11; local m = a % 4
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
        -- 0x000418ec SB
        do local a = S.R15 + (25)
          local v = S.R10; local m = a % 4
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
        -- 0x000418f0 SW
        S.mem[(S.R15 + (88))] = S.R14
        -- 0x000418f4 BEQ
        if S.R12 == S.R14 then S.pc = 0x418a8 else S.pc = 0x418f8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x418e0] = 6

EsoDoom.AotBlocks[0x418f8] = function(S)
        -- 0x000418f8 ADD
        S.R14 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000418fc ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00041900 JAL
        S.pc = 0x41884
        return
end
EsoDoom.AotBlockInsnCounts[0x418f8] = 3

EsoDoom.AotBlocks[0x41904] = function(S)
        -- 0x00041904 ADDI
        S.R11 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x00041908 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004190c JAL
        S.R1 = 0x41910
        S.pc = 0x3f9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x41904] = 3

EsoDoom.AotBlocks[0x41910] = function(S)
        -- 0x00041910 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041914 LBU
        do local a = S.R2 + (29); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041918 ADDI
        S.R13 = BitAnd((S.R2 + (29)), 0xFFFFFFFF)
        -- 0x0004191c LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x00041920 ADDI
        S.R12 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00041924 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00041928 SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x0004192c ADDI
        S.R14 = BitAnd((S.R2 + (30)), 0xFFFFFFFF)
        -- 0x00041930 JAL
        S.pc = 0x418e0
        return
end
EsoDoom.AotBlockInsnCounts[0x41910] = 9

EsoDoom.AotBlocks[0x41934] = function(S)
        -- 0x00041934 ADDI
        S.R11 = BitAnd((S.R10 + (24)), 0xFFFFFFFF)
        -- 0x00041938 SW
        S.mem[(S.R2 + (12))] = S.R10
        -- 0x0004193c JAL
        S.R1 = 0x41940
        S.pc = 0x3f9fc
        return
end
EsoDoom.AotBlockInsnCounts[0x41934] = 3

EsoDoom.AotBlocks[0x41940] = function(S)
        -- 0x00041940 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041944 LBU
        do local a = S.R2 + (31); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041948 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004194c LW
        S.R14 = S.mem[(S.R15 + (20))] or 0
        -- 0x00041950 SW
        S.mem[(S.R15 + (88))] = S.R12
        -- 0x00041954 SB
        do local a = S.R15 + (24)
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
        -- 0x00041958 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x0004195c SW
        S.mem[(S.R15 + (20))] = S.R14
        -- 0x00041960 JAL
        S.pc = 0x418a8
        return
end
EsoDoom.AotBlockInsnCounts[0x41940] = 9

EsoDoom.AotBlocks[0x41964] = function(S)
        -- 0x00041964 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00041968 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x0004196c ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00041970 ADDI
        S.R10 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00041974 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00041978 SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x0004197c JAL
        S.R1 = 0x41980
        S.pc = 0x549fc
        return
end
EsoDoom.AotBlockInsnCounts[0x41964] = 7

EsoDoom.AotBlocks[0x41980] = function(S)
        -- 0x00041980 ADDI
        S.R12 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00041984 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00041988 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x0004198c LW
        S.R11 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041990 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00041994 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00041998 JAL
        S.pc = 0x4135c
        return
end
EsoDoom.AotBlockInsnCounts[0x41980] = 7

EsoDoom.AotBlocks[0x4199c] = function(S)
        -- 0x0004199c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000419a0 LUI
        S.R15 = 0x64000
        -- 0x000419a4 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000419a8 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000419ac ADDI
        S.R10 = BitAnd((S.R15 + (1888)), 0xFFFFFFFF)
        -- 0x000419b0 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000419b4 JAL
        S.R1 = 0x419b8
        S.pc = 0x1c0c8
        return
end
EsoDoom.AotBlockInsnCounts[0x4199c] = 7

EsoDoom.AotBlocks[0x419b8] = function(S)
        -- 0x000419b8 BEQ
        if S.R10 == S.R0 then S.pc = 0x419c8 else S.pc = 0x419bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x419b8] = 1

EsoDoom.AotBlocks[0x419bc] = function(S)
        -- 0x000419bc LW
        S.R10 = S.mem[(S.R3 + (452))] or 0
        -- 0x000419c0 ADDI
        S.R14 = BitAnd((S.R0 + (31)), 0xFFFFFFFF)
        -- 0x000419c4 BGE
        do local a = S.R14; local b = S.R10
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x419d8 else S.pc = 0x419c8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x419bc] = 3

EsoDoom.AotBlocks[0x419c8] = function(S)
        -- 0x000419c8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000419cc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000419d0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x000419d4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x419c8] = 4

EsoDoom.AotBlocks[0x419d8] = function(S)
        -- 0x000419d8 ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000419dc MUL
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R10 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000419e0 LUI
        S.R14 = 0x4ca000
        -- 0x000419e4 ADDI
        S.R14 = BitAnd((S.R14 + (-1108)), 0xFFFFFFFF)
        -- 0x000419e8 ADDI
        S.R11 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000419ec ADD
        S.R10 = BitAnd((S.R14 + S.R10), 0xFFFFFFFF)
        -- 0x000419f0 JAL
        S.R1 = 0x419f4
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x419d8] = 7

EsoDoom.AotBlocks[0x419f4] = function(S)
        -- 0x000419f4 LW
        S.R14 = S.mem[(S.R3 + (452))] or 0
        -- 0x000419f8 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000419fc LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00041a00 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00041a04 SW
        S.mem[(S.R3 + (452))] = S.R14
        -- 0x00041a08 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00041a0c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x419f4] = 7

EsoDoom.AotBlocks[0x41a10] = function(S)
        -- 0x00041a10 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41a10] = 1

EsoDoom.AotBlocks[0x41a14] = function(S)
        -- 0x00041a14 LUI
        S.R10 = 0x6a000
        -- 0x00041a18 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00041a1c ADDI
        S.R10 = BitAnd((S.R10 + (-476)), 0xFFFFFFFF)
        -- 0x00041a20 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00041a24 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00041a28 JAL
        S.R1 = 0x41a2c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x41a14] = 6

EsoDoom.AotBlocks[0x41a24] = function(S)
        -- 0x00041a24 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00041a28 JAL
        S.R1 = 0x41a2c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x41a24] = 2

EsoDoom.AotBlocks[0x41a2c] = function(S)
        -- 0x00041a2c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041a30 SW
        S.mem[(S.R3 + (456))] = S.R10
        -- 0x00041a34 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00041a38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41a2c] = 4

EsoDoom.AotBlocks[0x41a3c] = function(S)
        -- 0x00041a3c SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00041a40 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x00041a44 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00041a48 SW
        S.mem[(S.R10 + (24))] = S.R13
        -- 0x00041a4c SW
        S.mem[(S.R10 + (16))] = S.R14
        -- 0x00041a50 SW
        S.mem[(S.R10 + (20))] = S.R15
        -- 0x00041a54 SW
        S.mem[(S.R10 + (8))] = S.R16
        -- 0x00041a58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41a3c] = 8

EsoDoom.AotBlocks[0x41a5c] = function(S)
        -- 0x00041a5c LW
        S.R15 = S.mem[(S.R10 + (24))] or 0
        -- 0x00041a60 LW
        S.R14 = S.mem[(S.R10 + (16))] or 0
        -- 0x00041a64 ADDI
        S.R2 = BitAnd((S.R2 + (-64)), 0xFFFFFFFF)
        -- 0x00041a68 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041a6c SW
        S.mem[(S.R2 + (48))] = S.R18
        -- 0x00041a70 SW
        S.mem[(S.R2 + (40))] = S.R20
        -- 0x00041a74 SW
        S.mem[(S.R2 + (36))] = S.R21
        -- 0x00041a78 SW
        S.mem[(S.R2 + (32))] = S.R22
        -- 0x00041a7c SW
        S.mem[(S.R2 + (60))] = S.R1
        -- 0x00041a80 SW
        S.mem[(S.R2 + (52))] = S.R9
        -- 0x00041a84 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R18 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041a88 LW
        S.R20 = S.mem[(S.R14 + (0))] or 0
        -- 0x00041a8c LBU
        do local a = S.R15 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041a90 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041a94 LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041a98 SLLI
        S.R18 = BitAnd((S.R18 * 256), 0xFFFFFFFF)
        -- 0x00041a9c SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00041aa0 OR
        S.R18 = BitAnd(EsoDoom.BitOr(S.R18, S.R13), 0xFFFFFFFF)
        -- 0x00041aa4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00041aa8 SLLI
        S.R18 = BitAnd((S.R18 * 65536), 0xFFFFFFFF)
        -- 0x00041aac SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00041ab0 SW
        S.mem[(S.R10 + (12))] = S.R20
        -- 0x00041ab4 LW
        S.R21 = S.mem[(S.R10 + (8))] or 0
        -- 0x00041ab8 ADDI
        S.R22 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00041abc SRAI
        S.R18 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R18, 16), 0xFFFFFFFF)
        -- 0x00041ac0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00041ac4 BLT
        do local a = S.R20; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x41b9c else S.pc = 0x41ac8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41a5c] = 27

EsoDoom.AotBlocks[0x41ac8] = function(S)
        -- 0x00041ac8 MUL
        do local a = S.R21; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00041acc LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x00041ad0 LW
        S.R16 = S.mem[(S.R22 + (4))] or 0
        -- 0x00041ad4 ADDI
        S.R12 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x00041ad8 ADDI
        S.R9 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00041adc SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00041ae0 BGE
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x41bcc else S.pc = 0x41ae4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41ac8] = 7

EsoDoom.AotBlocks[0x41ae4] = function(S)
        -- 0x00041ae4 LW
        S.R12 = S.mem[(S.R3 + (544))] or 0
        -- 0x00041ae8 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00041aec ADDI
        S.R11 = BitAnd((S.R16 + (-168)), 0xFFFFFFFF)
        -- 0x00041af0 JAL
        S.R1 = 0x41af4
        S.pc = 0x43924
        return
end
EsoDoom.AotBlockInsnCounts[0x41ae4] = 4

EsoDoom.AotBlocks[0x41af4] = function(S)
        -- 0x00041af4 ADDI
        S.R15 = BitAnd((S.R0 + (1994)), 0xFFFFFFFF)
        -- 0x00041af8 BEQ
        if S.R9 == S.R15 then S.pc = 0x41b7c else S.pc = 0x41afc end
        return
end
EsoDoom.AotBlockInsnCounts[0x41af4] = 2

EsoDoom.AotBlocks[0x41afc] = function(S)
        -- 0x00041afc SW
        S.mem[(S.R2 + (28))] = S.R23
        -- 0x00041b00 LW
        S.R23 = S.mem[(S.R22 + (0))] or 0
        -- 0x00041b04 BEQ
        if S.R9 == S.R0 then S.pc = 0x41bf8 else S.pc = 0x41b08 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41afc] = 3

EsoDoom.AotBlocks[0x41b08] = function(S)
        -- 0x00041b08 SW
        S.mem[(S.R2 + (44))] = S.R19
        -- 0x00041b0c LUI
        S.R19 = 0x66666000
        -- 0x00041b10 SW
        S.mem[(S.R2 + (56))] = S.R8
        -- 0x00041b14 ADDI
        S.R19 = BitAnd((S.R19 + (1639)), 0xFFFFFFFF)
        -- 0x00041b18 JAL
        S.pc = 0x41b64
        return
end
EsoDoom.AotBlockInsnCounts[0x41b08] = 5

EsoDoom.AotBlocks[0x41b1c] = function(S)
        -- 0x00041b1c MULH
        do local a = S.R9; local b = S.R19
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R8 = math.floor(p / 0x100000000) end
        -- 0x00041b20 LW
        S.R14 = S.mem[(S.R22 + (24))] or 0
        -- 0x00041b24 LW
        S.R11 = S.mem[(S.R22 + (4))] or 0
        -- 0x00041b28 SUB
        S.R23 = BitAnd((S.R23 - S.R18), 0xFFFFFFFF)
        -- 0x00041b2c ADDI
        S.R10 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00041b30 ADDI
        S.R21 = BitAnd((S.R21 + (-1)), 0xFFFFFFFF)
        -- 0x00041b34 SRAI
        S.R8 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R8, 2), 0xFFFFFFFF)
        -- 0x00041b38 SUB
        S.R8 = BitAnd((S.R8 - S.R15), 0xFFFFFFFF)
        -- 0x00041b3c SLLI
        S.R15 = BitAnd((S.R8 * 4), 0xFFFFFFFF)
        -- 0x00041b40 ADD
        S.R15 = BitAnd((S.R15 + S.R8), 0xFFFFFFFF)
        -- 0x00041b44 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00041b48 SUB
        S.R15 = BitAnd((S.R9 - S.R15), 0xFFFFFFFF)
        -- 0x00041b4c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00041b50 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041b54 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041b58 ADDI
        S.R9 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00041b5c JAL
        S.R1 = 0x41b60
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x41b1c] = 17

EsoDoom.AotBlocks[0x41b60] = function(S)
        -- 0x00041b60 BEQ
        if S.R8 == S.R0 then S.pc = 0x41b6c else S.pc = 0x41b64 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41b60] = 1

EsoDoom.AotBlocks[0x41b64] = function(S)
        -- 0x00041b64 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R9, 31), 0xFFFFFFFF)
        -- 0x00041b68 BNE
        if S.R21 ~= S.R0 then S.pc = 0x41b1c else S.pc = 0x41b6c end
        return
end
EsoDoom.AotBlockInsnCounts[0x41b64] = 2

EsoDoom.AotBlocks[0x41b6c] = function(S)
        -- 0x00041b6c LW
        S.R8 = S.mem[(S.R2 + (56))] or 0
        -- 0x00041b70 LW
        S.R19 = S.mem[(S.R2 + (44))] or 0
        -- 0x00041b74 BLT
        do local a = S.R20; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x41c10 else S.pc = 0x41b78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41b6c] = 3

EsoDoom.AotBlocks[0x41b78] = function(S)
        -- 0x00041b78 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00041b7c LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00041b80 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00041b84 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00041b88 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00041b8c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00041b90 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00041b94 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00041b98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41b78] = 9

EsoDoom.AotBlocks[0x41b7c] = function(S)
        -- 0x00041b7c LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00041b80 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00041b84 LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00041b88 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00041b8c LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00041b90 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00041b94 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00041b98 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41b7c] = 8

EsoDoom.AotBlocks[0x41b9c] = function(S)
        -- 0x00041b9c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00041ba0 BEQ
        if S.R21 == S.R15 then S.pc = 0x41c58 else S.pc = 0x41ba4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41b9c] = 2

EsoDoom.AotBlocks[0x41ba4] = function(S)
        -- 0x00041ba4 ADDI
        S.R15 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00041ba8 BEQ
        if S.R21 == S.R15 then S.pc = 0x41c40 else S.pc = 0x41bac end
        return
end
EsoDoom.AotBlockInsnCounts[0x41ba4] = 2

EsoDoom.AotBlocks[0x41bac] = function(S)
        -- 0x00041bac ADDI
        S.R9 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00041bb0 SUB
        S.R9 = BitAnd((S.R0 - S.R9), 0xFFFFFFFF)
        -- 0x00041bb4 MUL
        do local a = S.R21; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00041bb8 LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x00041bbc LW
        S.R16 = S.mem[(S.R22 + (4))] or 0
        -- 0x00041bc0 ADDI
        S.R12 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x00041bc4 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00041bc8 BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x41ae4 else S.pc = 0x41bcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41bac] = 8

EsoDoom.AotBlocks[0x41bb0] = function(S)
        -- 0x00041bb0 SUB
        S.R9 = BitAnd((S.R0 - S.R9), 0xFFFFFFFF)
        -- 0x00041bb4 MUL
        do local a = S.R21; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00041bb8 LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x00041bbc LW
        S.R16 = S.mem[(S.R22 + (4))] or 0
        -- 0x00041bc0 ADDI
        S.R12 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x00041bc4 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00041bc8 BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x41ae4 else S.pc = 0x41bcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41bb0] = 7

EsoDoom.AotBlocks[0x41bb4] = function(S)
        -- 0x00041bb4 MUL
        do local a = S.R21; local b = S.R18
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R13 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x00041bb8 LW
        S.R15 = S.mem[(S.R22 + (0))] or 0
        -- 0x00041bbc LW
        S.R16 = S.mem[(S.R22 + (4))] or 0
        -- 0x00041bc0 ADDI
        S.R12 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x00041bc4 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x00041bc8 BLT
        do local a = S.R12; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x41ae4 else S.pc = 0x41bcc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41bb4] = 6

EsoDoom.AotBlocks[0x41bcc] = function(S)
        -- 0x00041bcc LUI
        S.R10 = 0x6a000
        -- 0x00041bd0 ADDI
        S.R10 = BitAnd((S.R10 + (-464)), 0xFFFFFFFF)
        -- 0x00041bd4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00041bd8 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x00041bdc SW
        S.mem[(S.R2 + (4))] = S.R13
        -- 0x00041be0 JAL
        S.R1 = 0x41be4
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x41bcc] = 6

EsoDoom.AotBlocks[0x41be4] = function(S)
        -- 0x00041be4 LW
        S.R16 = S.mem[(S.R22 + (4))] or 0
        -- 0x00041be8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041bec LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00041bf0 LW
        S.R13 = S.mem[(S.R2 + (4))] or 0
        -- 0x00041bf4 JAL
        S.pc = 0x41ae4
        return
end
EsoDoom.AotBlockInsnCounts[0x41be4] = 5

EsoDoom.AotBlocks[0x41bf8] = function(S)
        -- 0x00041bf8 LW
        S.R15 = S.mem[(S.R22 + (24))] or 0
        -- 0x00041bfc LW
        S.R11 = S.mem[(S.R22 + (4))] or 0
        -- 0x00041c00 SUB
        S.R10 = BitAnd((S.R23 - S.R18), 0xFFFFFFFF)
        -- 0x00041c04 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041c08 JAL
        S.R1 = 0x41c0c
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x41bf8] = 5

EsoDoom.AotBlocks[0x41c0c] = function(S)
        -- 0x00041c0c BGE
        do local a = S.R20; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x41b78 else S.pc = 0x41c10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41c0c] = 1

EsoDoom.AotBlocks[0x41c10] = function(S)
        -- 0x00041c10 LW
        S.R11 = S.mem[(S.R22 + (4))] or 0
        -- 0x00041c14 LW
        S.R1 = S.mem[(S.R2 + (60))] or 0
        -- 0x00041c18 LW
        S.R9 = S.mem[(S.R2 + (52))] or 0
        -- 0x00041c1c LW
        S.R18 = S.mem[(S.R2 + (48))] or 0
        -- 0x00041c20 LW
        S.R20 = S.mem[(S.R2 + (40))] or 0
        -- 0x00041c24 LW
        S.R21 = S.mem[(S.R2 + (36))] or 0
        -- 0x00041c28 LW
        S.R22 = S.mem[(S.R2 + (32))] or 0
        -- 0x00041c2c LW
        S.R12 = S.mem[(S.R3 + (456))] or 0
        -- 0x00041c30 ADDI
        S.R10 = BitAnd((S.R23 + (-8)), 0xFFFFFFFF)
        -- 0x00041c34 LW
        S.R23 = S.mem[(S.R2 + (28))] or 0
        -- 0x00041c38 ADDI
        S.R2 = BitAnd((S.R2 + (64)), 0xFFFFFFFF)
        -- 0x00041c3c JAL
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x41c10] = 12

EsoDoom.AotBlocks[0x41c40] = function(S)
        -- 0x00041c40 ADDI
        S.R15 = BitAnd((S.R0 + (-99)), 0xFFFFFFFF)
        -- 0x00041c44 ADDI
        S.R9 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00041c48 BGE
        do local a = S.R20; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x41bb0 else S.pc = 0x41c4c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41c40] = 3

EsoDoom.AotBlocks[0x41c4c] = function(S)
        -- 0x00041c4c ADDI
        S.R9 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00041c50 SUB
        S.R9 = BitAnd((S.R0 - S.R9), 0xFFFFFFFF)
        -- 0x00041c54 JAL
        S.pc = 0x41bb4
        return
end
EsoDoom.AotBlockInsnCounts[0x41c4c] = 3

EsoDoom.AotBlocks[0x41c58] = function(S)
        -- 0x00041c58 ADDI
        S.R15 = BitAnd((S.R0 + (-9)), 0xFFFFFFFF)
        -- 0x00041c5c ADDI
        S.R9 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00041c60 BLT
        do local a = S.R20; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x41c4c else S.pc = 0x41c64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41c58] = 3

EsoDoom.AotBlocks[0x41c64] = function(S)
        -- 0x00041c64 SUB
        S.R9 = BitAnd((S.R0 - S.R9), 0xFFFFFFFF)
        -- 0x00041c68 JAL
        S.pc = 0x41bb4
        return
end
EsoDoom.AotBlockInsnCounts[0x41c64] = 2

EsoDoom.AotBlocks[0x41c6c] = function(S)
        -- 0x00041c6c LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x00041c70 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041c74 BNE
        if S.R15 ~= S.R0 then S.pc = 0x41c7c else S.pc = 0x41c78 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41c6c] = 3

EsoDoom.AotBlocks[0x41c78] = function(S)
        -- 0x00041c78 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41c78] = 1

EsoDoom.AotBlocks[0x41c7c] = function(S)
        -- 0x00041c7c JAL
        S.pc = 0x41a5c
        return
end
EsoDoom.AotBlockInsnCounts[0x41c7c] = 1

EsoDoom.AotBlocks[0x41c80] = function(S)
        -- 0x00041c80 ADDI
        S.R17 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00041c84 SW
        S.mem[(S.R10 + (12))] = S.R0
        -- 0x00041c88 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x00041c8c SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00041c90 SW
        S.mem[(S.R10 + (24))] = S.R13
        -- 0x00041c94 SW
        S.mem[(S.R10 + (16))] = S.R14
        -- 0x00041c98 SW
        S.mem[(S.R10 + (20))] = S.R15
        -- 0x00041c9c SW
        S.mem[(S.R10 + (32))] = S.R16
        -- 0x00041ca0 SW
        S.mem[(S.R10 + (8))] = S.R17
        -- 0x00041ca4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41c80] = 10

EsoDoom.AotBlocks[0x41ca8] = function(S)
        -- 0x00041ca8 LW
        S.R13 = S.mem[(S.R10 + (20))] or 0
        -- 0x00041cac ADDI
        S.R15 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00041cb0 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00041cb4 BNE
        if S.R11 ~= S.R0 then S.pc = 0x41cc0 else S.pc = 0x41cb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41ca8] = 4

EsoDoom.AotBlocks[0x41cb8] = function(S)
        -- 0x00041cb8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x41d0c else S.pc = 0x41cbc end
        return
end
EsoDoom.AotBlockInsnCounts[0x41cb8] = 1

EsoDoom.AotBlocks[0x41cbc] = function(S)
        -- 0x00041cbc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41cbc] = 1

EsoDoom.AotBlocks[0x41cc0] = function(S)
        -- 0x00041cc0 BEQ
        if S.R13 == S.R0 then S.pc = 0x41cbc else S.pc = 0x41cc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41cc0] = 1

EsoDoom.AotBlocks[0x41cc4] = function(S)
        -- 0x00041cc4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00041cc8 LW
        S.R12 = S.mem[(S.R10 + (32))] or 0
        -- 0x00041ccc SW
        S.mem[(S.R2 + (12))] = S.R11
        -- 0x00041cd0 LW
        S.R11 = S.mem[(S.R10 + (4))] or 0
        -- 0x00041cd4 LW
        S.R10 = S.mem[(S.R10 + (0))] or 0
        -- 0x00041cd8 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x00041cdc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00041ce0 JAL
        S.R1 = 0x41ce4
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x41cc4] = 8

EsoDoom.AotBlocks[0x41ce4] = function(S)
        -- 0x00041ce4 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00041ce8 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041cec LW
        S.R13 = S.mem[(S.R15 + (20))] or 0
        -- 0x00041cf0 LW
        S.R13 = S.mem[(S.R13 + (0))] or 0
        -- 0x00041cf4 BEQ
        if S.R13 == S.R0 then S.pc = 0x41d10 else S.pc = 0x41cf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41ce4] = 5

EsoDoom.AotBlocks[0x41cf8] = function(S)
        -- 0x00041cf8 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00041cfc ADDI
        S.R11 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00041d00 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00041d04 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00041d08 JAL
        S.pc = 0x41a5c
        return
end
EsoDoom.AotBlockInsnCounts[0x41cf8] = 5

EsoDoom.AotBlocks[0x41d0c] = function(S)
        -- 0x00041d0c JAL
        S.pc = 0x41a5c
        return
end
EsoDoom.AotBlockInsnCounts[0x41d0c] = 1

EsoDoom.AotBlocks[0x41d10] = function(S)
        -- 0x00041d10 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00041d14 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00041d18 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41d10] = 3

EsoDoom.AotBlocks[0x41d1c] = function(S)
        -- 0x00041d1c ADDI
        S.R16 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00041d20 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x00041d24 SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00041d28 SW
        S.mem[(S.R10 + (20))] = S.R13
        -- 0x00041d2c SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x00041d30 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00041d34 SW
        S.mem[(S.R10 + (8))] = S.R16
        -- 0x00041d38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41d1c] = 8

EsoDoom.AotBlocks[0x41d3c] = function(S)
        -- 0x00041d3c LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x00041d40 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041d44 BEQ
        if S.R15 == S.R0 then S.pc = 0x41e58 else S.pc = 0x41d48 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41d3c] = 3

EsoDoom.AotBlocks[0x41d48] = function(S)
        -- 0x00041d48 LW
        S.R15 = S.mem[(S.R10 + (12))] or 0
        -- 0x00041d4c LW
        S.R14 = S.mem[(S.R10 + (8))] or 0
        -- 0x00041d50 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041d54 BEQ
        if S.R14 == S.R15 then S.pc = 0x41e54 else S.pc = 0x41d58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41d48] = 4

EsoDoom.AotBlocks[0x41d58] = function(S)
        -- 0x00041d58 ADDI
        S.R13 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00041d5c BEQ
        if S.R15 == S.R13 then S.pc = 0x41e58 else S.pc = 0x41d60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41d58] = 2

EsoDoom.AotBlocks[0x41d60] = function(S)
        -- 0x00041d60 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00041d64 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00041d68 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00041d6c BEQ
        if S.R14 == S.R13 then S.pc = 0x41e18 else S.pc = 0x41d70 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41d60] = 4

EsoDoom.AotBlocks[0x41d70] = function(S)
        -- 0x00041d70 LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x00041d74 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00041d78 LW
        S.R16 = S.mem[(S.R10 + (4))] or 0
        -- 0x00041d7c ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00041d80 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041d84 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00041d88 ADDI
        S.R6 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x00041d8c LBU
        do local a = S.R14 + (7); local m = a % 4
          S.R10 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041d90 LBU
        do local a = S.R14 + (6); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041d94 LBU
        do local a = S.R14 + (5); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041d98 LBU
        do local a = S.R14 + (4); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041d9c SLLI
        S.R10 = BitAnd((S.R10 * 256), 0xFFFFFFFF)
        -- 0x00041da0 OR
        S.R10 = BitAnd(EsoDoom.BitOr(S.R10, S.R13), 0xFFFFFFFF)
        -- 0x00041da4 LBU
        do local a = S.R14 + (3); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041da8 LBU
        do local a = S.R14 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041dac SLLI
        S.R11 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x00041db0 LBU
        do local a = S.R14 + (0); local m = a % 4
          S.R29 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041db4 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R28), 0xFFFFFFFF)
        -- 0x00041db8 LBU
        do local a = S.R14 + (2); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041dbc SLLI
        S.R10 = BitAnd((S.R10 * 65536), 0xFFFFFFFF)
        -- 0x00041dc0 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00041dc4 SLLI
        S.R14 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00041dc8 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 16), 0xFFFFFFFF)
        -- 0x00041dcc SLLI
        S.R11 = BitAnd((S.R11 * 65536), 0xFFFFFFFF)
        -- 0x00041dd0 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00041dd4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00041dd8 SRAI
        S.R11 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R11, 16), 0xFFFFFFFF)
        -- 0x00041ddc SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00041de0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00041de4 SUB
        S.R16 = BitAnd((S.R16 - S.R10), 0xFFFFFFFF)
        -- 0x00041de8 SUB
        S.R15 = BitAnd((S.R15 - S.R11), 0xFFFFFFFF)
        -- 0x00041dec SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00041df0 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00041df4 BGE
        do local a = S.R6; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x41e5c else S.pc = 0x41df8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41d70] = 34

EsoDoom.AotBlocks[0x41df8] = function(S)
        -- 0x00041df8 LW
        S.R12 = S.mem[(S.R3 + (544))] or 0
        -- 0x00041dfc ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00041e00 ADDI
        S.R11 = BitAnd((S.R16 + (-168)), 0xFFFFFFFF)
        -- 0x00041e04 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00041e08 JAL
        S.R1 = 0x41e0c
        S.pc = 0x43924
        return
end
EsoDoom.AotBlockInsnCounts[0x41df8] = 5

EsoDoom.AotBlocks[0x41e0c] = function(S)
        -- 0x00041e0c LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041e10 LW
        S.R15 = S.mem[(S.R17 + (12))] or 0
        -- 0x00041e14 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041e18 LW
        S.R14 = S.mem[(S.R17 + (20))] or 0
        -- 0x00041e1c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00041e20 LW
        S.R11 = S.mem[(S.R17 + (4))] or 0
        -- 0x00041e24 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041e28 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041e2c LW
        S.R10 = S.mem[(S.R17 + (0))] or 0
        -- 0x00041e30 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00041e34 JAL
        S.R1 = 0x41e38
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x41e0c] = 11

EsoDoom.AotBlocks[0x41e18] = function(S)
        -- 0x00041e18 LW
        S.R14 = S.mem[(S.R17 + (20))] or 0
        -- 0x00041e1c SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00041e20 LW
        S.R11 = S.mem[(S.R17 + (4))] or 0
        -- 0x00041e24 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00041e28 LW
        S.R12 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041e2c LW
        S.R10 = S.mem[(S.R17 + (0))] or 0
        -- 0x00041e30 SW
        S.mem[(S.R2 + (12))] = S.R17
        -- 0x00041e34 JAL
        S.R1 = 0x41e38
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x41e18] = 8

EsoDoom.AotBlocks[0x41e38] = function(S)
        -- 0x00041e38 LW
        S.R17 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041e3c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00041e40 LW
        S.R15 = S.mem[(S.R17 + (12))] or 0
        -- 0x00041e44 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041e48 SW
        S.mem[(S.R17 + (8))] = S.R15
        -- 0x00041e4c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00041e50 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41e38] = 7

EsoDoom.AotBlocks[0x41e54] = function(S)
        -- 0x00041e54 BNE
        if S.R11 ~= S.R0 then S.pc = 0x41d58 else S.pc = 0x41e58 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41e54] = 1

EsoDoom.AotBlocks[0x41e58] = function(S)
        -- 0x00041e58 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41e58] = 1

EsoDoom.AotBlocks[0x41e5c] = function(S)
        -- 0x00041e5c LUI
        S.R10 = 0x6a000
        -- 0x00041e60 ADDI
        S.R10 = BitAnd((S.R10 + (-436)), 0xFFFFFFFF)
        -- 0x00041e64 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00041e68 SW
        S.mem[(S.R2 + (24))] = S.R14
        -- 0x00041e6c SW
        S.mem[(S.R2 + (20))] = S.R13
        -- 0x00041e70 SW
        S.mem[(S.R2 + (16))] = S.R16
        -- 0x00041e74 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00041e78 JAL
        S.R1 = 0x41e7c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x41e5c] = 8

EsoDoom.AotBlocks[0x41e7c] = function(S)
        -- 0x00041e7c LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00041e80 LW
        S.R14 = S.mem[(S.R2 + (24))] or 0
        -- 0x00041e84 LW
        S.R13 = S.mem[(S.R2 + (20))] or 0
        -- 0x00041e88 LW
        S.R16 = S.mem[(S.R2 + (16))] or 0
        -- 0x00041e8c LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041e90 JAL
        S.pc = 0x41df8
        return
end
EsoDoom.AotBlockInsnCounts[0x41e7c] = 6

EsoDoom.AotBlocks[0x41e94] = function(S)
        -- 0x00041e94 SW
        S.mem[(S.R10 + (8))] = S.R0
        -- 0x00041e98 SW
        S.mem[(S.R10 + (0))] = S.R11
        -- 0x00041e9c SW
        S.mem[(S.R10 + (4))] = S.R12
        -- 0x00041ea0 SW
        S.mem[(S.R10 + (20))] = S.R13
        -- 0x00041ea4 SW
        S.mem[(S.R10 + (12))] = S.R14
        -- 0x00041ea8 SW
        S.mem[(S.R10 + (16))] = S.R15
        -- 0x00041eac JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41e94] = 7

EsoDoom.AotBlocks[0x41eb0] = function(S)
        -- 0x00041eb0 LW
        S.R15 = S.mem[(S.R10 + (16))] or 0
        -- 0x00041eb4 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041eb8 BEQ
        if S.R15 == S.R0 then S.pc = 0x41f88 else S.pc = 0x41ebc end
        return
end
EsoDoom.AotBlockInsnCounts[0x41eb0] = 3

EsoDoom.AotBlocks[0x41ebc] = function(S)
        -- 0x00041ebc LW
        S.R14 = S.mem[(S.R10 + (12))] or 0
        -- 0x00041ec0 LW
        S.R15 = S.mem[(S.R10 + (8))] or 0
        -- 0x00041ec4 LW
        S.R6 = S.mem[(S.R14 + (0))] or 0
        -- 0x00041ec8 BEQ
        if S.R15 == S.R6 then S.pc = 0x41f84 else S.pc = 0x41ecc end
        return
end
EsoDoom.AotBlockInsnCounts[0x41ebc] = 4

EsoDoom.AotBlocks[0x41ecc] = function(S)
        -- 0x00041ecc LW
        S.R15 = S.mem[(S.R10 + (20))] or 0
        -- 0x00041ed0 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00041ed4 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00041ed8 LBU
        do local a = S.R15 + (7); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041edc LBU
        do local a = S.R15 + (6); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041ee0 LBU
        do local a = S.R15 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041ee4 SLLI
        S.R12 = BitAnd((S.R12 * 256), 0xFFFFFFFF)
        -- 0x00041ee8 OR
        S.R12 = BitAnd(EsoDoom.BitOr(S.R12, S.R14), 0xFFFFFFFF)
        -- 0x00041eec LBU
        do local a = S.R15 + (5); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041ef0 LBU
        do local a = S.R15 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041ef4 LBU
        do local a = S.R15 + (4); local m = a % 4
          S.R30 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041ef8 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R29 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041efc LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041f00 LW
        S.R16 = S.mem[(S.R10 + (4))] or 0
        -- 0x00041f04 SLLI
        S.R12 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x00041f08 SLLI
        S.R15 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x00041f0c SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00041f10 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00041f14 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00041f18 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00041f1c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00041f20 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00041f24 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00041f28 SUB
        S.R16 = BitAnd((S.R16 - S.R12), 0xFFFFFFFF)
        -- 0x00041f2c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00041f30 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00041f34 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00041f38 ADDI
        S.R10 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x00041f3c LW
        S.R12 = S.mem[(S.R17 + (0))] or 0
        -- 0x00041f40 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00041f44 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00041f48 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00041f4c BGE
        do local a = S.R10; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x41fc0 else S.pc = 0x41f50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41ecc] = 33

EsoDoom.AotBlocks[0x41efc] = function(S)
        -- 0x00041efc LBU
        do local a = S.R15 + (2); local m = a % 4
          S.R28 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00041f00 LW
        S.R16 = S.mem[(S.R10 + (4))] or 0
        -- 0x00041f04 SLLI
        S.R12 = BitAnd((S.R12 * 65536), 0xFFFFFFFF)
        -- 0x00041f08 SLLI
        S.R15 = BitAnd((S.R11 * 256), 0xFFFFFFFF)
        -- 0x00041f0c SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00041f10 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00041f14 SRAI
        S.R12 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R12, 16), 0xFFFFFFFF)
        -- 0x00041f18 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R30), 0xFFFFFFFF)
        -- 0x00041f1c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R29), 0xFFFFFFFF)
        -- 0x00041f20 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R28), 0xFFFFFFFF)
        -- 0x00041f24 ADDI
        S.R17 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00041f28 SUB
        S.R16 = BitAnd((S.R16 - S.R12), 0xFFFFFFFF)
        -- 0x00041f2c SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00041f30 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00041f34 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00041f38 ADDI
        S.R10 = BitAnd((S.R0 + (167)), 0xFFFFFFFF)
        -- 0x00041f3c LW
        S.R12 = S.mem[(S.R17 + (0))] or 0
        -- 0x00041f40 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00041f44 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00041f48 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00041f4c BGE
        do local a = S.R10; local b = S.R16
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x41fc0 else S.pc = 0x41f50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x41efc] = 21

EsoDoom.AotBlocks[0x41f50] = function(S)
        -- 0x00041f50 BEQ
        if S.R6 == S.R0 then S.pc = 0x41f8c else S.pc = 0x41f54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41f50] = 1

EsoDoom.AotBlocks[0x41f54] = function(S)
        -- 0x00041f54 LW
        S.R12 = S.mem[(S.R17 + (20))] or 0
        -- 0x00041f58 LW
        S.R11 = S.mem[(S.R17 + (4))] or 0
        -- 0x00041f5c LW
        S.R10 = S.mem[(S.R17 + (0))] or 0
        -- 0x00041f60 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00041f64 JAL
        S.R1 = 0x41f68
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x41f54] = 5

EsoDoom.AotBlocks[0x41f68] = function(S)
        -- 0x00041f68 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00041f6c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00041f70 LW
        S.R15 = S.mem[(S.R17 + (12))] or 0
        -- 0x00041f74 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041f78 SW
        S.mem[(S.R17 + (8))] = S.R15
        -- 0x00041f7c ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00041f80 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41f68] = 7

EsoDoom.AotBlocks[0x41f84] = function(S)
        -- 0x00041f84 BNE
        if S.R11 ~= S.R0 then S.pc = 0x41ecc else S.pc = 0x41f88 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41f84] = 1

EsoDoom.AotBlocks[0x41f88] = function(S)
        -- 0x00041f88 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41f88] = 1

EsoDoom.AotBlocks[0x41f8c] = function(S)
        -- 0x00041f8c SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00041f90 LW
        S.R12 = S.mem[(S.R3 + (544))] or 0
        -- 0x00041f94 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00041f98 ADDI
        S.R11 = BitAnd((S.R16 + (-168)), 0xFFFFFFFF)
        -- 0x00041f9c SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00041fa0 JAL
        S.R1 = 0x41fa4
        S.pc = 0x43924
        return
end
EsoDoom.AotBlockInsnCounts[0x41f8c] = 6

EsoDoom.AotBlocks[0x41fa4] = function(S)
        -- 0x00041fa4 LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00041fa8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00041fac LW
        S.R15 = S.mem[(S.R17 + (12))] or 0
        -- 0x00041fb0 LW
        S.R15 = S.mem[(S.R15 + (0))] or 0
        -- 0x00041fb4 SW
        S.mem[(S.R17 + (8))] = S.R15
        -- 0x00041fb8 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00041fbc JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x41fa4] = 7

EsoDoom.AotBlocks[0x41fc0] = function(S)
        -- 0x00041fc0 LUI
        S.R10 = 0x6a000
        -- 0x00041fc4 ADDI
        S.R10 = BitAnd((S.R10 + (-404)), 0xFFFFFFFF)
        -- 0x00041fc8 SW
        S.mem[(S.R2 + (28))] = S.R17
        -- 0x00041fcc SW
        S.mem[(S.R2 + (24))] = S.R16
        -- 0x00041fd0 SW
        S.mem[(S.R2 + (20))] = S.R14
        -- 0x00041fd4 SW
        S.mem[(S.R2 + (16))] = S.R13
        -- 0x00041fd8 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00041fdc SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x00041fe0 JAL
        S.R1 = 0x41fe4
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x41fc0] = 9

EsoDoom.AotBlocks[0x41fe4] = function(S)
        -- 0x00041fe4 LW
        S.R17 = S.mem[(S.R2 + (28))] or 0
        -- 0x00041fe8 LW
        S.R16 = S.mem[(S.R2 + (24))] or 0
        -- 0x00041fec LW
        S.R14 = S.mem[(S.R2 + (20))] or 0
        -- 0x00041ff0 LW
        S.R11 = S.mem[(S.R17 + (12))] or 0
        -- 0x00041ff4 LW
        S.R13 = S.mem[(S.R2 + (16))] or 0
        -- 0x00041ff8 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00041ffc LW
        S.R6 = S.mem[(S.R11 + (0))] or 0
        -- 0x00042000 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00042004 JAL
        S.pc = 0x41f50
        return
end
EsoDoom.AotBlockInsnCounts[0x41fe4] = 9

EsoDoom.AotBlocks[0x42000] = function(S)
        -- 0x00042000 LW
        S.R12 = S.mem[(S.R2 + (8))] or 0
        -- 0x00042004 JAL
        S.pc = 0x41f50
        return
end
EsoDoom.AotBlockInsnCounts[0x42000] = 2

EsoDoom.AotBlocks[0x42008] = function(S)
        -- 0x00042008 ADDI
        S.R2 = BitAnd((S.R2 + (-80)), 0xFFFFFFFF)
        -- 0x0004200c SW
        S.mem[(S.R2 + (60))] = S.R19
        -- 0x00042010 LUI
        S.R19 = 0x4cc000
        -- 0x00042014 SW
        S.mem[(S.R2 + (68))] = S.R9
        -- 0x00042018 SW
        S.mem[(S.R2 + (56))] = S.R20
        -- 0x0004201c SW
        S.mem[(S.R2 + (52))] = S.R21
        -- 0x00042020 ADDI
        S.R19 = BitAnd((S.R19 + (-1860)), 0xFFFFFFFF)
        -- 0x00042024 LUI
        S.R9 = 0x4cc000
        -- 0x00042028 LUI
        S.R21 = 0x6a000
        -- 0x0004202c LUI
        S.R20 = 0x6a000
        -- 0x00042030 SW
        S.mem[(S.R2 + (72))] = S.R8
        -- 0x00042034 SW
        S.mem[(S.R2 + (64))] = S.R18
        -- 0x00042038 SW
        S.mem[(S.R2 + (48))] = S.R22
        -- 0x0004203c SW
        S.mem[(S.R2 + (76))] = S.R1
        -- 0x00042040 SW
        S.mem[(S.R2 + (44))] = S.R23
        -- 0x00042044 SW
        S.mem[(S.R2 + (40))] = S.R24
        -- 0x00042048 SW
        S.mem[(S.R2 + (36))] = S.R25
        -- 0x0004204c SW
        S.mem[(S.R2 + (32))] = S.R26
        -- 0x00042050 SW
        S.mem[(S.R2 + (28))] = S.R27
        -- 0x00042054 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00042058 ADDI
        S.R9 = BitAnd((S.R9 + (-1820)), 0xFFFFFFFF)
        -- 0x0004205c ADDI
        S.R21 = BitAnd((S.R21 + (-376)), 0xFFFFFFFF)
        -- 0x00042060 ADDI
        S.R20 = BitAnd((S.R20 + (-364)), 0xFFFFFFFF)
        -- 0x00042064 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00042068 ADDI
        S.R22 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x0004206c ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00042070 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00042074 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042078 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004207c JAL
        S.R1 = 0x42080
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x42008] = 30

EsoDoom.AotBlocks[0x4206c] = function(S)
        -- 0x0004206c ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00042070 ADDI
        S.R12 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00042074 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042078 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004207c JAL
        S.R1 = 0x42080
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4206c] = 5

EsoDoom.AotBlocks[0x42080] = function(S)
        -- 0x00042080 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042084 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042088 JAL
        S.R1 = 0x4208c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x42080] = 3

EsoDoom.AotBlocks[0x4208c] = function(S)
        -- 0x0004208c SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x00042090 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00042094 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00042098 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004209c ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000420a0 JAL
        S.R1 = 0x420a4
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4208c] = 6

EsoDoom.AotBlocks[0x420a4] = function(S)
        -- 0x000420a4 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000420a8 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000420ac JAL
        S.R1 = 0x420b0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x420a4] = 3

EsoDoom.AotBlocks[0x420b0] = function(S)
        -- 0x000420b0 SW
        S.mem[(S.R18 + (0))] = S.R10
        -- 0x000420b4 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x000420b8 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x000420bc ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x000420c0 BNE
        if S.R8 ~= S.R22 then S.pc = 0x4206c else S.pc = 0x420c4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x420b0] = 5

EsoDoom.AotBlocks[0x420c4] = function(S)
        -- 0x000420c4 LUI
        S.R10 = 0x6a000
        -- 0x000420c8 ADDI
        S.R10 = BitAnd((S.R10 + (-352)), 0xFFFFFFFF)
        -- 0x000420cc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000420d0 JAL
        S.R1 = 0x420d4
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x420c4] = 4

EsoDoom.AotBlocks[0x420d4] = function(S)
        -- 0x000420d4 LUI
        S.R9 = 0x4cc000
        -- 0x000420d8 LUI
        S.R18 = 0x6a000
        -- 0x000420dc SW
        S.mem[(S.R3 + (496))] = S.R10
        -- 0x000420e0 ADDI
        S.R9 = BitAnd((S.R9 + (-1884)), 0xFFFFFFFF)
        -- 0x000420e4 ADDI
        S.R18 = BitAnd((S.R18 + (-340)), 0xFFFFFFFF)
        -- 0x000420e8 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000420ec ADDI
        S.R20 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x000420f0 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000420f4 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000420f8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000420fc ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042100 JAL
        S.R1 = 0x42104
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x420d4] = 12

EsoDoom.AotBlocks[0x420f0] = function(S)
        -- 0x000420f0 ADDI
        S.R13 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000420f4 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000420f8 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000420fc ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042100 JAL
        S.R1 = 0x42104
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x420f0] = 5

EsoDoom.AotBlocks[0x42104] = function(S)
        -- 0x00042104 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042108 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004210c JAL
        S.R1 = 0x42110
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x42104] = 3

EsoDoom.AotBlocks[0x42110] = function(S)
        -- 0x00042110 SW
        S.mem[(S.R9 + (0))] = S.R10
        -- 0x00042114 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00042118 ADDI
        S.R9 = BitAnd((S.R9 + (4)), 0xFFFFFFFF)
        -- 0x0004211c BNE
        if S.R8 ~= S.R20 then S.pc = 0x420f0 else S.pc = 0x42120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42110] = 4

EsoDoom.AotBlocks[0x42120] = function(S)
        -- 0x00042120 LUI
        S.R10 = 0x6a000
        -- 0x00042124 ADDI
        S.R10 = BitAnd((S.R10 + (-328)), 0xFFFFFFFF)
        -- 0x00042128 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004212c JAL
        S.R1 = 0x42130
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x42120] = 4

EsoDoom.AotBlocks[0x42130] = function(S)
        -- 0x00042130 LUI
        S.R8 = 0x4cb000
        -- 0x00042134 LUI
        S.R18 = 0x6a000
        -- 0x00042138 SW
        S.mem[(S.R3 + (488))] = S.R10
        -- 0x0004213c ADDI
        S.R8 = BitAnd((S.R8 + (1996)), 0xFFFFFFFF)
        -- 0x00042140 ADDI
        S.R18 = BitAnd((S.R18 + (-320)), 0xFFFFFFFF)
        -- 0x00042144 ADDI
        S.R9 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00042148 ADDI
        S.R20 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x0004214c ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00042150 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00042154 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042158 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004215c JAL
        S.R1 = 0x42160
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x42130] = 12

EsoDoom.AotBlocks[0x4214c] = function(S)
        -- 0x0004214c ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00042150 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00042154 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042158 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004215c JAL
        S.R1 = 0x42160
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4214c] = 5

EsoDoom.AotBlocks[0x42160] = function(S)
        -- 0x00042160 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042164 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042168 JAL
        S.R1 = 0x4216c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x42160] = 3

EsoDoom.AotBlocks[0x4216c] = function(S)
        -- 0x0004216c LW
        S.R15 = S.mem[(S.R19 + (8))] or 0
        -- 0x00042170 SW
        S.mem[(S.R8 + (0))] = S.R10
        -- 0x00042174 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x00042178 SW
        S.mem[(S.R8 + (4))] = S.R15
        -- 0x0004217c ADDI
        S.R19 = BitAnd((S.R19 + (4)), 0xFFFFFFFF)
        -- 0x00042180 ADDI
        S.R8 = BitAnd((S.R8 + (8)), 0xFFFFFFFF)
        -- 0x00042184 BNE
        if S.R9 ~= S.R20 then S.pc = 0x4214c else S.pc = 0x42188 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4216c] = 7

EsoDoom.AotBlocks[0x42188] = function(S)
        -- 0x00042188 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0004218c LUI
        S.R12 = 0x6a000
        -- 0x00042190 ADDI
        S.R12 = BitAnd((S.R12 + (-308)), 0xFFFFFFFF)
        -- 0x00042194 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042198 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004219c JAL
        S.R1 = 0x421a0
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x42188] = 6

EsoDoom.AotBlocks[0x421a0] = function(S)
        -- 0x000421a0 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000421a4 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000421a8 JAL
        S.R1 = 0x421ac
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x421a0] = 3

EsoDoom.AotBlocks[0x421ac] = function(S)
        -- 0x000421ac LUI
        S.R15 = 0x6a000
        -- 0x000421b0 SW
        S.mem[(S.R3 + (492))] = S.R10
        -- 0x000421b4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000421b8 ADDI
        S.R10 = BitAnd((S.R15 + (-300)), 0xFFFFFFFF)
        -- 0x000421bc JAL
        S.R1 = 0x421c0
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x421ac] = 5

EsoDoom.AotBlocks[0x421c0] = function(S)
        -- 0x000421c0 LUI
        S.R25 = 0x4cb000
        -- 0x000421c4 ADDI
        S.R25 = BitAnd((S.R25 + (2044)), 0xFFFFFFFF)
        -- 0x000421c8 LUI
        S.R20 = 0x6a000
        -- 0x000421cc LUI
        S.R24 = 0x6a000
        -- 0x000421d0 LUI
        S.R23 = 0x6a000
        -- 0x000421d4 LUI
        S.R22 = 0x6a000
        -- 0x000421d8 SW
        S.mem[(S.R3 + (500))] = S.R10
        -- 0x000421dc ADDI
        S.R19 = BitAnd((S.R25 + (0)), 0xFFFFFFFF)
        -- 0x000421e0 ADDI
        S.R20 = BitAnd((S.R20 + (-292)), 0xFFFFFFFF)
        -- 0x000421e4 ADDI
        S.R24 = BitAnd((S.R24 + (-280)), 0xFFFFFFFF)
        -- 0x000421e8 ADDI
        S.R23 = BitAnd((S.R23 + (-268)), 0xFFFFFFFF)
        -- 0x000421ec ADDI
        S.R22 = BitAnd((S.R22 + (-256)), 0xFFFFFFFF)
        -- 0x000421f0 ADDI
        S.R9 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000421f4 LUI
        S.R27 = 0x6a000
        -- 0x000421f8 LUI
        S.R26 = 0x6a000
        -- 0x000421fc ADDI
        S.R21 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00042200 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00042204 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00042208 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004220c ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00042210 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00042214 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042218 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004221c JAL
        S.R1 = 0x42220
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x421c0] = 24

EsoDoom.AotBlocks[0x42200] = function(S)
        -- 0x00042200 ADDI
        S.R18 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00042204 ADDI
        S.R8 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00042208 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004220c ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00042210 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00042214 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042218 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004221c JAL
        S.R1 = 0x42220
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x42200] = 8

EsoDoom.AotBlocks[0x42208] = function(S)
        -- 0x00042208 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x0004220c ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00042210 ADDI
        S.R12 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00042214 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042218 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004221c JAL
        S.R1 = 0x42220
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x42208] = 6

EsoDoom.AotBlocks[0x42220] = function(S)
        -- 0x00042220 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042224 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042228 JAL
        S.R1 = 0x4222c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x42220] = 3

EsoDoom.AotBlocks[0x4222c] = function(S)
        -- 0x0004222c SW
        S.mem[(S.R18 + (0))] = S.R10
        -- 0x00042230 ADDI
        S.R8 = BitAnd((S.R8 + (1)), 0xFFFFFFFF)
        -- 0x00042234 ADDI
        S.R18 = BitAnd((S.R18 + (4)), 0xFFFFFFFF)
        -- 0x00042238 BNE
        if S.R8 ~= S.R21 then S.pc = 0x42208 else S.pc = 0x4223c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4222c] = 4

EsoDoom.AotBlocks[0x4223c] = function(S)
        -- 0x0004223c ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00042240 ADDI
        S.R12 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00042244 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042248 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004224c JAL
        S.R1 = 0x42250
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4223c] = 5

EsoDoom.AotBlocks[0x42250] = function(S)
        -- 0x00042250 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042254 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042258 JAL
        S.R1 = 0x4225c
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x42250] = 3

EsoDoom.AotBlocks[0x4225c] = function(S)
        -- 0x0004225c ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00042260 SW
        S.mem[(S.R19 + (12))] = S.R10
        -- 0x00042264 ADDI
        S.R12 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00042268 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004226c ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042270 JAL
        S.R1 = 0x42274
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x4225c] = 6

EsoDoom.AotBlocks[0x42274] = function(S)
        -- 0x00042274 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042278 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x0004227c JAL
        S.R1 = 0x42280
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x42274] = 3

EsoDoom.AotBlocks[0x42280] = function(S)
        -- 0x00042280 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00042284 SW
        S.mem[(S.R19 + (16))] = S.R10
        -- 0x00042288 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x0004228c ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042290 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x00042294 JAL
        S.R1 = 0x42298
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x42280] = 6

EsoDoom.AotBlocks[0x42298] = function(S)
        -- 0x00042298 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004229c ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000422a0 JAL
        S.R1 = 0x422a4
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x42298] = 3

EsoDoom.AotBlocks[0x422a4] = function(S)
        -- 0x000422a4 ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000422a8 SW
        S.mem[(S.R19 + (20))] = S.R10
        -- 0x000422ac ADDI
        S.R12 = BitAnd((S.R27 + (-244)), 0xFFFFFFFF)
        -- 0x000422b0 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000422b4 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000422b8 JAL
        S.R1 = 0x422bc
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x422a4] = 6

EsoDoom.AotBlocks[0x422bc] = function(S)
        -- 0x000422bc ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000422c0 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000422c4 JAL
        S.R1 = 0x422c8
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x422bc] = 3

EsoDoom.AotBlocks[0x422c8] = function(S)
        -- 0x000422c8 SW
        S.mem[(S.R19 + (24))] = S.R10
        -- 0x000422cc ADDI
        S.R13 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000422d0 ADDI
        S.R12 = BitAnd((S.R26 + (-232)), 0xFFFFFFFF)
        -- 0x000422d4 ADDI
        S.R11 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000422d8 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000422dc JAL
        S.R1 = 0x422e0
        S.pc = 0x532f8
        return
end
EsoDoom.AotBlockInsnCounts[0x422c8] = 6

EsoDoom.AotBlocks[0x422e0] = function(S)
        -- 0x000422e0 ADDI
        S.R10 = BitAnd((S.R2 + (4)), 0xFFFFFFFF)
        -- 0x000422e4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000422e8 JAL
        S.R1 = 0x422ec
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x422e0] = 3

EsoDoom.AotBlocks[0x422ec] = function(S)
        -- 0x000422ec SW
        S.mem[(S.R19 + (28))] = S.R10
        -- 0x000422f0 ADDI
        S.R9 = BitAnd((S.R9 + (1)), 0xFFFFFFFF)
        -- 0x000422f4 ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x000422f8 ADDI
        S.R19 = BitAnd((S.R19 + (32)), 0xFFFFFFFF)
        -- 0x000422fc BNE
        if S.R9 ~= S.R15 then S.pc = 0x42200 else S.pc = 0x42300 end
        return
end
EsoDoom.AotBlockInsnCounts[0x422ec] = 5

EsoDoom.AotBlocks[0x42300] = function(S)
        -- 0x00042300 LUI
        S.R10 = 0x6a000
        -- 0x00042304 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042308 ADDI
        S.R10 = BitAnd((S.R10 + (-220)), 0xFFFFFFFF)
        -- 0x0004230c JAL
        S.R1 = 0x42310
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x42300] = 4

EsoDoom.AotBlocks[0x42310] = function(S)
        -- 0x00042310 SW
        S.mem[(S.R25 + (160))] = S.R10
        -- 0x00042314 LUI
        S.R10 = 0x6a000
        -- 0x00042318 ADDI
        S.R10 = BitAnd((S.R10 + (-212)), 0xFFFFFFFF)
        -- 0x0004231c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042320 JAL
        S.R1 = 0x42324
        S.pc = 0x4a784
        return
end
EsoDoom.AotBlockInsnCounts[0x42310] = 5

EsoDoom.AotBlocks[0x42324] = function(S)
        -- 0x00042324 LW
        S.R1 = S.mem[(S.R2 + (76))] or 0
        -- 0x00042328 LW
        S.R8 = S.mem[(S.R2 + (72))] or 0
        -- 0x0004232c SW
        S.mem[(S.R25 + (164))] = S.R10
        -- 0x00042330 LW
        S.R9 = S.mem[(S.R2 + (68))] or 0
        -- 0x00042334 LW
        S.R18 = S.mem[(S.R2 + (64))] or 0
        -- 0x00042338 LW
        S.R19 = S.mem[(S.R2 + (60))] or 0
        -- 0x0004233c LW
        S.R20 = S.mem[(S.R2 + (56))] or 0
        -- 0x00042340 LW
        S.R21 = S.mem[(S.R2 + (52))] or 0
        -- 0x00042344 LW
        S.R22 = S.mem[(S.R2 + (48))] or 0
        -- 0x00042348 LW
        S.R23 = S.mem[(S.R2 + (44))] or 0
        -- 0x0004234c LW
        S.R24 = S.mem[(S.R2 + (40))] or 0
        -- 0x00042350 LW
        S.R25 = S.mem[(S.R2 + (36))] or 0
        -- 0x00042354 LW
        S.R26 = S.mem[(S.R2 + (32))] or 0
        -- 0x00042358 LW
        S.R27 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004235c ADDI
        S.R2 = BitAnd((S.R2 + (80)), 0xFFFFFFFF)
        -- 0x00042360 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42324] = 16

EsoDoom.AotBlocks[0x42364] = function(S)
        -- 0x00042364 LW
        S.R15 = S.mem[(S.R10 + (0))] or 0
        -- 0x00042368 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004236c BEQ
        if S.R15 == S.R14 then S.pc = 0x423c4 else S.pc = 0x42370 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42364] = 3

EsoDoom.AotBlocks[0x42370] = function(S)
        -- 0x00042370 LW
        S.R13 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00042374 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00042378 BNE
        if S.R15 ~= S.R0 then S.pc = 0x423d4 else S.pc = 0x4237c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42370] = 3

EsoDoom.AotBlocks[0x4237c] = function(S)
        -- 0x0004237c LW
        S.R13 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00042380 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00042384 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x00042388 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x0004238c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00042390 ADDI
        S.R8 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00042394 BNE
        if S.R13 ~= S.R15 then S.pc = 0x423dc else S.pc = 0x42398 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4237c] = 7

EsoDoom.AotBlocks[0x42398] = function(S)
        -- 0x00042398 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004239c LUI
        S.R15 = 0x490000
        -- 0x000423a0 ADDI
        S.R10 = BitAnd((S.R15 + (1352)), 0xFFFFFFFF)
        -- 0x000423a4 JAL
        S.R1 = 0x423a8
        S.pc = 0x1c25c
        return
end
EsoDoom.AotBlockInsnCounts[0x42398] = 4

EsoDoom.AotBlocks[0x423a8] = function(S)
        -- 0x000423a8 LUI
        S.R15 = 0x490000
        -- 0x000423ac BNE
        if S.R10 ~= S.R0 then S.pc = 0x42524 else S.pc = 0x423b0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x423a8] = 2

EsoDoom.AotBlocks[0x423b0] = function(S)
        -- 0x000423b0 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000423b4 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000423b8 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000423bc ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x000423c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x423b0] = 5

EsoDoom.AotBlocks[0x423c4] = function(S)
        -- 0x000423c4 LW
        S.R13 = S.mem[(S.R10 + (4))] or 0
        -- 0x000423c8 LUI
        S.R14 = 0x616d6000
        -- 0x000423cc ADDI
        S.R14 = BitAnd((S.R14 + (1280)), 0xFFFFFFFF)
        -- 0x000423d0 BEQ
        if S.R13 == S.R14 then S.pc = 0x42484 else S.pc = 0x423d4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x423c4] = 4

EsoDoom.AotBlocks[0x423d4] = function(S)
        -- 0x000423d4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000423d8 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x423d4] = 2

EsoDoom.AotBlocks[0x423dc] = function(S)
        -- 0x000423dc LBU
        do local a = S.R10 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000423e0 LUI
        S.R10 = 0x490000
        -- 0x000423e4 ADDI
        S.R10 = BitAnd((S.R10 + (2028)), 0xFFFFFFFF)
        -- 0x000423e8 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000423ec JAL
        S.R1 = 0x423f0
        S.pc = 0x1c25c
        return
end
EsoDoom.AotBlockInsnCounts[0x423dc] = 5

EsoDoom.AotBlocks[0x423f0] = function(S)
        -- 0x000423f0 BEQ
        if S.R10 == S.R0 then S.pc = 0x425cc else S.pc = 0x423f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x423f0] = 1

EsoDoom.AotBlocks[0x423f4] = function(S)
        -- 0x000423f4 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000423f8 LW
        S.R15 = S.mem[(S.R14 + (204))] or 0
        -- 0x000423fc XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x2), 0xFFFFFFFF)
        -- 0x00042400 SW
        S.mem[(S.R14 + (204))] = S.R15
        -- 0x00042404 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x2)
        -- 0x00042408 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4248c else S.pc = 0x4240c end
        return
end
EsoDoom.AotBlockInsnCounts[0x423f4] = 6

EsoDoom.AotBlocks[0x4240c] = function(S)
        -- 0x0004240c LUI
        S.R15 = 0x6a000
        -- 0x00042410 ADDI
        S.R15 = BitAnd((S.R15 + (-176)), 0xFFFFFFFF)
        -- 0x00042414 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x00042418 LUI
        S.R15 = 0x6a000
        -- 0x0004241c LUI
        S.R14 = 0x490000
        -- 0x00042420 ADDI
        S.R9 = BitAnd((S.R15 + (-20)), 0xFFFFFFFF)
        -- 0x00042424 ADDI
        S.R14 = BitAnd((S.R14 + (1456)), 0xFFFFFFFF)
        -- 0x00042428 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004242c LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042430 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00042434 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00042438 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0004243c JAL
        S.R1 = 0x42440
        S.pc = 0x1c25c
        return
end
EsoDoom.AotBlockInsnCounts[0x4240c] = 13

EsoDoom.AotBlocks[0x42418] = function(S)
        -- 0x00042418 LUI
        S.R15 = 0x6a000
        -- 0x0004241c LUI
        S.R14 = 0x490000
        -- 0x00042420 ADDI
        S.R9 = BitAnd((S.R15 + (-20)), 0xFFFFFFFF)
        -- 0x00042424 ADDI
        S.R14 = BitAnd((S.R14 + (1456)), 0xFFFFFFFF)
        -- 0x00042428 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004242c LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042430 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00042434 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00042438 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0004243c JAL
        S.R1 = 0x42440
        S.pc = 0x1c25c
        return
end
EsoDoom.AotBlockInsnCounts[0x42418] = 10

EsoDoom.AotBlocks[0x4242c] = function(S)
        -- 0x0004242c LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042430 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00042434 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00042438 SW
        S.mem[(S.R2 + (8))] = S.R14
        -- 0x0004243c JAL
        S.R1 = 0x42440
        S.pc = 0x1c25c
        return
end
EsoDoom.AotBlockInsnCounts[0x4242c] = 5

EsoDoom.AotBlocks[0x42440] = function(S)
        -- 0x00042440 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00042444 LW
        S.R14 = S.mem[(S.R2 + (8))] or 0
        -- 0x00042448 SLLI
        S.R13 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x0004244c BEQ
        if S.R10 == S.R0 then S.pc = 0x42470 else S.pc = 0x42450 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42440] = 4

EsoDoom.AotBlocks[0x42450] = function(S)
        -- 0x00042450 LW
        S.R10 = S.mem[(S.R3 + (540))] or 0
        -- 0x00042454 ADD
        S.R13 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00042458 LW
        S.R12 = S.mem[(S.R13 + (52))] or 0
        -- 0x0004245c BEQ
        if S.R12 == S.R0 then S.pc = 0x424e8 else S.pc = 0x42460 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42450] = 4

EsoDoom.AotBlocks[0x42460] = function(S)
        -- 0x00042460 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042464 BEQ
        if S.R15 == S.R12 then S.pc = 0x42508 else S.pc = 0x42468 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42460] = 2

EsoDoom.AotBlocks[0x42468] = function(S)
        -- 0x00042468 SW
        S.mem[(S.R13 + (52))] = S.R12
        -- 0x0004246c SW
        S.mem[(S.R10 + (224))] = S.R9
        -- 0x00042470 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00042474 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00042478 BEQ
        if S.R15 == S.R13 then S.pc = 0x424b4 else S.pc = 0x4247c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42468] = 5

EsoDoom.AotBlocks[0x4246c] = function(S)
        -- 0x0004246c SW
        S.mem[(S.R10 + (224))] = S.R9
        -- 0x00042470 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00042474 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00042478 BEQ
        if S.R15 == S.R13 then S.pc = 0x424b4 else S.pc = 0x4247c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4246c] = 4

EsoDoom.AotBlocks[0x42470] = function(S)
        -- 0x00042470 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00042474 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00042478 BEQ
        if S.R15 == S.R13 then S.pc = 0x424b4 else S.pc = 0x4247c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42470] = 3

EsoDoom.AotBlocks[0x4247c] = function(S)
        -- 0x0004247c ADDI
        S.R14 = BitAnd((S.R14 + (52)), 0xFFFFFFFF)
        -- 0x00042480 JAL
        S.pc = 0x4242c
        return
end
EsoDoom.AotBlockInsnCounts[0x4247c] = 2

EsoDoom.AotBlocks[0x42484] = function(S)
        -- 0x00042484 SW
        S.mem[(S.R3 + (536))] = S.R15
        -- 0x00042488 JAL
        S.pc = 0x423d4
        return
end
EsoDoom.AotBlockInsnCounts[0x42484] = 2

EsoDoom.AotBlocks[0x4248c] = function(S)
        -- 0x0004248c LW
        S.R15 = S.mem[(S.R14 + (0))] or 0
        -- 0x00042490 BEQ
        if S.R15 == S.R0 then S.pc = 0x4249c else S.pc = 0x42494 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4248c] = 2

EsoDoom.AotBlocks[0x42494] = function(S)
        -- 0x00042494 ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042498 SW
        S.mem[(S.R15 + (108))] = S.R13
        -- 0x0004249c LUI
        S.R15 = 0x6a000
        -- 0x000424a0 ADDI
        S.R15 = BitAnd((S.R15 + (-200)), 0xFFFFFFFF)
        -- 0x000424a4 ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x000424a8 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x000424ac SW
        S.mem[(S.R14 + (40))] = S.R13
        -- 0x000424b0 JAL
        S.pc = 0x42418
        return
end
EsoDoom.AotBlockInsnCounts[0x42494] = 8

EsoDoom.AotBlocks[0x4249c] = function(S)
        -- 0x0004249c LUI
        S.R15 = 0x6a000
        -- 0x000424a0 ADDI
        S.R15 = BitAnd((S.R15 + (-200)), 0xFFFFFFFF)
        -- 0x000424a4 ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x000424a8 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x000424ac SW
        S.mem[(S.R14 + (40))] = S.R13
        -- 0x000424b0 JAL
        S.pc = 0x42418
        return
end
EsoDoom.AotBlockInsnCounts[0x4249c] = 6

EsoDoom.AotBlocks[0x424b4] = function(S)
        -- 0x000424b4 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000424b8 LUI
        S.R10 = 0x490000
        -- 0x000424bc ADDI
        S.R10 = BitAnd((S.R10 + (1768)), 0xFFFFFFFF)
        -- 0x000424c0 JAL
        S.R1 = 0x424c4
        S.pc = 0x1c25c
        return
end
EsoDoom.AotBlockInsnCounts[0x424b4] = 4

EsoDoom.AotBlocks[0x424c4] = function(S)
        -- 0x000424c4 BEQ
        if S.R10 == S.R0 then S.pc = 0x42598 else S.pc = 0x424c8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x424c4] = 1

EsoDoom.AotBlocks[0x424c8] = function(S)
        -- 0x000424c8 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000424cc LUI
        S.R15 = 0x6a000
        -- 0x000424d0 ADDI
        S.R15 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000424d4 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x000424d8 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x000424dc LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000424e0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x423b0 else S.pc = 0x424e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x424c8] = 7

EsoDoom.AotBlocks[0x424d8] = function(S)
        -- 0x000424d8 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x000424dc LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000424e0 BNE
        if S.R15 ~= S.R0 then S.pc = 0x423b0 else S.pc = 0x424e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x424d8] = 3

EsoDoom.AotBlocks[0x424e4] = function(S)
        -- 0x000424e4 JAL
        S.pc = 0x42398
        return
end
EsoDoom.AotBlockInsnCounts[0x424e4] = 1

EsoDoom.AotBlocks[0x424e8] = function(S)
        -- 0x000424e8 ADDI
        S.R11 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000424ec SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x000424f0 SW
        S.mem[(S.R2 + (8))] = S.R15
        -- 0x000424f4 JAL
        S.R1 = 0x424f8
        S.pc = 0x252ac
        return
end
EsoDoom.AotBlockInsnCounts[0x424e8] = 4

EsoDoom.AotBlocks[0x424f8] = function(S)
        -- 0x000424f8 LW
        S.R10 = S.mem[(S.R3 + (540))] or 0
        -- 0x000424fc LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00042500 LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00042504 JAL
        S.pc = 0x4246c
        return
end
EsoDoom.AotBlockInsnCounts[0x424f8] = 4

EsoDoom.AotBlocks[0x42508] = function(S)
        -- 0x00042508 LUI
        S.R15 = 0x6a000
        -- 0x0004250c ADDI
        S.R15 = BitAnd((S.R15 + (-20)), 0xFFFFFFFF)
        -- 0x00042510 SW
        S.mem[(S.R10 + (224))] = S.R15
        -- 0x00042514 SW
        S.mem[(S.R10 + (56))] = S.R0
        -- 0x00042518 ADDI
        S.R14 = BitAnd((S.R14 + (52)), 0xFFFFFFFF)
        -- 0x0004251c ADDI
        S.R15 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00042520 JAL
        S.pc = 0x4242c
        return
end
EsoDoom.AotBlockInsnCounts[0x42508] = 7

EsoDoom.AotBlocks[0x42524] = function(S)
        -- 0x00042524 ADDI
        S.R10 = BitAnd((S.R15 + (1352)), 0xFFFFFFFF)
        -- 0x00042528 ADDI
        S.R11 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x0004252c JAL
        S.R1 = 0x42530
        S.pc = 0x1c350
        return
end
EsoDoom.AotBlockInsnCounts[0x42524] = 3

EsoDoom.AotBlocks[0x42530] = function(S)
        -- 0x00042530 LBU
        do local a = S.R2 + (28); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042534 LW
        S.R15 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00042538 ADDI
        S.R10 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x0004253c LBU
        do local a = S.R2 + (29); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042540 LW
        S.R13 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00042544 ADDI
        S.R11 = BitAnd((S.R14 + (-48)), 0xFFFFFFFF)
        -- 0x00042548 BEQ
        if S.R15 == S.R10 then S.pc = 0x4264c else S.pc = 0x4254c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42530] = 7

EsoDoom.AotBlocks[0x4254c] = function(S)
        -- 0x0004254c ADDI
        S.R10 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042550 ADDI
        S.R12 = BitAnd((S.R12 + (-48)), 0xFFFFFFFF)
        -- 0x00042554 BEQ
        if S.R13 == S.R10 then S.pc = 0x4275c else S.pc = 0x42558 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4254c] = 3

EsoDoom.AotBlocks[0x42558] = function(S)
        -- 0x00042558 ADDI
        S.R13 = BitAnd((S.R0 + (48)), 0xFFFFFFFF)
        -- 0x0004255c BGEU
        if S.R13 >= S.R14 then S.pc = 0x423b0 else S.pc = 0x42560 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42558] = 2

EsoDoom.AotBlocks[0x42560] = function(S)
        -- 0x00042560 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x423b0 else S.pc = 0x42564 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42560] = 1

EsoDoom.AotBlocks[0x42564] = function(S)
        -- 0x00042564 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00042568 BNE
        if S.R15 ~= S.R14 then S.pc = 0x42778 else S.pc = 0x4256c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42564] = 2

EsoDoom.AotBlocks[0x4256c] = function(S)
        -- 0x0004256c ADDI
        S.R15 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00042570 BLT
        do local a = S.R15; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x423b0 else S.pc = 0x42574 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4256c] = 2

EsoDoom.AotBlocks[0x42574] = function(S)
        -- 0x00042574 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042578 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x423b0 else S.pc = 0x4257c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42574] = 2

EsoDoom.AotBlocks[0x4257c] = function(S)
        -- 0x0004257c LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00042580 LW
        S.R10 = S.mem[(S.R3 + (-716))] or 0
        -- 0x00042584 LUI
        S.R15 = 0x6a000
        -- 0x00042588 ADDI
        S.R15 = BitAnd((S.R15 + (100)), 0xFFFFFFFF)
        -- 0x0004258c SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x00042590 JAL
        S.R1 = 0x42594
        S.pc = 0x188cc
        return
end
EsoDoom.AotBlockInsnCounts[0x4257c] = 6

EsoDoom.AotBlocks[0x42594] = function(S)
        -- 0x00042594 JAL
        S.pc = 0x423b0
        return
end
EsoDoom.AotBlockInsnCounts[0x42594] = 1

EsoDoom.AotBlocks[0x42598] = function(S)
        -- 0x00042598 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004259c LUI
        S.R10 = 0x490000
        -- 0x000425a0 ADDI
        S.R10 = BitAnd((S.R10 + (1404)), 0xFFFFFFFF)
        -- 0x000425a4 JAL
        S.R1 = 0x425a8
        S.pc = 0x1c25c
        return
end
EsoDoom.AotBlockInsnCounts[0x42598] = 4

EsoDoom.AotBlocks[0x425a8] = function(S)
        -- 0x000425a8 BEQ
        if S.R10 == S.R0 then S.pc = 0x42674 else S.pc = 0x425ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x425a8] = 1

EsoDoom.AotBlocks[0x425ac] = function(S)
        -- 0x000425ac LW
        S.R15 = S.mem[(S.R3 + (540))] or 0
        -- 0x000425b0 LUI
        S.R14 = 0x6a000
        -- 0x000425b4 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000425b8 ADDI
        S.R14 = BitAnd((S.R14 + (48)), 0xFFFFFFFF)
        -- 0x000425bc SW
        S.mem[(S.R15 + (224))] = S.R14
        -- 0x000425c0 SW
        S.mem[(S.R15 + (156))] = S.R13
        -- 0x000425c4 SW
        S.mem[(S.R15 + (52))] = S.R13
        -- 0x000425c8 JAL
        S.pc = 0x424d8
        return
end
EsoDoom.AotBlockInsnCounts[0x425ac] = 8

EsoDoom.AotBlocks[0x425cc] = function(S)
        -- 0x000425cc LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000425d0 LUI
        S.R10 = 0x490000
        -- 0x000425d4 ADDI
        S.R10 = BitAnd((S.R10 + (1924)), 0xFFFFFFFF)
        -- 0x000425d8 JAL
        S.R1 = 0x425dc
        S.pc = 0x1c25c
        return
end
EsoDoom.AotBlockInsnCounts[0x425cc] = 4

EsoDoom.AotBlocks[0x425dc] = function(S)
        -- 0x000425dc ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000425e0 BEQ
        if S.R10 == S.R0 then S.pc = 0x426e0 else S.pc = 0x425e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x425dc] = 2

EsoDoom.AotBlocks[0x425e4] = function(S)
        -- 0x000425e4 LW
        S.R15 = S.mem[(S.R3 + (540))] or 0
        -- 0x000425e8 LUI
        S.R13 = 0x6a000
        -- 0x000425ec ADDI
        S.R6 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x000425f0 LW
        S.R16 = S.mem[(S.R15 + (180))] or 0
        -- 0x000425f4 LW
        S.R10 = S.mem[(S.R15 + (184))] or 0
        -- 0x000425f8 LW
        S.R11 = S.mem[(S.R15 + (188))] or 0
        -- 0x000425fc LW
        S.R12 = S.mem[(S.R15 + (192))] or 0
        -- 0x00042600 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00042604 ADDI
        S.R13 = BitAnd((S.R13 + (-152)), 0xFFFFFFFF)
        -- 0x00042608 SW
        S.mem[(S.R15 + (128))] = S.R14
        -- 0x0004260c SW
        S.mem[(S.R15 + (132))] = S.R14
        -- 0x00042610 SW
        S.mem[(S.R15 + (136))] = S.R14
        -- 0x00042614 SW
        S.mem[(S.R15 + (140))] = S.R14
        -- 0x00042618 SW
        S.mem[(S.R15 + (144))] = S.R14
        -- 0x0004261c SW
        S.mem[(S.R15 + (148))] = S.R14
        -- 0x00042620 SW
        S.mem[(S.R15 + (152))] = S.R14
        -- 0x00042624 SW
        S.mem[(S.R15 + (156))] = S.R14
        -- 0x00042628 SW
        S.mem[(S.R15 + (160))] = S.R14
        -- 0x0004262c SW
        S.mem[(S.R15 + (44))] = S.R6
        -- 0x00042630 SW
        S.mem[(S.R15 + (48))] = S.R17
        -- 0x00042634 SW
        S.mem[(S.R15 + (164))] = S.R16
        -- 0x00042638 SW
        S.mem[(S.R15 + (168))] = S.R10
        -- 0x0004263c SW
        S.mem[(S.R15 + (172))] = S.R11
        -- 0x00042640 SW
        S.mem[(S.R15 + (176))] = S.R12
        -- 0x00042644 SW
        S.mem[(S.R15 + (224))] = S.R13
        -- 0x00042648 JAL
        S.pc = 0x42418
        return
end
EsoDoom.AotBlockInsnCounts[0x425e4] = 26

EsoDoom.AotBlocks[0x42604] = function(S)
        -- 0x00042604 ADDI
        S.R13 = BitAnd((S.R13 + (-152)), 0xFFFFFFFF)
        -- 0x00042608 SW
        S.mem[(S.R15 + (128))] = S.R14
        -- 0x0004260c SW
        S.mem[(S.R15 + (132))] = S.R14
        -- 0x00042610 SW
        S.mem[(S.R15 + (136))] = S.R14
        -- 0x00042614 SW
        S.mem[(S.R15 + (140))] = S.R14
        -- 0x00042618 SW
        S.mem[(S.R15 + (144))] = S.R14
        -- 0x0004261c SW
        S.mem[(S.R15 + (148))] = S.R14
        -- 0x00042620 SW
        S.mem[(S.R15 + (152))] = S.R14
        -- 0x00042624 SW
        S.mem[(S.R15 + (156))] = S.R14
        -- 0x00042628 SW
        S.mem[(S.R15 + (160))] = S.R14
        -- 0x0004262c SW
        S.mem[(S.R15 + (44))] = S.R6
        -- 0x00042630 SW
        S.mem[(S.R15 + (48))] = S.R17
        -- 0x00042634 SW
        S.mem[(S.R15 + (164))] = S.R16
        -- 0x00042638 SW
        S.mem[(S.R15 + (168))] = S.R10
        -- 0x0004263c SW
        S.mem[(S.R15 + (172))] = S.R11
        -- 0x00042640 SW
        S.mem[(S.R15 + (176))] = S.R12
        -- 0x00042644 SW
        S.mem[(S.R15 + (224))] = S.R13
        -- 0x00042648 JAL
        S.pc = 0x42418
        return
end
EsoDoom.AotBlockInsnCounts[0x42604] = 18

EsoDoom.AotBlocks[0x4262c] = function(S)
        -- 0x0004262c SW
        S.mem[(S.R15 + (44))] = S.R6
        -- 0x00042630 SW
        S.mem[(S.R15 + (48))] = S.R17
        -- 0x00042634 SW
        S.mem[(S.R15 + (164))] = S.R16
        -- 0x00042638 SW
        S.mem[(S.R15 + (168))] = S.R10
        -- 0x0004263c SW
        S.mem[(S.R15 + (172))] = S.R11
        -- 0x00042640 SW
        S.mem[(S.R15 + (176))] = S.R12
        -- 0x00042644 SW
        S.mem[(S.R15 + (224))] = S.R13
        -- 0x00042648 JAL
        S.pc = 0x42418
        return
end
EsoDoom.AotBlockInsnCounts[0x4262c] = 8

EsoDoom.AotBlocks[0x4264c] = function(S)
        -- 0x0004264c SLLI
        S.R15 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x00042650 ADD
        S.R15 = BitAnd((S.R15 + S.R11), 0xFFFFFFFF)
        -- 0x00042654 SLLI
        S.R15 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x00042658 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x0004265c ADDI
        S.R12 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x00042660 BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x423b0 else S.pc = 0x42664 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4264c] = 6

EsoDoom.AotBlocks[0x42664] = function(S)
        -- 0x00042664 ADDI
        S.R15 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x00042668 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x423b0 else S.pc = 0x4266c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42664] = 2

EsoDoom.AotBlocks[0x4266c] = function(S)
        -- 0x0004266c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042670 JAL
        S.pc = 0x4257c
        return
end
EsoDoom.AotBlockInsnCounts[0x4266c] = 2

EsoDoom.AotBlocks[0x42674] = function(S)
        -- 0x00042674 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042678 LUI
        S.R10 = 0x490000
        -- 0x0004267c ADDI
        S.R10 = BitAnd((S.R10 + (1300)), 0xFFFFFFFF)
        -- 0x00042680 JAL
        S.R1 = 0x42684
        S.pc = 0x1c25c
        return
end
EsoDoom.AotBlockInsnCounts[0x42674] = 4

EsoDoom.AotBlocks[0x42684] = function(S)
        -- 0x00042684 BEQ
        if S.R10 == S.R0 then S.pc = 0x424d8 else S.pc = 0x42688 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42684] = 1

EsoDoom.AotBlocks[0x42688] = function(S)
        -- 0x00042688 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x0004268c LUI
        S.R15 = 0x498000
        -- 0x00042690 ADDI
        S.R15 = BitAnd((S.R15 + (-172)), 0xFFFFFFFF)
        -- 0x00042694 SLLI
        S.R14 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00042698 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x0004269c SLLI
        S.R14 = BitAnd((S.R14 * 32), 0xFFFFFFFF)
        -- 0x000426a0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000426a4 LW
        S.R13 = S.mem[(S.R15 + (0))] or 0
        -- 0x000426a8 LUI
        S.R16 = 0x4cb000
        -- 0x000426ac LUI
        S.R12 = 0x6a000
        -- 0x000426b0 LW
        S.R15 = S.mem[(S.R13 + (16))] or 0
        -- 0x000426b4 LW
        S.R14 = S.mem[(S.R13 + (12))] or 0
        -- 0x000426b8 LW
        S.R13 = S.mem[(S.R13 + (32))] or 0
        -- 0x000426bc ADDI
        S.R10 = BitAnd((S.R16 + (1196)), 0xFFFFFFFF)
        -- 0x000426c0 ADDI
        S.R12 = BitAnd((S.R12 + (72)), 0xFFFFFFFF)
        -- 0x000426c4 ADDI
        S.R11 = BitAnd((S.R0 + (52)), 0xFFFFFFFF)
        -- 0x000426c8 JAL
        S.R1 = 0x426cc
        S.pc = 0x1f4a0
        return
end
EsoDoom.AotBlockInsnCounts[0x42688] = 17

EsoDoom.AotBlocks[0x426cc] = function(S)
        -- 0x000426cc LW
        S.R15 = S.mem[(S.R3 + (540))] or 0
        -- 0x000426d0 LUI
        S.R16 = 0x4cb000
        -- 0x000426d4 ADDI
        S.R16 = BitAnd((S.R16 + (1196)), 0xFFFFFFFF)
        -- 0x000426d8 SW
        S.mem[(S.R15 + (224))] = S.R16
        -- 0x000426dc JAL
        S.pc = 0x424d8
        return
end
EsoDoom.AotBlockInsnCounts[0x426cc] = 5

EsoDoom.AotBlocks[0x426e0] = function(S)
        -- 0x000426e0 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000426e4 LUI
        S.R10 = 0x490000
        -- 0x000426e8 ADDI
        S.R10 = BitAnd((S.R10 + (1976)), 0xFFFFFFFF)
        -- 0x000426ec JAL
        S.R1 = 0x426f0
        S.pc = 0x1c25c
        return
end
EsoDoom.AotBlockInsnCounts[0x426e0] = 4

EsoDoom.AotBlocks[0x426f0] = function(S)
        -- 0x000426f0 BEQ
        if S.R10 == S.R0 then S.pc = 0x42794 else S.pc = 0x426f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x426f0] = 1

EsoDoom.AotBlocks[0x426f4] = function(S)
        -- 0x000426f4 LW
        S.R15 = S.mem[(S.R3 + (540))] or 0
        -- 0x000426f8 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000426fc LUI
        S.R13 = 0x6a000
        -- 0x00042700 LW
        S.R16 = S.mem[(S.R15 + (180))] or 0
        -- 0x00042704 LW
        S.R10 = S.mem[(S.R15 + (184))] or 0
        -- 0x00042708 LW
        S.R11 = S.mem[(S.R15 + (188))] or 0
        -- 0x0004270c LW
        S.R12 = S.mem[(S.R15 + (192))] or 0
        -- 0x00042710 ADDI
        S.R6 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00042714 ADDI
        S.R17 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00042718 ADDI
        S.R13 = BitAnd((S.R13 + (-128)), 0xFFFFFFFF)
        -- 0x0004271c SW
        S.mem[(S.R15 + (128))] = S.R14
        -- 0x00042720 SW
        S.mem[(S.R15 + (132))] = S.R14
        -- 0x00042724 SW
        S.mem[(S.R15 + (136))] = S.R14
        -- 0x00042728 SW
        S.mem[(S.R15 + (140))] = S.R14
        -- 0x0004272c SW
        S.mem[(S.R15 + (144))] = S.R14
        -- 0x00042730 SW
        S.mem[(S.R15 + (148))] = S.R14
        -- 0x00042734 SW
        S.mem[(S.R15 + (152))] = S.R14
        -- 0x00042738 SW
        S.mem[(S.R15 + (156))] = S.R14
        -- 0x0004273c SW
        S.mem[(S.R15 + (160))] = S.R14
        -- 0x00042740 SW
        S.mem[(S.R15 + (76))] = S.R14
        -- 0x00042744 SW
        S.mem[(S.R15 + (80))] = S.R14
        -- 0x00042748 SW
        S.mem[(S.R15 + (84))] = S.R14
        -- 0x0004274c SW
        S.mem[(S.R15 + (88))] = S.R14
        -- 0x00042750 SW
        S.mem[(S.R15 + (92))] = S.R14
        -- 0x00042754 SW
        S.mem[(S.R15 + (96))] = S.R14
        -- 0x00042758 JAL
        S.pc = 0x4262c
        return
end
EsoDoom.AotBlockInsnCounts[0x426f4] = 26

EsoDoom.AotBlocks[0x4275c] = function(S)
        -- 0x0004275c BGE
        do local a = S.R0; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x423b0 else S.pc = 0x42760 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4275c] = 1

EsoDoom.AotBlocks[0x42760] = function(S)
        -- 0x00042760 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00042764 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042768 BEQ
        if S.R15 == S.R14 then S.pc = 0x42574 else S.pc = 0x4276c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42760] = 3

EsoDoom.AotBlocks[0x4276c] = function(S)
        -- 0x0004276c BNE
        if S.R15 ~= S.R11 then S.pc = 0x4288c else S.pc = 0x42770 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4276c] = 1

EsoDoom.AotBlocks[0x42770] = function(S)
        -- 0x00042770 BGE
        do local a = S.R13; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4257c else S.pc = 0x42774 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42770] = 1

EsoDoom.AotBlocks[0x42774] = function(S)
        -- 0x00042774 JAL
        S.pc = 0x423b0
        return
end
EsoDoom.AotBlockInsnCounts[0x42774] = 1

EsoDoom.AotBlocks[0x42778] = function(S)
        -- 0x00042778 ADDI
        S.R13 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004277c BEQ
        if S.R15 == S.R13 then S.pc = 0x427f4 else S.pc = 0x42780 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42778] = 2

EsoDoom.AotBlocks[0x42780] = function(S)
        -- 0x00042780 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4257c else S.pc = 0x42784 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42780] = 1

EsoDoom.AotBlocks[0x42784] = function(S)
        -- 0x00042784 BNE
        if S.R11 ~= S.R13 then S.pc = 0x423b0 else S.pc = 0x42788 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42784] = 1

EsoDoom.AotBlocks[0x42788] = function(S)
        -- 0x00042788 ADDI
        S.R15 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004278c BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x423b0 else S.pc = 0x42790 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42788] = 2

EsoDoom.AotBlocks[0x42790] = function(S)
        -- 0x00042790 JAL
        S.pc = 0x4266c
        return
end
EsoDoom.AotBlockInsnCounts[0x42790] = 1

EsoDoom.AotBlocks[0x42794] = function(S)
        -- 0x00042794 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042798 LUI
        S.R15 = 0x491000
        -- 0x0004279c ADDI
        S.R10 = BitAnd((S.R15 + (-2016)), 0xFFFFFFFF)
        -- 0x000427a0 JAL
        S.R1 = 0x427a4
        S.pc = 0x1c25c
        return
end
EsoDoom.AotBlockInsnCounts[0x42794] = 4

EsoDoom.AotBlocks[0x427a4] = function(S)
        -- 0x000427a4 LUI
        S.R15 = 0x491000
        -- 0x000427a8 BNE
        if S.R10 ~= S.R0 then S.pc = 0x42824 else S.pc = 0x427ac end
        return
end
EsoDoom.AotBlockInsnCounts[0x427a4] = 2

EsoDoom.AotBlocks[0x427ac] = function(S)
        -- 0x000427ac LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x000427b0 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffb)
        -- 0x000427b4 BEQ
        if S.R15 == S.R0 then S.pc = 0x42800 else S.pc = 0x427b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x427ac] = 3

EsoDoom.AotBlocks[0x427b8] = function(S)
        -- 0x000427b8 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x000427bc LUI
        S.R10 = 0x490000
        -- 0x000427c0 ADDI
        S.R10 = BitAnd((S.R10 + (1820)), 0xFFFFFFFF)
        -- 0x000427c4 JAL
        S.R1 = 0x427c8
        S.pc = 0x1c25c
        return
end
EsoDoom.AotBlockInsnCounts[0x427b8] = 4

EsoDoom.AotBlocks[0x427c8] = function(S)
        -- 0x000427c8 BEQ
        if S.R10 == S.R0 then S.pc = 0x42418 else S.pc = 0x427cc end
        return
end
EsoDoom.AotBlockInsnCounts[0x427c8] = 1

EsoDoom.AotBlocks[0x427cc] = function(S)
        -- 0x000427cc LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000427d0 LW
        S.R15 = S.mem[(S.R14 + (204))] or 0
        -- 0x000427d4 XORI
        S.R15 = BitAnd(EsoDoom.BitXor(S.R15, 0x1), 0xFFFFFFFF)
        -- 0x000427d8 SW
        S.mem[(S.R14 + (204))] = S.R15
        -- 0x000427dc ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x1)
        -- 0x000427e0 BEQ
        if S.R15 == S.R0 then S.pc = 0x428b0 else S.pc = 0x427e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x427cc] = 6

EsoDoom.AotBlocks[0x427e4] = function(S)
        -- 0x000427e4 LUI
        S.R15 = 0x6a000
        -- 0x000427e8 ADDI
        S.R15 = BitAnd((S.R15 + (-64)), 0xFFFFFFFF)
        -- 0x000427ec SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x000427f0 JAL
        S.pc = 0x42418
        return
end
EsoDoom.AotBlockInsnCounts[0x427e4] = 4

EsoDoom.AotBlocks[0x427f4] = function(S)
        -- 0x000427f4 BLT
        do local a = S.R14; local b = S.R11
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x423b0 else S.pc = 0x427f8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x427f4] = 1

EsoDoom.AotBlocks[0x427f8] = function(S)
        -- 0x000427f8 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x4257c else S.pc = 0x427fc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x427f8] = 1

EsoDoom.AotBlocks[0x427fc] = function(S)
        -- 0x000427fc JAL
        S.pc = 0x423b0
        return
end
EsoDoom.AotBlockInsnCounts[0x427fc] = 1

EsoDoom.AotBlocks[0x42800] = function(S)
        -- 0x00042800 LBU
        do local a = S.R8 + (8); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042804 LUI
        S.R10 = 0x490000
        -- 0x00042808 ADDI
        S.R10 = BitAnd((S.R10 + (1872)), 0xFFFFFFFF)
        -- 0x0004280c JAL
        S.R1 = 0x42810
        S.pc = 0x1c25c
        return
end
EsoDoom.AotBlockInsnCounts[0x42800] = 4

EsoDoom.AotBlocks[0x42810] = function(S)
        -- 0x00042810 BNE
        if S.R10 ~= S.R0 then S.pc = 0x427cc else S.pc = 0x42814 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42810] = 1

EsoDoom.AotBlocks[0x42814] = function(S)
        -- 0x00042814 LW
        S.R15 = S.mem[(S.R3 + (-1156))] or 0
        -- 0x00042818 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0xfffffffb)
        -- 0x0004281c BNE
        if S.R15 ~= S.R0 then S.pc = 0x427b8 else S.pc = 0x42820 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42814] = 3

EsoDoom.AotBlocks[0x42820] = function(S)
        -- 0x00042820 JAL
        S.pc = 0x42418
        return
end
EsoDoom.AotBlockInsnCounts[0x42820] = 1

EsoDoom.AotBlocks[0x42824] = function(S)
        -- 0x00042824 LW
        S.R12 = S.mem[(S.R3 + (540))] or 0
        -- 0x00042828 LUI
        S.R13 = 0x6a000
        -- 0x0004282c ADDI
        S.R13 = BitAnd((S.R13 + (-104)), 0xFFFFFFFF)
        -- 0x00042830 SW
        S.mem[(S.R12 + (224))] = S.R13
        -- 0x00042834 ADDI
        S.R10 = BitAnd((S.R15 + (-2016)), 0xFFFFFFFF)
        -- 0x00042838 ADDI
        S.R11 = BitAnd((S.R2 + (28)), 0xFFFFFFFF)
        -- 0x0004283c JAL
        S.R1 = 0x42840
        S.pc = 0x1c350
        return
end
EsoDoom.AotBlockInsnCounts[0x42824] = 7

EsoDoom.AotBlocks[0x42840] = function(S)
        -- 0x00042840 LW
        S.R11 = S.mem[(S.R3 + (-1776))] or 0
        -- 0x00042844 ADDI
        S.R12 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00042848 LBU
        do local a = S.R2 + (28); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x0004284c LBU
        do local a = S.R2 + (29); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00042850 BEQ
        if S.R11 == S.R12 then S.pc = 0x42894 else S.pc = 0x42854 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42840] = 5

EsoDoom.AotBlocks[0x42854] = function(S)
        -- 0x00042854 LW
        S.R11 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00042858 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x0004285c BGEU
        if S.R12 >= S.R11 then S.pc = 0x42894 else S.pc = 0x42860 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42854] = 3

EsoDoom.AotBlocks[0x42860] = function(S)
        -- 0x00042860 ADDI
        S.R12 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00042864 ADDI
        S.R15 = BitAnd((S.R15 + (-49)), 0xFFFFFFFF)
        -- 0x00042868 MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x0004286c ADDI
        S.R12 = BitAnd((S.R0 + (80)), 0xFFFFFFFF)
        -- 0x00042870 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00042874 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42418 else S.pc = 0x42878 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42860] = 6

EsoDoom.AotBlocks[0x42878] = function(S)
        -- 0x00042878 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x0004287c LUI
        S.R15 = 0x6a000
        -- 0x00042880 ADDI
        S.R15 = BitAnd((S.R15 + (-88)), 0xFFFFFFFF)
        -- 0x00042884 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x00042888 JAL
        S.pc = 0x42418
        return
end
EsoDoom.AotBlockInsnCounts[0x42878] = 5

EsoDoom.AotBlocks[0x4288c] = function(S)
        -- 0x0004288c BEQ
        if S.R15 == S.R0 then S.pc = 0x42788 else S.pc = 0x42890 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4288c] = 1

EsoDoom.AotBlocks[0x42890] = function(S)
        -- 0x00042890 JAL
        S.pc = 0x4257c
        return
end
EsoDoom.AotBlockInsnCounts[0x42890] = 1

EsoDoom.AotBlocks[0x42894] = function(S)
        -- 0x00042894 ADDI
        S.R12 = BitAnd((S.R0 + (10)), 0xFFFFFFFF)
        -- 0x00042898 ADDI
        S.R15 = BitAnd((S.R15 + (-48)), 0xFFFFFFFF)
        -- 0x0004289c MUL
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          S.R15 = BitAnd((a * b), 0xFFFFFFFF) end
        -- 0x000428a0 ADDI
        S.R12 = BitAnd((S.R0 + (83)), 0xFFFFFFFF)
        -- 0x000428a4 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000428a8 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42418 else S.pc = 0x428ac end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42894] = 6

EsoDoom.AotBlocks[0x428ac] = function(S)
        -- 0x000428ac JAL
        S.pc = 0x42878
        return
end
EsoDoom.AotBlockInsnCounts[0x428ac] = 1

EsoDoom.AotBlocks[0x428b0] = function(S)
        -- 0x000428b0 LUI
        S.R15 = 0x6a000
        -- 0x000428b4 ADDI
        S.R15 = BitAnd((S.R15 + (-44)), 0xFFFFFFFF)
        -- 0x000428b8 SW
        S.mem[(S.R14 + (224))] = S.R15
        -- 0x000428bc JAL
        S.pc = 0x42418
        return
end
EsoDoom.AotBlockInsnCounts[0x428b0] = 4

EsoDoom.AotBlocks[0x428c0] = function(S)
        -- 0x000428c0 LW
        S.R14 = S.mem[(S.R3 + (460))] or 0
        -- 0x000428c4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000428c8 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000428cc ADDI
        S.R13 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000428d0 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4299c else S.pc = 0x428d4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x428c0] = 5

EsoDoom.AotBlocks[0x428d4] = function(S)
        -- 0x000428d4 LW
        S.R15 = S.mem[(S.R3 + (540))] or 0
        -- 0x000428d8 LW
        S.R12 = S.mem[(S.R15 + (40))] or 0
        -- 0x000428dc BEQ
        if S.R12 == S.R0 then S.pc = 0x42ac4 else S.pc = 0x428e0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x428d4] = 3

EsoDoom.AotBlocks[0x428e0] = function(S)
        -- 0x000428e0 BEQ
        if S.R14 == S.R13 then S.pc = 0x4299c else S.pc = 0x428e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x428e0] = 1

EsoDoom.AotBlocks[0x428e4] = function(S)
        -- 0x000428e4 LW
        S.R13 = S.mem[(S.R15 + (232))] or 0
        -- 0x000428e8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x42adc else S.pc = 0x428ec end
        return
end
EsoDoom.AotBlockInsnCounts[0x428e4] = 2

EsoDoom.AotBlocks[0x428ec] = function(S)
        -- 0x000428ec ADDI
        S.R13 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000428f0 BEQ
        if S.R14 == S.R13 then S.pc = 0x4299c else S.pc = 0x428f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x428ec] = 2

EsoDoom.AotBlocks[0x428f4] = function(S)
        -- 0x000428f4 LW
        S.R13 = S.mem[(S.R15 + (228))] or 0
        -- 0x000428f8 BNE
        if S.R13 ~= S.R0 then S.pc = 0x42a44 else S.pc = 0x428fc end
        return
end
EsoDoom.AotBlockInsnCounts[0x428f4] = 2

EsoDoom.AotBlocks[0x428fc] = function(S)
        -- 0x000428fc ADDI
        S.R13 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00042900 BEQ
        if S.R14 == S.R13 then S.pc = 0x4299c else S.pc = 0x42904 end
        return
end
EsoDoom.AotBlockInsnCounts[0x428fc] = 2

EsoDoom.AotBlocks[0x42904] = function(S)
        -- 0x00042904 ADDI
        S.R13 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00042908 BEQ
        if S.R14 == S.R13 then S.pc = 0x4299c else S.pc = 0x4290c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42904] = 2

EsoDoom.AotBlocks[0x4290c] = function(S)
        -- 0x0004290c LW
        S.R13 = S.mem[(S.R15 + (196))] or 0
        -- 0x00042910 BEQ
        if S.R13 == S.R0 then S.pc = 0x42bf4 else S.pc = 0x42914 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4290c] = 2

EsoDoom.AotBlocks[0x42914] = function(S)
        -- 0x00042914 LW
        S.R13 = S.mem[(S.R3 + (-1376))] or 0
        -- 0x00042918 ADDI
        S.R17 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x0004291c BEQ
        if S.R13 == S.R17 then S.pc = 0x42c4c else S.pc = 0x42920 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42914] = 3

EsoDoom.AotBlocks[0x42920] = function(S)
        -- 0x00042920 ADDI
        S.R13 = BitAnd((S.R13 + (-1)), 0xFFFFFFFF)
        -- 0x00042924 SW
        S.mem[(S.R3 + (-1376))] = S.R13
        -- 0x00042928 BNE
        if S.R13 ~= S.R0 then S.pc = 0x42bfc else S.pc = 0x4292c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42920] = 3

EsoDoom.AotBlocks[0x4292c] = function(S)
        -- 0x0004292c ADDI
        S.R15 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00042930 SW
        S.mem[(S.R3 + (460))] = S.R15
        -- 0x00042934 ADDI
        S.R15 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042938 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x42d38 else S.pc = 0x4293c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4292c] = 4

EsoDoom.AotBlocks[0x4293c] = function(S)
        -- 0x0004293c LW
        S.R15 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042940 BEQ
        if S.R12 == S.R15 then S.pc = 0x42e2c else S.pc = 0x42944 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4293c] = 2

EsoDoom.AotBlocks[0x42944] = function(S)
        -- 0x00042944 ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042948 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x0004294c SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00042950 LUI
        S.R15 = 0x288df000
        -- 0x00042954 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00042958 ADDI
        S.R15 = BitAnd((S.R15 + (203)), 0xFFFFFFFF)
        -- 0x0004295c MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00042960 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00042964 SW
        S.mem[(S.R3 + (-1372))] = S.R12
        -- 0x00042968 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x0004296c SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00042970 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00042974 SW
        S.mem[(S.R3 + (464))] = S.R15
        -- 0x00042978 ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x0004297c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042980 SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042984 SW
        S.mem[(S.R3 + (-1376))] = S.R12
        -- 0x00042988 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0004298c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00042990 SW
        S.mem[(S.R3 + (480))] = S.R12
        -- 0x00042994 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00042998 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42944] = 22

EsoDoom.AotBlocks[0x42978] = function(S)
        -- 0x00042978 ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x0004297c ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042980 SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042984 SW
        S.mem[(S.R3 + (-1376))] = S.R12
        -- 0x00042988 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0004298c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00042990 SW
        S.mem[(S.R3 + (480))] = S.R12
        -- 0x00042994 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00042998 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42978] = 9

EsoDoom.AotBlocks[0x42988] = function(S)
        -- 0x00042988 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x0004298c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00042990 SW
        S.mem[(S.R3 + (480))] = S.R12
        -- 0x00042994 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00042998 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42988] = 5

EsoDoom.AotBlocks[0x4298c] = function(S)
        -- 0x0004298c LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00042990 SW
        S.mem[(S.R3 + (480))] = S.R12
        -- 0x00042994 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00042998 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4298c] = 4

EsoDoom.AotBlocks[0x4299c] = function(S)
        -- 0x0004299c LW
        S.R12 = S.mem[(S.R3 + (480))] or 0
        -- 0x000429a0 BNE
        if S.R12 ~= S.R0 then S.pc = 0x42988 else S.pc = 0x429a4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4299c] = 2

EsoDoom.AotBlocks[0x429a4] = function(S)
        -- 0x000429a4 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000429a8 ADDI
        S.R15 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x000429ac LW
        S.R14 = S.mem[(S.R14 + (40))] or 0
        -- 0x000429b0 BLT
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x42a34 else S.pc = 0x429b4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x429a4] = 4

EsoDoom.AotBlocks[0x429b4] = function(S)
        -- 0x000429b4 LW
        S.R15 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x000429b8 BEQ
        if S.R14 == S.R15 then S.pc = 0x42c3c else S.pc = 0x429bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x429b4] = 2

EsoDoom.AotBlocks[0x429bc] = function(S)
        -- 0x000429bc ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x000429c0 SUB
        S.R12 = BitAnd((S.R12 - S.R14), 0xFFFFFFFF)
        -- 0x000429c4 SLLI
        S.R13 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x000429c8 LUI
        S.R15 = 0x288df000
        -- 0x000429cc ADD
        S.R13 = BitAnd((S.R13 + S.R12), 0xFFFFFFFF)
        -- 0x000429d0 ADDI
        S.R15 = BitAnd((S.R15 + (203)), 0xFFFFFFFF)
        -- 0x000429d4 MULH
        do local a = S.R13; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x000429d8 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x000429dc SW
        S.mem[(S.R3 + (-1372))] = S.R14
        -- 0x000429e0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x000429e4 SUB
        S.R15 = BitAnd((S.R15 - S.R13), 0xFFFFFFFF)
        -- 0x000429e8 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x000429ec SW
        S.mem[(S.R3 + (464))] = S.R15
        -- 0x000429f0 LW
        S.R13 = S.mem[(S.R3 + (472))] or 0
        -- 0x000429f4 LUI
        S.R14 = 0x55555000
        -- 0x000429f8 ADDI
        S.R14 = BitAnd((S.R14 + (1366)), 0xFFFFFFFF)
        -- 0x000429fc MULH
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00042a00 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00042a04 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00042a08 SW
        S.mem[(S.R3 + (460))] = S.R0
        -- 0x00042a0c ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00042a10 SW
        S.mem[(S.R3 + (480))] = S.R12
        -- 0x00042a14 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00042a18 SLLI
        S.R10 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00042a1c ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00042a20 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00042a24 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00042a28 SW
        S.mem[(S.R3 + (476))] = S.R13
        -- 0x00042a2c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00042a30 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x429bc] = 30

EsoDoom.AotBlocks[0x429f0] = function(S)
        -- 0x000429f0 LW
        S.R13 = S.mem[(S.R3 + (472))] or 0
        -- 0x000429f4 LUI
        S.R14 = 0x55555000
        -- 0x000429f8 ADDI
        S.R14 = BitAnd((S.R14 + (1366)), 0xFFFFFFFF)
        -- 0x000429fc MULH
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R14 = math.floor(p / 0x100000000) end
        -- 0x00042a00 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 31), 0xFFFFFFFF)
        -- 0x00042a04 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00042a08 SW
        S.mem[(S.R3 + (460))] = S.R0
        -- 0x00042a0c ADDI
        S.R12 = BitAnd((S.R0 + (16)), 0xFFFFFFFF)
        -- 0x00042a10 SW
        S.mem[(S.R3 + (480))] = S.R12
        -- 0x00042a14 SUB
        S.R14 = BitAnd((S.R14 - S.R10), 0xFFFFFFFF)
        -- 0x00042a18 SLLI
        S.R10 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x00042a1c ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00042a20 SUB
        S.R13 = BitAnd((S.R13 - S.R14), 0xFFFFFFFF)
        -- 0x00042a24 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00042a28 SW
        S.mem[(S.R3 + (476))] = S.R13
        -- 0x00042a2c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00042a30 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x429f0] = 17

EsoDoom.AotBlocks[0x42a34] = function(S)
        -- 0x00042a34 ADDI
        S.R14 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00042a38 LW
        S.R15 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042a3c BNE
        if S.R14 ~= S.R15 then S.pc = 0x429bc else S.pc = 0x42a40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42a34] = 3

EsoDoom.AotBlocks[0x42a40] = function(S)
        -- 0x00042a40 JAL
        S.pc = 0x42c3c
        return
end
EsoDoom.AotBlockInsnCounts[0x42a40] = 1

EsoDoom.AotBlocks[0x42a44] = function(S)
        -- 0x00042a44 LW
        S.R11 = S.mem[(S.R15 + (236))] or 0
        -- 0x00042a48 BEQ
        if S.R11 == S.R0 then S.pc = 0x42c58 else S.pc = 0x42a4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42a44] = 2

EsoDoom.AotBlocks[0x42a4c] = function(S)
        -- 0x00042a4c LW
        S.R10 = S.mem[(S.R15 + (0))] or 0
        -- 0x00042a50 BEQ
        if S.R11 == S.R10 then S.pc = 0x42c58 else S.pc = 0x42a54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42a4c] = 2

EsoDoom.AotBlocks[0x42a54] = function(S)
        -- 0x00042a54 LW
        S.R15 = S.mem[(S.R3 + (-1364))] or 0
        -- 0x00042a58 ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00042a5c SW
        S.mem[(S.R3 + (460))] = S.R14
        -- 0x00042a60 SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00042a64 ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00042a68 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42d60 else S.pc = 0x42a6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42a54] = 6

EsoDoom.AotBlocks[0x42a6c] = function(S)
        -- 0x00042a6c ADDI
        S.R15 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042a70 BLT
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x42d40 else S.pc = 0x42a74 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42a6c] = 2

EsoDoom.AotBlocks[0x42a74] = function(S)
        -- 0x00042a74 LW
        S.R15 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042a78 BEQ
        if S.R12 == S.R15 then S.pc = 0x42e24 else S.pc = 0x42a7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42a74] = 2

EsoDoom.AotBlocks[0x42a7c] = function(S)
        -- 0x00042a7c ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042a80 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x00042a84 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00042a88 LUI
        S.R15 = 0x288df000
        -- 0x00042a8c ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00042a90 ADDI
        S.R15 = BitAnd((S.R15 + (203)), 0xFFFFFFFF)
        -- 0x00042a94 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00042a98 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00042a9c SW
        S.mem[(S.R3 + (-1372))] = S.R12
        -- 0x00042aa0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00042aa4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00042aa8 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00042aac SW
        S.mem[(S.R3 + (464))] = S.R15
        -- 0x00042ab0 ADDI
        S.R15 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x00042ab4 SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042ab8 ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042abc ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042ac0 JAL
        S.pc = 0x4298c
        return
end
EsoDoom.AotBlockInsnCounts[0x42a7c] = 18

EsoDoom.AotBlocks[0x42ab0] = function(S)
        -- 0x00042ab0 ADDI
        S.R15 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x00042ab4 SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042ab8 ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042abc ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042ac0 JAL
        S.pc = 0x4298c
        return
end
EsoDoom.AotBlockInsnCounts[0x42ab0] = 5

EsoDoom.AotBlocks[0x42ab8] = function(S)
        -- 0x00042ab8 ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042abc ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042ac0 JAL
        S.pc = 0x4298c
        return
end
EsoDoom.AotBlockInsnCounts[0x42ab8] = 3

EsoDoom.AotBlocks[0x42abc] = function(S)
        -- 0x00042abc ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042ac0 JAL
        S.pc = 0x4298c
        return
end
EsoDoom.AotBlockInsnCounts[0x42abc] = 2

EsoDoom.AotBlocks[0x42ac4] = function(S)
        -- 0x00042ac4 ADDI
        S.R14 = BitAnd((S.R0 + (41)), 0xFFFFFFFF)
        -- 0x00042ac8 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042acc SW
        S.mem[(S.R3 + (460))] = S.R13
        -- 0x00042ad0 SW
        S.mem[(S.R3 + (476))] = S.R14
        -- 0x00042ad4 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042ad8 JAL
        S.pc = 0x4298c
        return
end
EsoDoom.AotBlockInsnCounts[0x42ac4] = 6

EsoDoom.AotBlocks[0x42adc] = function(S)
        -- 0x00042adc LUI
        S.R13 = 0x4cb000
        -- 0x00042ae0 ADDI
        S.R13 = BitAnd((S.R13 + (1260)), 0xFFFFFFFF)
        -- 0x00042ae4 LW
        S.R10 = S.mem[(S.R13 + (0))] or 0
        -- 0x00042ae8 LW
        S.R11 = S.mem[(S.R15 + (128))] or 0
        -- 0x00042aec BEQ
        if S.R11 == S.R10 then S.pc = 0x42c44 else S.pc = 0x42af0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42adc] = 5

EsoDoom.AotBlocks[0x42af0] = function(S)
        -- 0x00042af0 SW
        S.mem[(S.R13 + (0))] = S.R11
        -- 0x00042af4 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042af8 LW
        S.R10 = S.mem[(S.R15 + (132))] or 0
        -- 0x00042afc LW
        S.R6 = S.mem[(S.R13 + (4))] or 0
        -- 0x00042b00 BEQ
        if S.R10 == S.R6 then S.pc = 0x42b0c else S.pc = 0x42b04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42af0] = 5

EsoDoom.AotBlocks[0x42af8] = function(S)
        -- 0x00042af8 LW
        S.R10 = S.mem[(S.R15 + (132))] or 0
        -- 0x00042afc LW
        S.R6 = S.mem[(S.R13 + (4))] or 0
        -- 0x00042b00 BEQ
        if S.R10 == S.R6 then S.pc = 0x42b0c else S.pc = 0x42b04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42af8] = 3

EsoDoom.AotBlocks[0x42b04] = function(S)
        -- 0x00042b04 SW
        S.mem[(S.R13 + (4))] = S.R10
        -- 0x00042b08 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042b0c LW
        S.R10 = S.mem[(S.R15 + (136))] or 0
        -- 0x00042b10 LW
        S.R6 = S.mem[(S.R13 + (8))] or 0
        -- 0x00042b14 BEQ
        if S.R10 == S.R6 then S.pc = 0x42b20 else S.pc = 0x42b18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b04] = 5

EsoDoom.AotBlocks[0x42b0c] = function(S)
        -- 0x00042b0c LW
        S.R10 = S.mem[(S.R15 + (136))] or 0
        -- 0x00042b10 LW
        S.R6 = S.mem[(S.R13 + (8))] or 0
        -- 0x00042b14 BEQ
        if S.R10 == S.R6 then S.pc = 0x42b20 else S.pc = 0x42b18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b0c] = 3

EsoDoom.AotBlocks[0x42b18] = function(S)
        -- 0x00042b18 SW
        S.mem[(S.R13 + (8))] = S.R10
        -- 0x00042b1c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042b20 LW
        S.R10 = S.mem[(S.R15 + (140))] or 0
        -- 0x00042b24 LW
        S.R6 = S.mem[(S.R13 + (12))] or 0
        -- 0x00042b28 BEQ
        if S.R10 == S.R6 then S.pc = 0x42b34 else S.pc = 0x42b2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b18] = 5

EsoDoom.AotBlocks[0x42b20] = function(S)
        -- 0x00042b20 LW
        S.R10 = S.mem[(S.R15 + (140))] or 0
        -- 0x00042b24 LW
        S.R6 = S.mem[(S.R13 + (12))] or 0
        -- 0x00042b28 BEQ
        if S.R10 == S.R6 then S.pc = 0x42b34 else S.pc = 0x42b2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b20] = 3

EsoDoom.AotBlocks[0x42b2c] = function(S)
        -- 0x00042b2c SW
        S.mem[(S.R13 + (12))] = S.R10
        -- 0x00042b30 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042b34 LW
        S.R10 = S.mem[(S.R15 + (144))] or 0
        -- 0x00042b38 LW
        S.R6 = S.mem[(S.R13 + (16))] or 0
        -- 0x00042b3c BEQ
        if S.R10 == S.R6 then S.pc = 0x42b48 else S.pc = 0x42b40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b2c] = 5

EsoDoom.AotBlocks[0x42b34] = function(S)
        -- 0x00042b34 LW
        S.R10 = S.mem[(S.R15 + (144))] or 0
        -- 0x00042b38 LW
        S.R6 = S.mem[(S.R13 + (16))] or 0
        -- 0x00042b3c BEQ
        if S.R10 == S.R6 then S.pc = 0x42b48 else S.pc = 0x42b40 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b34] = 3

EsoDoom.AotBlocks[0x42b40] = function(S)
        -- 0x00042b40 SW
        S.mem[(S.R13 + (16))] = S.R10
        -- 0x00042b44 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042b48 LW
        S.R10 = S.mem[(S.R15 + (148))] or 0
        -- 0x00042b4c LW
        S.R6 = S.mem[(S.R13 + (20))] or 0
        -- 0x00042b50 BEQ
        if S.R10 == S.R6 then S.pc = 0x42b5c else S.pc = 0x42b54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b40] = 5

EsoDoom.AotBlocks[0x42b48] = function(S)
        -- 0x00042b48 LW
        S.R10 = S.mem[(S.R15 + (148))] or 0
        -- 0x00042b4c LW
        S.R6 = S.mem[(S.R13 + (20))] or 0
        -- 0x00042b50 BEQ
        if S.R10 == S.R6 then S.pc = 0x42b5c else S.pc = 0x42b54 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b48] = 3

EsoDoom.AotBlocks[0x42b54] = function(S)
        -- 0x00042b54 SW
        S.mem[(S.R13 + (20))] = S.R10
        -- 0x00042b58 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042b5c LW
        S.R10 = S.mem[(S.R15 + (152))] or 0
        -- 0x00042b60 LW
        S.R6 = S.mem[(S.R13 + (24))] or 0
        -- 0x00042b64 BEQ
        if S.R10 == S.R6 then S.pc = 0x42b70 else S.pc = 0x42b68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b54] = 5

EsoDoom.AotBlocks[0x42b5c] = function(S)
        -- 0x00042b5c LW
        S.R10 = S.mem[(S.R15 + (152))] or 0
        -- 0x00042b60 LW
        S.R6 = S.mem[(S.R13 + (24))] or 0
        -- 0x00042b64 BEQ
        if S.R10 == S.R6 then S.pc = 0x42b70 else S.pc = 0x42b68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b5c] = 3

EsoDoom.AotBlocks[0x42b68] = function(S)
        -- 0x00042b68 SW
        S.mem[(S.R13 + (24))] = S.R10
        -- 0x00042b6c ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042b70 LW
        S.R6 = S.mem[(S.R15 + (156))] or 0
        -- 0x00042b74 LW
        S.R10 = S.mem[(S.R13 + (28))] or 0
        -- 0x00042b78 BEQ
        if S.R6 == S.R10 then S.pc = 0x42d24 else S.pc = 0x42b7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b68] = 5

EsoDoom.AotBlocks[0x42b70] = function(S)
        -- 0x00042b70 LW
        S.R6 = S.mem[(S.R15 + (156))] or 0
        -- 0x00042b74 LW
        S.R10 = S.mem[(S.R13 + (28))] or 0
        -- 0x00042b78 BEQ
        if S.R6 == S.R10 then S.pc = 0x42d24 else S.pc = 0x42b7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b70] = 3

EsoDoom.AotBlocks[0x42b7c] = function(S)
        -- 0x00042b7c LW
        S.R10 = S.mem[(S.R15 + (160))] or 0
        -- 0x00042b80 LW
        S.R15 = S.mem[(S.R13 + (32))] or 0
        -- 0x00042b84 SW
        S.mem[(S.R13 + (28))] = S.R6
        -- 0x00042b88 BEQ
        if S.R15 == S.R10 then S.pc = 0x42b90 else S.pc = 0x42b8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b7c] = 4

EsoDoom.AotBlocks[0x42b8c] = function(S)
        -- 0x00042b8c SW
        S.mem[(S.R13 + (32))] = S.R10
        -- 0x00042b90 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00042b94 SW
        S.mem[(S.R3 + (460))] = S.R15
        -- 0x00042b98 ADDI
        S.R15 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042b9c BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42ba4 else S.pc = 0x42ba0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b8c] = 5

EsoDoom.AotBlocks[0x42b90] = function(S)
        -- 0x00042b90 ADDI
        S.R15 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00042b94 SW
        S.mem[(S.R3 + (460))] = S.R15
        -- 0x00042b98 ADDI
        S.R15 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042b9c BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42ba4 else S.pc = 0x42ba0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42b90] = 4

EsoDoom.AotBlocks[0x42ba0] = function(S)
        -- 0x00042ba0 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00042ba4 LW
        S.R15 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042ba8 BEQ
        if S.R12 == S.R15 then S.pc = 0x42d58 else S.pc = 0x42bac end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ba0] = 3

EsoDoom.AotBlocks[0x42ba4] = function(S)
        -- 0x00042ba4 LW
        S.R15 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042ba8 BEQ
        if S.R12 == S.R15 then S.pc = 0x42d58 else S.pc = 0x42bac end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ba4] = 2

EsoDoom.AotBlocks[0x42bac] = function(S)
        -- 0x00042bac ADDI
        S.R13 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042bb0 SUB
        S.R13 = BitAnd((S.R13 - S.R12), 0xFFFFFFFF)
        -- 0x00042bb4 SLLI
        S.R14 = BitAnd((S.R13 * 4), 0xFFFFFFFF)
        -- 0x00042bb8 LUI
        S.R15 = 0x288df000
        -- 0x00042bbc ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00042bc0 ADDI
        S.R15 = BitAnd((S.R15 + (203)), 0xFFFFFFFF)
        -- 0x00042bc4 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00042bc8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00042bcc SW
        S.mem[(S.R3 + (-1372))] = S.R12
        -- 0x00042bd0 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00042bd4 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00042bd8 SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00042bdc SW
        S.mem[(S.R3 + (464))] = S.R15
        -- 0x00042be0 ADDI
        S.R15 = BitAnd((S.R15 + (6)), 0xFFFFFFFF)
        -- 0x00042be4 ADDI
        S.R12 = BitAnd((S.R0 + (70)), 0xFFFFFFFF)
        -- 0x00042be8 SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042bec ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042bf0 JAL
        S.pc = 0x4298c
        return
end
EsoDoom.AotBlockInsnCounts[0x42bac] = 18

EsoDoom.AotBlocks[0x42be0] = function(S)
        -- 0x00042be0 ADDI
        S.R15 = BitAnd((S.R15 + (6)), 0xFFFFFFFF)
        -- 0x00042be4 ADDI
        S.R12 = BitAnd((S.R0 + (70)), 0xFFFFFFFF)
        -- 0x00042be8 SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042bec ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00042bf0 JAL
        S.pc = 0x4298c
        return
end
EsoDoom.AotBlockInsnCounts[0x42be0] = 5

EsoDoom.AotBlocks[0x42bf4] = function(S)
        -- 0x00042bf4 ADDI
        S.R12 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00042bf8 SW
        S.mem[(S.R3 + (-1376))] = S.R12
        -- 0x00042bfc ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00042c00 BEQ
        if S.R14 == S.R13 then S.pc = 0x4299c else S.pc = 0x42c04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42bf4] = 4

EsoDoom.AotBlocks[0x42bfc] = function(S)
        -- 0x00042bfc ADDI
        S.R13 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00042c00 BEQ
        if S.R14 == S.R13 then S.pc = 0x4299c else S.pc = 0x42c04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42bfc] = 2

EsoDoom.AotBlocks[0x42c04] = function(S)
        -- 0x00042c04 LW
        S.R14 = S.mem[(S.R15 + (204))] or 0
        -- 0x00042c08 ANDI
        S.R14 = EsoDoom.BitAnd(S.R14, 0x2)
        -- 0x00042c0c BNE
        if S.R14 ~= S.R0 then S.pc = 0x42c18 else S.pc = 0x42c10 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c04] = 3

EsoDoom.AotBlocks[0x42c10] = function(S)
        -- 0x00042c10 LW
        S.R15 = S.mem[(S.R15 + (52))] or 0
        -- 0x00042c14 BEQ
        if S.R15 == S.R0 then S.pc = 0x4299c else S.pc = 0x42c18 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c10] = 2

EsoDoom.AotBlocks[0x42c18] = function(S)
        -- 0x00042c18 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00042c1c ADDI
        S.R13 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00042c20 ADDI
        S.R14 = BitAnd((S.R0 + (40)), 0xFFFFFFFF)
        -- 0x00042c24 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00042c28 SW
        S.mem[(S.R3 + (460))] = S.R13
        -- 0x00042c2c SW
        S.mem[(S.R3 + (476))] = S.R14
        -- 0x00042c30 SW
        S.mem[(S.R3 + (480))] = S.R12
        -- 0x00042c34 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00042c38 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c18] = 9

EsoDoom.AotBlocks[0x42c3c] = function(S)
        -- 0x00042c3c LW
        S.R15 = S.mem[(S.R3 + (464))] or 0
        -- 0x00042c40 JAL
        S.pc = 0x429f0
        return
end
EsoDoom.AotBlockInsnCounts[0x42c3c] = 2

EsoDoom.AotBlocks[0x42c44] = function(S)
        -- 0x00042c44 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00042c48 JAL
        S.pc = 0x42af8
        return
end
EsoDoom.AotBlockInsnCounts[0x42c44] = 2

EsoDoom.AotBlocks[0x42c4c] = function(S)
        -- 0x00042c4c ADDI
        S.R13 = BitAnd((S.R0 + (70)), 0xFFFFFFFF)
        -- 0x00042c50 SW
        S.mem[(S.R3 + (-1376))] = S.R13
        -- 0x00042c54 JAL
        S.pc = 0x42bfc
        return
end
EsoDoom.AotBlockInsnCounts[0x42c4c] = 3

EsoDoom.AotBlocks[0x42c58] = function(S)
        -- 0x00042c58 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00042c5c BEQ
        if S.R14 == S.R15 then S.pc = 0x4299c else S.pc = 0x42c60 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c58] = 2

EsoDoom.AotBlocks[0x42c60] = function(S)
        -- 0x00042c60 ADDI
        S.R15 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042c64 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00042c68 BGE
        do local a = S.R15; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42c70 else S.pc = 0x42c6c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c60] = 3

EsoDoom.AotBlocks[0x42c6c] = function(S)
        -- 0x00042c6c ADDI
        S.R13 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00042c70 LW
        S.R30 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042c74 LW
        S.R15 = S.mem[(S.R3 + (-1364))] or 0
        -- 0x00042c78 ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00042c7c SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00042c80 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42cd4 else S.pc = 0x42c84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c6c] = 6

EsoDoom.AotBlocks[0x42c70] = function(S)
        -- 0x00042c70 LW
        S.R30 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042c74 LW
        S.R15 = S.mem[(S.R3 + (-1364))] or 0
        -- 0x00042c78 ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00042c7c SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00042c80 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42cd4 else S.pc = 0x42c84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c70] = 5

EsoDoom.AotBlocks[0x42c74] = function(S)
        -- 0x00042c74 LW
        S.R15 = S.mem[(S.R3 + (-1364))] or 0
        -- 0x00042c78 ADDI
        S.R14 = BitAnd((S.R0 + (20)), 0xFFFFFFFF)
        -- 0x00042c7c SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00042c80 BGE
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42cd4 else S.pc = 0x42c84 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c74] = 4

EsoDoom.AotBlocks[0x42c84] = function(S)
        -- 0x00042c84 ADDI
        S.R15 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00042c88 SW
        S.mem[(S.R3 + (460))] = S.R15
        -- 0x00042c8c BEQ
        if S.R13 == S.R30 then S.pc = 0x42d50 else S.pc = 0x42c90 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42c84] = 3

EsoDoom.AotBlocks[0x42c90] = function(S)
        -- 0x00042c90 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042c94 SUB
        S.R12 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x00042c98 SLLI
        S.R14 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00042c9c LUI
        S.R15 = 0x288df000
        -- 0x00042ca0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00042ca4 ADDI
        S.R15 = BitAnd((S.R15 + (203)), 0xFFFFFFFF)
        -- 0x00042ca8 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00042cac SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00042cb0 SW
        S.mem[(S.R3 + (-1372))] = S.R13
        -- 0x00042cb4 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00042cb8 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00042cbc SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00042cc0 SW
        S.mem[(S.R3 + (464))] = S.R15
        -- 0x00042cc4 ADDI
        S.R15 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x00042cc8 SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042ccc ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042cd0 JAL
        S.pc = 0x42abc
        return
end
EsoDoom.AotBlockInsnCounts[0x42c90] = 17

EsoDoom.AotBlocks[0x42cc4] = function(S)
        -- 0x00042cc4 ADDI
        S.R15 = BitAnd((S.R15 + (5)), 0xFFFFFFFF)
        -- 0x00042cc8 SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042ccc ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042cd0 JAL
        S.pc = 0x42abc
        return
end
EsoDoom.AotBlockInsnCounts[0x42cc4] = 4

EsoDoom.AotBlocks[0x42cd4] = function(S)
        -- 0x00042cd4 ADDI
        S.R15 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00042cd8 SW
        S.mem[(S.R3 + (460))] = S.R15
        -- 0x00042cdc BEQ
        if S.R13 == S.R30 then S.pc = 0x42d48 else S.pc = 0x42ce0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42cd4] = 3

EsoDoom.AotBlocks[0x42cd8] = function(S)
        -- 0x00042cd8 SW
        S.mem[(S.R3 + (460))] = S.R15
        -- 0x00042cdc BEQ
        if S.R13 == S.R30 then S.pc = 0x42d48 else S.pc = 0x42ce0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42cd8] = 2

EsoDoom.AotBlocks[0x42ce0] = function(S)
        -- 0x00042ce0 ADDI
        S.R12 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042ce4 SUB
        S.R12 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x00042ce8 SLLI
        S.R14 = BitAnd((S.R12 * 4), 0xFFFFFFFF)
        -- 0x00042cec LUI
        S.R15 = 0x288df000
        -- 0x00042cf0 ADD
        S.R14 = BitAnd((S.R14 + S.R12), 0xFFFFFFFF)
        -- 0x00042cf4 ADDI
        S.R15 = BitAnd((S.R15 + (203)), 0xFFFFFFFF)
        -- 0x00042cf8 MULH
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R15 = math.floor(p / 0x100000000) end
        -- 0x00042cfc SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 31), 0xFFFFFFFF)
        -- 0x00042d00 SW
        S.mem[(S.R3 + (-1372))] = S.R13
        -- 0x00042d04 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 4), 0xFFFFFFFF)
        -- 0x00042d08 SUB
        S.R15 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00042d0c SLLI
        S.R15 = BitAnd((S.R15 * 8), 0xFFFFFFFF)
        -- 0x00042d10 SW
        S.mem[(S.R3 + (464))] = S.R15
        -- 0x00042d14 ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x00042d18 SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042d1c ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042d20 JAL
        S.pc = 0x42abc
        return
end
EsoDoom.AotBlockInsnCounts[0x42ce0] = 17

EsoDoom.AotBlocks[0x42d14] = function(S)
        -- 0x00042d14 ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x00042d18 SW
        S.mem[(S.R3 + (476))] = S.R15
        -- 0x00042d1c ADDI
        S.R12 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042d20 JAL
        S.pc = 0x42abc
        return
end
EsoDoom.AotBlockInsnCounts[0x42d14] = 4

EsoDoom.AotBlocks[0x42d24] = function(S)
        -- 0x00042d24 LW
        S.R10 = S.mem[(S.R15 + (160))] or 0
        -- 0x00042d28 LW
        S.R6 = S.mem[(S.R13 + (32))] or 0
        -- 0x00042d2c BNE
        if S.R6 ~= S.R10 then S.pc = 0x42b8c else S.pc = 0x42d30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42d24] = 3

EsoDoom.AotBlocks[0x42d30] = function(S)
        -- 0x00042d30 BEQ
        if S.R11 == S.R0 then S.pc = 0x428ec else S.pc = 0x42d34 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42d30] = 1

EsoDoom.AotBlocks[0x42d34] = function(S)
        -- 0x00042d34 JAL
        S.pc = 0x42b90
        return
end
EsoDoom.AotBlockInsnCounts[0x42d34] = 1

EsoDoom.AotBlocks[0x42d38] = function(S)
        -- 0x00042d38 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00042d3c JAL
        S.pc = 0x4293c
        return
end
EsoDoom.AotBlockInsnCounts[0x42d38] = 2

EsoDoom.AotBlocks[0x42d40] = function(S)
        -- 0x00042d40 ADDI
        S.R12 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x00042d44 JAL
        S.pc = 0x42a74
        return
end
EsoDoom.AotBlockInsnCounts[0x42d40] = 2

EsoDoom.AotBlocks[0x42d48] = function(S)
        -- 0x00042d48 LW
        S.R15 = S.mem[(S.R3 + (464))] or 0
        -- 0x00042d4c JAL
        S.pc = 0x42d14
        return
end
EsoDoom.AotBlockInsnCounts[0x42d48] = 2

EsoDoom.AotBlocks[0x42d50] = function(S)
        -- 0x00042d50 LW
        S.R15 = S.mem[(S.R3 + (464))] or 0
        -- 0x00042d54 JAL
        S.pc = 0x42cc4
        return
end
EsoDoom.AotBlockInsnCounts[0x42d50] = 2

EsoDoom.AotBlocks[0x42d58] = function(S)
        -- 0x00042d58 LW
        S.R15 = S.mem[(S.R3 + (464))] or 0
        -- 0x00042d5c JAL
        S.pc = 0x42be0
        return
end
EsoDoom.AotBlockInsnCounts[0x42d58] = 2

EsoDoom.AotBlocks[0x42d60] = function(S)
        -- 0x00042d60 LW
        S.R13 = S.mem[(S.R11 + (16))] or 0
        -- 0x00042d64 LW
        S.R12 = S.mem[(S.R11 + (12))] or 0
        -- 0x00042d68 LW
        S.R11 = S.mem[(S.R10 + (16))] or 0
        -- 0x00042d6c LW
        S.R10 = S.mem[(S.R10 + (12))] or 0
        -- 0x00042d70 SW
        S.mem[(S.R2 + (12))] = S.R6
        -- 0x00042d74 JAL
        S.R1 = 0x42d78
        S.pc = 0x3c0c0
        return
end
EsoDoom.AotBlockInsnCounts[0x42d60] = 6

EsoDoom.AotBlocks[0x42d78] = function(S)
        -- 0x00042d78 LW
        S.R15 = S.mem[(S.R3 + (540))] or 0
        -- 0x00042d7c LW
        S.R6 = S.mem[(S.R2 + (12))] or 0
        -- 0x00042d80 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x00042d84 LW
        S.R13 = S.mem[(S.R14 + (32))] or 0
        -- 0x00042d88 BGEU
        if S.R13 >= S.R10 then S.pc = 0x42e34 else S.pc = 0x42d8c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42d78] = 5

EsoDoom.AotBlocks[0x42d8c] = function(S)
        -- 0x00042d8c LUI
        S.R14 = 0x80000000
        -- 0x00042d90 SUB
        S.R31 = BitAnd((S.R10 - S.R13), 0xFFFFFFFF)
        -- 0x00042d94 ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00042d98 SLTU
        S.R14 = (S.R31 < S.R14) and 1 or 0
        -- 0x00042d9c XORI
        S.R14 = BitAnd(EsoDoom.BitXor(S.R14, 0x1), 0xFFFFFFFF)
        -- 0x00042da0 LW
        S.R12 = S.mem[(S.R15 + (40))] or 0
        -- 0x00042da4 ADDI
        S.R13 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042da8 SW
        S.mem[(S.R3 + (480))] = S.R13
        -- 0x00042dac ADDI
        S.R10 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042db0 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00042db4 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42dbc else S.pc = 0x42db8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42d8c] = 11

EsoDoom.AotBlocks[0x42da0] = function(S)
        -- 0x00042da0 LW
        S.R12 = S.mem[(S.R15 + (40))] or 0
        -- 0x00042da4 ADDI
        S.R13 = BitAnd((S.R0 + (35)), 0xFFFFFFFF)
        -- 0x00042da8 SW
        S.mem[(S.R3 + (480))] = S.R13
        -- 0x00042dac ADDI
        S.R10 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042db0 ADDI
        S.R13 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00042db4 BGE
        do local a = S.R10; local b = S.R12
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x42dbc else S.pc = 0x42db8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42da0] = 6

EsoDoom.AotBlocks[0x42db8] = function(S)
        -- 0x00042db8 ADDI
        S.R13 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00042dbc LW
        S.R30 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042dc0 BEQ
        if S.R13 == S.R30 then S.pc = 0x42e54 else S.pc = 0x42dc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42db8] = 3

EsoDoom.AotBlocks[0x42dbc] = function(S)
        -- 0x00042dbc LW
        S.R30 = S.mem[(S.R3 + (-1372))] or 0
        -- 0x00042dc0 BEQ
        if S.R13 == S.R30 then S.pc = 0x42e54 else S.pc = 0x42dc4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42dbc] = 2

EsoDoom.AotBlocks[0x42dc4] = function(S)
        -- 0x00042dc4 ADDI
        S.R17 = BitAnd((S.R0 + (100)), 0xFFFFFFFF)
        -- 0x00042dc8 SUB
        S.R17 = BitAnd((S.R17 - S.R13), 0xFFFFFFFF)
        -- 0x00042dcc SLLI
        S.R10 = BitAnd((S.R17 * 4), 0xFFFFFFFF)
        -- 0x00042dd0 LUI
        S.R29 = 0x288df000
        -- 0x00042dd4 ADD
        S.R10 = BitAnd((S.R10 + S.R17), 0xFFFFFFFF)
        -- 0x00042dd8 ADDI
        S.R29 = BitAnd((S.R29 + (203)), 0xFFFFFFFF)
        -- 0x00042ddc MULH
        do local a = S.R10; local b = S.R29
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          local p = a * b
          if p < 0 then p = p + 1 end
          S.R29 = math.floor(p / 0x100000000) end
        -- 0x00042de0 SRAI
        S.R10 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R10, 31), 0xFFFFFFFF)
        -- 0x00042de4 SW
        S.mem[(S.R3 + (-1372))] = S.R13
        -- 0x00042de8 ADDI
        S.R30 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00042dec SRAI
        S.R29 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R29, 4), 0xFFFFFFFF)
        -- 0x00042df0 SUB
        S.R29 = BitAnd((S.R29 - S.R10), 0xFFFFFFFF)
        -- 0x00042df4 SLLI
        S.R29 = BitAnd((S.R29 * 8), 0xFFFFFFFF)
        -- 0x00042df8 SW
        S.mem[(S.R3 + (464))] = S.R29
        -- 0x00042dfc LUI
        S.R10 = 0x20000000
        -- 0x00042e00 BGEU
        if S.R31 >= S.R10 then S.pc = 0x42e48 else S.pc = 0x42e04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42dc4] = 16

EsoDoom.AotBlocks[0x42dfc] = function(S)
        -- 0x00042dfc LUI
        S.R10 = 0x20000000
        -- 0x00042e00 BGEU
        if S.R31 >= S.R10 then S.pc = 0x42e48 else S.pc = 0x42e04 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42dfc] = 2

EsoDoom.AotBlocks[0x42e04] = function(S)
        -- 0x00042e04 ADDI
        S.R29 = BitAnd((S.R29 + (7)), 0xFFFFFFFF)
        -- 0x00042e08 LW
        S.R14 = S.mem[(S.R3 + (460))] or 0
        -- 0x00042e0c SW
        S.mem[(S.R3 + (476))] = S.R29
        -- 0x00042e10 ADDI
        S.R29 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00042e14 BLT
        do local a = S.R29; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x42ab8 else S.pc = 0x42e18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42e04] = 5

EsoDoom.AotBlocks[0x42e08] = function(S)
        -- 0x00042e08 LW
        S.R14 = S.mem[(S.R3 + (460))] or 0
        -- 0x00042e0c SW
        S.mem[(S.R3 + (476))] = S.R29
        -- 0x00042e10 ADDI
        S.R29 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00042e14 BLT
        do local a = S.R29; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x42ab8 else S.pc = 0x42e18 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x42e08] = 4

EsoDoom.AotBlocks[0x42e18] = function(S)
        -- 0x00042e18 LW
        S.R29 = S.mem[(S.R15 + (228))] or 0
        -- 0x00042e1c BNE
        if S.R29 ~= S.R0 then S.pc = 0x42c74 else S.pc = 0x42e20 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42e18] = 2

EsoDoom.AotBlocks[0x42e20] = function(S)
        -- 0x00042e20 JAL
        S.pc = 0x42904
        return
end
EsoDoom.AotBlockInsnCounts[0x42e20] = 1

EsoDoom.AotBlocks[0x42e24] = function(S)
        -- 0x00042e24 LW
        S.R15 = S.mem[(S.R3 + (464))] or 0
        -- 0x00042e28 JAL
        S.pc = 0x42ab0
        return
end
EsoDoom.AotBlockInsnCounts[0x42e24] = 2

EsoDoom.AotBlocks[0x42e2c] = function(S)
        -- 0x00042e2c LW
        S.R15 = S.mem[(S.R3 + (464))] or 0
        -- 0x00042e30 JAL
        S.pc = 0x42978
        return
end
EsoDoom.AotBlockInsnCounts[0x42e2c] = 2

EsoDoom.AotBlocks[0x42e34] = function(S)
        -- 0x00042e34 LUI
        S.R14 = 0x80000000
        -- 0x00042e38 SUB
        S.R31 = BitAnd((S.R13 - S.R10), 0xFFFFFFFF)
        -- 0x00042e3c ADDI
        S.R14 = BitAnd((S.R14 + (1)), 0xFFFFFFFF)
        -- 0x00042e40 SLTU
        S.R14 = (S.R31 < S.R14) and 1 or 0
        -- 0x00042e44 JAL
        S.pc = 0x42da0
        return
end
EsoDoom.AotBlockInsnCounts[0x42e34] = 5

EsoDoom.AotBlocks[0x42e48] = function(S)
        -- 0x00042e48 BEQ
        if S.R14 == S.R0 then S.pc = 0x42e5c else S.pc = 0x42e4c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42e48] = 1

EsoDoom.AotBlocks[0x42e4c] = function(S)
        -- 0x00042e4c ADDI
        S.R29 = BitAnd((S.R29 + (3)), 0xFFFFFFFF)
        -- 0x00042e50 JAL
        S.pc = 0x42e08
        return
end
EsoDoom.AotBlockInsnCounts[0x42e4c] = 2

EsoDoom.AotBlocks[0x42e54] = function(S)
        -- 0x00042e54 LW
        S.R29 = S.mem[(S.R3 + (464))] or 0
        -- 0x00042e58 JAL
        S.pc = 0x42dfc
        return
end
EsoDoom.AotBlockInsnCounts[0x42e54] = 2

EsoDoom.AotBlocks[0x42e5c] = function(S)
        -- 0x00042e5c ADDI
        S.R29 = BitAnd((S.R29 + (4)), 0xFFFFFFFF)
        -- 0x00042e60 JAL
        S.pc = 0x42e08
        return
end
EsoDoom.AotBlockInsnCounts[0x42e5c] = 2

EsoDoom.AotBlocks[0x42e64] = function(S)
        -- 0x00042e64 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00042e68 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00042e6c LW
        S.R15 = S.mem[(S.R3 + (540))] or 0
        -- 0x00042e70 LUI
        S.R14 = 0x484000
        -- 0x00042e74 ADDI
        S.R14 = BitAnd((S.R14 + (588)), 0xFFFFFFFF)
        -- 0x00042e78 LW
        S.R11 = S.mem[(S.R15 + (120))] or 0
        -- 0x00042e7c SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00042e80 ADDI
        S.R12 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00042e84 SLLI
        S.R13 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x00042e88 ADD
        S.R13 = BitAnd((S.R13 + S.R11), 0xFFFFFFFF)
        -- 0x00042e8c SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x00042e90 ADD
        S.R14 = BitAnd((S.R14 + S.R13), 0xFFFFFFFF)
        -- 0x00042e94 LW
        S.R14 = S.mem[(S.R14 + (0))] or 0
        -- 0x00042e98 BEQ
        if S.R14 == S.R12 then S.pc = 0x42fe8 else S.pc = 0x42e9c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42e64] = 14

EsoDoom.AotBlocks[0x42e9c] = function(S)
        -- 0x00042e9c ADDI
        S.R14 = BitAnd((S.R14 + (41)), 0xFFFFFFFF)
        -- 0x00042ea0 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x00042ea4 ADD
        S.R14 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00042ea8 LW
        S.R13 = S.mem[(S.R15 + (76))] or 0
        -- 0x00042eac LUI
        S.R12 = 0x4cb000
        -- 0x00042eb0 LW
        S.R10 = S.mem[(S.R15 + (88))] or 0
        -- 0x00042eb4 ADDI
        S.R12 = BitAnd((S.R12 + (1964)), 0xFFFFFFFF)
        -- 0x00042eb8 SLTIU
        S.R13 = (S.R13 < 0x1) and 1 or 0
        -- 0x00042ebc SW
        S.mem[(S.R12 + (16))] = S.R14
        -- 0x00042ec0 SW
        S.mem[(S.R12 + (28))] = S.R11
        -- 0x00042ec4 SUB
        S.R14 = BitAnd((S.R0 - S.R13), 0xFFFFFFFF)
        -- 0x00042ec8 BEQ
        if S.R10 == S.R0 then S.pc = 0x42ed0 else S.pc = 0x42ecc end
        return
end
EsoDoom.AotBlockInsnCounts[0x42e9c] = 12

EsoDoom.AotBlocks[0x42ea8] = function(S)
        -- 0x00042ea8 LW
        S.R13 = S.mem[(S.R15 + (76))] or 0
        -- 0x00042eac LUI
        S.R12 = 0x4cb000
        -- 0x00042eb0 LW
        S.R10 = S.mem[(S.R15 + (88))] or 0
        -- 0x00042eb4 ADDI
        S.R12 = BitAnd((S.R12 + (1964)), 0xFFFFFFFF)
        -- 0x00042eb8 SLTIU
        S.R13 = (S.R13 < 0x1) and 1 or 0
        -- 0x00042ebc SW
        S.mem[(S.R12 + (16))] = S.R14
        -- 0x00042ec0 SW
        S.mem[(S.R12 + (28))] = S.R11
        -- 0x00042ec4 SUB
        S.R14 = BitAnd((S.R0 - S.R13), 0xFFFFFFFF)
        -- 0x00042ec8 BEQ
        if S.R10 == S.R0 then S.pc = 0x42ed0 else S.pc = 0x42ecc end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ea8] = 9

EsoDoom.AotBlocks[0x42ecc] = function(S)
        -- 0x00042ecc ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00042ed0 LUI
        S.R13 = 0x4cb000
        -- 0x00042ed4 LW
        S.R12 = S.mem[(S.R15 + (80))] or 0
        -- 0x00042ed8 ADDI
        S.R13 = BitAnd((S.R13 + (1248)), 0xFFFFFFFF)
        -- 0x00042edc SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x00042ee0 BEQ
        if S.R12 == S.R0 then S.pc = 0x42f44 else S.pc = 0x42ee4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ecc] = 6

EsoDoom.AotBlocks[0x42ed0] = function(S)
        -- 0x00042ed0 LUI
        S.R13 = 0x4cb000
        -- 0x00042ed4 LW
        S.R12 = S.mem[(S.R15 + (80))] or 0
        -- 0x00042ed8 ADDI
        S.R13 = BitAnd((S.R13 + (1248)), 0xFFFFFFFF)
        -- 0x00042edc SW
        S.mem[(S.R13 + (0))] = S.R14
        -- 0x00042ee0 BEQ
        if S.R12 == S.R0 then S.pc = 0x42f44 else S.pc = 0x42ee4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ed0] = 5

EsoDoom.AotBlocks[0x42ee4] = function(S)
        -- 0x00042ee4 ADDI
        S.R14 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042ee8 LW
        S.R12 = S.mem[(S.R15 + (92))] or 0
        -- 0x00042eec BEQ
        if S.R12 == S.R0 then S.pc = 0x42ef4 else S.pc = 0x42ef0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ee4] = 3

EsoDoom.AotBlocks[0x42ee8] = function(S)
        -- 0x00042ee8 LW
        S.R12 = S.mem[(S.R15 + (92))] or 0
        -- 0x00042eec BEQ
        if S.R12 == S.R0 then S.pc = 0x42ef4 else S.pc = 0x42ef0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ee8] = 2

EsoDoom.AotBlocks[0x42ef0] = function(S)
        -- 0x00042ef0 ADDI
        S.R14 = BitAnd((S.R0 + (4)), 0xFFFFFFFF)
        -- 0x00042ef4 LW
        S.R12 = S.mem[(S.R15 + (84))] or 0
        -- 0x00042ef8 SW
        S.mem[(S.R13 + (4))] = S.R14
        -- 0x00042efc BEQ
        if S.R12 == S.R0 then S.pc = 0x42f3c else S.pc = 0x42f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ef0] = 4

EsoDoom.AotBlocks[0x42ef4] = function(S)
        -- 0x00042ef4 LW
        S.R12 = S.mem[(S.R15 + (84))] or 0
        -- 0x00042ef8 SW
        S.mem[(S.R13 + (4))] = S.R14
        -- 0x00042efc BEQ
        if S.R12 == S.R0 then S.pc = 0x42f3c else S.pc = 0x42f00 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ef4] = 3

EsoDoom.AotBlocks[0x42f00] = function(S)
        -- 0x00042f00 ADDI
        S.R14 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00042f04 LW
        S.R15 = S.mem[(S.R15 + (96))] or 0
        -- 0x00042f08 BEQ
        if S.R15 == S.R0 then S.pc = 0x42f10 else S.pc = 0x42f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42f00] = 3

EsoDoom.AotBlocks[0x42f04] = function(S)
        -- 0x00042f04 LW
        S.R15 = S.mem[(S.R15 + (96))] or 0
        -- 0x00042f08 BEQ
        if S.R15 == S.R0 then S.pc = 0x42f10 else S.pc = 0x42f0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42f04] = 2

EsoDoom.AotBlocks[0x42f0c] = function(S)
        -- 0x00042f0c ADDI
        S.R14 = BitAnd((S.R0 + (5)), 0xFFFFFFFF)
        -- 0x00042f10 SW
        S.mem[(S.R13 + (8))] = S.R14
        -- 0x00042f14 JAL
        S.R1 = 0x42f18
        S.pc = 0x428c0
        return
end
EsoDoom.AotBlockInsnCounts[0x42f0c] = 3

EsoDoom.AotBlocks[0x42f10] = function(S)
        -- 0x00042f10 SW
        S.mem[(S.R13 + (8))] = S.R14
        -- 0x00042f14 JAL
        S.R1 = 0x42f18
        S.pc = 0x428c0
        return
end
EsoDoom.AotBlockInsnCounts[0x42f10] = 2

EsoDoom.AotBlocks[0x42f18] = function(S)
        -- 0x00042f18 LW
        S.R14 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00042f1c LW
        S.R15 = S.mem[(S.R3 + (520))] or 0
        -- 0x00042f20 SLTIU
        S.R12 = (S.R14 < 0x1) and 1 or 0
        -- 0x00042f24 SW
        S.mem[(S.R3 + (512))] = S.R12
        -- 0x00042f28 BEQ
        if S.R15 == S.R0 then S.pc = 0x42f4c else S.pc = 0x42f2c end
        return
end
EsoDoom.AotBlockInsnCounts[0x42f18] = 5

EsoDoom.AotBlocks[0x42f2c] = function(S)
        -- 0x00042f2c BNE
        if S.R14 ~= S.R0 then S.pc = 0x42fc4 else S.pc = 0x42f30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42f2c] = 1

EsoDoom.AotBlocks[0x42f30] = function(S)
        -- 0x00042f30 ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042f34 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00042f38 JAL
        S.pc = 0x42f50
        return
end
EsoDoom.AotBlockInsnCounts[0x42f30] = 3

EsoDoom.AotBlocks[0x42f3c] = function(S)
        -- 0x00042f3c ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00042f40 JAL
        S.pc = 0x42f04
        return
end
EsoDoom.AotBlockInsnCounts[0x42f3c] = 2

EsoDoom.AotBlocks[0x42f44] = function(S)
        -- 0x00042f44 ADDI
        S.R14 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x00042f48 JAL
        S.pc = 0x42ee8
        return
end
EsoDoom.AotBlockInsnCounts[0x42f44] = 2

EsoDoom.AotBlocks[0x42f4c] = function(S)
        -- 0x00042f4c ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00042f50 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00042f54 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00042f58 SW
        S.mem[(S.R3 + (504))] = S.R15
        -- 0x00042f5c SW
        S.mem[(S.R3 + (508))] = S.R10
        -- 0x00042f60 LW
        S.R15 = S.mem[(S.R14 + (104))] or 0
        -- 0x00042f64 BEQ
        if S.R13 == S.R0 then S.pc = 0x42fd0 else S.pc = 0x42f68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42f4c] = 7

EsoDoom.AotBlocks[0x42f50] = function(S)
        -- 0x00042f50 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00042f54 LW
        S.R13 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00042f58 SW
        S.mem[(S.R3 + (504))] = S.R15
        -- 0x00042f5c SW
        S.mem[(S.R3 + (508))] = S.R10
        -- 0x00042f60 LW
        S.R15 = S.mem[(S.R14 + (104))] or 0
        -- 0x00042f64 BEQ
        if S.R13 == S.R0 then S.pc = 0x42fd0 else S.pc = 0x42f68 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42f50] = 6

EsoDoom.AotBlocks[0x42f68] = function(S)
        -- 0x00042f68 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042f6c LW
        S.R12 = S.mem[(S.R14 + (108))] or 0
        -- 0x00042f70 BNE
        if S.R13 ~= S.R11 then S.pc = 0x42fa8 else S.pc = 0x42f74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42f68] = 3

EsoDoom.AotBlocks[0x42f74] = function(S)
        -- 0x00042f74 LW
        S.R13 = S.mem[(S.R14 + (112))] or 0
        -- 0x00042f78 LW
        S.R14 = S.mem[(S.R14 + (116))] or 0
        -- 0x00042f7c SUB
        S.R15 = BitAnd((S.R15 - S.R12), 0xFFFFFFFF)
        -- 0x00042f80 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x00042f84 ADD
        S.R12 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00042f88 LW
        S.R15 = S.mem[(S.R3 + (524))] or 0
        -- 0x00042f8c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00042f90 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00042f94 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00042f98 SW
        S.mem[(S.R3 + (484))] = S.R12
        -- 0x00042f9c SW
        S.mem[(S.R3 + (524))] = S.R15
        -- 0x00042fa0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00042fa4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42f74] = 13

EsoDoom.AotBlocks[0x42f84] = function(S)
        -- 0x00042f84 ADD
        S.R12 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00042f88 LW
        S.R15 = S.mem[(S.R3 + (524))] or 0
        -- 0x00042f8c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00042f90 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00042f94 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00042f98 SW
        S.mem[(S.R3 + (484))] = S.R12
        -- 0x00042f9c SW
        S.mem[(S.R3 + (524))] = S.R15
        -- 0x00042fa0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00042fa4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42f84] = 9

EsoDoom.AotBlocks[0x42f88] = function(S)
        -- 0x00042f88 LW
        S.R15 = S.mem[(S.R3 + (524))] or 0
        -- 0x00042f8c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00042f90 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00042f94 ADDI
        S.R15 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00042f98 SW
        S.mem[(S.R3 + (484))] = S.R12
        -- 0x00042f9c SW
        S.mem[(S.R3 + (524))] = S.R15
        -- 0x00042fa0 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00042fa4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42f88] = 8

EsoDoom.AotBlocks[0x42fa8] = function(S)
        -- 0x00042fa8 ADDI
        S.R11 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x00042fac ADD
        S.R12 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00042fb0 LW
        S.R15 = S.mem[(S.R14 + (112))] or 0
        -- 0x00042fb4 BNE
        if S.R13 ~= S.R11 then S.pc = 0x42ff0 else S.pc = 0x42fb8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42fa8] = 4

EsoDoom.AotBlocks[0x42fb8] = function(S)
        -- 0x00042fb8 LW
        S.R14 = S.mem[(S.R14 + (116))] or 0
        -- 0x00042fbc SUB
        S.R15 = BitAnd((S.R12 - S.R15), 0xFFFFFFFF)
        -- 0x00042fc0 JAL
        S.pc = 0x42f84
        return
end
EsoDoom.AotBlockInsnCounts[0x42fb8] = 3

EsoDoom.AotBlocks[0x42fc4] = function(S)
        -- 0x00042fc4 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00042fc8 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00042fcc JAL
        S.pc = 0x42f50
        return
end
EsoDoom.AotBlockInsnCounts[0x42fc4] = 3

EsoDoom.AotBlocks[0x42fd0] = function(S)
        -- 0x00042fd0 LW
        S.R13 = S.mem[(S.R14 + (108))] or 0
        -- 0x00042fd4 LW
        S.R12 = S.mem[(S.R14 + (112))] or 0
        -- 0x00042fd8 LW
        S.R14 = S.mem[(S.R14 + (116))] or 0
        -- 0x00042fdc SUB
        S.R15 = BitAnd((S.R13 - S.R15), 0xFFFFFFFF)
        -- 0x00042fe0 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00042fe4 JAL
        S.pc = 0x42f84
        return
end
EsoDoom.AotBlockInsnCounts[0x42fd0] = 6

EsoDoom.AotBlocks[0x42fe8] = function(S)
        -- 0x00042fe8 ADDI
        S.R14 = BitAnd((S.R3 + (-1380)), 0xFFFFFFFF)
        -- 0x00042fec JAL
        S.pc = 0x42ea8
        return
end
EsoDoom.AotBlockInsnCounts[0x42fe8] = 2

EsoDoom.AotBlocks[0x42ff0] = function(S)
        -- 0x00042ff0 LW
        S.R14 = S.mem[(S.R14 + (116))] or 0
        -- 0x00042ff4 ADD
        S.R15 = BitAnd((S.R15 + S.R12), 0xFFFFFFFF)
        -- 0x00042ff8 ADDI
        S.R11 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00042ffc SUB
        S.R12 = BitAnd((S.R15 - S.R14), 0xFFFFFFFF)
        -- 0x00043000 BEQ
        if S.R13 == S.R11 then S.pc = 0x42f88 else S.pc = 0x43004 end
        return
end
EsoDoom.AotBlockInsnCounts[0x42ff0] = 5

EsoDoom.AotBlocks[0x43004] = function(S)
        -- 0x00043004 JAL
        S.pc = 0x42f84
        return
end
EsoDoom.AotBlockInsnCounts[0x43004] = 1

EsoDoom.AotBlocks[0x43008] = function(S)
        -- 0x00043008 LW
        S.R15 = S.mem[(S.R3 + (528))] or 0
        -- 0x0004300c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00043010 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x00043014 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00043018 SW
        S.mem[(S.R3 + (528))] = S.R15
        -- 0x0004301c JAL
        S.R1 = 0x43020
        S.pc = 0x1f548
        return
end
EsoDoom.AotBlockInsnCounts[0x43008] = 6

EsoDoom.AotBlocks[0x43020] = function(S)
        -- 0x00043020 SW
        S.mem[(S.R3 + (472))] = S.R10
        -- 0x00043024 JAL
        S.R1 = 0x43028
        S.pc = 0x42e64
        return
end
EsoDoom.AotBlockInsnCounts[0x43020] = 2

EsoDoom.AotBlocks[0x43028] = function(S)
        -- 0x00043028 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x0004302c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043030 LW
        S.R14 = S.mem[(S.R14 + (40))] or 0
        -- 0x00043034 SW
        S.mem[(S.R3 + (-1364))] = S.R14
        -- 0x00043038 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004303c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43028] = 6

EsoDoom.AotBlocks[0x43030] = function(S)
        -- 0x00043030 LW
        S.R14 = S.mem[(S.R14 + (40))] or 0
        -- 0x00043034 SW
        S.mem[(S.R3 + (-1364))] = S.R14
        -- 0x00043038 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004303c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43030] = 4

EsoDoom.AotBlocks[0x43040] = function(S)
        -- 0x00043040 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043044 LW
        S.R13 = S.mem[(S.R14 + (56))] or 0
        -- 0x00043048 LW
        S.R15 = S.mem[(S.R14 + (228))] or 0
        -- 0x0004304c BEQ
        if S.R13 == S.R0 then S.pc = 0x43060 else S.pc = 0x43050 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43040] = 4

EsoDoom.AotBlocks[0x43050] = function(S)
        -- 0x00043050 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 6), 0xFFFFFFFF)
        -- 0x00043054 ADDI
        S.R12 = BitAnd((S.R0 + (12)), 0xFFFFFFFF)
        -- 0x00043058 SUB
        S.R13 = BitAnd((S.R12 - S.R13), 0xFFFFFFFF)
        -- 0x0004305c BLT
        do local a = S.R15; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43140 else S.pc = 0x43060 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43050] = 4

EsoDoom.AotBlocks[0x43060] = function(S)
        -- 0x00043060 BEQ
        if S.R15 == S.R0 then S.pc = 0x43090 else S.pc = 0x43064 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43060] = 1

EsoDoom.AotBlocks[0x43064] = function(S)
        -- 0x00043064 ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x00043068 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x0004306c ADDI
        S.R14 = BitAnd((S.R0 + (7)), 0xFFFFFFFF)
        -- 0x00043070 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43128 else S.pc = 0x43074 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43064] = 4

EsoDoom.AotBlocks[0x43074] = function(S)
        -- 0x00043074 LW
        S.R13 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00043078 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x0004307c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00043080 BEQ
        if S.R13 == S.R14 then S.pc = 0x43148 else S.pc = 0x43084 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43074] = 4

EsoDoom.AotBlocks[0x43084] = function(S)
        -- 0x00043084 LW
        S.R13 = S.mem[(S.R3 + (468))] or 0
        -- 0x00043088 BNE
        if S.R13 ~= S.R15 then S.pc = 0x430d0 else S.pc = 0x4308c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43084] = 2

EsoDoom.AotBlocks[0x4308c] = function(S)
        -- 0x0004308c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4308c] = 1

EsoDoom.AotBlocks[0x43090] = function(S)
        -- 0x00043090 LW
        S.R15 = S.mem[(S.R14 + (232))] or 0
        -- 0x00043094 BEQ
        if S.R15 == S.R0 then S.pc = 0x4310c else S.pc = 0x43098 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43090] = 2

EsoDoom.AotBlocks[0x43098] = function(S)
        -- 0x00043098 ADDI
        S.R15 = BitAnd((S.R15 + (7)), 0xFFFFFFFF)
        -- 0x0004309c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 3), 0xFFFFFFFF)
        -- 0x000430a0 ADDI
        S.R14 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000430a4 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43154 else S.pc = 0x430a8 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43098] = 4

EsoDoom.AotBlocks[0x430a8] = function(S)
        -- 0x000430a8 LW
        S.R13 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x000430ac ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x000430b0 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x000430b4 BNE
        if S.R13 ~= S.R14 then S.pc = 0x43084 else S.pc = 0x430b8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x430a8] = 4

EsoDoom.AotBlocks[0x430b8] = function(S)
        -- 0x000430b8 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43084 else S.pc = 0x430bc end end
        return
end
EsoDoom.AotBlockInsnCounts[0x430b8] = 1

EsoDoom.AotBlocks[0x430bc] = function(S)
        -- 0x000430bc ADDI
        S.R14 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000430c0 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43084 else S.pc = 0x430c4 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x430bc] = 2

EsoDoom.AotBlocks[0x430c4] = function(S)
        -- 0x000430c4 ADDI
        S.R15 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x000430c8 LW
        S.R13 = S.mem[(S.R3 + (468))] or 0
        -- 0x000430cc BEQ
        if S.R13 == S.R15 then S.pc = 0x4308c else S.pc = 0x430d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x430c4] = 3

EsoDoom.AotBlocks[0x430c8] = function(S)
        -- 0x000430c8 LW
        S.R13 = S.mem[(S.R3 + (468))] or 0
        -- 0x000430cc BEQ
        if S.R13 == S.R15 then S.pc = 0x4308c else S.pc = 0x430d0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x430c8] = 2

EsoDoom.AotBlocks[0x430d0] = function(S)
        -- 0x000430d0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000430d4 SW
        S.mem[(S.R3 + (468))] = S.R15
        -- 0x000430d8 LW
        S.R10 = S.mem[(S.R3 + (532))] or 0
        -- 0x000430dc ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x000430e0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000430e4 SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x000430e8 JAL
        S.R1 = 0x430ec
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x430d0] = 7

EsoDoom.AotBlocks[0x430ec] = function(S)
        -- 0x000430ec LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x000430f0 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x000430f4 SLLI
        S.R14 = BitAnd((S.R15 * 2), 0xFFFFFFFF)
        -- 0x000430f8 ADD
        S.R15 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x000430fc SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043100 ADD
        S.R10 = BitAnd((S.R10 + S.R15), 0xFFFFFFFF)
        -- 0x00043104 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00043108 JAL
        S.pc = 0x4b628
        return
end
EsoDoom.AotBlockInsnCounts[0x430ec] = 8

EsoDoom.AotBlocks[0x4310c] = function(S)
        -- 0x0004310c LW
        S.R15 = S.mem[(S.R14 + (64))] or 0
        -- 0x00043110 ADDI
        S.R14 = BitAnd((S.R0 + (128)), 0xFFFFFFFF)
        -- 0x00043114 BLT
        do local a = S.R14; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x430c4 else S.pc = 0x43118 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4310c] = 3

EsoDoom.AotBlocks[0x43118] = function(S)
        -- 0x00043118 ANDI
        S.R15 = EsoDoom.BitAnd(S.R15, 0x8)
        -- 0x0004311c BEQ
        if S.R15 == S.R0 then S.pc = 0x43084 else S.pc = 0x43120 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43118] = 2

EsoDoom.AotBlocks[0x43120] = function(S)
        -- 0x00043120 ADDI
        S.R15 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x00043124 JAL
        S.pc = 0x430c8
        return
end
EsoDoom.AotBlockInsnCounts[0x43120] = 2

EsoDoom.AotBlocks[0x43128] = function(S)
        -- 0x00043128 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x0004312c LW
        S.R13 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x00043130 ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00043134 ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00043138 BNE
        if S.R13 ~= S.R14 then S.pc = 0x43084 else S.pc = 0x4313c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43128] = 5

EsoDoom.AotBlocks[0x4313c] = function(S)
        -- 0x0004313c JAL
        S.pc = 0x43148
        return
end
EsoDoom.AotBlockInsnCounts[0x4313c] = 1

EsoDoom.AotBlocks[0x43140] = function(S)
        -- 0x00043140 ADDI
        S.R15 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x00043144 JAL
        S.pc = 0x43060
        return
end
EsoDoom.AotBlockInsnCounts[0x43140] = 2

EsoDoom.AotBlocks[0x43148] = function(S)
        -- 0x00043148 BGE
        do local a = S.R0; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43084 else S.pc = 0x4314c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43148] = 1

EsoDoom.AotBlocks[0x4314c] = function(S)
        -- 0x0004314c ADDI
        S.R15 = BitAnd((S.R0 + (13)), 0xFFFFFFFF)
        -- 0x00043150 JAL
        S.pc = 0x430c8
        return
end
EsoDoom.AotBlockInsnCounts[0x4314c] = 2

EsoDoom.AotBlocks[0x43154] = function(S)
        -- 0x00043154 ADDI
        S.R15 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00043158 LW
        S.R13 = S.mem[(S.R3 + (-1780))] or 0
        -- 0x0004315c ADDI
        S.R14 = BitAnd((S.R0 + (9)), 0xFFFFFFFF)
        -- 0x00043160 ADD
        S.R15 = BitAnd((S.R15 + S.R14), 0xFFFFFFFF)
        -- 0x00043164 BNE
        if S.R13 ~= S.R14 then S.pc = 0x43084 else S.pc = 0x43168 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43154] = 5

EsoDoom.AotBlocks[0x43168] = function(S)
        -- 0x00043168 JAL
        S.pc = 0x430b8
        return
end
EsoDoom.AotBlockInsnCounts[0x43168] = 1

EsoDoom.AotBlocks[0x4316c] = function(S)
        -- 0x0004316c LW
        S.R15 = S.mem[(S.R3 + (520))] or 0
        -- 0x00043170 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00043174 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00043178 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x0004317c SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00043180 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00043184 SW
        S.mem[(S.R2 + (12))] = S.R19
        -- 0x00043188 ADDI
        S.R9 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x0004318c BEQ
        if S.R15 == S.R0 then S.pc = 0x431a0 else S.pc = 0x43190 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4316c] = 9

EsoDoom.AotBlocks[0x43190] = function(S)
        -- 0x00043190 LW
        S.R15 = S.mem[(S.R3 + (-768))] or 0
        -- 0x00043194 BNE
        if S.R15 ~= S.R0 then S.pc = 0x4329c else S.pc = 0x43198 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43190] = 2

EsoDoom.AotBlocks[0x43198] = function(S)
        -- 0x00043198 ADDI
        S.R12 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x0004319c JAL
        S.pc = 0x431a4
        return
end
EsoDoom.AotBlockInsnCounts[0x43198] = 2

EsoDoom.AotBlocks[0x431a0] = function(S)
        -- 0x000431a0 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000431a4 LUI
        S.R10 = 0x4cb000
        -- 0x000431a8 LUI
        S.R8 = 0x4cb000
        -- 0x000431ac ADDI
        S.R10 = BitAnd((S.R10 + (1964)), 0xFFFFFFFF)
        -- 0x000431b0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000431b4 ADDI
        S.R8 = BitAnd((S.R8 + (1424)), 0xFFFFFFFF)
        -- 0x000431b8 LUI
        S.R18 = 0x4cb000
        -- 0x000431bc SW
        S.mem[(S.R3 + (508))] = S.R12
        -- 0x000431c0 SW
        S.mem[(S.R3 + (504))] = S.R15
        -- 0x000431c4 ADDI
        S.R19 = BitAnd((S.R8 + (128)), 0xFFFFFFFF)
        -- 0x000431c8 JAL
        S.R1 = 0x431cc
        S.pc = 0x41c6c
        return
end
EsoDoom.AotBlockInsnCounts[0x431a0] = 11

EsoDoom.AotBlocks[0x431a4] = function(S)
        -- 0x000431a4 LUI
        S.R10 = 0x4cb000
        -- 0x000431a8 LUI
        S.R8 = 0x4cb000
        -- 0x000431ac ADDI
        S.R10 = BitAnd((S.R10 + (1964)), 0xFFFFFFFF)
        -- 0x000431b0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000431b4 ADDI
        S.R8 = BitAnd((S.R8 + (1424)), 0xFFFFFFFF)
        -- 0x000431b8 LUI
        S.R18 = 0x4cb000
        -- 0x000431bc SW
        S.mem[(S.R3 + (508))] = S.R12
        -- 0x000431c0 SW
        S.mem[(S.R3 + (504))] = S.R15
        -- 0x000431c4 ADDI
        S.R19 = BitAnd((S.R8 + (128)), 0xFFFFFFFF)
        -- 0x000431c8 JAL
        S.R1 = 0x431cc
        S.pc = 0x41c6c
        return
end
EsoDoom.AotBlockInsnCounts[0x431a4] = 10

EsoDoom.AotBlocks[0x431cc] = function(S)
        -- 0x000431cc ADDI
        S.R18 = BitAnd((S.R18 + (1296)), 0xFFFFFFFF)
        -- 0x000431d0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000431d4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000431d8 JAL
        S.R1 = 0x431dc
        S.pc = 0x41c6c
        return
end
EsoDoom.AotBlockInsnCounts[0x431cc] = 4

EsoDoom.AotBlocks[0x431d0] = function(S)
        -- 0x000431d0 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x000431d4 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000431d8 JAL
        S.R1 = 0x431dc
        S.pc = 0x41c6c
        return
end
EsoDoom.AotBlockInsnCounts[0x431d0] = 3

EsoDoom.AotBlocks[0x431dc] = function(S)
        -- 0x000431dc ADDI
        S.R10 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000431e0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000431e4 ADDI
        S.R8 = BitAnd((S.R8 + (32)), 0xFFFFFFFF)
        -- 0x000431e8 JAL
        S.R1 = 0x431ec
        S.pc = 0x41c6c
        return
end
EsoDoom.AotBlockInsnCounts[0x431dc] = 4

EsoDoom.AotBlocks[0x431ec] = function(S)
        -- 0x000431ec ADDI
        S.R18 = BitAnd((S.R18 + (32)), 0xFFFFFFFF)
        -- 0x000431f0 BNE
        if S.R8 ~= S.R19 then S.pc = 0x431d0 else S.pc = 0x431f4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x431ec] = 2

EsoDoom.AotBlocks[0x431f4] = function(S)
        -- 0x000431f4 LUI
        S.R10 = 0x4cb000
        -- 0x000431f8 ADDI
        S.R10 = BitAnd((S.R10 + (1896)), 0xFFFFFFFF)
        -- 0x000431fc ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043200 JAL
        S.R1 = 0x43204
        S.pc = 0x41ca8
        return
end
EsoDoom.AotBlockInsnCounts[0x431f4] = 4

EsoDoom.AotBlocks[0x43204] = function(S)
        -- 0x00043204 LUI
        S.R10 = 0x4cb000
        -- 0x00043208 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x0004320c ADDI
        S.R10 = BitAnd((S.R10 + (1552)), 0xFFFFFFFF)
        -- 0x00043210 JAL
        S.R1 = 0x43214
        S.pc = 0x41ca8
        return
end
EsoDoom.AotBlockInsnCounts[0x43204] = 4

EsoDoom.AotBlocks[0x43214] = function(S)
        -- 0x00043214 LUI
        S.R10 = 0x4cb000
        -- 0x00043218 LUI
        S.R8 = 0x4cb000
        -- 0x0004321c ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043220 ADDI
        S.R10 = BitAnd((S.R10 + (1868)), 0xFFFFFFFF)
        -- 0x00043224 ADDI
        S.R8 = BitAnd((S.R8 + (1700)), 0xFFFFFFFF)
        -- 0x00043228 JAL
        S.R1 = 0x4322c
        S.pc = 0x41eb0
        return
end
EsoDoom.AotBlockInsnCounts[0x43214] = 6

EsoDoom.AotBlocks[0x4322c] = function(S)
        -- 0x0004322c ADDI
        S.R18 = BitAnd((S.R8 + (168)), 0xFFFFFFFF)
        -- 0x00043230 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043234 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043238 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x0004323c JAL
        S.R1 = 0x43240
        S.pc = 0x41d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x4322c] = 5

EsoDoom.AotBlocks[0x43230] = function(S)
        -- 0x00043230 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043234 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043238 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x0004323c JAL
        S.R1 = 0x43240
        S.pc = 0x41d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x43230] = 4

EsoDoom.AotBlocks[0x43240] = function(S)
        -- 0x00043240 BNE
        if S.R18 ~= S.R8 then S.pc = 0x43230 else S.pc = 0x43244 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43240] = 1

EsoDoom.AotBlocks[0x43244] = function(S)
        -- 0x00043244 LUI
        S.R10 = 0x4cb000
        -- 0x00043248 LUI
        S.R8 = 0x4cb000
        -- 0x0004324c ADDI
        S.R10 = BitAnd((S.R10 + (1672)), 0xFFFFFFFF)
        -- 0x00043250 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043254 ADDI
        S.R8 = BitAnd((S.R8 + (1588)), 0xFFFFFFFF)
        -- 0x00043258 JAL
        S.R1 = 0x4325c
        S.pc = 0x41d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x43244] = 6

EsoDoom.AotBlocks[0x43254] = function(S)
        -- 0x00043254 ADDI
        S.R8 = BitAnd((S.R8 + (1588)), 0xFFFFFFFF)
        -- 0x00043258 JAL
        S.R1 = 0x4325c
        S.pc = 0x41d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x43254] = 2

EsoDoom.AotBlocks[0x4325c] = function(S)
        -- 0x0004325c ADDI
        S.R18 = BitAnd((S.R8 + (84)), 0xFFFFFFFF)
        -- 0x00043260 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043264 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043268 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x0004326c JAL
        S.R1 = 0x43270
        S.pc = 0x41d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x4325c] = 5

EsoDoom.AotBlocks[0x43260] = function(S)
        -- 0x00043260 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043264 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043268 ADDI
        S.R8 = BitAnd((S.R8 + (28)), 0xFFFFFFFF)
        -- 0x0004326c JAL
        S.R1 = 0x43270
        S.pc = 0x41d3c
        return
end
EsoDoom.AotBlockInsnCounts[0x43260] = 4

EsoDoom.AotBlocks[0x43270] = function(S)
        -- 0x00043270 BNE
        if S.R18 ~= S.R8 then S.pc = 0x43260 else S.pc = 0x43274 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43270] = 1

EsoDoom.AotBlocks[0x43274] = function(S)
        -- 0x00043274 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00043278 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x0004327c LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00043280 LW
        S.R19 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043284 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043288 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x0004328c LUI
        S.R10 = 0x4cb000
        -- 0x00043290 ADDI
        S.R10 = BitAnd((S.R10 + (1932)), 0xFFFFFFFF)
        -- 0x00043294 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00043298 JAL
        S.pc = 0x41c6c
        return
end
EsoDoom.AotBlockInsnCounts[0x43274] = 10

EsoDoom.AotBlocks[0x4329c] = function(S)
        -- 0x0004329c ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x000432a0 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x000432a4 JAL
        S.pc = 0x431a4
        return
end
EsoDoom.AotBlockInsnCounts[0x4329c] = 3

EsoDoom.AotBlocks[0x432a8] = function(S)
        -- 0x000432a8 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x000432ac SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x000432b0 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x000432b4 SW
        S.mem[(S.R2 + (4))] = S.R9
        -- 0x000432b8 BEQ
        if S.R10 == S.R0 then S.pc = 0x43320 else S.pc = 0x432bc end
        return
end
EsoDoom.AotBlockInsnCounts[0x432a8] = 5

EsoDoom.AotBlocks[0x432bc] = function(S)
        -- 0x000432bc LW
        S.R15 = S.mem[(S.R3 + (-1176))] or 0
        -- 0x000432c0 SLTU
        S.R15 = (S.R0 < S.R15) and 1 or 0
        -- 0x000432c4 LW
        S.R14 = S.mem[(S.R3 + (536))] or 0
        -- 0x000432c8 SW
        S.mem[(S.R3 + (520))] = S.R15
        -- 0x000432cc OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x000432d0 SLTU
        S.R11 = (S.R0 < S.R11) and 1 or 0
        -- 0x000432d4 SW
        S.mem[(S.R3 + (536))] = S.R11
        -- 0x000432d8 JAL
        S.R1 = 0x432dc
        S.pc = 0x43040
        return
end
EsoDoom.AotBlockInsnCounts[0x432bc] = 8

EsoDoom.AotBlocks[0x432c4] = function(S)
        -- 0x000432c4 LW
        S.R14 = S.mem[(S.R3 + (536))] or 0
        -- 0x000432c8 SW
        S.mem[(S.R3 + (520))] = S.R15
        -- 0x000432cc OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R14), 0xFFFFFFFF)
        -- 0x000432d0 SLTU
        S.R11 = (S.R0 < S.R11) and 1 or 0
        -- 0x000432d4 SW
        S.mem[(S.R3 + (536))] = S.R11
        -- 0x000432d8 JAL
        S.R1 = 0x432dc
        S.pc = 0x43040
        return
end
EsoDoom.AotBlockInsnCounts[0x432c4] = 6

EsoDoom.AotBlocks[0x432dc] = function(S)
        -- 0x000432dc LW
        S.R15 = S.mem[(S.R3 + (536))] or 0
        -- 0x000432e0 BEQ
        if S.R15 == S.R0 then S.pc = 0x43308 else S.pc = 0x432e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x432dc] = 2

EsoDoom.AotBlocks[0x432e4] = function(S)
        -- 0x000432e4 LW
        S.R15 = S.mem[(S.R3 + (520))] or 0
        -- 0x000432e8 SW
        S.mem[(S.R3 + (536))] = S.R0
        -- 0x000432ec BNE
        if S.R15 ~= S.R0 then S.pc = 0x43328 else S.pc = 0x432f0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x432e4] = 3

EsoDoom.AotBlocks[0x432f0] = function(S)
        -- 0x000432f0 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x000432f4 LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x000432f8 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x000432fc ADDI
        S.R10 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00043300 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00043304 JAL
        S.pc = 0x4316c
        return
end
EsoDoom.AotBlockInsnCounts[0x432f0] = 6

EsoDoom.AotBlocks[0x43308] = function(S)
        -- 0x00043308 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004330c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043310 LW
        S.R9 = S.mem[(S.R2 + (4))] or 0
        -- 0x00043314 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043318 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004331c JAL
        S.pc = 0x4316c
        return
end
EsoDoom.AotBlockInsnCounts[0x43308] = 6

EsoDoom.AotBlocks[0x43320] = function(S)
        -- 0x00043320 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00043324 JAL
        S.pc = 0x432c4
        return
end
EsoDoom.AotBlockInsnCounts[0x43320] = 2

EsoDoom.AotBlocks[0x43328] = function(S)
        -- 0x00043328 LW
        S.R10 = S.mem[(S.R3 + (544))] or 0
        -- 0x0004332c JAL
        S.R1 = 0x43330
        S.pc = 0x441d4
        return
end
EsoDoom.AotBlockInsnCounts[0x43328] = 2

EsoDoom.AotBlocks[0x43330] = function(S)
        -- 0x00043330 LW
        S.R12 = S.mem[(S.R3 + (500))] or 0
        -- 0x00043334 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043338 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x0004333c JAL
        S.R1 = 0x43340
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x43330] = 4

EsoDoom.AotBlocks[0x43340] = function(S)
        -- 0x00043340 LW
        S.R15 = S.mem[(S.R3 + (-772))] or 0
        -- 0x00043344 BNE
        if S.R15 ~= S.R0 then S.pc = 0x43370 else S.pc = 0x43348 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43340] = 2

EsoDoom.AotBlocks[0x43348] = function(S)
        -- 0x00043348 JAL
        S.R1 = 0x4334c
        S.pc = 0x441dc
        return
end
EsoDoom.AotBlockInsnCounts[0x43348] = 1

EsoDoom.AotBlocks[0x4334c] = function(S)
        -- 0x0004334c LW
        S.R12 = S.mem[(S.R3 + (544))] or 0
        -- 0x00043350 ADDI
        S.R16 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x00043354 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043358 ADDI
        S.R14 = BitAnd((S.R0 + (32)), 0xFFFFFFFF)
        -- 0x0004335c ADDI
        S.R13 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00043360 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043364 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043368 JAL
        S.R1 = 0x4336c
        S.pc = 0x43924
        return
end
EsoDoom.AotBlockInsnCounts[0x4334c] = 8

EsoDoom.AotBlocks[0x4336c] = function(S)
        -- 0x0004336c JAL
        S.pc = 0x432f0
        return
end
EsoDoom.AotBlockInsnCounts[0x4336c] = 1

EsoDoom.AotBlocks[0x43370] = function(S)
        -- 0x00043370 LW
        S.R12 = S.mem[(S.R3 + (492))] or 0
        -- 0x00043374 ADDI
        S.R11 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043378 ADDI
        S.R10 = BitAnd((S.R0 + (143)), 0xFFFFFFFF)
        -- 0x0004337c JAL
        S.R1 = 0x43380
        S.pc = 0x43ab4
        return
end
EsoDoom.AotBlockInsnCounts[0x43370] = 4

EsoDoom.AotBlocks[0x43380] = function(S)
        -- 0x00043380 JAL
        S.pc = 0x43348
        return
end
EsoDoom.AotBlockInsnCounts[0x43380] = 1

EsoDoom.AotBlocks[0x43384] = function(S)
        -- 0x00043384 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00043388 SW
        S.mem[(S.R2 + (4))] = S.R25
        -- 0x0004338c LW
        S.R12 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043390 LUI
        S.R15 = 0x484000
        -- 0x00043394 ADDI
        S.R15 = BitAnd((S.R15 + (588)), 0xFFFFFFFF)
        -- 0x00043398 LW
        S.R14 = S.mem[(S.R12 + (120))] or 0
        -- 0x0004339c SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x000433a0 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x000433a4 SLLI
        S.R13 = BitAnd((S.R14 * 2), 0xFFFFFFFF)
        -- 0x000433a8 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x000433ac SLLI
        S.R13 = BitAnd((S.R13 * 8), 0xFFFFFFFF)
        -- 0x000433b0 ADD
        S.R15 = BitAnd((S.R15 + S.R13), 0xFFFFFFFF)
        -- 0x000433b4 LW
        S.R14 = S.mem[(S.R15 + (0))] or 0
        -- 0x000433b8 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x000433bc ADDI
        S.R14 = BitAnd((S.R14 + (41)), 0xFFFFFFFF)
        -- 0x000433c0 LUI
        S.R20 = 0x4cc000
        -- 0x000433c4 LUI
        S.R9 = 0x4cb000
        -- 0x000433c8 SLLI
        S.R14 = BitAnd((S.R14 * 4), 0xFFFFFFFF)
        -- 0x000433cc ADD
        S.R14 = BitAnd((S.R12 + S.R14), 0xFFFFFFFF)
        -- 0x000433d0 ADDI
        S.R10 = BitAnd((S.R9 + (1964)), 0xFFFFFFFF)
        -- 0x000433d4 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000433d8 ADDI
        S.R13 = BitAnd((S.R20 + (-1820)), 0xFFFFFFFF)
        -- 0x000433dc ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000433e0 ADDI
        S.R12 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x000433e4 ADDI
        S.R11 = BitAnd((S.R0 + (44)), 0xFFFFFFFF)
        -- 0x000433e8 SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x000433ec SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x000433f0 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x000433f4 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x000433f8 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x000433fc SW
        S.mem[(S.R2 + (12))] = S.R23
        -- 0x00043400 SW
        S.mem[(S.R2 + (8))] = S.R24
        -- 0x00043404 SW
        S.mem[(S.R2 + (0))] = S.R26
        -- 0x00043408 JAL
        S.R1 = 0x4340c
        S.pc = 0x41a3c
        return
end
EsoDoom.AotBlockInsnCounts[0x43384] = 34

EsoDoom.AotBlocks[0x4340c] = function(S)
        -- 0x0004340c LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043410 LW
        S.R16 = S.mem[(S.R3 + (496))] or 0
        -- 0x00043414 LW
        S.R15 = S.mem[(S.R14 + (120))] or 0
        -- 0x00043418 ADDI
        S.R9 = BitAnd((S.R9 + (1964)), 0xFFFFFFFF)
        -- 0x0004341c LUI
        S.R10 = 0x4cb000
        -- 0x00043420 SW
        S.mem[(S.R9 + (28))] = S.R15
        -- 0x00043424 ADDI
        S.R14 = BitAnd((S.R14 + (40)), 0xFFFFFFFF)
        -- 0x00043428 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x0004342c ADDI
        S.R13 = BitAnd((S.R20 + (-1820)), 0xFFFFFFFF)
        -- 0x00043430 ADDI
        S.R10 = BitAnd((S.R10 + (1896)), 0xFFFFFFFF)
        -- 0x00043434 ADDI
        S.R12 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x00043438 ADDI
        S.R11 = BitAnd((S.R0 + (90)), 0xFFFFFFFF)
        -- 0x0004343c JAL
        S.R1 = 0x43440
        S.pc = 0x41c80
        return
end
EsoDoom.AotBlockInsnCounts[0x4340c] = 13

EsoDoom.AotBlocks[0x43434] = function(S)
        -- 0x00043434 ADDI
        S.R12 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x00043438 ADDI
        S.R11 = BitAnd((S.R0 + (90)), 0xFFFFFFFF)
        -- 0x0004343c JAL
        S.R1 = 0x43440
        S.pc = 0x41c80
        return
end
EsoDoom.AotBlockInsnCounts[0x43434] = 3

EsoDoom.AotBlocks[0x43440] = function(S)
        -- 0x00043440 LW
        S.R13 = S.mem[(S.R3 + (488))] or 0
        -- 0x00043444 LUI
        S.R10 = 0x4cb000
        -- 0x00043448 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x0004344c ADDI
        S.R14 = BitAnd((S.R3 + (512)), 0xFFFFFFFF)
        -- 0x00043450 ADDI
        S.R10 = BitAnd((S.R10 + (1868)), 0xFFFFFFFF)
        -- 0x00043454 ADDI
        S.R12 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x00043458 ADDI
        S.R11 = BitAnd((S.R0 + (104)), 0xFFFFFFFF)
        -- 0x0004345c LUI
        S.R24 = 0x4cb000
        -- 0x00043460 LUI
        S.R23 = 0x4cb000
        -- 0x00043464 LUI
        S.R9 = 0xaaaab000
        -- 0x00043468 JAL
        S.R1 = 0x4346c
        S.pc = 0x41e94
        return
end
EsoDoom.AotBlockInsnCounts[0x43440] = 11

EsoDoom.AotBlocks[0x4346c] = function(S)
        -- 0x0004346c ADDI
        S.R24 = BitAnd((S.R24 + (1700)), 0xFFFFFFFF)
        -- 0x00043470 ADDI
        S.R23 = BitAnd((S.R23 + (1996)), 0xFFFFFFFF)
        -- 0x00043474 ADDI
        S.R18 = BitAnd((S.R3 + (508)), 0xFFFFFFFF)
        -- 0x00043478 ADDI
        S.R9 = BitAnd((S.R9 + (-1365)), 0xFFFFFFFF)
        -- 0x0004347c ADDI
        S.R26 = BitAnd((S.R0 + (132)), 0xFFFFFFFF)
        -- 0x00043480 ADDI
        S.R22 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043484 ADDI
        S.R19 = BitAnd((S.R0 + (6)), 0xFFFFFFFF)
        -- 0x00043488 MULHU
        S.R11 = math.floor((S.R22 * S.R9) / 0x100000000)
        -- 0x0004348c LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043490 ADDI
        S.R13 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00043494 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00043498 ADD
        S.R14 = BitAnd((S.R14 + S.R26), 0xFFFFFFFF)
        -- 0x0004349c ADDI
        S.R15 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000434a0 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x000434a4 ADDI
        S.R24 = BitAnd((S.R24 + (28)), 0xFFFFFFFF)
        -- 0x000434a8 ADDI
        S.R23 = BitAnd((S.R23 + (8)), 0xFFFFFFFF)
        -- 0x000434ac SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x000434b0 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xfffffffe)
        -- 0x000434b4 ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x000434b8 SUB
        S.R11 = BitAnd((S.R22 - S.R11), 0xFFFFFFFF)
        -- 0x000434bc SLLI
        S.R16 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000434c0 ADD
        S.R11 = BitAnd((S.R16 + S.R11), 0xFFFFFFFF)
        -- 0x000434c4 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x000434c8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xa)
        -- 0x000434cc SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x000434d0 ADDI
        S.R12 = BitAnd((S.R12 + (172)), 0xFFFFFFFF)
        -- 0x000434d4 ADDI
        S.R11 = BitAnd((S.R11 + (111)), 0xFFFFFFFF)
        -- 0x000434d8 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x000434dc JAL
        S.R1 = 0x434e0
        S.pc = 0x41d1c
        return
end
EsoDoom.AotBlockInsnCounts[0x4346c] = 29

EsoDoom.AotBlocks[0x43488] = function(S)
        -- 0x00043488 MULHU
        S.R11 = math.floor((S.R22 * S.R9) / 0x100000000)
        -- 0x0004348c LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043490 ADDI
        S.R13 = BitAnd((S.R23 + (0)), 0xFFFFFFFF)
        -- 0x00043494 ADDI
        S.R10 = BitAnd((S.R24 + (0)), 0xFFFFFFFF)
        -- 0x00043498 ADD
        S.R14 = BitAnd((S.R14 + S.R26), 0xFFFFFFFF)
        -- 0x0004349c ADDI
        S.R15 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000434a0 ADDI
        S.R26 = BitAnd((S.R26 + (4)), 0xFFFFFFFF)
        -- 0x000434a4 ADDI
        S.R24 = BitAnd((S.R24 + (28)), 0xFFFFFFFF)
        -- 0x000434a8 ADDI
        S.R23 = BitAnd((S.R23 + (8)), 0xFFFFFFFF)
        -- 0x000434ac SRLI
        S.R12 = BitAnd(EsoDoom.BitRShift(S.R11, 1), 0xFFFFFFFF)
        -- 0x000434b0 ANDI
        S.R11 = EsoDoom.BitAnd(S.R11, 0xfffffffe)
        -- 0x000434b4 ADD
        S.R11 = BitAnd((S.R11 + S.R12), 0xFFFFFFFF)
        -- 0x000434b8 SUB
        S.R11 = BitAnd((S.R22 - S.R11), 0xFFFFFFFF)
        -- 0x000434bc SLLI
        S.R16 = BitAnd((S.R11 * 2), 0xFFFFFFFF)
        -- 0x000434c0 ADD
        S.R11 = BitAnd((S.R16 + S.R11), 0xFFFFFFFF)
        -- 0x000434c4 SUB
        S.R12 = BitAnd((S.R0 - S.R12), 0xFFFFFFFF)
        -- 0x000434c8 ANDI
        S.R12 = EsoDoom.BitAnd(S.R12, 0xa)
        -- 0x000434cc SLLI
        S.R11 = BitAnd((S.R11 * 4), 0xFFFFFFFF)
        -- 0x000434d0 ADDI
        S.R12 = BitAnd((S.R12 + (172)), 0xFFFFFFFF)
        -- 0x000434d4 ADDI
        S.R11 = BitAnd((S.R11 + (111)), 0xFFFFFFFF)
        -- 0x000434d8 ADDI
        S.R22 = BitAnd((S.R22 + (1)), 0xFFFFFFFF)
        -- 0x000434dc JAL
        S.R1 = 0x434e0
        S.pc = 0x41d1c
        return
end
EsoDoom.AotBlockInsnCounts[0x43488] = 22

EsoDoom.AotBlocks[0x434e0] = function(S)
        -- 0x000434e0 BNE
        if S.R22 ~= S.R19 then S.pc = 0x43488 else S.pc = 0x434e4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x434e0] = 1

EsoDoom.AotBlocks[0x434e4] = function(S)
        -- 0x000434e4 LUI
        S.R10 = 0x4cb000
        -- 0x000434e8 ADDI
        S.R16 = BitAnd((S.R0 + (2)), 0xFFFFFFFF)
        -- 0x000434ec ADDI
        S.R13 = BitAnd((S.R20 + (-1820)), 0xFFFFFFFF)
        -- 0x000434f0 ADDI
        S.R15 = BitAnd((S.R3 + (504)), 0xFFFFFFFF)
        -- 0x000434f4 ADDI
        S.R14 = BitAnd((S.R3 + (484)), 0xFFFFFFFF)
        -- 0x000434f8 ADDI
        S.R10 = BitAnd((S.R10 + (1932)), 0xFFFFFFFF)
        -- 0x000434fc ADDI
        S.R12 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x00043500 ADDI
        S.R11 = BitAnd((S.R0 + (138)), 0xFFFFFFFF)
        -- 0x00043504 JAL
        S.R1 = 0x43508
        S.pc = 0x41a3c
        return
end
EsoDoom.AotBlockInsnCounts[0x434e4] = 9

EsoDoom.AotBlocks[0x43508] = function(S)
        -- 0x00043508 LUI
        S.R13 = 0x4cb000
        -- 0x0004350c LUI
        S.R10 = 0x4cb000
        -- 0x00043510 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043514 ADDI
        S.R14 = BitAnd((S.R3 + (476)), 0xFFFFFFFF)
        -- 0x00043518 ADDI
        S.R13 = BitAnd((S.R13 + (2044)), 0xFFFFFFFF)
        -- 0x0004351c ADDI
        S.R10 = BitAnd((S.R10 + (1672)), 0xFFFFFFFF)
        -- 0x00043520 ADDI
        S.R12 = BitAnd((S.R0 + (168)), 0xFFFFFFFF)
        -- 0x00043524 ADDI
        S.R11 = BitAnd((S.R0 + (143)), 0xFFFFFFFF)
        -- 0x00043528 JAL
        S.R1 = 0x4352c
        S.pc = 0x41d1c
        return
end
EsoDoom.AotBlockInsnCounts[0x43508] = 9

EsoDoom.AotBlocks[0x4352c] = function(S)
        -- 0x0004352c LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043530 LW
        S.R16 = S.mem[(S.R3 + (496))] or 0
        -- 0x00043534 LUI
        S.R10 = 0x4cb000
        -- 0x00043538 ADDI
        S.R13 = BitAnd((S.R20 + (-1820)), 0xFFFFFFFF)
        -- 0x0004353c ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043540 ADDI
        S.R14 = BitAnd((S.R14 + (44)), 0xFFFFFFFF)
        -- 0x00043544 ADDI
        S.R10 = BitAnd((S.R10 + (1552)), 0xFFFFFFFF)
        -- 0x00043548 ADDI
        S.R12 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x0004354c ADDI
        S.R11 = BitAnd((S.R0 + (221)), 0xFFFFFFFF)
        -- 0x00043550 JAL
        S.R1 = 0x43554
        S.pc = 0x41c80
        return
end
EsoDoom.AotBlockInsnCounts[0x4352c] = 10

EsoDoom.AotBlocks[0x43554] = function(S)
        -- 0x00043554 LUI
        S.R9 = 0x4cc000
        -- 0x00043558 LUI
        S.R14 = 0x4cb000
        -- 0x0004355c LUI
        S.R10 = 0x4cb000
        -- 0x00043560 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043564 ADDI
        S.R13 = BitAnd((S.R9 + (-1884)), 0xFFFFFFFF)
        -- 0x00043568 ADDI
        S.R14 = BitAnd((S.R14 + (1248)), 0xFFFFFFFF)
        -- 0x0004356c ADDI
        S.R10 = BitAnd((S.R10 + (1588)), 0xFFFFFFFF)
        -- 0x00043570 ADDI
        S.R12 = BitAnd((S.R0 + (171)), 0xFFFFFFFF)
        -- 0x00043574 ADDI
        S.R11 = BitAnd((S.R0 + (239)), 0xFFFFFFFF)
        -- 0x00043578 JAL
        S.R1 = 0x4357c
        S.pc = 0x41d1c
        return
end
EsoDoom.AotBlockInsnCounts[0x43554] = 10

EsoDoom.AotBlocks[0x4357c] = function(S)
        -- 0x0004357c LUI
        S.R14 = 0x4cb000
        -- 0x00043580 LUI
        S.R10 = 0x4cb000
        -- 0x00043584 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043588 ADDI
        S.R13 = BitAnd((S.R9 + (-1884)), 0xFFFFFFFF)
        -- 0x0004358c ADDI
        S.R14 = BitAnd((S.R14 + (1252)), 0xFFFFFFFF)
        -- 0x00043590 ADDI
        S.R10 = BitAnd((S.R10 + (1616)), 0xFFFFFFFF)
        -- 0x00043594 ADDI
        S.R12 = BitAnd((S.R0 + (181)), 0xFFFFFFFF)
        -- 0x00043598 ADDI
        S.R11 = BitAnd((S.R0 + (239)), 0xFFFFFFFF)
        -- 0x0004359c JAL
        S.R1 = 0x435a0
        S.pc = 0x41d1c
        return
end
EsoDoom.AotBlockInsnCounts[0x4357c] = 9

EsoDoom.AotBlocks[0x435a0] = function(S)
        -- 0x000435a0 LUI
        S.R14 = 0x4cb000
        -- 0x000435a4 LUI
        S.R10 = 0x4cb000
        -- 0x000435a8 ADDI
        S.R13 = BitAnd((S.R9 + (-1884)), 0xFFFFFFFF)
        -- 0x000435ac ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000435b0 ADDI
        S.R14 = BitAnd((S.R14 + (1256)), 0xFFFFFFFF)
        -- 0x000435b4 ADDI
        S.R10 = BitAnd((S.R10 + (1644)), 0xFFFFFFFF)
        -- 0x000435b8 ADDI
        S.R12 = BitAnd((S.R0 + (191)), 0xFFFFFFFF)
        -- 0x000435bc ADDI
        S.R11 = BitAnd((S.R0 + (239)), 0xFFFFFFFF)
        -- 0x000435c0 JAL
        S.R1 = 0x435c4
        S.pc = 0x41d1c
        return
end
EsoDoom.AotBlockInsnCounts[0x435a0] = 9

EsoDoom.AotBlocks[0x435c4] = function(S)
        -- 0x000435c4 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000435c8 LUI
        S.R9 = 0x4cc000
        -- 0x000435cc LUI
        S.R10 = 0x4cb000
        -- 0x000435d0 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000435d4 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x000435d8 ADDI
        S.R14 = BitAnd((S.R14 + (164)), 0xFFFFFFFF)
        -- 0x000435dc ADDI
        S.R10 = BitAnd((S.R10 + (1424)), 0xFFFFFFFF)
        -- 0x000435e0 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000435e4 ADDI
        S.R12 = BitAnd((S.R0 + (173)), 0xFFFFFFFF)
        -- 0x000435e8 ADDI
        S.R11 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x000435ec JAL
        S.R1 = 0x435f0
        S.pc = 0x41a3c
        return
end
EsoDoom.AotBlockInsnCounts[0x435c4] = 11

EsoDoom.AotBlocks[0x435f0] = function(S)
        -- 0x000435f0 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000435f4 LUI
        S.R10 = 0x4cb000
        -- 0x000435f8 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000435fc ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x00043600 ADDI
        S.R14 = BitAnd((S.R14 + (168)), 0xFFFFFFFF)
        -- 0x00043604 ADDI
        S.R10 = BitAnd((S.R10 + (1456)), 0xFFFFFFFF)
        -- 0x00043608 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0004360c ADDI
        S.R12 = BitAnd((S.R0 + (179)), 0xFFFFFFFF)
        -- 0x00043610 ADDI
        S.R11 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x00043614 JAL
        S.R1 = 0x43618
        S.pc = 0x41a3c
        return
end
EsoDoom.AotBlockInsnCounts[0x435f0] = 10

EsoDoom.AotBlocks[0x43618] = function(S)
        -- 0x00043618 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x0004361c LUI
        S.R10 = 0x4cb000
        -- 0x00043620 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043624 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x00043628 ADDI
        S.R14 = BitAnd((S.R14 + (172)), 0xFFFFFFFF)
        -- 0x0004362c ADDI
        S.R10 = BitAnd((S.R10 + (1488)), 0xFFFFFFFF)
        -- 0x00043630 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00043634 ADDI
        S.R12 = BitAnd((S.R0 + (191)), 0xFFFFFFFF)
        -- 0x00043638 ADDI
        S.R11 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x0004363c JAL
        S.R1 = 0x43640
        S.pc = 0x41a3c
        return
end
EsoDoom.AotBlockInsnCounts[0x43618] = 10

EsoDoom.AotBlocks[0x43640] = function(S)
        -- 0x00043640 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043644 LUI
        S.R10 = 0x4cb000
        -- 0x00043648 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x0004364c ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x00043650 ADDI
        S.R14 = BitAnd((S.R14 + (176)), 0xFFFFFFFF)
        -- 0x00043654 ADDI
        S.R10 = BitAnd((S.R10 + (1520)), 0xFFFFFFFF)
        -- 0x00043658 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0004365c ADDI
        S.R12 = BitAnd((S.R0 + (185)), 0xFFFFFFFF)
        -- 0x00043660 ADDI
        S.R11 = BitAnd((S.R0 + (288)), 0xFFFFFFFF)
        -- 0x00043664 JAL
        S.R1 = 0x43668
        S.pc = 0x41a3c
        return
end
EsoDoom.AotBlockInsnCounts[0x43640] = 10

EsoDoom.AotBlocks[0x43668] = function(S)
        -- 0x00043668 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x0004366c LUI
        S.R10 = 0x4cb000
        -- 0x00043670 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x00043674 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x00043678 ADDI
        S.R14 = BitAnd((S.R14 + (180)), 0xFFFFFFFF)
        -- 0x0004367c ADDI
        S.R10 = BitAnd((S.R10 + (1296)), 0xFFFFFFFF)
        -- 0x00043680 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x00043684 ADDI
        S.R12 = BitAnd((S.R0 + (173)), 0xFFFFFFFF)
        -- 0x00043688 ADDI
        S.R11 = BitAnd((S.R0 + (314)), 0xFFFFFFFF)
        -- 0x0004368c JAL
        S.R1 = 0x43690
        S.pc = 0x41a3c
        return
end
EsoDoom.AotBlockInsnCounts[0x43668] = 10

EsoDoom.AotBlocks[0x43690] = function(S)
        -- 0x00043690 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x00043694 LUI
        S.R10 = 0x4cb000
        -- 0x00043698 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x0004369c ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x000436a0 ADDI
        S.R14 = BitAnd((S.R14 + (184)), 0xFFFFFFFF)
        -- 0x000436a4 ADDI
        S.R10 = BitAnd((S.R10 + (1328)), 0xFFFFFFFF)
        -- 0x000436a8 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000436ac ADDI
        S.R12 = BitAnd((S.R0 + (179)), 0xFFFFFFFF)
        -- 0x000436b0 ADDI
        S.R11 = BitAnd((S.R0 + (314)), 0xFFFFFFFF)
        -- 0x000436b4 JAL
        S.R1 = 0x436b8
        S.pc = 0x41a3c
        return
end
EsoDoom.AotBlockInsnCounts[0x43690] = 10

EsoDoom.AotBlocks[0x436b8] = function(S)
        -- 0x000436b8 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000436bc LUI
        S.R10 = 0x4cb000
        -- 0x000436c0 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000436c4 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x000436c8 ADDI
        S.R14 = BitAnd((S.R14 + (188)), 0xFFFFFFFF)
        -- 0x000436cc ADDI
        S.R10 = BitAnd((S.R10 + (1360)), 0xFFFFFFFF)
        -- 0x000436d0 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x000436d4 ADDI
        S.R12 = BitAnd((S.R0 + (191)), 0xFFFFFFFF)
        -- 0x000436d8 ADDI
        S.R11 = BitAnd((S.R0 + (314)), 0xFFFFFFFF)
        -- 0x000436dc JAL
        S.R1 = 0x436e0
        S.pc = 0x41a3c
        return
end
EsoDoom.AotBlockInsnCounts[0x436b8] = 10

EsoDoom.AotBlocks[0x436e0] = function(S)
        -- 0x000436e0 LW
        S.R14 = S.mem[(S.R3 + (540))] or 0
        -- 0x000436e4 ADDI
        S.R15 = BitAnd((S.R3 + (520)), 0xFFFFFFFF)
        -- 0x000436e8 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000436ec LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000436f0 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000436f4 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000436f8 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x000436fc LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00043700 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00043704 LW
        S.R23 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043708 LW
        S.R24 = S.mem[(S.R2 + (8))] or 0
        -- 0x0004370c LW
        S.R25 = S.mem[(S.R2 + (4))] or 0
        -- 0x00043710 LW
        S.R26 = S.mem[(S.R2 + (0))] or 0
        -- 0x00043714 ADDI
        S.R13 = BitAnd((S.R9 + (-1860)), 0xFFFFFFFF)
        -- 0x00043718 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x0004371c LUI
        S.R10 = 0x4cb000
        -- 0x00043720 ADDI
        S.R14 = BitAnd((S.R14 + (192)), 0xFFFFFFFF)
        -- 0x00043724 ADDI
        S.R10 = BitAnd((S.R10 + (1392)), 0xFFFFFFFF)
        -- 0x00043728 ADDI
        S.R16 = BitAnd((S.R0 + (3)), 0xFFFFFFFF)
        -- 0x0004372c ADDI
        S.R12 = BitAnd((S.R0 + (185)), 0xFFFFFFFF)
        -- 0x00043730 ADDI
        S.R11 = BitAnd((S.R0 + (314)), 0xFFFFFFFF)
        -- 0x00043734 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00043738 JAL
        S.pc = 0x41a3c
        return
end
EsoDoom.AotBlockInsnCounts[0x436e0] = 23

EsoDoom.AotBlocks[0x4373c] = function(S)
        -- 0x0004373c ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00043740 SW
        S.mem[(S.R2 + (8))] = S.R8
        -- 0x00043744 LW
        S.R15 = S.mem[(S.R3 + (-1368))] or 0
        -- 0x00043748 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0004374c BEQ
        if S.R15 == S.R0 then S.pc = 0x43820 else S.pc = 0x43750 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4373c] = 5

EsoDoom.AotBlocks[0x43750] = function(S)
        -- 0x00043750 LW
        S.R14 = S.mem[(S.R3 + (-776))] or 0
        -- 0x00043754 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00043758 LUI
        S.R15 = 0x498000
        -- 0x0004375c SLLI
        S.R13 = BitAnd((S.R14 * 8), 0xFFFFFFFF)
        -- 0x00043760 ADD
        S.R13 = BitAnd((S.R13 + S.R14), 0xFFFFFFFF)
        -- 0x00043764 SW
        S.mem[(S.R3 + (520))] = S.R11
        -- 0x00043768 SLLI
        S.R13 = BitAnd((S.R13 * 32), 0xFFFFFFFF)
        -- 0x0004376c ADDI
        S.R15 = BitAnd((S.R15 + (-44)), 0xFFFFFFFF)
        -- 0x00043770 ADD
        S.R15 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x00043774 SW
        S.mem[(S.R3 + (476))] = S.R0
        -- 0x00043778 LW
        S.R30 = S.mem[(S.R15 + (0))] or 0
        -- 0x0004377c LW
        S.R29 = S.mem[(S.R15 + (4))] or 0
        -- 0x00043780 LW
        S.R28 = S.mem[(S.R15 + (8))] or 0
        -- 0x00043784 LW
        S.R6 = S.mem[(S.R15 + (12))] or 0
        -- 0x00043788 LW
        S.R17 = S.mem[(S.R15 + (16))] or 0
        -- 0x0004378c LW
        S.R16 = S.mem[(S.R15 + (20))] or 0
        -- 0x00043790 LW
        S.R10 = S.mem[(S.R15 + (24))] or 0
        -- 0x00043794 LW
        S.R12 = S.mem[(S.R15 + (28))] or 0
        -- 0x00043798 LUI
        S.R14 = 0x4cb000
        -- 0x0004379c ADDI
        S.R14 = BitAnd((S.R14 + (1260)), 0xFFFFFFFF)
        -- 0x000437a0 SW
        S.mem[(S.R14 + (0))] = S.R30
        -- 0x000437a4 SW
        S.mem[(S.R14 + (8))] = S.R28
        -- 0x000437a8 SW
        S.mem[(S.R14 + (12))] = S.R6
        -- 0x000437ac SW
        S.mem[(S.R14 + (16))] = S.R17
        -- 0x000437b0 SW
        S.mem[(S.R14 + (20))] = S.R16
        -- 0x000437b4 SW
        S.mem[(S.R14 + (24))] = S.R10
        -- 0x000437b8 SW
        S.mem[(S.R14 + (28))] = S.R12
        -- 0x000437bc SW
        S.mem[(S.R14 + (4))] = S.R29
        -- 0x000437c0 LW
        S.R29 = S.mem[(S.R15 + (32))] or 0
        -- 0x000437c4 LUI
        S.R12 = 0x498000
        -- 0x000437c8 ADDI
        S.R15 = BitAnd((S.R12 + (-172)), 0xFFFFFFFF)
        -- 0x000437cc LUI
        S.R12 = 0x4cb000
        -- 0x000437d0 ADDI
        S.R12 = BitAnd((S.R12 + (1248)), 0xFFFFFFFF)
        -- 0x000437d4 ADD
        S.R13 = BitAnd((S.R13 + S.R15), 0xFFFFFFFF)
        -- 0x000437d8 ADDI
        S.R15 = BitAnd((S.R0 + (-1)), 0xFFFFFFFF)
        -- 0x000437dc SW
        S.mem[(S.R3 + (540))] = S.R13
        -- 0x000437e0 SW
        S.mem[(S.R14 + (32))] = S.R29
        -- 0x000437e4 SW
        S.mem[(S.R3 + (536))] = S.R11
        -- 0x000437e8 SW
        S.mem[(S.R12 + (0))] = S.R15
        -- 0x000437ec SW
        S.mem[(S.R12 + (4))] = S.R15
        -- 0x000437f0 SW
        S.mem[(S.R12 + (8))] = S.R15
        -- 0x000437f4 SW
        S.mem[(S.R3 + (468))] = S.R15
        -- 0x000437f8 SW
        S.mem[(S.R3 + (-1364))] = S.R15
        -- 0x000437fc SW
        S.mem[(S.R3 + (528))] = S.R0
        -- 0x00043800 SW
        S.mem[(S.R3 + (516))] = S.R0
        -- 0x00043804 JAL
        S.R1 = 0x43808
        S.pc = 0x41a14
        return
end
EsoDoom.AotBlockInsnCounts[0x43750] = 46

EsoDoom.AotBlocks[0x43808] = function(S)
        -- 0x00043808 JAL
        S.R1 = 0x4380c
        S.pc = 0x43384
        return
end
EsoDoom.AotBlockInsnCounts[0x43808] = 1

EsoDoom.AotBlocks[0x4380c] = function(S)
        -- 0x0004380c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043810 SW
        S.mem[(S.R3 + (-1368))] = S.R0
        -- 0x00043814 LW
        S.R8 = S.mem[(S.R2 + (8))] or 0
        -- 0x00043818 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x0004381c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4380c] = 5

EsoDoom.AotBlocks[0x43820] = function(S)
        -- 0x00043820 LW
        S.R10 = S.mem[(S.R3 + (532))] or 0
        -- 0x00043824 ADDI
        S.R11 = BitAnd((S.R0 + (8)), 0xFFFFFFFF)
        -- 0x00043828 JAL
        S.R1 = 0x4382c
        S.pc = 0x4a608
        return
end
EsoDoom.AotBlockInsnCounts[0x43820] = 3

EsoDoom.AotBlocks[0x4382c] = function(S)
        -- 0x0004382c JAL
        S.R1 = 0x43830
        S.pc = 0x4b628
        return
end
EsoDoom.AotBlockInsnCounts[0x4382c] = 1

EsoDoom.AotBlocks[0x43830] = function(S)
        -- 0x00043830 ADDI
        S.R15 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00043834 SW
        S.mem[(S.R3 + (-1368))] = S.R15
        -- 0x00043838 JAL
        S.pc = 0x43750
        return
end
EsoDoom.AotBlockInsnCounts[0x43830] = 3

EsoDoom.AotBlocks[0x4383c] = function(S)
        -- 0x0004383c LUI
        S.R10 = 0x64000
        -- 0x00043840 ADDI
        S.R2 = BitAnd((S.R2 + (-16)), 0xFFFFFFFF)
        -- 0x00043844 ADDI
        S.R10 = BitAnd((S.R10 + (-400)), 0xFFFFFFFF)
        -- 0x00043848 SW
        S.mem[(S.R2 + (12))] = S.R1
        -- 0x0004384c JAL
        S.R1 = 0x43850
        S.pc = 0x4a4c0
        return
end
EsoDoom.AotBlockInsnCounts[0x4383c] = 5

EsoDoom.AotBlocks[0x43850] = function(S)
        -- 0x00043850 SW
        S.mem[(S.R3 + (532))] = S.R10
        -- 0x00043854 JAL
        S.R1 = 0x43858
        S.pc = 0x42008
        return
end
EsoDoom.AotBlockInsnCounts[0x43850] = 2

EsoDoom.AotBlocks[0x43858] = function(S)
        -- 0x00043858 LUI
        S.R10 = 0x3000
        -- 0x0004385c ADDI
        S.R10 = BitAnd((S.R10 + (-2048)), 0xFFFFFFFF)
        -- 0x00043860 ADDI
        S.R12 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043864 ADDI
        S.R11 = BitAnd((S.R0 + (1)), 0xFFFFFFFF)
        -- 0x00043868 JAL
        S.R1 = 0x4386c
        S.pc = 0x4af44
        return
end
EsoDoom.AotBlockInsnCounts[0x43858] = 5

EsoDoom.AotBlocks[0x4386c] = function(S)
        -- 0x0004386c LW
        S.R1 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043870 SW
        S.mem[(S.R3 + (544))] = S.R10
        -- 0x00043874 ADDI
        S.R2 = BitAnd((S.R2 + (16)), 0xFFFFFFFF)
        -- 0x00043878 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4386c] = 4

EsoDoom.AotBlocks[0x4387c] = function(S)
        -- 0x0004387c ADDI
        S.R15 = BitAnd((S.R0 + (511)), 0xFFFFFFFF)
        -- 0x00043880 BGEU
        if S.R15 >= S.R11 then S.pc = 0x438a8 else S.pc = 0x43884 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4387c] = 2

EsoDoom.AotBlocks[0x43884] = function(S)
        -- 0x00043884 SLLI
        S.R10 = BitAnd((S.R10 * 8), 0xFFFFFFFF)
        -- 0x00043888 SRLI
        S.R11 = BitAnd(EsoDoom.BitRShift(S.R11, 8), 0xFFFFFFFF)
        -- 0x0004388c DIVU
        do local a = S.R10; local b = S.R11; local r
          if b == 0 then r = 0xFFFFFFFF
          else r = math.floor(a / b) end
          S.R10 = r end
        -- 0x00043890 LUI
        S.R15 = 0x1000
        -- 0x00043894 ADDI
        S.R15 = BitAnd((S.R15 + (-2048)), 0xFFFFFFFF)
        -- 0x00043898 BLTU
        if S.R15 < S.R10 then S.pc = 0x438a0 else S.pc = 0x4389c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43884] = 6

EsoDoom.AotBlocks[0x4389c] = function(S)
        -- 0x0004389c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x4389c] = 1

EsoDoom.AotBlocks[0x438a0] = function(S)
        -- 0x000438a0 ADDI
        S.R10 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x000438a4 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x438a0] = 2

EsoDoom.AotBlocks[0x438a8] = function(S)
        -- 0x000438a8 LUI
        S.R10 = 0x1000
        -- 0x000438ac ADDI
        S.R10 = BitAnd((S.R10 + (-2048)), 0xFFFFFFFF)
        -- 0x000438b0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x438a8] = 3

EsoDoom.AotBlocks[0x438b4] = function(S)
        -- 0x000438b4 LW
        S.R14 = S.mem[(S.R3 + (552))] or 0
        -- 0x000438b8 LW
        S.R15 = S.mem[(S.R3 + (752))] or 0
        -- 0x000438bc BEQ
        if S.R14 == S.R15 then S.pc = 0x438c4 else S.pc = 0x438c0 end
        return
end
EsoDoom.AotBlockInsnCounts[0x438b4] = 3

EsoDoom.AotBlocks[0x438c0] = function(S)
        -- 0x000438c0 JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x438c0] = 1

EsoDoom.AotBlocks[0x438c4] = function(S)
        -- 0x000438c4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x000438c8 LUI
        S.R14 = 0x4cc000
        -- 0x000438cc SW
        S.mem[(S.R2 + (8))] = S.R12
        -- 0x000438d0 ADDI
        S.R12 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x000438d4 ADDI
        S.R11 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x000438d8 ADDI
        S.R10 = BitAnd((S.R14 + (-1780)), 0xFFFFFFFF)
        -- 0x000438dc SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x000438e0 SW
        S.mem[(S.R2 + (12))] = S.R13
        -- 0x000438e4 SW
        S.mem[(S.R2 + (4))] = S.R12
        -- 0x000438e8 SW
        S.mem[(S.R2 + (0))] = S.R11
        -- 0x000438ec JAL
        S.R1 = 0x438f0
        S.pc = 0x1c21c
        return
end
EsoDoom.AotBlockInsnCounts[0x438c4] = 11

EsoDoom.AotBlocks[0x438f0] = function(S)
        -- 0x000438f0 LW
        S.R12 = S.mem[(S.R2 + (4))] or 0
        -- 0x000438f4 LW
        S.R13 = S.mem[(S.R2 + (12))] or 0
        -- 0x000438f8 LW
        S.R11 = S.mem[(S.R2 + (0))] or 0
        -- 0x000438fc LW
        S.R15 = S.mem[(S.R2 + (8))] or 0
        -- 0x00043900 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00043904 ADD
        S.R12 = BitAnd((S.R12 + S.R13), 0xFFFFFFFF)
        -- 0x00043908 ADD
        S.R11 = BitAnd((S.R11 + S.R15), 0xFFFFFFFF)
        -- 0x0004390c LUI
        S.R14 = 0x4cc000
        -- 0x00043910 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00043914 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00043918 ADDI
        S.R10 = BitAnd((S.R14 + (-1780)), 0xFFFFFFFF)
        -- 0x0004391c ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00043920 JAL
        S.pc = 0x1c21c
        return
end
EsoDoom.AotBlockInsnCounts[0x438f0] = 13

EsoDoom.AotBlocks[0x43924] = function(S)
        -- 0x00043924 ADDI
        S.R2 = BitAnd((S.R2 + (-48)), 0xFFFFFFFF)
        -- 0x00043928 SW
        S.mem[(S.R2 + (24))] = S.R20
        -- 0x0004392c ADDI
        S.R20 = BitAnd((S.R11 + (0)), 0xFFFFFFFF)
        -- 0x00043930 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R15, S.R16), 0xFFFFFFFF)
        -- 0x00043934 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R20), 0xFFFFFFFF)
        -- 0x00043938 SW
        S.mem[(S.R2 + (40))] = S.R8
        -- 0x0004393c SW
        S.mem[(S.R2 + (32))] = S.R18
        -- 0x00043940 SW
        S.mem[(S.R2 + (28))] = S.R19
        -- 0x00043944 SW
        S.mem[(S.R2 + (20))] = S.R21
        -- 0x00043948 SW
        S.mem[(S.R2 + (16))] = S.R22
        -- 0x0004394c SW
        S.mem[(S.R2 + (44))] = S.R1
        -- 0x00043950 SW
        S.mem[(S.R2 + (36))] = S.R9
        -- 0x00043954 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R10), 0xFFFFFFFF)
        -- 0x00043958 ADDI
        S.R18 = BitAnd((S.R15 + (0)), 0xFFFFFFFF)
        -- 0x0004395c ADDI
        S.R21 = BitAnd((S.R10 + (0)), 0xFFFFFFFF)
        -- 0x00043960 ADDI
        S.R8 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00043964 ADDI
        S.R22 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00043968 ADDI
        S.R19 = BitAnd((S.R13 + (0)), 0xFFFFFFFF)
        -- 0x0004396c BLT
        do local a = S.R11; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4397c else S.pc = 0x43970 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43924] = 19

EsoDoom.AotBlocks[0x43970] = function(S)
        -- 0x00043970 ADD
        S.R14 = BitAnd((S.R10 + S.R13), 0xFFFFFFFF)
        -- 0x00043974 ADDI
        S.R13 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00043978 BGE
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43a10 else S.pc = 0x4397c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43970] = 3

EsoDoom.AotBlocks[0x4397c] = function(S)
        -- 0x0004397c LUI
        S.R10 = 0x6a000
        -- 0x00043980 ADDI
        S.R10 = BitAnd((S.R10 + (120)), 0xFFFFFFFF)
        -- 0x00043984 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00043988 JAL
        S.R1 = 0x4398c
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x4397c] = 4

EsoDoom.AotBlocks[0x4398c] = function(S)
        -- 0x0004398c LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043990 LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043994 LW
        S.R12 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043998 BEQ
        if S.R9 == S.R12 then S.pc = 0x43a30 else S.pc = 0x4399c end
        return
end
EsoDoom.AotBlockInsnCounts[0x4398c] = 4

EsoDoom.AotBlocks[0x43990] = function(S)
        -- 0x00043990 LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043994 LW
        S.R12 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043998 BEQ
        if S.R9 == S.R12 then S.pc = 0x43a30 else S.pc = 0x4399c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43990] = 3

EsoDoom.AotBlocks[0x4399c] = function(S)
        -- 0x0004399c BGE
        do local a = S.R0; local b = S.R8
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x439e8 else S.pc = 0x439a0 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x4399c] = 1

EsoDoom.AotBlocks[0x439a0] = function(S)
        -- 0x000439a0 SLLI
        S.R11 = BitAnd((S.R20 * 4), 0xFFFFFFFF)
        -- 0x000439a4 SLLI
        S.R14 = BitAnd((S.R16 * 4), 0xFFFFFFFF)
        -- 0x000439a8 ADD
        S.R11 = BitAnd((S.R11 + S.R20), 0xFFFFFFFF)
        -- 0x000439ac ADD
        S.R14 = BitAnd((S.R14 + S.R16), 0xFFFFFFFF)
        -- 0x000439b0 SLLI
        S.R11 = BitAnd((S.R11 * 64), 0xFFFFFFFF)
        -- 0x000439b4 SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x000439b8 ADD
        S.R15 = BitAnd((S.R14 + S.R18), 0xFFFFFFFF)
        -- 0x000439bc ADD
        S.R11 = BitAnd((S.R11 + S.R21), 0xFFFFFFFF)
        -- 0x000439c0 ADD
        S.R18 = BitAnd((S.R22 + S.R11), 0xFFFFFFFF)
        -- 0x000439c4 ADD
        S.R9 = BitAnd((S.R9 + S.R15), 0xFFFFFFFF)
        -- 0x000439c8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000439cc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000439d0 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000439d4 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x000439d8 JAL
        S.R1 = 0x439dc
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x439a0] = 15

EsoDoom.AotBlocks[0x439c8] = function(S)
        -- 0x000439c8 ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x000439cc ADDI
        S.R10 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x000439d0 ADDI
        S.R12 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x000439d4 ADDI
        S.R8 = BitAnd((S.R8 + (-1)), 0xFFFFFFFF)
        -- 0x000439d8 JAL
        S.R1 = 0x439dc
        S.pc = 0x4ba28
        return
end
EsoDoom.AotBlockInsnCounts[0x439c8] = 5

EsoDoom.AotBlocks[0x439dc] = function(S)
        -- 0x000439dc ADDI
        S.R18 = BitAnd((S.R18 + (320)), 0xFFFFFFFF)
        -- 0x000439e0 ADDI
        S.R9 = BitAnd((S.R9 + (320)), 0xFFFFFFFF)
        -- 0x000439e4 BNE
        if S.R8 ~= S.R0 then S.pc = 0x439c8 else S.pc = 0x439e8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x439dc] = 3

EsoDoom.AotBlocks[0x439e8] = function(S)
        -- 0x000439e8 LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x000439ec LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x000439f0 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x000439f4 LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x000439f8 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x000439fc LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00043a00 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00043a04 LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00043a08 ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00043a0c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x439e8] = 10

EsoDoom.AotBlocks[0x43a10] = function(S)
        -- 0x00043a10 ADD
        S.R14 = BitAnd((S.R20 + S.R8), 0xFFFFFFFF)
        -- 0x00043a14 ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00043a18 BLT
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4397c else S.pc = 0x43a1c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43a10] = 3

EsoDoom.AotBlocks[0x43a1c] = function(S)
        -- 0x00043a1c ADD
        S.R14 = BitAnd((S.R19 + S.R15), 0xFFFFFFFF)
        -- 0x00043a20 BLT
        do local a = S.R13; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x4397c else S.pc = 0x43a24 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43a1c] = 2

EsoDoom.AotBlocks[0x43a24] = function(S)
        -- 0x00043a24 ADD
        S.R14 = BitAnd((S.R8 + S.R16), 0xFFFFFFFF)
        -- 0x00043a28 BGE
        do local a = S.R12; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43990 else S.pc = 0x43a2c end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43a24] = 2

EsoDoom.AotBlocks[0x43a2c] = function(S)
        -- 0x00043a2c JAL
        S.pc = 0x4397c
        return
end
EsoDoom.AotBlockInsnCounts[0x43a2c] = 1

EsoDoom.AotBlocks[0x43a30] = function(S)
        -- 0x00043a30 LUI
        S.R9 = 0x4cc000
        -- 0x00043a34 ADDI
        S.R10 = BitAnd((S.R9 + (-1780)), 0xFFFFFFFF)
        -- 0x00043a38 ADDI
        S.R12 = BitAnd((S.R16 + (0)), 0xFFFFFFFF)
        -- 0x00043a3c ADDI
        S.R11 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043a40 SW
        S.mem[(S.R2 + (12))] = S.R16
        -- 0x00043a44 JAL
        S.R1 = 0x43a48
        S.pc = 0x1c21c
        return
end
EsoDoom.AotBlockInsnCounts[0x43a30] = 6

EsoDoom.AotBlocks[0x43a48] = function(S)
        -- 0x00043a48 LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043a4c ADD
        S.R11 = BitAnd((S.R19 + S.R18), 0xFFFFFFFF)
        -- 0x00043a50 ADDI
        S.R10 = BitAnd((S.R9 + (-1780)), 0xFFFFFFFF)
        -- 0x00043a54 ADD
        S.R12 = BitAnd((S.R8 + S.R16), 0xFFFFFFFF)
        -- 0x00043a58 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00043a5c ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00043a60 JAL
        S.R1 = 0x43a64
        S.pc = 0x1c21c
        return
end
EsoDoom.AotBlockInsnCounts[0x43a48] = 7

EsoDoom.AotBlocks[0x43a64] = function(S)
        -- 0x00043a64 LW
        S.R9 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043a68 LW
        S.R14 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043a6c LW
        S.R16 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043a70 BNE
        if S.R9 ~= S.R14 then S.pc = 0x4399c else S.pc = 0x43a74 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43a64] = 4

EsoDoom.AotBlocks[0x43a74] = function(S)
        -- 0x00043a74 ADDI
        S.R14 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043a78 LW
        S.R8 = S.mem[(S.R2 + (40))] or 0
        -- 0x00043a7c LW
        S.R1 = S.mem[(S.R2 + (44))] or 0
        -- 0x00043a80 LW
        S.R9 = S.mem[(S.R2 + (36))] or 0
        -- 0x00043a84 ADDI
        S.R15 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043a88 ADDI
        S.R13 = BitAnd((S.R19 + (0)), 0xFFFFFFFF)
        -- 0x00043a8c LW
        S.R18 = S.mem[(S.R2 + (32))] or 0
        -- 0x00043a90 LW
        S.R19 = S.mem[(S.R2 + (28))] or 0
        -- 0x00043a94 ADDI
        S.R12 = BitAnd((S.R22 + (0)), 0xFFFFFFFF)
        -- 0x00043a98 ADDI
        S.R11 = BitAnd((S.R20 + (0)), 0xFFFFFFFF)
        -- 0x00043a9c LW
        S.R22 = S.mem[(S.R2 + (16))] or 0
        -- 0x00043aa0 LW
        S.R20 = S.mem[(S.R2 + (24))] or 0
        -- 0x00043aa4 ADDI
        S.R10 = BitAnd((S.R21 + (0)), 0xFFFFFFFF)
        -- 0x00043aa8 LW
        S.R21 = S.mem[(S.R2 + (20))] or 0
        -- 0x00043aac ADDI
        S.R2 = BitAnd((S.R2 + (48)), 0xFFFFFFFF)
        -- 0x00043ab0 JAL
        S.pc = 0x4b958
        return
end
EsoDoom.AotBlockInsnCounts[0x43a74] = 16

EsoDoom.AotBlocks[0x43ab4] = function(S)
        -- 0x00043ab4 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00043ab8 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00043abc SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00043ac0 SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00043ac4 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00043ac8 LBU
        do local a = S.R12 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043acc ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00043ad0 LBU
        do local a = S.R12 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ad4 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043ad8 LBU
        do local a = S.R12 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043adc SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043ae0 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043ae4 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043ae8 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00043aec LW
        S.R13 = S.mem[(S.R3 + (548))] or 0
        -- 0x00043af0 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043af4 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043af8 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00043afc SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043b00 SUB
        S.R18 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00043b04 SUB
        S.R9 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00043b08 BEQ
        if S.R13 == S.R0 then S.pc = 0x43b20 else S.pc = 0x43b0c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43ab4] = 22

EsoDoom.AotBlocks[0x43b0c] = function(S)
        -- 0x00043b0c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043b10 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043b14 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043b18 JALR
        do local t = S.R13 + (0); S.R1 = 0x43b1c; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43b0c] = 4

EsoDoom.AotBlocks[0x43b20] = function(S)
        -- 0x00043b20 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043b24 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043b28 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043b2c LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043b30 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00043b34 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043b38 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00043b3c OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00043b40 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00043b44 SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043b48 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R18, S.R9), 0xFFFFFFFF)
        -- 0x00043b4c SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00043b50 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00043b54 BLT
        do local a = S.R15; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43b64 else S.pc = 0x43b58 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43b20] = 14

EsoDoom.AotBlocks[0x43b58] = function(S)
        -- 0x00043b58 ADD
        S.R15 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00043b5c ADDI
        S.R12 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00043b60 BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43c44 else S.pc = 0x43b64 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43b58] = 3

EsoDoom.AotBlocks[0x43b64] = function(S)
        -- 0x00043b64 LBU
        do local a = S.R8 + (5); local m = a % 4
          S.R16 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043b68 LBU
        do local a = S.R8 + (7); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043b6c LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043b70 LBU
        do local a = S.R8 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043b74 SLLI
        S.R16 = BitAnd((S.R16 * 256), 0xFFFFFFFF)
        -- 0x00043b78 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043b7c OR
        S.R16 = BitAnd(EsoDoom.BitOr(S.R16, S.R11), 0xFFFFFFFF)
        -- 0x00043b80 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R12), 0xFFFFFFFF)
        -- 0x00043b84 SLLI
        S.R16 = BitAnd((S.R16 * 65536), 0xFFFFFFFF)
        -- 0x00043b88 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043b8c LUI
        S.R10 = 0x6a000
        -- 0x00043b90 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043b94 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043b98 SRAI
        S.R16 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R16, 16), 0xFFFFFFFF)
        -- 0x00043b9c ADDI
        S.R10 = BitAnd((S.R10 + (136)), 0xFFFFFFFF)
        -- 0x00043ba0 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043ba4 JAL
        S.R1 = 0x43ba8
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x43b64] = 17

EsoDoom.AotBlocks[0x43ba8] = function(S)
        -- 0x00043ba8 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043bac LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043bb0 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043bb4 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043bb8 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00043bbc SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043bc0 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00043bc4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R15), 0xFFFFFFFF)
        -- 0x00043bc8 SLLI
        S.R13 = BitAnd((S.R13 * 65536), 0xFFFFFFFF)
        -- 0x00043bcc SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043bd0 SRAI
        S.R13 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R13, 16), 0xFFFFFFFF)
        -- 0x00043bd4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00043bd8 LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043bdc LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043be0 BEQ
        if S.R12 == S.R11 then S.pc = 0x43c54 else S.pc = 0x43be4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43ba8] = 15

EsoDoom.AotBlocks[0x43bd8] = function(S)
        -- 0x00043bd8 LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043bdc LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043be0 BEQ
        if S.R12 == S.R11 then S.pc = 0x43c54 else S.pc = 0x43be4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43bd8] = 3

EsoDoom.AotBlocks[0x43be4] = function(S)
        -- 0x00043be4 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00043be8 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00043bec SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x00043bf0 ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00043bf4 ADDI
        S.R16 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043bf8 LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00043bfc LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00043c00 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00043c04 SUB
        S.R11 = BitAnd((S.R12 - S.R11), 0xFFFFFFFF)
        -- 0x00043c08 ADD
        S.R13 = BitAnd((S.R12 + S.R15), 0xFFFFFFFF)
        -- 0x00043c0c ADDI
        S.R12 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043c10 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00043c14 SLTIU
        S.R11 = (S.R11 < 0x1) and 1 or 0
        -- 0x00043c18 ADDI
        S.R15 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043c1c ADDI
        S.R14 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043c20 ADDI
        S.R10 = BitAnd((S.R0 + (0)), 0xFFFFFFFF)
        -- 0x00043c24 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00043c28 JAL
        S.pc = 0x4b8fc
        return
end
EsoDoom.AotBlockInsnCounts[0x43be4] = 18

EsoDoom.AotBlocks[0x43c44] = function(S)
        -- 0x00043c44 ADD
        S.R15 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x00043c48 ADDI
        S.R12 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00043c4c BGE
        do local a = S.R12; local b = S.R15
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43bd8 else S.pc = 0x43c50 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43c44] = 3

EsoDoom.AotBlocks[0x43c50] = function(S)
        -- 0x00043c50 JAL
        S.pc = 0x43b64
        return
end
EsoDoom.AotBlockInsnCounts[0x43c50] = 1

EsoDoom.AotBlocks[0x43c54] = function(S)
        -- 0x00043c54 LUI
        S.R17 = 0x4cc000
        -- 0x00043c58 ADDI
        S.R10 = BitAnd((S.R17 + (-1780)), 0xFFFFFFFF)
        -- 0x00043c5c ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043c60 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043c64 SW
        S.mem[(S.R2 + (12))] = S.R14
        -- 0x00043c68 SW
        S.mem[(S.R2 + (8))] = S.R13
        -- 0x00043c6c JAL
        S.R1 = 0x43c70
        S.pc = 0x1c21c
        return
end
EsoDoom.AotBlockInsnCounts[0x43c54] = 7

EsoDoom.AotBlocks[0x43c70] = function(S)
        -- 0x00043c70 LW
        S.R14 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043c74 LW
        S.R13 = S.mem[(S.R2 + (8))] or 0
        -- 0x00043c78 LUI
        S.R17 = 0x4cc000
        -- 0x00043c7c ADD
        S.R12 = BitAnd((S.R18 + S.R14), 0xFFFFFFFF)
        -- 0x00043c80 ADD
        S.R11 = BitAnd((S.R9 + S.R13), 0xFFFFFFFF)
        -- 0x00043c84 ADDI
        S.R12 = BitAnd((S.R12 + (-1)), 0xFFFFFFFF)
        -- 0x00043c88 ADDI
        S.R11 = BitAnd((S.R11 + (-1)), 0xFFFFFFFF)
        -- 0x00043c8c ADDI
        S.R10 = BitAnd((S.R17 + (-1780)), 0xFFFFFFFF)
        -- 0x00043c90 JAL
        S.R1 = 0x43c94
        S.pc = 0x1c21c
        return
end
EsoDoom.AotBlockInsnCounts[0x43c70] = 9

EsoDoom.AotBlocks[0x43c94] = function(S)
        -- 0x00043c94 LW
        S.R12 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043c98 LW
        S.R11 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043c9c JAL
        S.pc = 0x43be4
        return
end
EsoDoom.AotBlockInsnCounts[0x43c94] = 3

EsoDoom.AotBlocks[0x43ca0] = function(S)
        -- 0x00043ca0 ADDI
        S.R2 = BitAnd((S.R2 + (-32)), 0xFFFFFFFF)
        -- 0x00043ca4 SW
        S.mem[(S.R2 + (24))] = S.R8
        -- 0x00043ca8 SW
        S.mem[(S.R2 + (20))] = S.R9
        -- 0x00043cac SW
        S.mem[(S.R2 + (16))] = S.R18
        -- 0x00043cb0 SW
        S.mem[(S.R2 + (28))] = S.R1
        -- 0x00043cb4 LBU
        do local a = S.R12 + (5); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043cb8 ADDI
        S.R8 = BitAnd((S.R12 + (0)), 0xFFFFFFFF)
        -- 0x00043cbc LBU
        do local a = S.R12 + (7); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043cc0 LBU
        do local a = S.R8 + (4); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043cc4 LBU
        do local a = S.R12 + (6); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043cc8 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043ccc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043cd0 SLLI
        S.R14 = BitAnd((S.R14 * 256), 0xFFFFFFFF)
        -- 0x00043cd4 OR
        S.R14 = BitAnd(EsoDoom.BitOr(S.R14, S.R12), 0xFFFFFFFF)
        -- 0x00043cd8 LW
        S.R13 = S.mem[(S.R3 + (548))] or 0
        -- 0x00043cdc SLLI
        S.R14 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043ce0 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043ce4 SRAI
        S.R14 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R14, 16), 0xFFFFFFFF)
        -- 0x00043ce8 SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043cec SUB
        S.R18 = BitAnd((S.R11 - S.R14), 0xFFFFFFFF)
        -- 0x00043cf0 SUB
        S.R9 = BitAnd((S.R10 - S.R15), 0xFFFFFFFF)
        -- 0x00043cf4 BEQ
        if S.R13 == S.R0 then S.pc = 0x43d0c else S.pc = 0x43cf8 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43ca0] = 22

EsoDoom.AotBlocks[0x43cf8] = function(S)
        -- 0x00043cf8 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043cfc ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043d00 ADDI
        S.R10 = BitAnd((S.R8 + (0)), 0xFFFFFFFF)
        -- 0x00043d04 JALR
        do local t = S.R13 + (0); S.R1 = 0x43d08; S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43cf8] = 4

EsoDoom.AotBlocks[0x43d0c] = function(S)
        -- 0x00043d0c BLT
        do local a = S.R9; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43d34 else S.pc = 0x43d10 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43d0c] = 1

EsoDoom.AotBlocks[0x43d10] = function(S)
        -- 0x00043d10 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043d14 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043d18 ADDI
        S.R15 = BitAnd((S.R0 + (320)), 0xFFFFFFFF)
        -- 0x00043d1c SLLI
        S.R17 = BitAnd((S.R17 * 256), 0xFFFFFFFF)
        -- 0x00043d20 OR
        S.R17 = BitAnd(EsoDoom.BitOr(S.R17, S.R14), 0xFFFFFFFF)
        -- 0x00043d24 SLLI
        S.R17 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x00043d28 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 16), 0xFFFFFFFF)
        -- 0x00043d2c ADD
        S.R14 = BitAnd((S.R17 + S.R9), 0xFFFFFFFF)
        -- 0x00043d30 BGE
        do local a = S.R15; local b = S.R14
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43e50 else S.pc = 0x43d34 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43d10] = 9

EsoDoom.AotBlocks[0x43d34] = function(S)
        -- 0x00043d34 LUI
        S.R10 = 0x6a000
        -- 0x00043d38 ADDI
        S.R10 = BitAnd((S.R10 + (220)), 0xFFFFFFFF)
        -- 0x00043d3c JAL
        S.R1 = 0x43d40
        S.pc = 0x1ba90
        return
end
EsoDoom.AotBlockInsnCounts[0x43d34] = 3

EsoDoom.AotBlocks[0x43d40] = function(S)
        -- 0x00043d40 LBU
        do local a = S.R8 + (1); local m = a % 4
          S.R17 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043d44 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043d48 LBU
        do local a = S.R8 + (0); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043d4c LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043d50 SLLI
        S.R17 = BitAnd((S.R17 * 256), 0xFFFFFFFF)
        -- 0x00043d54 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043d58 OR
        S.R17 = BitAnd(EsoDoom.BitOr(S.R17, S.R13), 0xFFFFFFFF)
        -- 0x00043d5c OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R14), 0xFFFFFFFF)
        -- 0x00043d60 SLLI
        S.R17 = BitAnd((S.R17 * 65536), 0xFFFFFFFF)
        -- 0x00043d64 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043d68 SRAI
        S.R17 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R17, 16), 0xFFFFFFFF)
        -- 0x00043d6c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043d70 LW
        S.R14 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043d74 LW
        S.R12 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043d78 BEQ
        if S.R14 == S.R12 then S.pc = 0x43e7c else S.pc = 0x43d7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43d40] = 15

EsoDoom.AotBlocks[0x43d70] = function(S)
        -- 0x00043d70 LW
        S.R14 = S.mem[(S.R3 + (552))] or 0
        -- 0x00043d74 LW
        S.R12 = S.mem[(S.R3 + (752))] or 0
        -- 0x00043d78 BEQ
        if S.R14 == S.R12 then S.pc = 0x43e7c else S.pc = 0x43d7c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43d70] = 3

EsoDoom.AotBlocks[0x43d7c] = function(S)
        -- 0x00043d7c BGE
        do local a = S.R0; local b = S.R17
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43e38 else S.pc = 0x43d80 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43d7c] = 1

EsoDoom.AotBlocks[0x43d80] = function(S)
        -- 0x00043d80 SLLI
        S.R15 = BitAnd((S.R18 * 4), 0xFFFFFFFF)
        -- 0x00043d84 ADD
        S.R15 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00043d88 SLLI
        S.R15 = BitAnd((S.R15 * 64), 0xFFFFFFFF)
        -- 0x00043d8c ADD
        S.R15 = BitAnd((S.R15 + S.R9), 0xFFFFFFFF)
        -- 0x00043d90 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00043d94 ADD
        S.R17 = BitAnd((S.R14 + S.R17), 0xFFFFFFFF)
        -- 0x00043d98 ADDI
        S.R10 = BitAnd((S.R14 + (0)), 0xFFFFFFFF)
        -- 0x00043d9c ADDI
        S.R6 = BitAnd((S.R17 + (-1)), 0xFFFFFFFF)
        -- 0x00043da0 ADDI
        S.R16 = BitAnd((S.R0 + (255)), 0xFFFFFFFF)
        -- 0x00043da4 SUB
        S.R15 = BitAnd((S.R6 - S.R10), 0xFFFFFFFF)
        -- 0x00043da8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00043dac ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00043db0 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043db4 LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043db8 LBU
        do local a = S.R15 + (10); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043dbc LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043dc0 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00043dc4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00043dc8 SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043dcc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043dd0 SLLI
        S.R11 = BitAnd((S.R11 * 16777216), 0xFFFFFFFF)
        -- 0x00043dd4 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00043dd8 ADD
        S.R11 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x00043ddc LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043de0 BEQ
        if S.R15 == S.R16 then S.pc = 0x43e30 else S.pc = 0x43de4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43d80] = 25

EsoDoom.AotBlocks[0x43da4] = function(S)
        -- 0x00043da4 SUB
        S.R15 = BitAnd((S.R6 - S.R10), 0xFFFFFFFF)
        -- 0x00043da8 SLLI
        S.R15 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00043dac ADD
        S.R15 = BitAnd((S.R8 + S.R15), 0xFFFFFFFF)
        -- 0x00043db0 LBU
        do local a = S.R15 + (9); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043db4 LBU
        do local a = S.R15 + (8); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043db8 LBU
        do local a = S.R15 + (10); local m = a % 4
          S.R14 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043dbc LBU
        do local a = S.R15 + (11); local m = a % 4
          S.R11 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043dc0 SLLI
        S.R13 = BitAnd((S.R13 * 256), 0xFFFFFFFF)
        -- 0x00043dc4 OR
        S.R13 = BitAnd(EsoDoom.BitOr(S.R13, S.R12), 0xFFFFFFFF)
        -- 0x00043dc8 SLLI
        S.R15 = BitAnd((S.R14 * 65536), 0xFFFFFFFF)
        -- 0x00043dcc OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043dd0 SLLI
        S.R11 = BitAnd((S.R11 * 16777216), 0xFFFFFFFF)
        -- 0x00043dd4 OR
        S.R11 = BitAnd(EsoDoom.BitOr(S.R11, S.R15), 0xFFFFFFFF)
        -- 0x00043dd8 ADD
        S.R11 = BitAnd((S.R8 + S.R11), 0xFFFFFFFF)
        -- 0x00043ddc LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043de0 BEQ
        if S.R15 == S.R16 then S.pc = 0x43e30 else S.pc = 0x43de4 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43da4] = 16

EsoDoom.AotBlocks[0x43de4] = function(S)
        -- 0x00043de4 LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043de8 BEQ
        if S.R13 == S.R0 then S.pc = 0x43e20 else S.pc = 0x43dec end
        return
end
EsoDoom.AotBlockInsnCounts[0x43de4] = 2

EsoDoom.AotBlocks[0x43dec] = function(S)
        -- 0x00043dec SLLI
        S.R14 = BitAnd((S.R15 * 4), 0xFFFFFFFF)
        -- 0x00043df0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00043df4 ADDI
        S.R13 = BitAnd((S.R13 + (3)), 0xFFFFFFFF)
        -- 0x00043df8 SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x00043dfc ADD
        S.R13 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00043e00 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00043e04 ADDI
        S.R15 = BitAnd((S.R11 + (3)), 0xFFFFFFFF)
        -- 0x00043e08 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e0c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00043e10 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x00043e14 SB
        do local a = S.R14 + (-320)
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
        -- 0x00043e18 BNE
        if S.R15 ~= S.R13 then S.pc = 0x43e08 else S.pc = 0x43e1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43dec] = 12

EsoDoom.AotBlocks[0x43df0] = function(S)
        -- 0x00043df0 ADD
        S.R14 = BitAnd((S.R14 + S.R15), 0xFFFFFFFF)
        -- 0x00043df4 ADDI
        S.R13 = BitAnd((S.R13 + (3)), 0xFFFFFFFF)
        -- 0x00043df8 SLLI
        S.R14 = BitAnd((S.R14 * 64), 0xFFFFFFFF)
        -- 0x00043dfc ADD
        S.R13 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00043e00 ADD
        S.R14 = BitAnd((S.R10 + S.R14), 0xFFFFFFFF)
        -- 0x00043e04 ADDI
        S.R15 = BitAnd((S.R11 + (3)), 0xFFFFFFFF)
        -- 0x00043e08 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e0c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00043e10 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x00043e14 SB
        do local a = S.R14 + (-320)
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
        -- 0x00043e18 BNE
        if S.R15 ~= S.R13 then S.pc = 0x43e08 else S.pc = 0x43e1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43df0] = 11

EsoDoom.AotBlocks[0x43e08] = function(S)
        -- 0x00043e08 LBU
        do local a = S.R15 + (0); local m = a % 4
          S.R12 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e0c ADDI
        S.R15 = BitAnd((S.R15 + (1)), 0xFFFFFFFF)
        -- 0x00043e10 ADDI
        S.R14 = BitAnd((S.R14 + (320)), 0xFFFFFFFF)
        -- 0x00043e14 SB
        do local a = S.R14 + (-320)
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
        -- 0x00043e18 BNE
        if S.R15 ~= S.R13 then S.pc = 0x43e08 else S.pc = 0x43e1c end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e08] = 5

EsoDoom.AotBlocks[0x43e1c] = function(S)
        -- 0x00043e1c LBU
        do local a = S.R11 + (1); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e20 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00043e24 ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00043e28 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e2c BNE
        if S.R15 ~= S.R16 then S.pc = 0x43de4 else S.pc = 0x43e30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e1c] = 5

EsoDoom.AotBlocks[0x43e20] = function(S)
        -- 0x00043e20 ADDI
        S.R13 = BitAnd((S.R13 + (4)), 0xFFFFFFFF)
        -- 0x00043e24 ADD
        S.R11 = BitAnd((S.R11 + S.R13), 0xFFFFFFFF)
        -- 0x00043e28 LBU
        do local a = S.R11 + (0); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e2c BNE
        if S.R15 ~= S.R16 then S.pc = 0x43de4 else S.pc = 0x43e30 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e20] = 4

EsoDoom.AotBlocks[0x43e30] = function(S)
        -- 0x00043e30 ADDI
        S.R10 = BitAnd((S.R10 + (1)), 0xFFFFFFFF)
        -- 0x00043e34 BNE
        if S.R10 ~= S.R17 then S.pc = 0x43da4 else S.pc = 0x43e38 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e30] = 2

EsoDoom.AotBlocks[0x43e38] = function(S)
        -- 0x00043e38 LW
        S.R1 = S.mem[(S.R2 + (28))] or 0
        -- 0x00043e3c LW
        S.R8 = S.mem[(S.R2 + (24))] or 0
        -- 0x00043e40 LW
        S.R9 = S.mem[(S.R2 + (20))] or 0
        -- 0x00043e44 LW
        S.R18 = S.mem[(S.R2 + (16))] or 0
        -- 0x00043e48 ADDI
        S.R2 = BitAnd((S.R2 + (32)), 0xFFFFFFFF)
        -- 0x00043e4c JALR
        do local t = S.R1 + (0); S.pc = t - t % 2 end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e38] = 6

EsoDoom.AotBlocks[0x43e50] = function(S)
        -- 0x00043e50 BLT
        do local a = S.R18; local b = S.R0
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a < b then S.pc = 0x43d34 else S.pc = 0x43e54 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e50] = 1

EsoDoom.AotBlocks[0x43e54] = function(S)
        -- 0x00043e54 LBU
        do local a = S.R8 + (3); local m = a % 4
          S.R15 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e58 LBU
        do local a = S.R8 + (2); local m = a % 4
          S.R13 = math.floor((S.mem[a-m] or 0) / S.SHIFT8[m+1]) % 256 end
        -- 0x00043e5c ADDI
        S.R14 = BitAnd((S.R0 + (200)), 0xFFFFFFFF)
        -- 0x00043e60 SLLI
        S.R15 = BitAnd((S.R15 * 256), 0xFFFFFFFF)
        -- 0x00043e64 OR
        S.R15 = BitAnd(EsoDoom.BitOr(S.R15, S.R13), 0xFFFFFFFF)
        -- 0x00043e68 SLLI
        S.R15 = BitAnd((S.R15 * 65536), 0xFFFFFFFF)
        -- 0x00043e6c SRAI
        S.R15 = BitAnd(EsoDoom.BitArithmeticRightShift(S.R15, 16), 0xFFFFFFFF)
        -- 0x00043e70 ADD
        S.R13 = BitAnd((S.R15 + S.R18), 0xFFFFFFFF)
        -- 0x00043e74 BGE
        do local a = S.R14; local b = S.R13
          if a >= 0x80000000 then a = a - 0x100000000 end
          if b >= 0x80000000 then b = b - 0x100000000 end
          if a >= b then S.pc = 0x43d70 else S.pc = 0x43e78 end end
        return
end
EsoDoom.AotBlockInsnCounts[0x43e54] = 9

EsoDoom.AotBlocks[0x43e78] = function(S)
        -- 0x00043e78 JAL
        S.pc = 0x43d34
        return
end
EsoDoom.AotBlockInsnCounts[0x43e78] = 1

EsoDoom.AotBlocks[0x43e7c] = function(S)
        -- 0x00043e7c LUI
        S.R14 = 0x4cc000
        -- 0x00043e80 ADDI
        S.R10 = BitAnd((S.R14 + (-1780)), 0xFFFFFFFF)
        -- 0x00043e84 ADDI
        S.R12 = BitAnd((S.R18 + (0)), 0xFFFFFFFF)
        -- 0x00043e88 ADDI
        S.R11 = BitAnd((S.R9 + (0)), 0xFFFFFFFF)
        -- 0x00043e8c SW
        S.mem[(S.R2 + (12))] = S.R15
        -- 0x00043e90 SW
        S.mem[(S.R2 + (8))] = S.R17
        -- 0x00043e94 JAL
        S.R1 = 0x43e98
        S.pc = 0x1c21c
        return
end
EsoDoom.AotBlockInsnCounts[0x43e7c] = 7

EsoDoom.AotBlocks[0x43e98] = function(S)
        -- 0x00043e98 LW
        S.R15 = S.mem[(S.R2 + (12))] or 0
        -- 0x00043e9c LW
        S.R17 = S.mem[(S.R2 + (8))] or 0
        -- 0x00043ea0 LUI
        S.R14 = 0x4cc000
        -- 0x00043ea4 ADD
        S.R15 = BitAnd((S.R18 + S.R15), 0xFFFFFFFF)
        -- 0x00043ea8 ADD
        S.R17 = BitAnd((S.R9 + S.R17), 0xFFFFFFFF)
        -- 0x00043eac ADDI
        S.R12 = BitAnd((S.R15 + (-1)), 0xFFFFFFFF)
        -- 0x00043eb0 ADDI
        S.R11 = BitAnd((S.R17 + (-1)), 0xFFFFFFFF)
        -- 0x00043eb4 ADDI
        S.R10 = BitAnd((S.R14 + (-1780)), 0xFFFFFFFF)
        -- 0x00043eb8 JAL
        S.R1 = 0x43ebc
        S.pc = 0x1c21c
        return
end
EsoDoom.AotBlockInsnCounts[0x43e98] = 9

