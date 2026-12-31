EsoDoom = EsoDoom or {}

local function FillTestFramebuffer()
    for pixelY = 0, EsoDoom.SCREEN_HEIGHT - 1 do
        for pixelX = 0, EsoDoom.SCREEN_WIDTH - 1 do
            EsoDoom.framebuffer[pixelY * EsoDoom.SCREEN_WIDTH + pixelX] = (pixelX + pixelY) % 256
        end
    end
end

local function MeasureMilliseconds(callback)
    local startMilliseconds = GetGameTimeMilliseconds()
    callback()
    return GetGameTimeMilliseconds() - startMilliseconds
end

function EsoDoom.RunRendererBench(rendererName)
    EsoDoom.ShowWindow()
    if rendererName == "texture" or rendererName == "composite" then
        EsoDoom.Print("Texture and composite backends create 64000 surfaces and stall the client. Using canvas.")
        rendererName = "canvas"
    end
    if EsoDoom.rendererName ~= nil and EsoDoom.rendererName ~= rendererName then
        EsoDoom.Print("Renderer already created as " .. EsoDoom.rendererName .. ". Reload UI to bench a different backend.")
        rendererName = EsoDoom.rendererName
    end

    local createMilliseconds = MeasureMilliseconds(function()
        EsoDoom.CreateRenderer(rendererName)
    end)

    FillTestFramebuffer()
    local fullBlitMilliseconds = MeasureMilliseconds(function()
        EsoDoom.RenderFramebuffer(true)
    end)

    EsoDoom.framebuffer[0] = (EsoDoom.framebuffer[0] + 1) % 256
    local dirtyBlitMilliseconds = MeasureMilliseconds(function()
        EsoDoom.RenderFramebuffer(false)
    end)

    EsoDoom.Print(string.format(
        "bench renderer=%s createMs=%d fullBlitMs=%d dirtyBlitMs=%d frameDeltaMs=%d",
        tostring(EsoDoom.rendererName),
        createMilliseconds,
        fullBlitMilliseconds,
        dirtyBlitMilliseconds,
        GetFrameDeltaTimeMilliseconds()
    ))
end

function EsoDoom.RunCpuBudgetProbe()
    local sliceMilliseconds = 8
    local workCounter = 0
    local startMilliseconds = GetGameTimeMilliseconds()
    while GetGameTimeMilliseconds() - startMilliseconds < sliceMilliseconds do
        workCounter = workCounter + 1
        workCounter = workCounter + math.sqrt(workCounter + 1)
    end
    EsoDoom.Print(string.format(
        "cpu probe sliceMs=%d iterations=%d frameDeltaMs=%d framerate=%.1f",
        sliceMilliseconds,
        workCounter,
        GetFrameDeltaTimeMilliseconds(),
        GetFramerate()
    ))
end

function EsoDoom.RunKeyboardProbe()
    EsoDoom.ShowWindow()
    EsoDoom.SetStatusText("Keyboard probe: press WASD, arrows, Ctrl, Space, Esc. Last key appears here.")
    EsoDoom.Print("Keyboard probe: click the window, then press keys. IsGameCameraUIModeActive=" .. tostring(IsGameCameraUIModeActive()))
end
