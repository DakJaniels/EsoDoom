EsoDoom = EsoDoom or {}

EsoDoom.SCREEN_WIDTH = 320
EsoDoom.SCREEN_HEIGHT = 200
EsoDoom.PIXEL_SCALE = 2
EsoDoom.BLANK_TEXTURE = "/esoui/art/icons/heraldrycrests_misc_blank_01.dds"
EsoDoom.TEXTURE_BAND_HEIGHT = 50

local windowManager = WINDOW_MANAGER

local function CreateBackdrop(parentControl)
    local backdrop = windowManager:CreateControl("EsoDoomWindowBackdrop", parentControl, CT_BACKDROP)
    backdrop:SetAnchorFill(parentControl)
    backdrop:SetCenterColor(0, 0, 0, 0.92)
    backdrop:SetEdgeColor(0.6, 0.5, 0.3, 1)
    backdrop:SetEdgeTexture("", 8, 1, 1, 1)
    return backdrop
end

local function CreateStatusLabel(parentControl)
    local statusLabel = windowManager:CreateControl("EsoDoomWindowStatus", parentControl, CT_LABEL)
    statusLabel:SetFont("ZoFontGame")
    statusLabel:SetColor(ZO_HIGHLIGHT_TEXT:UnpackRGBA())
    statusLabel:SetHorizontalAlignment(TEXT_ALIGN_CENTER)
    statusLabel:SetAnchor(TOP, parentControl, TOP, 0, 8)
    statusLabel:SetDimensions(640, 24)
    statusLabel:SetText("")
    return statusLabel
end

function EsoDoom.CreateWindowControls()
    local windowControl = EsoDoomWindow
    windowControl:SetMouseEnabled(true)
    windowControl:SetMovable(true)
    windowControl:SetClampedToScreen(true)
    windowControl:SetDimensions(680, 460)

    EsoDoom.windowControl = windowControl
    EsoDoom.backdropControl = CreateBackdrop(windowControl)
    EsoDoom.statusLabel = CreateStatusLabel(windowControl)

    EsoDoom.screenControl = windowManager:CreateControl("EsoDoomScreen", windowControl, CT_CONTROL)
    EsoDoom.screenControl:SetDimensions(EsoDoom.SCREEN_WIDTH * EsoDoom.PIXEL_SCALE, EsoDoom.SCREEN_HEIGHT * EsoDoom.PIXEL_SCALE)
    EsoDoom.screenControl:SetAnchor(BOTTOM, windowControl, BOTTOM, 0, -16)

    EsoDoom.framebuffer = table.create(0, EsoDoom.SCREEN_WIDTH * EsoDoom.SCREEN_HEIGHT + 1)
    EsoDoom.previousFramebuffer = table.create(0, EsoDoom.SCREEN_WIDTH * EsoDoom.SCREEN_HEIGHT + 1)
    for pixelIndex = 0, EsoDoom.SCREEN_WIDTH * EsoDoom.SCREEN_HEIGHT - 1 do
        EsoDoom.framebuffer[pixelIndex] = 0
        EsoDoom.previousFramebuffer[pixelIndex] = -1
    end

    EsoDoom.rendererName = nil
    EsoDoom.pixelControls = nil
    EsoDoom.canvasControl = nil
    EsoDoom.rowCanvasControls = nil
    EsoDoom.compositeControl = nil
end

function EsoDoom.SetStatusText(statusText)
    if EsoDoom.statusLabel then
        EsoDoom.statusLabel:SetText(statusText or "")
    end
end

local function CreateRowCanvas(pixelY)
    local rowCanvas = windowManager:CreateControl("EsoDoomRowCanvas" .. pixelY, EsoDoom.screenControl, CT_CANVAS)
    rowCanvas:SetDimensions(EsoDoom.SCREEN_WIDTH * EsoDoom.PIXEL_SCALE, EsoDoom.PIXEL_SCALE)
    rowCanvas:SetAnchor(TOPLEFT, EsoDoom.screenControl, TOPLEFT, 0, pixelY * EsoDoom.PIXEL_SCALE)
    rowCanvas:SetCanvasSize(EsoDoom.SCREEN_WIDTH * EsoDoom.PIXEL_SCALE, EsoDoom.PIXEL_SCALE)
    rowCanvas:SetFillColor(0, 0, 64 / 255, 1)
    rowCanvas:FillRect(0, 0, EsoDoom.SCREEN_WIDTH * EsoDoom.PIXEL_SCALE, EsoDoom.PIXEL_SCALE)
    return rowCanvas
