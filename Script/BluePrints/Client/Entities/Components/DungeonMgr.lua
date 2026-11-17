local MiscUtils = require("Utils.MiscUtils")
local DataUtils = require("Utils.DataUtils")
local SerializeUtils = require("Utils.SerializeUtils")
local RewardBox = require("BluePrints.Client.CustomTypes.SimpleRewardBox")
local RiftSettlementLauncher = require("BluePrints.UI.WBP.DNASeasonRift.RiftSettlementLauncher")
local Component = {}

function Component:EnterWorld()
end

function Component:GMEnterDsVersion(DungeonId, DSVersion)
  self:EnterDungeon(DungeonId, 2, nil, nil, nil, {DSVersion = DSVersion})
end

function Component:CommonPreEnterDungeon()
  GWorld:CloseWorldRegionState()
end

function Component:EnterDungeon(DungeonId, DungeonNetMode, OtherCallback, TicketId, SquadId, CustomParams)
  self:CommonPreEnterDungeon()
  if not DungeonId then
    return
  end
  local DungeonInfo = DataMgr.Dungeon[DungeonId]
  if not DungeonInfo then
    return
  end
  
  local function callback(Ret, ...)
    self.logger.debug(string.format("EnterDungeon callback, Ret is %s, DungeonId is %s, DungeonNetMode is %s", Ret, DungeonId, DungeonNetMode))
    if OtherCallback then
      OtherCallback(Ret, ...)
    end
  end
  
  local DungeonType = DungeonInfo.DungeonType
  print(_G.LogTag, "EnterDungeon with DungeonType", DungeonType, DungeonId, TicketId, SquadId)
  DungeonNetMode = DungeonNetMode or CommonConst.DungeonNetMode.Standalone
  CustomParams = CustomParams or {}
  CustomParams.DSVersion = CustomParams.DSVersion or MiscUtils.GetGameCofingSettings("DSVersion") or 0
  TicketId = TicketId or -1
  SquadId = SquadId or 0
  if DataUtils.IsSeasonDungeon(DungeonId) then
    self:CallServer("ClientEnterSeasonDungeon", callback, DungeonId, SquadId, CustomParams)
  else
    self:CallServer("ClientEnterDungeon", callback, DungeonId, DungeonNetMode, SquadId, TicketId, CustomParams)
  end
end

function Component:EnterRiftDungeon(FloorId, OtherCallback, SquadId, CustomParams)
  self:CommonPreEnterDungeon()
  CustomParams = CustomParams or {}
  CustomParams.DSVersion = CustomParams.DSVersion or MiscUtils.GetGameCofingSettings("DSVersion") or 0
  self:CallServer("ClientEnterRiftDungeon", function(Ret, ...)
    if OtherCallback then
      OtherCallback(Ret, ...)
    end
  end, FloorId, SquadId or 0, CustomParams)
end

function Component:EnterDungeonAgain(OtherCallback, TicketId, CustomParams)
  DebugPrint("gmy@DungeonMgr Component:EnterDungeonAgain", OtherCallback, TicketId, CustomParams)
  self:CommonPreEnterDungeon()
  
  local function callback(Ret, ...)
    self.logger.debug(string.format("EnterDungeonAgain callback, Ret is %s", Ret))
    ErrorCode:Check(Ret)
    if OtherCallback then
      OtherCallback(Ret, ...)
    end
  end
  
  CustomParams = CustomParams or {}
  CustomParams.DSVersion = CustomParams.DSVersion or Const.DSVersion
  TicketId = TicketId or -1
  self:CallServer("ClientEnterDungeonAgain", callback, TicketId, CustomParams)
end

function Component:CancelEnterDungeon(DungeonNetMode)
  if self:IsInTeam() then
    self:CallServer("TeamCancelEnterDungeon", function(Ret)
      self.logger.debug("TeamCancelEnterDungeon callback, ", Ret)
    end)
  else
    local function callback(Ret)
      self.logger.debug("CancelEnterDungeon callback, ", Ret)
      
      ErrorCode:Check(Ret)
    end
    
    self:CallServer("CancelEnterDungeon", callback, DungeonNetMode)
  end
end

function Component:OnCancelEnterDungeon()
  print(_G.LogTag, "OnCancelEnterDungeon")
end

function Component:EnterCharTrial(Callback, DungeonId, CharTrialId)
  self:EnterDungeon(DungeonId, nil, Callback, nil, nil, {Id = CharTrialId})
