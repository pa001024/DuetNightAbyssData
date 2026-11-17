if not UE4 then
  return {
    Commands = {},
    Methods = {}
  }
end
local LoaderFileName = "gmcommandloader.lua"
local ModulePathPrefix = "BluePrints.Client.GMCommands."

local function CompareNames(Left, Right)
  local LowerLeft = string.lower(Left)
  local LowerRight = string.lower(Right)
  if LowerLeft == LowerRight then
    return Left < Right
  end
  return LowerLeft < LowerRight
end

local function GetBusinessGMFileNames()
  local Directory = UE4.UKismetSystemLibrary.GetProjectContentDirectory() .. "Script/BluePrints/Client/GMCommands/"
  local FileNames = TArray("")
  local bSuccess = UE4.URuntimeCommonFunctionLibrary.GetAllFileNamesInDic(Directory, FileNames)
  assert(bSuccess, string.format("GM扩展目录不存在或枚举失败: %s", Directory))
  local BusinessGMFileNames = {}
  for Index = 1, FileNames:Length() do
    local FilePath = string.gsub(FileNames:GetRef(Index), "\\", "/")
    local FileName = string.match(FilePath, "([^/]+)$")
    local LowerFileName = FileName and string.lower(FileName)
    if LowerFileName and string.sub(LowerFileName, -4) == ".lua" and LowerFileName ~= LoaderFileName then
      table.insert(BusinessGMFileNames, FileName)
    end
  end
  table.sort(BusinessGMFileNames, CompareNames)
  assert(#BusinessGMFileNames > 0, string.format("GM扩展目录中未发现业务Lua文件: %s", Directory))
  return BusinessGMFileNames
end

local Extensions = {
  Commands = {},
  Methods = {}
}
local RegisteredCommands = {}
for _, FileName in ipairs(GetBusinessGMFileNames()) do
  local ModuleName = ModulePathPrefix .. string.sub(FileName, 1, -5)
  local bSuccess, Module = pcall(require, ModuleName)
  assert(bSuccess, string.format("加载GM扩展模块失败: %s, %s", ModuleName, tostring(Module)))
  assert(type(Module) == "table", string.format("GM扩展模块必须返回table: %s", ModuleName))
  local CommandNames = {}
  for CommandName in pairs(Module) do
    assert("string" == type(CommandName), string.format("GM扩展模块包含非字符串指令名: %s", ModuleName))
    table.insert(CommandNames, CommandName)
  end
  table.sort(CommandNames, CompareNames)
  for _, CommandName in ipairs(CommandNames) do
    local Function = Module[CommandName]
    assert(type(Function) == "function", string.format("GM扩展指令%s的处理函数不是function", CommandName))
    local UpperCommandName = string.upper(CommandName)
    assert(nil == RegisteredCommands[UpperCommandName], string.format("GM扩展指令冲突: %s", CommandName))
    RegisteredCommands[UpperCommandName] = true
    Extensions.Commands[CommandName] = CommandName
    Extensions.Methods[CommandName] = Function
  end
end
return Extensions
