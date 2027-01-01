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
            EsoDoom.StepGarbageCollect()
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
            local intervalSeconds = (currentMilliseconds - self.lastStatsMilliseconds) / 1000
            local intervalFrames = self.frameCount - (self.lastStatsFrameCount or 0)
            local intervalFps = 0
            if intervalSeconds > 0 then
                intervalFps = intervalFrames / intervalSeconds
            end
            local countedFrames = math.max(intervalFrames, 1)
            EsoDoom.Print(string.format(
                "frames=%d elapsed=%.2fs averageFps=%.3f intervalFps=%.3f copyMs=%.1f blitMs=%.1f cpuMs=%.1f cpuWorkMs=%.1f cpuWaitMs=%.1f slices=%.1f sleeps=%.1f columns=%.1f spans=%.1f patches=%.1f memcpys=%.1f keys=%.1f lines=%.1f rects=%d luaHeapMb=%.1f",
                self.frameCount,
                elapsedSeconds,
                averageFps,
                intervalFps,
                (self.copyMillisecondsTotal or 0) / countedFrames,
                (self.blitMillisecondsTotal or 0) / countedFrames,
                (self.cpuMillisecondsTotal or 0) / countedFrames,
                (self.cpuWorkMillisecondsTotal or 0) / countedFrames,
                (self.cpuWaitMillisecondsTotal or 0) / countedFrames,
                (self.cpuSliceTotal or 0) / countedFrames,
                (self.sleepSyscallTotal or 0) / countedFrames,
                (self.drawColumnSyscallTotal or 0) / countedFrames,
                (self.drawSpanSyscallTotal or 0) / countedFrames,
                (self.drawPatchSyscallTotal or 0) / countedFrames,
                (self.memcpySyscallTotal or 0) / countedFrames,
                (self.keyPollSyscallTotal or 0) / countedFrames,
                (self.drawLineSyscallTotal or 0) / countedFrames,
                EsoDoom.lastCanvasDirtySpanCount or 0,
                collectgarbage("count") / 1024
            ))
            self.lastStatsFrameCount = self.frameCount
            self.copyMillisecondsTotal = 0
            self.blitMillisecondsTotal = 0
            self.cpuMillisecondsTotal = 0
            self.cpuWorkMillisecondsTotal = 0
            self.cpuWaitMillisecondsTotal = 0
            self.cpuSliceTotal = 0
            self.sleepSyscallTotal = 0
            self.drawColumnSyscallTotal = 0
            self.drawSpanSyscallTotal = 0
            self.drawPatchSyscallTotal = 0
            self.memcpySyscallTotal = 0
            self.keyPollSyscallTotal = 0
            self.drawLineSyscallTotal = 0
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
                RVEMU_Resume(self.cpu)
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
        EsoDoom.BeginCreateRenderer(function()
            if not self.isRunning then
                return
            end
            EsoDoom.Print(zo_strformat(GetString(SI_ESODOOM_LOAD_RENDERER_READY), "canvas"))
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
        self.lastStatsFrameCount = 0
        self.frameStartMilliseconds = GetGameTimeMilliseconds()
        self.lastStatsMilliseconds = self.frameStartMilliseconds
        self.lastGarbageCollectMilliseconds = self.frameStartMilliseconds
        self.lastCpuResumeMilliseconds = self.frameStartMilliseconds
        self.copyMillisecondsTotal = 0
        self.blitMillisecondsTotal = 0
        self.cpuMillisecondsTotal = 0
        self.cpuWorkMillisecondsTotal = 0
        self.cpuWaitMillisecondsTotal = 0
        self.cpuSliceTotal = 0
        self.sleepSyscallTotal = 0
        self.sleepSyscallCount = 0
        self.drawColumnSyscallTotal = 0
        self.drawSpanSyscallTotal = 0
        self.drawPatchSyscallTotal = 0
        self.memcpySyscallTotal = 0
        self.keyPollSyscallTotal = 0
        self.drawLineSyscallTotal = 0
        self.drawColumnSyscallCount = 0
        self.drawSpanSyscallCount = 0
        self.drawPatchSyscallCount = 0
        self.memcpySyscallCount = 0
        self.keyPollSyscallCount = 0
        self.drawLineSyscallCount = 0
        EsoDoom.cpuSliceCount = 0
        EsoDoom.ResetCpuTiming()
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
        EsoDoom.CollectGarbage()
        EsoDoom.Print(GetString(SI_ESODOOM_LOAD_STOPPED))
    end

    return gameState
end