end

function Component:EnterCharTrialByEvent(Callback, DungeonId, EventId)
  self:EnterEventDungeon(Callback, DungeonId, nil, EventId)
end

function Component:EnterEventDungeon(Callback, DungeonId, SquadId, EventId, CustomParams)
  self:CommonPreEnterDungeon()
  if not DungeonId then
    return
  end
  assert(DataMgr.Dungeon[DungeonId])
  assert(EventId)
  SquadId = SquadId or 0
  CustomParams = CustomParams or {}
  
  local function cb(Ret, ...)
    print(_G.LogTag, "EnterEventDungeon callback, ret ", Ret)
    if Callback then
      Callback(Ret, ...)
    end
  end
  
  self:CallServer("EnterEventDungeon", cb, DungeonId, SquadId, EventId, CustomParams)
end

function Component:OnRiftRankUpdate(RunId, DungeonId, RankInfo)
  local Run = self.SeasonDungeonRun
  if not Run or Run.RunId ~= RunId then
    return
  end
  local Result = self.RiftRankResult
  if not Result or Result.RunId ~= RunId then
    Result = {
      RunId = RunId,
      DungeonId = DungeonId,
      RankInfo = {}
    }
    self.RiftRankResult = Result
  end
  for ConfigId, Rank in pairs(RankInfo) do
    Result.RankInfo[ConfigId] = Rank
  end
  RiftSettlementLauncher.OnRankUpdate(RunId)
end

function Component:OnDungeonFinish(DungeonId, IsWin, Rewards, DungeonRewards, PlayerTime, GameTime, ClientRes)
  local Season = ClientRes and ClientRes.SeasonDungeon
  if Season then
    local Run = self.SeasonDungeonRun
    if not Run or Run.RunId ~= Season.RunId or Run.DNASeasonId ~= Season.DNASeasonId or not self:IsInDungeon2() then
      return
    end
    if self.SeasonDungeonSettlement and self.SeasonDungeonSettlement.IsSettled then
      return
    end
    self.SeasonDungeonSettlement = {
      RunId = Season.RunId,
      DNASeasonId = Season.DNASeasonId,
      IsSettled = Season.IsSettled,
      DungeonId = DungeonId,
      IsWin = IsWin,
      Rewards = Rewards
    }
    if Season.IsSettled ~= true then
      self.logger.info("Season dungeon settlement pending", Season.RunId)
      return
    end
  end
  self.logger.info(string.format("OnDungeonFinish, DungeonId is %d, IsWin is %s, PlayerTime is %s, GameTime is %s", DungeonId, IsWin, PlayerTime, GameTime))
  PrintTable({ClientRes = ClientRes}, 10)
  self.CacheDSInfo = nil
  self:ResetCachedDungeonRewards()
  self:SendTaskbarDungeonFinish(DungeonId, Rewards, DungeonRewards)
  local UIManger = GWorld.GameInstance:GetGameUIManager()
  if not UIManger then
    return
  end
  if not self:IsInDungeon2() and not self:IsInHardBoss() then
    print(_G.LogTag, "LogicServer_OnDungeonFinish Not InDungeon or InHardBoss")
    return
  end
  
  local function RealOnDungeonFinish()
    print(_G.LogTag, "LogicServer_OnDungeonFinish RealOnDungeonFinish", DungeonId, IsWin, Rewards, DungeonRewards, PlayerTime, GameTime)
    if self.ReconnectTag then
      EventManager:RemoveEvent(EventID.CloseLoading, self)
    end
    GWorld.GameInstance:PushLogicServerCallbackInfo(IsWin, DungeonId, Rewards, DungeonRewards, PlayerTime, GameTime, ClientRes)
  end
  
  if GWorld.GameInstance:GetLoadingUI() then
    print(_G.LogTag, "LogicServer_OnDungeonFinish GetLoadingUI")
    self.ReconnectTag = true
    EventManager:AddEvent(EventID.CloseLoading, self, RealOnDungeonFinish)
    return
  end
  print(_G.LogTag, "LogicServer_OnDungeonFinish OnDungeonFinish")
  RealOnDungeonFinish()
end

