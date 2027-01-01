EsoDoom = EsoDoom or {}

function EsoDoom.DrawGuestScreenLine(cpu, gameState, startX, startY, endX, endY, paletteIndex)
    if startX == nil or startY == nil or endX == nil or endY == nil or paletteIndex == nil then
        return
    end
    startX = math.floor(startX)
    startY = math.floor(startY)
    endX = math.floor(endX)
    endY = math.floor(endY)
    paletteIndex = math.floor(paletteIndex)
    local deltaX = endX - startX
    local deltaY = endY - startY
    local stepX = 1
    local stepY = 1
    if deltaX < 0 then
        stepX = -1
        deltaX = -deltaX
    end
    if deltaY < 0 then
        stepY = -1
        deltaY = -deltaY
    end
    local doubleDeltaX = 2 * deltaX
    local doubleDeltaY = 2 * deltaY
    local pixelX = startX
    local pixelY = startY
    local framebuffer = gameState.framebuffer
    local remainingSteps = 640

    local function WriteLinePixel(linePixelX, linePixelY)
        if linePixelX >= 0 and linePixelY >= 0 and linePixelX < 320 and linePixelY < 200 then
            framebuffer[linePixelX + linePixelY * 320] = paletteIndex
        end
    end

    if doubleDeltaX > doubleDeltaY then
        local errorTerm = doubleDeltaY - deltaX
        while remainingSteps > 0 do
            WriteLinePixel(pixelX, pixelY)
            if pixelX == endX then
                return
            end
            if errorTerm >= 0 then
                pixelY = pixelY + stepY
                errorTerm = errorTerm - doubleDeltaX
            end
            pixelX = pixelX + stepX
            errorTerm = errorTerm + doubleDeltaY
            remainingSteps = remainingSteps - 1
        end
    else
        local errorTerm = doubleDeltaX - deltaY
        while remainingSteps > 0 do
            WriteLinePixel(pixelX, pixelY)
            if pixelY == endY then
                return
            end
            if errorTerm >= 0 then
                pixelX = pixelX + stepX
                errorTerm = errorTerm - doubleDeltaY
            end
            pixelY = pixelY + stepY
            errorTerm = errorTerm + doubleDeltaX
            remainingSteps = remainingSteps - 1
        end
    end
end

function EsoDoom.FillGuestScreenRect(cpu, screenBufferAddress, minX, maxX, minY, maxY, paletteIndex)
    local writeByte = cpu.memory.writeByte
    local writeDword = cpu.memory.writeDword
    local packedColor = paletteIndex * 16843009
    for pixelY = minY, maxY do
        local pixelX = minX
        local rowAddress = screenBufferAddress + pixelY * 320
        while pixelX <= maxX and ((rowAddress + pixelX) % 4) ~= 0 do
            writeByte(rowAddress + pixelX, paletteIndex)
            pixelX = pixelX + 1
        end
        while (pixelX + 3) <= maxX do
            writeDword(rowAddress + pixelX, packedColor)
            pixelX = pixelX + 4
        end
        while pixelX <= maxX do
            writeByte(rowAddress + pixelX, paletteIndex)
            pixelX = pixelX + 1
        end
    end
end

