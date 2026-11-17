local TimeUtils = require("Utils.TimeUtils")
local MiscUtils = require("Utils.MiscUtils")
local GameFlowUtils = require("Utils.GameFlowUtils")
local LuaConst = require("EMLuaConst")
local Component = Class({
  "BluePrints.Common.TimerMgr"
})

function Component:InitGameStateInterface()
  if not IsAuthority(self) then
    return
  end
  self:RegisterGameModeEvent("OnEnter", self, self.OnEnter)
  self:RegisterGameModeEvent("OnCustomEvent", self, self.OnCustomEvent)
  self:RegisterGameModeEvent("OnPause", self, self.OnPause)
  self:RegisterGameModeEvent("OnBattle", self, self.OnBattle)
  self:RegisterGameModeEvent("OnExit", self, self.OnExit)
  self:RegisterGameModeEvent("OnDisconnect", self, self.OnDisconnect)
end

function Component:GameModeEvent_Lua(Func, ...)
  local FuncName = Func .. "_Lua"
  if nil ~= self[FuncName] then
    DebugPrint("GameStateInterface 收到Custom事件广播进行转发：", Func)
    self[FuncName](self, ...)
  end
end

function Component:InitTimeCheckMgr()
  if IsStandAlone(self) or IsClient(self) then
    self:AddTimer(60, function()
      TimeUtils.RequestSetNowTime()
    end, true, 30, "ClientTimeReset", true)
  end
end

function Component:OnEnter(Eid)
  self:MulticastOnEnter(Eid)
end

function Component:OnExit(EidArr)
  self:MulticastOnExit(EidArr)
end

function Component:OnDisconnect(AvatarEidStr)
  self:MulticastOnDisconnect(AvatarEidStr)
end

function Component:OnCustomEvent(EventName, Channel)
  if Channel == Const.GameModeEventServerClient then
    self:MulticastOnCustomeEvent(EventName)
  end
end

function Component:OnInit()
  self:MulticastGameModeEvent("OnInit")
end

function Component:OnEnd(Result)
  self:MulticastOnEnd(Result)
end

function Component:OnBattle()
  self:MulticastGameModeEvent("OnBattle")
end

function Component:OnPause()
  self:MulticastGameModeEvent("OnPause")
end

function Component:OnAlert()
  self:MulticastGameModeEvent("OnAlert")
end

function Component:OnEnterCommonAlert()
  self:MulticastGameModeEvent("OnEnterCommonAlert")
end

function Component:OnExitCommonAlert()
  self:MulticastGameModeEvent("OnExitCommonAlert")
end

