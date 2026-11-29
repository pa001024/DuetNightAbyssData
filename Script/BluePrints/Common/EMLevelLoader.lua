local EMLevelLoader = Class()
local EMCache = require("EMCache.EMCache")
local SettingUtils = require("Utils.SettingUtils")
local SettingUtils = require("Utils.SettingUtils")
local EMDungeonPreloadData = require("DungeonPreloadData")
local EMRegionPreloadData = require("RegionPreloadData")
local EMAbyssPreloadData = require("AbyssPreloadData")
local EMDataNames = require("Datas.DataNames")

function EMLevelLoader:Initialize(Initializer)
  self.artLevelLoadedCompleteCallback = {}
  self.volumeArray = nil
  self.startPoint = nil
  self.ID2DesignStreamingLevel = {}
  self.StartPoints = {}
  self.StartPointManagers = {}
  self.id2LevelNameAndTransform = {}
  self.id2LevelLocationAndRotation = {}
  self.artStreamingLevel2ID = {}
  self.PreviewLevelRefCount = {}
end

function EMLevelLoader:BeginPlay()
  self:InitEnvironment()
  self:InitSettings()
  self:InitGameScreenFilter()
  self:InitGameGraphicsSettings()
end

function EMLevelLoader:InitEnvironment()
  if not self.EnvironmentManager then
    local EnvironmentManager = UE4.UGameplayStatics.GetActorOfClass(self, UE4.AEnvironmentManager:StaticClass())
    if EnvironmentManager then
      self.EnvironmentManager = EnvironmentManager
    else
      self.EnvironmentManager = self:GetWorld():SpawnActor(LoadClass("/Game/Asset/Scene/common/EnvirSystem/EnvirCreat.EnvirCreat_C"), self:GetTransform())
    end
  end
end

function EMLevelLoader:InitSettings()
  DebugPrint("LevelLoaderInitSettings")
  local WorldContext = GWorld.GameInstance
  URuntimeCommonFunctionLibrary.SetConsoleVariableIntValue("r.Mobile.EnableReadSurface", 1, 1)
end

function EMLevelLoader:InitGameScreenFilter()
  local OptionName = "ScreenFilter"
  local GameCache = EMCache:Get(OptionName)
  if GameCache then
    self.EnvironmentManager:SetPosLUT(GameCache)
  else
    local ScreenFilterList = {
      [1] = 1,
      [2] = 2,
      [3] = 0
    }
    local OptionInfo = DataMgr.Option[OptionName]
    local DefaultScreenFilter = 1
    if OptionInfo and OptionInfo.DefaultValue then
      DefaultScreenFilter = ScreenFilterList[tonumber(OptionInfo.DefaultValue)]
      if CommonUtils.GetDeviceTypeByPlatformName(self) == "Mobile" and OptionInfo.DefaultValueM ~= nil then
        DefaultScreenFilter = ScreenFilterList[tonumber(OptionInfo.DefaultValueM)]
      end
    end
    self.EnvironmentManager:SetPosLUT(DefaultScreenFilter)
    EMCache:Set(OptionName, DefaultScreenFilter)
  end
end

