local SettingUtils = {}
local EMCache = require("EMCache.EMCache")
local FIRST_OPEN_LAYOUT_PLAN_03_KEY = "FirstOpenLayoutPlan03"
SettingUtils.ContentPerformanceList = {
  [1] = 0,
  [2] = 1,
  [3] = 2,
  [4] = 3,
  [5] = 4
}
local bPerformanceInitDone = false
local StartupPerformanceTier

local function IsValidPerformanceTier(Level)
  return type(Level) == "number" and Level >= 0 and Level <= 4 and 0 == Level % 1
end

local function IsPerformanceInitReady()
  if not GWorld or not GWorld.GameInstance then
    return false
  end
  local SubSystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(GWorld.GameInstance, UPerformanceSubSystem:StaticClass())
  return nil ~= SubSystem
end

local function FinishCustomTierMigration(BaseTier)
  local PlatformName = UE4.UUIFunctionLibrary.GetDevicePlatformName(GWorld.GameInstance)
  local PlatformData = DataMgr.PlatformPerformance and DataMgr.PlatformPerformance[PlatformName]
  local LevelId = PlatformData and PlatformData[SettingUtils.ScalabilityToPerformanceKey[BaseTier]]
  local LevelData = LevelId and DataMgr.PerformanceLevel and DataMgr.PerformanceLevel[LevelId]
  if not LevelData then
    return false
  end
  if SettingUtils.IsMobileGraphicsPlatform() then
    return true
  end
  if EMCache:Get("WaterQuality") == nil and LevelData.WaterQuality ~= nil then
    SettingUtils.SaveEMCache("WaterQuality", nil, LevelData.WaterQuality + 1)
  end
  if nil == EMCache:Get("FoliageQuality") and nil ~= LevelData.FoliageEnhanced then
    SettingUtils.SaveEMCache("FoliageQuality", nil, LevelData.FoliageEnhanced)
  end
  local SRType = EMCache:Get("UpscalingMethodValue")
  local QualityMode = EMCache:Get("QualityModeValue")
  if nil == SRType and nil == QualityMode then
    if not SettingUtils.IsSuperResolutionManagerReady() then
      return false
    end
    local Tier = LevelData.SuperResolutionQuality
    local RenderingValue = EMCache:Get("RenderingValue") or 100
    local SelectedType, SelectedQuality, OptionId
    if type(Tier) == "number" and Tier >= 1 and Tier <= 3 and 100 == RenderingValue then
      if URuntimeCommonFunctionLibrary.IsDLSSSupported() and USRMBlueprintLibrary.IsSRTypeAvailable(ESuperResolutionType.DLSS) then
        SelectedType, SelectedQuality, OptionId = ESuperResolutionType.DLSS, 7 - Tier, 2
      elseif USRMBlueprintLibrary.IsSRTypeAvailable(ESuperResolutionType.FSR) then
        SelectedType, SelectedQuality, OptionId = ESuperResolutionType.FSR, 5 - Tier, 3
      elseif USRMBlueprintLibrary.IsSRTypeAvailable(ESuperResolutionType.XeSS) then
        SelectedType, SelectedQuality, OptionId = ESuperResolutionType.XeSS, Tier + 1, 4
      end
    end
    if nil ~= SelectedType then
      URuntimeCommonFunctionLibrary.SetAntiAliasingMethodType(2)
      USRMBlueprintLibrary.SetSRTypeAndQuality(SelectedType, SelectedQuality)
      SettingUtils.SaveEMCache("UpscalingMethod", nil, OptionId)
      SettingUtils.SaveEMCache("UpscalingMethodValue", nil, SelectedType)
      SettingUtils.SaveEMCache("QualityMode", nil, 5 - Tier)
      SettingUtils.SaveEMCache("QualityModeValue", nil, SelectedQuality)
      SettingUtils.SaveEMCache("AntiAliasing", nil, 2)
    else
      SettingUtils.DisableSuperResolution("CustomTierMigration")
      local CachedAA = EMCache:Get("AntiAliasing")
      if nil ~= CachedAA then
        URuntimeCommonFunctionLibrary.SetAntiAliasingMethodType(CachedAA)
      end
    end
  elseif nil ~= SRType and nil ~= QualityMode and SettingUtils.IsSuperResolutionManagerReady() and SRType ~= ESuperResolutionType.Default and 100 == (EMCache:Get("RenderingValue") or 100) and USRMBlueprintLibrary.IsSRTypeAvailable(SRType) then
    URuntimeCommonFunctionLibrary.SetAntiAliasingMethodType(2)
    USRMBlueprintLibrary.SetSRTypeAndQuality(SRType, QualityMode)
    SettingUtils.SaveEMCache("AntiAliasing", nil, 2)
  end
  return true
end

function SettingUtils.InitPerformanceSetting()
  if bPerformanceInitDone then
    return
  end
  if not IsPerformanceInitReady() then
    return
  end
  local bIsMobile = SettingUtils.IsMobileGraphicsPlatform()
  local bOverallApplied, MigratedBaseTier = SettingUtils.InitGameOverallPerformance()
  if not bOverallApplied then
    return
  end
  SettingUtils.InitGameMaxFPS()
  if bIsMobile then
    SettingUtils.ApplyMobileHDRSettings()
  end
  if nil ~= MigratedBaseTier then
    if not FinishCustomTierMigration(MigratedBaseTier) then
      return
    end
    EMCache:Set("CustomBaseTier", MigratedBaseTier)
  end
  bPerformanceInitDone = true