function Component:SendTaskbarDungeonFinish(DungeonId, Rewards, DungeonRewards)
  local DungeonName = ""
  local DungeonInfo = DataMgr.Dungeon[DungeonId]
  local DungeonNameKey = DungeonInfo and DungeonInfo.DungeonName
  if DungeonNameKey and DataMgr.TextMap[DungeonNameKey] then
    DungeonName = GText(DungeonNameKey)
  end
  if DungeonRewards and type(DungeonRewards) == "table" then
    local RewardTypes = DataMgr.RewardType
    for RewardType, RewardTypeValue in pairs(RewardTypes) do
      if RewardTypeValue.DungeonRewardType then
        local Reward = DungeonRewards[RewardType .. "s"]
        if Reward then
          for Id, NumTable in pairs(Reward) do
            local Count = RewardBox:GetCount(NumTable)
            DebugPrint("TrySendTaskbarReward", RewardType, Id, Count)
            ItemUtils.TrySendTaskbarReward(RewardType, Id, Count)
          end
        end
      end
    end
  end
  UE4.UEMTaskbarRewardLibrary.SendTaskbarDungeonStatus(DungeonId, "complete", DungeonName)
  if GWorld.GameInstance and GWorld.GameInstance.ClearAFKDeathState then
    GWorld.GameInstance:ClearAFKDeathState()
  end
end

function Component:NotifyUnCostItems(Items)
  self.logger.info("NotifyUnCostItems")
  PrintTable(Items, 3)
  DebugPrint("thy    NotifyUnCostItems In")
  GWorld.GameInstance.UnCostItemsInfo = Items
  local DungeonSettlementView = UIManager(self):GetUI("DungeonSettlement")
  if DungeonSettlementView then
    DungeonSettlementView:InitRefundInfo(GWorld.GameInstance.UnCostItemsInfo)
  end
end

function Component:UpdateDungeonProgress(DataTable)
  print(_G.LogTag, "Avatar UpdateDungeonProgress")
  self:CallServerMethod("UpdateDungeonProgress", self:GetSerializedProgressData(DataTable))
end

function Component:SyncToServerDungeonMessage(MessageName, tbl)
  self:CallServerMethod("SyncToServerDungeonMessage", MessageName, tbl)
end

function Component:SyncToClientDungeonMessage(MessageName, tbl)
  DebugPrint("SyncToClientDungeonMessage", MessageName, tbl)
  EventManager:FireEvent(EventID.OnRepClientDungeonMessage, MessageName, tbl)
end

function Component:ContinueDungeonSettlement(BattleInfo, Callback, TicketId, SquadId)
  if self:IsInDungeon() then
    self:EnterDungeon(BattleInfo, nil, Callback, TicketId, SquadId)
  elseif self:IsInHardBoss() then
    self:EnterHardBoss(BattleInfo.HardBossId, BattleInfo.DifficultyId, Callback)
  end
end

function Component:ExitDungeonSettlement()
  if self:IsInDungeon() then
    self:ExitDungeon()
  elseif self:IsInHardBoss() then
    self:ExitHardBoss()
  end
end

function Component:ExitDungeon()
  if GWorld:IsListenServer() then
    self:UnregisterLS()
  end
  local PlayerController = UE4.UGameplayStatics.GetPlayerController(GWorld.GameInstance, 0)
  if PlayerController then
    PlayerController = PlayerController:Cast(UE4.ASinglePlayerController)
    if PlayerController then
      local Player = PlayerController:GetMyPawn()
      if Player then
        Player:SetCanInteractiveTrigger(true)
      end
    end
  end
  if (GWorld:IsStandAlone() or GWorld:IsClient()) and PlayerController then
    local PreloadSystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(PlayerController, UE4.URolePreloadGameInstanceSubsystem)
    if PreloadSystem then
      PreloadSystem:ReleaseAllCacheBeforeChangeScene(UE.TArray(0))
      PreloadSystem:ReleaseAllCacheObj()
    end
  end
  self:RecoverRegion_ExitDungeon()
end