function EMLevelLoader:InitGameGraphicsSettings()
  if IsDedicatedServer(self) then
    DebugPrint("Skip InitGameGraphicsSettings")
    return
  end
  DebugPrint("InitGameGraphicsSettings")
  local IsMobilePlatform = SettingUtils.IsMobileGraphicsPlatform(self)
  local AAValue
  if not IsMobilePlatform then
    local AAOptionName = "AntiAliasing"
    local CachedAAValue = EMCache:Get(AAOptionName)
    if nil == CachedAAValue then
      CachedAAValue = 2
    end
    AAValue = CachedAAValue
    local bForceTAA = false
    if 100 == (EMCache:Get("RenderingValue") or 100) then
      bForceTAA = SettingUtils.IsSuperResolutionActive()
      if not bForceTAA and SettingUtils.IsSuperResolutionManagerReady() then
        local SRType = EMCache:Get("UpscalingMethodValue")
        local QualityMode = EMCache:Get("QualityModeValue")
        local bIsPCSRType = SRType == ESuperResolutionType.DLSS or SRType == ESuperResolutionType.FSR or SRType == ESuperResolutionType.XeSS
        bForceTAA = bIsPCSRType and type(QualityMode) == "number" and QualityMode > 0 and USRMBlueprintLibrary.IsSRTypeAvailable(SRType)
      end
    end
    if bForceTAA then
      AAValue = 2
    end
    URuntimeCommonFunctionLibrary.SetConsoleVariableIntValue("r.DefaultFeature.AntiAliasing", AAValue, 3)
    local OverallPreset = EMCache:Get("OverallPreset")
    local bIsPreset = type(OverallPreset) == "number" and OverallPreset >= 0 and OverallPreset <= 4
    EMCache:Set(AAOptionName, bIsPreset and AAValue or CachedAAValue)
  else
    SettingUtils.ApplyMobileHDRSettings(self)
  end
  local ScreenPercentage = 100
  if not IsMobilePlatform then
    local RenderingValue = EMCache:Get("RenderingValue")
    if nil ~= RenderingValue then
      ScreenPercentage = RenderingValue
      UKismetSystemLibrary.ExecuteConsoleCommand(self, "r.ScreenPercentage " .. ScreenPercentage)
    end
    if 100 ~= ScreenPercentage then
      SettingUtils.DisableSuperResolution("EMLevelLoader:ManualRendering")
    end
  end
  if not IsMobilePlatform and 2 == AAValue and SettingUtils.IsSuperResolutionManagerReady() and 100 == ScreenPercentage then
    local UMOptionName = "UpscalingMethodValue"
    local QMOptionName = "QualityModeValue"
    local UpscalingMethod = EMCache:Get(UMOptionName)
    local QualityMode = EMCache:Get(QMOptionName)
    if nil == UpscalingMethod or nil == QualityMode then
      if USRMBlueprintLibrary.IsSRTypeAvailable(ESuperResolutionType.DLSS) then
        UpscalingMethod = ESuperResolutionType.DLSS
        local DefaultQualityMode = URuntimeCommonFunctionLibrary.GetDefaultDLSSQualityMode()
        if 0 ~= DefaultQualityMode then
          QualityMode = DefaultQualityMode
        else
          QualityMode = 4
        end
      else
        UpscalingMethod = ESuperResolutionType.Default
        QualityMode = 0
      end
    end
    if UpscalingMethod >= ESuperResolutionType.Default and UpscalingMethod <= ESuperResolutionType.GSR then
      USRMBlueprintLibrary.SetSRTypeAndQuality(UpscalingMethod, QualityMode)
      EMCache:Set(UMOptionName, UpscalingMethod)
      EMCache:Set(QMOptionName, QualityMode)
    end
  end
  if not IsMobilePlatform and UStreamlineLibraryDLSSG and UStreamlineLibraryDLSSG.IsDLSSGSupported() then
    local DLSSFGMode = EMCache:Get("DLSSFG")
    if nil ~= DLSSFGMode then
      UStreamlineLibraryDLSSG.SetDLSSGMode(DLSSFGMode)
    end
  end
  if not IsMobilePlatform and UStreamlineLibraryDLSSG and UStreamlineLibraryDLSSG.IsDLSSGSupported() then
    local DLSSFGMode = EMCache:Get("DLSSFG")
    if nil ~= DLSSFGMode then
      UStreamlineLibraryDLSSG.SetDLSSGMode(DLSSFGMode)
    end
  end
  if not IsMobilePlatform then
    local WQOptionName = "WaterQuality"
    local WaterQuality = EMCache:Get(WQOptionName)
    if nil == WaterQuality then
      WaterQuality = 3
    end
    URuntimeCommonFunctionLibrary.SetWaterQuality(math.tointeger(WaterQuality - 1))
  end
end

