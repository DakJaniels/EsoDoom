EsoDoom = EsoDoom or {}

EsoDoom.SAVED_VARIABLES_NAME = "EsoDoomSavedVariables"
EsoDoom.SAVED_VARIABLES_VERSION = 1
EsoDoom.FILE_OPEN_READ_ONLY = 0
EsoDoom.FILE_OPEN_WRITE_ONLY = 1
EsoDoom.FILE_OPEN_READ_WRITE = 2
EsoDoom.FILE_OPEN_ACCESS_MASK = 3
EsoDoom.FILE_OPEN_CREATE = 0x0200
EsoDoom.FILE_OPEN_TRUNCATE = 0x0400
EsoDoom.FILE_OPEN_APPEND = 0x0008
EsoDoom.FILE_SEEK_SET = 0
EsoDoom.FILE_SEEK_CURRENT = 1
EsoDoom.FILE_SEEK_END = 2
EsoDoom.FILE_SYSCALL_ERROR = -1
EsoDoom.SAVE_GAME_DIRECTORY_POINTER_ADDRESS = 0x4918a4
EsoDoom.SAVE_GAME_DIRECTORY_STRING_ADDRESS = 0x6a7f8
EsoDoom.KERNEL_STAT_SIZE = 128
EsoDoom.KERNEL_STAT_MODE_OFFSET = 16
EsoDoom.KERNEL_STAT_NLINK_OFFSET = 20
EsoDoom.KERNEL_STAT_SIZE_OFFSET = 48
EsoDoom.KERNEL_STAT_BLOCK_SIZE_OFFSET = 56
EsoDoom.STAT_MODE_REGULAR_FILE = 0x81a4
EsoDoom.STAT_MODE_CHARACTER_DEVICE = 0x2190
EsoDoom.STAT_BLOCK_SIZE = 1024
EsoDoom.SAVED_VARIABLES_STRING_LIMIT = 1999

local nextFileDescriptor = 3
local hexDigits = {}
for byteValue = 0, 255 do
    hexDigits[byteValue] = string.format("%02x", byteValue)
end

local function EncodeHex(binaryText)
    local hexParts = {}
    for characterIndex = 1, #binaryText do
        hexParts[characterIndex] = hexDigits[string.byte(binaryText, characterIndex)]
    end
    return table.concat(hexParts)
end

local function DecodeHex(hexText)
    if hexText == nil or hexText == "" then
        return ""
    end
    local binaryParts = {}
    local partIndex = 0
    for hexIndex = 1, #hexText - 1, 2 do
        partIndex = partIndex + 1
        binaryParts[partIndex] = string.char(tonumber(string.sub(hexText, hexIndex, hexIndex + 1), 16) or 0)
    end
    return table.concat(binaryParts)
end

local function EncodeSavedFile(binaryText)
    local hexText = EncodeHex(binaryText)
    local encodedChunks = {}
    local chunkIndex = 0
    for startIndex = 1, #hexText, EsoDoom.SAVED_VARIABLES_STRING_LIMIT do
        chunkIndex = chunkIndex + 1
        encodedChunks[chunkIndex] = string.sub(
            hexText,
            startIndex,
            startIndex + EsoDoom.SAVED_VARIABLES_STRING_LIMIT - 1
        )
    end
    if chunkIndex == 0 then
        encodedChunks[1] = ""
    end
    return encodedChunks
end

local function DecodeSavedFile(encodedFile)
    if type(encodedFile) == "string" then
        return DecodeHex(encodedFile)
    end
    if type(encodedFile) ~= "table" or encodedFile[1] == nil then
        return nil
    end
    local hexParts = {}
    local chunkIndex = 1
    while encodedFile[chunkIndex] ~= nil do
        hexParts[chunkIndex] = encodedFile[chunkIndex]
        chunkIndex = chunkIndex + 1
    end
    return DecodeHex(table.concat(hexParts))
end

local function NormalizeFileName(pathText)
    if pathText == nil or pathText == "" then
        return ""
    end
    local fileName = string.match(pathText, "([^/\\]+)$")
    return fileName or pathText
end

