require("UnLua")
require("DataMgr")
local EMCache = require("EMCache.EMCache")
local EMLuaConst = require("EMLuaConst")
local TimeUtils = require("Utils.TimeUtils")
local ReddotManager = require("BluePrints.UI.Reddot.ReddotManager")
local CdnTool = require("BluePrints.UI.GameLogin.CdnTool")
local ActivityUtils = require("Blueprints.UI.WBP.Activity.ActivityUtils")
local MiscUtils = require("Utils.MiscUtils")
local SettingUtils = require("Utils.SettingUtils")
local GuildWarUtils = require("BluePrints.UI.WBP.Activity.Widget.GuildWar.GuildWarUtils")
local LuaMemoryManager = require("LuaMemoryManager")
local RiftSettlementLauncher = require("BluePrints.UI.WBP.DNASeasonRift.RiftSettlementLauncher")
local Language2ESystemLanguage = {
  TextMapContent = ESystemLanguage.TextMapContent,
  ContentEN = ESystemLanguage.ContentEN,
  ContentJP = ESystemLanguage.ContentJP,
  ContentKR = ESystemLanguage.ContentKR,
  ContentTC = ESystemLanguage.ContentTC,
  ContentFR = ESystemLanguage.ContentFR
}
local BP_EMGameInstance_C = Class({
  "BluePrints.Common.TimerMgr",
  "BluePrints.Common.DelayFrameComponent"
})

function BP_EMGameInstance_C:OnLoginSuccess()
  local StorySubsystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(GWorld.GameInstance, UStorySubsystem:StaticClass())
  StorySubsystem:TryInitVars()
  if Const.OpenVerifyArray then
    self:InitVerifyArray()
  end
  local RolePreloadSubsystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(GWorld.GameInstance, URolePreloadGameInstanceSubsystem:StaticClass())
  RolePreloadSubsystem:TryInitPreloadPath()
  self.NightBookAttrFilter = {}
  if self.bAFKWidgetLaunched then
    self.LastAFKState = nil
    self:SendAFKAccount()
    self:SyncAFKCharacterState()
    self:SendAFKCharList()
  end
end

function BP_EMGameInstance_C:GetInt(TableName, VarName)
  local TableObj = require(string.format("%s", TableName))
  local VarValue = TableObj[VarName]
  if nil == VarValue then
    return 0
  end
  return VarValue
end

function BP_EMGameInstance_C:IsBanSmallLevelScalability(Value)
  if CommonUtils.HasValue(Const.BanSmallLevelScalabilityLevel, Value) then
    return true
  end
  return false
end

function BP_EMGameInstance_C:GetSerializeDistanceRatio(ScalabilityLevel, PlatformName)
  local Ratio = 1.0
  Ratio = ("IOS" == PlatformName or self:GetUseMapPhoneInPC()) and Const.IOSSerializeDistanceRatio[ScalabilityLevel] or Ratio
  return Ratio
end

function BP_EMGameInstance_C:_FontOptimizeSetting()
  UKismetSystemLibrary.ExecuteConsoleCommand(self, "Slate.MaxFontAtlasPagesBeforeFlush 2")
  UKismetSystemLibrary.ExecuteConsoleCommand(self, "Slate.MaxFontNonAtlasTexturesBeforeFlush 4")
  local PlatformName = UE4.UUIFunctionLibrary.GetDevicePlatformName(self)
  if "Android" == PlatformName or "OpenHarmony" == PlatformName then
    UKismetSystemLibrary.ExecuteConsoleCommand(self, "Slate.Font.AsyncLazyLoad 1")
    UKismetSystemLibrary.ExecuteConsoleCommand(self, "Slate.Font.RemoveLastNoUseFontFace 1")
    UKismetSystemLibrary.ExecuteConsoleCommand(self, "Slate.Font.ForcePreserveFontFaceCount 6")
    UKismetSystemLibrary.ExecuteConsoleCommand(self, "Slate.GrowFontAtlasFrameWindow 10")
    UKismetSystemLibrary.ExecuteConsoleCommand(self, "SafeZone.ForceLBBlance 1")
  elseif "IOS" == PlatformName then
    UKismetSystemLibrary.ExecuteConsoleCommand(self, "Slate.Font.AsyncLazyLoad 1")
    UKismetSystemLibrary.ExecuteConsoleCommand(self, "Slate.Font.RemoveLastNoUseFontFace 1")
    UKismetSystemLibrary.ExecuteConsoleCommand(self, "Slate.Font.ForcePreserveFontFaceCount 4")
    UKismetSystemLibrary.ExecuteConsoleCommand(self, "Slate.GrowFontAtlasFrameWindow 5")
  end
end

function BP_EMGameInstance_C:_ApplyKawaiiPhysicsSetting()
  UKismetSystemLibrary.ExecuteConsoleCommand(self, string.format("a.KawaiiPhysics.UseSIMD %d", EMLuaConst.KawaiiPhysicsUseSIMD), nil)
end

function BP_EMGameInstance_C:InitReady()
  GWorld.IsDev = self:GetIsDev()
  if IsDedicatedServer(self) then
    GWorld.bDebugServer = self.bDebugServer
    print(_G.LogTag, "DebugServer", GWorld.bDebugServer)
  else
    self:_FontOptimizeSetting()
    self:_ApplyKawaiiPhysicsSetting()
    self:InitAFKStatusListener()
  end
  if URuntimeCommonFunctionLibrary.IsPlayInEditor(self) then
    DebugPrint("Check Open FX Budget in Editor ", Const.bEditorOpenFXBudget)
    if Const.bEditorOpenFXBudget then
      UKismetSystemLibrary.ExecuteConsoleCommand(self, "fx.Niagara.ForceAutoPooling 1", nil)
    else
      UKismetSystemLibrary.ExecuteConsoleCommand(self, "fx.Niagara.ForceAutoPooling 0", nil)
    end
  end
  self:CreateAvatar()
  GWorld.GameInstance = self
  if not URuntimeCommonFunctionLibrary.IsPlayInEditor(self) then
    function _G.Battle(Context)
      return GWorld.Battle
    end
  end
  self:InitGameSystemVoice()
  GWorld.NetworkMgr = self:GetNetworkManager()
  GWorld.NetworkMgr:GetTcpInstance():InitSuccessLua()
  GWorld.BP_Avatar = self:GetAvatar()
end

function BP_EMGameInstance_C:OnPostWorldCleanup(World, bSessionEnded, bCleanupResources)
  if World:GetName() == self:GetWorld():GetName() and not GWorld:GetAvatar() then
    EventManager:CheckIsLeak()
  end
end

function BP_EMGameInstance_C:InitAFKStatusListener()
  if self.bAFKStatusBound then
    return
  end
  EventManager:AddEvent(EventID.OnAvatarStatusUpdate, self, self.OnAFKAvatarStatusUpdate)
  EventManager:AddEvent(EventID.OnSwitchCurrentChar, self, self.OnAFKSwitchCurrentChar)
  EventManager:AddEvent(EventID.CharWaitingResurgence, self, self.OnAFKMainDying)
  EventManager:AddEvent(EventID.CharRecover, self, self.OnAFKMainRecover)
  EventManager:AddEvent(EventID.SystemGuideEnterDungeon, self, self.OnAFKSystemGuideEnter)
  EventManager:AddEvent(EventID.OnMainCharacterInitReady, self, self.OnAFKMainCharInitReady)
  EventManager:AddEvent(EventID.OnNewCharObtained, self, self.OnAFKCharListChanged)
  EventManager:AddEvent(EventID.OnCharDeleted, self, self.OnAFKCharListChanged)
  EventManager:AddEvent(EventID.ChangeRole, self, self.OnAFKChangeRole)
  self.bAFKStatusBound = true
  self.LastAFKState = nil
  self.bAFKMainDead = false
  self.AFKCharSwitchRetrySerial = 0
  self.bAFKAutoLaunched = false
  self.bAFKWidgetLaunched = false
end

function BP_EMGameInstance_C:OnAFKSystemGuideEnter(DungeonId)
  DebugPrint("AFK OnAFKSystemGuideEnter, send enter, DungeonId:", DungeonId)
  self:SendAFKDungeonStatus("enter")
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    local State = self:GetAFKSendState(Avatar)
    if self:SendAFKCharacterInfo(State, self:GetAFKBattleCharUuid(Avatar)) then
      self.LastAFKState = State
    end
  end
end

function BP_EMGameInstance_C:OnAFKAvatarStatusUpdate(OldStatus, NewStatus)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local State = self:GetAFKSendState(Avatar)
  if self.LastAFKState == State then
    return
  end
  if self:SendAFKCharacterInfo(State, self:GetAFKSendCharUuid(Avatar)) then
    self.LastAFKState = State
  end
end

function BP_EMGameInstance_C:OnAFKMainDying(Eid)
  local BattleMgr = Battle(self)
  local Entity = BattleMgr and BattleMgr:GetEntity(Eid) or nil
  if not Entity or not Entity:IsMainPlayer() then
    return
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not Avatar:IsInDungeon() then
    return
  end
  self.bAFKMainDead = true
  if self:SendAFKCharacterInfo("death", self:GetAFKSendCharUuid(Avatar)) then
    self.LastAFKState = "death"
  end
end

function BP_EMGameInstance_C:OnAFKMainRecover(Eid)
  local BattleMgr = Battle(self)
  local Entity = BattleMgr and BattleMgr:GetEntity(Eid) or nil
  if not Entity or not Entity:IsMainPlayer() then
    return
  end
  self.bAFKMainDead = false
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local State = self:GetAFKSendState(Avatar)
  if self:SendAFKCharacterInfo(State, self:GetAFKSendCharUuid(Avatar)) then
    self.LastAFKState = State
  end
end

function BP_EMGameInstance_C:GetAFKSendState(Avatar)
  if not Avatar:IsInDungeon() then
    self.bAFKMainDead = false
    return "idle"
  end
  if self.bAFKMainDead then
    return "death"
  end
  return "combat"
end

function BP_EMGameInstance_C:GetAFKBattleCharUuid(Avatar)
  local Player = GWorld:GetMainPlayer()
  if not Player then
    return nil
  end
  local RoleId = Player.CurrentRoleId
  if not RoleId or 0 == RoleId then
    return nil
  end
  return Avatar:GetCharUuidByCharId(RoleId)
end

function BP_EMGameInstance_C:GetAFKSendCharUuid(Avatar)
  if Avatar:IsInDungeon() then
    return self:GetAFKBattleCharUuid(Avatar)
  end
  return nil
end

function BP_EMGameInstance_C:OnAFKChangeRole()
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not Avatar:IsInDungeon() then
    return
  end
  local CharUuid = self:GetAFKBattleCharUuid(Avatar)
  if not CharUuid then
    return
  end
  local State = self:GetAFKSendState(Avatar)
  if self:SendAFKCharacterInfo(State, CharUuid) then
    self.LastAFKState = State
  end
end

function BP_EMGameInstance_C:OnAFKSwitchCurrentChar(Ret, CharUuid)
  if not CharUuid or not ErrorCode:Check(Ret) then
    return
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local State = self:GetAFKSendState(Avatar)
  self.AFKCharSwitchRetrySerial = (self.AFKCharSwitchRetrySerial or 0) + 1
  local Serial = self.AFKCharSwitchRetrySerial
  if self:SendAFKCharacterInfo(State, CharUuid) then
    return
  end
  self:AddTimer(3, function()
    if self.AFKCharSwitchRetrySerial ~= Serial then
      return
    end
    local CurAvatar = GWorld:GetAvatar()
    if not CurAvatar or CurAvatar.CurrentChar ~= CharUuid then
      return
    end
    local CurState = self:GetAFKSendState(CurAvatar)
    self:SendAFKCharacterInfo(CurState, CharUuid)
  end)
end

function BP_EMGameInstance_C:SyncAFKCharacterState()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return false
  end
  local State = self:GetAFKSendState(Avatar)
  if self:SendAFKCharacterInfo(State, self:GetAFKSendCharUuid(Avatar)) then
    self.LastAFKState = State
    return true
  end
  return false
end

function BP_EMGameInstance_C:LaunchAFKWidget()
  if not UE4.UEMTaskbarRewardLibrary then
    DebugPrint("[AFK] UE4.UEMTaskbarRewardLibrary is nil, C++ module may not be compiled/loaded.")
    return false
  end
  local bOk, Result = pcall(function()
    return UE4.UEMTaskbarRewardLibrary.LaunchTaskbarRewardWidget()
  end)
  if not bOk then
    DebugPrint("[AFK] Launch failed (pcall error): " .. tostring(Result))
    return false
  end
  DebugPrint("[AFK] Launch result: " .. tostring(Result))
  if not Result then
    return false
  end
  self.bAFKWidgetLaunched = true
  if self:SendAFKAccount() then
    DebugPrint("[AFK] Synced account to taskbar widget")
  end
  if self:SyncAFKCharacterState() then
    DebugPrint("[AFK] Synced character state to taskbar widget")
  end
  if self:SendAFKCharList() then
    DebugPrint("[AFK] Synced owned char list to taskbar widget")
  end
  self:SendAFKLang()
  return true
end

function BP_EMGameInstance_C:OnAFKMainCharInitReady()
  if self.bAFKAutoLaunched then
    return
  end
  if self:TryAutoLaunchAFKSupport() then
    self.bAFKAutoLaunched = true
  end
end

function BP_EMGameInstance_C:TryAutoLaunchAFKSupport()
  local OptionConfig = DataMgr.Option.AutoOpenAFKSupport
  if not OptionConfig then
    return false
  end
  local DefaultValue = OptionConfig.DefaultValue == "True"
  if not SettingUtils.GetEMCache(OptionConfig.EMCacheName, OptionConfig.EMCacheKey, DefaultValue) then
    return false
  end
  if not self:IsAFKWidgetAvailable() then
    DebugPrint("[AFK] Auto launch skipped: widget exe not found")
    return false
  end
  DebugPrint("[AFK] Auto launch taskbar widget by setting AutoOpenAFKSupport")
  if not self:LaunchAFKWidget() then
    return false
  end
  self:AddTimer(5, function()
    self:SendAFKAccount()
    if self:SyncAFKCharacterState() then
      DebugPrint("[AFK] Auto launch delayed character sync done")
    end
    if self:SendAFKCharList() then
      DebugPrint("[AFK] Auto launch delayed char list sync done")
    end
  end)
  return true
end

function BP_EMGameInstance_C:GetAFKSceneId(SubRegionId)
  local SubRegionInfo = SubRegionId and DataMgr.SubRegion[tonumber(SubRegionId)]
  local RegionInfo = SubRegionInfo and SubRegionInfo.RegionId and DataMgr.Region[SubRegionInfo.RegionId]
  return RegionInfo and RegionInfo.AFKSupportScene or ""
end

function BP_EMGameInstance_C:NotifyAFKRegionChanged(SubRegionId)
  if not SubRegionId then
    return false
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return false
  end
  local State = self:GetAFKSendState(Avatar)
  if self:SendAFKCharacterInfo(State, nil, SubRegionId) then
    self.LastAFKState = State
    return true
  end
  return false
end

function BP_EMGameInstance_C:SendAFKCharacterInfo(State, CharUuid, SubRegionId)
  if not UE4.UEMTaskbarRewardLibrary then
    return false
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return false
  end
  local CurrentCharUuid = CharUuid or Avatar.CurrentChar
  local Char = CurrentCharUuid and Avatar.Chars and Avatar.Chars[CurrentCharUuid] or nil
  if not Char then
    return false
  end
  local CharId = Char.CharId
  if not CharId then
    return false
  end
  local CharData = DataMgr.Char and DataMgr.Char[CharId] or nil
  local CharName = CharData and CharData.CharName and GText(CharData.CharName) or tostring(CharId)
  local SkinId = Char.CurrentSkinId or 0
  local SceneId = self:GetAFKSceneId(SubRegionId or Avatar.CurrentRegionId)
  local bOk, Err = pcall(function()
    UE4.UEMTaskbarRewardLibrary.SendTaskbarCharacter(CharId, SkinId, State, CharName, SceneId)
  end)
  if not bOk then
    ScreenPrint("[AFK] Send character info failed: " .. tostring(Err))
  end
  return bOk
end

function BP_EMGameInstance_C:SendAFKAccount()
  if not UE4.UEMTaskbarRewardLibrary then
    return false
  end
  local Avatar = GWorld:GetAvatar()
  if not (Avatar and Avatar.Uid) or Avatar.Uid <= 0 then
    return false
  end
  local bOk, Err = pcall(function()
    UE4.UEMTaskbarRewardLibrary.SendTaskbarAccount(Avatar.Uid)
  end)
  if not bOk then
    ScreenPrint("[AFK] Send account failed: " .. tostring(Err))
  end
  return bOk
end