function Component:OnRep_DungeonEvent_Lua()
  if not self.IsCanFreshDungeonEvent then
    DebugPrint("GameStateInterface  OnRep_DungeonEvent_Lua IsCanFreshDungeonEvent==false")
    return
  end
  if GWorld.GameInstance:IsInTempScene() then
    DebugPrint("GameStateInterface  OnRep_DungeonEvent_Lua 因为在结算界面而阻断")
    return
  end
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if not Player then
    DebugPrint("GameStateInterface  OnRep_DungeonEvent_Lua Player==nil")
    return
  end
  if not self.LastDungeonEvent then
    self.LastDungeonEvent = {}
  end
  local DungeonEventNum = self.DungeonEvent:Num()
  DebugPrint("GameStateInterface  OnRep_DungeonEvent_Lua 收到事件广播, 上一次事件数量：" .. #self.LastDungeonEvent .. "    当前事件数量：" .. DungeonEventNum)
  self:PrintAllDungeonEvents()
  self:TriggerUpdateDungeonEvent()
  self.LastDungeonEvent = {}
  for i = 1, self.DungeonEvent:Num() do
    local Event = self.DungeonEvent:GetValueByIdx(i - 1)
    if "" ~= Event then
      self.LastDungeonEvent[i] = self.DungeonEvent:GetValueByIdx(i - 1)
    else
      break
    end
  end
end

function Component:PrintAllDungeonEvents()
  local EventString = ""
  for _, Event in pairs(self.LastDungeonEvent or {}) do
    EventString = EventString .. Event .. ", "
  end
  DebugPrint("GameStateInterface  OnRep_DungeonEvent_Lua 打印上一次事件内容   " .. EventString)
  EventString = ""
  for i = 1, self.DungeonEvent:Num() do
    local Event = self.DungeonEvent:GetValueByIdx(i - 1)
    EventString = EventString .. Event .. ", "
  end
  DebugPrint("GameStateInterface  OnRep_DungeonEvent_Lua 打印当前DungeonEvent内容   " .. EventString)
end

function Component:TriggerUpdateDungeonEvent()
  local DungeonEventNum = self.DungeonEvent:Num()
  local IgnoreIdx = 0
  local IgnoreIdxCanChange = true
  local RemoveEvents = {}
  local AddEvents = {}
  DebugPrint("GameStateInterface @@@@@@  此次OnRep收到TriggerUpdateDungeonEvent", IgnoreIdx, self.DungeonEvent:Num())
  if #self.LastDungeonEvent == DungeonEventNum and 0 ~= #self.LastDungeonEvent then
    local HasNewEvent = false
    for i = 1, self.DungeonEvent:Num() do
      local Event = self.DungeonEvent:GetValueByIdx(i - 1)
      if "" ~= Event and not CommonUtils.HasValue(self.LastDungeonEvent, Event) then
        HasNewEvent = true
        break
      end
    end
    if not HasNewEvent then
      local LastEvent = self.DungeonEvent:GetValueByIdx(DungeonEventNum - 1)
      self:TriggerAddDungeonEvent(LastEvent)
      return
    end
  end
  for i, Event in pairs(self.LastDungeonEvent or {}) do
    if DungeonEventNum >= i and self.DungeonEvent:GetValueByIdx(i - 1) == Event and IgnoreIdxCanChange then
      IgnoreIdx = i
    else
      IgnoreIdxCanChange = false
      table.insert(RemoveEvents, Event)
    end
  end
  for i = 1, self.DungeonEvent:Num() do
    local Event = self.DungeonEvent:GetValueByIdx(i - 1)
    if "" ~= Event and i > IgnoreIdx then
      table.insert(AddEvents, Event)
    end
  end
  for i, RemoveEvent in pairs(RemoveEvents) do
    if not CommonUtils.HasValue(AddEvents, RemoveEvent) then
      self:TriggerRemoveDungeonEvent(RemoveEvent)
    else
      CommonUtils.RemoveValue(AddEvents, RemoveEvent)
    end
  end
  for i, AddEvent in pairs(AddEvents) do
    self:TriggerAddDungeonEvent(AddEvent)
  end
end

function Component:TriggerAddDungeonEvent(Event)
  if "" == Event then
    DebugPrint("GameStateInterface  TriggerAddDungeonEvent 出现空事件")
    return
  end
  local FuncName = Event .. "_Lua"
  DebugPrint("GameStateInterface  OnRep_DungeonEvent_Lua 收到增量事件：", Event)
  if nil ~= self[FuncName] then
    DebugPrint("GameStateInterface  OnRep_DungeonEvent_Lua 执行增量事件：", FuncName)
    try({
      exec = function()
        self[FuncName](self)
      end,
      catch = function(err)
        DebugPrint(ErrorTag, "AddDungeonEvent Error! EventName: " .. Event .. " traceback: ")
        Traceback(ErrorTag, err, false)
      end
    })
  else
    DebugPrint("GameStateInterface  OnRep_DungeonEvent_Lua 未找到对应的事件：", FuncName)
  end
end

function Component:TriggerRemoveDungeonEvent(Event)
  if "" == Event then
    DebugPrint("GameStateInterface  TriggerRemoveDungeonEvent 出现空事件")
    return
  end
  local FuncName = "Remove" .. Event .. "_Lua"
  DebugPrint("GameStateInterface  OnRep_DungeonEvent_Lua 收到Remove事件：", Event)
  if nil ~= self[FuncName] then
    DebugPrint("GameStateInterface  OnRep_DungeonEvent_Lua 执行Remove事件：", FuncName)
    try({
      exec = function()
        self[FuncName](self)
      end,
      catch = function(err)
        DebugPrint(ErrorTag, "RemoveDungeonEvent Error! EventName: " .. Event .. " traceback: ")
        Traceback(ErrorTag, err, false)
      end
    })
  else
    DebugPrint("GameStateInterface  OnRep_DungeonEvent_Lua 未找到对应的事件：", FuncName)
  end
end

function Component:OnRep_GameModeReady()
  DebugPrint("GameStateInterface  Client 收到OnRep_GameModeReady")
  if self.bGameModeReady then
    self:TryEndLoading("GameModeReady")
  end
end

function Component:OnInit_Lua()
  DebugPrint("GameStateInterface  Client 收到事件OnInit_Lua")
  self:LoadDungeonUI()
  self:InitFbdRule()
  self:TriggerClientEvent("OnClientInit")
  self:CheckPreloadRecordData_Lua()
  if self.GameModeType == "SoloRaid" then
    self.SoloRaidHistoryMaxScore = 0
    self.SoloRaidHistoryMaxFloor = 0
    self.SoloRaidHistoryMaxFloorPassTime = 0
    self.SoloRaidHistoryMaxUnlockFloor = 0
    local Avatar = GWorld:GetAvatar()
    if Avatar and Avatar.RaidSeasons and Avatar.CurrentRaidSeasonId and Avatar.RaidSeasons[Avatar.CurrentRaidSeasonId] then
      local SeasonData = Avatar.RaidSeasons[Avatar.CurrentRaidSeasonId]
      self.SoloRaidHistoryMaxScore = SeasonData:GetMaxRaidScore()
      if SeasonData:IsPreRaidTime() then
        self.SoloRaidHistoryMaxFloor = SeasonData.PreRaidFloor
        self.SoloRaidHistoryMaxFloorPassTime = SeasonData.PreRaidFloorPassTime
        self.SoloRaidHistoryMaxUnlockFloor = SeasonData.PreRaidUnlockFloor
      else
        self.SoloRaidHistoryMaxFloor = SeasonData.RaidFloor
        self.SoloRaidHistoryMaxFloorPassTime = SeasonData.RaidFloorPassTime
        self.SoloRaidHistoryMaxUnlockFloor = SeasonData.RaidUnlockFloor
      end
    end
  end
  if self.GameModeType == "Rift" then
    self.RiftHistoryUnlockFloor = -1
    self.RiftHistoryPassedFloor = -1
    self.RiftHistoryRankPassedFloor = -1
    local Avatar = GWorld:GetAvatar()
    local DNASeason = Avatar and Avatar.DNASeason
    local Dungeon = DNASeason and DNASeason.Dungeon
    if Dungeon then
      self.RiftHistoryUnlockFloor = Dungeon:GetRiftUnlockFloor()
      self.RiftHistoryPassedFloor = Dungeon.RiftPassedFloor or 0
      self.RiftHistoryRankPassedFloor = Dungeon.RiftRankPassedFloor or 0
    end
  end
end

function Component:RemoveOnInit_Lua()
  DebugPrint("GameStateInterface  Client 收到事件RemoveOnInit_Lua")
  self:ResetFbdRule()
end

function Component:OnBattle_Lua()
end

function Component:OnExit_Lua(Avatars)
end

function Component:OnDisconnect_Lua(AvatarEidStr)
end

function Component:OnCustomeEvent_Lua(EventName)
  local FunName = "On" .. EventName .. "_Lua"
  DebugPrint("GameStateInterface 收到事件OnCustomeEvent_Lua：", EventName)
  if nil ~= self[FunName] then
    self[FunName](self)
  end
end

function Component:OnDungeonVoteBegin_Lua()
  EventManager:FireEvent(EventID.OnDungeonVoteBegin, self.VoteValues)
  UIManager(self):LoadUINew("Vote")
end

function Component:OnDungeonOneEnter_Lua(Eid)
  DebugPrint("gmy@Component:OnDungeonOneEnter_Lua", Eid)
  local PlayerArray = self.PlayerArray
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  for _, PlayerState in pairs(PlayerArray) do
    if PlayerState.Eid == Eid then
      local MainPlayer = GWorld:GetMainPlayer()
      if MainPlayer and MainPlayer.Eid ~= Eid then
        self:DungeonOtherPlayerChange(PlayerState, true)
        return
      end
    end
  end
end

function Component:IsTeammate(PlayerState)
  return TeamController:GetModel():IsTeammateByAvatarEid(PlayerState.AvatarEidStr)
end

function Component:DungeonOtherPlayerChange(PlayerState, bIsIn)
  if IsClient(self) and not self:IsTeammate(PlayerState) then
    local UIObj = UIManager(self):GetUIObj("TeamToast")
    if UIObj then
      UIManager(self):UnLoadUINew("TeamToast")
    end
    UIManager(self):LoadUINew("TeamToast", PlayerState, bIsIn)
  end
end

function Component:RemoveOnDungeonVoteBegin_Lua(Time, NowTimestamp)
end

function Component:RescueCountDownUI_Lua()
  DebugPrint("RescueUI: ShowCountDown")
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if nil ~= UIManager then
    local CaptureFloat = UIManager:GetUIObj("DungeonCaptureFloat")
    if nil == CaptureFloat then
      CaptureFloat = UIManager:LoadUINew("DungeonCaptureFloat", self.RescueCountDownTime, DataMgr.GlobalConstant.RescueCountdownPoint.ConstantValue)
    end
    CaptureFloat:InitCaptureTimeUIOnShowDownTime()
  end
end

function Component:RemoveRescueCountDownUI_Lua()
  DebugPrint("RescueUI: CloseCountDown")
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if nil ~= UIManager then
    local CaptureFloat = UIManager:GetUIObj("DungeonCaptureFloat")
    if CaptureFloat then
      CaptureFloat:Close()
    end
  end
end

function Component:OnRep_RescueCountDownTime()
  DebugPrint("RescueUI: OnRep_RescueCountDownTime CurTime:", self.RescueCountDownTime)
  EventManager:FireEvent(EventID.OnRepRescueCountDownTime)
  if self.RescueCountDownTime <= 15 then
    local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
    local UIManager = GameInstance:GetGameUIManager()
    local Names = UIManager:GetAllUINameByBPClass(UE4.UClass.Load(UIConst.DUNGEONINDICATOR.GuidePointMechLevel2))
    for _, v in pairs(Names) do
      local HostageDoorGuide = UIManager:GetUIObj(v)
      if HostageDoorGuide and not HostageDoorGuide:IsAnimationPlaying(HostageDoorGuide.Loop) then
        HostageDoorGuide:PlayAnimation(HostageDoorGuide.Loop, 0, 0)
      end
      return
    end
  end
end

function Component:OnRep_bHostageInvincible()
  DebugPrint("OnRep_bHostageInvincible", self.bHostageInvincible)
  EventManager:FireEvent(EventID.NotifyClientChangeHostageInvincible, self.bHostageInvincible)
end

function Component:HostageDyingCountDown_Lua()
  DebugPrint("RescueUI: HostageDyingCountDown")
  EventManager:FireEvent(EventID.TriggerHostageGuideLoop, true)
  local RescueTimeFloat = UIManager(self):GetUIObj("DungeonRescueTimeFloat")
  if nil == RescueTimeFloat then
    RescueTimeFloat = UIManager(self):LoadUINew("DungeonRescueTimeFloat")
  end
  RescueTimeFloat:InitRescueTimeFloatOnHostageDead()
  local MaxDyingDuration = 20
  local RespawnRuleName = DataMgr.Dungeon[self.DungeonId] and DataMgr.Dungeon[self.DungeonId].RespawnRule or "CommonSolo"
  local RespawnRuleData = DataMgr.RespawnRule[RespawnRuleName]
  if RespawnRuleData and RespawnRuleData.DyingDuration then
    MaxDyingDuration = RespawnRuleData.DyingDuration
  end
  local CaptureFloat = UIManager(self):GetUIObj("DungeonCaptureFloat")
  if nil == CaptureFloat then
    CaptureFloat = UIManager(self):LoadUINew("DungeonCaptureFloat", MaxDyingDuration, MaxDyingDuration)
  end
  CaptureFloat:InitCaptureTimeUIOnHostageDead(self:GetHostagePhantomState(), MaxDyingDuration)
end

function Component:GetHostagePhantomState()
  for _, PhantomState in pairs(self.PhantomArray) do
    if IsValid(PhantomState) and PhantomState.bIsHostage then
      return PhantomState
    end
  end
end

function Component:RemoveHostageDyingCountDown_Lua()
  DebugPrint("RescueUI: RemoveHostageDyingCountDown")
  EventManager:FireEvent(EventID.TriggerHostageGuideLoop, false)
  local RescueTimeFloat = UIManager(self):GetUIObj("DungeonRescueTimeFloat")
  if nil ~= RescueTimeFloat then
    RescueTimeFloat:Close()
  end
  local CaptureFloat = UIManager(self):GetUIObj("DungeonCaptureFloat")
  if nil ~= CaptureFloat then
    CaptureFloat:Close()
  end
end

function Component:OnRepDungeonExitInfo(Info, bIsWaiting)
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if not UIManager then
    return
  end
  local CountDownUI = UIManager:GetUIObj("DungeonCaptureFloat")
  local Text
  if bIsWaiting then
    Text = GText("UI_Evacuated") .. tostring(Info.WaitingPlayerNum) .. "/" .. tostring(Info.TotalPlayerNum)
  else
    Text = string.format(GText("UI_Evacuating"), Info.WaitingPlayerNum)
  end
  if Info.bShowExitCountdownToast then
    local RemaingTime = self.ExitCountDown - math.max(math.floor(self.ReplicatedTimeSeconds - Info.StartExitCountdownTime), 0)
    DebugPrint("Show Exit Countdown Toast RemaingTime = " .. RemaingTime, self.ReplicatedTimeSeconds, Info.StartExitCountdownTime)
    if RemaingTime <= 0 then
      return
    end
    if CountDownUI then
      CountDownUI:Reset(RemaingTime, -1, self.ReplicatedTimeSeconds)
      CountDownUI:UIStateChange_OnTarget()
    else
      CountDownUI = UIManager:LoadUINew("DungeonCaptureFloat", RemaingTime, -1)
      CountDownUI:UIStateChange_OnTarget()
    end
    if CountDownUI then
      CountDownUI:SetTitle(Text)
    end
  elseif CountDownUI then
    CountDownUI:UIStateChange_AfterTarget()
  end
end

function Component:OnRep_ExitInfo()
  local ExitMechanismArray = self.MechanismMap:FindRef("ExitTrigger")
  local ExitMechanism
  if ExitMechanismArray and ExitMechanismArray.Array then
    ExitMechanism = ExitMechanismArray.Array:ToTable()[1]
  end
  local bIsWaiting = ExitMechanism and ExitMechanism:IsPlayerWaiting(UE4.UGameplayStatics.GetPlayerController(self, 0).Character)
  if not bIsWaiting then
    local PlayerCharacter = UE4.UGameplayStatics.GetPlayerController(self, 0).Character
    local PCs = self:GetAllPlayerCharacters()
    local MinDist = math.huge
    local PlayerCharacterDist = math.huge
    for _, Actor in pairs(PCs or {}) do
      if PlayerCharacter == Actor:Cast(UE4.APlayerCharacter) then
        PlayerCharacterDist = self:GetDistanceToPlayerComponent(PlayerCharacter) or math.huge
        MinDist = math.min(PlayerCharacterDist, MinDist)
      else
        local Dist = self:GetDistanceToPlayerComponent(Actor) or math.huge
        MinDist = math.min(Dist, MinDist)
      end
    end
    if PlayerCharacterDist ~= math.huge and PlayerCharacterDist == MinDist then
      bIsWaiting = true
    end
  end
  DebugPrint("GameState:OnRep_ExitInfo", ExitMechanism, bIsWaiting)
  PrintTable(self.ExitInfo)
  if self.GameModeType == "Party" then
    EventManager:FireEvent(EventID.OnPlayerEnterToExit, self.ExitInfo, bIsWaiting)
  else
    self:OnRepDungeonExitInfo(self.ExitInfo, bIsWaiting)
  end
end

function Component:GetDistanceToPlayerComponent(PlayerCharacter)
  local World = self.GetWorld and self:GetWorld() or UE4.UGameplayStatics.GetWorld(self)
  if not World then
    return nil
  end
  local BPClass = UE4.UClass.Load("/Game/BluePrints/Common/Triggers/BP_ExitTriggerBoxMechanism.BP_ExitTriggerBoxMechanism_C")
  DebugPrint("BPClass: ", BPClass)
  local Actors = UE4.UGameplayStatics.GetAllActorsOfClass(World, UE4.BP_ExitTriggerBoxMechanism_C)
  local BP_ExitTriggerBoxMechanism
  if Actors and Actors:Length() > 0 then
    BP_ExitTriggerBoxMechanism = Actors:GetRef(1)
  end
  local ExitTriggerBoxLocation
  if nil == BP_ExitTriggerBoxMechanism then
    ExitTriggerBoxLocation = self.ExitTriggerBoxLocation
  else
    ExitTriggerBoxLocation = BP_ExitTriggerBoxMechanism.CollisionComponent and BP_ExitTriggerBoxMechanism.CollisionComponent:K2_GetComponentLocation()
    if ExitTriggerBoxLocation ~= Const.ZeroVector then
      self:SetExitTriggerBoxLocation_MD(ExitTriggerBoxLocation)
    end
  end
  if nil == ExitTriggerBoxLocation or ExitTriggerBoxLocation == Const.ZeroVector then
    return
  end
  if not PlayerCharacter or not PlayerCharacter.CapsuleComponent then
    return nil
  end
  local PlayerCharacterLocation = PlayerCharacter.CapsuleComponent:K2_GetComponentLocation()
  local Delta = ExitTriggerBoxLocation - PlayerCharacterLocation
  return Delta:Size()
end

function Component:GetAllPlayerCharacters()
  local World = self.GetWorld and self:GetWorld() or UE4.UGameplayStatics.GetWorld(self)
  if not World then
    return {}
  end
  local PCs = {}
  local Actors = UE4.UGameplayStatics.GetAllActorsOfClass(World, UE4.APlayerCharacter)
  if Actors then
    for i = 1, Actors:Length() do
      local Actor = Actors:GetRef(i)
      if Actor then
        table.insert(PCs, Actor)
      end
    end
  end
  return PCs
end

function Component:SurvivalValueFinished_Lua()
  DebugPrint("SurvivalUI: SurvivalValueFinished")
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  local DungenonSurviveFloat = UIManager:GetUIObj("DungenonSurviveFloat")
  if nil ~= DungenonSurviveFloat then
    DungenonSurviveFloat:OnEnd()
  end
end

function Component:CaptureMonsterRecovery_Lua()
  DebugPrint("CaptureComponent: ShowCaptureMonsterRecovery_Lua")
  EventManager:FireEvent(EventID.ShowDungeonUI)
end

function Component:RemoveCaptureMonsterRecovery_Lua()
  DebugPrint("CaptureComponent: CloseCaptureMonsterRecovery_Lua")
  EventManager:FireEvent(EventID.CloseDungeonUI)
  local SceneMgrComponent = GWorld.GameInstance:GetSceneManager()
  if IsValid(SceneMgrComponent) and not IsDedicatedServer(self) then
    local CaptureMonsterEid = SceneMgrComponent.CaptureMonsterEid
    local CaptureMonster = Battle(self):GetEntity(CaptureMonsterEid)
    if IsValid(CaptureMonster) then
      CaptureMonster:SetMonWaitForCaught(false)
      CaptureMonster:SetCharacterTag("Idle")
    end
    SceneMgrComponent:RecoverGuideIcon()
  end
end

function Component:Chapter01_Trafficway_Hunt3_Lua()
  local Info = self.ClientTimerStruct:GetTimerInfo("Chapter01_Trafficway_Hunt3")
  DebugPrint("RegionDefenceUI: Chapter01_Trafficway_Hunt3", Info.Time, Info.TimeSeconds, GWorld:IsStandAlone())
  EventManager:FireEvent(EventID.DefenseTimerAdded, Info.Key, Info.Time, Info.TimeSeconds)
  EventManager:FireEvent(EventID.ShowDungeonUI)
end

function Component:RemoveChapter01_Trafficway_Hunt3_Lua()
  local Info = self.ClientTimerStruct:GetTimerInfo("Chapter01_Trafficway_Hunt3")
  DebugPrint("RemoveRegionDefenceUI: Chapter01_Trafficway_Hunt3", Info.Time, Info.TimeSeconds, GWorld:IsStandAlone())
  EventManager:FireEvent(EventID.CloseDungeonUI)
end

function Component:DefenceCountDown_Lua()
  local Info = self.ClientTimerStruct:GetTimerInfo("DefenceCountDown")
  DebugPrint("GameStateInterface 收到 DefenceCountDown_Lua", self:GetLocalRole())
  EventManager:FireEvent(EventID.DefenseTimerAdded, Info.Key, Info.Time, Info.TimeSeconds)
  EventManager:FireEvent(EventID.ShowDungeonUI)
end

function Component:RemoveDefenceCountDown_Lua()
  DebugPrint("GameStateInterface 收到 RemoveDefenceCountDown_Lua", self:GetLocalRole())
end

function Component:OnWaveStart_Lua()
  EventManager:FireEvent(EventID.OnWaveStart)
end

function Component:OnWaveEnd_Lua()
  EventManager:FireEvent(EventID.OnWaveEnd)
end

function Component:OnSurvivalProFinishTutorial_Lua()
  EventManager:FireEvent(EventID.SurvivalProFinishTutorial)
end

function Component:OnSurvivalProSurpossedLeave_Lua()
  EventManager:FireEvent(EventID.SurvivalProSurpossedLeave)
end

function Component:OnSurvivalProBeginTutorial_Lua()
  EventManager:FireEvent(EventID.SurvivalProBeginTutorial)
end

function Component:OnSabotageOptionalMissionSucceed_Lua()
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if nil == UIManager then
    return
  end
end

function Component:InitFbdRule()
  DebugPrint("InitFbdRule", self.DungeonId)
  local DungeonData = DataMgr.Dungeon[self.DungeonId]
  if not DungeonData then
    return
  end
  local FbdRule = DungeonData.FbdRule
  if not FbdRule then
    return
  end
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GWorld.GameInstance, 0)
  if FbdRule.NoBattleWheel and 0 ~= FbdRule.NoBattleWheel and Player then
    Player:DisableBattleWheel()
  end
  if Player then
    if FbdRule.NoSkill and 0 ~= FbdRule.NoSkill then
      Player:ForbidAllSkills(true)
    end
    if FbdRule.NoMelee and 0 ~= FbdRule.NoMelee then
      Player:ForbidMeleeSkills(true)
    end
    if FbdRule.NoRanged and 0 ~= FbdRule.NoRanged then
      Player:ForbidRangedSkills(true)
    end
  end