function EMLevelLoader:OnArtLevelLoadedCallback(LevelId)
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  if nil == GameMode then
    EventManager:FireEvent(EventID.OnArtLevelLoaded, LevelId)
    return
  end
  if IsStandAlone(self) then
    EventManager:FireEvent(EventID.OnArtLevelLoaded, LevelId)
  end
  DebugPrint("EMLevelLoader Loaded Level:", LevelId)
  GameMode:TriggerActiveSubGameModeInfo(LevelId)
  GameMode:DungeonRecoverSnapShot(LevelId)
  if self.artLevelLoadedCompleteCallback[LevelId] then
    for _, func in pairs(self.artLevelLoadedCompleteCallback[LevelId]) do
      func()
    end
  end
  if self.AfterLevelLoadeCallback then
    self:AfterLevelLoadeCallback(LevelId)
  end
end

function EMLevelLoader:OnArtLevelUnloadedCallback(LevelId)
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  if nil == GameMode then
    return
  end
  GameMode:TriggerDeActiveSubGameModeInfo(LevelId)
end

function EMLevelLoader:BeforeLevelUnloadedCallback(LevelName)
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  if nil ~= GameMode then
    DebugPrint("EMLevelLoader Unloaded Level:", LevelName)
    GameMode:SetSnapShot(LevelName)
    GameMode:UpdateMonsterSpawnInfo()
  end
end

function EMLevelLoader:GetAllLevelVolume()
  self.volumeArray = UGameplayStatics.GetAllActorsOfClass(self, LoadClass("/Game/BluePrints/Common/Level/BP_LevelVolume.BP_LevelVolume_C"))
  PrintTable(self.volumeArray)
end

function EMLevelLoader:GetAllLevelBounds()
  self.LevelBoundsArray = UGameplayStatics.GetAllActorsOfClass(self, ALevelBounds.StaticClass())
end

function EMLevelLoader:GetDungeonData()
  local DungeonId = GWorld.GameInstance:GetCurrentDungeonId()
  local DungeonData = DataMgr.Dungeon[DungeonId]
  return DungeonData
end