end

function SettingUtils.InitGameOverallPerformance()
  local OptionName = "OverallPreset"
  local GameOverallPerformanceCache = EMCache:Get(OptionName)
  local NowGameOverallPerformance = GWorld.GameInstance:GetOverallScalabilityLevel()
  if nil == StartupPerformanceTier and IsValidPerformanceTier(NowGameOverallPerformance) then
    StartupPerformanceTier = NowGameOverallPerformance
  end
  DebugPrint("-----jzn---InitGameOverallPerformance-----", GameOverallPerformanceCache, NowGameOverallPerformance)
  local bOverallApplied = false
  local MigratedBaseTier
  if nil ~= GameOverallPerformanceCache then
    if GameOverallPerformanceCache ~= CommonConst.OverallPerformanceCustom and not IsValidPerformanceTier(GameOverallPerformanceCache) then
      return false
    end
    GWorld.GameInstance:SetScalabilityLevel(GameOverallPerformanceCache)
    EventManager:FireEvent(EventID.OnOverallPresetChanged, GameOverallPerformanceCache)
    if GameOverallPerformanceCache == CommonConst.OverallPerformanceCustom then
      local BaseTier = SettingUtils.GetCustomBaseTier()
      if nil ~= BaseTier then
        bOverallApplied = SettingUtils.SetPlatformPerformanceLevel(BaseTier, false)
        GWorld.GameInstance:SetScalabilityLevel(CommonConst.OverallPerformanceCustom)
        if bOverallApplied and not IsValidPerformanceTier(EMCache:Get("CustomBaseTier")) then
          MigratedBaseTier = BaseTier
        end
      end
      SettingUtils.InitContentPerformanceCache()
      SettingUtils.InitGameUserSettingsCache()
      SettingUtils.InitConsoleVariableCache()
      SettingUtils.InitSuperResolutionCache()
      SettingUtils.InitFoliageEnhancedCache()
      SettingUtils.InitWaterQualityCache()
    else
      bOverallApplied = SettingUtils.SetPlatformPerformanceLevel(GameOverallPerformanceCache, true)
    end
  else
    local DefaultTier = IsValidPerformanceTier(NowGameOverallPerformance) and NowGameOverallPerformance or StartupPerformanceTier
    if nil ~= DefaultTier then
      bOverallApplied = SettingUtils.SetPlatformPerformanceLevel(DefaultTier, true)
      if bOverallApplied then
        EMCache:Set(OptionName, DefaultTier)
        EventManager:FireEvent(EventID.OnOverallPresetChanged, DefaultTier)
        GameOverallPerformanceCache = DefaultTier
      end
    end
  end
  if not bOverallApplied then
    return false
  end
  SettingUtils.InitMobileResolution(GameOverallPerformanceCache or NowGameOverallPerformance)
  SettingUtils.InitRealtimeSunlight(GameOverallPerformanceCache or NowGameOverallPerformance)
  SettingUtils.InitAntiAliasingCache(GameOverallPerformanceCache or NowGameOverallPerformance)
  return bOverallApplied, MigratedBaseTier
end

SettingUtils.ScalabilityToPerformanceKey = {
  [0] = "VeryLow",
  [1] = "Low",
  [2] = "Medium",
  [3] = "High",
  [4] = "VeryHigh"
}

function SettingUtils.IsSuperResolutionManagerReady()
  return ESuperResolutionType ~= nil and nil ~= ESuperResolutionType.Default and nil ~= ESuperResolutionType.DLSS and nil ~= ESuperResolutionType.FSR and nil ~= ESuperResolutionType.XeSS and nil ~= USRMBlueprintLibrary and nil ~= USRMBlueprintLibrary.GetActiveSRTypeAndQualityMode and nil ~= USRMBlueprintLibrary.IsSRTypeAvailable and nil ~= USRMBlueprintLibrary.SetSRTypeAndQuality
end

function SettingUtils.GetActiveSuperResolutionState()
  if USRMBlueprintLibrary and USRMBlueprintLibrary.GetActiveSRTypeAndQualityMode then
    local bOk, State = pcall(function()
      return USRMBlueprintLibrary.GetActiveSRTypeAndQualityMode()
    end)
    if bOk and State then
      return State
    end
  end
  return {SRType = 0, QualityMode = 0}
end

function SettingUtils.IsSuperResolutionActive()
  local State = SettingUtils.GetActiveSuperResolutionState()
  if State.SRType ~= nil and 0 ~= State.SRType then
    return true
  end
  return URuntimeCommonFunctionLibrary.IsDLSSSupported() and UDLSSLibrary and UDLSSLibrary.GetDLSSMode and 0 ~= UDLSSLibrary.GetDLSSMode()
end

function SettingUtils.ResetRenderingForSuperResolution(Context)
  if CommonUtils.GetDeviceTypeByPlatformName(GWorld.GameInstance) == "Mobile" then
    return
  end
  UE4.UKismetSystemLibrary.ExecuteConsoleCommand(GWorld.GameInstance, "r.ScreenPercentage 100", nil)
  SettingUtils.SaveEMCache("Rendering", nil, 2)
  SettingUtils.SaveEMCache("RenderingValue", nil, 100)
end

