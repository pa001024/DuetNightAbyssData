require("UnLua")
local RiftKillScore = require("BluePrints.Common.RiftKillScore")
local RiftChallengeConfig = require("BluePrints.Common.RiftChallengeConfig")
local RiftMainTimerKey = "RiftMain"
local RiftChallengeTickKey = "RiftChallengeTick"
local RiftRankStatsFlushKey = "RiftRankStatsFlush"
local RiftRankStatsFlushInterval = 1
local RiftBossCreatorId = 701
local RiftBossEventName = "RiftBoss"
local M = Class({
  "BluePrints.Common.TimerMgr"
})

function M:InitRiftComponent()
  self.GameMode = self:GetOwner()
  if self.bRiftInitialized then
    return
  end
  self.bRiftInitialized = true
  local bDedicatedServer = IsDedicatedServer(self)
  EventManager:AddEvent(EventID.OnTeamRecoveryStateChange, self, self.OnRiftTeamRecoveryStateChange)
  EventManager:AddEvent(EventID.CharRecover, self, self.OnRiftCharRecover)
  if not bDedicatedServer then
    EventManager:AddEvent(EventID.OnRepClientDungeonMessage, self, self.OnRepRiftProgressMessage)
    self:HandlePreInitInfo()
  end
  if bDedicatedServer then
    self.RiftScore = RiftKillScore.New()
    self.GameMode.EMGameState:SetRiftProgress(0, 0)
  end
end

