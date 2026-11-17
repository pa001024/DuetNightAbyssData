require("Unlua")
require("Const")
local M = Class()

function M:Initialize_Lua()
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local IsTakeRecorder = GameInstance.IsTakeRecorderCapturing or GameInstance.IsTakeRecorderRendering
  if IsTakeRecorder then
    self:DisableOptParams_TR()
  else
    self:InitOptParams()
  end
end

function M:DisableOptParams_TR()
  self.bEnableBalanceTickOpt = false
  self.bEnableNoneDynamicShadowNumOpt = false
  self.bEnableAnimBudget = true
  self.bIgnoreCompletionTimeMs = true
end

function M:InitOptParams()
  if CommonUtils.GetRuntimePlatform(self) == CommonConst.CLIENT_DEVICE_TYPE.MOBILE then
    self.UnitBudgetTickFrameCounter = 15
  else
    self.UnitBudgetTickFrameCounter = 12
  end
  self.bEnableBalanceTickOpt = true
  self.bDynamicShadowDebug = false
  local PlatformName = string.lower(UE4.UUIFunctionLibrary.GetDevicePlatformName(self))
  if PlatformName == CommonConst.CHANNEL_OS.ANDROID then
    self.bEnableAnimBudget = true
  else
    self.bEnableAnimBudget = true
  end
  self.bIgnoreCompletionTimeMs = true
  if PlatformName == CommonConst.CHANNEL_OS.ANDROID or PlatformName == CommonConst.CHANNEL_OS.IOS then
    self.bEnableNoneDynamicShadowNumOpt = false
  else
    self.bEnableNoneDynamicShadowNumOpt = false
  end
  if PlatformName == CommonConst.CHANNEL_OS.ANDROID then
    self.bUnitBudgetTickFrameLimit = false
    self.RefreshUnitBudgetTickCount = 3
  else
    self.bUnitBudgetTickFrameLimit = false
  end
  if PlatformName == CommonConst.CHANNEL_OS.ANDROID then
    self.bEnableAnimCache = true
  else
    self.bEnableAnimCache = true
  end
  if PlatformName == CommonConst.CHANNEL_OS.ANDROID then
    self.bEnableRegionUseUnitBudgetOptmization = true
  else
    self.bEnableRegionUseUnitBudgetOptmization = true
  end
  self.bEnableRegionUseUnitBudget_StaticCreator = true
  self.StaticCreatorUnitBudgetControlDist = 3000
end

function M:SetEnableAnimCache(bEnable)
  self.bEnableAnimCache = bEnable
end

return M