function SettingUtils.DisableSuperResolution(Context)
  if SettingUtils.IsSuperResolutionManagerReady() then
    USRMBlueprintLibrary.SetSRTypeAndQuality(ESuperResolutionType.Default, 0)
  end
  if URuntimeCommonFunctionLibrary.IsDLSSSupported() and UDLSSLibrary and UDLSSLibrary.GetDLSSMode and UDLSSLibrary.SetDLSSMode and 0 ~= UDLSSLibrary.GetDLSSMode() then
    UDLSSLibrary.SetDLSSMode(0)
  end
  SettingUtils.SaveEMCache("UpscalingMethod", nil, 1)
  if ESuperResolutionType and ESuperResolutionType.Default ~= nil then
    SettingUtils.SaveEMCache("UpscalingMethodValue", nil, ESuperResolutionType.Default)
  end
  SettingUtils.SaveEMCache("QualityMode", nil, 0)
  SettingUtils.SaveEMCache("QualityModeValue", nil, 0)
end

function SettingUtils.SetPlatformPerformanceLevel(ScalabilityLevel, bSyncOverrideCache)
  if not IsValidPerformanceTier(ScalabilityLevel) then
    return false
  end
  local DevicePlatformName = UE4.UUIFunctionLibrary.GetDevicePlatformName(GWorld.GameInstance)
  local LevelKey = SettingUtils.ScalabilityToPerformanceKey[ScalabilityLevel]
  if not LevelKey then
    return false
  end
  local PlatformData = DataMgr.PlatformPerformance[DevicePlatformName]
  if not PlatformData then
    return false
  end
  local PerformanceLevelId = PlatformData[LevelKey]
  if nil == PerformanceLevelId then
    return false
  end
  local SubSystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(GWorld.GameInstance, UPerformanceSubSystem:StaticClass())
  if SubSystem then
    if bSyncOverrideCache then
      SettingUtils.ResetRenderingForSuperResolution("SetPlatformPerformanceLevel:" .. tostring(ScalabilityLevel))
    end
    SubSystem:SetPerformanceLevel(PerformanceLevelId)
    if SubSystem:GetPerformanceLevel() ~= PerformanceLevelId then
      return false
    end
    GWorld.GameInstance:SetScalabilityLevel(ScalabilityLevel)
    if bSyncOverrideCache then
      SettingUtils.SyncTierDrivenOverrideCache(PerformanceLevelId)
      if CommonUtils.GetDeviceTypeByPlatformName(GWorld.GameInstance) == "PC" then
        local GameUserSettings = UE4.UGameUserSettings:GetGameUserSettings()
        if GameUserSettings then
          SettingUtils.SaveEMCache("GameUserSettings", "AntiAliasingQuality", GameUserSettings:GetAntiAliasingQuality())
        end
      end
      if SettingUtils.IsMobileGraphicsPlatform() then
        SettingUtils.InitMobileResolution(ScalabilityLevel)
        SettingUtils.ApplyMobileHDRSettings()
      end
    end
    return true
  else
    return false
  end
end

function SettingUtils.SyncSuperResolutionOverrideCache(LevelData)
  local QualityTier = LevelData and LevelData.SuperResolutionQuality
  if nil == QualityTier or QualityTier < 0 then
    return
  end
  if CommonUtils.GetDeviceTypeByPlatformName(GWorld.GameInstance) == "Mobile" then
    return
  end
  if not SettingUtils.IsSuperResolutionManagerReady() then
    return
  end
  local State = SettingUtils.GetActiveSuperResolutionState()
  local SRType = State.SRType
  local QualityMode = State.QualityMode or State.Quality or 0
  local DefaultType = ESuperResolutionType.Default
  if nil == SRType or SRType == DefaultType then
    SettingUtils.SaveEMCache("UpscalingMethod", nil, 1)
    SettingUtils.SaveEMCache("UpscalingMethodValue", nil, DefaultType)
    SettingUtils.SaveEMCache("QualityMode", nil, 0)
    SettingUtils.SaveEMCache("QualityModeValue", nil, 0)
    return
  end
  local TypeToOptionId = {
    [ESuperResolutionType.DLSS] = 2,
    [ESuperResolutionType.FSR] = 3,
    [ESuperResolutionType.XeSS] = 4
  }
  local QualityToOptionId = {
    [ESuperResolutionType.DLSS] = {
      [1] = 1,
      [2] = 5,
      [4] = 2,
      [5] = 3,
      [6] = 4
    },
    [ESuperResolutionType.FSR] = {
      [1] = 1,
      [2] = 2,
      [3] = 3,
      [4] = 4,
      [5] = 5
    },
    [ESuperResolutionType.XeSS] = {
      [5] = 1,
      [4] = 2,
      [3] = 3,
      [2] = 4,
      [1] = 5
    }
  }
  local UpscalingOptionId = TypeToOptionId[SRType]
  local QualityOptionId = QualityToOptionId[SRType] and QualityToOptionId[SRType][QualityMode]
  if not UpscalingOptionId or not QualityOptionId then
    return
  end
  SettingUtils.SaveEMCache("UpscalingMethod", nil, UpscalingOptionId)
  SettingUtils.SaveEMCache("UpscalingMethodValue", nil, SRType)
  SettingUtils.SaveEMCache("QualityMode", nil, QualityOptionId)
  SettingUtils.SaveEMCache("QualityModeValue", nil, QualityMode)
end