function BP_EMGameInstance_C:SendAFKCharList()
  if not UE4.UEMTaskbarRewardLibrary then
    return false
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not Avatar.Chars then
    return false
  end
  local Ids = {}
  local Seen = {}
  for _, Char in pairs(Avatar.Chars) do
    local CharId = Char and Char.CharId
    if CharId and not Seen[CharId] then
      Seen[CharId] = true
      Ids[#Ids + 1] = CharId
    end
  end
  local bOk, Err = pcall(function()
    UE4.UEMTaskbarRewardLibrary.SendTaskbarCharacterList(Ids)
  end)
  if not bOk then
    ScreenPrint("[AFK] Send char list failed: " .. tostring(Err))
  end
  return bOk
end

function BP_EMGameInstance_C:OnAFKCharListChanged()
  self:SendAFKCharList()
end

function BP_EMGameInstance_C:SendAFKDungeonStatus(Status)
  if not UE4.UEMTaskbarRewardLibrary then
    return false
  end
  local DungeonId = self:GetCurrentDungeonId()
  if not DungeonId or 0 == DungeonId then
    return false
  end
  local DungeonName = ""
  local DungeonInfo = DataMgr.Dungeon[DungeonId]
  local DungeonNameKey = DungeonInfo and DungeonInfo.DungeonName
  if DungeonNameKey and DataMgr.TextMap[DungeonNameKey] then
    DungeonName = GText(DungeonNameKey)
  end
  local bOk, Err = pcall(function()
    UE4.UEMTaskbarRewardLibrary.SendTaskbarDungeonStatus(DungeonId, Status, DungeonName)
  end)
  if not bOk then
    ScreenPrint("[AFK] Send dungeon status failed: " .. tostring(Err))
  end
  return bOk
end

function BP_EMGameInstance_C:ClearAFKDeathState()
  if not self.bAFKMainDead then
    return
  end
  self.bAFKMainDead = false
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local State = self:GetAFKSendState(Avatar)
  if self:SendAFKCharacterInfo(State, self:GetAFKSendCharUuid(Avatar)) then
    self.LastAFKState = State
  end
end

function BP_EMGameInstance_C:IsAFKWidgetAvailable()
  if self.AFKWidgetAvailable ~= nil then
    return self.AFKWidgetAvailable
  end
  local Available = false
  local Paths = UE4.UBlueprintPathsLibrary
  if Paths then
    local ProjectDir = Paths.ProjectDir()
    local DevPath = ProjectDir .. "Tools/AFKSupport/AFKSupportWidget/bin/Release/net8.0-windows/win-x64/AFKSupport.exe"
    local ShippingPath = ProjectDir .. "Binaries/Win64/AFKSupport/AFKSupport.exe"
    Available = Paths.FileExists(DevPath) or Paths.FileExists(ShippingPath)
    DebugPrint(string.format("[AFK] Widget availability: available=%s, projectDir=%s", tostring(Available), tostring(ProjectDir)))
  end
  self.AFKWidgetAvailable = Available
  return Available
end

function BP_EMGameInstance_C:SendAFKLang()
  if not UE4.UEMTaskbarRewardLibrary then
    return false
  end
  local AFKLangMap = {
    CN = "zh",
    EN = "en",
    JP = "ja",
    KR = "ko",
    TC = "zht",
    FR = "fr"
  }
  local SystemLanguage = EMCache:Get("SystemLanguage")
  local Lang = SystemLanguage and AFKLangMap[SystemLanguage]
  if not Lang then
    return false
  end
  local bOk, Err = pcall(function()
    UE4.UEMTaskbarRewardLibrary.SendTaskbarLanguage(Lang)
  end)
  if not bOk then
    ScreenPrint("[AFK] Send language failed: " .. tostring(Err))
  end
  return bOk
end

function BP_EMGameInstance_C:NowTime()
  return TimeUtils.NowTime()
end

function BP_EMGameInstance_C:SetWorldStandardTime_Lua()
  if IsStandAlone(self) or IsClient(self) then
    TimeUtils.RequestSetNowTime()
  end
end

function BP_EMGameInstance_C:OnStart_Lua(GroupId)
  GWorld.IsDev = self:GetIsDev()
  if IsDedicatedServer(self) and not GWorld.bDebugServer then
    self:HandleDSConnect(GroupId)
  end
end

function BP_EMGameInstance_C:OnUpdateNetDriverInfo(ip, port)
  DebugPrint(ip, port)
  if IsDedicatedServer(self) and not GWorld.bDebugServer then
    local DSEntity = GWorld:GetDSEntity()
    if DSEntity then
      DSEntity:UpdateNetDriverInfo(ip, port)
    end
  elseif MiscUtils.IsListenServer(self) then
    local Avatar = GWorld:GetAvatar()
    if Avatar then
      Avatar:UpdateNetDriverInfo(ip, port)
    end
  end
end

function BP_EMGameInstance_C:SetInstance2GWorld()
  GWorld.GameInstance = self
  GWorld.IsDev = self:GetIsDev()
  GWorld:IsDedicatedServer()
  _G.EMUIAnimationSubsystem = USubsystemBlueprintLibrary.GetWorldSubsystem(self, UEMUIAnimationSubsystem)
end

function BP_EMGameInstance_C:HandleDSConnect(GroupId)
  if -1 == GroupId then
    GroupId = Const.DS_Default_GroupId
  end
  self.DSConnectHostnum = GroupId
  local Host = GroupId
  local BattleServerList = require("BluePrints/UI/GameLogin/BattleServerList")
  local ServerInfo = BattleServerList[Host]
  if not ServerInfo then
    DebugNetPrint("HandleDSConnect error with no BattleServerInfo", GroupId)
    return
  end
  local TargetIp, TargetPort
  local Ip = ServerInfo.ip
  if type(Ip) == "string" then
    TargetIp = Ip
  else
    TargetIp = Ip[math.random(1, #Ip)]
  end
  local Port = ServerInfo.port
  if type(Port) == "number" then
    TargetPort = Port
  else
    TargetPort = Port[math.random(1, #Port)]
  end
  DebugNetPrint("HandleDSConnect", Host, TargetIp, TargetPort)
  GWorld.NetworkMgr:ConnectServer(Host, TargetIp, TargetPort)
end

function BP_EMGameInstance_C:IsNullDungeonId(DungeonId)
  return -1 == DungeonId
end

function BP_EMGameInstance_C:GetDataInt(TableName, TableId, PropertyName)
  local Data = DataMgr[TableName]
  if nil ~= Data then
    local Row = Data[TableId]
    if nil ~= Row then
      local Value = Row[PropertyName]
      if nil ~= Value then
        return Value
      end
    end
  end
  return 0
end

function BP_EMGameInstance_C:HandleNetworkError(FailureType, bIsServer)
  print(_G.LogTag, "HandleNetworkError", FailureType, bIsServer)
  if not bIsServer and not self.bHandleNetError then
    self.bHandleNetError = true
    GWorld.NetworkMgr:DisconnectAndReturnLogin()
  elseif bIsServer then
    ServerPrint("HandleNetworkError", FailureType, bIsServer)
  end
end

function BP_EMGameInstance_C:GetDsType()
  if self.DSType == CommonConst.DSType.Leaf then
    return "Leaf"
  elseif self.DSType == CommonConst.DSType.Child then
    return "Child"
  elseif self.DSType == CommonConst.DSType.Root then
    return "Root"
  end
  return "None"
end

function BP_EMGameInstance_C:OnSubProcessInit(RandomSeed)
  math.randomseed(RandomSeed)
  if self.DSType == CommonConst.DSType.Leaf then
    self:AddTimer(2, function()
      self:GetDSAssetsManager():TryCheckPreLoadAssets()
    end)
  end
end

function BP_EMGameInstance_C:SetFixedStartPoint(Location, Rotation, ControllerRotation, bDead)
  print(_G.LogTag, "SetFixedStartPoint", Location, Rotation)
  self.UseFixedStartPoint = true
  self.StartLocation = Location
  self.StartRotation = Rotation
  self.StartControllerRotation = ControllerRotation
  self.bCharacterDead = bDead
end

function BP_EMGameInstance_C:ResetFixedStartPoint()
  print(_G.LogTag, "ResetFixedStartPoint")
  self.UseFixedStartPoint = false
  self.bCharacterDead = nil
end

function BP_EMGameInstance_C:IsUseFixedStartPoint()
  return self.UseFixedStartPoint or false
end

function BP_EMGameInstance_C:SetStartSpotWithFixedTransform(StartSpot)
  if not self.UseFixedStartPoint then
    return false
  end
  StartSpot:K2_SetActorTransform(UE4.FTransform(self.StartRotation:ToQuat(), self.StartLocation), false, nil, false)
  StartSpot:K2_SetActorLocation(self.StartLocation, false, nil, false)
  StartSpot:K2_SetActorRotation(self.StartRotation, false, nil, false)
  return true
end

function BP_EMGameInstance_C:CachePlayerCharacterInfo(...)
  self.PlayerCharacterInfo = table.pack(...)
end

function BP_EMGameInstance_C:ConsumePlayerCharacterInfo(PlayerCharacter)
  if not self.PlayerCharacterInfo then
    return
  end
  local EndPointSeqEnable, EndPointLocation, EndPointRotation = table.unpack(self.PlayerCharacterInfo)
  PlayerCharacter:SetEndPointInfo(EndPointSeqEnable, EndPointLocation, EndPointRotation)
  self.PlayerCharacterInfo = nil
end

function BP_EMGameInstance_C:PreInitGameMode(CustomPreInitInfo)
  self.CustomPreInitInfo = CustomPreInitInfo
end

function BP_EMGameInstance_C:ConsumeGameModePreInitInfo()
  local Info = self.CustomPreInitInfo
  self.CustomPreInitInfo = nil
  return Info
end

function BP_EMGameInstance_C:OnPlayerControllerGameEnd(IsWin, BattleInfo, ScenePlayers)
  self.DungeonIdCache = self:GetCurrentDungeonId()
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  local SceneManager = self:GetSceneManager()
  if nil ~= SceneManager then
    SceneManager:OnDungeonEnd_ToSceneManager(IsWin, BattleInfo, GameState.GameModeType, GameState.DungeonId)
  end
  self.IsDSOnDungeonFinish = nil
  if GameState.GameModeType == "Training" or GameState.GameModeType == "Trial" then
    DebugPrint("DungeonSettlement: 训练场或角色试玩玩法，直接退出副本")
    local Avatar = GWorld:GetAvatar()
    Avatar:ExitDungeonSettlement()
    return
  end
  GameState:TriggerClientEvent("OnDungeonSettlement")
  self.IsInSettlementScene = true
  local WalnutChoiceUI = UIManager(self):GetUIObj("WalnutChoice")
  if WalnutChoiceUI then
    WalnutChoiceUI:Close()
  end
  self:OnPlayerControllerGameEnd_Internal(IsWin, BattleInfo, ScenePlayers)
  GameState:CheckPreloadRecordData_Lua()
end

function BP_EMGameInstance_C:CalculatePhantom()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  local PhantomTeammates = Player:GetPhantomTeammates()
  local Num = 0
  for _, Target in pairs(PhantomTeammates) do
    if Target ~= Player and not Target:IsDead() then
      Num = Num + 1
    end
  end
  self.PhantomTeammatesNum = Num
  self.InitPhantomTeammates = 0
  DebugPrint("CalculatePhantom PhantomTeammatesNum", self.PhantomTeammatesNum)
end

function BP_EMGameInstance_C:AddOnPhantomInitReadyEvent()
  if self.PhantomTeammatesNum > 0 then
    EventManager:AddEvent(EventID.OnPhantomInitReady, self, self.OnSettlementPhantomInitReady)
  end
end

function BP_EMGameInstance_C:OnPlayerControllerGameEnd_Internal(IsWin, BattleInfo, ScenePlayers)
  self:PushGameEndInfo(IsWin, BattleInfo)
  local Avatar = GWorld:GetAvatar()
  local IsHardBoss = Avatar and Avatar:IsInHardBoss()
  local WorldCompositionSubSystem = UE4.USubsystemBlueprintLibrary.GetWorldSubsystem(self, UE4.UWorldCompositionSubSystem)
  local AvatarStatusEnable = Avatar and not WorldCompositionSubSystem and not Avatar:IsInRougeLike()
  if AvatarStatusEnable and not Avatar:IsInNarrowDungeon() then
    GWorld.DungeonSettlementAgainInVisible = true
  end
  self.IsMoveToTempScene = false
  local OnBlackInFinished
  local DungeonId = self:GetCurrentDungeonId()
  self.ScenePlayers = ScenePlayers
  
  function OnBlackInFinished()
    local Avatar = GWorld:GetAvatar()
    if AvatarStatusEnable and Avatar:CheckMoveToTempScene(DungeonId, IsWin) then
      EventManager:AddEvent(EventID.OnMainCharacterBeginPlay, self, self.OnSettlementPlayerCharacterBeginPlay)
      EventManager:AddEvent(EventID.OnNotifyClientToCloseLoading, self, self.OnSettlementPlayerCharacterInitReady)
      self.IsMoveToTempScene = true
      self.NeedPlayTempSceneMonstage = true
    else
      self:CalculatePhantom()
      self:OnBlackScreenSyncFinished(IsHardBoss)
    end
  end
  
  self:RecordCombatData()
  local BlackUI = self:CreateDungeonBlackScreen(true, OnBlackInFinished, IsWin)
  local PlayerController = UE4.UGameplayStatics.GetPlayerController(self, 0)
  local PlayerCharacter = PlayerController:GetMyPawn()
  PlayerCharacter:ResetIdle()
end

function BP_EMGameInstance_C:RecordCombatData()
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  self.CombatData = {}
  self.CombatData.AutoChessBattleInfo = GameMode and GameMode:TriggerDungeonComponentFun("GetAutoChessBattleInfo")
  local EMGameState = UE4.UGameplayStatics.GetGameState(self)
  if EMGameState then
    self.CombatData.MVPFactor = EMGameState.MVPFactor
  end
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if Player then
    self.CombatData.TakeDamagePercentage = Player.PlayerState.TakeDamagePercentage
    self.CombatData.TakedDamage = Player:GetTakedDamage()
    self.CombatData.TakedShieldDamage = Player:GetShieldTakedDamage()
    self.CombatData.TakedHeal = Player:GetTakedHeal()
    self.CombatData.DeadCount = Player:GetRecoveryCount()
    if Player:IsDead() then
      self.CombatData.DeadCount = self.CombatData.DeadCount + 1
    end
    self.CombatData.DamagePercentage = Player.PlayerState.DamagePercentage or 0
    self.CombatData.TotalDamage = Player:GetFinalDamage() or 0
    self.CombatData.MeleeDamage = Player:GetMeleeDamage() or 0
    self.CombatData.RangedDamage = Player:GetRangedDamage() or 0
    self.CombatData.SkillDamage = (Player:GetSkillDamage() or 0) + (Player:GetSummonDamage() or 0)
    self.CombatData.SupportDamage = Player:GetSupportDamage() or 0
    self.CombatData.GiveHealing = Player:GetGiveHealing() or 0
    self.CombatData.TotalKill = Player:GetTotalKillCount() or 0
    self.CombatData.MeleeKill = Player:GetMeleeKillCount() or 0
    self.CombatData.RangedKill = Player:GetRangedKillCount() or 0
    self.CombatData.SkillKill = (Player:GetSkillKillCount() or 0) + (Player:GetSummonKillCount() or 0)
    self.CombatData.SupportKill = Player:GetSupportKillCount() or 0
    self.CombatData.SpConsume = Player:GetSpConsume() or 0
    self.CombatData.BulletConsume = Player:GetBulletConsume() or 0
    self.CombatData.ChestOpenedCount = Player:GetChestOpenedCount() or 0
    self.CombatData.BreakableItemCount = Player:GetBreakableItemCount() or 0
    self.CombatData.MaxComboCount = Player:GetMaxComboCount() or 0
    self.CombatData.MaxDamage = Player:GetMaxDamage() or 0
    self.CombatData.OldBattleInfo = {
      Char_OldBattleInfo = Player.PlayerState:GetOldBattleInfo("Char"),
      MeleeWeapon_OldBattleInfo = Player.PlayerState:GetOldBattleInfo("MeleeWeapon"),
      RangedWeapon_OldBattleInfo = Player.PlayerState:GetOldBattleInfo("RangedWeapon"),
      Player_OldBattleInfo = Player.PlayerState:GetOldBattleInfo("Player")
    }
    self.CombatData.CurBattleInfo = {}
    self.CombatData.CurBattleInfo.Char_CurBattleInfo = {
      Exp = Player:GetAttr("Exp"),
      Level = Player:GetAttr("Level")
    }
    if Player.MeleeWeapon then
      self.CombatData.CurBattleInfo.MeleeWeapon_CurBattleInfo = {
        Exp = Player.MeleeWeapon:GetAttr("Exp"),
        Level = Player.MeleeWeapon:GetAttr("Level")
      }
    end
    if Player.RangedWeapon then
      self.CombatData.CurBattleInfo.RangedWeapon_CurBattleInfo = {
        Exp = Player.RangedWeapon:GetAttr("Exp"),
        Level = Player.RangedWeapon:GetAttr("Level")
      }
    end
    local Weapon = Player:GetCurrentWeapon()
    if Weapon then
      self.CombatData.CurrentWeaponType = Weapon:GetWeaponType()
      self.CombatData.CurrentWeaponMeleeOrRanged = Weapon:GetWeaponMeleeOrRanged()
    end
    local GameMode = UE4.UGameplayStatics.GetGameMode(self)
    local GameState = UE4.UGameplayStatics.GetGameState(self)
    if GameMode and GameState and GameState.GameModeType == "Temple" then
      self.CombatData.StarLevel = GameMode:TriggerDungeonComponentFun("GetStarLevel")
      self.CombatData.FailReason = GameMode:TriggerDungeonComponentFun("GetPlayerFailReason")
      self.CombatData.Score = GameMode:TriggerDungeonComponentFun("GetScore")
      self.CombatData.Collection = GameMode:TriggerDungeonComponentFun("GetCollection")
      self.CombatData.RemainTempleTime = GameMode:TriggerDungeonComponentFun("GetRemainTempleTime")
      self.CombatData.TempleTime = GameState.TempleTime
      self.CombatData.MaxTempleStar = GameState.MaxTempleStar
    end
    if GameState and GameState.GameModeType == "Party" then
      self.CombatData.StarLevel = GameState.CurPartyStar
      self.CombatData.NumOfPlayers = GameState.PartyPlayerDisPercent.Items:Num()
      self.CombatData.PartyPlayerCompleteTime = {}
      for i = 1, GameState.PartyPlayerCompleteTime:Num() do
        self.CombatData.PartyPlayerCompleteTime[i] = GameState.PartyPlayerCompleteTime:GetRef(i)
      end
    end
    if GameMode and GameState and GameState.GameModeType == "FeinaEvent" then
      self.CombatData.CurScore = GameMode:TriggerDungeonComponentFun("GetStar")
      local Avatar = GWorld:GetAvatar()
      local DungeonId = self:GetCurrentDungeonId()
      if Avatar and Avatar.FeiNaDungeonData and Avatar.FeiNaDungeonData[DungeonId] and Avatar.FeiNaDungeonData[DungeonId].MaxProgress then
        self.CombatData.MaxScore = Avatar.FeiNaDungeonData[DungeonId].MaxProgress
      end
      if Avatar and Avatar.Dungeons[DungeonId] and not Avatar.Dungeons[DungeonId].IsPass then
        self.CombatData.NotPass = true
      end
    end
    if GameMode and GameState and GameState.GameModeType == "Paotai" then
      self.CombatData.CurScore = GameMode:TriggerDungeonComponentFun("GetScore")
      self.CombatData.CurStar = GameMode:TriggerDungeonComponentFun("GetStar")
      local EventId = DataMgr.PaotaiEventConstant.PaotaiGameEventId.ConstantValue
      local Avatar = GWorld:GetAvatar()
      local DungeonId = self:GetCurrentDungeonId()
      if Avatar and Avatar.PaotaiGame and Avatar.PaotaiGame[EventId] and Avatar.PaotaiGame[EventId][DungeonId] and Avatar.PaotaiGame[EventId][DungeonId].MaxScore then
        self.CombatData.MaxScore = Avatar.PaotaiGame[EventId][DungeonId].MaxScore
      end
    end
    if GameState and GameState.GameModeType == "SoloRaid" then
      self.CombatData.MaxScore = GameState.SoloRaidHistoryMaxScore or 0
      self.CombatData.HistoryMaxFloor = GameState.SoloRaidHistoryMaxFloor or 0
      self.CombatData.HistoryMaxFloorPassTime = GameState.SoloRaidHistoryMaxFloorPassTime or 0
      self.CombatData.HistoryMaxUnlockFloor = GameState.SoloRaidHistoryMaxUnlockFloor or 0
    end
    if GameState and GameState.GameModeType == "MonsterRush" then
      self.CombatData.FinishTime = GameMode:TriggerDungeonComponentFun("GetFinishTime") or 0
    end
    if GameState and GameState.GameModeType == "Rift" then
      local RiftStats = GameState.RiftRankStats
      if RiftStats then
        self.CombatData.RiftKillEnemy = RiftStats.KillEnemy or 0
      end
      local RiftProgress = GameState.RiftProgress
      if RiftProgress then
        self.CombatData.RiftTotalScore = RiftProgress.TotalScore or 0
      end
      self.CombatData.RiftHistoryUnlockFloor = GameState.RiftHistoryUnlockFloor or -1
      self.CombatData.RiftHistoryPassedFloor = GameState.RiftHistoryPassedFloor or -1
      self.CombatData.RiftHistoryRankPassedFloor = GameState.RiftHistoryRankPassedFloor or -1
    end
    local Avatar = GWorld:GetAvatar()
    self.CombatData.IsInOnlineDungeon = Avatar:IsInMultiDungeon()
    self.CombatData.TeammateDamageInfos = Player:GetTeammateDamageInfos():ToTable()
    for _, value in ipairs(self.CombatData.TeammateDamageInfos) do
      if value.TeammateEid and TeamController:GetModel() and TeamController:GetModel():GetTeamMember(value.TeammateEid) then
        value.Index = TeamController:GetModel():GetTeamMember(value.TeammateEid).Index
      end
    end
    self.CombatData.TeammateNum = Player:GetTeammateDamageInfos() and Player:GetTeammateDamageInfos():Num() or 0
    self.CombatData.PhantomAttrInfos = Player:GetPhantomAttrInfos():ToTable()
    self.CombatData.PhantomNum = Player:GetPhantomAttrInfos() and Player:GetPhantomAttrInfos():Num() or 0
    self.GameEndTime = TimeUtils.NowTime()
    self:FillTempTeamInfo(GameState, Player)
    local DungeonObject = GWorld:GetGameModeDungeonObject()
    if not DungeonObject then
      DebugPrint("DungeonObject get nil")
      return
    end
    self.CombatData.EvacuationTime = DungeonObject.EvacuationTime or 0
    self.CombatData.GameFailReason = GameMode:TriggerDungeonComponentFun("OnGetGameFailReason") or ""
  end
  PrintTable(self.CombatData, 5)
end

local function BuildTeammateDataByEid(TeammateData)
  local TeammateDataByEid = {}
  for _, Data in ipairs(TeammateData) do
    if Data.TeammateEid then
      TeammateDataByEid[Data.TeammateEid] = Data
    end
  end
  return TeammateDataByEid
end

function BP_EMGameInstance_C:CalculateMVP()
  local ScenePlayers = self.ScenePlayers
  local PhantomsData = self.CombatData.PhantomAttrInfos
  local TeammateData = self.CombatData.TeammateDamageInfos or {}
  local TeammateDataByEid = BuildTeammateDataByEid(TeammateData)
  local RealPlayerNum = 0
  for _, Player in ipairs(ScenePlayers) do
    if Player.IsMainPlayer or not Player.IsPhantom then
      RealPlayerNum = RealPlayerNum + 1
    end
  end
  local IsInOnlineDungeon = false
  if RealPlayerNum > 1 then
    IsInOnlineDungeon = true
  else
    IsInOnlineDungeon = false
  end
  self.MVPInfo = {}
  local ScenePlayers = self.ScenePlayers
  local MVPFactor = 0
  if self.CombatData and self.CombatData.MVPFactor then
    MVPFactor = self.CombatData.MVPFactor
  end
  DebugPrint("CalculateMVP MVPFactor:", MVPFactor)
  local TeamTotalDamage = 0
  local DamageTable = {}
  if not IsInOnlineDungeon then
    for _, Player in ipairs(ScenePlayers) do
      local Damage = 0
      if Player.IsMainPlayer then
        Damage = self.CombatData.TotalDamage
      elseif PhantomsData and #PhantomsData > 0 then
        local PhantomData
        for _, value in pairs(PhantomsData) do
          local PlayerRoleId
          if Player.RoleId then
            PlayerRoleId = Player.RoleId
          elseif Player.RoleInfo and Player.RoleInfo.RoleId then
            PlayerRoleId = Player.RoleInfo.RoleId
          end
          if PlayerRoleId == value.PhantomRoleId then
            PhantomData = value
          end
        end
        if PhantomData then
          Damage = PhantomData.FinalDamage
        end
      end
      TeamTotalDamage = TeamTotalDamage + Damage
      table.insert(DamageTable, Damage)
    end
  else
    for _, Player in ipairs(ScenePlayers) do
      local Damage = 0
      if Player.IsMainPlayer then
        Damage = self.CombatData.TotalDamage
      elseif not Player.IsPhantom then
        local Teammate = TeammateDataByEid[Player.ScenePlayerEid]
        if Teammate then
          Damage = Teammate.FinalDamage
        else
          DebugPrint("Error CalculateMVP TeammateData is nil", Player.ScenePlayerEid, Player.ScenePlayerName)
        end
      else
        local PhantomData
        DebugPrint("CalculateMVP Player.IsMainPlayerPhantom", Player.IsMainPlayerPhantom)
        if Player.IsMainPlayerPhantom then
          for _, value in pairs(PhantomsData) do
            local PlayerRoleId
            if Player.RoleId then
              PlayerRoleId = Player.RoleId
            elseif Player.RoleInfo and Player.RoleInfo.RoleId then
              PlayerRoleId = Player.RoleInfo.RoleId
            end
            if PlayerRoleId == value.PhantomRoleId then
              PhantomData = value
            end
          end
          if PhantomData then
            Damage = PhantomData.FinalDamage
          else
            DebugPrint("Error CalculateMVP PhantomData is nil", Player.RoleId)
          end
        else
          local TeammatePhantomData = TeammateData[1] and TeammateData[1].PhantomAttrInfo
          if TeammatePhantomData then
            Damage = TeammatePhantomData.FinalDamage
          else
            DebugPrint("Error CalculateMVP TeammatePhantomData is nil", Player.RoleId)
          end
        end
      end
      TeamTotalDamage = TeamTotalDamage + Damage
      table.insert(DamageTable, Damage)
    end
  end
  for i, Damage in ipairs(DamageTable) do
    local DamageRatio = 0
    if TeamTotalDamage > 0 then
      DamageRatio = Damage / TeamTotalDamage
    end
    local Player = ScenePlayers[i]
    local CurScore = 0
    local PlayerRoleId
    if Player.RoleId then
      PlayerRoleId = Player.RoleId
    elseif Player.RoleInfo and Player.RoleInfo.RoleId then
      PlayerRoleId = Player.RoleInfo.RoleId
    end
    local BattleCharInfo = DataMgr.BattleChar[PlayerRoleId]
    if BattleCharInfo then
      local BaseMVPScore = BattleCharInfo.BaseMVPScore or 0
      CurScore = DamageRatio * (BaseMVPScore + MVPFactor)
    end
    local IsCurrentMVP = false
    if self.MVPInfo.MVPScore == nil or CurScore > self.MVPInfo.MVPScore then
      IsCurrentMVP = true
    elseif CurScore == self.MVPInfo.MVPScore then
      if Player.IsPhantom and self.MVPInfo.IsPhantom or not Player.IsPhantom and not self.MVPInfo.IsPhantom then
        if PlayerRoleId < self.MVPInfo.RoleId then
          IsCurrentMVP = true
        end
      elseif not Player.IsPhantom then
        IsCurrentMVP = true
      end
    end
    DebugPrint("CalculateMVP PlayerIndex: ", i, "PlayerName: ", Player.ScenePlayerName, "PlayerDamage: ", Damage, "PlayerScore: ", CurScore)
    if IsCurrentMVP then
      self.MVPInfo.MVPScore = CurScore
      self.MVPInfo.MVPDamage = Damage
      self.MVPInfo.MVPIndex = i
      self.MVPInfo.MVPName = Player.ScenePlayerName
      self.MVPInfo.IsPhantom = Player.IsPhantom
      self.MVPInfo.RoleId = PlayerRoleId
      local MVPFolder, MVPMontage
      if Player.MVPId then
        local Data = DataMgr.CharAccessory[Player.MVPId]
        MVPFolder = Data and Data.MVPKey
        MVPMontage = Data and Data.Montage
      end
      self.MVPInfo.MVPFolder = MVPFolder
      self.MVPInfo.MVPMontage = MVPMontage
    end
  end
  DebugPrint("CalculateMVP MVPScore: ", self.MVPInfo.MVPScore, "MVPIndex", self.MVPInfo.MVPIndex, "MVPName", self.MVPInfo.MVPName)
end

function BP_EMGameInstance_C:FillTempTeamInfo(GameState, Player)
  self.CombatData.TempTeamInfo = {}
  if not GameState or not Player then
    return
  end
  for _, PlayerState in pairs(GameState.PlayerArray) do
    if PlayerState then
      local Info = {}
      Info.IsMainPlayer = PlayerState.Eid == Player.Eid
      Info.Eid = PlayerState.Eid
      Info.Uid = PlayerState.Uid
      Info.PlayerLevel = PlayerState.PlayerLevel
      Info.PlayerName = PlayerState.PlayerName
      Info.HeadIconId = PlayerState.HeadIconId
      self.CombatData.TempTeamInfo[PlayerState.Uid] = Info
      DebugPrint("ljl@FillTempTeamInfo Uid", Info.Uid)
    end
  end
end

function BP_EMGameInstance_C:PushGameEndInfo(...)
  self.GameEndInfo = table.pack(...)
end

function BP_EMGameInstance_C:EnablePlayerCharacterInput()
  local PlayerController = UE4.UGameplayStatics.GetPlayerController(self, 0)
  local PlayerCharacter = PlayerController:GetMyPawn()
  PlayerCharacter:EnableInput(PlayerController)
end

function BP_EMGameInstance_C:CreateDungeonBlackScreen(ShowFade, Callback, IsWin)
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  DebugPrint("DungeonSettlement: CreateDungeonBlackScreen")
  return UIManager:LoadUINew("DungeonBlackScreen", ShowFade, Callback, IsWin)
end

function BP_EMGameInstance_C:OnBlackScreenSyncFinished(IsHardBoss)
  DebugPrint("OnBlackScreenSyncFinished")
  self:OnSettlementPlayerCharacterBeginPlay()
  if not IsHardBoss or 0 == self.PhantomTeammatesNum then
    self:OnCharaterReset()
    self:OnSettlementPlayerCharacterInitReady()
  end
end

function BP_EMGameInstance_C:OnSettlementPlayerCharacterBeginPlay()
  EventManager:RemoveEvent(EventID.OnMainCharacterBeginPlay, self)
  DebugPrint("DungeonSettlement: OnSettlementPlayerCharacterBeginPlay")
  local BlackUI = self:CreateDungeonBlackScreen(false)
  self.GameEndInfo = nil
end

function BP_EMGameInstance_C:OnSettlementPhantomInitReady()
  DebugPrint("OnSettlementPhantomInitReady")
  self.InitPhantomTeammates = self.InitPhantomTeammates + 1
  if self.InitPhantomTeammates >= self.PhantomTeammatesNum then
    EventManager:RemoveEvent(EventID.OnPhantomInitReady, self)
    self:OnCharaterReset()
    self:OnSettlementPlayerCharacterInitReady()
  end
end

function BP_EMGameInstance_C:OnCharaterReset()
  local PlayerCharacter = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  PlayerCharacter:InitCharacterInfo(PlayerCharacter.InfoForInit)
  PlayerCharacter:ResetIdle()
  USkillFeatureFunctionLibrary.SKillFeatureForceStop()
end

function BP_EMGameInstance_C:OnSettlementPlayerCharacterInitReady()
  EventManager:RemoveEvent(EventID.OnNotifyClientToCloseLoading, self)
  self.bPlayerCharacterInitReady = true
  self:TryDungeonSettlement()
end

function BP_EMGameInstance_C:PushLogicServerCallbackInfo(...)
  if WorldTravelSubsystem() and 0 == WorldTravelSubsystem():GetCurrentSceneId() then
    DebugPrint("TryDungeonSettlement SceneId为0，丢弃此次逻辑服结算数据！")
    return
  end
  self.LogicServerCallbackInfo = table.pack(...)
  self:TryDungeonSettlement()
end

function BP_EMGameInstance_C:SetExitLevelEndPointInfo(Transformation)
  print(_G.LogTag, "SetExitLevelEndPointInfo", Transformation.Translation, Transformation.Rotation)
  self.UseExitLevel = true
  self.ExitLevelEndPointTransformation = Transformation
end

function BP_EMGameInstance_C:TryDungeonSettlement()
  DebugPrint("DungeonSettlement: TryDungeonSettlement", self.bPlayerCharacterInitReady, self.LogicServerCallbackInfo)
  if self.bPlayerCharacterInitReady and self.LogicServerCallbackInfo then
    self.SettlemetnLevelLoader = self:GetSceneManager():GetLevelLoader()
    if not self.SettlemetnLevelLoader then
      local EMLevelLoaderClass = LoadClass("/Game/BluePrints/Common/Level/BP_SettlementLevelLoader.BP_SettlementLevelLoader")
      if EMLevelLoaderClass then
        self.SettlemetnLevelLoader = self:GetWorld():SpawnActor(EMLevelLoaderClass, FTransform())
      end
    end
    if CommonUtils.GetRuntimePlatform(self) ~= "Mobile" then
      local PostProcessVolumeActor = UGameplayStatics.GetActorOfClass(self, APostProcessVolume:StaticClass())
      local RVTVolumeActor = UGameplayStatics.GetActorOfClass(self, ARuntimeVirtualTextureVolume:StaticClass())
      if PostProcessVolumeActor and not RVTVolumeActor then
        local PPVTrans = PostProcessVolumeActor:GetTransform()
        local RVTTrans = UKismetMathLibrary.MakeTransform(PPVTrans.Translation - PPVTrans.Scale3D * 200, FRotator(), PPVTrans.Scale3D * 400.0 * 2)
        local RVTVolume1 = self:GetWorld():SpawnActor(ARuntimeVirtualTextureVolume:StaticClass(), RVTTrans, UE4.ESpawnActorCollisionHandlingMethod.AlwaysSpawn)
        local RVTVolume2 = self:GetWorld():SpawnActor(ARuntimeVirtualTextureVolume:StaticClass(), RVTTrans, UE4.ESpawnActorCollisionHandlingMethod.AlwaysSpawn)
        RVTVolume1.VirtualTextureComponent.VirtualTexture = LoadObject("/Game/Asset/Scene/common/3Texture/RVT/RVT_DefaultColor.RVT_DefaultColor")
        RVTVolume1.VirtualTextureComponent.StreamingTexture = LoadObject("/Game/Asset/Scene/common/3Texture/RVT/RVT_Color_SVT.RVT_Color_SVT")
        RVTVolume2.VirtualTextureComponent.VirtualTexture = LoadObject("/Game/Asset/Scene/common/3Texture/RVT/RVT_DefaultHeight.RVT_DefaultHeight")
        RVTVolume2.VirtualTextureComponent.StreamingTexture = LoadObject("/Game/Asset/Scene/common/3Texture/RVT/RVT_Height_SVT.RVT_Height_SVT")
        URuntimeCommonFunctionLibrary.MarkRVTVolumeDirty(RVTVolume1)
        URuntimeCommonFunctionLibrary.MarkRVTVolumeDirty(RVTVolume2)
      elseif not PostProcessVolumeActor then
        DebugPrint("DungeonSettlement:No PostProcessVolume So No RuntimeVirtualVolume")
      end
    end
    local CurrentDungeonId = self:GetCurrentDungeonId()
    if 0 ~= CurrentDungeonId then
      EventManager:FireEvent(EventID.SystemGuideExitDungeon, self:GetCurrentDungeonId())
    end
    PrintTable(self.LogicServerCallbackInfo, 5)
    self.bPlayerCharacterInitReady = nil
    local Avatar = GWorld:GetAvatar()
    if not Avatar then
      DebugPrint("Error: DungeonSettlement: 找不到Avatar!")
    end
    local CurDungeonType = WorldTravelSubsystem():GetCurrentDungeonType()
    local LogicServerInfo = CommonUtils.DeepCopy(self.LogicServerCallbackInfo)
    self.LogicServerCallbackInfo = nil
    local IsWin = table.unpack(LogicServerInfo)
    local DungeonId = self:GetCurrentDungeonId()
    local DungeonData = DataMgr.Dungeon[DungeonId]
    local IsPlayWinMontage = IsWin
    local DoMvp = IsWin
    if DungeonData then
      if 1 == DungeonData.PlayMontageType then
        IsPlayWinMontage = true
      elseif 2 == DungeonData.PlayMontageType then
        IsPlayWinMontage = false
      end
      if DungeonData.IsDisableMvp then
        DoMvp = false
      end
    end
    self:CalculateMVP()
    if DoMvp and nil == self.MVPInfo.MVPFolder then
      DoMvp = false
    end
    local UIManager = GWorld.GameInstance:GetGameUIManager()
    
    local function OnMVPFinished()
      local Params = {}
      Params.BlackScreenHandle = "BlackScreenMVP"
      if DoMvp then
        UIManager:ShowCommonBlackScreen(Params)
        if self.SettlemetnLevelLoader then
          self.SettlemetnLevelLoader:UnloadPreviewLevel(self.PreviewLevelName)
        end
        if self.MVPInfo.MVPCharacter then
          self.MVPInfo.MVPCharacter:StopMVPSequence()
          self.MVPInfo.MVPCharacter:K2_SetActorLocation(self.MVPInfo.MVPCharacterOriginLoc, false, nil, true)
          self.MVPInfo.MVPCharacter:K2_SetActorRotation(self.MVPInfo.MVPCharacterOriginRot, false, nil, true)
        end
        self:AddTimer(0.5, function()
          UIManager:HideCommonBlackScreen("BlackScreenMVP")
          self:PlayerDungeonSettlement(IsPlayWinMontage)
          if Avatar and Avatar:IsInRougeLike() then
            UIManager:LoadUINew("RougeSettlement", LogicServerInfo)
          elseif CurDungeonType and CurDungeonType == CommonConst.DungeonType.Abyss then
            UIManager:LoadUINew("AbyssSettlement", LogicServerInfo)
          elseif CurDungeonType == CommonConst.DungeonType.Rift then
            self:LoadRiftSettlementUI(LogicServerInfo)
          elseif DataMgr.Dungeon[CurrentDungeonId] and DataMgr.Dungeon[CurrentDungeonId].IsGameEventDungeon then
            self:LoadGameEventSettlementUI(CurrentDungeonId, CurDungeonType, LogicServerInfo)
          elseif 80401 == CurrentDungeonId then
            self:LoadGameEventSettlementUI(CurrentDungeonId, CurDungeonType, LogicServerInfo)
          elseif CurDungeonType == CommonConst.DungeonType.AsyncCombat then
            UIManager:LoadUINew("CoopSettlement", LogicServerInfo)
          else
            UIManager:LoadUINew("DungeonSettlement", LogicServerInfo, self.DungeonIdCache, self.CombatData)
          end
        end)
      elseif Avatar and Avatar:IsInRougeLike() then
        UIManager:LoadUINew("RougeSettlement", LogicServerInfo)
      elseif CurDungeonType and CurDungeonType == CommonConst.DungeonType.Abyss then
        UIManager:LoadUINew("AbyssSettlement", LogicServerInfo)
      elseif CurDungeonType == CommonConst.DungeonType.Rift then
        self:LoadRiftSettlementUI(LogicServerInfo)
      elseif DataMgr.Dungeon[CurrentDungeonId] and DataMgr.Dungeon[CurrentDungeonId].IsGameEventDungeon then
        self:LoadGameEventSettlementUI(CurrentDungeonId, CurDungeonType, LogicServerInfo)
      elseif 80401 == CurrentDungeonId then
        self:LoadGameEventSettlementUI(CurrentDungeonId, CurDungeonType, LogicServerInfo)
      elseif CurDungeonType == CommonConst.DungeonType.AsyncCombat then
        UIManager:LoadUINew("CoopSettlement", LogicServerInfo)
      elseif "SoloTreasure" == CurDungeonType then
        local IsSoloWin = false
        if LogicServerInfo then
          IsSoloWin = LogicServerInfo[1]
        end
        if IsSoloWin and LogicServerInfo[7] and LogicServerInfo[7].ItemList and LogicServerInfo[7].ItemList[1] then
          UIManager:LoadUINew("SoloTreasureItemSettlement", LogicServerInfo)
        else
          UIManager:LoadUINew("SoloTreasureEvacuation", LogicServerInfo)
        end
      else
        UIManager:LoadUINew("DungeonSettlement", LogicServerInfo, self.DungeonIdCache, self.CombatData)
      end
    end
    
    local function OnBlackOutFinished()
      self.IsInSettlementScene = nil
      local GameState = UE4.UGameplayStatics.GetGameState(self)
      if GameState then
        GameState.IsInSettlementScene = true
      end
      if not DoMvp then
        OnMVPFinished()
      else
        UIManager:LoadUINew("SettlementMVP", OnMVPFinished, self.MVPInfo.MVPDamage, self.MVPInfo.MVPName, self:GetPlayerMVPDataByIndex(self.MVPInfo.MVPIndex))
      end
    end
    
    local bSkipOutAnim = false
    if DataMgr.Dungeon[CurrentDungeonId] and DataMgr.Dungeon[CurrentDungeonId].IsGameEventDungeon then
      bSkipOutAnim = true
    end
    local GameState = UE4.UGameplayStatics.GetGameState(self)
    if GameState and GameState.GameModeType == "SoloTreasure" then
      bSkipOutAnim = true
    end
    if GameState and GameState.GameModeType == "AsyncCombat" then
      bSkipOutAnim = true
    end
    if CurDungeonType == CommonConst.DungeonType.Rift then
      bSkipOutAnim = true
    end
    local BlackUI = UIManager:GetUI("DungeonBlackScreen")
    if not DoMvp then
      BlackUI:FadeOut(OnBlackOutFinished, bSkipOutAnim)
    end
    if Avatar and Avatar:IsInRougeLike() then
      return
    end
    local PlayerController = UE4.UGameplayStatics.GetPlayerController(self, 0)
    local PlayerCharacter = PlayerController:GetMyPawn()
    if self.UseExitLevel then
      local CurrentLevelEndPointTransform = self.ExitLevelEndPointTransformation
      local CurrentLevelEndPointLocation = CurrentLevelEndPointTransform.Translation
      local CurrentLevelEndPointRotation = CurrentLevelEndPointTransform.Rotation:ToRotator()
      PlayerCharacter:SetEndPointInfo(true, CurrentLevelEndPointLocation, CurrentLevelEndPointRotation)
      self.UseExitLevel = false
    end
    PlayerCharacter:SetCanInteractiveTrigger(false)
    if IsWin then
      local GameState = UE4.UGameplayStatics.GetGameState(self)
      if GameState then
        GameState:OnWCDungeonSettlement()
      end
    end
    self:PrePlayerDungeonSettlement(IsPlayWinMontage)
    if not DoMvp then
      self:PlayerDungeonSettlement(IsPlayWinMontage)
    else
      local PreviewSceneType = CommonConst.EPreviewSceneType.PreviewMVP
      local Path = CommonConst.PreviewScenePaths[PreviewSceneType]
      self.PreviewLevelName = "PreviewLevel" .. PreviewSceneType
      local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
      self.SettlemetnLevelLoader:LoadPreviewLevel(self.PreviewLevelName, Path, function()
        BlackUI:FadeOut(OnBlackOutFinished, bSkipOutAnim)
        if self.MVPInfo.MVPCharacter then
          self.MVPInfo.MVPCharacterOriginLoc = self.MVPInfo.MVPCharacter:K2_GetActorLocation()
          self.MVPInfo.MVPCharacterOriginRot = self.MVPInfo.MVPCharacter:K2_GetActorRotation()
          self.MVPInfo.MVPCharacter:K2_SetActorLocation(FVector(200000, 200000, 200000), false, nil, true)
          self.MVPInfo.MVPCharacter:K2_SetActorRotation(FRotator(0, 0, 0), false, nil, true)
          self.MVPInfo.MVPCharacter:PlayDungeonSettlementMVPMontage(self.MVPInfo.MVPMontage)
          self.MVPInfo.MVPCharacter:PlayDungeonSettlementMVPSequence(self.MVPInfo.MVPFolder)
        end
      end, FVector(200000, 200000, 200000), FRotator(0, 0, 0))
    end
  end
end

function BP_EMGameInstance_C:IsInTempScene()
  if self.IsDSOnDungeonFinish then
    return true
  end
  if self.IsInSettlementScene then
    return true
  end
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if GameState and GameState.IsInSettlementScene then
    return true
  end
  return false
end

function BP_EMGameInstance_C:StopSettlementSequence()
  EventManager:RemoveEvent(EventID.InLoading, self)
  USkillFeatureFunctionLibrary.SKillFeatureForceStop()
end

function BP_EMGameInstance_C:PrePlayerDungeonSettlement(PlayWinMontage)
  EventManager:AddEvent(EventID.InLoading, self, self.StopSettlementSequence)
  self.DungeonSettlementCharacter = {}
  self.DungeonSettlementData = nil
  local EMGameState = UE4.UGameplayStatics.GetGameState(self)
  if EMGameState then
    EMGameState.SettlementCharacters:Clear()
  end
  local IsInDungeon = EMGameState and EMGameState:IsInDungeon()
  if nil ~= self.ScenePlayers then
    local Avatar = GWorld:GetAvatar()
    if Avatar then
      if Avatar:IsInHardBoss() and not IsInDungeon then
        local HardBossId = Avatar.HardBossInfo.HardBossId
        DebugPrint("BP_EMGameInstance_C:PrePlayerDungeonSettlement HardBossId:", HardBossId)
        self.DungeonSettlementData = DataMgr.HardBossMain[HardBossId]
        if self.DungeonSettlementData == nil then
          EMGameState:ShowDungeonError("PrePlayerDungeonSettlement 梦魇SettlementData为空，请检查配表数据 HardBossId: " .. HardBossId, Const.DungeonErrorType.Settlement, Const.DungeonErrorTitle.Config)
        end
      else
        local DungeonId = self:GetCurrentDungeonId()
        DebugPrint("BP_EMGameInstance_C:PrePlayerDungeonSettlement DungeonId:", DungeonId)
        self.DungeonSettlementData = DataMgr.Dungeon[DungeonId]
        if self.DungeonSettlementData == nil then
          EMGameState:ShowDungeonError("PrePlayerDungeonSettlement 副本SettlementData为空，请检查配表数据 DungeonId: " .. DungeonId, Const.DungeonErrorType.Settlement, Const.DungeonErrorTitle.Config)
        end
      end
    end
    if self.DungeonSettlementData == nil then
      DebugPrint("error: BP_EMGameInstance_C:PrePlayerDungeonSettlement SettlementData is nil!")
    end
    local OriginLoc, OriginRot = self:CalculateSettlementOriginLoc(self.IsMoveToTempScene)
    local OriginTransform = FTransform(OriginRot:ToQuat(), OriginLoc)
    for i = 1, #self.ScenePlayers do
      if self.ScenePlayers[i].IsMainPlayer then
        local MainPlayer = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
        MainPlayer:InitCharacterInfo(self.ScenePlayers[i])
        MainPlayer:ResetOnSetEndPoint()
        MainPlayer:SetMainPlayerDungeonSettlementTransform(self.IsMoveToTempScene, OriginLoc, OriginRot)
        MainPlayer:OnPreDungeonSettlement()
        self.DungeonSettlementCharacter[i] = MainPlayer
        if i ~= self.MVPInfo.MVPIndex then
          MainPlayer:SetActorHideTag("SettlementMVP", true, false, true)
        else
          self.MVPInfo.MVPCharacter = MainPlayer
        end
        local Teammates = MainPlayer:GetAllTeammates()
        for _, Target in pairs(Teammates) do
          if Target ~= MainPlayer then
            Target:SetActorHideTag("DungeonSettlement", true, false, true)
          end
        end
      elseif not PlayWinMontage or self.DungeonSettlementData and self.DungeonSettlementData.NotShowTeammate then
      else
        local CurrentCharacter = self:GetWorld():SpawnActor(LoadClass("/Game/BluePrints/Char/BP_PlayerCharacter.BP_PlayerCharacter_C"), OriginTransform, UE4.ESpawnActorCollisionHandlingMethod.AlwaysSpawn)
        CurrentCharacter:InitCharacterInfo(self.ScenePlayers[i])
        CurrentCharacter:ResetOnSetEndPoint()
        CurrentCharacter:SetOtherPlayerDungeonSettlementTransform()
        CurrentCharacter:SetActorHideTag("InGame", false)
        self.DungeonSettlementCharacter[i] = CurrentCharacter
        if i ~= self.MVPInfo.MVPIndex then
          CurrentCharacter:SetActorHideTag("SettlementMVP", true, false, true)
        else
          self.MVPInfo.MVPCharacter = CurrentCharacter
        end
        if EMGameState then
          EMGameState.SettlementCharacters:Add(CurrentCharacter)
        end
      end
    end
  elseif EMGameState then
    local Avatar = GWorld:GetAvatar()
    if Avatar then
      if Avatar:IsInHardBoss() and not IsInDungeon then
        local HardBossId = Avatar.HardBossInfo.HardBossId
        EMGameState:ShowDungeonError("PrePlayerDungeonSettlement ScenePlayers为空，无法正常做结算表现 HardBossId: " .. HardBossId, Const.DungeonErrorType.Settlement, Const.DungeonErrorTitle.DataNil)
      else
        local DungeonId = self:GetCurrentDungeonId()
        EMGameState:ShowDungeonError("PrePlayerDungeonSettlement ScenePlayers为空，无法正常做结算表现 DungeonId: " .. DungeonId, Const.DungeonErrorType.Settlement, Const.DungeonErrorTitle.DataNil)
      end
    end
  end
end

function BP_EMGameInstance_C:PlayerDungeonSettlement(PlayWinMontage)
  if self.ScenePlayers ~= nil then
    for i = 1, #self.ScenePlayers do
      if self.ScenePlayers[i].IsMainPlayer then
        local Character = self.DungeonSettlementCharacter[i]
        if self.DungeonSettlementData and Character then
          Character:ResetIdle()
          Character:OnDungeonSettlement(PlayWinMontage, i, self.DungeonSettlementData)
          Character:SetActorHideTag("SettlementMVP", false, false, true)
        end
      elseif PlayWinMontage then
        local Character = self.DungeonSettlementCharacter[i]
        if self.DungeonSettlementData and Character then
          Character:ResetIdle()
          Character:OnDungeonSettlementByIndex(i, self.ScenePlayers[i].CurrentWeaponType, self.ScenePlayers[i].CurrentWeaponMeleeOrRanged, self.DungeonSettlementData)
          Character:SetActorHideTag("SettlementMVP", false, false, true)
        end
      end
    end
  end
end

function BP_EMGameInstance_C:CalculateSettlementOriginLoc(IsMoveToTempScene)
  local MainPlayer = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if IsMoveToTempScene then
    local EndPointSeqEnable, EndPointLocation, EndPointRotation = MainPlayer:GetEndPointInfo()
    if EndPointSeqEnable then
      return EndPointLocation, EndPointRotation
    end
  else
    local EMGameState = UE4.UGameplayStatics.GetGameState(self)
    local Avatar = GWorld:GetAvatar()
    local WorldCompositionSubSystem = UE4.USubsystemBlueprintLibrary.GetWorldSubsystem(self, UE4.UWorldCompositionSubSystem)
    local WCIsInDungeon = WorldCompositionSubSystem and WorldCompositionSubSystem:WCIsInDungeon()
    if Avatar and Avatar:IsInHardBoss() and not WCIsInDungeon then
      if Avatar.HardBossInfo then
        local HardBossId = Avatar.HardBossInfo.HardBossId
        if DataMgr.HardBossMain[HardBossId] then
          local PosDisplayName = DataMgr.HardBossMain[HardBossId].PosDisplayName
          local PlayerPoint = EMGameState:GetTargetPoint(PosDisplayName)
          local PlayerPointLoc = PlayerPoint:K2_GetActorLocation()
          local PlayerPointRot = PlayerPoint:K2_GetActorRotation()
          return PlayerPointLoc, PlayerPointRot
        end
      else
        local EndPointSeqEnable, EndPointLocation, EndPointRotation = MainPlayer:GetEndPointInfo()
        if EndPointSeqEnable then
          return EndPointLocation, EndPointRotation
        end
      end
    elseif WCIsInDungeon then
      local GameState = UE4.UGameplayStatics.GetGameState(self)
      if GameState then
        local SettlementPoint = GameState:GetNearestSettlementPoint(MainPlayer:K2_GetActorLocation())
        if SettlementPoint then
          local SettlementPointLoc = SettlementPoint:K2_GetActorLocation()
          local SettlementPointRot = SettlementPoint:K2_GetActorRotation()
          DebugPrint("CalculateSettlementOriginLoc Find Nearest Settlement Point:", SettlementPointLoc, SettlementPointRot)
          return SettlementPointLoc, SettlementPointRot
        end
      end
    end
  end
  return FVector(0, 0, 0), FRotator(0, 0, 0)
end

function BP_EMGameInstance_C:ProcessSettlementCharacter()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  Player:SetActorEnableCollision(true)
  local EMGameState = UE4.UGameplayStatics.GetGameState(self)
  if EMGameState then
    for i = 1, EMGameState.SettlementCharacters:Length() do
      local CurrentCharacter = EMGameState.SettlementCharacters:GetRef(i)
      if IsValid(CurrentCharacter) then
        CurrentCharacter:K2_DestroyActor()
      end
    end
    EMGameState.SettlementCharacters:Clear()
  end
  local PhantomTeammates = Player:GetPhantomTeammates()
  for _, Target in pairs(PhantomTeammates) do
    if Target ~= Player then
      Target:SetActorHideTag("DungeonSettlement", false, false, true)
    end
  end
end

function BP_EMGameInstance_C:LoadRiftSettlementUI(LogicServerInfo)
  if RiftSettlementLauncher.Open(LogicServerInfo) then
    return
  end
  DebugPrint("DungeonSettlement: Rift 专属结算未打开，回落 DungeonSettlement")
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  if UIManager then
    UIManager:LoadUINew("DungeonSettlement", LogicServerInfo, self.DungeonIdCache, self.CombatData)
  end
end

function BP_EMGameInstance_C:LoadGameEventSettlementUI(CurrentDungeonId, CurDungeonType, LogicServerInfo)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    DebugPrint("Error: DungeonSettlement: 找不到Avatar!")
    return
  end
  local IsWin, BattleInfo, Rewards, DungeonRewards, PlayerTime, GameTime, ClientRes = table.unpack(LogicServerInfo)
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  if CurDungeonType and "FeinaEvent" == CurDungeonType then
    local DungeonInfo = DataMgr.FeinaEventDungeon[CurrentDungeonId]
    local CurScore = 0
    local MaxScore = 0
    if self.CombatData and self.CombatData.CurScore then
      CurScore = self.CombatData.CurScore
    end
    if self.CombatData and self.CombatData.MaxScore then
      MaxScore = self.CombatData.MaxScore
    end
    local Params = {
      LevelScore = CurScore,
      IsWin = IsWin,
      Text_Title = "FeinaEvent_DungeonFinish_Title",
      Text_GetReward = "UI_Dungeon_First_Reward",
      ActivityId = DungeonInfo.SettlementId,
      IsNewRecord = CurScore > MaxScore,
      DungeonId = CurrentDungeonId,
      CheckOpenActivityId = DataMgr.EventConstant.FeinaEventId.ConstantValue
    }
    Params.ScoreInfo = {
      {
        text = string.format(GText("FeinaEvent_DungeonTask_1"), DungeonInfo.Level[1]),
        isFinish = CurScore >= DungeonInfo.Level[1]
      },
      {
        text = string.format(GText("FeinaEvent_DungeonTask_1"), DungeonInfo.Level[2]),
        isFinish = CurScore >= DungeonInfo.Level[2]
      },
      {
        text = string.format(GText("FeinaEvent_DungeonTask_1"), DungeonInfo.Level[3]),
        isFinish = CurScore >= DungeonInfo.Level[3]
      }
    }
    if DungeonRewards and next(DungeonRewards) ~= nil then
      Params.RewardsInfo = DungeonRewards
    end
    
    function Params.ContinueCallback()
      Avatar:EnterDungeon(CurrentDungeonId)
    end
    
    ActivityUtils.OpenActivitySettlement(DungeonInfo.SettlementId, CurrentDungeonId, Params)
  elseif CurDungeonType and "Paotai" == CurDungeonType then
    local CurScore = 0
    local MaxScore = 0
    local CurStar = 0
    if self.CombatData and self.CombatData.CurScore then
      CurScore = self.CombatData.CurScore
    end
    if self.CombatData and self.CombatData.MaxScore then
      MaxScore = self.CombatData.MaxScore
    end
    if self.CombatData and self.CombatData.CurStar then
      CurStar = self.CombatData.CurStar
    end
    local CurEventId = DataMgr.PaotaiEventConstant.PaotaiGameEventId.ConstantValue
    local Params = {
      LevelScore = CurScore,
      IsWin = IsWin,
      Text_Title = "FeinaEvent_DungeonFinish_Title",
      Text_GetReward = "FeinaEvent_DungeonFinish_Reward",
      ActivityId = CurEventId,
      IsNewRecord = CurScore > MaxScore,
      DungeonId = CurrentDungeonId
    }
    Params.ScoreInfo = {}
    local LeveDes = DataMgr.PaotaiMiniGame[CurrentDungeonId].LeveDes
    for i = 1, #LeveDes do
      table.insert(Params.ScoreInfo, {
        text = string.format(GText(LeveDes[i]), DataMgr.PaotaiMiniGame[CurrentDungeonId].Level[i]),
        isFinish = i <= CurStar
      })
    end
    
    function Params.ContinueCallback()
      local CustomParams = {
        PaotaiId = DataMgr.PaotaiMiniGame[CurrentDungeonId].Id
      }
      Avatar:EnterEventDungeon(nil, CurrentDungeonId, nil, CurEventId, CustomParams)
    end
    
    ActivityUtils.OpenActivitySettlement(DataMgr.PaotaiEventConstant.PaotaiGameEventId.ConstantValue, CurrentDungeonId, Params)
  elseif CurDungeonType and "SoloRaid" == CurDungeonType then
    local Avatar = GWorld:GetAvatar()
    if not Avatar then
      return nil
    end
    local IsFloorMode = GuildWarUtils.IsFloorMode()
    DebugPrint("ljl1111111   IsFloorMode", IsFloorMode)
    local CurScore = 0
    local MaxScore = 0
    local DisplayTime = 0
    local FloorId = 0
    local Floor = 0
    local IsNewRecord = false
    if IsFloorMode then
      if ClientRes and ClientRes.PassTime then
        DisplayTime = ClientRes.PassTime
      end
      if ClientRes and ClientRes.FloorId then
        FloorId = ClientRes.FloorId
        Floor = GuildWarUtils.GetRaidFloorById(FloorId)
      end
      if Floor > 0 and DisplayTime > 0 then
        local MaxFloor = self.CombatData.HistoryMaxFloor or 0
        local MaxFloorPassTime = self.CombatData.HistoryMaxFloorPassTime or 0
        IsNewRecord = Floor > MaxFloor or Floor == MaxFloor and DisplayTime < MaxFloorPassTime
      end
    else
      if ClientRes and ClientRes.ResRaidScore then
        CurScore = ClientRes.ResRaidScore
      end
      if ClientRes and ClientRes.RawTimeRemain then
        DisplayTime = ClientRes.RawTimeRemain
      end
      MaxScore = self.CombatData.MaxScore or 0
      IsNewRecord = CurScore > MaxScore
    end
    local CurrentRaidSeasonId = Avatar.CurrentRaidSeasonId
    local RaidSeason = Avatar.RaidSeasons[CurrentRaidSeasonId]
    local EventId = DataMgr.RaidSeason[CurrentRaidSeasonId] and DataMgr.RaidSeason[CurrentRaidSeasonId].EventId or DataMgr.RaidSeason[1].EventId
    local IsShowReturnText = false
    local RaidDungeonConfig = DataMgr.RaidDungeon[CurrentDungeonId]
    if RaidDungeonConfig and RaidDungeonConfig.TicketNum then
      for _, TicketCount in pairs(RaidDungeonConfig.TicketNum) do
        if TicketCount and TicketCount > 0 then
          IsShowReturnText = true
          break
        end
      end
    end
    
    local function MergeRewardTable(target, source)
      if not source then
        return
      end
      for key, value in pairs(source) do
        if type(value) == "table" then
          if not target[key] then
            target[key] = {}
          end
          MergeRewardTable(target[key], value)
        elseif target[key] and type(target[key]) == "number" and type(value) == "number" then
          target[key] = target[key] + value
        else
          target[key] = value
        end
      end
    end
    
    local MergedRewards = {}
    if Rewards then
      MergeRewardTable(MergedRewards, Rewards)
    end
    if DungeonRewards then
      MergeRewardTable(MergedRewards, DungeonRewards)
    end
    local ResId, ConsumeTicketCount, CurrentTicketCount = GuildWarUtils.GetDungeonTicketInfo(CurrentDungeonId)
    if ClientRes and ClientRes.IsWin ~= nil then
      IsWin = ClientRes.IsWin
    end
    local Params = {
      IsWin = IsWin,
      Text_Title = "FeinaEvent_DungeonFinish_Title",
      Text_GetReward = "FeinaEvent_DungeonFinish_Reward",
      ActivityId = EventId,
      IsNewRecord = IsNewRecord,
      DungeonId = CurrentDungeonId,
      RaidSeasonId = CurrentRaidSeasonId,
      FloorId = FloorId,
      Floor = Floor,
      RewardsInfo = MergedRewards,
      IsShowReturnText = IsShowReturnText,
      TimeRemain = math.floor(DisplayTime or 0)
    }
    if not IsFloorMode then
      Params.LevelScore = math.floor(CurScore)
    else
      Params.PassTime = DisplayTime or 0
    end
    if ResId > 0 and ConsumeTicketCount > 0 then
      Params.CostParams = {
        ResourceId = ResId,
        Numerator = CurrentTicketCount,
        Denominator = ConsumeTicketCount,
        bShowDenominator = true,
        Owner = nil
      }
    end
    
    function Params.ContinueCallback()
      return GuildWarUtils.EnterGuildWarAgain(CurrentDungeonId, EventId, FloorId)
    end
    
    ActivityUtils.OpenActivitySettlement(EventId, CurrentDungeonId, Params)
  elseif CurDungeonType and "Temple" == CurDungeonType then
    local CurScore = 0
    local MaxScore = 0
    local CurStar = 0
    if self.CombatData and self.CombatData.Score then
      CurScore = self.CombatData.Score
    end
    if self.CombatData and self.CombatData.Score then
      MaxScore = self.CombatData.Score
    end
    if self.CombatData and self.CombatData.StarLevel then
      CurStar = self.CombatData.StarLevel
    end
    local TempleLevelInfo = DataMgr.TempleEventLevel[CurrentDungeonId]
    local TempleTypeInfo = TempleLevelInfo and DataMgr.TempleEventType[TempleLevelInfo.TempleTypeId]
    local EventId = TempleTypeInfo and TempleTypeInfo.EventId
    if not EventId then
      DebugPrint("Temple event config missing, DungeonId:", CurrentDungeonId)
      return
    end
    local Params = {
      LevelScore = CurScore,
      IsWin = IsWin,
      Text_Title = "TempleSolo_DungeonFinish_Title",
      Text_GetReward = "TempleSolo_DungeonFinish_Reward",
      ActivityId = EventId,
      IsNewRecord = CurScore > MaxScore,
      DungeonId = CurrentDungeonId,
      Text_TotalScore = "TempleSolo_Total_Time"
    }
    Params.ScoreInfo = {}
    local TempleInfo = DataMgr.Temple[CurrentDungeonId]
    for i = 1, #TempleInfo.RatingRange do
      local TextInfo = ""
      local Target = TempleInfo.RatingRange[i]
      local TextRule2 = ""
      if TempleInfo.SucRule == "Time" or TempleInfo.SucRule == "CountDown" then
        TextRule2 = "SECONDS"
      elseif "Score" == TempleInfo.SucRule then
        TextRule2 = "SCORE"
      elseif TempleInfo.SucRule == "Collect" then
        TextRule2 = "COUNT"
      end
      if nil == Target then
        TextInfo = ""
      elseif 0 == Target then
        TextInfo = GText("UI_TEMPLE_SUCRULE_ZERO")
      elseif TempleInfo.SucRule == "CountDown" and TempleInfo.UIShowType and TempleInfo.UIShowType > 0 then
        TextInfo = string.format(GText("UI_TEMPLE_SUCRULE_COUNTDOWN_" .. TempleInfo.UIShowType), 100 - Target)
      elseif "SCORE" == TextRule2 or "COUNT" == TextRule2 then
        TextInfo = GText("UI_TEMPLE_SUCRULE_" .. string.upper(TempleInfo.SucRule)) .. Target
      else
        TextInfo = GText("UI_TEMPLE_SUCRULE_" .. string.upper(TempleInfo.SucRule)) .. Target .. GText("UI_TEMPLE_MEASURE_" .. TextRule2)
      end
      table.insert(Params.ScoreInfo, {
        text = TextInfo,
        isFinish = i <= CurStar
      })
    end
    local IsHardMode = TempleLevelInfo.IsHardMode
    if IsHardMode then
      Params.IconPath = "/Game/UI/Texture/Static/Atlas/Activity/Temple/Solo/T_Activity_Temple_Solo_Star_Challenge.T_Activity_Temple_Solo_Star_Challenge"
      Params.IconPath_2 = "/Game/UI/Texture/Static/Atlas/Activity/Temple/Solo/T_Activity_Temple_Solo_Star_Challenge_Empty.T_Activity_Temple_Solo_Star_Challenge_Empty"
    end
    
    function Params.ContinueCallback()
      Avatar:EnterEventDungeon(nil, CurrentDungeonId, nil, EventId)
    end
    
    ActivityUtils.OpenActivitySettlement(EventId, CurrentDungeonId, Params)
  elseif CurDungeonType and "MonsterRush" == CurDungeonType then
    local WuyoushengEventLevelData = DataMgr.WuyoushengEventLevel[CurrentDungeonId]
    local FinishTime = math.floor(self.CombatData.FinishTime or 0)
    local Params = {
      LevelScore = string.format("%d:%02d", math.floor(FinishTime / 60), FinishTime % 60),
      IsWin = IsWin,
      Text_Title = "FeinaEvent_DungeonFinish_Title",
      ActivityId = WuyoushengEventLevelData.EventId,
      DungeonId = CurrentDungeonId,
      Text_TotalScore = "UI_Wuyousheng_FinishTime"
    }
    Params.ScoreInfo = {}
    for i = 1, 3 do
      local LevelGoalRequiredTime1 = WuyoushengEventLevelData.LevelGoalRequiredTime1[i]
      local GoalText
      local IsFinish = false
      if -1 == LevelGoalRequiredTime1 then
        GoalText = GText("Wuyousheng_Target_FinishLevel")
        IsFinish = IsWin
      else
        GoalText = string.format(GText("Wuyousheng_Target_LevelLimitTime"), LevelGoalRequiredTime1)
        IsFinish = IsWin and FinishTime <= LevelGoalRequiredTime1
      end
      table.insert(Params.ScoreInfo, {text = GoalText, isFinish = IsFinish})
    end
    if DungeonRewards and next(DungeonRewards) ~= nil then
      Params.RewardsInfo = DungeonRewards
    end
    
    function Params.ContinueCallback()
      Avatar:EnterEventDungeon(nil, CurrentDungeonId, nil, WuyoushengEventLevelData.EventId)
    end
    
    ActivityUtils.OpenActivitySettlement(WuyoushengEventLevelData.EventId, CurrentDungeonId, Params)
  elseif CurDungeonType and "WeaponVerify" == CurDungeonType then
    local WeaponVerifyEventLevelData = DataMgr.WeaponVerifyEventLevel[CurrentDungeonId]
    local FinishTime = math.floor(ClientRes and ClientRes.TimeElapsed or PlayerTime or 0)
    local TotalTime = DataMgr.WeaponVerify[CurrentDungeonId].TotalTime or 0
    local EventId = 103026
    local Params = {
      TimeRemain = FinishTime,
      IsWin = IsWin,
      Text_Title = "FeinaEvent_DungeonFinish_Title",
      ActivityId = EventId,
      DungeonId = CurrentDungeonId,
      Text_TotalTime = "UI_Wuyousheng_FinishTime"
    }
    Params.ScoreInfo = {}
    for i = 1, 3 do
      local LevelGoalRequiredTime1 = WeaponVerifyEventLevelData.LevelGoalRequiredTime[i]
      local GoalText
      local IsFinish = false
      if -1 == LevelGoalRequiredTime1 then
        GoalText = GText("WeaponVerify_Target_FinishLevel")
        IsFinish = IsWin
      else
        GoalText = string.format(GText("WeaponVerify_Target_LevelLimitTime"), LevelGoalRequiredTime1)
        IsFinish = IsWin and LevelGoalRequiredTime1 <= TotalTime - FinishTime
      end
      table.insert(Params.ScoreInfo, {text = GoalText, isFinish = IsFinish})
    end
    if DungeonRewards and next(DungeonRewards) ~= nil then
      Params.RewardsInfo = DungeonRewards
    end
    
    function Params.ContinueCallback()
      Avatar:EnterEventDungeon(nil, CurrentDungeonId, nil, EventId)
    end
    
    ActivityUtils.OpenActivitySettlement(EventId, CurrentDungeonId, Params)
  elseif CurDungeonType and "AutoChess" == CurDungeonType then
    local GameMode = UE4.UGameplayStatics.GetGameMode(self)
    local MissionType = 1
    local MissionId = 1001
    local AutochessActivityId = CommonConst.AutoChessEventId
    local AutoChessMissionInfo = DataMgr.AutoChessMission
    if not AutoChessMissionInfo then
      return
    end
    for Index, Info in pairs(AutoChessMissionInfo) do
      if Info.DungeonId == CurrentDungeonId then
        MissionType = Info.MissionType
        MissionId = Info.MissionId
        AutochessActivityId = Info.SettlementID
      end
    end
    local Params = {
      ActivityId = AutochessActivityId,
      MissionId = MissionId,
      IsWin = IsWin,
      Text_GetReward = "UI_AutoChess_WinReward",
      DungeonType = "AutoChess",
      ContinueCallback = function()
        local GameMode = UE4.UGameplayStatics.GetGameMode(GWorld.GameInstance)
        if GameMode and GameMode.UnRegisterWorldTravelDelegate then
          GameMode:UnRegisterWorldTravelDelegate()
        end
        if 3 == MissionType then
          Avatar:EnterEventDungeon(function(Ret)
            if Ret and Ret == ErrorCode.RET_SUCCESS then
              DebugPrint("AutoChessContinueSuccess MissionType == 3 RetCode:", Ret)
            else
              DebugPrint("AutoChessContinueFail MissionType == 3 RetCode:", Ret)
              self.AutoChessMissionId = nil
              Avatar:ExitDungeonSettlement()
            end
          end, CurrentDungeonId, 0, AutochessActivityId, {
            ShareCode = ClientRes and ClientRes.ShareCode,
            MissionId = MissionId,
            IsShareChallenge = true
          })
          return
        end
        Avatar:EnterDungeonAgain(function(Ret)
          if Ret and Ret == ErrorCode.RET_SUCCESS then
            DebugPrint("AutoChessContinueSuccess RetCode:", Ret)
          else
            DebugPrint("AutoChessContinueFail RetCode:", Ret)
            self.AutoChessMissionId = nil
            Avatar:ExitDungeonSettlement()
          end
        end, nil, {MissionId = MissionId})
      end,
      BattleInfo = self.CombatData.AutoChessBattleInfo,
      RewardsInfo = DungeonRewards,
      MissionType = MissionType,
      BattleInfoTextName = "UI_BATTLE_DATA"
    }
    if 2 == MissionType then
      Params.PreRankLevel = self.PreRankLevel or 1
      Params.PreRankScore = self.PreRankScore or 0
      Params.RankLevel = Avatar.AutoChess.RankLevel
      Params.RankScore = Avatar.AutoChess.RankScore
      Params.Point = ClientRes.Point
    end
    if self.bAutoChessDeploying then
      local Avatar = GWorld:GetAvatar()
      if not Avatar then
        return
      end
      self.bAutoChessDeploying = nil
      self.AutoChessMissionId = MissionId
      self.IsWin = IsWin
      local ExitDungeonData = self:GetExitDungeonData()
      if ExitDungeonData then
        ExitDungeonData.Type = "AutoChess"
      else
        ExitDungeonData = {Type = "AutoChess"}
      end
      GWorld.GameInstance:SetExitDungeonData(ExitDungeonData)
      Avatar:ExitDungeonSettlement()
    else
      ActivityUtils.OpenActivitySettlement(AutochessActivityId, nil, Params)
    end
  else
    UIManager:LoadUINew("DungeonSettlement", LogicServerInfo, self.DungeonIdCache, self.CombatData)
  end
end

function BP_EMGameInstance_C:CheckMaintenanceInfo(RequestHotNum, Callback)
  CdnTool:GetMaintenance(RequestHotNum, function(Maintenances)
    self:GetMaintenanceCb(RequestHotNum, Maintenances, Callback)
  end)
end

function BP_EMGameInstance_C:JumpToHomepage(RequestHotNum)
  CdnTool:GetMaintenanceInterceptUrl(RequestHotNum, function(InterceptUrl)
    local JumpURL
    if InterceptUrl and InterceptUrl.mediumList then
      local ChannelId = Utils.HeroUSDKSubsystem():GetChannelId()
      local ImgChannelId = Utils.HeroUSDKSubsystem():GetMirrorChannelId()
      for _, Data in ipairs(InterceptUrl.mediumList) do
        if self:CheckMaintenancePakInfos(ChannelId, ImgChannelId, Data.pakInfos) then
          JumpURL = Data.content and Data.content[1] and Data.content[1].url
          local SystemLanguage = EMCache:Get("SystemLanguage")
          for _, InfoContent in ipairs(Data.content) do
            if InfoContent.language and InfoContent.language.code == SystemLanguage then
              JumpURL = InfoContent.url
              break
            end
          end
          break
        end
      end
    end
    if JumpURL then
      UE4.UKismetSystemLibrary.LaunchURL(JumpURL)
    end
  end)
end

function BP_EMGameInstance_C:CheckMaintenancePakInfos(ChannelId, ImgChannelId, PakInfos)
  if not PakInfos then
    return false
  end
  if -1 == ChannelId and -1 == ImgChannelId then
    return true
  end
  for _, PakInfo in ipairs(PakInfos) do
    local Code = type(PakInfo) == "table" and PakInfo.code or PakInfo
    local EInfo = Code and DataMgr.ExamineInfo[Code]
    if EInfo and EInfo.ChannelID == ChannelId and EInfo.MirrorChannelID == ImgChannelId then
      return true
    end
  end
  return false
end

function BP_EMGameInstance_C:GetMaintenanceCb(RequestHotNum, Maintenances, Callback)
  local IsSuccess = true
  local bHasContent = false
  if Maintenances then
    local ChannelId = Utils.HeroUSDKSubsystem():GetChannelId()
    local ImgChannelId = Utils.HeroUSDKSubsystem():GetMirrorChannelId()
    local Now = TimeUtils.NowTime()
    for _, Info in pairs(Maintenances) do
      if Info.Content and #Info.Content > 0 and Now > Info.StartTimestamp and Now < Info.EndTimestamp and self:CheckMaintenancePakInfos(ChannelId, ImgChannelId, Info.pakInfos) then
        local Content
        local SystemLanguage = EMCache:Get("SystemLanguage")
        for _, InfoContent in ipairs(Info.Content) do
          if InfoContent.language == SystemLanguage then
            Content = InfoContent
            break
          end
        end
        if Content then
          IsSuccess = false
          local Params = {}
          Params.ShortText = Content.body
          
          function Params.RightCallbackFunction()
            self:JumpToHomepage(RequestHotNum)
          end
          
          UIManager(self):ShowCommonPopupUI(100205, Params)
          bHasContent = true
          break
        end
      end
    end
  end
  if Callback then
    Callback(IsSuccess, bHasContent)
  end
end

function BP_EMGameInstance_C:SetProgressData(DataTable, PlayerSlice)
  self.InterruptProgressData = DataTable
  self.PlayerSliceData = PlayerSlice
end

function BP_EMGameInstance_C:GetProgressData()
  return self.InterruptProgressData
end

function BP_EMGameInstance_C:GetPlayerSliceData()
  return self.PlayerSliceData
end

function BP_EMGameInstance_C:ClearProgressData()
  self.InterruptProgressData = nil
end

function BP_EMGameInstance_C:ClearPlayerSliceData()
  self.PlayerSliceData = nil
end

function BP_EMGameInstance_C:SetExitDungeonData(DataTable)
  self.ExitDungeonData = DataTable
end

function BP_EMGameInstance_C:GetExitDungeonData()
  return self.ExitDungeonData
end

function BP_EMGameInstance_C:SetPreHighestUnlockedFloor(FloorNum)
  self.HighestUnlockedFloor = FloorNum
end

function BP_EMGameInstance_C:GetPreHighestUnlockedFloor()
  return self.HighestUnlockedFloor
end

function BP_EMGameInstance_C:ClearExitDungeonData()
  self.ExitDungeonData = nil
end

function BP_EMGameInstance_C:LoadLogoAtEndOfPrologue()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local PrologueEndLogoUI = UIManager:LoadUI(UIConst.PROLOGUEENDLOGO, "PrologueEndLogo", UIConst.ZORDER_ABOVE_ALL)
  if nil ~= PrologueEndLogoUI then
    PrologueEndLogoUI:Show("Talk")
  end
  self.LogoLanguageMap = {
    TextMapContent = "CN_In",
    ContentEN = "EN_In",
    ContentJP = "JP_In",
    ContentKR = "KR_In",
    ContentTC = "TC_In"
  }
end

function BP_EMGameInstance_C:UnLoadLogoAtEndOfPrologue()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local PrologueEndLogoUI = UIManager:GetUIObj("PrologueEndLogo")
  PrologueEndLogoUI:Close()
end

function BP_EMGameInstance_C:ShowLogoAtEndOfPrologue()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local PrologueEndLogoUI = UIManager:GetUIObj("PrologueEndLogo")
  local LogoIn = self.LogoLanguageMap[CommonConst.SystemLanguage] or self.LogoLanguageMap[CommonConst.SystemLanguages.EN]
  PrologueEndLogoUI:PlayAnimation(PrologueEndLogoUI[LogoIn])
end

function BP_EMGameInstance_C:ShowWhiteAtEndOfPrologue()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local PrologueEndLogoUI = UIManager:GetUIObj("PrologueEndLogo")
  PrologueEndLogoUI:PlayAnimation(PrologueEndLogoUI.Static_Img_BottomMask_In)
end

function BP_EMGameInstance_C:ShowBlackAtEndOfPrologue()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local PrologueEndLogoUI = UIManager:GetUIObj("PrologueEndLogo")
  PrologueEndLogoUI:PlayAnimation(PrologueEndLogoUI.Black_In)
end

function BP_EMGameInstance_C:HideLogoAtEndOfPrologue()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local PrologueEndLogoUI = UIManager:GetUIObj("PrologueEndLogo")
  PrologueEndLogoUI:PlayAnimation(PrologueEndLogoUI.Logo_Out)
end

function BP_EMGameInstance_C:HideBlackAtEndOfPrologue()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local PrologueEndLogoUI = UIManager:GetUIObj("PrologueEndLogo")
  PrologueEndLogoUI:PlayAnimation(PrologueEndLogoUI.Black_Out)
end

function BP_EMGameInstance_C:PrologueLogoSetFirstDialog()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local PrologueEndLogoUI = UIManager:GetUIObj("PrologueEndLogo")
  PrologueEndLogoUI.Text_ChapterDesc:SetText(GText("UI_LOGO_DIALOGUE_10018201"))
  PrologueEndLogoUI.Text_WorldDesc:SetText(GText("UI_LOGO_DIALOGUE_10018201_WORLD"))
  PrologueEndLogoUI:PlayAnimation(PrologueEndLogoUI.Text_In)
end

function BP_EMGameInstance_C:PrologueLogoUnSetFirstDialog()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local PrologueEndLogoUI = UIManager:GetUIObj("PrologueEndLogo")
  PrologueEndLogoUI:PlayAnimation(PrologueEndLogoUI.Text_Out)
end

function BP_EMGameInstance_C:PrologueLogoSetSecondDialog()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local PrologueEndLogoUI = UIManager:GetUIObj("PrologueEndLogo")
  PrologueEndLogoUI.Text_ChapterDesc:SetText(GText("UI_LOGO_DIALOGUE_10018202"))
  PrologueEndLogoUI.Text_WorldDesc:SetText(GText("UI_LOGO_DIALOGUE_10018202_WORLD"))
  PrologueEndLogoUI:PlayAnimation(PrologueEndLogoUI.Text_In)
end

function BP_EMGameInstance_C:PrologueLogoUnSetSecondDialog()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local PrologueEndLogoUI = UIManager:GetUIObj("PrologueEndLogo")
  PrologueEndLogoUI:PlayAnimation(PrologueEndLogoUI.Text_Out)
end

function BP_EMGameInstance_C:OnGlobalGameUITagChanged(OldTag, NewTag)
  DebugPrint("LHQ_OnGlobalGameUITagChanged: start")
  if "" == NewTag then
    self:TriggerAllNpcPauseAndHide("None")
  else
    self:TriggerAllNpcPauseAndHide(NewTag)
  end
  DebugPrint("LHQ_OnGlobalGameUITagChanged: end")
end

function BP_EMGameInstance_C:TriggerAllNpcPauseAndHide(NewTag)
  DebugPrint("LHQ_OnGlobalGameUITagChanged_HideNpc: start")
  local IsNoneTag = "None" == NewTag
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if not GameState then
    return
  end
  local Player
  
  local function PlayHideActorEffect(Actor)
    if Actor.FXComponent then
      Actor:SetTickableWhenPaused(true)
    end
    if Actor.FXComponent then
      Actor.FXComponent:PlayEffectByIDParams(302, {bTickEvenWhenPaused = true, NotAttached = true})
    else
      if not Player then
        Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
      end
      if Player and Player.FXComponent then
        local Location = Actor:K2_GetActorLocation()
        Player.FXComponent:PlayEffectByIDParams(302, {
          UseAbsoluteLocation = true,
          Location = {
            Location.X,
            Location.Y,
            Location.Z
          },
          bTickEvenWhenPaused = true
        })
      end
    end
  end
  
  local NpcCharacterMap = GameState.NpcCharacterMap:ToTable()
  local NpcDataTable = DataMgr.Npc
  if IsNoneTag then
    for _, Npc in pairs(NpcCharacterMap) do
      Npc:SetActorHideTag("GlobalTimeDilation", false, false, true)
      DebugPrint("LHQ_OnGlobalGameUITagChanged_HideNpc: " .. NewTag .. " Npc: " .. Npc:GetName() .. " IsHidden: " .. tostring(Npc.bHidden))
    end
  else
    for _, Npc in pairs(NpcCharacterMap) do
      local NpcData = NpcDataTable[Npc.UnitId]
      if nil ~= NpcData then
        local TagList = NpcData.GlobalGameUITagList
        if nil ~= TagList then
          for _, value in pairs(TagList) do
            if value == NewTag then
              Npc:TriggerNpcGlobalTimeDilation(true)
              Npc:SetActorHideTag("GlobalTimeDilation", false, false, true)
              goto lbl_101
            end
          end
        end
      end
      if not Npc.HideTags or 0 == Npc.HideTags:Num() then
        Npc:TriggerNpcGlobalTimeDilation(true)
        PlayHideActorEffect(Npc)
      end
      Npc:SetActorHideTag("GlobalTimeDilation", true, false, true)
      ::lbl_101::
      DebugPrint("LHQ_OnGlobalGameUITagChanged_HideNpc: " .. NewTag .. " Npc: " .. Npc:GetName() .. " IsHidden: " .. tostring(Npc.bHidden))
    end
  end
  local CustomNpcs = GameState.CustomNpcSet:ToTable()
  if IsNoneTag then
    for _, CustomNpc in pairs(CustomNpcs) do
      CustomNpc:SetCustomNpcHideTag("GlobalTimeDilation", false)
      CustomNpc:SetCollisionDisableTag("GlobalTimeDilation", false)
      DebugPrint("LHQ_OnGlobalGameUITagChanged_HideNpc: " .. NewTag .. " Npc: " .. CustomNpc:GetName() .. " IsHidden: " .. tostring(CustomNpc.bHidden))
    end
  else
    for _, CustomNpc in pairs(CustomNpcs) do
      if not CustomNpc.HideTags or 0 == CustomNpc.HideTags:Num() then
        PlayHideActorEffect(CustomNpc)
      end
      CustomNpc:SetCustomNpcHideTag("GlobalTimeDilation", true)
      CustomNpc:SetCollisionDisableTag("GlobalTimeDilation", true)
      DebugPrint("LHQ_OnGlobalGameUITagChanged_HideNpc: " .. NewTag .. " Npc: " .. CustomNpc:GetName() .. " IsHidden: " .. tostring(CustomNpc.bHidden))
    end
  end
  DebugPrint("LHQ_OnGlobalGameUITagChanged_HideNpc: end")
end

function BP_EMGameInstance_C:BindGamepadEvent()
  local GameInputModeSubsystem = self:GetGameUIManager():GetGameInputModeSubsystem(self)
  if GameInputModeSubsystem then
    GameInputModeSubsystem.OnInputMethodChanged:Add(self, self.SendInputDiviceChangeMessage)
  end
end

function BP_EMGameInstance_C:UnBindGamepadEvent()
  local GameInputModeSubsystem = self:GetGameUIManager():GetGameInputModeSubsystem(self)
  if GameInputModeSubsystem then
    GameInputModeSubsystem.OnInputMethodChanged:Remove(self, self.SendInputDiviceChangeMessage)
  end
end

local function ParseGMBlockActivity(BlockActivity)
  local Result = {}
  if not BlockActivity or "" == BlockActivity then
    return Result
  end
  for ActivityIdStr in string.gmatch(tostring(BlockActivity), "[^,]+") do
    local ActivityId = tonumber(ActivityIdStr)
    if ActivityId then
      Result[ActivityId] = true
    end
  end
  return Result
end

function BP_EMGameInstance_C:LoadGMHyperLink()
  self.GMHyperLink = ""
  self.GMBlockActivityMap = {}
  local Path = "/PakJumpUrl/PakJumpUrl.json"
  CdnTool:GetGMUrlLink(Path, function(UrlLinkTable)
    DebugPrint("ReceiveInit GetGMUrlLink enter callback")
    if UrlLinkTable then
      DebugPrint("ReceiveInit GetGMUrlLink enter callback UrlLinkTable valid")
      for _, Info in pairs(UrlLinkTable) do
        DebugPrint("ReceiveInit GetGMUrlLink enter callback print ChannelID: ", Info.ChannelId)
        DebugPrint("ReceiveInit GetGMUrlLink enter callback print MirrorChannelId: ", Info.ImgChannelId)
        DebugPrint("ReceiveInit GetGMUrlLink enter callback print blockActivity: ", Info.blockActivity)
        if Info.ChannelId and Info.ChannelId == HeroUSDKSubsystem(self):GetChannelId() then
          DebugPrint("ReceiveInit GetGMUrlLink enter callback ChannelID matched: ", Info.ChannelId)
          local MirrorChannelID = Info.ImgChannelId
          MirrorChannelID = MirrorChannelID or 0
          local SDKMirrorChannelID = HeroUSDKSubsystem(self):GetMirrorChannelId()
          if SDKMirrorChannelID <= 0 then
            SDKMirrorChannelID = 0
          end
          if MirrorChannelID == SDKMirrorChannelID then
            DebugPrint("ReceiveInit GetGMUrlLink enter callback MirrorChannelID matched: ", MirrorChannelID)
            self.GMHyperLink = Info.JumpUrl or ""
            self.GMBlockActivityMap = ParseGMBlockActivity(Info.blockActivity)
            DebugPrint("ReceiveInit GetGMUrlLink enter callback Info.JumpUrl: ", Info.JumpUrl)
            DebugPrint("ReceiveInit GetGMUrlLink enter callback Info.blockActivity: ", Info.blockActivity)
            break
          end
        end
      end
    end
  end)
end

function BP_EMGameInstance_C:ReceiveInit()
  GWorld.GameInstance = self
  if IsDedicatedServer(self) then
    return
  end
  ReddotManager._Init()
  
  function self:OnApplicationWillEnterBackground()
    EventManager:FireEvent(EventID.ApplicationWillEnterBackground)
    EMCache:SaveAll(false)
  end
  
  self.ApplicationWillEnterBackgroundDelegate:Add(self, self.OnApplicationWillEnterBackground)
  
  function self:OnApplicationHasEnteredForeground()
    EventManager:FireEvent(EventID.ApplicationHasEnteredForeground)
  end
  
  self.ApplicationHasEnteredForegroundDelegate:Add(self, self.OnApplicationHasEnteredForeground)
  
  function self:OnApplicationWillDeactivate()
    EventManager:FireEvent(EventID.ApplicationWillDeactivate)
    EMCache:SaveAll(false)
  end
  
  self.ApplicationWillDeactivateDelegate:Add(self, self.OnApplicationWillDeactivate)
  
  function self:OnApplicationHasReactivated()
    EventManager:FireEvent(EventID.ApplicationHasReactivated)
  end
  
  self.ApplicationHasReactivatedDelegate:Add(self, self.OnApplicationHasReactivated)
  EventManager:AddEvent(EventID.WindowMinimizedChanged, self, self.OnWindowMinimizedChanged)
  local TeammateEffects = EMCache:Get("TeammateEffects")
  if TeammateEffects then
    UEMGameInstance.SetFriendFXQuality(TeammateEffects)
  else
    local NowContentPerformance = self.GetGameplayScalabilityLevel()
    UEMGameInstance.SetFriendFXQuality(NowContentPerformance <= 1 and 0 or 1)
  end
  self.CacheShowRewardUIParams = {}
  EventManager:AddEvent(EventID.TalkHiddenGameUI, self, self.OnTalkHiddenGameUIChange)
  EventManager:AddEvent(EventID.ConditionComplete, self, self.OnConditionComplete)
end

function BP_EMGameInstance_C:OnApplicationWillTerminate()
  self.ApplicationWillTerminateDelegate:Clear()
  EMCache:SaveAll(false)
end

function BP_EMGameInstance_C:OnWindowMinimizedChanged(bIsMinimized)
  if bIsMinimized then
    local LockFrameRate = EMLuaConst.WindowMinimizedFrameRate or 0
    if LockFrameRate > 0 then
      UKismetSystemLibrary.ExecuteConsoleCommand(self, string.format("t.MaxFPS %d", LockFrameRate), nil)
    end
    EMCache:SaveAll(false)
  else
    local GameUserSettings = UE4.UGameUserSettings:GetGameUserSettings()
    local FrameRateLimit = IsValid(GameUserSettings) and GameUserSettings:GetFrameRateLimit() or 0
    if FrameRateLimit and FrameRateLimit > 0 then
      UKismetSystemLibrary.ExecuteConsoleCommand(self, string.format("t.MaxFPS %d", math.floor(FrameRateLimit)), nil)
    else
      self:SetUnfixedFrameRate()
    end
  end
end

function BP_EMGameInstance_C:ReceiveShutdown()
  if IsDedicatedServer(self) then
    return
  end
  if self.bAFKWidgetLaunched then
    self.bAFKWidgetLaunched = false
    local bOk, Err = pcall(function()
      UE4.UEMTaskbarRewardLibrary.ShutdownTaskbarRewardWidget()
    end)
    if bOk then
      DebugPrint("[AFK] Shutdown taskbar widget on game exit")
    else
      DebugPrint("[AFK] Shutdown taskbar widget failed: " .. tostring(Err))
    end
  end
  UE.UAnnounceHttpServerSubsystem.GetInstance(self):StopAnnouncementServer()
  local ShundownCount = EMCache:Get("ShundownCount") or 0
  EMCache:Set("ShundownCount", ShundownCount + 1)
  ShundownCount = EMCache:Get("ShundownCount") or 0
  ReddotManager._Close()
  EMCache:SaveAll(true)
  if not URuntimeCommonFunctionLibrary.IsPlayInEditor(self) then
    UEMGameInstance.ForceQuitGame()
  end
end

function BP_EMGameInstance_C:InitGameSetting()
  self:InitGameSystemLanguage()
  self:InitGameSystemVoice()
  self:InitGameInterfaceMode()
  self:InitGameMuteBackstage()
  self:InitHideBackWeapons()
  self:InitVoiceGuide()
  self:InitAutoFashionSwitch()
end

function BP_EMGameInstance_C:InitStartupPerformanceSetting()
  SettingUtils.InitPerformanceSetting()
end

function BP_EMGameInstance_C:InitVoiceGuide()
  local OptionConfig = DataMgr.Option.VoiceGuide
  if not OptionConfig then
    return
  end
  local Value = EMCache:Get("VoiceGuide")
  if nil == Value then
    if CommonUtils.GetRuntimePlatform(self) == "Mobile" and OptionConfig.DefaultValueM then
      Value = OptionConfig.DefaultValueM == "True"
    else
      Value = "True" == OptionConfig.DefaultValue
    end
  end
  AudioManager(self):SetTalkVoiceTurnOff(not Value)
end

function BP_EMGameInstance_C:InitAutoFashionSwitch()
  local OptionConfig = DataMgr.Option.AutoFashion
  if not OptionConfig then
    self.IsAutoFashionSwitch = false
    return
  end
  local DefaultValue
  if CommonUtils.GetRuntimePlatform(self) == "Mobile" and OptionConfig.DefaultValueM then
    DefaultValue = OptionConfig.DefaultValueM == "True"
  else
    DefaultValue = "True" == OptionConfig.DefaultValue
  end
  self.IsAutoFashionSwitch = SettingUtils.GetEMCache(OptionConfig.EMCacheName, OptionConfig.EMCacheKey, DefaultValue)
end

function BP_EMGameInstance_C:InitGameSystemLanguage()
  local SystemLanguage = EMCache:Get("SystemLanguage")
  if nil ~= SystemLanguage then
    if "DE" == SystemLanguage or "ES" == SystemLanguage then
      SystemLanguage = "EN"
      EMCache:Set("SystemLanguage", "EN")
    end
    CommonConst.SystemLanguage = CommonConst.SystemLanguages[SystemLanguage]
    self.SystemLanguage = Language2ESystemLanguage[CommonConst.SystemLanguage]
  else
    local IsGlobalPak = UE.AHotUpdateGameMode.IsGlobalPak()
    if IsGlobalPak then
      local LanguageMapping = {
        zh = "CN",
        en = "EN",
        ko = "KR",
        ja = "JP",
        fr = "FR"
      }
      local ChineseLanguageMapping = {
        cn = "CN",
        hk = "TC",
        tw = "TC",
        mo = "TC"
      }
      local VoiceMapping = {
        CN = "CN",
        TC = "CN",
        EN = "EN",
        KR = "KR",
        JP = "JP"
      }
      local WindowsLanguage = UE4.UKismetSystemLibrary.GetDefaultLanguage()
      local NationWindowsLanguage = string.sub(WindowsLanguage, 1, 2)
      NationWindowsLanguage = string.lower(NationWindowsLanguage)
      local LangMapping = LanguageMapping[NationWindowsLanguage] or "EN"
      if "CN" == LangMapping then
        local RegionWindowsLanguage = string.lower(WindowsLanguage)
        for key, value in pairs(ChineseLanguageMapping) do
          if string.find(RegionWindowsLanguage, key) then
            LangMapping = value
            break
          end
        end
      end
      CommonConst.SystemLanguage = CommonConst.SystemLanguages[LangMapping]
      self.SystemLanguage = Language2ESystemLanguage[CommonConst.SystemLanguage]
      local Voice = VoiceMapping[LangMapping] or "EN"
      CommonConst.SystemVoice = Voice
      EMCache:Set("SystemVoice", Voice)
      EMCache:Set("SystemLanguage", LangMapping)
    else
      CommonConst.SystemLanguage = CommonConst.SystemLanguages.CN
      EMCache:Set("SystemLanguage", "CN")
      CommonConst.SystemVoice = CommonConst.SystemVoices.CN
      EMCache:Set("SystemVoice", "CN")
    end
    self:OnSystemLanguageChanged()
  end
  local IsPIE = UE4.URuntimeCommonFunctionLibrary.IsPlayInEditor(self)
  if not IsPIE then
    self:SetCurrentLanguage()
  end
  self:SetUsdkLanguage()
end

function BP_EMGameInstance_C:SetCurrentLanguage()
  local Cultures = {
    CN = "en",
    EN = "en",
    KR = "ko",
    JP = "ja",
    FR = "fr",
    TC = "zh-Hant-tw"
  }
  local SystemLanguage = EMCache:Get("SystemLanguage")
  local Culture = Cultures[SystemLanguage] or "en"
  UE4.UKismetInternationalizationLibrary.SetCurrentLanguage(Culture, true)
end

function BP_EMGameInstance_C:SetUsdkLanguage()
  local UsdkLanguageMapping = {
    CN = "HeroLanguageZhHans",
    TC = "HeroLanguageZhHant",
    EN = "HeroLanguageEn",
    JP = "HeroLanguageJa",
    KR = "HeroLanguageKo",
    FR = "HeroLanguageFrench"
  }
  local SystemLanguage = EMCache:Get("SystemLanguage")
  local UsdkLanguage = UsdkLanguageMapping[SystemLanguage]
  self:InitUsdkLanguage(EHeroUsdkLanguageFlag[UsdkLanguage])
end

function BP_EMGameInstance_C:InitGameSystemVoice()
  if IsDedicatedServer(self) then
    return
  end
  local SystemVoice = EMCache:Get("SystemVoice")
  if nil ~= SystemVoice then
    CommonConst.SystemVoice = SystemVoice
  end
  self:AddDelayFrameFunc(function()
    AudioManager(self):RecoverSavedData()
  end, 1)
  self:OnSystemVoiceLanguageChanged()
end

function BP_EMGameInstance_C:InitGameInterfaceMode()
  local IsPIE = UE4.URuntimeCommonFunctionLibrary.IsPlayInEditor(self)
  if IsPIE then
    return
  end
  if UE4.UUCloudGameInstanceSubsystem and UE4.UUCloudGameInstanceSubsystem.IsCloudGame(self) then
    return
  end
  local OptionName = "InterfaceMode"
  local OptionCacheName = "InterfaceModeCacheName"
  local GameInterfaceMode = EMCache:Get(OptionCacheName)
  if nil == GameInterfaceMode then
    local SceneManager = self:GetSceneManager()
    if nil == SceneManager then
      return
    end
    local InterfaceModeList = {
      [1] = EWindowMode.Fullscreen,
      [2] = EWindowMode.Windowed,
      [3] = EWindowMode.WindowedFullscreen
    }
    local OptionInfo = DataMgr.Option[OptionName]
    local DefaultMode = EWindowMode.WindowedFullscreen
    if OptionInfo then
      DefaultMode = InterfaceModeList[tonumber(OptionInfo.DefaultValue)]
      if CommonUtils.GetRuntimePlatform(self) == "Mobile" and OptionInfo.DefaultValueM then
        DefaultMode = InterfaceModeList[tonumber(OptionInfo.DefaultValueM)]
      end
    end
    SceneManager:ResizeWindow(DefaultMode)
    EMCache:Set(OptionCacheName, DefaultMode)
    DebugPrint("初始化显示模式 包体首次登陆时设置成无边框窗口化 InitGameInterfaceMode DefaultMode:" .. DefaultMode)
  end
end

function BP_EMGameInstance_C:InitGameMuteBackstage()
  local OptionName = "MuteBackstage"
  local GameMuteBackstage = EMCache:Get(OptionName)
  if nil == GameMuteBackstage then
    local OptionInfo = DataMgr.Option[OptionName]
    if OptionInfo.DefaultValue == "True" then
      GameMuteBackstage = true
    else
      GameMuteBackstage = false
    end
    EMCache:Set(OptionName, GameMuteBackstage)
  end
  if GameMuteBackstage then
    AudioManager(self):BindLogicToWindowActivatedDeactivated()
  else
    AudioManager(self):UnBindLogicToWindowActivatedDeactivated()
  end
end

function BP_EMGameInstance_C:InitHideBackWeapons()
  local CacheName = "HideBackWeapons"
  local bHideBackWeapon = EMCache:Get(CacheName)
  if nil == bHideBackWeapon then
    local OptionInfo = DataMgr.Option[CacheName]
    if OptionInfo.DefaultValue == "True" then
      bHideBackWeapon = true
    else
      bHideBackWeapon = false
    end
    EMCache:Set(CacheName, bHideBackWeapon)
  end
  if not AWeaponBase or not AWeaponBase.SetWeaponBackTimerEnabled then
    return
  end
  AWeaponBase.SetWeaponBackTimerEnabled(self, bHideBackWeapon)
end

function BP_EMGameInstance_C:UploadLuaCallError(ErrorMsg)
  if not GWorld or not GWorld:GetAvatar() then
    return ""
  end
  local Avatar = GWorld:GetAvatar()
  local PlayerCharacter = UGameplayStatics.GetPlayerCharacter(self, 0)
  
  local function GetPlayerSceneName()
    local GameState = UE4.UGameplayStatics.GetGameState(self)
    local GameMode = UE4.UGameplayStatics.GetGameMode(self)
    if not (PlayerCharacter and GameState) or not GameMode then
      return ""
    end
    local WCSubsystem = GameMode:GetWCSubSystem()
    if WCSubsystem then
      if GameState:IsInDungeon() then
        return WCSubsystem:GetLocationLevelName(PlayerCharacter:K2_GetActorLocation())
      elseif Avatar:IsInBigWorld() then
        return WCSubsystem:GetLocationLevelName(PlayerCharacter:K2_GetActorLocation())
      end
      return ""
    else
      if not GameState:IsInDungeon() then
        return ""
      end
      local LevelShortName = UE4.URuntimeCommonFunctionLibrary.GetLevelLoadJsonName(PlayerCharacter)
      
      local function JsonLoads(ShortName)
        local ProPath = UE4.UKismetSystemLibrary.GetProjectContentDirectory()
        local Path = ProPath .. "Script/Datas/Houdini_data/" .. ShortName .. ".json"
        local Info = UE4.URuntimeCommonFunctionLibrary.LoadFile(Path)
        local Json = require("rapidjson")
        local Res = Json.decode(Info)
        return Res
      end
      
      local LevelIds = PlayerCharacter.CurrentLevelId
      if not LevelIds then
        return ""
      end
      local LevelInfo = string.format("当前玩家进的拼接关卡: %s", LevelShortName)
      local LevelData = JsonLoads(LevelShortName)
      for _, point in pairs(LevelData.points) do
        for i = 1, LevelIds:Length() do
          local cur_id = LevelIds:Get(i)
          if tostring(point.id) == cur_id then
            local cur_artLevel = point.art_path
            if "" == cur_artLevel then
              cur_artLevel = string.gsub(point.struct, "Data_Design", "Data_Art", 1)
            end
            LevelInfo = LevelInfo .. string.format("，所在的美术关卡是: %s， 关卡id是： %s", cur_artLevel, cur_id)
          end
        end
      end
      return LevelInfo
    end
  end
  
  local SceneName = "Error"
  pcall(function()
    SceneName = GetPlayerSceneName()
  end)
  local SceneId = ""
  if WorldTravelSubsystem and WorldTravelSubsystem() then
    SceneId = tostring(WorldTravelSubsystem():GetCurrentSceneId())
  end
  local PlayerLocation = PlayerCharacter and tostring(PlayerCharacter:K2_GetActorLocation()) or " "
  local WrapErrorMsg = "Uid:" .. tostring(Avatar.Uid) .. "\n" .. "SceneId:" .. SceneId .. "\n" .. "SceneName:" .. tostring(SceneName) .. "\n" .. "PlayerLocation:" .. PlayerLocation .. "\n" .. ErrorMsg
  Avatar:ReportClientTrace(WrapErrorMsg)
  local EMSentrySubsystem = USubsystemBlueprintLibrary.GetGameInstanceSubsystem(GWorld.GameInstance, UEMSentrySubsystem)
  if EMSentrySubsystem then
    EMSentrySubsystem:ReportLuaTrace(ErrorMsg, {
      SceneId = SceneId,
      SceneName = tostring(SceneName),
      Location = PlayerLocation
    })
  end
end

function BP_EMGameInstance_C:GetDeviceTypeByPlatformName()
  return CommonUtils:GetDeviceTypeByPlatformName()
end

function BP_EMGameInstance_C:GetPlayerMVPDataByIndex(PlayerIndex)
  local DungeonId = self:GetCurrentDungeonId()
  local DungeonInfo = DataMgr.Dungeon[DungeonId]
  if DungeonInfo and DungeonInfo.DungeonType and DungeonInfo.DungeonType == "Party" then
    for i = 1, 4 do
      self["Data0" .. i]:SetVisibility(ESlateVisibility.Collapsed)
    end
    local ScenePlayers = self.ScenePlayers
    if ScenePlayers and #ScenePlayers <= 1 then
      return
    end
    for CurPlayerIndex, Player in ipairs(ScenePlayers) do
      if self["TempleData0" .. CurPlayerIndex] then
        self["TempleData0" .. CurPlayerIndex]:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
        self["TempleData0" .. CurPlayerIndex].Text_Index:SetText(CurPlayerIndex)
        if Player.IsMainPlayer then
          self["TempleData0" .. CurPlayerIndex]:PlayAnimation(self["TempleData0" .. CurPlayerIndex].Player)
        else
          self["TempleData0" .. CurPlayerIndex]:PlayAnimation(self["TempleData0" .. CurPlayerIndex].Other)
        end
        if self.CombatData.PartyPlayerCompleteTime[CurPlayerIndex] then
          self["TempleData0" .. CurPlayerIndex]:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
          self["TempleData0" .. CurPlayerIndex].Text_Time:SetText(self:GetTimeStr(self.CombatData.PartyPlayerCompleteTime[CurPlayerIndex]))
        else
          self["TempleData0" .. CurPlayerIndex].SizeBox_77:SetVisibility(ESlateVisibility.Collapsed)
          self["TempleData0" .. CurPlayerIndex].Text_Time:SetText(GText("UI_PARTY_PARKOUR_UNFINISH"))
        end
        if 1 == CurPlayerIndex then
          local Slot = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(self["TempleData0" .. CurPlayerIndex].Text_Index)
          local Pos = Slot:GetPosition()
          Slot:SetPosition(FVector2D(Pos.X, self["TempleData0" .. CurPlayerIndex].TextPosY_No1))
          local Font = self["TempleData0" .. CurPlayerIndex].Text_Index.Font
          Font.Size = self["TempleData0" .. CurPlayerIndex].TextSize_No1
          self["TempleData0" .. CurPlayerIndex].Text_Index:SetFont(Font)
        else
          local Slot = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(self["TempleData0" .. CurPlayerIndex].Text_Index)
          local Pos = Slot:GetPosition()
          Slot:SetPosition(FVector2D(Pos.X, self["TempleData0" .. CurPlayerIndex].TextPosY_Other))
          local Font = self["TempleData0" .. CurPlayerIndex].Text_Index.Font
          Font.Size = self["TempleData0" .. CurPlayerIndex].TextSize_Other
          self["TempleData0" .. CurPlayerIndex].Text_Index:SetFont(Font)
        end
      end
    end
    return
  end
  local Players = self:CalcPlayersMVPData()
  if Players and Players[PlayerIndex] then
    local NumText = Players[PlayerIndex][1].Value
    if NumText < 1000000000 then
      NumText = MiscUtils.FormatNumber(NumText, false)
      if Players[PlayerIndex][1].DataName == "Damage" or Players[PlayerIndex][1].DataName == "Damaged" then
        NumText = string.format("%s", NumText) .. "%"
      end
    else
      NumText = MiscUtils.FormatNumber(NumText, true)
    end
    DebugPrint("MvpData", PlayerIndex, Players[PlayerIndex][1].DataName, NumText)
    return {
      Textmap = self.SwitchBattleDataTypeToText[Players[PlayerIndex][1].DataName],
      Value = NumText,
      IsPercent = Players[PlayerIndex][1].DataName == "Damage" or Players[PlayerIndex][1].DataName == "Damaged"
    }
  end
end

function BP_EMGameInstance_C:CalcPlayersMVPData()
  if not self.LevelDataPriority then
    local LevelEnterData = DataMgr.LevelEnterData
    self.LevelDataPriority = {}
    for key, value in pairs(LevelEnterData) do
      local LevelData = {}
      LevelData.Name = key
      LevelData.Priority = value.Priority
      table.insert(self.LevelDataPriority, LevelData)
    end
  end
  table.sort(self.LevelDataPriority, function(a, b)
    return a.Priority < b.Priority
  end)
  local Players = {
    [1] = {},
    [2] = {},
    [3] = {},
    [4] = {}
  }
  local AllPlayerBattleData = {}
  for index, value in ipairs(self.LevelDataPriority) do
    table.insert(AllPlayerBattleData, {
      [value.Name] = {}
    })
  end
  local BattleNameByIndex = {}
  for index, value in ipairs(self.LevelDataPriority) do
    BattleNameByIndex[index] = value.Name
  end
  local TeamTotalDamage = 0
  local TeamTotalTakedDamage = 0
  local PlayerOrder = {
    1,
    2,
    3,
    4
  }
  local ScenePlayers = self.ScenePlayers
  local PhantomsData = self.CombatData.PhantomAttrInfos
  local TeammateData = self.CombatData.TeammateDamageInfos or {}
  local TeammateDataByEid = BuildTeammateDataByEid(TeammateData)
  local TeammateNum = self.CombatData.TeammateNum or 0
  local DamageOffset = 0
  TeamTotalDamage = self.CombatData.TotalDamage
  TeamTotalTakedDamage = self.CombatData.TakedDamage
  if PhantomsData then
    for _, PhantomData in pairs(PhantomsData) do
      if PhantomData then
        TeamTotalDamage = TeamTotalDamage + PhantomData.FinalDamage
        TeamTotalTakedDamage = TeamTotalTakedDamage + PhantomData.TakedDamage
      end
    end
  end
  if TeammateData then
    for _, Teammate in pairs(TeammateData) do
      if Teammate then
        TeamTotalDamage = TeamTotalDamage + Teammate.FinalDamage
        TeamTotalTakedDamage = TeamTotalTakedDamage + Teammate.TakedDamage
        if Teammate.PhantomAttrInfo then
          if Teammate.PhantomAttrInfo.FinalDamage > 0 then
            TeamTotalDamage = TeamTotalDamage + Teammate.PhantomAttrInfo.FinalDamage
          end
          if Teammate.PhantomAttrInfo.TakedDamage > 0 then
            TeamTotalTakedDamage = TeamTotalTakedDamage + Teammate.PhantomAttrInfo.TakedDamage
          end
        end
      end
    end
  end
  local RealPlayerNun = 0
  for CurPlayerIndex, Player in ipairs(ScenePlayers) do
    if Player.IsMainPlayer or not Player.IsPhantom then
      RealPlayerNun = RealPlayerNun + 1
    end
  end
  if RealPlayerNun > 1 then
    self.CombatData.IsInOnlineDungeon = true
  else
    self.CombatData.IsInOnlineDungeon = false
  end
  if not self.CombatData.IsInOnlineDungeon then
    for CurPlayerIndex, Player in ipairs(ScenePlayers) do
      local PlayerIndex = PlayerOrder[CurPlayerIndex]
      if not Player.IsNPCPhantom then
        if Player.IsMainPlayer then
          AllPlayerBattleData[1].Damage[CurPlayerIndex] = {
            PlayerIndex = PlayerIndex,
            Value = 0 ~= TeamTotalDamage and math.floor(self.CombatData.TotalDamage / TeamTotalDamage * 100 + 0.5) or 0
          }
          AllPlayerBattleData[2].Kill[CurPlayerIndex] = {
            PlayerIndex = PlayerIndex,
            Value = self.CombatData.TotalKill
          }
          AllPlayerBattleData[3].Damaged[CurPlayerIndex] = {
            PlayerIndex = PlayerIndex,
            Value = 0 ~= TeamTotalTakedDamage and math.floor(self.CombatData.TakedDamage / TeamTotalTakedDamage * 100 + 0.5) or 0
          }
          AllPlayerBattleData[4].Heal[CurPlayerIndex] = {
            PlayerIndex = PlayerIndex,
            Value = self.CombatData.GiveHealing
          }
          AllPlayerBattleData[5].DamageSingle[CurPlayerIndex] = {
            PlayerIndex = PlayerIndex,
            Value = self.CombatData.MaxDamage
          }
          AllPlayerBattleData[6].Destroy[CurPlayerIndex] = {
            PlayerIndex = PlayerIndex,
            Value = self.CombatData.BreakableItemCount
          }
          AllPlayerBattleData[7].HitCount[CurPlayerIndex] = {
            PlayerIndex = PlayerIndex,
            Value = self.CombatData.MaxComboCount
          }
        elseif PhantomsData and #PhantomsData > 0 then
          local PhantomData = self:GetPhantomInfo(Player.RoleId, PhantomsData, Player.IsMainPlayerPhantom)
          if PhantomData then
            AllPlayerBattleData[1].Damage[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = 0 ~= TeamTotalDamage and math.floor(PhantomData.FinalDamage / TeamTotalDamage * 100 + 0.5) or 0
            }
            AllPlayerBattleData[2].Kill[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = PhantomData.TotalKillCount
            }
            AllPlayerBattleData[3].Damaged[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = 0 ~= TeamTotalTakedDamage and math.floor(PhantomData.TakedDamage / TeamTotalTakedDamage * 100 + 0.5) or 0
            }
            AllPlayerBattleData[4].Heal[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = PhantomData.GiveHealing
            }
            AllPlayerBattleData[5].DamageSingle[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = PhantomData.MaxDamage
            }
          end
        end
      end
    end
  else
    for CurPlayerIndex, Player in ipairs(ScenePlayers) do
      local PlayerIndex = PlayerOrder[CurPlayerIndex]
      if not Player.IsNPCPhantom then
        if Player.IsMainPlayer then
          AllPlayerBattleData[1].Damage[CurPlayerIndex] = {
            PlayerIndex = PlayerIndex,
            Value = 0 ~= TeamTotalDamage and math.floor(self.CombatData.TotalDamage / TeamTotalDamage * 100 + 0.5) or 0
          }
          AllPlayerBattleData[2].Kill[CurPlayerIndex] = {
            PlayerIndex = PlayerIndex,
            Value = self.CombatData.TotalKill
          }
          AllPlayerBattleData[3].Damaged[CurPlayerIndex] = {
            PlayerIndex = PlayerIndex,
            Value = 0 ~= TeamTotalTakedDamage and math.floor(self.CombatData.TakedDamage / TeamTotalTakedDamage * 100 + 0.5) or 0
          }
          AllPlayerBattleData[4].Heal[CurPlayerIndex] = {
            PlayerIndex = PlayerIndex,
            Value = self.CombatData.GiveHealing
          }
          AllPlayerBattleData[5].DamageSingle[CurPlayerIndex] = {
            PlayerIndex = PlayerIndex,
            Value = self.CombatData.MaxDamage
          }
          AllPlayerBattleData[6].Destroy[CurPlayerIndex] = {
            PlayerIndex = PlayerIndex,
            Value = self.CombatData.BreakableItemCount
          }
          AllPlayerBattleData[7].HitCount[CurPlayerIndex] = {
            PlayerIndex = PlayerIndex,
            Value = self.CombatData.MaxComboCount
          }
        elseif not Player.IsPhantom then
          local Teammate = TeammateDataByEid[Player.ScenePlayerEid]
          if Teammate then
            AllPlayerBattleData[1].Damage[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = 0 ~= TeamTotalDamage and math.floor(Teammate.FinalDamage / TeamTotalDamage * 100 + 0.5) or 0
            }
            AllPlayerBattleData[2].Kill[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = Teammate.TotalKillCount
            }
            AllPlayerBattleData[3].Damaged[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = 0 ~= TeamTotalTakedDamage and math.floor(Teammate.TakedDamage / TeamTotalTakedDamage * 100 + 0.5) or 0
            }
            AllPlayerBattleData[4].Heal[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = Teammate.GiveHealing
            }
            AllPlayerBattleData[5].DamageSingle[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = Teammate.MaxDamage
            }
            AllPlayerBattleData[6].Destroy[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = Teammate.BreakableItemCount
            }
            AllPlayerBattleData[7].HitCount[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = Teammate.MaxComboCount
            }
          else
            DebugPrint("Error CalcPlayersMVPData TeammateData is nil", Player.ScenePlayerEid, Player.ScenePlayerName)
          end
        else
          local Phantom = self:GetPhantomInfo(Player.RoleId, PhantomsData, Player.IsMainPlayerPhantom)
          if Phantom then
            AllPlayerBattleData[1].Damage[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = 0 ~= TeamTotalDamage and math.floor(Phantom.FinalDamage / TeamTotalDamage * 100 + 0.5) or 0
            }
            AllPlayerBattleData[2].Kill[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = Phantom.TotalKillCount
            }
            AllPlayerBattleData[3].Damaged[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = 0 ~= TeamTotalTakedDamage and math.floor(Phantom.TakedDamage / TeamTotalTakedDamage * 100 + 0.5) or 0
            }
            AllPlayerBattleData[4].Heal[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = Phantom.GiveHealing
            }
            AllPlayerBattleData[5].DamageSingle[CurPlayerIndex] = {
              PlayerIndex = PlayerIndex,
              Value = Phantom.MaxDamage
            }
          else
            local TeammatePhantomData = TeammateData[1] and TeammateData[1].PhantomAttrInfo
            if TeammatePhantomData then
              AllPlayerBattleData[1].Damage[CurPlayerIndex] = {
                PlayerIndex = PlayerIndex,
                Value = 0 ~= TeamTotalDamage and math.floor(TeammatePhantomData.FinalDamage / TeamTotalDamage * 100 + 0.5) or 0
              }
              AllPlayerBattleData[2].Kill[CurPlayerIndex] = {
                PlayerIndex = PlayerIndex,
                Value = TeammatePhantomData.TotalKillCount
              }
              AllPlayerBattleData[3].Damaged[CurPlayerIndex] = {
                PlayerIndex = PlayerIndex,
                Value = 0 ~= TeamTotalTakedDamage and math.floor(TeammatePhantomData.TakedDamage / TeamTotalTakedDamage * 100 + 0.5) or 0
              }
              AllPlayerBattleData[4].Heal[CurPlayerIndex] = {
                PlayerIndex = PlayerIndex,
                Value = TeammatePhantomData.GiveHealing
              }
              AllPlayerBattleData[5].DamageSingle[CurPlayerIndex] = {
                PlayerIndex = PlayerIndex,
                Value = TeammatePhantomData.MaxDamage
              }
            end
          end
        end
      end
    end
  end
  for Index, Data in ipairs(AllPlayerBattleData) do
    local key = BattleNameByIndex[Index]
    local targetArray = Data[key]
    if targetArray and #targetArray > 1 then
      table.sort(targetArray, function(a, b)
        if not a then
          return false
        end
        if not b then
          return true
        end
        return a.Value > b.Value
      end)
    end
  end
  for index, value in ipairs(AllPlayerBattleData[1].Damage) do
    DamageOffset = DamageOffset + value.Value
  end
  if DamageOffset > 0 then
    DamageOffset = 100 - DamageOffset
    AllPlayerBattleData[1].Damage[1].Value = AllPlayerBattleData[1].Damage[1].Value + DamageOffset
  end
  local AlreadyRankedType = {
    Damage = false,
    Kill = false,
    Damaged = false,
    Heal = false,
    DamageSingle = false,
    Destroy = false,
    HitCount = false
  }
  for i = 1, #ScenePlayers do
    for Index, BattleData in ipairs(AllPlayerBattleData) do
      local DataType = BattleNameByIndex[Index]
      local PlayerData = BattleData[DataType][i]
      if not AlreadyRankedType[DataType] and PlayerData and 0 ~= PlayerData.Value then
        Players[PlayerData.PlayerIndex][#Players[PlayerData.PlayerIndex] + 1] = {
          DataName = BattleNameByIndex[Index],
          Value = PlayerData.Value
        }
        AlreadyRankedType[DataType] = true
        DebugPrint("thy   PlayersCompensateTip", PlayerData.PlayerIndex, BattleNameByIndex[Index], PlayerData.Value)
      end
    end
  end
  for i = 1, #ScenePlayers do
    if Players[PlayerOrder[i]] and 0 == #Players[PlayerOrder[i]] then
      table.insert(Players[PlayerOrder[i]], {
        DataName = "Damage",
        Value = self:GetDamageData(PlayerOrder[i], AllPlayerBattleData[1].Damage)
      })
    end
  end
  for i = 1, #ScenePlayers do
    if Players[PlayerOrder[i]] and not ScenePlayers[i].IsPhantom then
      Players[PlayerOrder[i]][1].PlayerName = ScenePlayers[i].ScenePlayerName
      Players[PlayerOrder[i]][1].Uid = ScenePlayers[i].Uid
      Players[PlayerOrder[i]][1].IsMainPlayer = ScenePlayers[i].IsMainPlayer
    end
  end
  local LevelEnterData = DataMgr.LevelEnterData
  self.SwitchBattleDataTypeToText = {
    Damage = LevelEnterData.Damage.HighLightName,
    Kill = LevelEnterData.Kill.HighLightName,
    Damaged = LevelEnterData.Damaged.HighLightName,
    Heal = LevelEnterData.Heal.HighLightName,
    DamageSingle = LevelEnterData.DamageSingle.HighLightName,
    Destroy = LevelEnterData.Destroy.HighLightName,
    HitCount = LevelEnterData.HitCount.HighLightName
  }
  return Players
end

function BP_EMGameInstance_C:GetPhantomInfo(PlayerRoleId, PhantomsData, IsMainPlayerPhantom)
  if IsMainPlayerPhantom then
    for _, value in pairs(PhantomsData) do
      if PlayerRoleId == value.PhantomRoleId then
        return value
      end
    end
  end
  return nil
end

function BP_EMGameInstance_C:GetDamageData(PlayerIndex, PlayerDamageData)
  for Index, value in ipairs(PlayerDamageData) do
    if PlayerIndex == value.PlayerIndex then
      return value.Value
    end
  end
  return 0
end

function BP_EMGameInstance_C:SimulateMovementDebugPlatform()
  if Const.SimulateMovementDebugPlatform == "Android" or Const.SimulateMovementDebugPlatform == "Windows" or Const.SimulateMovementDebugPlatform == "IOS" or Const.SimulateMovementDebugPlatform == "Mac" then
    return Const.SimulateMovementDebugPlatform
  end
  local Plat = UE4.UUIFunctionLibrary.GetDevicePlatformName(self)
  return Plat
end

function BP_EMGameInstance_C:DisableLuaMemoryMonitorFromCPP()
  LuaMemoryManager:DisableLuaMemoryMonitor()
end

function BP_EMGameInstance_C:RequestShowPopup(PopupId, Params, ParentWidget)
  if not self.RequestPopupQueue then
    self.RequestPopupQueue = {}
  end
  table.insert(self.RequestPopupQueue, {
    PopupId = PopupId,
    Params = Params,
    ParentWidget = ParentWidget
  })
  
  local function TryShowPopup()
    DebugPrint("Tianyi@ Try to show popup")
    if not self.RequestPopupQueue then
      self:RemoveTimer(self.RequestShowPopupTimer)
    end
    if self:CheckCanShowPopup() then
      DebugPrint("Tianyi@ TryShowPopup")
      self:RemoveTimer(self.RequestShowPopupTimer)
      local UIManager = GWorld.GameInstance:GetGameUIManager()
      for _, PopupRequest in ipairs(self.RequestPopupQueue) do
        UIManager:ShowCommonPopupUI(PopupRequest.PopupId, PopupRequest.Params, PopupRequest.ParentWidget)
      end
      self.RequestPopupQueue = nil
    end
  end
  
  if not self.RequestShowPopupTimer then
    self.RequestShowPopupTimer = self:AddTimer(0.2, TryShowPopup, true)
  end
end

function BP_EMGameInstance_C:CheckCanShowPopup()
  local LoadingUI = self:GetLoadingUI()
  if LoadingUI then
    return false
  end
  return true
end

function BP_EMGameInstance_C:OnTalkHiddenGameUIChange()
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not Avatar:IsInBigWorld() then
    return
  end
  UE4.UKismetSystemLibrary.K2_SetTimerDelegate({
    self,
    function()
      local TalkContext = self:GetTalkContext()
      if not IsValid(TalkContext) or TalkContext:HasHiddenGameUI() then
        return
      end
      for _, Param in pairs(self.CacheShowRewardUIParams) do
        UIUtils.ShowDungeonRewardUI(table.unpack(Param))
      end
      self.CacheShowRewardUIParams = {}
    end
  }, 0.01, false, 0)
end

function BP_EMGameInstance_C:ReloadLightingScenario()
  print("ReloadLightingScenario unload")
  if self.ReloadLightingHandle then
    UE4.UKismetSystemLibrary.K2_ClearAndInvalidateTimerHandle(self, self.ReloadLightingHandle)
  end
  
  local function unloadfunction(self)
    UE4.UGameplayStatics.UnloadStreamLevel(self, "Haiboliya_Chezhan_YW_Main_Art_Light_Day", false)
  end
  
  coroutine.resume(coroutine.create(unloadfunction), self)
  UE4.UKismetSystemLibrary.CollectGarbage()
  self.ReloadGCNumber = 0
  self.ReloadLightingHandle = UE4.UKismetSystemLibrary.K2_SetTimerDelegate({
    self,
    function()
      self.ReloadGCNumber = self.ReloadGCNumber + 1
      UE4.UKismetSystemLibrary.CollectGarbage()
      print("ReloadLightingScenario", self.ReloadGCNumber)
      if self.ReloadGCNumber > 5 then
        UE4.UKismetSystemLibrary.K2_ClearAndInvalidateTimerHandle(self, self.ReloadLightingHandle)
        self.ReloadLightingHandle = nil
        print("ReloadLightingScenario load")
        
        local function loadfunction(self)
          UE4.UGameplayStatics.LoadStreamLevel(self, "Haiboliya_Chezhan_YW_Main_Art_Light_Day", true, false)
        end
        
        coroutine.resume(coroutine.create(loadfunction), self)
      end
    end
  }, 0.2, true, 0.01)
end

function BP_EMGameInstance_C:OnConditionComplete(ConditionId)
end

function BP_EMGameInstance_C:CloseLoadingUI()
  UKismetSystemLibrary.ExecuteConsoleCommand(self, "r.Shadow.ForceCacheUpdate 1", nil)
  UEMGameInstance.SaveDiskBinaryCache()
  self.Overridden.CloseLoadingUI(self)
end

function BP_EMGameInstance_C:HeadUIReady(ObjIdStr, Eid, Location)
  local RegionSyncSubsys = UE4.URegionSyncSubsystem.GetInstance(self)
  if not RegionSyncSubsys then
    print(_G.LogTag, "RegionPlayerInitInfo RegionSyncSubsys is nil")
    return
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    print(_G.LogTag, "RegionPlayerInitInfo Avatar is nil")
    return
  end
  if not Avatar.OtherRoleInfo then
    print(_G.LogTag, "RegionPlayerInitInfo Avatar.TempRoleInfo is nil")
    return
  end
  if not CommonUtils.IsObjIdStr(ObjIdStr) then
    print(_G.LogTag, "RegionPlayerInitInfo ObjId is  not a Legal ObjIdStr")
    return
  end
  local LuaObjId = CommonUtils.Str2ObjId(ObjIdStr)
  local RoleInfo = Avatar.OtherRoleInfo[LuaObjId]
  if not RoleInfo then
    print(_G.LogTag, "RegionPlayerInitInfo RoleInfo is nil")
    return
  end
  RoleInfo.BornState = Const.Bonred
  RoleInfo.CharEid = Eid
  EventManager:FireEvent(EventID.AddRegionIndicatorInfo, Eid, RoleInfo.Uid, Location, LuaObjId)
  EventManager:FireEvent(EventID.OnlineAddOtherPlayer, Eid, RoleInfo.Uid, nil, LuaObjId)
end

function BP_EMGameInstance_C:CreatePlayerCharacterWhileOnlyShowUI(Eid, Transform)
  local Avatar = GWorld:GetAvatar()
  if Eid <= 0 or not Avatar then
    return
  end
  local RoleInfo = {}
  local Info = {}
  local ObjId
  for Id, _Info in pairs(Avatar.OtherRoleInfo or {}) do
    if _Info.CharEid == Eid then
      ObjId = Id
      RoleInfo = _Info
      break
    end
  end
  if not ObjId then
    return
  end
  local Path = "/Game/BluePrints/Char/BP_PlayerCharacter.BP_PlayerCharacter_C"
  local CurrentCharacter = self:GetWorld():SpawnActor(LoadClass(Path), Transform, UE4.ESpawnActorCollisionHandlingMethod.AlwaysSpawn)
  if not CurrentCharacter then
    return
  end
  CurrentCharacter.FromOtherWorld = true
  local RegionSyncSubsys = UE4.URegionSyncSubsystem.GetInstance(self)
  if RegionSyncSubsys then
    RegionSyncSubsys:RegisterBornCharWhileOnlyCreateHeadUI(CommonUtils.ObjId2Str(ObjId), CurrentCharacter)
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not Avatar.OtherRoleInfo then
    return
  end
  local RoleInfo = Avatar.OtherRoleInfo[ObjId]
  if not RoleInfo then
    print(_G.LogTag, "RegionPlayerInitInfo RoleInfo is nil")
    return
  end
  CurrentCharacter.CacheInfo = RoleInfo
  if RoleInfo.AppearanceSuit then
    CurrentCharacter.CurrentSkinId = RoleInfo.AppearanceSuit.SkinId
  else
    CurrentCharacter.CurrentSkinId = RoleInfo.SkinId
  end
  CurrentCharacter.ShadowModelId = RoleInfo.ShadowModelId or 0
  RoleInfo.Eid = Eid
  CurrentCharacter:PreInitInfo(RoleInfo)
  CurrentCharacter:RegionPlayerPendingInit()
  CurrentCharacter:AddInteractiveComponent()
  RoleInfo.CharEid = CurrentCharacter.Eid
  if CurrentCharacter.RegionInterComp then
    CurrentCharacter.RegionInterComp:InitRegionInfo(CurrentCharacter.Eid, ObjId)
  end
  if CurrentCharacter.RegionInterAddFriendComp then
    CurrentCharacter.RegionInterAddFriendComp:InitRegionInfo(CurrentCharacter.Eid, ObjId)
  end
  if CurrentCharacter.RegionInterInviteTeamComp then
    CurrentCharacter.RegionInterInviteTeamComp:InitRegionInfo(CurrentCharacter.Eid, ObjId)
  end
  if CurrentCharacter.RegionInterPersonInfoComp then
    CurrentCharacter.RegionInterPersonInfoComp:InitRegionInfo(CurrentCharacter.Eid, ObjId)
  end
  EventManager:FireEvent(EventID.AddRegionIndicatorInfo, CurrentCharacter.Eid, RoleInfo.Uid, CurrentCharacter:K2_GetActorLocation(), ObjId)
  CurrentCharacter:RegisterOtherWorldPlayerCharacterToSubSystem()
  if RoleInfo.IsCrouching then
    CurrentCharacter:SetCrouch(true)
  else
    CurrentCharacter:SetCrouch(false)
  end
end

function BP_EMGameInstance_C:TeleportToCloestTeleportPoint()
  DebugPrint("============TeleportToCloestTeleportPoint==============", self.TriggerBoxID)
  CommonUtils:TeleportToCloestTeleportPoint(self.TriggerBoxID)
  self.TriggerBoxID = nil
  EventManager:RemoveEvent(EventID.CloseLoading, GWorld.GameInstance)
  EventManager:RemoveEvent(EventID.OnLevelDeliverBlackCurtainEnd, GWorld.GameInstance)
end

function BP_EMGameInstance_C:GetIsOpenCrashSight()
  return EMCache:Get("IsOpenCrashSight")
end

function BP_EMGameInstance_C:IsInSquadDungeon()
  local DungeonId = self:GetCurrentDungeonId()
  local DungeonData = DataMgr.Dungeon[DungeonId]
  if DungeonData then
    local Avatar = GWorld:GetAvatar()
    local DungeonInfo = Avatar.Dungeons[DungeonId]
    if DungeonInfo then
      DebugPrint("gmy@BP_EMGameInstance_C BP_EMGameInstance_C:IsInSquadDungeon", DungeonData.Squad, DungeonInfo.Squad)
      return DungeonData.Squad and 0 ~= DungeonInfo.Squad
    end
  end
  return false
end

function BP_EMGameInstance_C:SendInputDiviceChangeMessage(CurInputDeviceType, CurInputDeviceName)
  DebugPrint("yklua___@BP_EMGameInstance_C BP_EMGameInstance_C:SendInputDiviceChangeMessage", CurInputDeviceType, CurInputDeviceName)
  local DeviceTypeMap = {
    [ECommonInputType.MouseAndKeyboard] = "MouseAndKeyboard",
    [ECommonInputType.Gamepad] = "Gamepad",
    [ECommonInputType.Touch] = "Touch",
    [ECommonInputType.Count] = "Count"
  }
  local NewTrack = {
    device_type = DeviceTypeMap[CurInputDeviceType] or "未知设备类型"
  }
  if not DeviceTypeMap[CurInputDeviceType] then
    DebugPrint("yklua 切换设备时无法识别输入设备类型")
  end
  HeroUSDKSubsystem(self):UploadTrackLog_Lua("input_device_change", NewTrack)
end

function BP_EMGameInstance_C:VerifyArraySendTrace(CRC, NewCRC)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  if not self.MemChangeWarning then
    self.MemChangeWarning = true
    local CheatLog = "CRC memory modification"
    Avatar:CallServerMethod("ReportSentimentSDKCheat", CheatLog, 1, 1, {})
    return
  end
end

function BP_EMGameInstance_C:InitFloatVerifyArray()
  local Avatar = GWorld:GetAvatar()
  local AvatarInfo = AvatarUtils:GetDefaultBattleInfo(Avatar)
  if AvatarInfo and AvatarInfo.RoleInfo and AvatarInfo.RoleInfo.ReplaceAttrs and AvatarInfo.RoleInfo.ReplaceAttrs.TotalValues then
    local TotalValues = AvatarInfo.RoleInfo.ReplaceAttrs.TotalValues
    self.FloatVerifyArray:Add(TotalValues.DEF)
    self.FloatVerifyArray:Add(TotalValues.MaxHp)
    self.FloatVerifyArray:Add(TotalValues.SPD)
    self.FloatVerifyArray:Add(TotalValues.MaxES)
    self.FloatVerifyArray:Add(TotalValues.MaxSp)
    self.FloatVerifyArray:Add(TotalValues.SkillEfficiency)
    self.FloatVerifyArray:Add(TotalValues.SkillIntensity)
    self.FloatVerifyArray:Add(TotalValues.SkillSustain)
    self.FloatVerifyArray:Add(TotalValues.SkillRange)
  end
end

function BP_EMGameInstance_C:UpdatePostProcessMaterial()
  if IsDedicatedServer(self) then
    return
  end
  local WorldSettings = URuntimeCommonFunctionLibrary.GetWorldSettsings(self)
  local NeedClose = WorldSettings and WorldSettings.bClosePostProcessMaterial
  if NeedClose then
    local PlatformName = UGameplayStatics.GetPlatformName()
    local IsPhone = self:GetUseMapPhoneInPC() or "IOS" == PlatformName or "Android" == PlatformName or "OpenHarmony" == PlatformName
    local IsLowScalabilityLevel = self:GetGameplayScalabilityLevel() <= 1
    local IsLowMemoryDevice = self:IsLowMemoryDevice()
    if IsPhone and (IsLowScalabilityLevel or IsLowMemoryDevice) then
      UKismetSystemLibrary.ExecuteConsoleCommand(self, "r.Mobile.PostProcessMaterial 0")
    else
      UKismetSystemLibrary.ExecuteConsoleCommand(self, "r.Mobile.PostProcessMaterial 1")
    end
  else
    UKismetSystemLibrary.ExecuteConsoleCommand(self, "r.Mobile.PostProcessMaterial 1")
  end
end

function BP_EMGameInstance_C:SetDynamicResolution(Tag, bEnable)
  if not Const.bUseDynamicResolution then
    return
  end
  local PlatformName = UE4.UUIFunctionLibrary.GetDevicePlatformName(self)
  if "PC" == PlatformName then
    return
  end
  if UEMGameInstance.IsLowMemoryDevice() then
    return
  end
  if not rawget(self, "DynamicResolution") then
    if "Android" == PlatformName or "OpenHarmony" == PlatformName then
      rawset(self, "DynamicResolution", {
        [1] = {
          100,
          80,
          720
        },
        [2] = {
          110,
          90,
          750
        },
        [3] = {
          150,
          100,
          810
        },
        [4] = {
          150,
          100,
          900
        },
        [5] = {
          150,
          100,
          1260
        }
      })
    elseif "IOS" == PlatformName then
      rawset(self, "DynamicResolution", {
        [1] = {
          75,
          75,
          0
        },
        [2] = {
          80,
          80,
          0
        },
        [3] = {
          85,
          85,
          0
        },
        [4] = {
          90,
          90,
          0
        },
        [5] = {
          105,
          105,
          0
        }
      })
    else
      return
    end
  end
  if not rawget(self, "DynamicResolutionTags") then
    rawset(self, "DynamicResolutionTags", {})
  end
  self.DynamicResolutionTags[Tag] = bEnable and true or nil
  if 0 ~= CommonUtils.TableLength(self.DynamicResolutionTags) then
    local CacheName = "MobileResolution"
    local OptionIndex = EMCache:Get(CacheName)
    if nil == OptionIndex then
      local OptionInfo = DataMgr.Option[CacheName]
      OptionIndex = tonumber(OptionInfo.DefaultValue)
    end
    local ResolutionInfo = self.DynamicResolution[OptionIndex]
    if not ResolutionInfo then
      OptionIndex = 5
    end
    ResolutionInfo = self.DynamicResolution[OptionIndex]
    GWorld.GameInstance.SetScreenPercentageLevel(ResolutionInfo[1], ResolutionInfo[2], ResolutionInfo[3])
  else
    SettingUtils.ResetMobileResolution()
  end
end

function BP_EMGameInstance_C:CheckInAutoChessDungeon()
  local CurrentDungeonId = self:GetCurrentDungeonId()
  local DungeonInfo = DataMgr.Dungeon[CurrentDungeonId]
  if DungeonInfo and DungeonInfo.DungeonType == CommonConst.DungeonType.AutoChess then
    return true
  end
  return false
end

function BP_EMGameInstance_C:SetTicketId(TicketId)
  self.TicketId = TicketId
end

function BP_EMGameInstance_C:GetTicketId()
  if self.TicketId then
    return self.TicketId
  end
  return -1
end

function BP_EMGameInstance_C:AddAutoNextRoundProgress(DungeonId)
  if not self.AutoNextRoundProgress then
    self.AutoNextRoundProgress = {}
  end
  self.AutoNextRoundProgress[DungeonId] = (self.AutoNextRoundProgress[DungeonId] or 0) + 1
end

function BP_EMGameInstance_C:ResetAutoNextRoundProgress(DungeonId)
  if not self.AutoNextRoundProgress then
    self.AutoNextRoundProgress = {}
  end
  self.AutoNextRoundProgress[DungeonId] = 0
  self.IsResetAutoNextRoundProgress = true
end

function BP_EMGameInstance_C:GetAutoNextRoundProgress(DungeonId)
  if not self.AutoNextRoundProgress then
    return 0
  end
  self.IsResetAutoNextRoundProgress = false
  return self.AutoNextRoundProgress[DungeonId] or 0
end

return BP_EMGameInstance_C
