local CommonConst = require("CommonConst")
local RiftChallengeConfig = require("BluePrints.Common.RiftChallengeConfig")
local ChallengeType = CommonConst.DNARiftChallengeType
local ChallengeState = CommonConst.DNARiftChallengeState
local FloorType = CommonConst.DNARiftFloorType
local M = {}
M.ShowPage = {Material = 0, Ranking = 1}
M.InputPage = {Keyboard = 0, Gamepad = 1}
M.FoldActionName = "SwitchMovement"
M.FoldGamepadActionName = "GamepadOpenSystem"
M.FoldGamepadImg = "Right"
M.FoldIconPage = {Folded = 1, Expanded = 0}

function M.GetFoldKeyText()
  local KeyData = DataMgr and DataMgr.KeyboardMap and DataMgr.KeyboardMap[M.FoldActionName]
  return KeyData and KeyData.Key or ""
end

M.MainTimerKey = "RiftMain"
M.TrialTickInterval = 0.5
M.TrialTickKey = "RiftHudTrialTick"
M.TextKeys = {
  HudTitleMaterial = "UI_Rift_MaterialRiftName_2",
  HudTitleRank = "UI_Rift_RankRiftName_2",
  TrialTitle = "UI_Rift_TrialTitle",
  TrialRewardLabel = "UI_Rift_TrialRewardLabel",
  SurvivalNoDeathTip = "UI_Rift_SurvivalTrialNoDeathTip",
  Expand = "UI_CTL_Expand",
  Fold = "UI_CTL_Fold",
  DataTitle = "UI_Rift_DataTitle",
  DeathCount = "UI_Rift_DeathCount",
  PenaltyTime = "UI_Rift_PenaltyTime",
  KillEnemy = "UI_Rift_KillEnemy",
  KillVeteran = "UI_Rift_KillVeteran",
  ScoreRate = "UI_Rift_ScoreRate",
  ScoreRateUnit = "UI_Rift_ScoreRateUnit",
  HourMinuteSecond = "UI_ActionPoint_HourMinuteSecond",
  MinuteSecond = "UI_ActionPoint_MinuteSecond",
  GoNextArea = "UI_Rift_GoNextArea",
  UnlockNextAreaProgress = "UI_Rift_UnlockNextAreaProgress",
  AllUnlocked = "UI_Rift_AllUnlocked"
}
M.TimeUnknown = "--:--"

function M.Text(Key)
  if not Key or "" == Key then
    return ""
  end
  if not GText then
    return Key
  end
  return GText(Key) or ""
end

function M.GetGameState(Object)
  local Target = Object or GWorld and GWorld.GameInstance
  if not (Target and UE4) or not UE4.UGameplayStatics then
    return nil
  end
  return UE4.UGameplayStatics.GetGameState(Target)
end

function M.GetFloorId(Widget)
  local GameState = M.GetGameState(Widget)
  local FloorId = GameState and GameState.RiftFloorId or 0
  return FloorId or 0
end

local FloorConfCache = {}

function M.GetFloorConf(FloorId)
  if not FloorId or FloorId <= 0 then
    return nil
  end
  local Cached = FloorConfCache[FloorId]
  if nil ~= Cached then
    return Cached or nil
  end
  local Conf = DataMgr and DataMgr.RiftFloor and DataMgr.RiftFloor[FloorId] or nil
  FloorConfCache[FloorId] = Conf or false
  return Conf
end

function M.GetScoreRuleId(DungeonId, FloorId)
  if not DungeonId or not FloorId then
    return nil
  end
  local FloorConf = M.GetFloorConf(FloorId)
  if not FloorConf then
    return nil
  end
  local DungeonIds = FloorConf.DungeonID
  local ScoreRules = FloorConf.ScoreRule
  if type(DungeonIds) ~= "table" or type(ScoreRules) ~= "table" then
    return nil
  end
  for Index, Candidate in ipairs(DungeonIds) do
    if Candidate == DungeonId then
      return ScoreRules[Index]
    end
  end
  return nil
end

