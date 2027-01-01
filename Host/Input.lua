EsoDoom = EsoDoom or {}

EsoDoom.KEY_IDENTIFIER_BY_KEYCODE =
{
    [KEY_W] = 0,
    [KEY_A] = 1,
    [KEY_S] = 2,
    [KEY_D] = 3,
    [KEY_R] = 4,
    [KEY_F] = 5,
    [KEY_CTRL] = 6,
    [KEY_SHIFT] = 7,
    [KEY_SPACEBAR] = 8,
    [KEY_ALT] = 9,
    [KEY_ENTER] = 10,
    [KEY_ESCAPE] = 11,
    [KEY_UPARROW] = 12,
    [KEY_LEFTARROW] = 13,
    [KEY_DOWNARROW] = 14,
    [KEY_RIGHTARROW] = 15,
    [KEY_Y] = 16,
    [KEY_N] = 17,
    [KEY_OEM_COMMA] = 18,
    [KEY_OEM_PERIOD] = 19,
    [KEY_0] = 20,
    [KEY_1] = 21,
    [KEY_2] = 22,
    [KEY_3] = 23,
    [KEY_4] = 24,
    [KEY_5] = 25,
    [KEY_6] = 26,
    [KEY_7] = 27,
    [KEY_8] = 28,
    [KEY_9] = 29,
}

function EsoDoom.ResetKeyState()
    EsoDoom.pressedKeys = {}
    EsoDoom.stickyKeys = {}
end

function EsoDoom.ResetMouseState()
    EsoDoom.mouseDeltaX = 0
    EsoDoom.mouseDeltaY = 0
    EsoDoom.mouseButtons = 0
    EsoDoom.mouseDeltasReadyToSample = true
end

function EsoDoom.IsMouseOverDoomScreen()
    local screenControl = EsoDoom.screenControl
    if screenControl == nil then
        return false
    end
    return MouseIsOver(screenControl)
end

function EsoDoom.ConvertMouseDeltaToInteger(mouseDelta)
    if mouseDelta >= 0 then
        return math.floor(mouseDelta)
    end
    return math.ceil(mouseDelta)
end

function EsoDoom.SampleMouseDeltas()
    if not EsoDoom.mouseDeltasReadyToSample then
        return
    end
    local mouseDeltaX, mouseDeltaY = GetUIMouseDeltas()
    if EsoDoom.IsMouseOverDoomScreen() then
        EsoDoom.mouseDeltaX = EsoDoom.mouseDeltaX + mouseDeltaX
        EsoDoom.mouseDeltaY = EsoDoom.mouseDeltaY + mouseDeltaY
    end
    EsoDoom.mouseDeltasReadyToSample = false
end

function EsoDoom.ConsumeMouseDeltaX()
    EsoDoom.SampleMouseDeltas()
    local mouseDeltaX = EsoDoom.ConvertMouseDeltaToInteger(EsoDoom.mouseDeltaX)
    EsoDoom.mouseDeltaX = 0
    return mouseDeltaX
end

function EsoDoom.ConsumeMouseDeltaY()
    EsoDoom.SampleMouseDeltas()
    local mouseDeltaY = EsoDoom.ConvertMouseDeltaToInteger(EsoDoom.mouseDeltaY)
    EsoDoom.mouseDeltaY = 0
    EsoDoom.mouseDeltasReadyToSample = true
    return mouseDeltaY
end

function EsoDoom.GetMouseButtons()
    return EsoDoom.mouseButtons or 0
end

function EsoDoom.OnDoomMouseDown(_, button)
    if not EsoDoom.IsMouseOverDoomScreen() then
        return
    end
    if button == MOUSE_BUTTON_INDEX_LEFT then
        EsoDoom.mouseButtons = EsoDoom.BitOr(EsoDoom.mouseButtons or 0, 1)
    elseif button == MOUSE_BUTTON_INDEX_RIGHT then
        EsoDoom.mouseButtons = EsoDoom.BitOr(EsoDoom.mouseButtons or 0, 2)
    elseif button == MOUSE_BUTTON_INDEX_MIDDLE then
        EsoDoom.mouseButtons = EsoDoom.BitOr(EsoDoom.mouseButtons or 0, 4)
    end
end

function EsoDoom.OnDoomMouseUp(_, button)
    if button == MOUSE_BUTTON_INDEX_LEFT then
        EsoDoom.mouseButtons = EsoDoom.BitAnd(EsoDoom.mouseButtons or 0, 6)
    elseif button == MOUSE_BUTTON_INDEX_RIGHT then
        EsoDoom.mouseButtons = EsoDoom.BitAnd(EsoDoom.mouseButtons or 0, 5)
    elseif button == MOUSE_BUTTON_INDEX_MIDDLE then
        EsoDoom.mouseButtons = EsoDoom.BitAnd(EsoDoom.mouseButtons or 0, 3)
    end
end

function EsoDoom.StartMouseCapture()
    EsoDoom.ResetMouseState()
    EVENT_MANAGER:RegisterForEvent(EsoDoom.name, EVENT_GLOBAL_MOUSE_DOWN, EsoDoom.OnDoomMouseDown)
    EVENT_MANAGER:RegisterForEvent(EsoDoom.name, EVENT_GLOBAL_MOUSE_UP, EsoDoom.OnDoomMouseUp)
end

function EsoDoom.StopMouseCapture()
    EVENT_MANAGER:UnregisterForEvent(EsoDoom.name, EVENT_GLOBAL_MOUSE_DOWN)
    EVENT_MANAGER:UnregisterForEvent(EsoDoom.name, EVENT_GLOBAL_MOUSE_UP)
    EsoDoom.ResetMouseState()
end

function EsoDoom.OnDoomKeyDown(keyCode)
    local keyIdentifier = EsoDoom.KEY_IDENTIFIER_BY_KEYCODE[keyCode]
    if keyIdentifier ~= nil then
        EsoDoom.pressedKeys[keyIdentifier] = true
        EsoDoom.stickyKeys[keyIdentifier] = true
        return true
    end
    return false
end

function EsoDoom.OnDoomKeyUp(keyCode)
    local keyIdentifier = EsoDoom.KEY_IDENTIFIER_BY_KEYCODE[keyCode]
    if keyIdentifier ~= nil then
        EsoDoom.pressedKeys[keyIdentifier] = false
        return true
    end
    return false
end

function EsoDoom.ConsumeKeyPressed(keyIdentifier)
    if EsoDoom.pressedKeys[keyIdentifier] or EsoDoom.stickyKeys[keyIdentifier] then
        EsoDoom.stickyKeys[keyIdentifier] = false
        return 1
    end
    return 0
end
