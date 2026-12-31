EsoDoom = EsoDoom or {}

EsoDoom.name = "EsoDoom"
EsoDoom.CPU_SLICE_SECONDS = 0.008
EsoDoom.LOAD_STEP_DELAY_MILLISECONDS = 20
EsoDoom.MEMORY_NODE_HINT = 100000
EsoDoom.AOT_BLOCKS_PER_SLICE = 2000
EsoDoom.INTERPRETER_STEPS_PER_SLICE = 4000
EsoDoom.CANVAS_ROWS_PER_CREATE_SLICE = 10
EsoDoom.BLIT_SLICE_BUDGET_MILLISECONDS = 8
EsoDoom.BLIT_SLICE_DELAY_MILLISECONDS = 0
EsoDoom.BLIT_ROWS_PER_SLICE = 4
EsoDoom.COPY_SLICE_BUDGET_MILLISECONDS = 4
EsoDoom.PROGRESS_ROW_INTERVAL = 10
EsoDoom.GARBAGE_COLLECT_INTERVAL_MILLISECONDS = 1000
EsoDoom.gameState = nil

function EsoDoom.CollectGarbage()
    collectgarbage("collect")
    collectgarbage("collect")
end

function EsoDoom.Print(message)
    CHAT_ROUTER:AddSystemMessage(tostring(message))
end

local function PrintHelp()
    EsoDoom.Print(GetString(SI_ESODOOM_HELP))
end

local function StartProgram(initFunction, loadFunctions, useAot)
    if EsoDoom.gameState == nil then
        EsoDoom.gameState = EsoDoom.CreateGameState()
    end
    EsoDoom.gameState:Start(initFunction, loadFunctions, useAot)
end

function EsoDoom.StartTestPattern()
    StartProgram(EsoDoom.InitTestPattern, {}, false)
end

function EsoDoom.StartDoom()
    if EsoDoom.InitDoom == nil or EsoDoom.DoomLoadFuncs == nil then
        EsoDoom.Print(GetString(SI_ESODOOM_DOOM_NOT_BUILT))
        return
    end
    local useAot = EsoDoom.DoomAotChunk ~= nil
    StartProgram(EsoDoom.InitDoom, EsoDoom.DoomLoadFuncs, useAot)
end

function EsoDoom.StartDoomInterpreter()
    if EsoDoom.InitDoom == nil or EsoDoom.DoomLoadFuncs == nil then
        EsoDoom.Print(GetString(SI_ESODOOM_DOOM_NOT_BUILT))
        return
    end
    StartProgram(EsoDoom.InitDoom, EsoDoom.DoomLoadFuncs, false)
end

function EsoDoom.Stop()
    if EsoDoom.gameState then
        EsoDoom.gameState:Stop()
    else
        EsoDoom.HideWindow()
    end
end

local function OnSlashCommand(argumentText)
    local commandText = string.lower(argumentText or "")
    commandText = string.gsub(commandText, "^%s+", "")
    commandText = string.gsub(commandText, "%s+$", "")

    if commandText == "" or commandText == "help" then
        PrintHelp()
    elseif commandText == "bench" or commandText == "bench canvas" then
        EsoDoom.RunRendererBench("canvas")
    elseif commandText == "bench texture" then
        EsoDoom.RunRendererBench("texture")
    elseif commandText == "bench composite" then
        EsoDoom.RunRendererBench("composite")
    elseif commandText == "cpu" then
        EsoDoom.RunCpuBudgetProbe()
    elseif commandText == "keys" then
        EsoDoom.keyboardProbeActive = true
        EsoDoom.RunKeyboardProbe()
    elseif commandText == "test" then
        EsoDoom.StartTestPattern()
    elseif commandText == "start" then
        EsoDoom.StartDoom()
    elseif commandText == "start interpreter" then
        EsoDoom.StartDoomInterpreter()
    elseif commandText == "stop" then
        EsoDoom.Stop()
    else
        PrintHelp()
    end
end

local function OnAddOnLoaded(_, addonName)
    if addonName ~= EsoDoom.name then
        return
    end
    EVENT_MANAGER:UnregisterForEvent(EsoDoom.name, EVENT_ADD_ON_LOADED)
    EsoDoom.ResetKeyState()
    EsoDoom.ResetMouseState()
    EsoDoom.InitializeSavedVars()
    SLASH_COMMANDS["/esodoom"] = OnSlashCommand
    EsoDoom.Print(GetString(SI_ESODOOM_LOADED))
end

EVENT_MANAGER:RegisterForEvent(EsoDoom.name, EVENT_ADD_ON_LOADED, OnAddOnLoaded)