function Component:CheckMoveToTempScene(CurrentDungeonId, IsWin)
  local GameState = UE4.URuntimeCommonFunctionLibrary.GetCurrentGameState(GWorld.GameInstance)
  local LevelLoader = GameState:GetCurrentLevelLoader()
  if LevelLoader then
    local PlayerController = UE4.UGameplayStatics.GetPlayerController(GWorld.GameInstance, 0)
    local PlayerCharacter = PlayerController:GetMyPawn()
    local PlayerCharacterLocation = PlayerCharacter:K2_GetActorLocation()
    local PlayerCharacterRotation = PlayerCharacter:K2_GetActorRotation()
    local LevelId = LevelLoader:GetLevelId(PlayerCharacter)
    local MapFile, Position, Rotation = LevelLoader:K2_GetArtPathByLevelId(LevelId)
    local DungeonInfo = DataMgr.Dungeon[CurrentDungeonId]
    if DungeonInfo and DungeonInfo.ExitLevel then
      MapFile = DungeonInfo.ExitLevel
      local EndLocation = FVector(DungeonInfo.ExitPlayerLocation[1], DungeonInfo.ExitPlayerLocation[2], DungeonInfo.ExitPlayerLocation[3])
      local EndRotaion = FRotator(DungeonInfo.ExitPlayerRotation[2], DungeonInfo.ExitPlayerRotation[3], DungeonInfo.ExitPlayerRotation[1])
      local SpawnTransform = FTransform(EndRotaion:ToQuat(), EndLocation)
      GWorld.GameInstance:SetExitLevelEndPointInfo(SpawnTransform)
      local EndPointSeqEnable, EndPointLocation, EndPointRotation = PlayerCharacter:GetEndPointInfo()
      if EndPointSeqEnable then
        EndPointLocation = PlayerCharacterLocation
        EndPointRotation = PlayerCharacterRotation
        GWorld.GameInstance:CachePlayerCharacterInfo(EndPointSeqEnable, EndPointLocation, EndPointRotation)
      end
    else
      local LevelTransform = UE4.UKismetMathLibrary.MakeTransform(Position, Rotation, UE4.UKismetMathLibrary.Vector_One())
      PlayerCharacterLocation = UE4.UKismetMathLibrary.InverseTransformLocation(LevelTransform, PlayerCharacterLocation)
      PlayerCharacterRotation = UE4.UKismetMathLibrary.InverseTransformRotation(LevelTransform, PlayerCharacterRotation)
      local ControllerRotation = UE4.UKismetMathLibrary.InverseTransformRotation(LevelTransform, PlayerController:GetControlRotation())
      GWorld.GameInstance:SetFixedStartPoint(PlayerCharacterLocation, PlayerCharacterRotation, ControllerRotation, PlayerCharacter:IsDead())
      local EndPointSeqEnable, EndPointLocation, EndPointRotation = PlayerCharacter:GetEndPointInfo()
      if EndPointSeqEnable then
        EndPointLocation = UE4.UKismetMathLibrary.InverseTransformLocation(LevelTransform, EndPointLocation)
        EndPointRotation = UE4.UKismetMathLibrary.InverseTransformRotation(LevelTransform, EndPointRotation)
        GWorld.GameInstance:CachePlayerCharacterInfo(EndPointSeqEnable, EndPointLocation, EndPointRotation)
      end
    end
    if CommonUtils.GetRuntimePlatform(self) == "Mobile" then
      local tempPath = string.gsub(MapFile, "/Maps/", "/Maps_Phone/")
      if UResourceLibrary.CheckResourceExistOnDisk(tempPath) then
        MapFile = tempPath
      end
    end
    if MapFile then
      self:NotifyServerStatusModify(CommonConst.AvatarStatus.EnterSingleDungeon)
      UE4.UGameplayStatics.OpenLevel(GWorld.GameInstance, MapFile, true, "EMCUSTOM=TempScene")
    else
      print(_G.ErrorTag, "MapFile is null.")
      return false
    end
  else
    print(_G.WarningTag, "LevelLoader is null.")
    return false
  end
  return true
end

function Component:TryEnterNextProgress(Callback)
  self:CallServer("TryEnterNextProgress", Callback)
end

function Component:SaveProgressData(DataTable)
  print(_G.LogTag, "SaveProgressData")
  self:CallServerMethod("SaveProgressData", self:GetSerializedProgressData(DataTable))
end

function Component:GetSerializedProgressData(DataTable)
  if not DataTable then
    return ""
  end
  local Character = UE4.UGameplayStatics.GetPlayerCharacter(GWorld.GameInstance, 0)
  DataTable.AvatarInitData = Character:GetBattleExtraInfo()
  return SerializeUtils:Serialize(DataTable)
end