end

function Component:ResetFbdRule()
  DebugPrint("ResetFbdRule", self.DungeonId)
  local DungeonData = DataMgr.Dungeon[self.DungeonId]
  if not DungeonData then
    return
  end
  local FbdRule = DungeonData.FbdRule
  if not FbdRule then
    return
  end
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GWorld.GameInstance, 0)
  if FbdRule.NoBattleWheel and 0 ~= FbdRule.NoBattleWheel and Player then
    Player:EnableBattleWheel()
  end
  if Player then
    if FbdRule.NoSkill and 0 ~= FbdRule.NoSkill then
      Player:ForbidAllSkills(false)
    end
    if FbdRule.NoMelee and 0 ~= FbdRule.NoMelee then
      Player:ForbidMeleeSkills(false)
    end
    if FbdRule.NoRanged and 0 ~= FbdRule.NoRanged then
      Player:ForbidRangedSkills(false)
    end
  end
end

function Component:LoadDungeonUI(DungeonType)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local GameModeType = self.GameModeType
  if DungeonType then
    GameModeType = string.sub(DungeonType, 7)
  else
    if "Region" == GameModeType then
      return
    end
    local NeedManualAddGuideBook = true
    if self.DungeonId and Avatar:CheckIsFirstEnterDungeonType(self.DungeonId) and not self.bShown then
      self.bShown = true
      local ShowGuideUISuccess = self:TryShowDungeonFirstGuide(self.GameModeType)
      NeedManualAddGuideBook = not ShowGuideUISuccess
    end
    if NeedManualAddGuideBook and DataMgr.DungeonTypeToId[GameModeType] then
      local DungeonGuideId = DataMgr.DungeonTypeToId[GameModeType].GuideId
      if DungeonGuideId then
        local RelateData = DataMgr.GuideBookConditionTwo.CompleteUIGuideId[DungeonGuideId]
        if RelateData then
          for _, data in pairs(RelateData) do
            if data.GuideNoteId and not Avatar.GuideBook[data.GuideNoteId] then
              DebugPrint("Not UnLock Last Time", DungeonGuideId)
              Avatar:GuideBookFinishSomething("CompleteUIGuideId", DungeonGuideId)
              break
            end
          end
        end
      end
    end
  end
  local DungeonUIName = CommonConst.DungeonUINameMap[GameModeType]
  if "Disable" == DungeonUIName then
    return
  end
  if "WidgetUI" == DungeonUIName then
    self:LoadDungeonUIEMWdiget(GameModeType)
  else
    self:LoadDungeonUIState(GameModeType, DungeonUIName)
  end
end

function Component:LoadDungeonUIState(GameModeType, DungeonUIName)
  local ParamUINameTable = self:GetToLoadDungeonUINames()
  if ParamUINameTable then
    for _, UIName in pairs(ParamUINameTable) do
      self:RealLoadDungeonUI(UIName)
    end
  elseif DungeonUIName then
    self:RealLoadDungeonUI(DungeonUIName)
  else
    ScreenPrint("LoadDungeonUI加载对应副本UI失败，没有填写默认值！GameModeType " .. GameModeType)
  end
end

function Component:RealLoadDungeonUI(DungeonUIName)
  if "DungeonHijackFloat" == DungeonUIName then
    return
  end
  if "DungeonCaptureFloat" == DungeonUIName then
    if not UIManager(self):GetUIObj("DungeonCaptureFloat") then
      UIManager(self):LoadUINew("DungeonCaptureFloat", 30, DataMgr.GlobalConstant.CaptureCountdownPoint.ConstantValue, true)
    end
    return
  end
  if not UIManager(self):GetUIObj(DungeonUIName) then
    UIManager(self):LoadUINew(DungeonUIName)
  end
end

function Component:UnloadDungeonUI(DungeonType)
  local GameModeType = self.GameModeType
  if DungeonType then
    GameModeType = string.sub(DungeonType, 7)
  elseif "Region" == GameModeType then
    return
  end
  local DungeonUIName = CommonConst.DungeonUINameMap[GameModeType]
  local ParamUINameTable = self:GetToLoadDungeonUINames()
  if ParamUINameTable then
    for _, UIName in pairs(ParamUINameTable) do
      self:RealCloseDungeonUI(UIName)
    end
  elseif DungeonUIName then
    self:RealCloseDungeonUI(DungeonUIName)
  else
    ScreenPrint("CloseDungeonUI卸载对应副本UI失败！GameModeType " .. GameModeType)
  end
end

function Component:RealCloseDungeonUI(DungeonUIName)
  local DungeonUI = UIManager(self):GetUIObj(DungeonUIName)
  if DungeonUI and DungeonUI.CloseDungeonUI then
    DungeonUI:CloseDungeonUI()
  end
end

function Component:GetToLoadDungeonUINames()
  if not self:IsInRegion() then
    return
  end
  local UIParamID = self.CurDungeonUIParamID
  if not UIParamID then
    return
  end
  local UIParamData = DataMgr.DungeonUIParams[UIParamID]
  if not UIParamData then
    return
  end
  return UIParamData.UIName
end

function Component:LoadDungeonUIEMWdiget(GameModeType)
  local WidgetUIName = CommonConst.DungeonEMWidgetUINameMap[GameModeType]
  if not WidgetUIName then
    ScreenPrint("LoadDungoenUI加载对应副本WidgetUI失败，没有填写默认值！GameModeType " .. GameModeType)
    return
  end
  if type(WidgetUIName) == "table" then
    for _, UIName in pairs(WidgetUIName) do
      self:RealLoadDungeonUIEMWdiget(UIName)
    end
  else
    self:RealLoadDungeonUIEMWdiget(WidgetUIName)
  end
end

function Component:RealLoadDungeonUIEMWdiget(WidgetUIName)
  if "SoloRaidScore" == WidgetUIName then
    local GuildWarUtils = require("BluePrints.UI.WBP.Activity.Widget.GuildWar.GuildWarUtils")
    if GuildWarUtils and GuildWarUtils.IsFloorMode() then
      return
    end
  end
  local EMDungeonWidget = UIManager(self):_CreateWidgetNew(WidgetUIName)
  if not EMDungeonWidget then
    ScreenPrint("LoadDungoenUI加载对应副本WidgetUI失败，创建Widget失败！WidgetUIName " .. WidgetUIName)
    return
  end
  EMDungeonWidget:InitDungeonWidget()
end

function Component:OnRep_DungeonUIInfo()
  DebugPrint("GameState:OnRep_DungeonUIInfo 客户端收到DungeonUIInfo数据", self.DungeonUIInfo.TexturePath, self.DungeonUIInfo.TextTitle, self.DungeonUIInfo.TextMap)
  self.HasDungeonUIInfoData = true
  self:RealShowDungeonTask()
end

function Component:ShowDungeonTask_Lua()
  DebugPrint("GameState:ShowDungeonTask_Lua 客户端收到DungeonUIInfo事件 之前的self.HasDungeonUIInfoEvent", self.HasDungeonUIInfoEvent)
  if self.HasDungeonUIInfoEvent then
    return
  end
  self.HasDungeonUIInfoEvent = true
  self:RealShowDungeonTask()
end

function Component:RealShowDungeonTask()
  DebugPrint("GameState:RealShowDungeonTask 客户端是否收到数据", self.HasDungeonUIInfoData, "客户端是否收到事件", self.HasDungeonUIInfoEvent)
  if not self.HasDungeonUIInfoData or not self.HasDungeonUIInfoEvent then
    return
  end
  self.HasDungeonUIInfoData = false
  DebugPrint("GameState:RealShowDungeonTask 客户端更新任务栏")
  
  local function WrapFuncEventFire()
    local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
    local UIManager = GameInstance:GetGameUIManager()
    if not UIManager then
      return
    end
    local BattleMainUI = UIManager:GetUIObj("BattleMain")
    if not BattleMainUI then
      return
    end
    local RealTexturePath = UIConst.DungeonTaskPath[self.DungeonUIInfo.TexturePath] or ""
    BattleMainUI.Pos_TaskBar:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    BattleMainUI.Pos_TaskBar:GetChildAt(0):SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    BattleMainUI.Pos_TaskBar:GetChildAt(0):SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    BattleMainUI.Pos_TaskBar:GetChildAt(0):OnLoaded()
    EventManager:FireEvent(EventID.OnReceiveTask, RealTexturePath, self.DungeonUIInfo.TextTitle, self.DungeonUIInfo.TextMap, self.DungeonUIInfo.TextWave)
  end
  
  WrapFuncEventFire()
end

function Component:ShowRescuePanel_Lua()
  if self.GameModeType == "Rescue" then
    self:TryToShowRescuePanel()
  end
end

function Component:UpdateSurvivalProBuffInfo_Lua()
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if not UIManager then
    return
  end
  local SurvivalProUI = UIManager:GetUIObj("DungenonSurviveFloat")
  if SurvivalProUI then
    SurvivalProUI:ShowBuffInfo(self.SurvivalProBuffInfo.PathIconList, self.SurvivalProBuffInfo.TextMapList, self.SurvivalProBuffInfo.Duration)
  end
end

function Component:TryToShowRescuePanel()
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if nil == UIManager then
    return
  end
  local RescuePanel = UIManager:GetUIObj("DungeonRescueFloat")
  if RescuePanel then
    RescuePanel:UIStateChange_OnTarget()
  else
    UIManager:LoadUI(UIConst.DUNGEONDEFENCEFLOAT, "DungeonRescueFloat", UIConst.ZORDER_FOR_DESKTOP_TEMP, true)
  end
end

function Component:TryShowDungeonFirstGuide(GameModeType)
  if not GWorld:IsStandAlone() then
    return false
  end
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  if not GameMode then
    return false
  end
  if not GameMode:GetLevelLoader() then
    return false
  end
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if nil == UIManager then
    return false
  end
  if DataMgr.DungeonTypeToId[GameModeType] then
    GameFlowUtils:AddFlow("GuideMain", {
      GWorld.GameInstance,
      function(_, Flow)
        local UIStateAsyncActionBase = UE4.UUIStateAsyncActionBase.ShowGuideUI(self, DataMgr.DungeonTypeToId[GameModeType].GuideId)
        UIStateAsyncActionBase.OnGuideEnd:Add(self, function()
          GameFlowUtils:RemoveFlow(Flow)
        end)
      end
    })
  end
  return true
end

function Component:ShowDungeonToast_Lua(TextMapIndex, Duration, ToastType, ToastColor)
  DebugPrint("ShowDungeonToast_Lua TextMapIndex", TextMapIndex, "Duration", Duration, "ToastType", ToastType)
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if nil == UIManager then
    return
  end
  if ToastType == EToastType.Common then
    if ToastColor and 0 ~= ToastColor then
      local ExtraColor = {Color = ToastColor}
      UIManager:ShowUITip(UIConst.Tip_CommonTop, GText(TextMapIndex), Duration, nil, ExtraColor)
    else
      UIManager:ShowUITip(UIConst.Tip_CommonTop, GText(TextMapIndex), Duration)
    end
  end
  if ToastType == EToastType.Warning then
    UIManager:ShowUITip(UIConst.Tip_CommonWarning, GText(TextMapIndex), Duration, nil, TextMapIndex)
  end
  if ToastType == EToastType.SpecialQuestStart then
    UIManager:LoadUINew("ExploreToastTips", TextMapIndex)
  end
  if ToastType == EToastType.Success then
    UIManager:LoadUINew("ExploreToastSuccess", TextMapIndex)
  end
  if ToastType == EToastType.Failed then
    UIManager:LoadUINew("ExploreToastFail", TextMapIndex)
  end
  if ToastType == EToastType.Treasure then
    if UIManager:GetUIObj("TreasureToast") then
      UIManager:UnLoadUINew("TreasureToast")
    end
    UIManager:LoadUINew("TreasureToast", GText(TextMapIndex), Duration)
  end
  if ToastType == EToastType.SabotageAlarm then
    local ToastUI = UIManager:LoadUINew("DestoryAlarm")
    if ToastUI then
      ToastUI:InitializeData(Duration, true)
    end
  end
  if ToastType == EToastType.CombineWarning then
    UIManager:ShowUITip(UIConst.Tip_CombineWarning, GText(TextMapIndex), Duration)
  end
  if ToastType == EToastType.Story then
    UIManager:ShowUITip(UIConst.Tip_StoryToast, TextMapIndex, Duration)
  end
