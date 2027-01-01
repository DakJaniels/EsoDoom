-- Runtime palette helpers. PLAYPAL data is generated into Host/PlayPalette.lua.

EsoDoom = EsoDoom or {}

local paletteRed = table.create(0, 256)
local paletteGreen = table.create(0, 256)
local paletteBlue = table.create(0, 256)
local paletteRedFloat = table.create(0, 256)
local paletteGreenFloat = table.create(0, 256)
local paletteBlueFloat = table.create(0, 256)

for paletteIndex = 0, 255 do
    local paletteEntry = EsoDoom.PlayPalette[paletteIndex] or EsoDoom.PlayPalette[0]
    paletteRed[paletteIndex] = paletteEntry.red
    paletteGreen[paletteIndex] = paletteEntry.green
    paletteBlue[paletteIndex] = paletteEntry.blue
    paletteRedFloat[paletteIndex] = paletteEntry.red / 255
    paletteGreenFloat[paletteIndex] = paletteEntry.green / 255
    paletteBlueFloat[paletteIndex] = paletteEntry.blue / 255
end

EsoDoom.paletteRedFloat = paletteRedFloat
EsoDoom.paletteGreenFloat = paletteGreenFloat
EsoDoom.paletteBlueFloat = paletteBlueFloat

function EsoDoom.GetPaletteColor(paletteIndex)
    local resolvedIndex = paletteIndex or 0
    if paletteRed[resolvedIndex] == nil then
        resolvedIndex = 0
    end
    return paletteRed[resolvedIndex], paletteGreen[resolvedIndex], paletteBlue[resolvedIndex]
end

function EsoDoom.GetPaletteColorFloat(paletteIndex)
    local resolvedIndex = paletteIndex or 0
    if paletteRedFloat[resolvedIndex] == nil then
        resolvedIndex = 0
    end
    return paletteRedFloat[resolvedIndex], paletteGreenFloat[resolvedIndex], paletteBlueFloat[resolvedIndex]
end
