EsoDoom = EsoDoom or {}

EsoDoom.SCREEN_WIDTH = 320
EsoDoom.SCREEN_HEIGHT = 200
EsoDoom.PIXEL_SCALE = 2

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

    EsoDoom.rendererReady = false
    EsoDoom.rowCanvasControls = nil
    EsoDoom.rowCanvasPoolKeys = nil
    EsoDoom.rowCanvasPool = nil
end

function EsoDoom.SetStatusText(statusText)
    if EsoDoom.statusLabel then
        EsoDoom.statusLabel:SetText(statusText or "")
    end
end

local function CreatePooledRowCanvas(objectPool, objectKey)
    local rowCanvas = windowManager:CreateControl("EsoDoomRowCanvas" .. objectKey, EsoDoom.screenControl, CT_CANVAS)
    rowCanvas:SetDimensions(EsoDoom.SCREEN_WIDTH * EsoDoom.PIXEL_SCALE, EsoDoom.PIXEL_SCALE)
    rowCanvas:SetCanvasSize(EsoDoom.SCREEN_WIDTH * EsoDoom.PIXEL_SCALE, EsoDoom.PIXEL_SCALE)
    rowCanvas:SetHidden(true)
    return rowCanvas
end

local function ResetPooledRowCanvas(rowCanvas)
    rowCanvas:Clear()
    rowCanvas:ClearAnchors()
    rowCanvas:SetHidden(true)
end

local function GetOrCreateRowCanvasPool()
    if EsoDoom.rowCanvasPool == nil then
        EsoDoom.rowCanvasPool = ZO_ObjectPool:New(CreatePooledRowCanvas, ResetPooledRowCanvas)
    end
    if EsoDoom.rowCanvasControls == nil then
        EsoDoom.rowCanvasControls = table.create(0, EsoDoom.SCREEN_HEIGHT + 1)
    end
    if EsoDoom.rowCanvasPoolKeys == nil then
        EsoDoom.rowCanvasPoolKeys = table.create(0, EsoDoom.SCREEN_HEIGHT + 1)
    end
    return EsoDoom.rowCanvasPool
end

local function AnchorRowCanvas(rowCanvas, pixelY)
    rowCanvas:ClearAnchors()
    rowCanvas:SetAnchor(TOPLEFT, EsoDoom.screenControl, TOPLEFT, 0, pixelY * EsoDoom.PIXEL_SCALE)
end

local function FillRowCanvasBlue(rowCanvas)
    rowCanvas:Clear()
    rowCanvas:SetFillColor(0, 0, 64 / 255, 1)
    rowCanvas:FillRect(0, 0, EsoDoom.SCREEN_WIDTH * EsoDoom.PIXEL_SCALE, EsoDoom.PIXEL_SCALE)
end

local function PrewarmRowCanvasPool()
    local rowCanvasPool = GetOrCreateRowCanvasPool()
    local spareCanvas, spareKey = rowCanvasPool:AcquireObject()
    spareCanvas:SetHidden(true)
    rowCanvasPool:ReleaseObject(spareKey)
end

local function CreateVisibleRowCanvas(pixelY)
    local rowCanvasPool = GetOrCreateRowCanvasPool()
    local rowCanvas, poolKey = rowCanvasPool:AcquireObject()
    AnchorRowCanvas(rowCanvas, pixelY)
    FillRowCanvasBlue(rowCanvas)
    rowCanvas:SetHidden(false)
    EsoDoom.rowCanvasControls[pixelY] = rowCanvas
    EsoDoom.rowCanvasPoolKeys[pixelY] = poolKey
    PrewarmRowCanvasPool()
    return rowCanvas
end

function EsoDoom.CreateRenderer()
    if EsoDoom.rendererReady then
        return
    end

    for pixelY = 0, EsoDoom.SCREEN_HEIGHT - 1 do
        CreateVisibleRowCanvas(pixelY)
    end
    EsoDoom.rendererReady = true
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

local function GetCachedPaletteColorFloat(paletteIndex)
    local resolvedIndex = paletteIndex or 0
    local red = EsoDoom.paletteRedFloat[resolvedIndex]
    if red == nil then
        resolvedIndex = 0
        red = EsoDoom.paletteRedFloat[0]
    end
    return red, EsoDoom.paletteGreenFloat[resolvedIndex], EsoDoom.paletteBlueFloat[resolvedIndex]
end

local function DrawRowCanvasSpans(rowCanvas, pixelY)
    local pixelScale = EsoDoom.PIXEL_SCALE
    local framebuffer = EsoDoom.framebuffer
    local previousFramebuffer = EsoDoom.previousFramebuffer
    local rowBase = pixelY * EsoDoom.SCREEN_WIDTH
    local lastPaletteIndex = -1
    local dirtySpanCount = 0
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
            local red, green, blue = GetCachedPaletteColorFloat(paletteIndex)
            rowCanvas:SetFillColor(red, green, blue, 1)
            lastPaletteIndex = paletteIndex
        end
        rowCanvas:FillRect(spanStart * pixelScale, 0, (pixelX - spanStart) * pixelScale, pixelScale)
        dirtySpanCount = dirtySpanCount + 1
    end
    for fillX = 0, EsoDoom.SCREEN_WIDTH - 1 do
        previousFramebuffer[rowBase + fillX] = framebuffer[rowBase + fillX]
    end
    return dirtySpanCount
end