function M.GetScoreThreshold(DungeonId, FloorId)
  local ScoreRuleId = M.GetScoreRuleId(DungeonId, FloorId)
  if not ScoreRuleId then
    return nil
  end
  local ScoreData = DataMgr and DataMgr.RiftMonsterScore and DataMgr.RiftMonsterScore[ScoreRuleId]
  if not ScoreData then
    return nil
  end
  return ScoreData.SegmentScoreThreshold, ScoreData.TotalScoreThreshold, ScoreRuleId
end

function M.IsMaterialRift(FloorConf)
  return nil ~= FloorConf and FloorConf.FloorType == FloorType.Material
end

function M.IsRankingRift(FloorConf)
  return nil ~= FloorConf and FloorConf.FloorType == FloorType.Ranking
end

function M.GetChallengeConf(ChallengeId)
  if not ChallengeId then
    return nil
  end
  return DataMgr and DataMgr.RiftChallenge and DataMgr.RiftChallenge[ChallengeId] or nil
end

function M.ReadDynamicStates(GameState)
  local Result = {}
  local Infos = GameState and GameState.RiftChallenges
  if not Infos then
    return Result
  end
  local Num = Infos.Num and Infos:Num() or 0
  for i = 1, Num do
    local Info = Infos[i]
    if Info then
      Result[Info.ChallengeId] = {
        State = Info.State or ChallengeState.Pending,
        Count = Info.Count or 0,
        TimerKey = Info.TimerKey
      }
    end
  end
  return Result
end

function M.BuildTrialList(FloorConf, GameState)
  local List = {}
  if not FloorConf then
    return List
  end
  local Statics = RiftChallengeConfig.Parse(FloorConf)
  if 0 == #Statics then
    return List
  end
  local Dynamics = M.ReadDynamicStates(GameState)
  for _, Static in ipairs(Statics) do
    local Dynamic = Dynamics[Static.ChallengeId]
    local Conf = M.GetChallengeConf(Static.ChallengeId)
    local TimerKey = Dynamic and Dynamic.TimerKey or ""
    if (not TimerKey or "" == TimerKey) and Static.ChallengeType == ChallengeType.Speed then
      TimerKey = M.MainTimerKey
    end
    List[#List + 1] = {
      ChallengeId = Static.ChallengeId,
      ChallengeType = Static.ChallengeType,
      Param = Static.Param or 0,
      State = Dynamic and Dynamic.State or ChallengeState.Pending,
      Count = Dynamic and Dynamic.Count or 0,
      TimerKey = TimerKey,
      TitleKey = Conf and Conf.Title or nil,
      DescKey = Conf and Conf.DetailDesc or nil,
      IconPath = Conf and Conf.Icon or nil
    }
  end
  return List
end

function M.CountFinished(List)
  local Finished, Total = 0, 0
  for _, Item in ipairs(List or {}) do
    Total = Total + 1
    if Item.State == ChallengeState.Success then
      Finished = Finished + 1
    end
  end
  return Finished, Total
end

function M.HasPendingSpeedTrial(List)
  for _, Item in ipairs(List or {}) do
    if Item.ChallengeType == ChallengeType.Speed and Item.State == ChallengeState.Pending then
      return true
    end
  end
  return false
end

function M.FormatSeconds(Seconds)
  local Sec = math.max(0, math.floor(tonumber(Seconds) or 0))
  return string.format("%02d:%02d", math.floor(Sec / 60), Sec % 60)
end

function M.GetRemainTime(TimerKey)
  if not TimerKey or "" == TimerKey then
    return nil
  end
  if not CommonUtils then
    return nil
  end
  if CommonUtils.HasFlexibleTimer and not CommonUtils.HasFlexibleTimer(TimerKey) then
    return nil
  end
  if not CommonUtils.GetFlexibleTimerRemainTime then
    return nil
  end
  return CommonUtils.GetFlexibleTimerRemainTime(TimerKey)
end