function SettingUtils.SyncTierDrivenOverrideCache(PerformanceLevelId)
  local LevelData = DataMgr.PerformanceLevel and DataMgr.PerformanceLevel[PerformanceLevelId]
  if not LevelData then
    return
  end
  if LevelData.WaterQuality ~= nil then
    SettingUtils.SaveEMCache("WaterQuality", nil, LevelData.WaterQuality + 1)
  end
  if nil ~= LevelData.FoliageEnhanced then
    SettingUtils.SaveEMCache("FoliageQuality", nil, LevelData.FoliageEnhanced)
  end
  if nil ~= LevelData.RealtimeSunlight then
    SettingUtils.SaveEMCache("RealtimeSunlight", nil, 0 == LevelData.RealtimeSunlight)
  end
  SettingUtils.SyncSuperResolutionOverrideCache(LevelData)
  if SettingUtils.IsMobileGraphicsPlatform() and type(LevelData.MobileHDR) == "boolean" then
    SettingUtils.SyncMobileHDRPresetCache(LevelData.MobileHDR)
  end
  if nil ~= LevelData.DLSS and LevelData.DLSS > 0 and CommonUtils.GetDeviceTypeByPlatformName(GWorld.GameInstance) ~= "Mobile" and URuntimeCommonFunctionLibrary.IsDLSSSupported() then
    SettingUtils.SaveEMCache("UpscalingMethod", nil, 2)
    SettingUtils.SaveEMCache("UpscalingMethodValue", nil, ESuperResolutionType.DLSS)
    local QualityModeOptionIdMap = {
      [1] = 4,
      [2] = 3,
      [3] = 2
    }
    local QualityModeValueMap = {
      [1] = 6,
      [2] = 5,
      [3] = 4
    }
    SettingUtils.SaveEMCache("QualityMode", nil, QualityModeOptionIdMap[LevelData.DLSS])
    SettingUtils.SaveEMCache("QualityModeValue", nil, QualityModeValueMap[LevelData.DLSS])
  end
  local DeviceType = CommonUtils.GetDeviceTypeByPlatformName(GWorld.GameInstance)
  if "Mobile" == DeviceType then
    local GameInstance = GWorld.GameInstance
    if GameInstance then
      local ScalabilityLevel = GameInstance:GetOverallScalabilityLevel()
      if ScalabilityLevel >= 0 and ScalabilityLevel < 5 then
        local MobileResolutionOptionId = ScalabilityLevel + 1
        SettingUtils.SaveEMCache("MobileResolution", nil, MobileResolutionOptionId)
      end
    end
  end
end

function SettingUtils.RecordCustomBaseTier()
  local NowLevel = GWorld.GameInstance:GetOverallScalabilityLevel()
  if NowLevel ~= CommonConst.OverallPerformanceCustom and nil ~= NowLevel and NowLevel >= 0 then
    EMCache:Set("CustomBaseTier", NowLevel)
  end
end

function SettingUtils.EnterCustomTier()
  SettingUtils.RecordCustomBaseTier()
  SettingUtils.SaveEMCache("OverallPreset", nil, CommonConst.OverallPerformanceCustom)
  GWorld.GameInstance.SetOverallScalabilityLevelSimple(CommonConst.OverallPerformanceCustom)
end

function SettingUtils.GetCustomBaseTier()
  local BaseTier = EMCache:Get("CustomBaseTier")
  if IsValidPerformanceTier(BaseTier) then
    return BaseTier
  end
  local GameUserSettings = UE4.UGameUserSettings:GetGameUserSettings()
  if GameUserSettings then
    local InferredLevel = GameUserSettings:GetOverallScalabilityLevel()
    if IsValidPerformanceTier(InferredLevel) then
      return InferredLevel
    end
  end
  return StartupPerformanceTier
end

local function GetMobileSwitchDefault(OptionName)
  local OptionInfo = DataMgr.Option[OptionName]
  return (OptionInfo.DefaultValueM or OptionInfo.DefaultValue) == "True"
end

local function GetMobileHDRSubSwitchDefault(OptionName, bEnabled)
  local OptionInfo = DataMgr.Option[OptionName]
  local DefaultValues = OptionInfo.MobileSubOptionDefaultValue or OptionInfo.SubOptionDefaultValue
  return 2 == DefaultValues[SettingUtils.GetUpValueByValueType(bEnabled)]
end

function SettingUtils.IsMobileGraphicsPlatform(WorldContext)
  if UUCloudGameInstanceSubsystem and UUCloudGameInstanceSubsystem.IsCloudGame() then
    return false
  end
  local Context = WorldContext or GWorld and GWorld.GameInstance
  return nil ~= Context and CommonUtils.GetDeviceTypeByPlatformName(Context) == "Mobile"
end

function SettingUtils.GetMobileHDRTierDefault()
  if not SettingUtils.IsMobileGraphicsPlatform() then
    return nil
  end
  local GameInstance = GWorld.GameInstance
  local ScalabilityLevel = EMCache:Get("OverallPreset")
  if bPerformanceInitDone or nil == ScalabilityLevel then
    ScalabilityLevel = GameInstance:GetOverallScalabilityLevel()
  end
  if ScalabilityLevel == CommonConst.OverallPerformanceCustom then
    ScalabilityLevel = SettingUtils.GetCustomBaseTier()
  end
  local LevelKey = SettingUtils.ScalabilityToPerformanceKey[ScalabilityLevel]
  if not LevelKey then
    return nil
  end
  local PlatformName = UE4.UUIFunctionLibrary.GetDevicePlatformName(GameInstance)
  local PlatformData = DataMgr.PlatformPerformance and DataMgr.PlatformPerformance[PlatformName]
  local PerformanceLevelId = PlatformData and PlatformData[LevelKey]
  local LevelData = PerformanceLevelId and DataMgr.PerformanceLevel and DataMgr.PerformanceLevel[PerformanceLevelId]
  if LevelData and type(LevelData.MobileHDR) == "boolean" then
    return LevelData.MobileHDR
  end
  return nil