function EsoDoom.HandleEcall(gameState)
    return function(cpu, syscallNumber)
        local registers = cpu.registers
        if cpu.memory.readDword(EsoDoom.SAVE_GAME_DIRECTORY_POINTER_ADDRESS) == 0 then
            EsoDoom.InitializeGuestSaveGameDirectory(cpu)
        end
        if syscallNumber == 93 then
            cpu.is_running = 0
            cpu.exit_code = registers[10]
            EsoDoom.Print("EXIT(" .. tostring(cpu.exit_code) .. ")")
            gameState:Stop()
        elseif syscallNumber == 64 then
            local fileDescriptor = registers[10]
            local bufferAddress = registers[11]
            local byteCount = registers[12]
            if fileDescriptor == 1 or fileDescriptor == 2 then
                local readByte = cpu.memory.readByte
                local outputCharacters = {}
                for byteIndex = 0, byteCount - 1 do
                    outputCharacters[#outputCharacters + 1] = string.char(readByte(bufferAddress + byteIndex))
                end
                EsoDoom.Print(table.concat(outputCharacters))
                cpu:StoreRegister(10, byteCount)
                cpu.is_running = 0
                EsoDoom.ResumeCpuSoon(cpu, 0)
            else
                cpu:StoreRegister(10, EsoDoom.WriteVirtualFile(cpu, fileDescriptor, bufferAddress, byteCount))
            end
        elseif syscallNumber == 101 then
            EsoDoom.ShowWindow()
        elseif syscallNumber == 102 then
            local framebufferAddress = registers[10]
            cpu.is_running = 0
            EsoDoom.FinishCpuSliceWork()
            local frameSyscallMilliseconds = GetGameTimeMilliseconds()
            if gameState.lastCpuResumeMilliseconds ~= nil then
                gameState.lastCpuMilliseconds = frameSyscallMilliseconds - gameState.lastCpuResumeMilliseconds
                gameState.cpuMillisecondsTotal = (gameState.cpuMillisecondsTotal or 0) + gameState.lastCpuMilliseconds
            end
            gameState.cpuSliceTotal = (gameState.cpuSliceTotal or 0) + (EsoDoom.cpuSliceCount or 0)
            gameState.cpuWorkMillisecondsTotal = (gameState.cpuWorkMillisecondsTotal or 0) + (EsoDoom.cpuWorkMillisecondsTotal or 0)
            gameState.cpuWaitMillisecondsTotal = (gameState.cpuWaitMillisecondsTotal or 0) + (EsoDoom.cpuWaitMillisecondsTotal or 0)
            gameState.sleepSyscallTotal = (gameState.sleepSyscallTotal or 0) + (gameState.sleepSyscallCount or 0)
            gameState.sleepSyscallCount = 0
            gameState.drawColumnSyscallTotal = (gameState.drawColumnSyscallTotal or 0) + (gameState.drawColumnSyscallCount or 0)
            gameState.drawSpanSyscallTotal = (gameState.drawSpanSyscallTotal or 0) + (gameState.drawSpanSyscallCount or 0)
            gameState.drawPatchSyscallTotal = (gameState.drawPatchSyscallTotal or 0) + (gameState.drawPatchSyscallCount or 0)
            gameState.memcpySyscallTotal = (gameState.memcpySyscallTotal or 0) + (gameState.memcpySyscallCount or 0)
            gameState.keyPollSyscallTotal = (gameState.keyPollSyscallTotal or 0) + (gameState.keyPollSyscallCount or 0)
            gameState.drawLineSyscallTotal = (gameState.drawLineSyscallTotal or 0) + (gameState.drawLineSyscallCount or 0)
            gameState.drawColumnSyscallCount = 0
            gameState.drawSpanSyscallCount = 0
            gameState.drawPatchSyscallCount = 0
            gameState.memcpySyscallCount = 0
            gameState.keyPollSyscallCount = 0
            gameState.drawLineSyscallCount = 0
            EsoDoom.cpuSliceCount = 0
            EsoDoom.ResetCpuTiming()
            local function FinishFrame()
                if not gameState.isRunning then
                    return
                end
                gameState:UpdateFrameStats()
                gameState:CollectGarbageIfDue()
                gameState.lastCpuResumeMilliseconds = GetGameTimeMilliseconds()
                EsoDoom.ResumeCpuSoon(cpu, 0)
            end
            local function BlitFrame()
                if not gameState.hasPrintedFirstFrame then
                    gameState.hasPrintedFirstFrame = true
                    EsoDoom.Print(GetString(SI_ESODOOM_FIRST_FRAME))
                end
                local blitStartMilliseconds = GetGameTimeMilliseconds()
                EsoDoom.RenderFramebufferSliced(function()
                    gameState.lastBlitMilliseconds = GetGameTimeMilliseconds() - blitStartMilliseconds
                    gameState.blitMillisecondsTotal = (gameState.blitMillisecondsTotal or 0) + gameState.lastBlitMilliseconds
                    FinishFrame()
                end, false, 0, false)
            end
            if framebufferAddress and framebufferAddress ~= 0 then
                gameState.screenBufferAddress = framebufferAddress
                if gameState.usedLuaDrawSyscalls then
                    gameState.lastCopyMilliseconds = 0
                    gameState.usedLuaDrawSyscalls = false
                    BlitFrame()
                else
                    local copyStartMilliseconds = GetGameTimeMilliseconds()
                    EsoDoom.CopyMemoryToFramebufferSliced(cpu, framebufferAddress, function()
                        gameState.lastCopyMilliseconds = GetGameTimeMilliseconds() - copyStartMilliseconds
                        gameState.copyMillisecondsTotal = (gameState.copyMillisecondsTotal or 0) + gameState.lastCopyMilliseconds
                        gameState.usedLuaDrawSyscalls = false
                        BlitFrame()
                    end)
                end
            else
                gameState.usedLuaDrawSyscalls = false
                BlitFrame()
            end
        elseif syscallNumber == 103 then
            local keyIdentifier = registers[10]
            gameState.keyPollSyscallCount = (gameState.keyPollSyscallCount or 0) + 1
            cpu:StoreRegister(10, EsoDoom.ConsumeKeyPressed(keyIdentifier))
        elseif syscallNumber == 112 then
            cpu:StoreRegister(10, EsoDoom.ConsumeMouseDeltaX())
        elseif syscallNumber == 113 then
            cpu:StoreRegister(10, EsoDoom.ConsumeMouseDeltaY())
        elseif syscallNumber == 114 then
            cpu:StoreRegister(10, EsoDoom.GetMouseButtons())
        elseif syscallNumber == 104 then
            local sleepMilliseconds = registers[10] or 0
            cpu.is_running = 0
            gameState.sleepSyscallCount = (gameState.sleepSyscallCount or 0) + 1
            EsoDoom.ResumeCpuSoon(cpu, math.max(sleepMilliseconds, 1))
        elseif syscallNumber == 105 then
            gameState.drawColumnSyscallCount = (gameState.drawColumnSyscallCount or 0) + 1
            local destinationAddress = registers[10]
            local colormapAddress = registers[11]
            local sourceAddress = registers[12]
            local frac = registers[13]
            local fracStep = registers[14]
            local pixelCount = registers[15]
            local framebufferBase = registers[16]
            local framebuffer = gameState.framebuffer
            local readByte = cpu.memory.readByte
            local writeByte = cpu.memory.writeByte
            gameState.screenBufferAddress = framebufferBase
            for _ = pixelCount, 0, -1 do
                local sourceIndex = math.floor(frac / 65536) % 128
                local colormapIndex = readByte(sourceAddress + sourceIndex)
                local pixelValue = readByte(colormapAddress + colormapIndex)
                framebuffer[destinationAddress - framebufferBase] = pixelValue
                writeByte(destinationAddress, pixelValue)
                destinationAddress = destinationAddress + 320
                frac = frac + fracStep
            end
            gameState.usedLuaDrawSyscalls = true
        elseif syscallNumber == 106 then
            gameState.drawSpanSyscallCount = (gameState.drawSpanSyscallCount or 0) + 1
            local destinationAddress = registers[10]
            local colormapAddress = registers[11]
            local sourceAddress = registers[12]
            local position = registers[13]
            local step = registers[14]
            local pixelCount = registers[15]
            local framebufferBase = registers[16]
            local framebuffer = gameState.framebuffer
            local readByte = cpu.memory.readByte
            local writeByte = cpu.memory.writeByte
            gameState.screenBufferAddress = framebufferBase
            for _ = 0, pixelCount do
                local shifted = math.floor(position / 16)
                local yTemp = (math.floor(shifted / 64) % 64) * 64
                local xTemp = math.floor(position / 67108864) % 64
                local spot = yTemp + xTemp
                local sourceValue = readByte(sourceAddress + spot)
                local pixelValue = readByte(colormapAddress + sourceValue)
                framebuffer[destinationAddress - framebufferBase] = pixelValue
                writeByte(destinationAddress, pixelValue)
                destinationAddress = destinationAddress + 1
                position = position + step
            end
            gameState.usedLuaDrawSyscalls = true
        elseif syscallNumber == 107 then
            gameState.drawPatchSyscallCount = (gameState.drawPatchSyscallCount or 0) + 1
            local columnIndex = registers[10]
            local isScreenBuffer = registers[11]
            local destinationTop = registers[13]
            local patchAddress = registers[16]
            local framebufferBase = registers[31]
            local framebuffer = gameState.framebuffer
            local writeByte = cpu.memory.writeByte
            local readByte = cpu.memory.readByte
            local readWord = cpu.memory.readWord
            local readDword = cpu.memory.readDword
            local screenWidth = 320
            local patchWidth = readWord(patchAddress)
            local columnOffsetBase = patchAddress + 8
            gameState.screenBufferAddress = framebufferBase
            while columnIndex < patchWidth do
                local columnAddress = patchAddress + readDword(columnOffsetBase + columnIndex * 4)
                if isScreenBuffer == 1 then
                    while readByte(columnAddress) ~= 0xFF do
                        local sourceAddress = columnAddress + 3
                        local topDelta = readByte(columnAddress)
                        local destinationAddress = destinationTop + topDelta * screenWidth
                        local runCount = readByte(columnAddress + 1)
                        local framebufferIndex = destinationAddress - framebufferBase
                        while runCount > 0 do
                            local pixelValue = readByte(sourceAddress)
                            framebuffer[framebufferIndex] = pixelValue
                            writeByte(destinationAddress, pixelValue)
                            framebufferIndex = framebufferIndex + screenWidth
                            destinationAddress = destinationAddress + screenWidth
                            sourceAddress = sourceAddress + 1
                            runCount = runCount - 1
                        end
                        columnAddress = columnAddress + readByte(columnAddress + 1) + 4
                    end
                else
                    while readByte(columnAddress) ~= 0xFF do
                        local sourceAddress = columnAddress + 3
                        local topDelta = readByte(columnAddress)
                        local destinationAddress = destinationTop + topDelta * screenWidth
                        local runCount = readByte(columnAddress + 1)
                        while runCount > 0 do
                            writeByte(destinationAddress, readByte(sourceAddress))
                            destinationAddress = destinationAddress + screenWidth
                            sourceAddress = sourceAddress + 1
                            runCount = runCount - 1
                        end
                        columnAddress = columnAddress + readByte(columnAddress + 1) + 4
                    end
                end
                columnIndex = columnIndex + 1
                destinationTop = destinationTop + 1
            end
            if isScreenBuffer == 1 then
                gameState.usedLuaDrawSyscalls = true
            end
        elseif syscallNumber == 108 then
            local sourceX = registers[10]
            local sourceY = registers[11]
            local sourceAddress = registers[12]
            local copyWidth = registers[13]
            local copyHeight = registers[14]
            local destinationX = registers[15]
            local destinationY = registers[16]
            local framebuffer = gameState.framebuffer
            local readByte = cpu.memory.readByte
            local writeByte = cpu.memory.writeByte
            local source = sourceAddress + 320 * sourceY + sourceX
            local destination = 320 * destinationY + destinationX
            local screenBufferAddress = gameState.screenBufferAddress
            for _ = 0, copyHeight - 1 do
                for columnOffset = 0, copyWidth - 1 do
                    local pixelValue = readByte(source + columnOffset)
                    framebuffer[destination + columnOffset] = pixelValue
                    if screenBufferAddress ~= nil then
                        writeByte(screenBufferAddress + destination + columnOffset, pixelValue)
                    end
                end
                source = source + 320
                destination = destination + 320
            end
            gameState.usedLuaDrawSyscalls = true
        elseif syscallNumber == 109 then
            local pixelX = registers[10]
            local pixelY = registers[11]
            local paletteIndex = registers[12]
            if pixelX >= 0 and pixelY >= 0 and pixelX < 320 and pixelY < 200 then
                gameState.framebuffer[pixelX + pixelY * 320] = paletteIndex
            end
            gameState.usedLuaDrawSyscalls = true
        elseif syscallNumber == 110 then
            local minX = registers[10]
            local maxX = registers[11]
            local minY = registers[12]
            local maxY = registers[13]
            local paletteIndex = registers[14]
            if minX < 0 then
                minX = 0
            end
            if minY < 0 then
                minY = 0
            end
            if maxX > 319 then
                maxX = 319
            end
            if maxY > 199 then
                maxY = 199
            end
            for pixelY = minY, maxY do
                for pixelX = minX, maxX do
                    gameState.framebuffer[pixelX + pixelY * 320] = paletteIndex
                end
            end
            gameState.usedLuaDrawSyscalls = true
        elseif syscallNumber == 115 then
            gameState.drawLineSyscallCount = (gameState.drawLineSyscallCount or 0) + 1
            EsoDoom.DrawGuestScreenLine(cpu, gameState, registers[10], registers[11], registers[12], registers[13], registers[14])
            gameState.usedLuaDrawSyscalls = true
        elseif syscallNumber == 111 then
            gameState.memcpySyscallCount = (gameState.memcpySyscallCount or 0) + 1
            local writeByte = cpu.memory.writeByte
            local writeWord = cpu.memory.writeWord
            local writeDword = cpu.memory.writeDword
            local readByte = cpu.memory.readByte
            local readWord = cpu.memory.readWord
            local readDword = cpu.memory.readDword
            local destinationAddress = registers[10]
            local sourceAddress = registers[11]
            local byteCount = registers[12]
            registers[10] = destinationAddress
            if byteCount == 0 then
                return
            end
            while sourceAddress % 4 ~= 0 do
                writeByte(destinationAddress, readByte(sourceAddress))
                destinationAddress = destinationAddress + 1
                sourceAddress = sourceAddress + 1
                byteCount = byteCount - 1
                if byteCount == 0 then
                    return
                end
            end
            if destinationAddress % 4 == 0 then
                while byteCount >= 16 do
                    writeDword(destinationAddress, readDword(sourceAddress))
                    writeDword(destinationAddress + 4, readDword(sourceAddress + 4))
                    writeDword(destinationAddress + 8, readDword(sourceAddress + 8))
                    writeDword(destinationAddress + 12, readDword(sourceAddress + 12))
                    destinationAddress = destinationAddress + 16
                    sourceAddress = sourceAddress + 16
                    byteCount = byteCount - 16
                end
                if byteCount >= 8 then
                    writeDword(destinationAddress, readDword(sourceAddress))
                    writeDword(destinationAddress + 4, readDword(sourceAddress + 4))
                    destinationAddress = destinationAddress + 8
                    sourceAddress = sourceAddress + 8
                    byteCount = byteCount - 8
                end
                if byteCount >= 4 then
                    writeDword(destinationAddress, readDword(sourceAddress))
                    destinationAddress = destinationAddress + 4
                    sourceAddress = sourceAddress + 4
                    byteCount = byteCount - 4
                end
                if byteCount >= 2 then
                    writeWord(destinationAddress, readWord(sourceAddress))
                    destinationAddress = destinationAddress + 2
                    sourceAddress = sourceAddress + 2
                    byteCount = byteCount - 2
                end
                if byteCount >= 1 then
                    writeByte(destinationAddress, readByte(sourceAddress))
                end
            else
                while byteCount > 0 do
                    writeByte(destinationAddress, readByte(sourceAddress))
                    destinationAddress = destinationAddress + 1
                    sourceAddress = sourceAddress + 1
                    byteCount = byteCount - 1
                end
            end
        elseif syscallNumber == 214 then
            local requestedAddress = registers[10]
            if requestedAddress == 0 then
                cpu:StoreRegister(10, cpu.heap_start)
            else
                for memoryAddress = cpu.heap_start, requestedAddress, 4 do
                    cpu.memory:Set(memoryAddress, 0)
                end
                cpu:StoreRegister(10, requestedAddress)
                cpu.heap_start = requestedAddress
            end
        elseif syscallNumber == 403 then
            local structAddress = registers[11]
            local gameTimeMilliseconds = GetGameTimeMilliseconds()
            local seconds = math.floor(gameTimeMilliseconds / 1000)
            local nanoseconds = (gameTimeMilliseconds % 1000) * 1000000
            cpu.memory.writeDword(structAddress, seconds)
            cpu.memory.writeDword(structAddress + 8, EsoDoom.BitAnd(nanoseconds, 0xFFFFFFFF))
        elseif syscallNumber == 57 then
            cpu:StoreRegister(10, EsoDoom.CloseVirtualFile(registers[10]))
        elseif syscallNumber == 62 then
            cpu:StoreRegister(10, EsoDoom.SeekVirtualFile(registers[10], registers[11], registers[12]))
        elseif syscallNumber == 63 then
            cpu:StoreRegister(10, EsoDoom.ReadVirtualFile(cpu, registers[10], registers[11], registers[12]))
        elseif syscallNumber == 80 then
            cpu:StoreRegister(10, EsoDoom.StatVirtualFile(cpu, registers[10], registers[11]))
        elseif syscallNumber == 1024 then
            local pathText = EsoDoom.ReadGuestCString(cpu, registers[10])
            cpu:StoreRegister(10, EsoDoom.OpenVirtualFile(pathText, registers[11]))
        elseif syscallNumber == 1025 then
            local oldPathText = EsoDoom.ReadGuestCString(cpu, registers[10])
            local newPathText = EsoDoom.ReadGuestCString(cpu, registers[11])
            cpu:StoreRegister(10, EsoDoom.LinkVirtualFile(oldPathText, newPathText))
        elseif syscallNumber == 1026 then
            local pathText = EsoDoom.ReadGuestCString(cpu, registers[10])
            cpu:StoreRegister(10, EsoDoom.UnlinkVirtualFile(pathText))
        else
            EsoDoom.reportedUnhandledSyscalls = EsoDoom.reportedUnhandledSyscalls or {}
            if not EsoDoom.reportedUnhandledSyscalls[syscallNumber] then
                EsoDoom.reportedUnhandledSyscalls[syscallNumber] = true
                EsoDoom.Print("Unhandled syscall " .. tostring(syscallNumber))
            end
        end
    end
end