end

function Component:UnShowDungeonToast_Lua(Key, ToastType)
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if nil == UIManager then
    return
  end
  if ToastType == EToastType.Warning then
    UIManager:HideWarningUITip(Key)
  end
end

function Component:ShowCountDownUI_Lua(TextMap, CountDownTime, EnterWarningTime)
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if nil == UIManager then
    return
  end
  local CountDownUI = UIManager:LoadUINew("DungeonCaptureFloat", CountDownTime, EnterWarningTime)
  if CountDownUI then
    CountDownUI:SetTextFromGameMode(TextMap)
    CountDownUI:UIStateChange_OnTarget()
  end
end

function Component:HideCountDownUI_Lua(TextMap)
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if nil == UIManager then
    return
  end
  local CountDownUI = UIManager:GetUIObj("DungeonCaptureFloat")
  if CountDownUI and CountDownUI.KeyToHideSelf == TextMap then
    UIManager:UnLoadUINew("DungeonCaptureFloat")
  end
end

local AIR_ALERT_POOL_PREWARM = 4
local AIR_ALERT_POOL_MAX = 8
local AIR_ALERT_TICK_KEY = "AirAlertTick"
local AIR_ALERT_OUT_WATCHDOG_SLACK = 0.1

local function AirAlertOutTimerKey(SpawnId, ClusterIndex)
  return string.format("AirAlertOut_%d_%d", SpawnId, ClusterIndex)
end

local function GetAirAlertEntry(Root, SpawnId, ClusterIndex)
  local Sub = Root and Root[SpawnId]
  return Sub and Sub[ClusterIndex]
end

local function SetAirAlertEntry(Root, SpawnId, ClusterIndex, Widget)
  if nil == Root then
    return
  end
  local Sub = Root[SpawnId]
  if nil == Widget then
    if nil == Sub then
      return
    end
    Sub[ClusterIndex] = nil
    if nil == next(Sub) then
      Root[SpawnId] = nil
    end
    return
  end
  if nil == Sub then
    Sub = {}
    Root[SpawnId] = Sub
  end
  Sub[ClusterIndex] = Widget
end

local function HasAnyAirAlertWidget(Root)
  if nil == Root then
    return false
  end
  for _, Sub in pairs(Root) do
    for _, Widget in pairs(Sub) do
      if IsValid(Widget) then
        return true
      end
    end
  end
  return false
end

local function PlayAirAlertIn(Widget)
  if Widget.PlayAirAlertInAnim then
    Widget:PlayAirAlertInAnim()
    return
  end
  Widget:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
  if Widget.StopAllAnimations then
    Widget:StopAllAnimations()
  end
  if Widget.In then
    Widget:PlayAnimation(Widget.In)
  end
end

function Component:EnsureAirAlertTables()
  self.AirAlertPool = self.AirAlertPool or {}
  self.AirAlertActive = self.AirAlertActive or {}
  self.AirAlertRecycling = self.AirAlertRecycling or {}
end

function Component:EnsureAirAlertPool()
  self:EnsureAirAlertTables()
  if self.AirAlertPoolInited then
    return
  end
  self.AirAlertPoolInited = true
  self.AirAlertClass = LoadClass(UIConst.AIRALERT)
  for _ = 1, AIR_ALERT_POOL_PREWARM do
    local Widget = self:CreateAirAlertWidget()
    if Widget then
      table.insert(self.AirAlertPool, Widget)
    end
  end
end

function Component:CreateAirAlertWidget()
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance and GameInstance:GetGameUIManager()
  if nil == UIManager then
    return nil
  end
  local ClassOrPath = self.AirAlertClass or UIConst.AIRALERT
  local Widget = UIManager:CreateWidget(ClassOrPath, true, UIConst.ZORDER_FOR_INDICATORS)
  if not IsValid(Widget) then
    return nil
  end
  if Widget.ResetAirAlertHidden then
    Widget:ResetAirAlertHidden()
  else
    Widget:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  return Widget
end

function Component:AcquireAirAlertWidget()
  self.AirAlertPool = self.AirAlertPool or {}
  while #self.AirAlertPool > 0 do
    local Widget = table.remove(self.AirAlertPool)
    if IsValid(Widget) then
      return Widget
    end
  end
  return self:CreateAirAlertWidget()
end

function Component:EnsureAirAlertTick()
  if self.AirAlertTickStarted then
    return
  end
  self.AirAlertTickStarted = true
  self:AddTimer(0.03, self.TickAirAlerts, true, 0, AIR_ALERT_TICK_KEY)
end

function Component:StopAirAlertTickIfIdle()
  if HasAnyAirAlertWidget(self.AirAlertActive) or HasAnyAirAlertWidget(self.AirAlertRecycling) then
    return
  end
  self.AirAlertTickStarted = false
  self:RemoveTimer(AIR_ALERT_TICK_KEY)
end

local function TickAirAlertRoot(Root)
  if nil == Root then
    return false
  end
  local Any = false
  for _, Sub in pairs(Root) do
    for _, Widget in pairs(Sub) do
      if IsValid(Widget) then
        Any = true
        Widget:UpdateAirAlertProjection()
      end
    end
  end
  return Any
end

function Component:TickAirAlerts()
  local Any = TickAirAlertRoot(self.AirAlertActive)
  if TickAirAlertRoot(self.AirAlertRecycling) then
    Any = true
  end
  if not Any then
    self:StopAirAlertTickIfIdle()
  end
end

function Component:ReclaimRecyclingAirAlert(SpawnId, ClusterIndex)
  local Widget = GetAirAlertEntry(self.AirAlertRecycling, SpawnId, ClusterIndex)
  if nil == Widget then
    return nil
  end
  self:RemoveTimer(AirAlertOutTimerKey(SpawnId, ClusterIndex))
  SetAirAlertEntry(self.AirAlertRecycling, SpawnId, ClusterIndex, nil)
  if not IsValid(Widget) then
    return nil
  end
  SetAirAlertEntry(self.AirAlertActive, SpawnId, ClusterIndex, Widget)
  PlayAirAlertIn(Widget)
  return Widget
end

function Component:ShowAirAlert_Lua(SpawnId, ClusterIndex, Location, AlertType)
  if IsDedicatedServer(self) then
    return
  end
  self:EnsureAirAlertPool()
  local Widget = GetAirAlertEntry(self.AirAlertActive, SpawnId, ClusterIndex)
  if not IsValid(Widget) then
    Widget = self:ReclaimRecyclingAirAlert(SpawnId, ClusterIndex)
  end
  if not IsValid(Widget) then
    Widget = self:AcquireAirAlertWidget()
    if not IsValid(Widget) then
      return
    end
    SetAirAlertEntry(self.AirAlertActive, SpawnId, ClusterIndex, Widget)
    PlayAirAlertIn(Widget)
  end
  Widget:SetAirAlertTarget(Location)
  self:EnsureAirAlertTick()
end

function Component:HideAirAlert_Lua(SpawnId, ClusterIndex)
  if IsDedicatedServer(self) then
    return
  end
  self:EnsureAirAlertTables()
  if nil ~= ClusterIndex and ClusterIndex < 0 then
    local Sub = self.AirAlertActive[SpawnId]
    if nil == Sub then
      self:StopAirAlertTickIfIdle()
      return
    end
    local ToHide = {}
    for Index, _ in pairs(Sub) do
      table.insert(ToHide, Index)
    end
    for _, Index in ipairs(ToHide) do
      self:RecycleAirAlertWidget(SpawnId, Index)
    end
    return
  end
  self:RecycleAirAlertWidget(SpawnId, ClusterIndex)
end

function Component:RecycleAirAlertWidget(SpawnId, ClusterIndex)
  if nil == SpawnId or nil == ClusterIndex then
    return
  end
  self:EnsureAirAlertTables()
  local Widget = GetAirAlertEntry(self.AirAlertActive, SpawnId, ClusterIndex)
  if nil == Widget then
    self:StopAirAlertTickIfIdle()
    return
  end
  SetAirAlertEntry(self.AirAlertActive, SpawnId, ClusterIndex, nil)
  local OutKey = AirAlertOutTimerKey(SpawnId, ClusterIndex)
  self:RemoveTimer(OutKey)
  
  local function ReturnToPool()
    self:RemoveTimer(OutKey)
    local Current = GetAirAlertEntry(self.AirAlertRecycling, SpawnId, ClusterIndex)
    if Current ~= Widget then
      self:StopAirAlertTickIfIdle()
      return
    end
    SetAirAlertEntry(self.AirAlertRecycling, SpawnId, ClusterIndex, nil)
    if not IsValid(Widget) then
      self:StopAirAlertTickIfIdle()
      return
    end
    if Widget.ResetAirAlertHidden then
      Widget:ResetAirAlertHidden()
    else
      Widget:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    if #self.AirAlertPool < AIR_ALERT_POOL_MAX then
      table.insert(self.AirAlertPool, Widget)
    else
      Widget:RemoveFromParent()
    end
    self:StopAirAlertTickIfIdle()
  end
  
  if not IsValid(Widget) then
    ReturnToPool()
    return
  end
  SetAirAlertEntry(self.AirAlertRecycling, SpawnId, ClusterIndex, Widget)
  if Widget.PlayAirAlertOutAnim then
    Widget:PlayAirAlertOutAnim(ReturnToPool)
  else
    ReturnToPool()
    return
  end
  if GetAirAlertEntry(self.AirAlertRecycling, SpawnId, ClusterIndex) ~= Widget then
    return
  end
  local Duration = 0
  if Widget.Out and Widget.Out.GetEndTime then
    Duration = Widget.Out:GetEndTime() or 0
  end
  if Duration < 0 then
    Duration = 0
  end
  self:AddTimer(Duration + AIR_ALERT_OUT_WATCHDOG_SLACK, ReturnToPool, false, 0, OutKey)
end

function Component:ShowRankStarUI_Lua(TextMapTitle, TextMapStar3, TextMapStar2, TextMapStar1, TimerHandle, TimerStar3, TimeStar2, TimeStar1)
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if nil == UIManager then
    return
  end
  local BattleMainUI = UIManager:GetUIObj("BattleMain")
  if not BattleMainUI then
    DebugPrint("zzwwkk ShowRankStarUI_Lua BattleMainUI is nil")
    return
  end
  self.RankStarUI = UIManager:_CreateWidgetNew("DungeonCommonRankStar")
  self.RankStarUI:InitWidgetUI(TextMapTitle, TextMapStar3, TextMapStar2, TextMapStar1, TimerHandle, TimerStar3, TimeStar2, TimeStar1)
  BattleMainUI.Group_Temple:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  BattleMainUI.Pos_TempleRight:ClearChildren()
  BattleMainUI.Pos_TempleRight:AddChildToOverlay(self.RankStarUI)
end

function Component:UnShowRankStarUI_Lua()
  if self.RankStarUI then
    self.RankStarUI:RemoveFromParent()
    local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
    local UIManager = GameInstance:GetGameUIManager()
    if nil == UIManager then
      return
    end
    local BattleMainUI = UIManager:GetUIObj("BattleMain")
    if BattleMainUI then
      BattleMainUI.Group_Temple:SetVisibility(UE4.ESlateVisibility.Collapsed)
    end
  end
end

function Component:ShowRankStarScoreUI_Lua(TextMapTitle, TextMapStar3, TextMapStar2, TextMapStar1, ScoreStar3, ScoreStar2, ScoreStar1, InitScore)
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if nil == UIManager then
    return
  end
  local BattleMainUI = UIManager:GetUIObj("BattleMain")
  if not BattleMainUI then
    DebugPrint("zzwwkk ShowRankStarUI_Lua BattleMainUI is nil")
    return
  end
  self.RankStarUI = UIManager:_CreateWidgetNew("DungeonCommonRankStar")
  self.RankStarUI:InitWidgetUIScore(TextMapTitle, TextMapStar3, TextMapStar2, TextMapStar1, ScoreStar3, ScoreStar2, ScoreStar1, InitScore)
  BattleMainUI.Group_Temple:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  BattleMainUI.Pos_TempleRight:ClearChildren()
  BattleMainUI.Pos_TempleRight:AddChildToOverlay(self.RankStarUI)
end

function Component:ShowBuffInfo_Lua(PathIconList, TextMapList, Duration)
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManager = GameInstance:GetGameUIManager()
  if nil == UIManager then
    return
  end
  local TaskPanel = UIManager:GetUIObj("DungenonSurviveFloat")
  if not TaskPanel then
    return
  end
  TaskPanel:ShowBuffInfo(PathIconList, TextMapList, Duration)
end