function M.GetElapsedTime(TimerKey)
  if not TimerKey or "" == TimerKey then
    return nil
  end
  if not CommonUtils then
    return nil
  end
  if CommonUtils.HasFlexibleTimer and not CommonUtils.HasFlexibleTimer(TimerKey) then
    return nil
  end
  if CommonUtils.GetFlexibleTimerPassedTime then
    return math.max(0, CommonUtils.GetFlexibleTimerPassedTime(TimerKey) or 0)
  end
  local Remain = M.GetRemainTime(TimerKey)
  local Total = CommonUtils.GetFlexibleTimerTotalTime and CommonUtils.GetFlexibleTimerTotalTime(TimerKey)
  if nil == Remain or not Total then
    return nil
  end
  return math.max(0, Total - Remain)
end

function M.GetSpeedTrialRemain(Item)
  if not Item then
    return nil
  end
  local Elapsed = M.GetElapsedTime(M.MainTimerKey)
  if nil == Elapsed then
    return nil
  end
  return math.max(0, (Item.Param or 0) - Elapsed)
end

function M.BuildProgressText(Item)
  if not Item then
    return ""
  end
  if Item.ChallengeType == ChallengeType.Survival then
    return M.Text(M.TextKeys.SurvivalNoDeathTip)
  end
  if Item.ChallengeType == ChallengeType.Speed then
    local Remain = M.GetSpeedTrialRemain(Item)
    if nil == Remain then
      return M.TimeUnknown
    end
    return M.FormatSeconds(Remain)
  end
  return string.format("%d/%d", Item.Count or 0, Item.Param or 0)
end

function M.BuildProgressPercent(Item)
  if not Item then
    return nil
  end
  local Percent
  if Item.ChallengeType == ChallengeType.Speed then
    local Param = Item.Param or 0
    local Remain = M.GetSpeedTrialRemain(Item)
    if nil == Remain or Param <= 0 then
      return nil
    end
    Percent = (Param - Remain) / Param
  else
    local Param = Item.Param or 0
    if Param <= 0 then
      return nil
    end
    Percent = (Item.Count or 0) / Param
  end
  return math.max(0, math.min(1, Percent))
end

function M.BuildFloorTitle(FloorConf)
  if not FloorConf then
    return ""
  end
  local IsRanking = M.IsRankingRift(FloorConf)
  local TitleKey = IsRanking and M.TextKeys.HudTitleRank or M.TextKeys.HudTitleMaterial
  return (string.gsub(M.Text(TitleKey), "%%d", tostring(FloorConf.Floor or 0)))
end

function M.BuildHeaderText()
  return M.Text(M.TextKeys.TrialTitle)
end

function M.BuildFoldHintText(bFolded)
  return M.Text(bFolded and M.TextKeys.Expand or M.TextKeys.Fold)
end

function M.BuildTrialNameText(Item)
  if not Item then
    return ""
  end
  return M.Text(Item.TitleKey)
end

function M.BuildRewardText(Item)
  if not Item then
    return ""
  end
  local Desc = M.Text(Item.DescKey)
  if "" == Desc then
    return ""
  end
  if string.find(Desc, "%%s", 1, false) then
    return string.format(Desc, M.FormatSeconds(Item.Param))
  end
  return Desc
end

function M.GetRankStats(GameState)
  local Stats = GameState and GameState.RiftRankStats
  return {
    DeathCount = Stats and Stats.DeathCount or 0,
    PenaltyTime = Stats and Stats.PenaltyTime or 0,
    KillEnemy = Stats and Stats.KillEnemy or 0,
    KillVeteran = Stats and Stats.KillVeteran or 0
  }
end

function M.FormatPenaltyTime(Seconds)
  local Total = math.max(0, math.floor((tonumber(Seconds) or 0) + 0.5))
  local Hour = math.floor(Total / 3600)
  local Minute = math.floor(Total % 3600 / 60)
  local Second = Total % 60
  if Hour > 0 then
    return string.format(M.Text(M.TextKeys.HourMinuteSecond), Hour, Minute, Second)
  end
  return string.format(M.Text(M.TextKeys.MinuteSecond), Minute, Second)
end

function M.BuildScoreRate(TotalScore, Elapsed)
  if not Elapsed or Elapsed <= 0 then
    return nil
  end
  return math.floor((TotalScore or 0) / Elapsed + 0.5)
end