local function BlitCanvasRow(pixelY)
    local rowCanvasPool = GetOrCreateRowCanvasPool()
    local nextCanvas, nextKey = rowCanvasPool:AcquireObject()
    AnchorRowCanvas(nextCanvas, pixelY)
    nextCanvas:SetHidden(true)
    local dirtySpanCount = DrawRowCanvasSpans(nextCanvas, pixelY)
    nextCanvas:SetHidden(false)

    local previousKey = EsoDoom.rowCanvasPoolKeys[pixelY]
    EsoDoom.rowCanvasControls[pixelY] = nextCanvas
    EsoDoom.rowCanvasPoolKeys[pixelY] = nextKey
    if previousKey ~= nil then
        rowCanvasPool:ReleaseObject(previousKey)
    end
    return dirtySpanCount
end

local function BlitCanvas(forceFullRedraw)
    local dirtySpanCount = 0
    for pixelY = 0, EsoDoom.SCREEN_HEIGHT - 1 do
        if RowNeedsRedraw(pixelY, forceFullRedraw) then
            dirtySpanCount = dirtySpanCount + BlitCanvasRow(pixelY)
        end
    end
    EsoDoom.lastCanvasDirtySpanCount = dirtySpanCount
    return dirtySpanCount
end

function EsoDoom.RenderFramebuffer(forceFullRedraw)
    if not EsoDoom.rendererReady then
        EsoDoom.CreateRenderer()
    end
    local forceCanvasFullRedraw = forceFullRedraw or not EsoDoom.canvasHasPresentedFrame
    BlitCanvas(forceCanvasFullRedraw)
    EsoDoom.canvasHasPresentedFrame = true
end

function EsoDoom.IsSessionActive()
    return EsoDoom.gameState ~= nil and EsoDoom.gameState.isRunning
end

function EsoDoom.BeginCreateRenderer(callback)
    if EsoDoom.rendererReady then
        callback()
        return
    end

    GetOrCreateRowCanvasPool()
    local nextRow = 0

    local function CreateNextCanvasRows()
        if not EsoDoom.IsSessionActive() then
            return
        end
        if nextRow >= EsoDoom.SCREEN_HEIGHT then
            EsoDoom.rendererReady = true
            EsoDoom.canvasHasPresentedFrame = false
            callback()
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
                CreateVisibleRowCanvas(pixelY)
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

        if EsoDoom.canvasHasPresentedFrame then
            BlitCanvas(forceCanvasFullRedraw)
            callback()
            return
        end

        if nextPixelY == 0 then
            EsoDoom.Print(GetString(SI_ESODOOM_DRAW_FIRST_FRAME))
            EsoDoom.SetStatusText(GetString(SI_ESODOOM_DRAW_FIRST_FRAME))
        end

        local sliceStartMilliseconds = GetGameTimeMilliseconds()
        local rowsDrawn = 0
        if nextPixelY == 0 then
            EsoDoom.lastCanvasDirtySpanCount = 0
        end
        local dirtySpanCount = EsoDoom.lastCanvasDirtySpanCount or 0
        while nextPixelY < EsoDoom.SCREEN_HEIGHT do
            if RowNeedsRedraw(nextPixelY, forceCanvasFullRedraw) then
                dirtySpanCount = dirtySpanCount + BlitCanvasRow(nextPixelY)
            end
            nextPixelY = nextPixelY + 1
            rowsDrawn = rowsDrawn + 1
            if rowsDrawn >= 1 and (GetGameTimeMilliseconds() - sliceStartMilliseconds) >= EsoDoom.BLIT_SLICE_BUDGET_MILLISECONDS then
                break
            end
        end

        EsoDoom.lastCanvasDirtySpanCount = dirtySpanCount
        if nextPixelY >= EsoDoom.SCREEN_HEIGHT then
            EsoDoom.canvasHasPresentedFrame = true
            EsoDoom.SetStatusText("")
            callback()
            return
        end
        zo_callLater(BlitNextRows, math.max(delayMilliseconds, EsoDoom.BLIT_SLICE_DELAY_MILLISECONDS))
    end

    BlitNextRows()
end

local function CopyFramebufferRow(cpu, framebufferAddress, rowBase)
    local framebuffer = EsoDoom.framebuffer
    local rowAddress = framebufferAddress + rowBase
    if rowAddress % 4 == 0 then
        local readDword = cpu.memory.readDword
        local pixelX = 0
        while pixelX < EsoDoom.SCREEN_WIDTH do
            local packedPixels = readDword(rowAddress + pixelX)
            framebuffer[rowBase + pixelX] = EsoDoom.BitAnd(packedPixels, 255)
            framebuffer[rowBase + pixelX + 1] = EsoDoom.BitAnd(EsoDoom.BitRShift(packedPixels, 8), 255)
            framebuffer[rowBase + pixelX + 2] = EsoDoom.BitAnd(EsoDoom.BitRShift(packedPixels, 16), 255)
            framebuffer[rowBase + pixelX + 3] = EsoDoom.BitAnd(EsoDoom.BitRShift(packedPixels, 24), 255)
            pixelX = pixelX + 4
        end
        return
    end

    local readByte = cpu.memory.readByte
    for pixelX = 0, EsoDoom.SCREEN_WIDTH - 1 do
        framebuffer[rowBase + pixelX] = readByte(rowAddress + pixelX)
    end
end

function EsoDoom.CopyMemoryToFramebuffer(cpu, framebufferAddress)
    for pixelY = 0, EsoDoom.SCREEN_HEIGHT - 1 do
        CopyFramebufferRow(cpu, framebufferAddress, pixelY * EsoDoom.SCREEN_WIDTH)
    end
end

function EsoDoom.CopyMemoryToFramebufferSliced(cpu, framebufferAddress, callback)
    if EsoDoom.canvasHasPresentedFrame then
        EsoDoom.CopyMemoryToFramebuffer(cpu, framebufferAddress)
        callback()
        return
    end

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
            CopyFramebufferRow(cpu, framebufferAddress, nextRow * EsoDoom.SCREEN_WIDTH)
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