function Component:FireEventBuffChange_Lua(BuffId, bAdd, Eid)
  if not (GWorld.GameInstance and GWorld.Battle) or nil == Eid then
    return
  end
  local Entity = Battle(GWorld.GameInstance):GetEntity(Eid)
  if Entity and rawget(Entity, "TeammateUI") then
    local TeammateUI = rawget(Entity, "TeammateUI")
    TeammateUI:ShowShortageUI(BuffId, bAdd)
  end
end

function Component:OnActiveSurvivalTime_Lua()
  if IsAuthority(self) then
    self:SetDungeonUIState(Const.EDungeonUIState.OnTarget)
  end
end

function Component:OnDefenceWaveStart_Lua()
  EventManager:FireEvent(EventID.OnDefenseWaveStart)
  for Eid, DefenceCore in pairs(self.DefBaseMap) do
    if IsValid(DefenceCore) then
      DefenceCore:OnDefenceWaveStart()
    end
  end
end

function Component:OnDefenceWaveEnd_Lua()
  AudioManager(self):PlayUISound(nil, "event:/ui/common/battle_stage_success", nil, nil)
  EventManager:FireEvent(EventID.OnDefenceWaveEnd)
  for Eid, DefenceCore in pairs(self.DefBaseMap) do
    if IsValid(DefenceCore) then
      DefenceCore:OnDefenceWaveEnd()
    end
  end
end

function Component:UpdateDungeonVote_Lua(VoteValues)
  local MainPlayer = UGameplayStatics.GetPlayerCharacter(self, 0)
  EventManager:RemoveEvent(EventID.OnDungeonVoteBegin, self)
  if not self.IsCanFreshDungeonEvent then
    EventManager:AddEvent(EventID.OnDungeonVoteBegin, self, self.UpdateDungeonVote_Lua)
    return
  end
  if 0 == VoteValues:Length() and UIManager(self):GetUIObj("Vote") then
    if MainPlayer then
      print(_G.LogTag, "LXZ  UpdateDungeonVote_Lua Clear VoteValues")
      MainPlayer:TriggerFreezeMove(false)
    end
    EventManager:FireEvent(EventID.OnRepDungeonVoteInterval)
    return
  end
  print(_G.LogTag, "LXZ  UpdateDungeonVote_Lua", VoteValues)
  if VoteValues:FindRef(MainPlayer.Eid) == EVoteState.Forbid then
    return
  end
  print(_G.LogTag, "LXZ  UpdateDungeonVote_Lua Load Vote bushiren")
  if not UIManager(self):GetUIObj("Vote") and not GWorld.GameInstance:IsInTempScene() then
    local NeedVote = false
    for i = 1, self.DungeonEvent:Num() do
      local Event = self.DungeonEvent:GetValueByIdx(i - 1)
      if "OnDungeonVoteBegin" == Event then
        NeedVote = true
      end
    end
    if not NeedVote then
      return
    end
    for Eid, Value in pairs(VoteValues) do
      if Value ~= EVoteState.Wait then
        return
      end
    end
    if MainPlayer then
      print(_G.LogTag, "LXZ  UpdateDungeonVote_Lua Load Vote")
      MainPlayer:TriggerFreezeMove(true)
    end
    UIManager(self):LoadUINew("Vote")
  elseif UIManager(self):GetUIObj("Vote") then
    EventManager:FireEvent(EventID.UpdateDungeonValues, VoteValues)
    if not IsDedicatedServer(self) and IsAuthority(self) then
      EventManager:FireEvent(EventID.OnRepDungeonVoteInterval)
      self:DealDungeonVoteResult()
    end
  end
end

function Component:UpdateDungeonLoadingProgress()
  self.LoadingProgressInfo = 0
  if self.LevelLoaderReady then
    self.LoadingProgressInfo = self.LoadingProgressInfo + 50
  end
  self.LoadingProgressInfo = self.LoadingProgressInfo + 40 * self:GetPreloadProgress()
  if self.bGameModeReady then
    self.LoadingProgressInfo = self.LoadingProgressInfo + 1
  end
  if self.PlayerReady then
    self.LoadingProgressInfo = self.LoadingProgressInfo + 2
  end
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UI = GameInstance:GetLoadingUI()
  if UI then
    UI:AddQuene(self.LoadingProgressInfo)
  end
end

function Component:TryEndLoading(Reason)
  if not self.LevelLoaderReady then
    if self:GetCurrentLevelLoader() then
      self.LevelLoaderReady = false
    else
      self.LevelLoaderReady = true
    end
  else
    self:UpdateDungeonLoadingProgress()
  end
  print(_G.LogTag, "TryEndLoading", self.PlayerReady, self.bGameModeReady, self.LevelLoaderReady, self:IsPreloadGameAssetsReady(), Reason, self.DungeonId)
  if self.PlayerReady and self.LevelLoaderReady and self:NeedPreloadGameAssets() then
    self:PreloadGameAssets()
  end
  if self.bGameModeReady and self.LevelLoaderReady and self:IsPreloadGameAssetsReady() and self:IsPreloadGameAssetsReady() then
    self:PreCreateUnit()
  end
  if IsDedicatedServer(self) then
    local PreloadSystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self, UE4.URolePreloadGameInstanceSubsystem)
    if PreloadSystem then
      PreloadSystem:DSLoadBT()
    end
  end
  if self.bGameModeReady and self.LevelLoaderReady and self:IsPreloadGameAssetsReady() and self.bRegionPreCreateUnitReady then
    if (self.PlayerReady or MiscUtils.IsListenServer(self)) and not self.EndLoadingSuccess then
      self.EndLoadingSuccess = true
      local PlayerController = UE4.UGameplayStatics.GetPlayerController(self, 0)
      PlayerController:NotifyServerClientReady()
      local WorldCompositionSubSystem = UE4.USubsystemBlueprintLibrary.GetWorldSubsystem(self, UE4.UWorldCompositionSubSystem)
      if WorldCompositionSubSystem then
        local SubSystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(GWorld.GameInstance, URegionDataMgrSubsystem:StaticClass())
        if SubSystem then
          SubSystem:SetRegionInitState(ERegionInitState.RegionEntityCreating)
        end
        WorldCompositionSubSystem:TickAsyncQueueReady()
      else
        local SubSystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(GWorld.GameInstance, URegionDataMgrSubsystem:StaticClass())
        if SubSystem then
          SubSystem:SetRegionInitState(ERegionInitState.AllReady)
        end
      end
    else
      self.EndLoadingSuccess = false
    end
  end
end

function Component:PreCreateUnit()
  if not self:RegionNeedPreCreateUnit() then
    self.bRegionPreCreateUnitReady = true
    return
  end
  local WorldCompositionSubSystem = UE4.USubsystemBlueprintLibrary.GetWorldSubsystem(self, UE4.UWorldCompositionSubSystem)
  if not WorldCompositionSubSystem then
    self.bRegionPreCreateUnitReady = true
    return
  end
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  if not GameMode then
    self.bRegionPreCreateUnitReady = true
    return
  end
  GameMode:GetRegionDataMgrSubSystem():OnInitRecoverRegionData(false)
  WorldCompositionSubSystem:PreCreateUnit()
end

function Component:IsPreloadGameAssetsReady()
  local PreloadSystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self, UE4.URolePreloadGameInstanceSubsystem)
  if not PreloadSystem or not PreloadSystem:EnableOptimization() then
    return true
  end
  return self.bPreloadAssetsReady
end

function Component:GetPreloadProgress()
  local PreloadSystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self, UE4.URolePreloadGameInstanceSubsystem)
  if not (PreloadSystem and PreloadSystem:EnableOptimization()) or self.bPreloadAssetsReady then
    return 1.0
  end
  return PreloadSystem:GetAsyncLoadingProgress()
end

function Component:NeedPreloadGameAssets()
  return not self:IsPreloadGameAssetsReady() and not self.bAssetsPreloading
end

function Component:PreloadGameAssets()
  local PreloadSystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self, UE4.URolePreloadGameInstanceSubsystem)
  if not PreloadSystem then
    self.bPreloadAssetsReady = true
    self.bAssetsPreloading = false
    return
  end
  local UnitBudgetSystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self, UE4.UUnitBudgetAllocatorSubsystem)
  if UnitBudgetSystem then
    if self:IsInDungeon() then
      local DungeonId = GWorld.GameInstance:GetCurrentDungeonId()
      local DungeonInfo = DataMgr.Dungeon[DungeonId]
      if DungeonInfo and DungeonInfo.DungeonType == "AutoChess" then
        print(_G.LogTag, "wzj- 自走棋跳过EnableAnimCache")
        UnitBudgetSystem:SetEnableAnimCache(false)
      else
        print(_G.LogTag, "wzj- 打开EnableAnimCache")
        UnitBudgetSystem:SetEnableAnimCache(true)
      end
    else
      print(_G.LogTag, "wzj- 打开EnableAnimCache")
      UnitBudgetSystem:SetEnableAnimCache(true)
    end
    local bSkip = false
    if IsClient(self) then
      bSkip = true
    else
      local MainPlayer = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
      if MainPlayer then
        for _, ConfigId in ipairs(Const.SkipShadowBudgetConfig) do
          if MainPlayer.CurrentRoleId == tonumber(ConfigId) then
            bSkip = true
            break
          end
        end
      end
      if false == bSkip and MainPlayer and MainPlayer.GetPhantomTeammates then
        for i, Phantom in pairs(MainPlayer:GetPhantomTeammates()) do
          if Phantom then
            for _, ConfigId in ipairs(Const.SkipShadowBudgetConfig) do
              if Phantom.CurrentRoleId == tonumber(ConfigId) then
                bSkip = true
                break
              end
            end
          end
          if bSkip then
            break
          end
        end
      end
    end
    if self:IsInDungeon() and false == bSkip then
      UnitBudgetSystem:UpdateDynamicShadowBudget(false)
    else
      UnitBudgetSystem:UpdateDynamicShadowBudget(true)
    end
  end
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  local PhantomTable = Player and Player:GetPhantomTeammates(false, false):ToTable() or {}
  local SkipPlayerId = Player and Player.CurrentRoleId or 0
  if Player.GetCharPreloadComp and Player:GetCharPreloadComp() and Player:GetCharPreloadComp():GetPlayerCacheLoadId() > 0 then
    SkipPlayerId = Player:GetCharPreloadComp():GetPlayerCacheLoadId()
  end
  PreloadSystem:ReleaseAllCacheBeforeChangeScene(UE.TArray(0))
  PreloadSystem:ReleaseAllCacheObj(false)
  PreloadSystem:PreloadScatteredAsset_All()
  local bHasPreloadPhantomAsset = false
  if Player and true == Player.DelayCacheLoadPlayerAssets and not LuaConst.EnableMainPlayerDungeonPreload then
    if not PreloadSystem:IsRoleAssetCached(Player.CurrentRoleId) then
      Player:GetCharPreloadComp():CacheLoadAssets()
    end
    for _, Phantom in pairs(PhantomTable) do
      Phantom:GetCharPreloadComp():PreloadAssets({})
    end
    bHasPreloadPhantomAsset = true
  end
  if true == LuaConst.EnablePhantomPreloadFix and self:IsInDungeon() and false == bHasPreloadPhantomAsset then
    for _, Phantom in pairs(PhantomTable) do
      if Phantom and Phantom.GetCharPreloadComp and Phantom:GetCharPreloadComp() then
        Phantom:GetCharPreloadComp():PreloadAssets({})
      end
    end
  end
  local DungeonId = GWorld.GameInstance:GetCurrentDungeonId()
  if self:IsInDungeon() then
    PreloadSystem:PreloadScatteredAsset_Dungeon(DungeonId or 0)
  elseif self:IsInRegion() then
    PreloadSystem:PreloadScatteredAsset_Region()
  end
  if nil == DungeonId or -1 == DungeonId then
    print(_G.LogTag, "wzj- 副本资源预加载 StartEnd", UE4.UGameplayStatics.GetTimeSeconds(self), DungeonId)
    self.bPreloadAssetsReady = true
    self.bAssetsPreloading = false
    return
  end
  print(_G.LogTag, "wzj- 副本资源预加载 Start", UE4.UGameplayStatics.GetTimeSeconds(self), DungeonId)
  self.bPreloadAssetsReady = false
  self.bAssetsPreloading = true
  local Res = PreloadSystem:CacheDungeonGameAssetsOuter({
    self,
    self.PreloadGameAssetsCallback
  })
  if not Res then
    self:PreloadGameAssetsCallback()
  end
end

function Component:PreloadGameAssetsCallback()
  print(_G.LogTag, "wzj- 副本资源预加载 End", UE4.UGameplayStatics.GetTimeSeconds(self), GWorld.GameInstance:GetCurrentDungeonId())
  self.bPreloadAssetsReady = true
  self.bAssetsPreloading = false
  self:TryEndLoading("AssetsPreload")
end