function Component:RecoverSingleDungeon(AvatarBattleInfo, DataString, PlayerSlice, DungeonId, bEnter, CurrentRewards, CustomPreInitInfo)
  print(_G.LogTag, "RecoverSingleDungeon", DungeonId, bEnter)
  local SerializedTable
  if "" ~= DataString then
    SerializedTable = SerializeUtils:UnSerialize(DataString)
    self.AvatarInitData = SerializedTable.AvatarInitData
  end
  local GameInstance = GWorld.GameInstance
  GameInstance:SetProgressData(SerializedTable, PlayerSlice)
  self.AvatarBattleInfo = AvatarBattleInfo
  if not bEnter then
    return
  end
  self.SeasonDungeonRun = CustomPreInitInfo and CustomPreInitInfo.SeasonDungeon or nil
  self.SeasonDungeonSettlement = nil
  self:CaptureDNASeasonTopLevel(self.SeasonDungeonRun, DungeonId)
  if CustomPreInitInfo then
    GameInstance:PreInitGameMode(CustomPreInitInfo)
  end
  if CurrentRewards then
    self:CacheDungeonRewards(CurrentRewards)
  end
  WorldTravelSubsystem():ChangeDungeonByDungeonId(DungeonId, CommonConst.DungeonNetMode.Standalone)
end

function Component:ConsumeAvatarInitData()
  local result = self.AvatarInitData
  self.AvatarInitData = nil
  return result
end

function Component:SetDungeonDoubleCost(bDoubleCost)
  self:CallServerMethod("SetDungeonDoubleCost", bDoubleCost)
end

function Component:GetDungeonAutoProgress(DungeonId)
  local Record
  if DataUtils.IsSeasonDungeon(DungeonId) then
    Record = self.DNASeason.Dungeon.Records[DungeonId]
  else
    Record = self.Dungeons[DungeonId]
  end
  if not Record then
    return 0
  end
  return Record.AutoProgress
end

function Component:SetDungeonAutoProgress(DungeonId, AutoProgress)
  self:CallServerMethod("SetDungeonAutoProgress", DungeonId, AutoProgress)
  GWorld.GameInstance:ResetAutoNextRoundProgress(DungeonId)
end

function Component:SelectTicket(Callback, DungeonId, TicketId)
  DebugPrint("SelectTicket", DungeonId, TicketId)
  assert(DungeonId)
  assert(TicketId)
  
  local function cb(ret)
    DebugPrint("SelectTicket callback", ret)
    if Callback then
      Callback(ret)
    end
  end
  
  self:CallServer("SelectTicketForRunningDungeon", cb, DungeonId, TicketId)
end

function Component:SetIronRareDrop(Callback, DungeonId, DropId)
  DebugPrint("SetIronRareDrop", DungeonId, DropId)
  assert(DungeonId)
  assert(DropId)
  
  local function cb(ret)
    DebugPrint("SetIronRareDrop callback", ret)
    if Callback then
      Callback(ret)
    end
  end
  
  self:CallServer("SetIronRareDrop", cb, DungeonId, DropId)
end

function Component:BreakDownIronTickets(Callback, TicketUids)
  DebugPrint("BreakDownIronTickets", TicketUids)
  assert(TicketUids)
  
  local function cb(ret)
    DebugPrint("BreakDownIronTickets callback", ret)
    if Callback then
      Callback(ret)
    end
  end
  
  self:CallServer("BreakDownIronTickets", cb, TicketUids)
end

function Component:GMDungeonEventTest(DungeonId, Count)
  local function Cb(ret1, ret2)
    DebugPrint("[GMDungeonEventTest] Detail:", CommonUtils.TableToString(ret2))
    
    DebugPrint("[GMDungeonEventTest] Count Result:", CommonUtils.TableToString(ret1))
  end
  
  self:CallServer("GMDungeonEventTest", Cb, DungeonId, Count)
end

function Component:GMSetMustHappenDungenEvent(EventId)
  self:CallServerMethod("GMSetMustHappenDungenEvent", EventId)
end

function Component:GMCleanMustHappenDungenEvent()
  self:CallServerMethod("GMCleanMustHappenDungenEvent")
end

function Component:GMHappenDungenEvent(EventId, DungeonId)
  self:CallServerMethod("GMHappenDungenEvent", EventId, DungeonId)
end

function Component:GMMiniGameTest(PetId, ResourceId, xValue)
  local function Cb(ret1)
    DebugPrint("[GMMiniGameTest]", ret1)
  end
  
  self:CallServer("GMMiniGameTest", Cb, PetId, ResourceId, xValue)
end

return Component
