-- Hand-assembled RV32 test program: color pattern via syscalls 102 and 104.
EsoDoom = EsoDoom or {}
function EsoDoom.InitTestPattern(cpu)
    cpu.entrypoint = 0x00010000
    cpu.stack_pointer = 0x7FF00000
    cpu.heap_start = 0x00030000
    cpu:StoreRegister(2, 0x7FF00000)
    local memoryWords = {
        [65536] = 132151,
        [65540] = 1171,
        [65544] = 2323,
        [65548] = 8690067,
        [65552] = 6591123,
        [65556] = 5867955,
        [65560] = 19499443,
        [65564] = 9013683,
        [65568] = 10029619,
        [65572] = 268073491,
        [65576] = 21594147,
        [65580] = 1640723,
        [65584] = 335544979,
        [65588] = 4233698531,
        [65592] = 1344659,
        [65596] = 209715859,
        [65600] = 4233401571,
        [65604] = 263443,
        [65608] = 106956947,
        [65612] = 115,
        [65616] = 16778515,
        [65620] = 109054099,
        [65624] = 115,
        [65628] = 4204785775,
    }
    cpu:SetMemory(cpu, memoryWords)
    cpu.memory:InitMemoryRange(0x7EE00000, 0x7FF00004)
end
