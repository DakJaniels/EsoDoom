-- ESO Lua 5.1 replacements for the WoW LuaBitOp helpers used by the MIT RISC-V emulator.

EsoDoom = EsoDoom or {}

local BitAnd = BitAnd
local BitOr = BitOr
local BitXor = BitXor
local BitNot = BitNot
local BitLShift = BitLShift
local BitRShift = BitRShift

function EsoDoom.BitAnd(valueA, valueB)
    if valueB == nil then
        return BitAnd(valueA, 0xFFFFFFFF)
    end
    return BitAnd(valueA, valueB)
end

function EsoDoom.BitOr(...)
    local argumentCount = select("#", ...)
    local result = select(1, ...)
    for argumentIndex = 2, argumentCount do
        result = BitOr(result, select(argumentIndex, ...))
    end
    return result
end

function EsoDoom.BitXor(valueA, valueB)
    return BitXor(valueA, valueB)
end

function EsoDoom.BitNot32(value)
    return BitNot(value, 32)
end

function EsoDoom.BitLShift(value, shiftAmount)
    return BitAnd(BitLShift(value, shiftAmount), 0xFFFFFFFF)
end

function EsoDoom.BitRShift(value, shiftAmount)
    return BitRShift(BitAnd(value, 0xFFFFFFFF), shiftAmount)
end

function EsoDoom.BitArithmeticRightShift(value, shiftAmount)
    value = BitAnd(value, 0xFFFFFFFF)
    shiftAmount = BitAnd(shiftAmount, 31)
    if shiftAmount == 0 then
        return value
    end
    local shiftedValue = BitRShift(value, shiftAmount)
    if value >= 0x80000000 then
        local fillMask = BitAnd(BitLShift(0xFFFFFFFF, 32 - shiftAmount), 0xFFFFFFFF)
        shiftedValue = BitOr(shiftedValue, fillMask)
    end
    return shiftedValue
end
