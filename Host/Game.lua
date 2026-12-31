EsoDoom = EsoDoom or {}

function EsoDoom.CreateGameState()
    local gameState =
    {
        cpu = nil,
        isRunning = false,
        isLoading = false,
        frameCount = 0,
        frameStartMilliseconds = 0,
        lastStatsMilliseconds = 0,
        lastGarbageCollectMilliseconds = 0,
        framebuffer = EsoDoom.framebuffer,
        loadFunctions = nil,
        initFunction = nil,
        useAot = false,
    }

    function gameState:CollectGarbageIfDue()
        local currentMilliseconds = GetGameTimeMilliseconds()
        if currentMilliseconds - self.lastGarbageCollectMilliseconds >= EsoDoom.GARBAGE_COLLECT_INTERVAL_MILLISECONDS then
            EsoDoom.CollectGarbage()
            self.lastGarbageCollectMilliseconds = currentMilliseconds
        end
    end

    function gameState:UpdateFrameStats()
        self.frameCount = self.frameCount + 1
        local currentMilliseconds = GetGameTimeMilliseconds()
        if currentMilliseconds - self.lastStatsMilliseconds >= 10000 then
            local elapsedSeconds = (currentMilliseconds - self.frameStartMilliseconds) / 1000
            local averageFps = 0
            if elapsedSeconds > 0 then
                averageFps = self.frameCount / elapsedSeconds
            end
            EsoDoom.CollectGarbage()
            EsoDoom.Print(string.format(
                "frames=%d elapsed=%.2fs averageFps=%.3f luaHeapMb=%.1f",
                self.frameCount,
                elapsedSeconds,
                averageFps,
                collectgarbage("count") / 1024
            ))
            self.lastStatsMilliseconds = currentMilliseconds
            self.lastGarbageCollectMilliseconds = currentMilliseconds
        end
    end

    function gameState:FinishLoading()
        if not self.isRunning then
            return
        end
        if self.useAot and EsoDoom.StartAot then
            EsoDoom.Print(GetString(SI_ESODOOM_LOAD_AOT))
            EsoDoom.SetStatusText(GetString(SI_ESODOOM_LOAD_AOT))
            EsoDoom.StartAot(self.cpu, self)
        else
            EsoDoom.Print(GetString(SI_ESODOOM_LOAD_INTERPRETER))
            EsoDoom.SetStatusText(GetString(SI_ESODOOM_LOAD_INTERPRETER))
        end
        self.isLoading = false
        EsoDoom.Print(GetString(SI_ESODOOM_LOAD_RUNNING))
        EsoDoom.SetStatusText("")
        zo_callLater(function()
            if self.isRunning and self.cpu then
                self.frameStartMilliseconds = GetGameTimeMilliseconds()
                self.cpu:Run()
            end
        end, EsoDoom.LOAD_STEP_DELAY_MILLISECONDS)
    end

    function gameState:LoadChunkChain(chunkIndex)
        if not self.isRunning then
            return
        end
        if chunkIndex > #self.loadFunctions then
            self:FinishLoading()
            return
        end
        local loadMessage = zo_strformat(GetString(SI_ESODOOM_LOAD_CHUNK), chunkIndex, #self.loadFunctions)
        EsoDoom.Print(loadMessage)
        EsoDoom.SetStatusText(loadMessage)
        local chunkStartMilliseconds = GetGameTimeMilliseconds()
        self.loadFunctions[chunkIndex](self.cpu)
        local chunkElapsedMilliseconds = GetGameTimeMilliseconds() - chunkStartMilliseconds
        EsoDoom.Print(zo_strformat(GetString(SI_ESODOOM_LOAD_CHUNK_DONE), chunkIndex, chunkElapsedMilliseconds))
        zo_callLater(function()
            self:LoadChunkChain(chunkIndex + 1)
        end, EsoDoom.LOAD_STEP_DELAY_MILLISECONDS)
    end

    function gameState:BeginCpuInit()
        if not self.isRunning then
            return
        end
        EsoDoom.Print(GetString(SI_ESODOOM_LOAD_CPU))
        EsoDoom.SetStatusText(GetString(SI_ESODOOM_LOAD_CPU))
        local cpuStartMilliseconds = GetGameTimeMilliseconds()
        self.cpu:InitCPU(self.initFunction, EsoDoom.HandleEcall(self))
        EsoDoom.Print(zo_strformat(GetString(SI_ESODOOM_LOAD_CPU_DONE), GetGameTimeMilliseconds() - cpuStartMilliseconds))
        zo_callLater(function()
            self:LoadChunkChain(1)
        end, EsoDoom.LOAD_STEP_DELAY_MILLISECONDS)
    end

    function gameState:BeginRenderer()
        if not self.isRunning then
            return
        end
        EsoDoom.Print(GetString(SI_ESODOOM_LOAD_RENDERER))
        EsoDoom.BeginCreateRenderer(function(rendererName)
            if not self.isRunning then
                return
            end
            EsoDoom.Print(zo_strformat(GetString(SI_ESODOOM_LOAD_RENDERER_READY), tostring(rendererName)))
            EsoDoom.Print(GetString(SI_ESODOOM_LOAD_BLIT_SKIPPED))
            EsoDoom.SetStatusText(GetString(SI_ESODOOM_LOAD_BLIT_SKIPPED))
            self.framebuffer = EsoDoom.framebuffer
            zo_callLater(function()
                self:BeginCpuInit()
            end, EsoDoom.LOAD_STEP_DELAY_MILLISECONDS)
        end)
    end

    function gameState:Start(initFunction, loadFunctions, useAot)
        if self.isRunning then
            EsoDoom.Print("Already running.")
            return
        end
        EsoDoom.ResetKeyState()
        EsoDoom.StartMouseCapture()
        EsoDoom.ShowWindow()
        EsoDoom.Print(GetString(SI_ESODOOM_LOAD_START))
        self.framebuffer = EsoDoom.framebuffer

        local cpu = RVEMU_GetCore()
        self.cpu = cpu
        self.isRunning = true
        self.isLoading = true
        self.frameCount = 0
        self.frameStartMilliseconds = GetGameTimeMilliseconds()
        self.lastStatsMilliseconds = self.frameStartMilliseconds
        self.lastGarbageCollectMilliseconds = self.frameStartMilliseconds
        self.loadFunctions = loadFunctions
        self.initFunction = initFunction
        self.useAot = useAot and true or false
        self.framebuffer = EsoDoom.framebuffer

        zo_callLater(function()
            self:BeginRenderer()
        end, EsoDoom.LOAD_STEP_DELAY_MILLISECONDS)
    end

    function gameState:Stop()
        if not self.isRunning then
            EsoDoom.Print("Not running.")
            return
        end
        self.isRunning = false
        self.isLoading = false
        if self.cpu then
            self.cpu:Stop()
        end
        EsoDoom.HideWindow()
        EsoDoom.StopMouseCapture()
        EsoDoom.keyboardProbeActive = false
        EsoDoom.Print(GetString(SI_ESODOOM_LOAD_STOPPED))
    end

    return gameState
end