function EMLevelLoader:GetRandStartPoint()
  local idx = 1
  if #self.StartPoints > 0 then
    local DungeonData = self:GetDungeonData()
    if DungeonData and DungeonData.bSpawnOnRandStartPoint then
      math.randomseed(tostring(os.time()):reverse():sub(1, 7))
      idx = math.random(#self.StartPoints)
    end
    self.startPoint = self.StartPoints[idx]
    return
  end
  local temp = UGameplayStatics.GetAllActorsOfClass(self, LoadClass("/Game/BluePrints/Common/Level/BP_StartPoint.BP_StartPoint_C"))
  if temp:Length() > 0 then
    local DungeonData = self:GetDungeonData()
    if DungeonData and DungeonData.bSpawnOnRandStartPoint then
      math.randomseed(tostring(os.time()):reverse():sub(1, 7))
      idx = math.random(temp:Length())
    end
    self.startPoint = temp:GetRef(idx)
  end
end

function EMLevelLoader:LevelLoaderReady()
  local GameState = UE4.URuntimeCommonFunctionLibrary.GetCurrentGameState(self)
  GameState.LevelLoaderReady = true
  GameState:TryEndLoading("LevelLoaderReady")
  local PianoSceneUtils = require("BluePrints.UI.WBP.Piano.PianoSceneUtils")
  local DungeonId = GWorld.GameInstance:GetCurrentDungeonId()
  PianoSceneUtils.PlayEffectiveDungeonBGM(self, DungeonId)
  self:TriggerLevelInitMonsterPool(Const.DungeonPreloadMonster)
  self:TriggerLevelInitIndicatorPool(true)
  self:InitGameStatePickupUnitPool()
  self:InitGameStateBloodbarSubWidgetPool()
  self:InitGameStatePickupIconComponentPool()
  self:WaitNavigationLoading()
  if IsAuthority(self) then
    local GameMode = UE4.UGameplayStatics.GetGameMode(self)
    if GameMode.RandomActorManager and not GameMode:IsInRegion() then
      GameMode.RandomActorManager:RegisterAllData()
    end
    GameMode:RegisterBPArrow()
    GameMode:TryTriggerOnPrepare("LevelActorInit")
  end
  self:PreloadHostageUnitByStaticCreatorInfo(Const.IsOpenEscortNPCPhantomOpt)
end

function EMLevelLoader:TriggerLevelInitIndicatorPool(IsOpen)
  if IsOpen then
    self:InitGameStateIndicatorPool()
  end
end

function EMLevelLoader:InitGameStateIndicatorPool()
  local DungeonId = GWorld.GameInstance:GetCurrentDungeonId()
  local DungeonData = DataMgr.Dungeon[DungeonId]
  if nil == DungeonData then
    return
  end
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  if not UIManager then
    return
  end
  local GameState = UE4.URuntimeCommonFunctionLibrary.GetCurrentGameState(self)
  
  local function AddMonsterIndicatorToPool(Index)
    local Annihilate_S = "/Game/UI/WBP/GuidePoint/WBP_GuidePoint_Annihilate.WBP_GuidePoint_Annihilate"
    local PoolClass = UIManager:LoadUI(Annihilate_S, "PoolClass_Monster_" .. Index, UIConst.ZORDER_FOR_INDICATORS)
    PoolClass.GuideType = "Monster"
    PoolClass.IsFromPool = true
    PoolClass.IsActiveInPoor = false
    GameState:AddIndicatorToPool("Monster", PoolClass)
  end
  
  for i = 0, 7 do
    AddMonsterIndicatorToPool(i)
  end
end

function EMLevelLoader:InitGameStatePickupUnitPool()
  local Avatar = GWorld:GetAvatar()
  if self.IsWorldLoader and Avatar and Avatar:GetIsInHome() then
    return
  end
  local CommonUnitBPPath
  if IsClient(self) then
    CommonUnitBPPath = {
      {
        "/Game/AssetDesign/Item/Pickups/AutoPick/ResourceNew.ResourceNew",
        20
      },
      {
        "/Game/AssetDesign/Item/Pickups/AutoPick/AmmoNew.AmmoNew",
        10
      },
      {
        "/Game/AssetDesign/Item/Pickups/AutoPick/ModNew.ModNew",
        10
      },
      {
        "/Game/AssetDesign/Item/Pickups/AutoPick/HpBall.HpBall",
        10
      },
      {
        "/Game/AssetDesign/Item/Pickups/AutoPick/MpBall.MpBall",
        10
      }
    }
  elseif IsDedicatedServer(self) then
    CommonUnitBPPath = {}
  else
    CommonUnitBPPath = {
      {
        "/Game/AssetDesign/Item/Pickups/AutoPick/ResourceNew.ResourceNew",
        20
      },
      {
        "/Game/AssetDesign/Item/Pickups/AutoPick/AmmoNew.AmmoNew",
        10
      },
      {
        "/Game/AssetDesign/Item/Pickups/AutoPick/ModNew.ModNew",
        10
      },
      {
        "/Game/AssetDesign/Item/Pickups/AutoPick/HpBall.HpBall",
        10
      },
      {
        "/Game/AssetDesign/Item/Pickups/AutoPick/MpBall.MpBall",
        10
      }
    }
  end
  local GameModeUnitBPPath = {}
  local GameMode = UGameplayStatics.GetGameMode(self)
  if GameMode and GameMode.GetPickupUnitPreloadTable then
    GameModeUnitBPPath = GameMode:GetPickupUnitPreloadTable() or {}
  end
  for _, BPPath in pairs(CommonUnitBPPath) do
    self:AddPickupUnitToPool(BPPath)
  end
  for _, BPPath in pairs(GameModeUnitBPPath) do
    self:AddPickupUnitToPool(BPPath)
  end
end

function EMLevelLoader:AddPickupUnitToPool(BPPath)
  local GameState = UE4.URuntimeCommonFunctionLibrary.GetCurrentGameState(self)
  
  local function LoadClassFinished(self, UnitBlueprint)
    local Rotation = FRotator(0, 0, 0)
    local Transform = UE4.FTransform(Rotation:ToQuat(), FVector(100000, 100000, 100000))
    local Unit = self:GetWorld():SpawnActor(UnitBlueprint, Transform, UE4.ESpawnActorCollisionHandlingMethod.AlwaysSpawn)
    if Unit.GuideIconComponent then
      Unit.GuideIconComponent:SetHiddenInGame(true)
    end
    Unit:ResetForCache()
    Unit:TryInitActorInfo("OnInit")
    GameState:DoPickUpUnitToCache(BPPath[1], Unit)
  end
  
  for i = 1, BPPath[2] + 1 do
    UResourceLibrary.LoadClassAsync(self, BPPath[1], {self, LoadClassFinished})
  end
end

function EMLevelLoader:GetSkeletalMeshAccessoryBPPath()
  return Const.CharResourcePaths.AccessoryBP
end

function EMLevelLoader:GetStaticMeshAccessoryBPPath()
  return Const.CharResourcePaths.StaticAccessoryBP
end

function EMLevelLoader:InitGameStateBloodbarSubWidgetPool()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  if not UIManager then
    return
  end
  local GameState = UE4.URuntimeCommonFunctionLibrary.GetCurrentGameState(self)
  if not GameState then
    return
  end
  local PlatformName = CommonUtils.GetDeviceTypeByPlatformName(self)
  local WidgetNum = 30
  if "PC" == PlatformName then
    WidgetNum = 50
  end
  local WidgetNeedCache = {
    {"HPBar", WidgetNum},
    {"ShieldBar", WidgetNum},
    {"BuffBar", WidgetNum},
    {"EliteBar", WidgetNum},
    {"BuffIcon", WidgetNum}
  }
  for _, Element in pairs(WidgetNeedCache) do
    local WidgetName = Element[1]
    local Num = Element[2]
    for i = 1, Num do
      local SubWidget = UIManager:_CreateWidgetNew(WidgetName)
      GameState:DoBloodbarSubWidgetCache(WidgetName, SubWidget)
    end
  end
end

function EMLevelLoader:AddStartPoint(StartPoint)
  self.StartPoints[#self.StartPoints + 1] = StartPoint
end

function EMLevelLoader:AddStartPointManager(StartPointManager)
  self.StartPointManagers[#self.StartPointManagers + 1] = StartPointManager
end

function EMLevelLoader:SetPlayerTrans()
end

function EMLevelLoader:SetNewEnteredPlayerTrans(AvatarEidStr)
end

function EMLevelLoader:RealSetNewEnteredPlayerTrans(AvatarEidStr)
end

function EMLevelLoader:BindArtLevelLoadedCompleteCallback(LevelId, FunctionCallBack)
  print(_G.LogTag, "ZJT_ BindArtLevelLoadedCompleteCallback ", LevelId, self.artLevelLoadedCompleteCallback[LevelId])
  if self.artLevelLoadedCompleteCallback[LevelId] then
    self.artLevelLoadedCompleteCallback[LevelId][#self.artLevelLoadedCompleteCallback[LevelId] + 1] = FunctionCallBack
  else
    self.artLevelLoadedCompleteCallback[LevelId] = {}
    self.artLevelLoadedCompleteCallback[LevelId][#self.artLevelLoadedCompleteCallback[LevelId] + 1] = FunctionCallBack
  end
end

function EMLevelLoader:RemoveArtLevelLoadedCompleteCallback(LevelId)
  if self.artLevelLoadedCompleteCallback[LevelId] then
    self.artLevelLoadedCompleteCallback[LevelId] = nil
  end
end

function EMLevelLoader:CheckActorInGridframeByLevelId(LevelId, Actor)
  if not Actor then
    return false
  end
  return self:CheckLocationInGridframeByLevelId(LevelId, Actor:K2_GetActorLocation())
end

function EMLevelLoader:GetActorInLevelTransform(InActor)
  print("EnvirSystemActor GetActorInLevelTransform")
  if not self.artStreamingLevel2ID then
    return FTransform()
  end
  local level = UE4.URuntimeCommonFunctionLibrary.GetLevel(InActor)
  for streamLevel, _ in pairs(self.artStreamingLevel2ID) do
    if streamLevel:GetLoadedLevel() == level then
      return streamLevel.LevelTransform
    end
  end
  return FTransform()
end

function EMLevelLoader:GetDesignActorLevelName(Actor)
  local level = UE4.URuntimeCommonFunctionLibrary.GetLevel(Actor)
  for id, streamLevel in pairs(self.ID2DesignStreamingLevel) do
    if streamLevel:GetLoadedLevel() == level then
      return id
    end
  end
  return nil
end

function EMLevelLoader:GetLevelTransformByLevelName(LevelName)
  local Level = self.ID2DesignStreamingLevel[LevelName]
  return Level.LevelTransform
end

function EMLevelLoader:AddGridFrame(GridFrame)
  local level = UE4.URuntimeCommonFunctionLibrary.GetLevel(GridFrame)
  PrintTable(self.ID2DesignStreamingLevel)
  for id, streamLevel in pairs(self.ID2DesignStreamingLevel) do
    if streamLevel:GetLoadedLevel() == level then
      self.LevelID2GridFrame:Add(id, GridFrame)
      if self.LevelPathfinding and GridFrame.Elevator and GridFrame.ElevatorTopBPArrow and GridFrame.ElevatorBottomBPArrow then
        self.LevelPathfinding.ID2Elevator:Add(id, GridFrame.Elevator)
        self.LevelPathfinding.ID2ElevatorTopDoor:Add(id, GridFrame.ElevatorTopBPArrow)
        self.LevelPathfinding.ID2ElevatorBottomDoor:Add(id, GridFrame.ElevatorBottomBPArrow)
      end
      local battleMap
      local UIManager = GWorld.GameInstance:GetGameUIManager()
      if UIManager then
        local battleMain = UIManager:GetUI("BattleMain")
        if battleMain then
          battleMap = battleMain.Battle_Map or battleMain.Battle_Map_PC
        end
      end
      if self.id2LevelNameAndTransform[id] then
        self.id2LevelNameAndTransform[id][4] = GridFrame.Floor
        if battleMap then
          battleMap:CreateSingleBattleMap(id, self.id2LevelNameAndTransform[id])
        end
      else
        for id1, data in pairs(self.id2LevelNameAndTransform) do
          if string.find(data[1], id) then
            data[4] = GridFrame.Floor
            if battleMap then
              battleMap:CreateSingleBattleMap(id, data)
            end
            break
          end
        end
      end
    end
  end
end

function EMLevelLoader:SetDesignLevelHidden(bHidden)
  for _, DesignStreamingLevel in pairs(self.ID2DesignStreamingLevel) do
    DebugPrint("SetDesignLevelHidden", DesignStreamingLevel:GetName())
    DesignStreamingLevel:SetShouldBeVisible(not bHidden)
  end
end

function EMLevelLoader:CheckIsRougeLike()
  return false
end

function EMLevelLoader:GetConstStandAloneMonsterCanCache()
  return Const.StandAloneMonsterCanCache
end

function EMLevelLoader:GetConstOnlineMonsterCanCache()
  return Const.OnlineMonsterCanCache
end

function EMLevelLoader:LoadPreviewLevel(Name, Path, Callback, Position, Rotation, IsHide, OnDeferredLoadFailed)
  local UnloadingLevel = self[Name]
  local bStillLoaded = UnloadingLevel and UnloadingLevel.GetLoadedLevel and UnloadingLevel:GetLoadedLevel()
  if self.PreviewLevelUnloading and self.PreviewLevelUnloading[Name] and not bStillLoaded then
    self.PreviewLevelUnloading[Name] = nil
  end
  if self.PreviewLevelUnloading and self.PreviewLevelUnloading[Name] and bStillLoaded then
    self.PreviewLevelPendingLoad = self.PreviewLevelPendingLoad or {}
    self.PreviewLevelPendingLoad[Name] = {
      Path = Path,
      Callback = Callback,
      Position = Position,
      Rotation = Rotation,
      IsHide = IsHide,
      OnDeferredLoadFailed = OnDeferredLoadFailed
    }
    return true
  end
  local Success
  local bCreate = not self[Name]
  if bCreate then
    Success, self[Name] = UAsyncFunctionLibrary.LoadLevelInstance(self, Path, Position or FVector(0, 0, 0), Rotation or FRotator(0, 0, 0), Success, Name)
    if not self[Name] then
      return false
    end
    self.PreviewLevelRefCount[Name] = 1
  else
    self.PreviewLevelRefCount[Name] = self.PreviewLevelRefCount[Name] or 0
    self.PreviewLevelRefCount[Name] = self.PreviewLevelRefCount[Name] + 1
  end
  if self[Name] then
    local WCSubsystem = USubsystemBlueprintLibrary.GetWorldSubsystem(self, UWorldCompositionSubSystem.StaticClass())
    if WCSubsystem then
      WCSubsystem:FreezeWorldComposition()
      WCSubsystem:FreezeDistanceBasedRegion()
    end
    self[Name].OnLevelShown:Clear()
    self[Name].OnLevelShown:Add(self, Callback)
    coroutine.resume(coroutine.create(self.LatentPrevewLevelAction), self, true, Name, IsHide)
    Success = true
  end
  return Success
end

function EMLevelLoader:UnloadPreviewLevel(Name, bKeepWorldLoaded)
  if self[Name] then
    if self.PreviewLevelRefCount[Name] == nil then
      if self.PreviewLevelPendingLoad then
        self.PreviewLevelPendingLoad[Name] = nil
      end
      return
    end
    self.PreviewLevelRefCount[Name] = self.PreviewLevelRefCount[Name] - 1
    if self.PreviewLevelRefCount[Name] <= 0 then
      self.PreviewLevelRefCount[Name] = nil
    end
    local bUnfreeze = not bKeepWorldLoaded and nil == next(self.PreviewLevelRefCount)
    if bUnfreeze then
      local WCSubsystem = USubsystemBlueprintLibrary.GetWorldSubsystem(self, UWorldCompositionSubSystem.StaticClass())
      if WCSubsystem then
        WCSubsystem:UnFreezeWorldComposition()
        WCSubsystem:UnFreezeDistanceBasedRegion()
      end
    end
    if self.PreviewLevelRefCount[Name] == nil then
      self:_BeginPreviewLevelUnload(Name)
    else
      coroutine.resume(coroutine.create(self.LatentPrevewLevelAction), self, false, Name)
    end
  end
end

function EMLevelLoader:_BeginPreviewLevelUnload(Name)
  self.PreviewLevelUnloading = self.PreviewLevelUnloading or {}
  self.PreviewLevelUnloading[Name] = true
  local StreamingLevel = self[Name]
  
  local function FinishUnload()
    if not IsValid(self) then
      return
    end
    if not self.PreviewLevelUnloading or not self.PreviewLevelUnloading[Name] then
      return
    end
    self.PreviewLevelUnloading[Name] = nil
    local Pending = self.PreviewLevelPendingLoad and self.PreviewLevelPendingLoad[Name] or nil
    if self.PreviewLevelPendingLoad then
      self.PreviewLevelPendingLoad[Name] = nil
    end
    if not Pending then
      return
    end
    local bLoaded = self:LoadPreviewLevel(Name, Pending.Path, Pending.Callback, Pending.Position, Pending.Rotation, Pending.IsHide, Pending.OnDeferredLoadFailed)
    if not bLoaded and Pending.OnDeferredLoadFailed then
      Pending.OnDeferredLoadFailed()
    end
  end
  
  if StreamingLevel and StreamingLevel:GetLoadedLevel() then
    local Callback
    
    function Callback()
      if not IsValid(self) then
        return
      end
      if IsValid(StreamingLevel) then
        StreamingLevel.OnLevelUnloaded:Remove(self, Callback)
      end
      FinishUnload()
    end
    
    StreamingLevel.OnLevelUnloaded:Add(self, Callback)
    coroutine.resume(coroutine.create(self.LatentPrevewLevelAction), self, false, Name)
    return
  end
  FinishUnload()
end

function EMLevelLoader:LatentPrevewLevelAction(IsLoad, LevelName, IsHide)
  if IsLoad then
    UGameplayStatics.LoadStreamLevel(self, LevelName, not IsHide, true)
  else
    UGameplayStatics.UnloadStreamLevel(self, LevelName, true)
  end
end

function EMLevelLoader:SetLevelVisible(LevelName)
  if self[LevelName] then
    self[LevelName]:SetShouldBeVisible(true)
  end
end

function EMLevelLoader:GetDungeonPreloadData(DungeonId)
  local Ret = FDungeonPreloadData()
  local InvalidDungeonId = {}
  if IsDedicatedServer(self) and true == InvalidDungeonId[DungeonId] then
    return Ret
  end
  if nil == EMDungeonPreloadData[DungeonId] then
    return Ret
  end
  local Data = EMDungeonPreloadData[DungeonId]
  Ret.OnlineCoefficient = Data.OnlineCoefficient
  for key, value in pairs(Data.MonsterSpawn) do
    Ret.MonsterSpawn:Add(key, value)
  end
  local EMGameState = UE4.URuntimeCommonFunctionLibrary.GetCurrentGameState(self)
  local Exist = false
  for _, DataName in pairs(EMDataNames) do
    if DataName == EMGameState.GameModeType then
      Exist = true
      break
    end
  end
  if Exist then
    local GameModeData = EMGameState.GameModeType and DataMgr[EMGameState.GameModeType] or nil
    local DungeonData = GameModeData and GameModeData[DungeonId] or nil
    if DungeonData then
      local DungeonTreasureMonsterId = DungeonData["Treasure" .. "MonsterId"]
      if DungeonTreasureMonsterId then
        Ret.FixedMonsterSpawn:Add(DungeonTreasureMonsterId, 1)
      end
      local DungeonButcherMonsterId = DungeonData["Butcher" .. "MonsterId"]
      if DungeonButcherMonsterId then
        Ret.FixedMonsterSpawn:Add(DungeonButcherMonsterId, 1)
      end
    end
  end
  if Data.FixedMonster then
    for key, value in pairs(Data.FixedMonster) do
      Ret.FixedMonsterSpawn:Add(key, value)
    end
  end
  return Ret
end

function EMLevelLoader:GetStoryRegionPreloadData(RegionId)
  local Ret = FDungeonPreloadData()
  local PlatformName = UE4.UUIFunctionLibrary.GetDevicePlatformName(self)
  if "IOS" == PlatformName then
    return Ret
  end
  local StorySubSystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(GWorld.GameInstance, UStorySubsystem:StaticClass())
  if nil == StorySubSystem then
    return Ret
  end
  if 1001 ~= RegionId then
    return Ret
  end
  local RegionName = "Prologue_optimization"
  local Tag = StorySubSystem:GetOptimizeTag(RegionName)
  local Data
  if Tag == EStoryOptimizeTag.None or Tag == EStoryOptimizeTag.On then
    Data = EMRegionPreloadData[RegionName]
  end
  if nil ~= Data then
    Ret.OnlineCoefficient = 1.0
    for key, value in pairs(Data.MonsterSpawn) do
      Ret.MonsterSpawn:Add(key, value)
    end
  end
  return Ret
end

function EMLevelLoader:GetRegionPreloadData(RegionId)
  local Ret = FDungeonPreloadData()
  local PlatformName = UE4.UUIFunctionLibrary.GetDevicePlatformName(self)
  if "IOS" == PlatformName then
    return Ret
  end
  local SceneIdToRegionName = {
    [1041] = "Dongguo"
  }
  local RegionName = SceneIdToRegionName[RegionId]
  if nil == RegionName or nil == EMRegionPreloadData[RegionName] then
    return Ret
  end
  local Data = EMRegionPreloadData[RegionName]
  Ret.OnlineCoefficient = 1.0
  for key, value in pairs(Data.MonsterSpawn) do
    Ret.MonsterSpawn:Add(key, value)
  end
  return Ret
end

function EMLevelLoader:GetAbyssPreloadData(AbyssId)
  local Ret = FDungeonPreloadData()
  if nil == EMAbyssPreloadData[AbyssId] then
    return Ret
  end
  local Data = EMAbyssPreloadData[AbyssId]
  Ret.OnlineCoefficient = 1.0
  for key, value in pairs(Data.MonsterSpawn) do
    Ret.MonsterSpawn:Add(key, value)
  end
  return Ret
end

return EMLevelLoader