end

local function TryCreateCanvasRenderer()
    EsoDoom.rowCanvasControls = table.create(0, EsoDoom.SCREEN_HEIGHT + 1)
    for pixelY = 0, EsoDoom.SCREEN_HEIGHT - 1 do
        EsoDoom.rowCanvasControls[pixelY] = CreateRowCanvas(pixelY)
    end
    EsoDoom.canvasControl = EsoDoom.rowCanvasControls[0]
    EsoDoom.rendererName = "canvas"
    return true
end

local function CreateTextureBand(bandIndex, bandHeight)
    local bandControl = windowManager:CreateControl("EsoDoomTextureBand" .. bandIndex, EsoDoom.screenControl, CT_CONTROL)
    bandControl:SetDimensions(EsoDoom.SCREEN_WIDTH * EsoDoom.PIXEL_SCALE, bandHeight * EsoDoom.PIXEL_SCALE)
    bandControl:SetAnchor(TOPLEFT, EsoDoom.screenControl, TOPLEFT, 0, bandIndex * EsoDoom.TEXTURE_BAND_HEIGHT * EsoDoom.PIXEL_SCALE)
    return bandControl
end

local function TryCreateTextureRenderer()
    EsoDoom.pixelControls = table.create(0, EsoDoom.SCREEN_WIDTH * EsoDoom.SCREEN_HEIGHT + 1)
    local bandCount = EsoDoom.SCREEN_HEIGHT / EsoDoom.TEXTURE_BAND_HEIGHT
    for bandIndex = 0, bandCount - 1 do
        local bandControl = CreateTextureBand(bandIndex, EsoDoom.TEXTURE_BAND_HEIGHT)
        for localY = 0, EsoDoom.TEXTURE_BAND_HEIGHT - 1 do
            local pixelY = bandIndex * EsoDoom.TEXTURE_BAND_HEIGHT + localY
            for pixelX = 0, EsoDoom.SCREEN_WIDTH - 1 do
                local pixelIndex = pixelY * EsoDoom.SCREEN_WIDTH + pixelX
                local pixelControl = windowManager:CreateControl("EsoDoomPixel" .. pixelIndex, bandControl, CT_TEXTURE)
                pixelControl:SetTexture(EsoDoom.BLANK_TEXTURE)
                pixelControl:SetDimensions(EsoDoom.PIXEL_SCALE, EsoDoom.PIXEL_SCALE)
                pixelControl:SetAnchor(TOPLEFT, bandControl, TOPLEFT, pixelX * EsoDoom.PIXEL_SCALE, localY * EsoDoom.PIXEL_SCALE)
                pixelControl:SetColor(0, 0, 0, 1)
                pixelControl:SetPixelRoundingEnabled(true)
                EsoDoom.pixelControls[pixelIndex] = pixelControl
            end
        end
    end
    EsoDoom.rendererName = "texture"
    return true
end

local function TryCreateCompositeRenderer()
    local compositeControl = windowManager:CreateControl("EsoDoomComposite", EsoDoom.screenControl, CT_TEXTURECOMPOSITE)
    compositeControl:SetTexture(EsoDoom.BLANK_TEXTURE)
    compositeControl:SetAnchorFill(EsoDoom.screenControl)
    EsoDoom.compositeSurfaces = {}
    for pixelY = 0, EsoDoom.SCREEN_HEIGHT - 1 do
        for pixelX = 0, EsoDoom.SCREEN_WIDTH - 1 do
            local pixelIndex = pixelY * EsoDoom.SCREEN_WIDTH + pixelX
            local left = pixelX / EsoDoom.SCREEN_WIDTH
            local right = (pixelX + 1) / EsoDoom.SCREEN_WIDTH
            local top = pixelY / EsoDoom.SCREEN_HEIGHT
            local bottom = (pixelY + 1) / EsoDoom.SCREEN_HEIGHT
            local surfaceIndex = compositeControl:AddSurface(left, right, top, bottom)
            compositeControl:SetColor(surfaceIndex, 0, 0, 0, 1)
            EsoDoom.compositeSurfaces[pixelIndex] = surfaceIndex
        end
    end
    EsoDoom.compositeControl = compositeControl
    EsoDoom.rendererName = "composite"
    return true