function EsoDoom.ReadGuestCString(cpu, address)
    local readByte = cpu.memory.readByte
    local characters = {}
    local offset = 0
    while offset < 512 do
        local byteValue = readByte(address + offset)
        if byteValue == 0 then
            break
        end
        characters[#characters + 1] = string.char(byteValue)
        offset = offset + 1
    end
    return table.concat(characters)
end

function EsoDoom.PersistVirtualFiles()
    local encodedFiles = {}
    for fileName, fileRecord in pairs(EsoDoom.virtualFiles) do
        encodedFiles[fileName] = EncodeSavedFile(fileRecord.data)
    end
    EsoDoom.savedVars.files = encodedFiles
end

function EsoDoom.LoadVirtualFiles()
    EsoDoom.virtualFiles = {}
    EsoDoom.openFiles = {}
    nextFileDescriptor = 3
    for fileName, encodedFile in pairs(EsoDoom.savedVars.files) do
        local fileData = DecodeSavedFile(encodedFile)
        if fileData ~= nil then
            EsoDoom.virtualFiles[fileName] =
            {
                data = fileData,
            }
        end
    end
end

function EsoDoom.InitializeSavedVars()
    EsoDoom.savedVars = ZO_SavedVars:NewAccountWide(
        EsoDoom.SAVED_VARIABLES_NAME,
        EsoDoom.SAVED_VARIABLES_VERSION,
        nil,
        {
            files = {},
        }
    )
    EsoDoom.LoadVirtualFiles()
end

function EsoDoom.InitializeGuestSaveGameDirectory(cpu)
    cpu.memory.writeDword(
        EsoDoom.SAVE_GAME_DIRECTORY_POINTER_ADDRESS,
        EsoDoom.SAVE_GAME_DIRECTORY_STRING_ADDRESS
    )
end

local function GetOrCreateVirtualFile(fileName)
    local fileRecord = EsoDoom.virtualFiles[fileName]
    if fileRecord == nil then
        fileRecord =
        {
            data = "",
        }
        EsoDoom.virtualFiles[fileName] = fileRecord
    end
    return fileRecord
end

function EsoDoom.OpenVirtualFile(pathText, openFlags)
    local fileName = NormalizeFileName(pathText)
    if fileName == "" then
        return EsoDoom.FILE_SYSCALL_ERROR
    end

    local accessMode = EsoDoom.BitAnd(openFlags, EsoDoom.FILE_OPEN_ACCESS_MASK)
    local shouldCreate = EsoDoom.BitAnd(openFlags, EsoDoom.FILE_OPEN_CREATE) ~= 0
    local shouldTruncate = EsoDoom.BitAnd(openFlags, EsoDoom.FILE_OPEN_TRUNCATE) ~= 0
    local shouldAppend = EsoDoom.BitAnd(openFlags, EsoDoom.FILE_OPEN_APPEND) ~= 0
    local fileRecord = EsoDoom.virtualFiles[fileName]

    if fileRecord == nil then
        if accessMode == EsoDoom.FILE_OPEN_READ_ONLY or not shouldCreate then
            return EsoDoom.FILE_SYSCALL_ERROR
        end
        fileRecord = GetOrCreateVirtualFile(fileName)
    end

    if shouldTruncate and accessMode ~= EsoDoom.FILE_OPEN_READ_ONLY then
        fileRecord.data = ""
    end

    local fileDescriptor = nextFileDescriptor
    nextFileDescriptor = nextFileDescriptor + 1
    local startPosition = 0
    if shouldAppend then
        startPosition = #fileRecord.data
    end
    EsoDoom.openFiles[fileDescriptor] =
    {
        fileName = fileName,
        position = startPosition,
        accessMode = accessMode,
        dirty = shouldTruncate,
    }
    return fileDescriptor
end

function EsoDoom.CloseVirtualFile(fileDescriptor)
    local openFile = EsoDoom.openFiles[fileDescriptor]
    if openFile == nil then
        return EsoDoom.FILE_SYSCALL_ERROR
    end
    EsoDoom.openFiles[fileDescriptor] = nil
    if openFile.dirty then
        EsoDoom.PersistVirtualFiles()
    end
    return 0
end

function EsoDoom.SeekVirtualFile(fileDescriptor, offset, whence)
    local openFile = EsoDoom.openFiles[fileDescriptor]
    if openFile == nil then
        return EsoDoom.FILE_SYSCALL_ERROR
    end
    local fileRecord = EsoDoom.virtualFiles[openFile.fileName]
    local fileLength = 0
    if fileRecord ~= nil then
        fileLength = #fileRecord.data
    end
    local nextPosition = openFile.position
    if whence == EsoDoom.FILE_SEEK_SET then
        nextPosition = offset
    elseif whence == EsoDoom.FILE_SEEK_CURRENT then
        nextPosition = openFile.position + offset
    elseif whence == EsoDoom.FILE_SEEK_END then
        nextPosition = fileLength + offset
    else
        return EsoDoom.FILE_SYSCALL_ERROR
    end
    if nextPosition < 0 then
        return EsoDoom.FILE_SYSCALL_ERROR
    end
    openFile.position = nextPosition
    return nextPosition
end

function EsoDoom.ReadVirtualFile(cpu, fileDescriptor, bufferAddress, byteCount)
    local openFile = EsoDoom.openFiles[fileDescriptor]
    if openFile == nil then
        return EsoDoom.FILE_SYSCALL_ERROR
    end
    local fileRecord = EsoDoom.virtualFiles[openFile.fileName]
    if fileRecord == nil then
        return 0
    end
    local availableCount = #fileRecord.data - openFile.position
    if availableCount < 0 then
        availableCount = 0
    end
    local readCount = byteCount
    if readCount > availableCount then
        readCount = availableCount
    end
    local writeByte = cpu.memory.writeByte
    for byteIndex = 0, readCount - 1 do
        local characterIndex = openFile.position + byteIndex + 1
        writeByte(bufferAddress + byteIndex, string.byte(fileRecord.data, characterIndex))
    end
    openFile.position = openFile.position + readCount
    return readCount
end

function EsoDoom.WriteVirtualFile(cpu, fileDescriptor, bufferAddress, byteCount)
    local openFile = EsoDoom.openFiles[fileDescriptor]
    if openFile == nil then
        return EsoDoom.FILE_SYSCALL_ERROR
    end
    if openFile.accessMode == EsoDoom.FILE_OPEN_READ_ONLY then
        return EsoDoom.FILE_SYSCALL_ERROR
    end
    local fileRecord = GetOrCreateVirtualFile(openFile.fileName)
    local readByte = cpu.memory.readByte
    local prefixText = string.sub(fileRecord.data, 1, openFile.position)
    if #prefixText < openFile.position then
        prefixText = prefixText .. string.rep("\0", openFile.position - #prefixText)
    end
    local writtenCharacters = {}
    for byteIndex = 0, byteCount - 1 do
        writtenCharacters[byteIndex + 1] = string.char(readByte(bufferAddress + byteIndex))
    end
    local writtenText = table.concat(writtenCharacters)
    local suffixStart = openFile.position + byteCount + 1
    local suffixText = ""
    if suffixStart <= #fileRecord.data then
        suffixText = string.sub(fileRecord.data, suffixStart)
    end
    fileRecord.data = prefixText .. writtenText .. suffixText
    openFile.position = openFile.position + byteCount
    openFile.dirty = true
    return byteCount
end

function EsoDoom.UnlinkVirtualFile(pathText)
    local fileName = NormalizeFileName(pathText)
    if fileName == "" or EsoDoom.virtualFiles[fileName] == nil then
        return EsoDoom.FILE_SYSCALL_ERROR
    end
    EsoDoom.virtualFiles[fileName] = nil
    EsoDoom.PersistVirtualFiles()
    return 0
end

local function WriteKernelStat(cpu, statAddress, modeValue, fileSize)
    local writeDword = cpu.memory.writeDword
    for byteOffset = 0, EsoDoom.KERNEL_STAT_SIZE - 4, 4 do
        writeDword(statAddress + byteOffset, 0)
    end
    writeDword(statAddress + EsoDoom.KERNEL_STAT_MODE_OFFSET, modeValue)
    writeDword(statAddress + EsoDoom.KERNEL_STAT_NLINK_OFFSET, 1)
    writeDword(statAddress + EsoDoom.KERNEL_STAT_SIZE_OFFSET, fileSize)
    writeDword(statAddress + EsoDoom.KERNEL_STAT_SIZE_OFFSET + 4, 0)
    writeDword(statAddress + EsoDoom.KERNEL_STAT_BLOCK_SIZE_OFFSET, EsoDoom.STAT_BLOCK_SIZE)
end

function EsoDoom.StatVirtualFile(cpu, fileDescriptor, statAddress)
    if fileDescriptor == 0 or fileDescriptor == 1 or fileDescriptor == 2 then
        WriteKernelStat(cpu, statAddress, EsoDoom.STAT_MODE_CHARACTER_DEVICE, 0)
        return 0
    end

    local openFile = EsoDoom.openFiles[fileDescriptor]
    if openFile == nil then
        return EsoDoom.FILE_SYSCALL_ERROR
    end

    local fileRecord = EsoDoom.virtualFiles[openFile.fileName]
    local fileSize = 0
    if fileRecord ~= nil then
        fileSize = #fileRecord.data
    end
    WriteKernelStat(cpu, statAddress, EsoDoom.STAT_MODE_REGULAR_FILE, fileSize)
    return 0
end

function EsoDoom.LinkVirtualFile(oldPathText, newPathText)
    local oldFileName = NormalizeFileName(oldPathText)
    local newFileName = NormalizeFileName(newPathText)
    local oldFileRecord = EsoDoom.virtualFiles[oldFileName]
    if oldFileName == "" or newFileName == "" or oldFileRecord == nil then
        return EsoDoom.FILE_SYSCALL_ERROR
    end
    EsoDoom.virtualFiles[newFileName] =
    {
        data = oldFileRecord.data,
    }
    EsoDoom.PersistVirtualFiles()
    return 0
end