function Component:ShowPetDefenseDynamicEvent_Lua()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local BattleMain = UIManager:GetUIObj("BattleMain")
  if BattleMain then
    local DynamicEventUI = BattleMain:GetOrAddDynamicEventWidget()
    DynamicEventUI:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    DynamicEventUI:PetPlayInAnim()
    DynamicEventUI:SetEventInfo(self.PetEventName, self.PetEventDescribe)
    DynamicEventUI:HidePetProgressRoot()
    DynamicEventUI.Name:SetVisibility(UE4.ESlateVisibility.Collapsed)
  end
end

function Component:ShowPetDefenseProgress_Lua()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local BattleMain = UIManager:GetUIObj("BattleMain")
  if BattleMain then
    local DynamicEventUI = BattleMain:GetOrAddDynamicEventWidget()
    DynamicEventUI:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    DynamicEventUI:PlayAnimation(DynamicEventUI.Get_In)
    DynamicEventUI:SetEventInfo(self.PetEventName, self.PetEventDescribe)
    DynamicEventUI:ShowPetProgress()
    self:PetCaputreDefenceWidgetShow()
  end
end

function Component:RemoveShowPetDefenseProgress_Lua()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local BattleMain = UIManager:GetUIObj("BattleMain")
  if BattleMain then
    local DynamicEventUI = BattleMain:GetOrAddDynamicEventWidget()
    DynamicEventUI:HidePetProgress(self.PetEventSuccess, self.PetEventFail, self.PetSuccess)
    self:PetCaputreDefenceWidgetHide()
  end
end

function Component:PetPlayFailureMontage_Lua()
  local DefencePet = self:GetNpcInfo(self.PetId)
  if IsValid(DefencePet) then
    DefencePet:PlayFailureMontageThenDestroy()
  end
end

function Component:PetAddGuideAllPlayer()
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  for i, Player in pairs(GameMode:GetAllPlayer()) do
    DebugPrint("=======================PetAddGuideAllPlayer=========IsInHidePetPlayers====Player.Eid:", self:IsInHidePetPlayers(Player.Eid), Player.Eid)
    if self:IsInHidePetPlayers(Player.Eid) == false then
      self:PetAddGuide(Player.Eid)
    end
  end
end

function Component:PetAddGuide(PlayerEid)
  local Pet = self:GetNpcInfo(self.PetId)
  DebugPrint("================================PetAddGuide======Pet.Eid, Player.Eid:", Pet.Eid, PlayerEid)
  self:AddGuideEid(Pet.Eid, PlayerEid)
end

function Component:PetRemoveGuide(PetEid)
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  DebugPrint("=======================================PetRemoveGuide===PetEid,Player.Eid=", PetEid, Player.Eid)
  self:RemoveGuideEid(PetEid, Player.Eid)
end

function Component:UpdatePetDefenseProgress()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local BattleMain = UIManager:GetUIObj("BattleMain")
  if BattleMain then
    local DynamicEventUI = BattleMain:GetOrAddDynamicEventWidget()
    DynamicEventUI:UpdatePetProgress()
    self:PetCaputreDefenceWidgetUpdate()
  end
end

function Component:PetDefenceCoreDestory()
  local DefenceCore = self:GetDefenceCore(self.PetDefenceCoreId)
  if DefenceCore then
    DefenceCore:K2_DestroyActor()
  end
end

function Component:PetCaputreDefenceWidgetShow()
  local DefenceCore = self:GetDefenceCore(self.PetDefenceCoreId)
  if IsValid(DefenceCore) and DefenceCore.PetCaptureDefense then
    self:PetCaputreDefenceWidgetUpdateByDefenceCore(DefenceCore)
    DefenceCore.PetCaptureDefense:SetHiddenInGame(false)
    self.PetDefenceCore = DefenceCore
    if not self:IsExistTimer("PetCaptureWidget") then
      self:AddTimer(0.02, self.UpdatePetWidgetRotation, true, 0, "PetCaptureWidget")
    end
  end
end

function Component:PetCaputreDefenceWidgetHide()
  local DefenceCore = self:GetDefenceCore(self.PetDefenceCoreId)
  if IsValid(DefenceCore) and DefenceCore.PetCaptureDefense then
    local Widget = DefenceCore.PetCaptureDefense:GetWidget()
    Widget:PlayAnimation(Widget.Out)
    self.PetDefenceCore = nil
    self:RemoveTimer("PetCaptureWidget")
  end
end

function Component:UpdatePetWidgetRotation()
  if IsValid(self.PetDefenceCore) and self.PetDefenceCore.PetCaptureDefense and self.PetDefenceCore.PetRoot then
    local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
    local PlayerLocation = Player:K2_GetActorLocation()
    local SelfLocation = self.PetDefenceCore:K2_GetActorLocation()
    PlayerLocation.Z = 0
    SelfLocation.Z = 0
    local Dir = PlayerLocation - SelfLocation
    local Forward = self.PetDefenceCore:GetActorForwardVector()
    Forward.Z = 0
    Dir:Normalize()
    Forward:Normalize()
    local Angle = Dir:Dot(Forward)
    local Cross = Dir:Cross(Forward)
    local OnRight = Cross.Z < 0
    local Degree = UE.UKismetMathLibrary.DegAcos(Angle)
    if false == OnRight then
      Degree = 360 - Degree
    end
    self.PetDefenceCore.PetRoot:K2_SetRelativeRotation(FRotator(0, Degree, 0), false, nil, true)
    self.PetDefenceCore:UpdatePetFXRotation(Degree)
  end
end

function Component:PetCaputreDefenceWidgetUpdate()
  local DefenceCore = self:GetDefenceCore(self.PetDefenceCoreId)
  self:PetCaputreDefenceWidgetUpdateByDefenceCore(DefenceCore)
end

function Component:PetCaputreDefenceWidgetUpdateByDefenceCore(DefenceCore)
  if IsValid(DefenceCore) and DefenceCore.PetCaptureDefense then
    local Widget = DefenceCore.PetCaptureDefense:GetWidget()
    local TotalVal = DataMgr.GlobalConstant.PetDefenceMonsterNum.ConstantValue
    local Rate = self.PetDefenceKilledNum / TotalVal
    Rate = math.min(Rate, 1)
    DefenceCore:UpdatePetFXProgress(Rate)
    Widget.Text_Process:SetText(math.floor(Rate * 100))
  end
end

function Component:GetDefenceCore(UnitId)
  local Mechanisms = self.MechanismMap:FindRef("DefenceCore")
  if nil ~= Mechanisms and Mechanisms.Array then
    Mechanisms = Mechanisms.Array
    for _, Mechanism in pairs(Mechanisms:ToTable()) do
      if Mechanism.UnitId == UnitId then
        return Mechanism
      end
    end
  end
  return nil
end

function Component:OnRep_PetDefenceKilled()
  if self.DungeonUIEventName ~= "None" then
    self:UpdateDungeonRandomEventProgress()
  else
    self:UpdatePetDefenseProgress()
    self:MarkPetDefenceKilledNumAsDirtyData()
  end
end

function Component:SelectTicket_Lua()
  print(_G.LogTag, "LXZ SelectTicket")
  if IsStandAlone(self) then
    local DungeonId = GWorld.GameInstance:GetCurrentDungeonId()
    
    local function OnRightConfirm(_, PackageData)
      local Avatar = GWorld:GetAvatar()
      if not Avatar then
        return
      end
      Avatar:SelectTicket(nil, DungeonId, PackageData.Content_1.TicketId)
      local GameMode = UE4.UGameplayStatics.GetGameMode(self)
      GameMode:RemoveDungeonEvent("SelectTicket")
      GameMode:ExecuteNextStepOfTicket()
    end
    
    if self:CheckAvatarHasTicket() then
      local CommonDialog = UIManager(self):ShowCommonPopupUI(100252, {
        DungeonId = DungeonId,
        RightCallbackObj = self,
        RightCallbackFunction = OnRightConfirm,
        ForbiddenRightCallbackObj = self,
        AutoFocus = true,
        DisableEscClose = true
      }, self)
      EventManager:AddEvent(EventID.OnSelectTicketTimeout, self, self.OnSelectTicketTimeout)
    else
      OnRightConfirm(_, {
        Content_1 = {TicketId = 0}
      })
    end
  else
    local DungeonId = GWorld.GameInstance:GetCurrentDungeonId()
    
    local function OnRightConfirm(_, PackageData)
      local Avatar = GWorld:GetAvatar()
      if not Avatar then
        return
      end
      Avatar:SelectTicket(nil, DungeonId, PackageData.Content_1.TicketId)
      local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
      local PlayerCharacter = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
      PlayerCharacter.RPCComponent:SendDungeonTicket(PlayerCharacter.Eid, true)
    end
    
    print(_G.LogTag, "LXZ SelectTicket OnRep_NextTicketPlayer", self.IsInSelectTicket)
    if self:CheckAvatarHasTicket() then
      local CommonDialog = UIManager(self):ShowCommonPopupUI(100252, {
        DungeonId = DungeonId,
        RightCallbackObj = self,
        RightCallbackFunction = OnRightConfirm,
        ForbiddenRightCallbackObj = self,
        DontCloseWhenRightBtnClicked = true,
        DisableEscClose = true
      }, self)
      EventManager:AddEvent(EventID.OnSelectTicketTimeout, self, self.OnSelectTicketTimeout)
    else
      OnRightConfirm(_, {
        Content_1 = {TicketId = 0}
      })
    end
  end
end

function Component:RemoveSelectTicket_Lua()
  print(_G.LogTag, "LXZ SelectTicket RemoveSelectTicket_Lua", IsClient(self))
  if IsClient(self) then
    EventManager:FireEvent(EventID.DungeonSelectTicketEnd)
  end
end

function Component:OnRep_NextTicketPlayer()
end

function Component:CheckAvatarHasTicket()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return false
  end
  local DungeonInfo = DataMgr.Dungeon[self.DungeonId]
  if not DungeonInfo or not DungeonInfo.TicketId then
    return false
  end
  if DungeonInfo and DungeonInfo.NoTicketEnter then
    return true
  end
  for i, v in pairs(DungeonInfo.TicketId) do
    local ResourceServerData = Avatar.Resources[v]
    if ResourceServerData and ResourceServerData.Count and ResourceServerData.Count > 0 then
      return true
    end
  end
  return false
end

function Component:OnSelectTicketTimeout(TicketId)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local DungeonId = GWorld.GameInstance:GetCurrentDungeonId()
  if IsStandAlone(self) then
    Avatar:SelectTicket(nil, DungeonId, TicketId)
    local GameMode = UE4.UGameplayStatics.GetGameMode(self)
    GameMode:ExecuteNextStepOfTicket()
  else
    Avatar:SelectTicket(nil, DungeonId, TicketId)
    local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
    local PlayerCharacter = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
    PlayerCharacter.RPCComponent:SendDungeonTicket(PlayerCharacter.Eid, true)
  end
end

function Component:UpdateDungeonTicket_Lua(NextTicketPlayer)
  if not IsAuthority(self) then
    return
  end
  print(_G.LogTag, "LXZ SelectTicket UpdateDungeonTicket_Lua")
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  for _, Player in pairs(GameMode:GetAllPlayer()) do
    print(_G.LogTag, "LXZ SelectTicket UpdateDungeonTicket_Lua111", Player.Eid, NextTicketPlayer:Find(Player.Eid))
    if not NextTicketPlayer:Find(Player.Eid) then
      return
    end
  end
  GameMode:BpDelTimer("SelectTicket", false, Const.GameModeEventServerClient)
  GameMode:RemoveDungeonEvent("SelectTicket")
  self.NextTicketPlayer:Clear()
  UE.UMapSyncHelper.SyncMap(self, "NextTicketPlayer")
  GameMode:ExecuteNextStepOfTicket()
end

function Component:ShowWalnutReward_Lua()
  DebugPrint("WalnutReward ShowWalnutReward_Lua")
  if not UIManager(self):GetUIObj("WalnutReward") then
    UIManager(self):LoadUINew("WalnutReward")
  end
end

function Component:RemoveShowWalnutReward_Lua()
  DebugPrint("WalnutReward RemoveShowWalnutReward_Lua")
  local WalnutRewardUI = UIManager(self):GetUIObj("WalnutReward")
  if WalnutRewardUI then
    WalnutRewardUI:Close()
  end
end

function Component:OnRep_WalnutRewardPlayer()
  DebugPrint("WalnutReward OnRep_WalnutRewardPlayer")
  local WalnutRewardUI = UIManager(self):GetUIObj("WalnutReward")
  if WalnutRewardUI then
    WalnutRewardUI:ReceiveWalnutRewardChoose()
  end
end

function Component:NextWalnut_Lua()
  DebugPrint("DungeonWalnutChoice NextWalnut_Lua")
  if not UIManager(self):GetUIObj("WalnutChoice") then
    local WalnutChoiceUI = UIManager(self):LoadUINew("WalnutChoice", CommonConst.WalnutUser.Dungeon)
    local WalnutUtils = require("BluePrints.UI.WBP.Walnut.WalnutChoice.WalnutUtils")
    local WalnutId = WalnutUtils:GetWalnutCacheIdByDungeonId(self.DungeonId)
    WalnutChoiceUI:SelectWalnutById(WalnutId)
  end