end

function EsoDoom.CreateRenderer(preferredRendererName)
    if EsoDoom.rendererName ~= nil then
        return EsoDoom.rendererName
    end

    if preferredRendererName == "texture" then
        TryCreateTextureRenderer()
        return EsoDoom.rendererName
    end
    if preferredRendererName == "composite" then
        TryCreateCompositeRenderer()
        return EsoDoom.rendererName
    end
    if preferredRendererName == "canvas" then
        if TryCreateCanvasRenderer() then
            return EsoDoom.rendererName
        end
    end

    if TryCreateCanvasRenderer() then
        return EsoDoom.rendererName
    end
    TryCreateTextureRenderer()
    return EsoDoom.rendererName
end

local function RowNeedsRedraw(pixelY, forceFullRedraw)
    if forceFullRedraw then
        return true
    end
    local rowBase = pixelY * EsoDoom.SCREEN_WIDTH
    for pixelX = 0, EsoDoom.SCREEN_WIDTH - 1 do
        if EsoDoom.framebuffer[rowBase + pixelX] ~= EsoDoom.previousFramebuffer[rowBase + pixelX] then
            return true
        end
    end
    return false
end

local function BlitCanvasRow(pixelY)
    local rowCanvas = EsoDoom.rowCanvasControls[pixelY]
    local pixelScale = EsoDoom.PIXEL_SCALE
    local framebuffer = EsoDoom.framebuffer
    local previousFramebuffer = EsoDoom.previousFramebuffer
    local rowBase = pixelY * EsoDoom.SCREEN_WIDTH
    local lastPaletteIndex = -1
    rowCanvas:Clear()
    local pixelX = 0
    while pixelX < EsoDoom.SCREEN_WIDTH do
        local spanStart = pixelX
        local paletteIndex = framebuffer[rowBase + pixelX]
        pixelX = pixelX + 1
        while pixelX < EsoDoom.SCREEN_WIDTH and framebuffer[rowBase + pixelX] == paletteIndex do
            pixelX = pixelX + 1
        end
        if paletteIndex ~= lastPaletteIndex then
            local red, green, blue = EsoDoom.GetPaletteColorFloat(paletteIndex)
            rowCanvas:SetFillColor(red, green, blue, 1)
            lastPaletteIndex = paletteIndex
        end
        rowCanvas:FillRect(spanStart * pixelScale, 0, (pixelX - spanStart) * pixelScale, pixelScale)
    end
    for fillX = 0, EsoDoom.SCREEN_WIDTH - 1 do
        previousFramebuffer[rowBase + fillX] = framebuffer[rowBase + fillX]
    end
end

local function BlitCanvas(forceFullRedraw)
    for pixelY = 0, EsoDoom.SCREEN_HEIGHT - 1 do
        if RowNeedsRedraw(pixelY, forceFullRedraw) then
            BlitCanvasRow(pixelY)
        end
    end
end

local function BlitTexture(forceFullRedraw)
    for pixelIndex = 0, EsoDoom.SCREEN_WIDTH * EsoDoom.SCREEN_HEIGHT - 1 do
        local paletteIndex = EsoDoom.framebuffer[pixelIndex]
        if forceFullRedraw or paletteIndex ~= EsoDoom.previousFramebuffer[pixelIndex] then
            local red, green, blue = EsoDoom.GetPaletteColorFloat(paletteIndex)
            EsoDoom.pixelControls[pixelIndex]:SetColor(red, green, blue, 1)
            EsoDoom.previousFramebuffer[pixelIndex] = paletteIndex
        end
    end
end

local function BlitComposite(forceFullRedraw)
    local compositeControl = EsoDoom.compositeControl
    for pixelIndex = 0, EsoDoom.SCREEN_WIDTH * EsoDoom.SCREEN_HEIGHT - 1 do
        local paletteIndex = EsoDoom.framebuffer[pixelIndex]
        if forceFullRedraw or paletteIndex ~= EsoDoom.previousFramebuffer[pixelIndex] then
            local red, green, blue = EsoDoom.GetPaletteColorFloat(paletteIndex)
            compositeControl:SetColor(EsoDoom.compositeSurfaces[pixelIndex], red, green, blue, 1)
            EsoDoom.previousFramebuffer[pixelIndex] = paletteIndex
        end
    end
