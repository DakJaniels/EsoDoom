-- ESOLua check for visible-cursor Doom mouse sampling and fire buttons.

EsoDoom = EsoDoom or {}

KEY_ENTER = 3
KEY_CTRL = 4
KEY_ALT = 5
KEY_SHIFT = 7
KEY_ESCAPE = 12
KEY_SPACEBAR = 13
KEY_0 = 22
KEY_1 = 23
KEY_2 = 24
KEY_3 = 25
KEY_4 = 26
KEY_5 = 27
KEY_6 = 28
KEY_7 = 29
KEY_8 = 30
KEY_9 = 31
KEY_A = 32
KEY_D = 35
KEY_F = 37
KEY_N = 45
KEY_R = 49
KEY_S = 50
KEY_W = 54
KEY_Y = 56
KEY_OEM_COMMA = 106
KEY_OEM_PERIOD = 107
KEY_LEFTARROW = 110
KEY_RIGHTARROW = 111
KEY_UPARROW = 112
KEY_DOWNARROW = 113
MOUSE_BUTTON_INDEX_LEFT = 1
MOUSE_BUTTON_INDEX_RIGHT = 2
MOUSE_BUTTON_INDEX_MIDDLE = 3

local mouseOverDoomScreen = false
local nextMouseDeltaX = 0
local nextMouseDeltaY = 0
local mouseDeltaReadCount = 0

function MouseIsOver(control)
    return control ~= nil and mouseOverDoomScreen
end

function GetUIMouseDeltas()
    mouseDeltaReadCount = mouseDeltaReadCount + 1
    local mouseDeltaX = nextMouseDeltaX
    local mouseDeltaY = nextMouseDeltaY
    nextMouseDeltaX = 0
    nextMouseDeltaY = 0
    return mouseDeltaX, mouseDeltaY
end

function BitAnd(valueA, valueB)
    local result = 0
    local bitValue = 1
    while valueA > 0 or valueB > 0 do
        local bitA = valueA % 2
        local bitB = valueB % 2
        if bitA == 1 and bitB == 1 then
            result = result + bitValue
        end
        valueA = (valueA - bitA) / 2
        valueB = (valueB - bitB) / 2
        bitValue = bitValue * 2
    end
    return result
end

function BitOr(valueA, valueB)
    local result = 0
    local bitValue = 1
    while valueA > 0 or valueB > 0 do
        local bitA = valueA % 2
        local bitB = valueB % 2
        if bitA == 1 or bitB == 1 then
            result = result + bitValue
        end
        valueA = (valueA - bitA) / 2
        valueB = (valueB - bitB) / 2
        bitValue = bitValue * 2
    end
    return result
end

EVENT_MANAGER =
{
    RegisterForEvent = function() end,
    UnregisterForEvent = function() end,
}

dofile("c:/Users/dack_janiels/Desktop/ESO_WORKSPACE/EsoDoom/Emu/Bit.lua")
dofile("c:/Users/dack_janiels/Desktop/ESO_WORKSPACE/EsoDoom/Host/Input.lua")

local function Fail(messageText)
    error(messageText)
end

EsoDoom.screenControl = {}
EsoDoom.ResetMouseState()

mouseOverDoomScreen = false
nextMouseDeltaX = 12
nextMouseDeltaY = -7
if EsoDoom.ConsumeMouseDeltaX() ~= 0 or EsoDoom.ConsumeMouseDeltaY() ~= 0 then
    Fail("Mouse deltas were sent to Doom while the cursor was outside the Doom screen")
end

mouseOverDoomScreen = true
nextMouseDeltaX = 12.8
nextMouseDeltaY = -7.2
local consumedDeltaX = EsoDoom.ConsumeMouseDeltaX()
local consumedDeltaY = EsoDoom.ConsumeMouseDeltaY()
if consumedDeltaX ~= 12 or consumedDeltaY ~= -7 then
    Fail("Mouse deltas over the Doom screen were " .. tostring(consumedDeltaX) .. ", " .. tostring(consumedDeltaY))
end
if mouseDeltaReadCount ~= 2 then
    Fail("GetUIMouseDeltas was read " .. tostring(mouseDeltaReadCount) .. " times for two Doom mouse polls")
end

EsoDoom.OnDoomMouseDown(nil, MOUSE_BUTTON_INDEX_LEFT)
if EsoDoom.GetMouseButtons() ~= 1 then
    Fail("Left click over the Doom screen did not set the fire button")
end
EsoDoom.OnDoomMouseUp(nil, MOUSE_BUTTON_INDEX_LEFT)
if EsoDoom.GetMouseButtons() ~= 0 then
    Fail("Left click release did not clear the fire button")
end

mouseOverDoomScreen = false
EsoDoom.OnDoomMouseDown(nil, MOUSE_BUTTON_INDEX_LEFT)
if EsoDoom.GetMouseButtons() ~= 0 then
    Fail("Left click outside the Doom screen was sent to Doom")
end

mouseOverDoomScreen = true
EsoDoom.OnDoomMouseDown(nil, MOUSE_BUTTON_INDEX_RIGHT)
mouseOverDoomScreen = false
EsoDoom.OnDoomMouseUp(nil, MOUSE_BUTTON_INDEX_RIGHT)
if EsoDoom.GetMouseButtons() ~= 0 then
    Fail("Mouse button stayed held after the cursor left the Doom screen")
end

print("ESOLua EsoDoom mouse test passed")