end

function Component:RemoveNextWalnut_Lua()
  DebugPrint("DungeonWalnutChoice RemoveNextWalnut_Lua")
  local WalnutChoiceUI = UIManager(self):GetUIObj("WalnutChoice")
  if WalnutChoiceUI then
    if IsStandAlone(self) then
      WalnutChoiceUI:Close()
    else
      WalnutChoiceUI:PlayWalnutReady()
    end
  end
end

function Component:WalnutReady_Lua()
  DebugPrint("WalnutReady_Lua")
end

function Component:RemoveWalnutReady_Lua()
  DebugPrint("DungeonWalnutChoice RemoveWalnutReady_Lua")
  local WalnutChoiceUI = UIManager(self):GetUIObj("WalnutChoice")
  if WalnutChoiceUI then
    WalnutChoiceUI:Close()
  end
end

function Component:OnRep_NextWalnutPlayer()
  DebugPrint("DungeonWalnutChoice OnRep_NextWalnutPlayer")
  local NextWalnutPlayer = self.NextWalnutPlayer:ToTable()
  PrintTable(NextWalnutPlayer)
  local WalnutChoiceUI = UIManager(self):GetUIObj("WalnutChoice")
  if WalnutChoiceUI then
    WalnutChoiceUI:ReceiveTeammateChoose(NextWalnutPlayer)
  end
end

function Component:AbyssBattleNew_Lua()
  DebugPrint("AbyssBattleNew_Lua")
  local AbyssCountDownUI = UIManager(self):GetUIObj("Abyss_CountDown_Progress")
  AbyssCountDownUI = AbyssCountDownUI or UIManager(self):LoadUINew("Abyss_CountDown_Progress")
  AbyssCountDownUI:ShowAbyssCountDown("AbyssBattleNew")
end

function Component:RemoveAbyssBattleNew_Lua()
  DebugPrint("RemoveAbyssBattleNew_Lua")
  local AbyssCountDownUI = UIManager(self):GetUIObj("Abyss_CountDown_Progress")
  if not AbyssCountDownUI then
    return
  end
  AbyssCountDownUI:HideAbyssCountDown("AbyssBattleNew")
end

function Component:AbyssBattle_Lua()
  DebugPrint("AbyssBattle_Lua")
  local AbyssCountDownUI = UIManager(self):GetUIObj("Abyss_CountDown")
  AbyssCountDownUI = AbyssCountDownUI or UIManager(self):LoadUINew("Abyss_CountDown")
  AbyssCountDownUI:ShowAbyssCountDown("AbyssBattle")
end

function Component:RemoveAbyssBattle_Lua()
  DebugPrint("RemoveAbyssBattle_Lua")
  local AbyssCountDownUI = UIManager(self):GetUIObj("Abyss_CountDown")
  if not AbyssCountDownUI then
    return
  end
  AbyssCountDownUI:HideAbyssCountDown("AbyssBattle")
end

function Component:AbyssNextRoom_Lua()
  DebugPrint("AbyssNextRoom_Lua")
  local AbyssCountDownUI = UIManager(self):GetUIObj("Abyss_CountDown")
  AbyssCountDownUI = AbyssCountDownUI or UIManager(self):LoadUINew("Abyss_CountDown")
  AbyssCountDownUI:ShowAbyssCountDown("AbyssNextRoom")
end

function Component:RemoveAbyssNextRoom_Lua()
  DebugPrint("RemoveAbyssNextRoom_Lua")
  local AbyssCountDownUI = UIManager(self):GetUIObj("Abyss_CountDown")
  if not AbyssCountDownUI then
    return
  end
  AbyssCountDownUI:HideAbyssCountDown("AbyssNextRoom")
end

function Component:PartyWaitPlayerEnter_Lua()
  local PartyWaitUI = UIManager(self):GetUIObj("DungeonCaptureFloat")
  PartyWaitUI = PartyWaitUI or UIManager(self):LoadUINew("DungeonCaptureFloat", 60)
  PartyWaitUI:InitPartyWaitUI()
end

function Component:RemovePartyWaitPlayerEnter_Lua()
  local PartyWaitUI = UIManager(self):GetUIObj("DungeonCaptureFloat")
  if not PartyWaitUI then
    return
  end
  PartyWaitUI:ClosePartyWaitUI()
end

function Component:OnRep_PartyTime()
  local Eid = UGameplayStatics.GetPlayerCharacter(self, 0).Eid
  local CompletionRate = 0
  local NumOfPlayers = 1
  if 0 ~= self.PartyPlayerDisPercent.Items:Num() then
    CompletionRate = self.PartyPlayerDisPercent.Items[Eid].Value
    NumOfPlayers = self.PartyPlayerDisPercent.Items:Num()
  end
  local PlayerRank = 1
  for Id, Rate in pairs(self.PartyPlayerDisPercent.Items) do
    if Id ~= Eid and CompletionRate < Rate.Value then
      PlayerRank = PlayerRank + 1
    end
  end
  EventManager:FireEvent(EventID.OnUpdatePartyLeftUI, self.PartyTime)
  EventManager:FireEvent(EventID.OnUpdatePartyRightUI, CompletionRate, PlayerRank, NumOfPlayers)
end

function Component:OnPartyPlayerGetBuff(Eid, BuffId, IsPositive, Time)
  EventManager:FireEvent(EventID.OnPartyPlayerGetBuff, Eid, BuffId, IsPositive, Time)
end

function Component:OnPartyPlayerTriggerFallTrigger(Eid)
  EventManager:FireEvent(EventID.OnPartyPlayerTriggerFallTrigger, Eid)
end

function Component:OnPartyPlayerFirstComplete(Eid)
  EventManager:FireEvent(EventID.OnOnePlayerEnd, Eid)
end

function Component:OnNotifyPartyBuff_Lua(BuffId, LastTime, Eid)
  EventManager:FireEvent(EventID.OnPlayerGetDeBuff, BuffId, LastTime, Eid)
end

function Component:SabotageProLimitTimer_Lua()
  DebugPrint("SabotageProComponent:Client SabotageProLimitTimer_Lua", self.DungeonId)
  local CommonClientTimerUI = UIManager(self):GetUIObj("DungeonCaptureFloat")
  CommonClientTimerUI = CommonClientTimerUI or UIManager(self):LoadUINew("DungeonCaptureFloat")
  CommonClientTimerUI:InitClientTimerByHandleName("SabotageProLimitTimer", "UI_TEMPLE_LIMIT_TIME", 10)
end

function Component:RemoveSabotageProLimitTimer_Lua()
  DebugPrint("SabotageProComponent:Client RemoveSabotageProLimitTimer_Lua", self.DungeonId)
  local CommonClientTimerUI = UIManager(self):GetUIObj("DungeonCaptureFloat")
  if not CommonClientTimerUI then
    return
  end
  CommonClientTimerUI:CloseClientTimerByHandleName()
end

function Component:RiftMain_Lua()
  DebugPrint("RiftComponent:Client RiftMain_Lua", self.DungeonId)
end

function Component:RemoveRiftMain_Lua()
  DebugPrint("RiftComponent:Client RemoveRiftMain_Lua", self.DungeonId)
end

function Component:RiftScoreStage_Lua()
  local _, TotalMaxScore = self:GetRiftMaxScore()
  self.BattleProgressInfo.Style = EBattleProgressStyle.EStandard
  self.BattleProgressInfo.MaxProgressNum = TotalMaxScore
  self.BattleProgressInfo.IsFlexibleTimer = true
  self.BattleProgressNum = self.RiftProgress.TotalScore or 0
  local CommonBattleProgressWidget = UIManager(self):_CreateWidgetNew("CommonBattleProgress")
  CommonBattleProgressWidget.CurTimerHandle = "RiftMain"
  CommonBattleProgressWidget.BlockSuccessAnimation = true
  CommonBattleProgressWidget:InitWidgetUI()
end

function Component:RemoveRiftScoreStage_Lua()
  local BattleMain = UIManager(self):GetUIObj("BattleMain")
  BattleMain.Pos_Abyss_CountDown_1:ClearChildren()
end

function Component:RiftBossStage_Lua()
  self.BattleProgressInfo.Style = EBattleProgressStyle.EClassicTime
  self.BattleProgressInfo.IsFlexibleTimer = true
  self.BattleProgressInfo.DisPlayText:Add("")
  self.BattleProgressInfo.DisPlayText:Add("UI_Raid_BattleCountDown")
  local CommonBattleCountDownWidget = UIManager(self):_CreateWidgetNew("CommonBattleCountDown")
  CommonBattleCountDownWidget.CurTimerHandle = "RiftMain"
  CommonBattleCountDownWidget:InitWidgetUI()
end

function Component:RemoveRiftBossStage_Lua()
  local BattleMain = UIManager(self):GetUIObj("BattleMain")
  BattleMain.Pos_Abyss_CountDown:ClearChildren()
end

function Component:OnRep_RiftProgress()
  DebugPrint("BP_EMGameState_C:OnRep_RiftProgress", self.RiftProgress.TotalScore, self.RiftProgress.RoomScore)
  local _, TotalMaxScore = self:GetRiftMaxScore()
  local CurTotalScore = TotalMaxScore >= self.RiftProgress.TotalScore and self.RiftProgress.TotalScore or TotalMaxScore
  self.BattleProgressNum = CurTotalScore
  self.BattleProgressInfo.MaxProgressNum = TotalMaxScore
  EventManager:FireEvent(EventID.OnRepBattleProgressNum, self.BattleProgressNum, self.BattleProgressInfo.MaxProgressNum)
end

function Component:OnRep_RiftFloorId()
  DebugPrint("BP_EMGameState_C:OnRep_RiftFloorId", self.RiftFloorId)
  EventManager:FireEvent(EventID.OnRepRiftFloorId, self.RiftFloorId)
end

function Component:OnRep_RiftRankStats()
  local Stats = self.RiftRankStats
  DebugPrint("BP_EMGameState_C:OnRep_RiftRankStats", Stats and Stats.DeathCount, Stats and Stats.PenaltyTime, Stats and Stats.KillEnemy, Stats and Stats.KillVeteran)
  EventManager:FireEvent(EventID.OnRepRiftRankStats)
end

function Component:GetRiftMaxScore()
  if self._RoomMaxScore == nil or nil == self._TotalMaxScore then
    local RiftHudUtils = require("BluePrints.UI.WBP.DNASeasonRift.RiftHudUtils")
    self._RoomMaxScore, self._TotalMaxScore = RiftHudUtils.GetScoreThreshold(self.DungeonId, self.RiftFloorId)
  end
  return self._RoomMaxScore, self._TotalMaxScore
end

function Component:SynthesisBuffList_Lua()
  self.SynthesisBuffList = UIManager(self):_CreateWidgetNew("SynthesisBuffList")
  local BattleMainUI = UIManager(self):GetUIObj("BattleMain")
  BattleMainUI.Task:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  BattleMainUI.Task:AddChildToOverlay(self.SynthesisBuffList)
  self.SynthesisBuffList:Init()
end

function Component:RemoveSynthesisBuffList_Lua()
  if self.SynthesisBuffList then
    self.SynthesisBuffList:RemoveFromParent()
  end
end

function Component:SynthesisDestruction_Lua()
  local SynthesisUI = UIManager(self):GetUIObj("DungeonSynthesisFloat")
  SynthesisUI = SynthesisUI or UIManager(self):LoadUINew("DungeonSynthesisFloat")
end

function Component:RemoveSynthesisDestruction_Lua()
  local SynthesisUI = UIManager(self):GetUIObj("DungeonSynthesisFloat")
  if SynthesisUI then
    SynthesisUI:Close()
  end
  self:ShowSynthesisSuccessEffect()
end

function Component:RemoveMonsterRush_Wuyou_Lua()
  if self.RankStarUI then
    self.RankStarUI:OnTimerDel()
  end
end

function Component:OnRep_RageValue()
  EventManager:FireEvent(EventID.OnRepSynthesisRageValue, self.RageValue)
  self:UpdateSynthesisDestructionTaskProgress()
end

function Component:OnRep_GuideSupervisorEids()
  EventManager:FireEvent(EventID.OnRepGuideSupervisorEids, self.GuideSupervisorEids, self.DeadSupervisorEids)
  self:UpdateSynthesisDestructionTaskProgress()
end

function Component:OnRep_DeadSupervisorEids()
  EventManager:FireEvent(EventID.OnRepDeadSupervisorEids, self.GuideSupervisorEids, self.DeadSupervisorEids)
end