end

function EsoDoom.RenderFramebuffer(forceFullRedraw)
    if EsoDoom.rendererName == nil then
        EsoDoom.CreateRenderer()
    end
    if EsoDoom.rendererName == "canvas" then
        BlitCanvas(forceFullRedraw ~= false)
    elseif EsoDoom.rendererName == "composite" then
        BlitComposite(forceFullRedraw)
    else
        BlitTexture(forceFullRedraw)
    end
end

function EsoDoom.IsSessionActive()
    return EsoDoom.gameState ~= nil and EsoDoom.gameState.isRunning
end

function EsoDoom.BeginCreateRenderer(callback)
    if EsoDoom.rendererName ~= nil then
        callback(EsoDoom.rendererName)
        return
    end

    -- One canvas for the whole 320x200 frame keeps every FillRect and gets
    -- slower until the client times out. Each Doom row gets its own canvas
    -- so a redraw can Clear that row without rebuilding the whole screen.
    if EsoDoom.rowCanvasControls == nil then
        EsoDoom.rowCanvasControls = table.create(0, EsoDoom.SCREEN_HEIGHT + 1)
    end
    local nextRow = 0

    local function CreateNextCanvasRows()
        if not EsoDoom.IsSessionActive() then
            return
        end
        if nextRow >= EsoDoom.SCREEN_HEIGHT then
            EsoDoom.canvasControl = EsoDoom.rowCanvasControls[0]
            EsoDoom.rendererName = "canvas"
            EsoDoom.canvasHasPresentedFrame = false
            callback(EsoDoom.rendererName)
            return
        end

        local lastRow = math.min(nextRow + EsoDoom.CANVAS_ROWS_PER_CREATE_SLICE - 1, EsoDoom.SCREEN_HEIGHT - 1)
        local progressMessage = zo_strformat(GetString(SI_ESODOOM_LOAD_CANVAS_ROWS), nextRow + 1, lastRow + 1, EsoDoom.SCREEN_HEIGHT)
        if nextRow == 0 or lastRow + 1 == EsoDoom.SCREEN_HEIGHT or ((nextRow + 1) % EsoDoom.PROGRESS_ROW_INTERVAL) == 0 then
            EsoDoom.Print(progressMessage)
        end
        EsoDoom.SetStatusText(progressMessage)

        for pixelY = nextRow, lastRow do
            if EsoDoom.rowCanvasControls[pixelY] == nil then
                EsoDoom.rowCanvasControls[pixelY] = CreateRowCanvas(pixelY)
            end
        end

        nextRow = lastRow + 1
        zo_callLater(CreateNextCanvasRows, EsoDoom.LOAD_STEP_DELAY_MILLISECONDS)
    end

    CreateNextCanvasRows()
end

