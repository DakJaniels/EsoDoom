-- AOT runtime for split Doom blocks. Generated blocks live in Programs/Aot/.
EsoDoom = EsoDoom or {}
EsoDoom.AotBlocks = EsoDoom.AotBlocks or {}
EsoDoom.AotBlockInsnCounts = EsoDoom.AotBlockInsnCounts or {}

EsoDoom.DoomAotChunk = function(bootState, memTable, ecallBridge, fpuBridge)
    local state = {
        R0 = 0, R1 = 0, R2 = 0, R3 = 0, R4 = 0, R5 = 0, R6 = 0, R7 = 0,
        R8 = 0, R9 = 0, R10 = 0, R11 = 0, R12 = 0, R13 = 0, R14 = 0, R15 = 0,
        R16 = 0, R17 = 0, R18 = 0, R19 = 0, R20 = 0, R21 = 0, R22 = 0, R23 = 0,
        R24 = 0, R25 = 0, R26 = 0, R27 = 0, R28 = 0, R29 = 0, R30 = 0, R31 = 0,
        pc = 0x102a4,
        mem = memTable,
        SHIFT8 = {1, 256, 65536, 16777216, 4294967296},
        ecall = ecallBridge,
        fpu = fpuBridge,
        bootState = bootState,
    }

    local function sync_out()
        local registers = bootState.CPU.registers
        registers[0] = state.R0; registers[1] = state.R1; registers[2] = state.R2; registers[3] = state.R3
        registers[4] = state.R4; registers[5] = state.R5; registers[6] = state.R6; registers[7] = state.R7
        registers[8] = state.R8; registers[9] = state.R9; registers[10] = state.R10; registers[11] = state.R11
        registers[12] = state.R12; registers[13] = state.R13; registers[14] = state.R14; registers[15] = state.R15
        registers[16] = state.R16; registers[17] = state.R17; registers[18] = state.R18; registers[19] = state.R19
        registers[20] = state.R20; registers[21] = state.R21; registers[22] = state.R22; registers[23] = state.R23
        registers[24] = state.R24; registers[25] = state.R25; registers[26] = state.R26; registers[27] = state.R27
        registers[28] = state.R28; registers[29] = state.R29; registers[30] = state.R30; registers[31] = state.R31
        registers[33] = state.pc
    end

    local function sync_in()
        local registers = bootState.CPU.registers
        state.R0 = registers[0]; state.R1 = registers[1]; state.R2 = registers[2]; state.R3 = registers[3]
        state.R4 = registers[4]; state.R5 = registers[5]; state.R6 = registers[6]; state.R7 = registers[7]
        state.R8 = registers[8]; state.R9 = registers[9]; state.R10 = registers[10]; state.R11 = registers[11]
        state.R12 = registers[12]; state.R13 = registers[13]; state.R14 = registers[14]; state.R15 = registers[15]
        state.R16 = registers[16]; state.R17 = registers[17]; state.R18 = registers[18]; state.R19 = registers[19]
        state.R20 = registers[20]; state.R21 = registers[21]; state.R22 = registers[22]; state.R23 = registers[23]
        state.R24 = registers[24]; state.R25 = registers[25]; state.R26 = registers[26]; state.R27 = registers[27]
        state.R28 = registers[28]; state.R29 = registers[29]; state.R30 = registers[30]; state.R31 = registers[31]
        state.pc = registers[33]
    end

    state.sync_out = sync_out
    state.sync_in = sync_in

    local function run()
        sync_in()
        local blocksThisSlice = 0
        EsoDoom.BeginCpuSliceWork()
        local sliceStartMilliseconds = EsoDoom.cpuSliceStartMilliseconds
        local timeCheckInterval = EsoDoom.AOT_TIME_CHECK_INTERVAL or 256
        local sliceBudgetMilliseconds = EsoDoom.CPU_SLICE_MILLISECONDS or 48
        local blockLimit = EsoDoom.AOT_BLOCKS_PER_SLICE or 96000
        local aotBlocks = EsoDoom.AotBlocks
        local getGameTimeMilliseconds = GetGameTimeMilliseconds
        while bootState.is_running == 1 do
            local blockFunction = aotBlocks[state.pc]
            if blockFunction then
                blockFunction(state)
            else
                sync_out()
                bootState.CPU:StepLegacy()
                sync_in()
            end
            blocksThisSlice = blocksThisSlice + 1
            local sliceExpired = blocksThisSlice >= blockLimit
            if not sliceExpired and (blocksThisSlice % timeCheckInterval) == 0 then
                sliceExpired = (getGameTimeMilliseconds() - sliceStartMilliseconds) >= sliceBudgetMilliseconds
            end
            if sliceExpired then
                sync_out()
                bootState.is_running = 0
                EsoDoom.cpuSliceCount = (EsoDoom.cpuSliceCount or 0) + 1
                EsoDoom.FinishCpuSliceWork()
                EsoDoom.BeginCpuWait()
                zo_callLater(function()
                    RVEMU_Resume(bootState)
                end, 0)
            end
        end
        -- ECALL handlers can stop the CPU mid-slice. Persist PC/registers
        -- before returning so resume does not replay the same syscall.
        sync_out()
        EsoDoom.FinishCpuSliceWork()
    end

    return {
        run = run,
        blocks = EsoDoom.AotBlocks,
        block_insn_counts = EsoDoom.AotBlockInsnCounts,
        sync_out = sync_out,
        sync_in = sync_in,
    }
end
