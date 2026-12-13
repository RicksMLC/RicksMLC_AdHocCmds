-- B42.23 overrides for RicksMLC_ChatIO.lua
require "RicksMLC_ChatIO"

function RicksMLC_ChatIO.InitBootFile()
	-- Initialise the boot file in the mod_storage folder, if it doesn't exist
	DebugLog.log(DebugType.Mod, "RicksMLC_ChatIO.InitBootFile()")
	local storage = getModStorage(RicksMLC_AdHocCmds.GetModName())
	if not storage:exists("boot.txt") then
		local bootFileReader = getModFileReader(RicksMLC_AdHocCmds.GetModName(), "./ChatIO/boot.txt", true)
		if not bootFileReader then 
			DebugLog.log(DebugType.Mod, "RicksMLC_ChatIO.InitBootFile() Error: Could not create file reader for boot.txt")
			return
		end

		local bootFileWriter = storage:writer("boot.txt")
		local line = bootFileReader:readLine()
		while line do
			bootFileWriter:println(line)
			line = bootFileReader:readLine()
		end
		bootFileWriter:close()
		bootFileReader:close()
	end
end

function RicksMLC_ChatIO:GetFileWriter()
	--DebugLog.log(DebugType.Mod, "RicksMLC_ChatIO42_23:GetFileWriter() modId: '" .. self.modName .. "' path: '" .. self.saveFilePath .. "'")
	local storage = getModStorage(self.modName)
	local luaFileWriter = storage:writer(self.saveFilePath) 
	return luaFileWriter
end

function RicksMLC_ChatIO:GetFileReader()
	--DebugLog.log(DebugType.Mod, "RicksMLC_ChatIO42_23:GetFileReader() modId: '" .. self.modName .. "' path: '" .. self.saveFilePath .. "'")
	local storage = getModStorage(self.modName)
	local luaFileReader = storage:reader(self.saveFilePath) 
	return luaFileReader
end

function RicksMLC_ChatIO:writeln(luaFileWriter, line)
	luaFileWriter:write(line .. "\n")
end

function RicksMLC_ChatIO:RevealModWriterPath()
	--DebugLog.log(DebugType.Mod, "RicksMLC_ChatIO:Load() Writing debug_path.txt file to the getModFileWriter path")
	local storage = getModStorage(self.modName)
	local debugFileWriter = storage:writer("reveal_path.txt")
	debugFileWriter:write("modId: '" .. self.modName .. "'" .. "\n")
	debugFileWriter:close()
	written = true
end