end

function SettingUtils.SyncMobileHDRPresetCache(bEnabled)
  SettingUtils.SaveEMCache("MobileHDR", nil, bEnabled)
  for _, OptionName in ipairs(DataMgr.Option.MobileHDR.SubOptionList) do
    SettingUtils.SaveEMCache(OptionName, nil, GetMobileHDRSubSwitchDefault(OptionName, bEnabled))
  end
end

function SettingUtils.GetMobileGraphicsSettings()
  local Settings = {
    MobileHDR = EMCache:Get("MobileHDR")
  }
  if type(Settings.MobileHDR) ~= "boolean" then
    Settings.MobileHDR = SettingUtils.GetMobileHDRTierDefault()
    if Settings.MobileHDR == nil then
      Settings.MobileHDR = GetMobileSwitchDefault("MobileHDR")
    end
  end
  local bIsMobile = SettingUtils.IsMobileGraphicsPlatform()
  for _, OptionName in ipairs(DataMgr.Option.MobileHDR.SubOptionList) do
    local Value = EMCache:Get(OptionName)
    if "AntiAliasingBloom" == OptionName and type(Value) ~= "boolean" then
      Value = EMCache:Get("ScreenBloom")
    end
    if type(Value) ~= "boolean" then
      if bIsMobile then
        Value = GetMobileHDRSubSwitchDefault(OptionName, Settings.MobileHDR)
      else
        Value = GetMobileSwitchDefault(OptionName)
      end
    end
    Settings[OptionName] = Value
  end
  return Settings
end

function SettingUtils.IsMobileTAAEnabled()
  local Settings = SettingUtils.GetMobileGraphicsSettings()
  return Settings.MobileHDR and Settings.AntiAliasingMobile
end

function SettingUtils.GetMobileUpscalingSettings()
  local Types = {
    ESuperResolutionType.Default,
    ESuperResolutionType.MobileFSR,
    ESuperResolutionType.GSR
  }
  local OptionInfo = DataMgr.Option.UpscalingMethod
  local OptionId = EMCache:Get("UpscalingMethod")
  if not Types[OptionId] then
    OptionId = tonumber(OptionInfo.DefaultValueM)
  end
  local QualityInfo = DataMgr.Option.QualityMode
  local DefaultQuality = QualityInfo.MobileSubOptionDefaultValue[2]
  local QualityId = EMCache:Get("QualityMode")
  if type(QualityId) ~= "number" or QualityId < 1 or QualityId > 4 or 0 ~= QualityId % 1 then
    QualityId = DefaultQuality
  end
  return OptionId, Types[OptionId], QualityId, QualityId - 1
end

function SettingUtils.SaveMobileGraphicsOption(WorldContext, OptionName, Value)
  if not SettingUtils.IsMobileGraphicsPlatform(WorldContext) then
    return false
  end
  local Settings = SettingUtils.GetMobileGraphicsSettings()
  local bUpscaling = "UpscalingMethod" == OptionName or "QualityMode" == OptionName
  local OldValue = Settings[OptionName]
  if bUpscaling then
    local OptionId, _, QualityId = SettingUtils.GetMobileUpscalingSettings()
    if not (Settings.MobileHDR and Settings.AntiAliasingMobile) or "QualityMode" == OptionName and (1 == OptionId or 0 == Value) then
      return false
    end
    OldValue = "UpscalingMethod" == OptionName and OptionId or QualityId
  elseif "MobileHDR" ~= OptionName and not Settings.MobileHDR then
    return false
  end
  if OldValue == Value then
    return false
  end
  if "MobileHDR" == OptionName then
    SettingUtils.SyncMobileHDRPresetCache(Value)
  else
    SettingUtils.SaveEMCache(OptionName, nil, Value)
  end
  if GWorld.GameInstance:GetOverallScalabilityLevel() ~= CommonConst.OverallPerformanceCustom then
    SettingUtils.EnterCustomTier()
  else
    SettingUtils.SaveEMCache("OverallPreset", nil, CommonConst.OverallPerformanceCustom)
  end
  SettingUtils.ApplyMobileHDRSettings(WorldContext)
  return true
end

function SettingUtils.ResetMobileGraphicsSettings(WorldContext)
  local bTierHDR = SettingUtils.GetMobileHDRTierDefault()
  if nil == bTierHDR then
    bTierHDR = GetMobileSwitchDefault("MobileHDR")
  end
  SettingUtils.SyncMobileHDRPresetCache(bTierHDR)
  return SettingUtils.ApplyMobileHDRSettings(WorldContext)
end