function M:HandlePreInitInfo()
  local PreInitInfo = self.GameMode.PreInitInfo
  local SeasonDungeon = PreInitInfo and PreInitInfo.SeasonDungeon
  local FloorId = SeasonDungeon and SeasonDungeon.FloorId
  if not FloorId then
    DebugPrint("RiftComponent:HandlePreInitInfo FloorId 缺失")
    return
  end
  local FloorConf = DataMgr.RiftFloor[FloorId]
  if not FloorConf then
    DebugPrint("RiftComponent:HandlePreInitInfo 读表失败", FloorId)
    return
  end
  self.FloorId = FloorId
  self.RiftRunId = SeasonDungeon.RunId
  self.FloorConf = FloorConf
  self.GameMode:NotifyClientShowDungeonTaskNew("", "", "")
  if self.RiftScore then
    self.RiftScore.ScoreRuleId = SeasonDungeon.ScoreRuleId
  end
  local RiftGameState = self.GameMode and self.GameMode.EMGameState
  if RiftGameState then
    RiftGameState:SetRiftFloorId(FloorId)
  else
    DebugPrint("Error RiftComponent:HandlePreInitInfo GameState 为空，RiftFloorId 未下发客户端")
  end
  if FloorConf.MonsterLv then
    self.GameMode:SetGameModeLevel(FloorConf.MonsterLv)
    DebugPrint("RiftComponent:HandlePreInitInfo 设置怪物等级 MonsterLv", FloorConf.MonsterLv)
  end
  self.CurrentRoomId = 0
  self.TriggeredBoxEids = {}
  self.RoomSpawnIds = {}
  self.AllSpawnIds = {}
  self.bRankingRift = FloorConf.FloorType == CommonConst.DNARiftFloorType.Ranking
  self.RankDeathCount = 0
  self.DeadPlayerEids = {}
  self.RankPenaltyTime = 0
  self.KillEnemy = 0
  self.KillVeteran = 0
  self.bRankStatsDirty = false
  self.RiftChallenges = RiftChallengeConfig.Parse(FloorConf)
  self.RiftChallengeStates = {}
  self.TotalDeathCount = 0
  self.bRiftFinalBossDead = false
  DebugPrint("RiftComponent:HandlePreInitInfo 解析楼层成功 FloorId", FloorId, "FloorType", FloorConf.FloorType, "bRankingRift", self.bRankingRift, "试炼数", #self.RiftChallenges)
  self:PushRiftRankStats()
end

function M:PushRiftRankStats()
  local GameState = self.GameMode and self.GameMode.EMGameState
  if not GameState then
    return
  end
  self.bRankStatsDirty = false
  GameState:SetRiftRankStats(self.TotalDeathCount or 0, self.RankPenaltyTime or 0, self.KillEnemy or 0, self.KillVeteran or 0)
end

function M:InitRiftBaseInfo()
  DebugPrint("RiftComponent:InitRiftBaseInfo 玩法开启")
  self:StartRiftMainTimer()
  self:InitRiftChallengeStates()
  self:StartRiftChallengeTick()
  self:EnterRoom(0)
  self.GameMode:AddDungeonEvent("RiftScoreStage")
end

function M:StartRiftMainTimer()
  if self.bRiftMainTimerStarted then
    return
  end
  if not self.FloorConf then
    DebugPrint("Error RiftComponent:StartRiftMainTimer FloorConf 未就绪，无法开启总计时器")
    return
  end
  self.bRiftMainTimerStarted = true
  local TotalTime = self.FloorConf.CompleteTime
  DebugPrint("RiftComponent:StartRiftMainTimer 开启总计时器 TotalTime", TotalTime)
  self.GameMode:BPAddFlexibleTimer(RiftMainTimerKey, TotalTime, false)
end

function M:BPOnFlexibleTimerEnd_RiftMain()
  DebugPrint("RiftComponent:BPOnFlexibleTimerEnd_RiftMain 计时结束，副本失败")
  self.GameMode:TriggerDungeonFailed()
end

function M:BPOnFlexibleTimerDel_RiftMain(RemainTime)
  DebugPrint("RiftComponent:BPOnFlexibleTimerDel_RiftMain 总计时器已停止，剩余时间", RemainTime)
  if RemainTime and RemainTime >= 0 then
    self:UpdateRiftResult(RemainTime)
  end
end

function M:InitRiftChallengeStates()
  if self.bRiftChallengeInited then
    return
  end
  local Challenges = self.RiftChallenges
  if not Challenges or 0 == #Challenges then
    DebugPrint("RiftComponent:InitRiftChallengeStates 本层无启用试炼 FloorId", self.FloorId)
    return
  end
  local GameState = self.GameMode and self.GameMode.EMGameState
  if not GameState then
    return
  end
  self.bRiftChallengeInited = true
  self.RiftChallengeStates = self.RiftChallengeStates or {}
  local Arr = UE4.TArray(UE4.FRiftChallengeInfo)
  for _, Challenge in ipairs(Challenges) do
    local Info = UE4.FRiftChallengeInfo()
    Info.ChallengeId = Challenge.ChallengeId
    Info.State = CommonConst.DNARiftChallengeState.Pending
    Info.TimerKey = Challenge.ChallengeType == CommonConst.DNARiftChallengeType.Speed and RiftMainTimerKey or ""
    Info.Count = 0
    Arr:Add(Info)
    self.RiftChallengeStates[Challenge.ChallengeId] = CommonConst.DNARiftChallengeState.Pending
  end
  GameState:SetRiftChallenges(Arr)
  DebugPrint("RiftComponent:InitRiftChallengeStates 写入试炼数", #Challenges, "FloorId", self.FloorId)
end

function M:StartRiftChallengeTick()
  if self.bRiftChallengeTickStarted then
    return
  end
  if not self.RiftChallenges or 0 == #self.RiftChallenges then
    return
  end
  self.bRiftChallengeTickStarted = true
  self:AddTimer(1, self.RiftChallengeTick, true, 0, RiftChallengeTickKey)
  DebugPrint("RiftComponent:StartRiftChallengeTick 试炼巡检已启动")
end

function M:StopRiftChallengeTick()
  if not self.bRiftChallengeTickStarted then
    return
  end
  self.bRiftChallengeTickStarted = false
  self:RemoveTimer(RiftChallengeTickKey)
end

function M:RiftChallengeTick()
  self:JudgeRiftChallenges()
end

function M:JudgeRiftChallenges()
  local Challenges = self.RiftChallenges
  local GameMode = self.GameMode
  if not Challenges or 0 == #Challenges or not GameMode then
    return
  end
  local PassedTime = GameMode:BPGetFlexibleTimerPassedTime(RiftMainTimerKey)
  if not PassedTime or PassedTime < 0 then
    PassedTime = nil
  end
  local Conditions = {
    PassedTime = PassedTime,
    DeathCount = self.TotalDeathCount or 0,
    BossDead = self.bRiftFinalBossDead == true
  }
  for _, Challenge in ipairs(Challenges) do
    local State = RiftChallengeConfig.Judge(Challenge, Conditions)
    self:UpdateRiftChallengeState(Challenge.ChallengeId, State)
  end
end

function M:UpdateRiftChallengeState(ChallengeId, State)
  local States = self.RiftChallengeStates
  if not States or States[ChallengeId] == State then
    return
  end
  if States[ChallengeId] == CommonConst.DNARiftChallengeState.Failed then
    return
  end
  local GameState = self.GameMode and self.GameMode.EMGameState
  if not GameState then
    return
  end
  States[ChallengeId] = State
  GameState:UpdateRiftChallengeState(ChallengeId, State)
  DebugPrint("RiftComponent:UpdateRiftChallengeState 试炼状态变化 ChallengeId", ChallengeId, "State", State)
end

function M:UpdateRiftChallengeCount()
  local Challenges = self.RiftChallenges
  local GameState = self.GameMode and self.GameMode.EMGameState
  if not Challenges or not GameState then
    return
  end
  for _, Challenge in ipairs(Challenges) do
    if Challenge.ChallengeType == CommonConst.DNARiftChallengeType.Survival then
      GameState:UpdateRiftChallengeCount(Challenge.ChallengeId, self.TotalDeathCount or 0)
    end
  end
end

function M:IsRankingRift()
  return self.bRankingRift == true
end

function M:OnPlayerDead()
  if self.bRiftDungeonEnded then
    return
  end
  local AliveEids = {}
  for i = 0, self.GameMode:GetPlayerNum() - 1 do
    local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, i)
    if IsValid(Player) then
      AliveEids[Player.Eid] = not Player:IsDead()
    end
  end
  local RevivedEids = {}
  for Eid in pairs(self.DeadPlayerEids) do
    if AliveEids[Eid] then
      RevivedEids[#RevivedEids + 1] = Eid
    end
  end
  for _, Eid in ipairs(RevivedEids) do
    self.DeadPlayerEids[Eid] = nil
    DebugPrint("RiftComponent:OnPlayerDead 漏掉复活事件，补结算 Eid", Eid)
    if self:IsRankingRift() then
      self:ApplyRankDeathPenalty()
    end
  end
  local bDeathAdded = false
  for Eid, IsAlive in pairs(AliveEids) do
    if not IsAlive and not self.DeadPlayerEids[Eid] then
      self.DeadPlayerEids[Eid] = true
      self.TotalDeathCount = (self.TotalDeathCount or 0) + 1
      bDeathAdded = true
      DebugPrint("RiftComponent:OnPlayerDead 玩家倒地 Eid", Eid, "全队死亡次数", self.TotalDeathCount)
    end
  end
  if bDeathAdded then
    self:UpdateRiftChallengeCount()
    self:JudgeRiftChallenges()
    self:PushRiftRankStats()
  end
end

function M:OnRiftTeamRecoveryStateChange(Eid, State, PrevState)
  if self.bRiftDungeonEnded then
    return
  end
  if State ~= UE4.ETeamRecoveryState.Alive then
    return
  end
  self:OnRiftPlayerRevived(Eid)
end

function M:OnRiftCharRecover(Eid)
  if self.bRiftDungeonEnded then
    return
  end
  self:OnRiftPlayerRevived(Eid)
end

function M:OnRiftPlayerRevived(Eid)
  if not self.DeadPlayerEids[Eid] then
    return
  end
  self.DeadPlayerEids[Eid] = nil
  DebugPrint("RiftComponent:OnRiftPlayerRevived 玩家复活 Eid", Eid)
  if self:IsRankingRift() then
    self:ApplyRankDeathPenalty()
  end
end

function M:ApplyRankDeathPenalty()
  local DeathCount = (self.RankDeathCount or 0) + 1
  self.RankDeathCount = DeathCount
  local RiftGlobal = DataMgr.RiftGlobal
  local InitialPenalty = RiftGlobal.RiftRankDeathInitialPenalty.ConstantValue
  local AddPenalty = RiftGlobal.RiftRankDeathPenalty.ConstantValue
  local DeductTime = InitialPenalty + (DeathCount - 1) * AddPenalty
  DebugPrint("RiftComponent:ApplyRankDeathPenalty 第", DeathCount, "次死亡，扣除剩余时间", DeductTime)
  self.GameMode:BPModifyFlexibleTimerRemainTime(RiftMainTimerKey, -DeductTime)
  self.RankPenaltyTime = (self.RankPenaltyTime or 0) + DeductTime
  self:PushRiftRankStats()
end

function M:PauseMainTimer(IsPaused)
  local GameMode = self.GameMode
  if not GameMode then
    return
  end
  local RemainTime = GameMode:BPGetFlexibleTimerRemainTime(RiftMainTimerKey)
  if not RemainTime or RemainTime < 0 then
    DebugPrint("RiftComponent:PauseMainTimer 主定时器不存在，忽略 IsPaused", IsPaused)
    return
  end
  if IsPaused then
    GameMode:BPPauseFlexibleTimer(RiftMainTimerKey)
  else
    GameMode:BPResumeFlexibleTimer(RiftMainTimerKey)
  end
  DebugPrint("RiftComponent:PauseMainTimer IsPaused", IsPaused, "RemainTime", RemainTime)
end

function M:OnRiftFinalBossDead()
  if self.bRiftFinalBossDead then
    return
  end
  self.bRiftFinalBossDead = true
  DebugPrint("RiftComponent:OnRiftFinalBossDead 击杀最终 Boss，停止巡检与总计时器")
  self:JudgeRiftChallenges()
  self:StopRiftChallengeTick()
  self.GameMode:RemoveDungeonEvent("RiftBossStage")
  if self.bRiftMainTimerStarted then
    self.GameMode:BPDelFlexibleTimer(RiftMainTimerKey)
  else
    DebugPrint("Error RiftComponent:OnRiftFinalBossDead 总计时器未开启，RawTimeRemain 可能为空")
  end
end

function M:EnterRoom(RoomId)
  if self.bRiftTotalReached then
    DebugPrint("RiftComponent:EnterRoom 总分已达成，忽略房间激活 RoomId", RoomId)
    return
  end
  self.CurrentRoomId = RoomId
  DebugPrint("RiftComponent:EnterRoom 进入房间 RoomId", RoomId)
  self.GameMode:TriggerRiftRoomActive(tostring(RoomId))
end

function M:OnTriggerAOIBase(TriggerEventId, TriggerBase, EMActorEid, TriggerType)
  if "BeginOverlap" ~= TriggerType then
    return
  end
  if not self.FloorConf or self.bRiftDungeonEnded or self.bRiftTotalReached then
    return
  end
  local BoxKey = TriggerBase and TriggerBase.Eid or TriggerEventId
  if not BoxKey then
    DebugPrint("Error RiftComponent:OnTriggerAOIBase 取不到触发盒标识，忽略 TriggerEventId", TriggerEventId)
    return
  end
  if self.TriggeredBoxEids[BoxKey] then
    DebugPrint("RiftComponent:OnTriggerAOIBase 触发盒已触发过，忽略 BoxKey", BoxKey)
    return
  end
  self.TriggeredBoxEids[BoxKey] = true
  DebugPrint("RiftComponent:OnTriggerAOIBase 触发盒触发 BoxKey", BoxKey, "TriggerEventId", TriggerEventId, "EMActorEid", EMActorEid, "TriggerType", TriggerType)
  local RoomId = self.CurrentRoomId
  if IsDedicatedServer(self) then
    local Score = self.RiftScore
    local PreviousRoomScore = Score.RoomScore
    local Accepted, ResetChanged = Score:BeginRoom(RoomId)
    if not Accepted then
      self.TriggeredBoxEids[BoxKey] = nil
      ServerPrint("RiftComponent:拒绝启动计分段", RoomId, Score.RoomId, Score.RoomReached, Score.TotalReached)
      return
    end
    if ResetChanged then
      ServerPrint("RiftComponent:启动计分段", RoomId, "PreviousRoomScore", PreviousRoomScore, "TotalScore", Score.TotalScore)
      self:OnRiftProgressChange(Score.TotalScore, Score.RoomScore, Score.TotalReached, false, false)
    end
    self:ActiveRoomMonsterSpawn()
    return
  end
  local RunId = self.RiftRunId
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    self.TriggeredBoxEids[BoxKey] = nil
    return
  end
  Avatar:CallServer("ClientStartRiftRoom", function(Ret)
    if not self.FloorConf or self.bRiftDungeonEnded or self.bRiftTotalReached or self.RiftRunId ~= RunId or self.CurrentRoomId ~= RoomId then
      return
    end
    if Ret ~= ErrorCode.RET_SUCCESS then
      self.TriggeredBoxEids[BoxKey] = nil
      ServerPrint("RiftComponent:主服拒绝启动计分段", RunId, RoomId, Ret)
      return
    end
    self:ActiveRoomMonsterSpawn()
  end, RunId, RoomId)
end

function M:ActiveRoomMonsterSpawn()
  local FloorConf = self.FloorConf
  local SpawnIdArray = TArray(0)
  local RoomId = self.CurrentRoomId or 0
  self.RoomSpawnIds = self.RoomSpawnIds or {}
  local RoomSpawnIds = self.RoomSpawnIds[RoomId]
  if not RoomSpawnIds then
    RoomSpawnIds = {}
    self.RoomSpawnIds[RoomId] = RoomSpawnIds
  end
  self.AllSpawnIds = self.AllSpawnIds or {}
  local NormalSpawn = FloorConf.NormalMonsterSpawn
  if NormalSpawn and #NormalSpawn > 0 then
    local NormalId = NormalSpawn[math.random(#NormalSpawn)]
    SpawnIdArray:Add(NormalId)
    RoomSpawnIds[NormalId] = true
    self.AllSpawnIds[NormalId] = true
    DebugPrint("RiftComponent:ActiveRoomMonsterSpawn 普通怪刷怪规则 RoomId", RoomId, "SpawnId", NormalId)
  end
  local EliteSpawn = FloorConf.EliteMonsterSpawn
  if EliteSpawn and #EliteSpawn > 0 then
    local EliteId = EliteSpawn[math.random(#EliteSpawn)]
    SpawnIdArray:Add(EliteId)
    RoomSpawnIds[EliteId] = true
    self.AllSpawnIds[EliteId] = true
    DebugPrint("RiftComponent:ActiveRoomMonsterSpawn 精英怪刷怪规则 RoomId", RoomId, "SpawnId", EliteId)
  end
  if 0 == SpawnIdArray:Length() then
    DebugPrint("RiftComponent:ActiveRoomMonsterSpawn 无可用刷怪规则")
    return
  end
  self.GameMode:TriggerCreateMonsterSpawn(SpawnIdArray)
end

function M:StopRoomMonsterSpawn(RoomId)
  RoomId = RoomId or self.CurrentRoomId or 0
  local RoomSpawnIds = self.RoomSpawnIds and self.RoomSpawnIds[RoomId]
  if not RoomSpawnIds then
    return
  end
  self.RoomSpawnIds[RoomId] = nil
  local SpawnIdArray = TArray(0)
  for SpawnId in pairs(RoomSpawnIds) do
    SpawnIdArray:Add(SpawnId)
  end
  if 0 == SpawnIdArray:Length() then
    return
  end
  DebugPrint("RiftComponent:StopRoomMonsterSpawn 停止房间刷怪规则 RoomId", RoomId)
  self.GameMode:TriggerDestoryMonsterSpawn(SpawnIdArray)
end

function M:DestroyAllRiftMonsters()
  self:StopRoomMonsterSpawn(self.CurrentRoomId or 0)
  local AllSpawnIds = self.AllSpawnIds
  if not AllSpawnIds then
    return
  end
  local SpawnIdArray = TArray(0)
  for SpawnId in pairs(AllSpawnIds) do
    SpawnIdArray:Add(SpawnId)
  end
  self.AllSpawnIds = nil
  if 0 == SpawnIdArray:Length() then
    return
  end
  DebugPrint("RiftComponent:DestroyAllRiftMonsters 销毁规则刷出的全部动态怪，规则数", SpawnIdArray:Length())
  self.GameMode:DestroyMonsterByUnitSpawnId(SpawnIdArray, false)
end

function M:OnRiftRoomReached()
  local RoomId = self.CurrentRoomId or 0
  DebugPrint("RiftComponent:OnRiftRoomReached 房间达标 RoomId", RoomId)
  self:StopRoomMonsterSpawn(RoomId)
  self.GameMode:TriggerRiftRoomEnd(tostring(RoomId))
  self.GameMode:NotifyClientShowDungeonToast("UI_Rift_NextAreaUnlock", 2, EToastType.Story)
  self:EnterRoom(RoomId + 1)
end

function M:OnRiftTotalReached()
  DebugPrint("RiftComponent:OnRiftTotalReached 总分首次达标，停刷怪并清场")
  self.bRiftTotalReached = true
  self:DestroyAllRiftMonsters()
  self:RandomRiftBossUnitId()
  self.GameMode:TriggerGameModeEvent("Event_OnRiftTotalReached")
end

function M:RandomRiftBossUnitId()
  local BossUnitIds = self.FloorConf and self.FloorConf.BossUnitId
  if not BossUnitIds or #BossUnitIds <= 0 then
    DebugPrint("Error RiftComponent:RandomRiftBossUnitId 最终 Boss 未配置，RiftFloor.BossUnitId 为空", "FloorId", self.FloorId, "BossUnitId", BossUnitIds)
    return
  end
  local BossUnitId = BossUnitIds[math.random(#BossUnitIds)]
  local GameState = self.GameMode.EMGameState
  local Creator = GameState:GetStaticCreatorInfo(RiftBossCreatorId)
  if not Creator then
    DebugPrint("Error RiftComponent:RandomRiftBossUnitId 未找到最终 Boss 静态点 CreatorId", RiftBossCreatorId)
    return
  end
  Creator.UnitId = BossUnitId
  DebugPrint("RiftComponent:RandomRiftBossUnitId 已随机最终 Boss 静态点 UnitId", BossUnitId)
end

function M:OnStaticCreatorEvent(EventName, Eid, UnitId, UnitType, CreatorId)
  if EventName ~= RiftBossEventName then
    return
  end
  DebugPrint("RiftComponent:OnStaticCreatorEvent 最终 Boss 静态点已激活 Eid", Eid, "UnitId", UnitId, "UnitType", UnitType, "CreatorId", CreatorId)
  self.GameMode:RemoveDungeonEvent("RiftScoreStage")
  self.GameMode:AddDungeonEvent("RiftBossStage")
end

function M:OnUnitDeadEvent(MonsterC, KillMineRoleEid, KillMineSkillId, DeathReason)
  self:CountRiftKill(MonsterC)
  if not (self.RiftScore and IsValid(MonsterC)) or not MonsterC:IsRealMonster() then
    return
  end
  local MonsterData = DataMgr.Monster[MonsterC.UnitId]
  if not MonsterData then
    return
  end
  local Score = self.RiftScore
  local Accepted, RoomJustReached, TotalJustReached = Score:AddKill(MonsterData.GamePlayTags, MonsterC:IsSummonMonster())
  if not Accepted then
    return
  end
  self:OnRiftProgressChange(Score.TotalScore, Score.RoomScore, Score.TotalReached, RoomJustReached, TotalJustReached)
end

function M:CountRiftKill(MonsterC)
  if not IsValid(MonsterC) or not MonsterC:IsRealMonster() then
    return
  end
  if MonsterC.IsSummonMonster and MonsterC:IsSummonMonster() then
    return
  end
  local MonsterData = DataMgr.Monster and DataMgr.Monster[MonsterC.UnitId]
  if not MonsterData then
    return
  end
  self.KillEnemy = (self.KillEnemy or 0) + 1
  if M.IsVeteranMonster(MonsterData.GamePlayTags) then
    self.KillVeteran = (self.KillVeteran or 0) + 1
  end
  self:MarkRiftRankStatsDirty()
end

function M:MarkRiftRankStatsDirty()
  self.bRankStatsDirty = true
  if self.bRankStatsFlushTimerStarted then
    return
  end
  self.bRankStatsFlushTimerStarted = true
  self:AddTimer(RiftRankStatsFlushInterval, self.FlushRiftRankStats, true, 0, RiftRankStatsFlushKey)
end

function M:FlushRiftRankStats()
  if not self.bRankStatsDirty then
    self:StopRiftRankStatsFlush()
    return
  end
  self:PushRiftRankStats()
end

function M:StopRiftRankStatsFlush()
  if not self.bRankStatsFlushTimerStarted then
    return
  end
  self.bRankStatsFlushTimerStarted = false
  self:RemoveTimer(RiftRankStatsFlushKey)
end

function M.IsVeteranMonster(GamePlayTags)
  local Strong = CommonConst.DNARiftMonsterTag.Strong
  local Elite = CommonConst.DNARiftMonsterTag.Elite
  for _, Tag in ipairs(GamePlayTags or {}) do
    if string.sub(Tag, 1, #Strong) == Strong or Tag == Elite then
      return true
    end
  end
  return false
end

function M:OnRiftProgressChange(TotalScore, RoomScore, TotalReached, RoomJustReached, TotalJustReached)
  self.GameMode.EMGameState:SetRiftProgress(TotalScore, RoomScore)
  if TotalJustReached then
    self:OnRiftTotalReached()
  end
  if RoomJustReached then
    self:OnRiftRoomReached()
  end
end

function M:OnRepRiftProgressMessage(MessageName, tbl)
  if MessageName ~= CommonConst.DungeonSyncMsg.RiftProgressUpdate then
    return
  end
  self:OnRiftProgressChange(tbl.TotalScore, tbl.RoomScore, tbl.TotalReached, tbl.RoomJustReached, tbl.TotalJustReached)
end

function M:UpdateRiftResult(RawTimeRemain)
  self.RawTimeRemain = RawTimeRemain
end

function M:CustomFinishInfo(AvatarStr, IsWin)
  if not IsWin then
    return {}
  end
  return {
    RawTimeRemain = self.RawTimeRemain,
    DeathCount = self.TotalDeathCount or 0
  }
end

function M:TriggerRiftOnEnd()
  self.RiftScore = nil
  self.bRiftDungeonEnded = true
  self:StopRiftChallengeTick()
  if self.bRankStatsDirty then
    self:PushRiftRankStats()
  end
  self:StopRiftRankStatsFlush()
end

function M:ReceiveEndPlay()
  EventManager:RemoveEvent(EventID.OnRepClientDungeonMessage, self)
  EventManager:RemoveEvent(EventID.OnTeamRecoveryStateChange, self)
  EventManager:RemoveEvent(EventID.CharRecover, self)
  self:StopRiftChallengeTick()
  self:StopRiftRankStatsFlush()
  self.RiftScore = nil
  self.RawTimeRemain = nil
  self.RiftRunId = nil
  self.FloorConf = nil
  self.RiftChallenges = nil
  self.RiftChallengeStates = nil
  self.TotalDeathCount = nil
  self.RankPenaltyTime = nil
  self.KillEnemy = nil
  self.KillVeteran = nil
  self.bRankStatsDirty = nil
  self.TriggeredBoxEids = nil
  self.DeadPlayerEids = nil
  self.RoomSpawnIds = nil
  self.AllSpawnIds = nil
  self.GameMode = nil
end

return M
