require("Unlua")
require("Const")
local M = Class()

function M:Initialize_Lua()
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local IsTakeRecorder = GameInstance and (GameInstance.IsTakeRecorderCapturing or GameInstance.IsTakeRecorderRendering)
  if IsTakeRecorder then
    self.bEnableMeshLODBiasOpt = false
    return
  end
  local PlatformName = string.lower(UE4.UUIFunctionLibrary.GetDevicePlatformName(self))
  if PlatformName == CommonConst.CHANNEL_OS.ANDROID or PlatformName == CommonConst.CHANNEL_OS.IOS then
    self.bEnableMeshLODBiasOpt = true
  else
    self.bEnableMeshLODBiasOpt = false
  end
end

function M:GetPlayerHighMeshLODIDConfig()
  return {
    1502,
    1503,
    1504,
    1801,
    2101,
    2401,
    3101,
    3102,
    4102,
    4201,
    4301,
    5101,
    5301
  }
end

return M