function SettingUtils.ResetMobileUpscalingSettings(WorldContext)
  SettingUtils.SaveEMCache("UpscalingMethod", nil, tonumber(DataMgr.Option.UpscalingMethod.DefaultValueM))
  SettingUtils.SaveEMCache("QualityMode", nil, DataMgr.Option.QualityMode.MobileSubOptionDefaultValue[2])
  SettingUtils.ApplyMobileHDRSettings(WorldContext)
end

function SettingUtils.ApplyMobileHDRSettings(WorldContext)
  if not SettingUtils.IsMobileGraphicsPlatform(WorldContext) then
    return
  end
  local Settings = SettingUtils.GetMobileGraphicsSettings()
  local bUseTAA = Settings.MobileHDR and Settings.AntiAliasingMobile
  if bUseTAA then
    URuntimeCommonFunctionLibrary.SetAntiAliasingMethodType(2)
  end
  local OptionId, SRType, QualityId, QualityValue = SettingUtils.GetMobileUpscalingSettings()
  if bUseTAA and USRMBlueprintLibrary and not USRMBlueprintLibrary.IsSRTypeAvailable(SRType) then
    OptionId, SRType = 1, ESuperResolutionType.Default
  end
  SettingUtils.SaveEMCache("UpscalingMethod", nil, OptionId)
  SettingUtils.SaveEMCache("QualityMode", nil, QualityId)
  SettingUtils.SaveEMCache("UpscalingMethodValue", nil, SRType)
  SettingUtils.SaveEMCache("QualityModeValue", nil, QualityValue)
  if not bUseTAA then
    SRType, QualityValue = ESuperResolutionType.Default, 0
  end
  if USRMBlueprintLibrary then
    USRMBlueprintLibrary.SetSRTypeAndQuality(SRType, SRType == ESuperResolutionType.Default and 0 or QualityValue)
  end
  if not bUseTAA then
    URuntimeCommonFunctionLibrary.SetAntiAliasingMethodType(0)
  end
  local bUseBloom = Settings.MobileHDR and Settings.AntiAliasingBloom
  URuntimeCommonFunctionLibrary.SetConsoleVariableIntValue("r.Mobile.BloomEnable", bUseBloom and 1 or 0, 3)
  for OptionName, Value in pairs(Settings) do
    SettingUtils.SaveEMCache(OptionName, nil, Value)
  end
  EventManager:FireEvent(EventID.OnSwitchAntiAliasing, Settings.MobileHDR and Settings.AntiAliasingMobile and 2 or 0)
  return Settings
end

function SettingUtils.InitAntiAliasingCache(GameOverallPerformance)
  if SettingUtils.IsMobileGraphicsPlatform() then
    SettingUtils.ApplyMobileHDRSettings()
    return
  end
  local OptionName = "AntiAliasing"
  local NowAntiAliasing = URuntimeCommonFunctionLibrary.GetAntiAliasingMethodType()
  local AntiAliasingCache = EMCache:Get(OptionName) or NowAntiAliasing
  local AntiAliasingList
  if nil == GameOverallPerformance then
    GameOverallPerformance = -1
  end
  AntiAliasingList = {
    [-1] = AntiAliasingCache,
    [0] = 2,
    [1] = 2,
    [2] = 4,
    [3] = 4,
    [4] = 4
  }
  local InitAntiAliasing = AntiAliasingList[GameOverallPerformance]
  if SettingUtils.IsSuperResolutionActive() then
    InitAntiAliasing = 2
  end
  URuntimeCommonFunctionLibrary.SetAntiAliasingMethodType(InitAntiAliasing)
  if CommonUtils.GetRuntimePlatform() ~= "Mobile" and GameOverallPerformance >= 0 and GameOverallPerformance <= 4 then
    EMCache:Set(OptionName, InitAntiAliasing)
  end
end

function SettingUtils.InitContentPerformanceCache()
  local OptionName = "ContentPerformance"
  local OptionId = EMCache:Get(OptionName)
  local TargetGameplay = SettingUtils.ContentPerformanceList[OptionId]
  local NowContentPerformance = GWorld.GameInstance.GetGameplayScalabilityLevel()
  if nil ~= TargetGameplay and TargetGameplay ~= NowContentPerformance then
    GWorld.GameInstance.SetGameplayScalabilityLevel(TargetGameplay)
  end
end

function SettingUtils.InitGameUserSettingsCache()
  local OptionName = "GameUserSettings"
  local CacheData = EMCache:Get(OptionName)
  local GameUserSettings = UE4.UGameUserSettings:GetGameUserSettings()
  if CacheData then
    for CacheName, CacheValue in pairs(CacheData) do
      if "VSyncEnabled" == CacheName then
        local NowValue = GameUserSettings:IsVSyncEnabled()
        if CacheValue ~= NowValue then
          GameUserSettings:SetVSyncEnabled(CacheValue)
        end
      else
        local NowValue = GameUserSettings["Get" .. CacheName](GameUserSettings)
        if CacheValue ~= NowValue then
          GameUserSettings["Set" .. CacheName](GameUserSettings, CacheValue)
        end
      end
    end
    GameUserSettings:ApplySettings(true)
  end
end

function SettingUtils.InitConsoleVariableCache()
  local OptionName = "ConsoleVariable"
  local CacheData = EMCache:Get(OptionName)
  if CacheData then
    for CacheName, CacheValue in pairs(CacheData) do
      local NowValue = UE4.UKismetSystemLibrary.GetConsoleVariableIntValue(CacheName)
      if CacheValue ~= NowValue then
        GWorld.GameInstance:SetGameScalabilityLevelByName(CacheName, CacheValue)
      end
    end
  end
