-- ESOLua harness for EsoDoom load/start. Run with:
-- lua.exe -s <EsoUI> tools/esolua_start_test.lua

local addonRoot = "c:/Users/dack_janiels/Desktop/ESO_WORKSPACE/EsoDoom"
local capturedMessages = {}
local slowUpdateMilliseconds = 250
local maxFrames = 80000
local updates = {}
local eventHandlers = {}

local function CaptureMessage(...)
    local parts = {}
    for argumentIndex = 1, select("#", ...) do
        parts[#parts + 1] = tostring(select(argumentIndex, ...))
    end
    local messageText = table.concat(parts, " ")
    capturedMessages[#capturedMessages + 1] = messageText
    print(messageText)
end

d = CaptureMessage
CHAT_ROUTER =
{
    AddSystemMessage = function(_, messageText)
        CaptureMessage(messageText)
    end,
}

if LocaleAwareToLower == nil then
    LocaleAwareToLower = string.lowerbybyte
end
if LocaleAwareToUpper == nil then
    LocaleAwareToUpper = string.upperbybyte
end
string.lower = LocaleAwareToLower
string.upper = LocaleAwareToUpper

if table.create == nil then
    function table.create(arraySizeHint, nodeSizeHint)
        return {}
    end
end

EsoStrings = EsoStrings or {}
local nextCustomStringId = 20000
function ZO_CreateStringId(stringId, stringToAdd)
    _G[stringId] = nextCustomStringId
    EsoStrings[nextCustomStringId] = stringToAdd
    nextCustomStringId = nextCustomStringId + 1
end

function GetString(stringId)
    if type(stringId) == "number" then
        return EsoStrings[stringId] or ""
    end
    return ""
end

function LocalizeString(formatString, ...)
    local localizedString = formatString or ""
    for argumentIndex = 1, select("#", ...) do
        local replacementText = tostring(select(argumentIndex, ...))
        replacementText = string.gsub(replacementText, "%%", "%%%%")
        localizedString = string.gsub(localizedString, "<<" .. argumentIndex .. ">>", replacementText)
    end
    return localizedString
end

CT_CONTROL = 0
CT_LABEL = 1
CT_TEXTURE = 3
CT_BACKDROP = 14
CT_TEXTURECOMPOSITE = 19
CT_CANVAS = 22
TOP = 1
TOPLEFT = 3
BOTTOM = 4
CENTER = 128
TEXT_ALIGN_CENTER = 1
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
EVENT_GLOBAL_MOUSE_DOWN = 65548
EVENT_GLOBAL_MOUSE_UP = 65549
SLASH_COMMANDS = {}

function GetUIMousePosition()
    return 0, 0
end

function GetUIMouseDeltas()
    return 0, 0
end

function MouseIsOver()
    return false
end

if GetDisplayName == nil then
    function GetDisplayName()
        return "@EsoDoomTest"
    end
end

local function CreateMockControl(controlName)
    local mockControl =
    {
        name = controlName,
        hidden = true,
    }

    function mockControl:SetAnchorFill() end
    function mockControl:SetCenterColor() end
    function mockControl:SetEdgeColor() end
    function mockControl:SetEdgeTexture() end
    function mockControl:SetFont() end
    function mockControl:SetColor() end
    function mockControl:SetHorizontalAlignment() end
    function mockControl:SetAnchor() end
    function mockControl:ClearAnchors() end
    function mockControl:SetDimensions() end
    function mockControl:SetText() end
    function mockControl:SetHidden(hidden)
        self.hidden = hidden
    end
    function mockControl:IsControlHidden()
        return self.hidden
    end
    function mockControl:SetMouseEnabled() end
    function mockControl:SetMovable() end
    function mockControl:SetClampedToScreen() end
    function mockControl:SetHandler() end
    function mockControl:SetTexture() end
    function mockControl:SetPixelRoundingEnabled() end
    function mockControl:SetCanvasSize() end
    function mockControl:Clear() end
    function mockControl:SetFillColor() end
    function mockControl:FillRect() end
    function mockControl:AddSurface()
        return 1
    end

    return mockControl
end

EsoDoomWindow = CreateMockControl("EsoDoomWindow")

WINDOW_MANAGER =
{
    CreateControl = function(_, controlName, parentControl, controlType)
        return CreateMockControl(controlName)
    end,
}

TOPLEVEL_LOCKS_UI_MODE = true
SCENE_MANAGER =
{
    RegisterTopLevel = function() end,
    ShowTopLevel = function(_, topLevel)
        topLevel:SetHidden(false)
    end,
    HideTopLevel = function(_, topLevel)
        topLevel:SetHidden(true)
    end,
}

local originalRegisterForEvent = EVENT_MANAGER.RegisterForEvent
function EVENT_MANAGER:RegisterForEvent(namespace, event, callback)
    eventHandlers[namespace] = eventHandlers[namespace] or {}
    eventHandlers[namespace][event] = callback
    return originalRegisterForEvent(self, namespace, event, callback)
end

function EVENT_MANAGER:RegisterForUpdate(namespace, interval, callback, doOnce)
    updates[namespace] =
    {
        interval = interval,
        callback = callback,
        doOnce = doOnce and true or false,
        updateTime = GetGameTimeMilliseconds() + interval,
    }
    return true
end

function EVENT_MANAGER:UnregisterForUpdate(namespace)
    updates[namespace] = nil
    return true
end

local function LoadLuaFile(filePath)
    local loadFunction, loadError = loadfile(filePath)
    if loadFunction == nil then
        error(loadError)
    end
    loadFunction()
end

local function LoadAddonManifest(manifestPath)
    local manifestFile = io.open(manifestPath, "r")
    if manifestFile == nil then
        error("Could not open manifest " .. manifestPath)
    end

    local loadedFileCount = 0
    for manifestLine in manifestFile:lines() do
        manifestLine = string.gsub(manifestLine, "\r", "")
        if manifestLine ~= "" and string.sub(manifestLine, 1, 1) ~= "#" and string.sub(manifestLine, 1, 1) ~= ";" then
            if string.sub(manifestLine, -4) == ".lua" then
                local relativePath = string.gsub(manifestLine, "%$%(language%)", "en")
                local filePath = addonRoot .. "/" .. relativePath
                local fileHandle = io.open(filePath, "r")
                if fileHandle ~= nil then
                    fileHandle:close()
                    LoadLuaFile(filePath)
                    loadedFileCount = loadedFileCount + 1
                    if loadedFileCount % 20 == 0 then
                        print("Loaded " .. loadedFileCount .. " addon files, last=" .. relativePath)
                    end
                end
            end
        end
    end
    manifestFile:close()
    print("Loaded " .. loadedFileCount .. " addon Lua files")
end

local function MessageContains(fragment)
    for messageIndex = 1, #capturedMessages do
        if string.find(capturedMessages[messageIndex], fragment, 1, true) then
            return true
        end
    end
    return false
end

local function PumpFrames()
    local frameIndex = 0
    local slowestUpdateMilliseconds = 0
    local slowestUpdateName = ""

    while frameIndex < maxFrames do
        frameIndex = frameIndex + 1
        local currentMilliseconds = GetGameTimeMilliseconds()
        local dueNames = {}
        local nextUpdateTime = nil

        for updateName, updateEntry in pairs(updates) do
            if updateEntry.updateTime <= currentMilliseconds then
                dueNames[#dueNames + 1] = updateName
            elseif nextUpdateTime == nil or updateEntry.updateTime < nextUpdateTime then
                nextUpdateTime = updateEntry.updateTime
            end
        end

        if #dueNames == 0 then
            if nextUpdateTime == nil then
                return frameIndex, slowestUpdateMilliseconds, slowestUpdateName
            end
            local sleepMilliseconds = nextUpdateTime - currentMilliseconds
            if sleepMilliseconds < 1 then
                sleepMilliseconds = 1
            end
            eso.Sleep(sleepMilliseconds)
        else
            for dueIndex = 1, #dueNames do
                local updateName = dueNames[dueIndex]
                local updateEntry = updates[updateName]
                if updateEntry ~= nil then
                    local updateStartMilliseconds = GetGameTimeMilliseconds()
                    updateEntry.callback()
                    local updateElapsedMilliseconds = GetGameTimeMilliseconds() - updateStartMilliseconds
                    if updateElapsedMilliseconds > slowestUpdateMilliseconds then
                        slowestUpdateMilliseconds = updateElapsedMilliseconds
                        slowestUpdateName = updateName
                    end
                    if updateElapsedMilliseconds >= slowUpdateMilliseconds then
                        print("SLOW UPDATE " .. updateName .. " took " .. updateElapsedMilliseconds .. " ms")
                    end
                    if updateEntry.doOnce then
                        updates[updateName] = nil
                    else
                        updateEntry.updateTime = GetGameTimeMilliseconds() + updateEntry.interval
                    end
                end
            end
        end

        if MessageContains("Doom is running.") then
            if EsoDoom.gameState ~= nil and EsoDoom.gameState.frameCount >= 20 then
                return frameIndex, slowestUpdateMilliseconds, slowestUpdateName
            end
        end

        if frameIndex % 500 == 0 then
            local gameState = EsoDoom.gameState
            local programCounter = "nil"
            if gameState ~= nil and gameState.cpu ~= nil and gameState.cpu.registers ~= nil then
                programCounter = string.format("0x%x", gameState.cpu.registers[33] or 0)
            end
            print(string.format(
                "PUMP frame=%d running=%s loading=%s frameCount=%s pc=%s updatesPending=%s",
                frameIndex,
                tostring(gameState and gameState.isRunning),
                tostring(gameState and gameState.isLoading),
                tostring(gameState and gameState.frameCount),
                programCounter,
                tostring((function()
                    local updateCount = 0
                    for updateName in pairs(updates) do
                        updateCount = updateCount + 1
                    end
                    return updateCount
                end)())
            ))
        end
    end

    local gameState = EsoDoom.gameState
    error(string.format(
        "Timed out after %d frames running=%s loading=%s frameCount=%s",
        maxFrames,
        tostring(gameState and gameState.isRunning),
        tostring(gameState and gameState.isLoading),
        tostring(gameState and gameState.frameCount)
    ))
end

print("ESOLua EsoDoom start test")
local loadStartMilliseconds = GetGameTimeMilliseconds()
LoadAddonManifest(addonRoot .. "/EsoDoom.addon")
print("Addon files loaded in " .. (GetGameTimeMilliseconds() - loadStartMilliseconds) .. " ms")

local addOnLoadedHandler = eventHandlers["EsoDoom"] and eventHandlers["EsoDoom"][EVENT_ADD_ON_LOADED]
if addOnLoadedHandler == nil then
    error("EsoDoom did not register EVENT_ADD_ON_LOADED")
end
addOnLoadedHandler(EVENT_ADD_ON_LOADED, "EsoDoom")

if SLASH_COMMANDS["/esodoom"] == nil then
    error("/esodoom was not registered")
end

EsoDoom.LOAD_STEP_DELAY_MILLISECONDS = 0
SLASH_COMMANDS["/esodoom"]("start")

local framesUsed, slowestUpdateMilliseconds, slowestUpdateName = PumpFrames()
print("Frames pumped: " .. framesUsed)
print("Slowest update: " .. slowestUpdateName .. " " .. slowestUpdateMilliseconds .. " ms")
print("Doom frameCount: " .. tostring(EsoDoom.gameState and EsoDoom.gameState.frameCount))
print(string.format("Lua heap before collect: %.1f MB", collectgarbage("count") / 1024))
collectgarbage("collect")
print(string.format("Lua heap after collect: %.1f MB", collectgarbage("count") / 1024))
local memoryEntryCount = 0
local unalignedMemoryEntryCount = 0
if EsoDoom.gameState ~= nil and EsoDoom.gameState.cpu ~= nil and EsoDoom.gameState.cpu.memory ~= nil then
    for memoryAddress in pairs(EsoDoom.gameState.cpu.memory.mem) do
        memoryEntryCount = memoryEntryCount + 1
        if type(memoryAddress) ~= "number" or memoryAddress % 4 ~= 0 then
            unalignedMemoryEntryCount = unalignedMemoryEntryCount + 1
        end
    end
end
print("Emulator memory entries: " .. memoryEntryCount)
print("Unaligned memory entries: " .. unalignedMemoryEntryCount)
local nonZeroPixelCount = 0
if EsoDoom.framebuffer ~= nil then
    for pixelIndex = 0, EsoDoom.SCREEN_WIDTH * EsoDoom.SCREEN_HEIGHT - 1 do
        if EsoDoom.framebuffer[pixelIndex] ~= 0 then
            nonZeroPixelCount = nonZeroPixelCount + 1
        end
    end
end
print("Non-zero framebuffer pixels: " .. nonZeroPixelCount)
local spanCount = 0
if EsoDoom.framebuffer ~= nil then
    for pixelY = 0, EsoDoom.SCREEN_HEIGHT - 1 do
        local previousPaletteIndex = nil
        for pixelX = 0, EsoDoom.SCREEN_WIDTH - 1 do
            local paletteIndex = EsoDoom.framebuffer[pixelY * EsoDoom.SCREEN_WIDTH + pixelX]
            if paletteIndex ~= previousPaletteIndex then
                spanCount = spanCount + 1
                previousPaletteIndex = paletteIndex
            end
        end
    end
end
print("First frame horizontal spans: " .. spanCount)
print("Last span count: " .. tostring(EsoDoom.lastCanvasDirtySpanCount))
local framebufferHash = 0
if EsoDoom.framebuffer ~= nil then
    for pixelIndex = 0, EsoDoom.SCREEN_WIDTH * EsoDoom.SCREEN_HEIGHT - 1 do
        framebufferHash = (framebufferHash + (EsoDoom.framebuffer[pixelIndex] or 0) * (pixelIndex + 1)) % 1000000007
    end
end
print("Framebuffer hash after 20 frames: " .. framebufferHash)

local requiredFragments =
{
    "Starting Doom load.",
    "Creating renderer.",
    "Renderer ready: canvas",
    "Canvas renderer ready.",
    "Canvas cleared to blue until the first Doom frame.",
    "Doom submitted the first frame.",
    "Drawing the first Doom frame.",
    "Initializing emulator.",
    "Loading memory chunk 1 of 63.",
    "Doom is running.",
}

local missingCount = 0
for fragmentIndex = 1, #requiredFragments do
    local fragment = requiredFragments[fragmentIndex]
    if MessageContains(fragment) then
        print("FOUND: " .. fragment)
    else
        print("MISSING: " .. fragment)
        missingCount = missingCount + 1
    end
end

if missingCount > 0 then
    error("Missing " .. missingCount .. " expected progress messages")
end

print("ESOLua EsoDoom start test passed")
