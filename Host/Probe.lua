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

function EsoDoom.RunRendererBench()
    EsoDoom.ShowWindow()

    local createMilliseconds = MeasureMilliseconds(function()
        EsoDoom.CreateRenderer()
    end)

    FillTestFramebuffer()
    local fullBlitMilliseconds = MeasureMilliseconds(function()
        EsoDoom.RenderFramebuffer(true)
    end)
    local fullDirtySpanCount = EsoDoom.lastCanvasDirtySpanCount or 0

    EsoDoom.framebuffer[0] = (EsoDoom.framebuffer[0] + 1) % 256
    local dirtyBlitMilliseconds = MeasureMilliseconds(function()
        EsoDoom.RenderFramebuffer(false)
    end)
    local dirtySpanCount = EsoDoom.lastCanvasDirtySpanCount or 0

    EsoDoom.Print(string.format(
        "bench renderer=canvas createMs=%d fullBlitMs=%d dirtyBlitMs=%d fullDirtySpans=%d dirtySpans=%d frameDeltaMs=%d",
        createMilliseconds,
        fullBlitMilliseconds,
        dirtyBlitMilliseconds,
        fullDirtySpanCount,
        dirtySpanCount,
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