end

function SettingUtils.InitSuperResolutionCache()
  if CommonUtils.GetDeviceTypeByPlatformName(GWorld.GameInstance) == "Mobile" then
    return
  end
  local SRType = EMCache:Get("UpscalingMethodValue")
  local QualityMode = EMCache:Get("QualityModeValue")
  if nil == SRType or nil == QualityMode then
    return
  end
  if not SettingUtils.IsSuperResolutionManagerReady() then
    return
  end
  local RenderingValue = EMCache:Get("RenderingValue") or 100
  if 100 ~= RenderingValue or SRType == ESuperResolutionType.Default then
    SettingUtils.DisableSuperResolution("InitSRCache:Disabled")
    return
  end
  if not USRMBlueprintLibrary.IsSRTypeAvailable(SRType) then
    SettingUtils.DisableSuperResolution("InitSRCache:UnavailableType")
    return
  end
  USRMBlueprintLibrary.SetSRTypeAndQuality(SRType, QualityMode)
end

function SettingUtils.InitFoliageEnhancedCache()
  local OptionName = "FoliageQuality"
  local FoliageQualityCache = EMCache:Get(OptionName)
  if nil ~= FoliageQualityCache then
    local WorldCompositionSubSystem = UE4.USubsystemBlueprintLibrary.GetWorldSubsystem(GWorld.GameInstance, UE4.UWorldCompositionSubSystem)
    if WorldCompositionSubSystem then
      WorldCompositionSubSystem:SetFoliageLevel(FoliageQualityCache)
    end
  end
end

function SettingUtils.InitWaterQualityCache()
  local IsMobilePlatform = CommonUtils.GetDeviceTypeByPlatformName(GWorld.GameInstance) == "Mobile"
  if UUCloudGameInstanceSubsystem and UUCloudGameInstanceSubsystem.IsCloudGame() then
    IsMobilePlatform = false
  end
  if IsMobilePlatform then
    return
  end
  local WaterQualityCache = EMCache:Get("WaterQuality")
  if nil ~= WaterQualityCache then
    local ApplyValue = math.tointeger(WaterQualityCache - 1)
    URuntimeCommonFunctionLibrary.SetWaterQuality(ApplyValue)
  end
end

function SettingUtils.InitGameMaxFPS()
  local OptionName = "Fps"
  local GameCache = EMCache:Get(OptionName)
  local GameUserSettings = UE4.UGameUserSettings:GetGameUserSettings()
  if GameCache then
    if GameCache == CommonConst.MaxFPS then
      GWorld.GameInstance:SetUnfixedFrameRate()
    else
      local FramePace = GameCache
      if 45 == GameCache then
        FramePace = 60
      end
      UE4.UKismetSystemLibrary.ExecuteConsoleCommand(GWorld.GameInstance, "r.SetFramePace " .. FramePace, nil)
      GameUserSettings:SetFrameRateLimit(GameCache)
      GameUserSettings:ApplySettings(true)
    end
  else
    local DefaultFps
    if CommonUtils.GetRuntimePlatform() == "Mobile" then
      DefaultFps = 30
      local NowGameOverallPerformance = GWorld.GameInstance:GetOverallScalabilityLevel()
      if NowGameOverallPerformance >= CommonConst.OverallPerformanceHigh then
        DefaultFps = 60
      end
    else
      DefaultFps = 60
    end
    if DefaultFps == CommonConst.MaxFPS then
      GWorld.GameInstance:SetUnfixedFrameRate()
    else
      UE4.UKismetSystemLibrary.ExecuteConsoleCommand(GWorld.GameInstance, "r.SetFramePace " .. DefaultFps, nil)
      GameUserSettings:SetFrameRateLimit(DefaultFps)
      GameUserSettings:ApplySettings(true)
    end
  end
end

function SettingUtils.InitMobileResolution(GameOverallPerformance)
  local MobileResolutionList
  local PlatformName = UE4.UUIFunctionLibrary.GetDevicePlatformName(GWorld.GameInstance)
  if "Android" == PlatformName or "OpenHarmony" == PlatformName then
    MobileResolutionList = {
      [1] = {
        80,
        65,
        576
      },
      [2] = {
        85,
        65,
        648
      },
      [3] = {
        90,
        70,
        684
      },
      [4] = {
        95,
        75,
        720
      },
      [5] = {
        115,
        80,
        800
      }
    }
  elseif "IOS" == PlatformName then
    MobileResolutionList = {
      [1] = {
        48,
        48,
        0
      },
      [2] = {
        52,
        52,
        0
      },
      [3] = {
        55,
        55,
        0
      },
      [4] = {
        65,
        65,
        0
      },
      [5] = {
        70,
        70,
        0
      }
    }
  else
    return
  end
  local CacheName = "MobileResolution"
  local OptionIndex = EMCache:Get(CacheName)
  if nil ~= OptionIndex then
    local MobileResolution = MobileResolutionList[OptionIndex]
    if MobileResolution then
      GWorld.GameInstance.SetScreenPercentageLevel(MobileResolution[1], MobileResolution[2], MobileResolution[3])
    end
  end
end