function Component:UpdateSynthesisDestructionTaskProgress()
  local DungeonInfo = DataMgr.Synthesis[self.DungeonId]
  if not DungeonInfo then
    return
  end
  if not DungeonInfo.RageValueStages then
    return
  end
  local GuideSupervisorNum = self.GuideSupervisorEids:Num()
  if self.SynthesisGuideNumCache and self.SynthesisGuideNumCache == GuideSupervisorNum then
    return
  end
  self.SynthesisGuideNumCache = GuideSupervisorNum
  DebugPrint("Synthesis Destruction UpdateDungeonTaskProgress", GuideSupervisorNum, #DungeonInfo.RageValueStages)
  self:UpdateDungeonTaskProgress(GuideSupervisorNum, #DungeonInfo.RageValueStages)
end

function Component:ShowDiscoverSupervisorToast_Lua(Percent)
  local SynthesisUI = UIManager(self):GetUIObj("DungeonSynthesisFloat")
  if SynthesisUI then
    SynthesisUI:ShowDiscoverSupervisorToast(Percent)
  end
end

function Component:SynthesisOccupation_Lua()
  self:OnRep_OccupationFinishNum()
end

function Component:RemoveSynthesisOccupation_Lua()
  self:ShowSynthesisSuccessEffect()
end

function Component:OnRep_OccupationFinishNum()
  local DungeonInfo = DataMgr.Synthesis[self.DungeonId]
  if not DungeonInfo then
    return
  end
  if not DungeonInfo.OccupationTargetNum then
    return
  end
  DebugPrint("Synthesis Occupation UpdateDungeonTaskProgress", self.OccupationFinishNum, DungeonInfo.OccupationTargetNum)
  self:UpdateDungeonTaskProgress(self.OccupationFinishNum, DungeonInfo.OccupationTargetNum)
end

function Component:SynthesisCrack_Lua()
  UIManager(self):LoadUINew("DungeonSynthesisCrack")
end

function Component:RemoveSynthesisCrack_Lua()
  local SynthesisCrackUI = UIManager(self):GetUIObj("DungeonSynthesisCrack")
  if SynthesisCrackUI then
    SynthesisCrackUI:PlayOutAnimation()
  end
  EventManager:FireEvent(EventID.CloseDungeonUI)
  self:ShowSynthesisSuccessEffect(2)
end

function Component:OnRep_KeySubmitNum()
  EventManager:FireEvent(EventID.OnRepKeySubmitNum, self.KeySubmitNum)
end

function Component:OpenChestTime_Lua()
  local CommonClientTimerUI = UIManager(self):GetUIObj("DungeonCaptureFloat")
  CommonClientTimerUI = CommonClientTimerUI or UIManager(self):LoadUINew("DungeonCaptureFloat")
  CommonClientTimerUI:InitClientTimerByHandleName("OpenChestTime", "DUNGEON_SYNTHESIS_112", 0)
end

function Component:RemoveOpenChestTime_Lua()
  local CommonClientTimerUI = UIManager(self):GetUIObj("DungeonCaptureFloat")
  if not CommonClientTimerUI then
    return
  end
  CommonClientTimerUI:CloseClientTimerByHandleName()
end

function Component:ShowSynthesisSuccessEffect(DelayTime)
  local function ShowSuccessEffect()
    local SuccessEffectUI = UIManager(self):LoadUINew("SynthesisSuccessEffect")
    
    if SuccessEffectUI then
      SuccessEffectUI:ShowEffect()
    end
  end
  
  if DelayTime and DelayTime > 0 then
    self:AddTimer(DelayTime, ShowSuccessEffect)
  else
    ShowSuccessEffect()
  end
end

function Component:UpdateDungeonTaskProgress(CurProgress, TotalProgress)
  self.CurProgressCache = CurProgress
  self.TotalProgressCache = TotalProgress
  EventManager:FireEvent(EventID.OnDungeonTaskProgress, CurProgress, TotalProgress)
end

function Component:OnRep_DungeonProgress()
  EventManager:FireEvent(EventID.OnRepDungeonProgress, self.DungeonProgress)
end

function Component:BattleProgress_Lua()
  local CommonBattleProgressWidget = UIManager(self):_CreateWidgetNew("CommonBattleProgress")
  CommonBattleProgressWidget:InitWidgetUI()
  local CommonBattleCountWidget = UIManager(self):_CreateWidgetNew("CommonBattleCount")
  CommonBattleCountWidget:InitWidgetUI()
  local CommonBattleCountDownWidget = UIManager(self):_CreateWidgetNew("CommonBattleCountDown")
  CommonBattleCountDownWidget:InitWidgetUI()
end

function Component:RemoveBattleProgress_Lua()
  local BattleMain = UIManager(self):GetUIObj("BattleMain")
  BattleMain.Pos_Abyss_CountDown_1:ClearChildren()
  BattleMain.Task:ClearChildren()
  BattleMain.Pos_Abyss_CountDown:ClearChildren()
end

function Component:OnRep_BattleProgressNum()
  EventManager:FireEvent(EventID.OnRepBattleProgressNum, self.BattleProgressNum, self.BattleProgressInfo.MaxProgressNum)
end

function Component:OnRep_BattleProgressInfo()
  EventManager:FireEvent(EventID.OnRepBattleProgressInfo, self.BattleProgressInfo)
end

function Component:OnRep_RaidScore()
  EventManager:FireEvent(EventID.OnRepRaidScore, self.RaidScore)
end

function Component:OnRep_IsExitDeliveryActive()
  DebugPrint("OnRep_IsExitDeliveryActive", self.IsExitDeliveryActive)
end

function Component:ChargeGame_Lua()
  local CommonClientTimerUI = UIManager(self):GetUIObj("DungeonCaptureFloat")
  CommonClientTimerUI = CommonClientTimerUI or UIManager(self):LoadUINew("DungeonCaptureFloat")
  CommonClientTimerUI:InitClientTimerByHandleName("ChargeGame", "DUNGEON_SYNTHESIS2_109", 10)
end

function Component:RemoveChargeGame_Lua()
  local CommonClientTimerUI = UIManager(self):GetUIObj("DungeonCaptureFloat")
  if not CommonClientTimerUI then
    return
  end
  CommonClientTimerUI:CloseClientTimerByHandleName()
end

function Component:ShowSynthesisIIChargeProgressUI_Lua()
  if self.SynthesisIIProgressHudWidget then
    return
  end
  local SynthesisIIProgressHudWidget = UIManager(self):_CreateWidgetNew("SynthesisIIProgressHud")
  if not SynthesisIIProgressHudWidget then
    ScreenPrint("LoadDungoenUI加载对应副本WidgetUI失败，创建Widget失败！WidgetUIName SynthesisIIProgressHud")
    return
  end
  SynthesisIIProgressHudWidget:InitDungeonWidget(self.DungeonId)
  self.SynthesisIIProgressHudWidget = SynthesisIIProgressHudWidget
end

function Component:RemoveShowSynthesisIIChargeProgressUI_Lua()
  if self.SynthesisIIProgressHudWidget then
    self.SynthesisIIProgressHudWidget:SetVisibility(ESlateVisibility.Collapsed)
  end
  local BattleMainUI = UIManager(self):GetUIObj("BattleMain")
  if not BattleMainUI then
    return
  end
  if self.SynthesisIIProgressHudWidget then
    self.SynthesisIIProgressHudWidget:SetVisibility(ESlateVisibility.Collapsed)
  end
  BattleMainUI.Pos_Weekly_Buff:SetVisibility(UE4.ESlateVisibility.Collapsed)
end

function Component:ShowSynthesisIIFortDefenceProgressUI_Lua()
  local FortDefenceTargetNums = DataMgr.SynthesisII[self.DungeonId].FortDefenceTargetNum
  local FortDefenceTargetNum = FortDefenceTargetNums[self.FortDefenceGameIndex]
  if self.SynthesisIIExpelBarHudWidget then
    self.SynthesisIIExpelBarHudWidget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.SynthesisIIExpelBarHudWidget:SetFortDefenceTargetNum(FortDefenceTargetNum)
    self.SynthesisIIExpelBarHudWidget:UpdateProgress(0)
    return
  end
  local SynthesisIIExpelBarHudWidget = UIManager(self):_CreateWidgetNew("SynthesisIIExpelBarHud")
  if not SynthesisIIExpelBarHudWidget then
    ScreenPrint("LoadDungoenUI加载对应副本WidgetUI失败，创建Widget失败！WidgetUIName SynthesisIIExpelBarHud")
    return
  end
  self.SynthesisIIExpelBarHudWidget = SynthesisIIExpelBarHudWidget
  SynthesisIIExpelBarHudWidget:InitDungeonWidget(FortDefenceTargetNum)
  self.SynthesisIIExpelBarHudWidget:UpdateProgress(0)
end

function Component:OnRep_FortDefenceKilledNum()
  if self.SynthesisIIExpelBarHudWidget then
    self.SynthesisIIExpelBarHudWidget:UpdateProgress(self.FortDefenceKilledNum)
  end
end

function Component:RemoveShowSynthesisIIFortDefenceProgressUI_Lua()
  if self.SynthesisIIExpelBarHudWidget then
    self.SynthesisIIExpelBarHudWidget:SetVisibility(ESlateVisibility.Collapsed)
  end
end

function Component:ShowSynthesisIIHostageHealthBarUI_Lua()
  local HostageEid
  for _, AI in pairs(self.MonsterMap) do
    if IsValid(AI) and AI.UnitId == 7017051 then
      HostageEid = AI.Eid
      break
    end
  end
  if self.SynthesisIIHostageHealthBarHudWidget then
    self.SynthesisIIHostageHealthBarHudWidget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.SynthesisIIHostageHealthBarHudWidget.HostageEid = HostageEid
    return
  end
  local SynthesisIIHostageHealthBarHudWidget = UIManager(self):_CreateWidgetNew("SynthesisIIHostageHealthBarHud")
  if not SynthesisIIHostageHealthBarHudWidget then
    ScreenPrint("LoadDungoenUI加载对应副本WidgetUI失败，创建人质血条Widget失败！WidgetUIName SynthesisIIHostageHealthBarHud")
    return
  end
  self.SynthesisIIHostageHealthBarHudWidget = SynthesisIIHostageHealthBarHudWidget
  SynthesisIIHostageHealthBarHudWidget:InitDungeonWidget(HostageEid)
end

function Component:RemoveShowSynthesisIIHostageHealthBarUI_Lua()
  if self.SynthesisIIHostageHealthBarHudWidget then
    self.SynthesisIIHostageHealthBarHudWidget:SetVisibility(ESlateVisibility.Collapsed)
    self.SynthesisIIHostageHealthBarHudWidget:OnHideUI()
  end
end

function Component:FinishSynthesisII_Lua()
  self:ShowSynthesisSuccessEffect()
end

function Component:OnDungeonRandomEventUINode_Lua()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local BattleMain = UIManager:GetUIObj("BattleMain")
  if BattleMain then
    local DynamicEventUI = BattleMain:GetOrAddDynamicEventWidget()
    DynamicEventUI:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    DynamicEventUI:DungeonRandomEventPlayInAnim()
    DynamicEventUI:SetEventInfo(self.DungeonUIEventName, self.DungeonUIEventDescribe)
    DynamicEventUI:HideDungeonRandomEventProgressRoot()
    DynamicEventUI.Name:SetVisibility(UE4.ESlateVisibility.Collapsed)
  end
end

function Component:ShowDungeonRandomEventProgress_Lua()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local BattleMain = UIManager:GetUIObj("BattleMain")
  if BattleMain then
    local DynamicEventUI = BattleMain:GetOrAddDynamicEventWidget()
    DynamicEventUI:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    DynamicEventUI:PlayAnimation(DynamicEventUI.Get_In)
    DynamicEventUI:SetEventInfo(self.DungeonUIEventName, self.DungeonUIEventDescribe)
    DynamicEventUI:ShowDungeonRandomEventProgress()
  end
end

function Component:RemoveShowDungeonRandomEventProgress_Lua()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local BattleMain = UIManager:GetUIObj("BattleMain")
  if BattleMain then
    local DynamicEventUI = BattleMain:GetOrAddDynamicEventWidget()
    DynamicEventUI:HideDungeonRandomEventProgress(self.DungeonUIEventSuccess, self.DungeonUIEventFail, self.DungeonUIEventSuccessState)
  end
end

function Component:RemoveOnDungeonRandomEventUINode_Lua()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local BattleMain = UIManager:GetUIObj("BattleMain")
  if BattleMain then
    local DynamicEventUI = BattleMain:GetOrAddDynamicEventWidget()
    DynamicEventUI:HideDungeonRandomEventProgress(self.DungeonUIEventSuccess, self.DungeonUIEventFail, self.DungeonUIEventSuccessState)
  end
end

function Component:UpdateDungeonRandomEventProgress(TotalVal, CurVal)
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local BattleMain = UIManager:GetUIObj("BattleMain")
  if IsStandAlone(self) then
  else
    CurVal = self.PetDefenceKilledNum
    TotalVal = self.DungeonUIEventName == "UI_DUNGEON_TYPE_SURPRISEBOX" and 6 or 15
  end
  if BattleMain then
    local DynamicEventUI = BattleMain:GetOrAddDynamicEventWidget()
    DynamicEventUI:UpdateDungeonRandomEventProgress(TotalVal, CurVal)
  end
end

return Component
