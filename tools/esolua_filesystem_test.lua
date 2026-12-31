-- ESOLua check for the Doom virtual filesystem.

if GetDisplayName == nil then
    function GetDisplayName()
        return "@EsoDoomTest"
    end
end

dofile("c:/Users/dack_janiels/Desktop/ESO_WORKSPACE/EsoDoom/Emu/Bit.lua")
dofile("c:/Users/dack_janiels/Desktop/ESO_WORKSPACE/EsoDoom/Host/FileSystem.lua")
EsoDoom.InitializeSavedVars()

local cpu =
{
    memory =
    {
        bytes = {},
    },
}

function cpu.memory:Read()
    return function(address)
        return self.bytes[address] or 0
    end
end

function cpu.memory:Write()
    return function(address, value)
        self.bytes[address] = value
    end
end

cpu.memory.readByte = cpu.memory:Read(1)
cpu.memory.writeByte = cpu.memory:Write(1)

local function WriteGuestString(address, text)
    for index = 1, #text do
        cpu.memory.bytes[address + index - 1] = string.byte(text, index)
    end
    cpu.memory.bytes[address + #text] = 0
end

WriteGuestString(100, "temp.dsg")
local openFlags = 1 + 0x0200 + 0x0400
local fileDescriptor = EsoDoom.OpenVirtualFile(EsoDoom.ReadGuestCString(cpu, 100), openFlags)
assert(fileDescriptor >= 3, "open failed")

WriteGuestString(200, "SAVE")
assert(EsoDoom.WriteVirtualFile(cpu, fileDescriptor, 200, 4) == 4)
assert(EsoDoom.SeekVirtualFile(fileDescriptor, 0, 0) == 0)
assert(EsoDoom.ReadVirtualFile(cpu, fileDescriptor, 300, 4) == 4)

local readBack = ""
for index = 0, 3 do
    readBack = readBack .. string.char(cpu.memory.bytes[300 + index])
end
assert(readBack == "SAVE", "read mismatch")
assert(EsoDoom.CloseVirtualFile(fileDescriptor) == 0)
assert(EsoDoom.LinkVirtualFile("temp.dsg", "doomsav0.dsg") == 0)
assert(EsoDoom.UnlinkVirtualFile("temp.dsg") == 0)

EsoDoom.LoadVirtualFiles()
local reloadDescriptor = EsoDoom.OpenVirtualFile("doomsav0.dsg", 0)
assert(reloadDescriptor >= 3, "reload open failed")
assert(EsoDoom.ReadVirtualFile(cpu, reloadDescriptor, 400, 4) == 4)

local persisted = ""
for index = 0, 3 do
    persisted = persisted .. string.char(cpu.memory.bytes[400 + index])
end
assert(persisted == "SAVE", "persist mismatch")

local largePayload = string.rep("A", 1500)
local largeDescriptor = EsoDoom.OpenVirtualFile("temp.dsg", openFlags)
assert(largeDescriptor >= 3, "large open failed")
for payloadIndex = 1, #largePayload do
    cpu.memory.bytes[500 + payloadIndex - 1] = string.byte(largePayload, payloadIndex)
end
assert(EsoDoom.WriteVirtualFile(cpu, largeDescriptor, 500, #largePayload) == #largePayload)
assert(EsoDoom.CloseVirtualFile(largeDescriptor) == 0)
assert(EsoDoom.LinkVirtualFile("temp.dsg", "doomsav1.dsg") == 0)
assert(EsoDoom.UnlinkVirtualFile("temp.dsg") == 0)

local encodedChunks = EsoDoom.savedVars.files["doomsav1.dsg"]
assert(type(encodedChunks) == "table", "large save was not chunked")
local chunkCount = 0
for chunkIndex, chunkText in pairs(encodedChunks) do
    chunkCount = chunkCount + 1
    assert(type(chunkText) == "string", "chunk is not a string")
    assert(#chunkText <= EsoDoom.SAVED_VARIABLES_STRING_LIMIT, "chunk exceeded SavedVariables string limit")
    assert(#chunkText < 2000, "chunk reached the SavedVariables 2000 character cap")
end
assert(chunkCount >= 2, "large save did not split")

EsoDoom.LoadVirtualFiles()
local largeReloadDescriptor = EsoDoom.OpenVirtualFile("doomsav1.dsg", 0)
assert(largeReloadDescriptor >= 3, "large reload open failed")
assert(EsoDoom.ReadVirtualFile(cpu, largeReloadDescriptor, 3000, #largePayload) == #largePayload)
local largePersisted = ""
for payloadIndex = 0, #largePayload - 1 do
    largePersisted = largePersisted .. string.char(cpu.memory.bytes[3000 + payloadIndex])
end
assert(largePersisted == largePayload, "large persist mismatch")
print("filesystem test passed")