function SettingUtils.GetEMCache(CacheName, CacheKey, DefaultValue)
  local CacheData = EMCache:Get(CacheName)
  if type(CacheData) ~= "table" and type(CacheData) ~= type(DefaultValue) then
    SettingUtils.SaveEMCache(CacheName, CacheKey, DefaultValue)
    return DefaultValue
  end
  if nil == CacheData then
    SettingUtils.SaveEMCache(CacheName, CacheKey, DefaultValue)
    return DefaultValue
  elseif CacheKey then
    if CacheData[CacheKey] then
      return CacheData[CacheKey]
    end
    SettingUtils.SaveEMCache(CacheName, CacheKey, DefaultValue)
    return DefaultValue
  else
    return CacheData
  end
  return DefaultValue
end

function SettingUtils.GetEMCacheForBL(OptionId)
  local OptionInfo = DataMgr.Option[OptionId]
  if not OptionInfo then
    return
  end
  local DefaultValue
  if UIUtils.IsMobileInput() and OptionInfo.DefaultValueM then
    DefaultValue = OptionInfo.DefaultValueM
  else
    DefaultValue = OptionInfo.DefaultValue
  end
  if OptionInfo.ControlType == "Switch" then
    DefaultValue = "True" == DefaultValue
  elseif OptionInfo.ControlType == "Scroll" or OptionInfo.ControlType == "UnFold" then
    DefaultValue = tonumber(DefaultValue)
  else
    return
  end
  local Value = SettingUtils.GetEMCache(OptionInfo.EMCacheName, OptionInfo.EMCacheKey, DefaultValue)
  return Value
end

function SettingUtils.SaveEMCache(CacheName, CacheKey, CacheValue)
  local CacheData = EMCache:Get(CacheName)
  if CacheKey then
    if CacheData then
      CacheData[CacheKey] = CacheValue
    else
      CacheData = {}
      CacheData[CacheKey] = CacheValue
    end
  else
    CacheData = CacheValue
  end
  EMCache:Set(CacheName, CacheData)
end

function SettingUtils.GetUpValueByValueType(UpOptionValue)
  if true == UpOptionValue or false == UpOptionValue then
    return UpOptionValue and 2 or 1
  end
  return tonumber(UpOptionValue)
end

function SettingUtils.IsOpenRayTracing()
  return UE4.URuntimeCommonFunctionLibrary.GetRayTracingConfigEnabled()
end

function SettingUtils.ResetMobileResolution()
  local OptionName = "OverallPreset"
  local GameOverallPerformanceCache = EMCache:Get(OptionName)
  if -1 == GameOverallPerformanceCache then
    local NowGameOverallPerformance = GWorld.GameInstance:GetOverallScalabilityLevel()
    SettingUtils.InitMobileResolution(GameOverallPerformanceCache or NowGameOverallPerformance)
  else
    if rawget(SettingUtils, "DefaultMobileResolution") == nil then
      local PlatformName = UE4.UUIFunctionLibrary.GetDevicePlatformName(GWorld.GameInstance)
      if "Android" == PlatformName or "OpenHarmony" == PlatformName then
        rawset(SettingUtils, "DefaultMobileResolution", {
          [0] = {
            80,
            65,
            576
          },
          [1] = {
            85,
            65,
            648
          },
          [2] = {
            90,
            70,
            684
          },
          [3] = {
            95,
            75,
            720
          },
          [4] = {
            115,
            80,
            800
          }
        })
      elseif "IOS" == PlatformName then
        rawset(SettingUtils, "DefaultMobileResolution", {
          [0] = {
            48,
            48,
            0
          },
          [1] = {
            52,
            52,
            0
          },
          [2] = {
            55,
            55,
            0
          },
          [3] = {
            65,
            65,
            0
          },
          [4] = {
            70,
            70,
            0
          }
        })
      else
        return
      end
    end
    local GameUserSettings = UE4.UGameUserSettings:GetGameUserSettings()
    if GameUserSettings then
      local AntiAliasingQuality = GameUserSettings:GetAntiAliasingQuality()
      local DefaultResolution = SettingUtils.DefaultMobileResolution[AntiAliasingQuality] or SettingUtils.DefaultMobileResolution[4]
      GWorld.GameInstance.SetScreenPercentageLevel(DefaultResolution[1], DefaultResolution[2], DefaultResolution[3])
    end
  end
end

function SettingUtils.IsShowRedDotForLayoutPlan()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return false
  end
  local IsFirstShow = EMCache:Get(FIRST_OPEN_LAYOUT_PLAN_03_KEY, true)
  local Index = Avatar:GetCurrentMobileHudPlanIndex()
  local LayoutEntryIndex = Avatar.GetLayoutEntryIndexByPlanIndex and Avatar:GetLayoutEntryIndexByPlanIndex(Index) or Index
  if (1 == LayoutEntryIndex or 2 == LayoutEntryIndex) and not IsFirstShow and UIUtils.IsMobileInput() then
    return true
  end
  return false
end

function SettingUtils.InitRealtimeSunlight(GameOverallPerformance)
  if nil == GameOverallPerformance then
    GameOverallPerformance = -1
  end
  local CacheName = "RealtimeSunlight"
  local GameCache = EMCache:Get(CacheName)
  if nil == GameCache then
    local OptionInfo = DataMgr.Option[CacheName]
    if OptionInfo.DefaultValue == "True" then
      GameCache = true
    else
      GameCache = false
    end
  end
  EMCache:Set(CacheName, GameCache)
  if GameCache then
  else
  end
end

return SettingUtils