function EsoDoom.RenderFramebufferSliced(callback, printProgress, delayMilliseconds, forceFullRedraw)
    delayMilliseconds = delayMilliseconds or 0
    local nextPixelY = 0
    local forceCanvasFullRedraw = forceFullRedraw or not EsoDoom.canvasHasPresentedFrame

    local function BlitNextRows()
        if not EsoDoom.IsSessionActive() then
            return
        end

        if EsoDoom.rendererName == "canvas" then
            if nextPixelY == 0 and not EsoDoom.canvasHasPresentedFrame then
                EsoDoom.Print(GetString(SI_ESODOOM_DRAW_FIRST_FRAME))
                EsoDoom.SetStatusText(GetString(SI_ESODOOM_DRAW_FIRST_FRAME))
            end

            local sliceStartMilliseconds = GetGameTimeMilliseconds()
            local rowsDrawn = 0
            while nextPixelY < EsoDoom.SCREEN_HEIGHT do
                if RowNeedsRedraw(nextPixelY, forceCanvasFullRedraw) then
                    BlitCanvasRow(nextPixelY)
                end
                nextPixelY = nextPixelY + 1
                rowsDrawn = rowsDrawn + 1
                if (printProgress or not EsoDoom.canvasHasPresentedFrame) and (nextPixelY == 1 or nextPixelY % EsoDoom.PROGRESS_ROW_INTERVAL == 0 or nextPixelY == EsoDoom.SCREEN_HEIGHT) then
                    local progressMessage = zo_strformat(GetString(SI_ESODOOM_LOAD_BLIT_ROWS), nextPixelY, nextPixelY, EsoDoom.SCREEN_HEIGHT)
                    EsoDoom.Print(progressMessage)
                    EsoDoom.SetStatusText(progressMessage)
                end
                if rowsDrawn >= 1 and (GetGameTimeMilliseconds() - sliceStartMilliseconds) >= EsoDoom.BLIT_SLICE_BUDGET_MILLISECONDS then
                    break
                end
            end

            if nextPixelY >= EsoDoom.SCREEN_HEIGHT then
                EsoDoom.canvasHasPresentedFrame = true
                EsoDoom.SetStatusText("")
                callback()
                return
            end
            zo_callLater(BlitNextRows, math.max(delayMilliseconds, EsoDoom.BLIT_SLICE_DELAY_MILLISECONDS))
            return
        end

        if nextPixelY >= EsoDoom.SCREEN_HEIGHT then
            callback()
            return
        end

        local lastRow = math.min(nextPixelY + EsoDoom.BLIT_ROWS_PER_SLICE - 1, EsoDoom.SCREEN_HEIGHT - 1)
        if EsoDoom.rendererName == "texture" then
            for pixelY = nextPixelY, lastRow do
                for pixelX = 0, EsoDoom.SCREEN_WIDTH - 1 do
                    local pixelIndex = pixelY * EsoDoom.SCREEN_WIDTH + pixelX
                    local paletteIndex = EsoDoom.framebuffer[pixelIndex]
                    if forceFullRedraw or paletteIndex ~= EsoDoom.previousFramebuffer[pixelIndex] then
                        local red, green, blue = EsoDoom.GetPaletteColorFloat(paletteIndex)
                        EsoDoom.pixelControls[pixelIndex]:SetColor(red, green, blue, 1)
                        EsoDoom.previousFramebuffer[pixelIndex] = paletteIndex
                    end
                end
            end
        else
            EsoDoom.RenderFramebuffer(forceFullRedraw)
            callback()
            return
        end

        nextPixelY = lastRow + 1
        zo_callLater(BlitNextRows, delayMilliseconds)
    end

    BlitNextRows()
end

function EsoDoom.CopyMemoryToFramebuffer(cpu, framebufferAddress)
    local readByte = cpu.memory.readByte
    local framebuffer = EsoDoom.framebuffer
    for pixelIndex = 0, EsoDoom.SCREEN_WIDTH * EsoDoom.SCREEN_HEIGHT - 1 do
        framebuffer[pixelIndex] = readByte(framebufferAddress + pixelIndex)
    end
end

function EsoDoom.CopyMemoryToFramebufferSliced(cpu, framebufferAddress, callback)
    local readByte = cpu.memory.readByte
    local framebuffer = EsoDoom.framebuffer
    local nextRow = 0

    local function CopyNextRows()
        if not EsoDoom.IsSessionActive() then
            return
        end
        if nextRow >= EsoDoom.SCREEN_HEIGHT then
            callback()
            return
        end

        local sliceStartMilliseconds = GetGameTimeMilliseconds()
        local rowsCopied = 0
        while nextRow < EsoDoom.SCREEN_HEIGHT do
            local rowBase = nextRow * EsoDoom.SCREEN_WIDTH
            for pixelX = 0, EsoDoom.SCREEN_WIDTH - 1 do
                framebuffer[rowBase + pixelX] = readByte(framebufferAddress + rowBase + pixelX)
            end
            nextRow = nextRow + 1
            rowsCopied = rowsCopied + 1
            if rowsCopied >= 1 and (GetGameTimeMilliseconds() - sliceStartMilliseconds) >= EsoDoom.COPY_SLICE_BUDGET_MILLISECONDS then
                break
            end
        end

        if nextRow >= EsoDoom.SCREEN_HEIGHT then
            callback()
            return
        end
        zo_callLater(CopyNextRows, 0)
    end

    CopyNextRows()
end