function M.FormatScoreRate(TotalScore, Elapsed)
  local Rate = M.BuildScoreRate(TotalScore, Elapsed) or 0
  local UnitKey = M.TextKeys.ScoreRateUnit
  local Unit = M.Text(UnitKey)
  if Unit == UnitKey then
    Unit = ""
  end
  return string.format("%d%s", Rate, Unit)
end

function M.BuildRankingRows(GameState)
  local Stats = M.GetRankStats(GameState)
  local TotalScore = GameState and GameState.RiftProgress and GameState.RiftProgress.TotalScore or 0
  local Elapsed = M.GetElapsedTime(M.MainTimerKey)
  local Rows = {
    {
      M.TextKeys.DeathCount,
      tostring(Stats.DeathCount)
    },
    {
      M.TextKeys.PenaltyTime,
      M.FormatPenaltyTime(Stats.PenaltyTime)
    },
    {
      M.TextKeys.KillEnemy,
      tostring(Stats.KillEnemy)
    },
    {
      M.TextKeys.KillVeteran,
      tostring(Stats.KillVeteran)
    },
    {
      M.TextKeys.ScoreRate,
      M.FormatScoreRate(TotalScore, Elapsed)
    }
  }
  local Result = {}
  for Index, Row in ipairs(Rows) do
    Result[Index] = {
      Index = Index,
      Text_Name = M.Text(Row[1]),
      Text_Data = Row[2]
    }
  end
  return Result
end

function M.BuildRankingTitle()
  return M.Text(M.TextKeys.DataTitle)
end

M.UnlockAreaState = {
  Waiting = 1,
  Progress = 2,
  AllUnlocked = 3
}

function M.HasAreaStartGuide(GameState)
  local Eids = GameState and GameState.GuideEids
  local Items = Eids and Eids.Items
  if not Items then
    return false
  end
  return Items:Num() > 0
end

function M.GetUnlockAreaProgress(FloorConf, GameState)
  if not FloorConf then
    return nil, 0
  end
  local DungeonId = GameState and GameState.DungeonId
  local FloorId = GameState and GameState.RiftFloorId
  local SegmentThreshold, TotalThreshold = M.GetScoreThreshold(DungeonId, FloorId)
  if not SegmentThreshold or SegmentThreshold <= 0 then
    return nil, 0
  end
  local Progress = GameState and GameState.RiftProgress
  local TotalScore = Progress and Progress.TotalScore or 0
  local RoomScore = Progress and Progress.RoomScore or 0
  if TotalThreshold and TotalThreshold > 0 and TotalThreshold <= TotalScore then
    return M.UnlockAreaState.AllUnlocked, 1
  end
  if M.HasAreaStartGuide(GameState) then
    return M.UnlockAreaState.Waiting, 0
  end
  return M.UnlockAreaState.Progress, math.max(0, math.min(1, RoomScore / SegmentThreshold))
end

function M.FormatPercent(Percent)
  local Value = math.max(0, math.min(1, tonumber(Percent) or 0)) * 100
  return string.format("%.1f%%", Value)
end

function M.BuildUnlockAreaText(State, Percent)
  if State == M.UnlockAreaState.AllUnlocked then
    return M.Text(M.TextKeys.AllUnlocked)
  end
  if State == M.UnlockAreaState.Progress then
    return (string.gsub(M.Text(M.TextKeys.UnlockNextAreaProgress), "%%s", function()
      return M.FormatPercent(Percent)
    end))
  end
  if State == M.UnlockAreaState.Waiting then
    return M.Text(M.TextKeys.GoNextArea)
  end
  return ""
end

function M.BuildTrialItemData(Item)
  if not Item then
    return nil
  end
  return {
    ChallengeId = Item.ChallengeId,
    IconPath = Item.IconPath,
    Text_Target = M.BuildTrialNameText(Item),
    Text_Progress = M.BuildProgressText(Item),
    Text_Complete = M.Text(M.TextKeys.TrialRewardLabel),
    Text_Reward = M.BuildRewardText(Item),
    State = Item.State or ChallengeState.Pending
  }
end

function M.ClearCache()
  FloorConfCache = {}
end

return M
