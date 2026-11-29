require("UnLua")
local ItemUtils = require("Utils.ItemUtils")
local RewardUtils = require("Utils.RewardUtils")
local RiftHudUtils = require("BluePrints.UI.WBP.DNASeasonRift.RiftHudUtils")
local RiftChallengeConfig = require("BluePrints.Common.RiftChallengeConfig")
local RewardBox = require("BluePrints.Client.CustomTypes.SimpleRewardBox")
local SeasonEquipPreview = require("BluePrints.UI.WBP.DNASeasonEquip.DNASeasonEquipPreview")
local M = {}
local UI_NAME = "SeasonAbyssSettlement"
local MAX_CANDIDATE_FLOORS = 10
local AUTO_EXIT_SECONDS = 180
local FLOOR_TYPE = CommonConst.DNARiftFloorType
local RANK_ROW_BY_TYPE = {
  [CommonConst.RiftRankType.Solo] = "Total",
  [CommonConst.RiftRankType.Role] = "RoleGroup"
}
local TEAM_ROW_BY_SUBTYPE = {
  [1] = "TeamTwo",
  [2] = "TeamThree",
  [3] = "TeamFour"
}
local LOG_TAG = "[RiftSettlement] "

local function Log(Fmt, ...)
  local Ok, Text = pcall(string.format, Fmt, ...)
  DebugPrint(LOG_TAG .. (Ok and Text or tostring(Fmt)))
end

local function GetAvatar()
  return GWorld and GWorld:GetAvatar() or nil
end

local function GetUIManager()
  local GameInstance = GWorld and GWorld.GameInstance or nil
  if not GameInstance then
    return nil
  end
  return GameInstance:GetGameUIManager()
end

local function GetSeasonDungeonData()
  local Avatar = GetAvatar()
  local Season = Avatar and Avatar.DNASeason
  return Season and Season.Dungeon or nil
end

local function GetRiftSquadId()
  local Avatar = GetAvatar()
  if not Avatar or not Avatar.DungeonSquad then
    return 0
  end
  return tonumber(Avatar.DungeonSquad[CommonConst.DungeonType.Rift]) or 0
end

local function GetCombatData()
  local GameInstance = GWorld and GWorld.GameInstance or nil
  local CombatData = GameInstance and GameInstance.CombatData
  return type(CombatData) == "table" and CombatData or {}
end

local function GetRiftFloorId(ClientRes)
  local FloorId = tonumber(ClientRes and ClientRes.FloorId)
  return FloorId and FloorId > 0 and FloorId or 0
end

local function BuildRewards(RewardDump, bExtra)
  local Result = {}
  if type(RewardDump) ~= "table" then
    return Result
  end
  SeasonEquipPreview.AppendFromRewardBox(Result, RewardDump, {
    bExtra = true == bExtra
  })
  local RewardTypeConf = DataMgr and DataMgr.RewardType
  if not RewardTypeConf then
    return Result
  end
  local ItemTypes = {}
  for ItemType, Conf in pairs(RewardTypeConf) do
    if Conf.DungeonRewardType then
      ItemTypes[#ItemTypes + 1] = ItemType
    end
  end
  table.sort(ItemTypes)
  for _, ItemType in ipairs(ItemTypes) do
    local Items = RewardDump[ItemType .. "s"]
    local ItemConf = DataMgr[ItemType]
    if type(Items) == "table" and ItemConf then
      local Ids = {}
      for ItemId in pairs(Items) do
        Ids[#Ids + 1] = ItemId
      end
      table.sort(Ids, function(A, B)
        return (tonumber(A) or 0) < (tonumber(B) or 0)
      end)
      for _, ItemId in ipairs(Ids) do
        if ItemConf[ItemId] then
          local Count = Items[ItemId]
          if type(Count) == "table" then
            Count = RewardBox:GetCount(Count)
          end
          Result[#Result + 1] = {
            Id = ItemId,
            Count = tonumber(Count) or 0,
            Icon = ItemUtils.GetItemIconPath(ItemId, ItemType),
            Rarity = ItemUtils.GetItemRarity(ItemId, ItemType),
            ItemType = ItemType,
            bExtra = true == bExtra or nil
          }
        end
      end
    end
  end
  return Result
end

local function MergeRewards(Primary, Extra)
  local Result = {}
  local ByKey = {}
  
  local function Append(Items)
    for _, Item in ipairs(Items) do
      local bInstance = Item.Uid ~= nil
      local Key = bInstance and "Uid|" .. tostring(Item.Uid) or tostring(Item.ItemType) .. "|" .. tostring(Item.Id)
      local Exist = ByKey[Key]
      if Exist and bInstance then
        if Item.bExtra then
          Exist.bExtra = true
        end
      elseif Exist then
        Exist.Count = Exist.Count + Item.Count
        if Item.bExtra then
          Exist.bExtra = true
        end
      else
        local Copy = {
          Id = Item.Id,
          Count = Item.Count,
          Icon = Item.Icon,
          Rarity = Item.Rarity,
          RarityId = Item.RarityId,
          ItemType = Item.ItemType,
          Uid = Item.Uid,
          bExtra = Item.bExtra,
          bIsSpecial = Item.bIsSpecial
        }
        ByKey[Key] = Copy
        Result[#Result + 1] = Copy
      end
    end
  end
  
  Append(Primary)
  Append(Extra)
  RewardUtils:SortByRarity(Result)
  return Result
end

local function BuildTrials(FloorConf, SuccessIds)
  local Result = {}
  if not FloorConf then
    return Result
  end
  local Succeeded = {}
  for _, ChallengeId in ipairs(SuccessIds or {}) do
    Succeeded[ChallengeId] = true
  end
  for _, Challenge in ipairs(RiftChallengeConfig.Parse(FloorConf)) do
    local Conf = RiftHudUtils.GetChallengeConf(Challenge.ChallengeId)
    Result[#Result + 1] = {
      IconPath = Conf and Conf.Icon or nil,
      Name = RiftHudUtils.BuildTrialNameText({
        TitleKey = Conf and Conf.Title or nil
      }),
      bSuccess = true == Succeeded[Challenge.ChallengeId]
    }
  end
  return Result
end

local function BuildRank(RankInfo)
  local Rank = {}
  local RankConf = DataMgr and DataMgr.RiftRankConfig
  if type(RankInfo) ~= "table" or not RankConf then
    return Rank
  end
  for ConfigId, Value in pairs(RankInfo) do
    local Num = tonumber(Value)
    Num = Num and math.floor(Num)
    local Cfg = RankConf[tonumber(ConfigId) or ConfigId]
    if Num and Num > 0 and Cfg then
      local RowKey = RANK_ROW_BY_TYPE[Cfg.RankType]
      if not RowKey and Cfg.RankType == CommonConst.RiftRankType.Team then
        RowKey = TEAM_ROW_BY_SUBTYPE[tonumber(Cfg.RankSubType)]
      end
      if RowKey and nil == Rank[RowKey] then
        Rank[RowKey] = Num
      end
    end
  end
  return Rank
end

local function GetRankCache(ClientRes)
  local Avatar = GetAvatar()
  local Cache = Avatar and Avatar.RiftRankResult
  if type(Cache) ~= "table" then
    return nil
  end
  local RunId = ClientRes and ClientRes.SeasonDungeon and ClientRes.SeasonDungeon.RunId
  if not RunId or Cache.RunId ~= RunId then
    return nil
  end
  return Cache
end

local function CollectRank(ClientRes)
  local Rank = BuildRank(ClientRes and ClientRes.RankInfo)
  local Cache = GetRankCache(ClientRes)
  if Cache then
    for RowKey, Num in pairs(BuildRank(Cache.RankInfo)) do
      Rank[RowKey] = Num
    end
  end
  return Rank
end

local function FormatRankLog(Rank)
  local Order = {
    {"Total", "总榜"},
    {"RoleGroup", "分组"},
    {"TeamTwo", "二人"},
    {"TeamThree", "三人"},
    {"TeamFour", "四人"}
  }
  local Parts = {}
  for _, Item in ipairs(Order) do
    local Num = Rank and Rank[Item[1]]
    if Num then
      Parts[#Parts + 1] = string.format("%s=%d", Item[2], Num)
    end
  end
  return #Parts > 0 and table.concat(Parts, " ") or "无"
end

local FAIL_TIPS = {
  "Raid_Season_Rift_Lost_Tips1",
  "Raid_Season_Rift_Lost_Tips2",
  "Raid_Season_Rift_Lost_Tips3",
  "Raid_Season_Rift_Lost_Tips4"
}

local function BuildFailTips(bSuccess)
  if bSuccess then
    return nil
  end
  local Tips = {}
  for _, TextKey in ipairs(FAIL_TIPS) do
    Tips[#Tips + 1] = GText(TextKey)
  end
  return Tips
end

local function BuildStats(ClientRes, DungeonId, FloorId, Seconds)
  local CombatData = GetCombatData()
  local TotalScore = tonumber(ClientRes.TotalScore) or tonumber(CombatData.RiftTotalScore)
  if not TotalScore then
    local _, TotalThreshold = RiftHudUtils.GetScoreThreshold(DungeonId, FloorId)
    TotalScore = tonumber(TotalThreshold)
  end
  local SecondsNum = tonumber(Seconds)
  local ScorePerSec
  if TotalScore and SecondsNum and SecondsNum > 0 then
    ScorePerSec = math.floor(TotalScore / SecondsNum + 0.5)
  end
  return {
    Death = tonumber(ClientRes.DeathCount),
    Kill = tonumber(CombatData.RiftKillEnemy),
    ScorePerSec = ScorePerSec
  }
end

local function GetTeamSize(CombatData)
  local TeamInfo = CombatData.TempTeamInfo
  if type(TeamInfo) ~= "table" then
    return 1
  end
  local Count = 0
  for _ in pairs(TeamInfo) do
    Count = Count + 1
  end
  return math.max(1, Count)
end

local function BuildUnlockCount(FloorConf, CombatData)
  if not FloorConf or FloorConf.FloorType ~= FLOOR_TYPE.Material then
    return 0
  end
  local SeasonDungeon = GetSeasonDungeonData()
  if not SeasonDungeon then
    return 0
  end
  local Current = tonumber(SeasonDungeon:GetRiftUnlockFloor())
  local Before = tonumber(CombatData.RiftHistoryUnlockFloor)
  if not (Current and Before) or Before <= 0 then
    return 0
  end
  return math.max(0, Current - Before)
end

local function BuildNewRecord(ClientRes, bSuccess, Floor, FloorConf, CombatData)
  if not bSuccess then
    return false
  end
  if ClientRes.bNewRecord ~= nil then
    return ClientRes.bNewRecord == true
  end
  if Floor <= 0 then
    return false
  end
  local History
  if FloorConf and FloorConf.FloorType == FLOOR_TYPE.Ranking then
    History = tonumber(CombatData.RiftHistoryRankPassedFloor)
  else
    History = tonumber(CombatData.RiftHistoryPassedFloor)
  end
  if not History or History < 0 then
    return false
  end
  return Floor > History
end

local function BuildCandidateFloors(FloorConf)
  local CurFloor = tonumber(FloorConf and FloorConf.Floor) or 0
  if CurFloor <= 0 then
    return {}, 1
  end
  local SeasonDungeon = GetSeasonDungeonData()
  local UnlockedFloor = tonumber(SeasonDungeon and SeasonDungeon:GetRiftUnlockFloor()) or CurFloor
  local MinFloor = math.max(1, CurFloor)
  local MaxFloor = math.max(CurFloor, UnlockedFloor)
  local ByFloor = {}
  for _, Cfg in pairs(DataMgr.RiftFloor or {}) do
    local Floor = tonumber(Cfg.Floor)
    if Cfg.SeasonID == FloorConf.SeasonID and Cfg.FloorType == FloorConf.FloorType and Floor and MinFloor <= Floor and MaxFloor >= Floor and not ByFloor[Floor] then
      ByFloor[Floor] = {
        FloorId = Cfg.FloorID,
        Floor = Floor
      }
    end
  end
  local Floors = {}
  for _, Item in pairs(ByFloor) do
    Floors[#Floors + 1] = Item
  end
  table.sort(Floors, function(A, B)
    return A.Floor < B.Floor
  end)
  while #Floors > MAX_CANDIDATE_FLOORS do
    table.remove(Floors, 1)
  end
  if 0 == #Floors then
    return Floors, 1
  end
  for Index, Item in ipairs(Floors) do
    if Item.Floor == CurFloor then
      return Floors, Index
    end
  end
  return Floors, #Floors
end

local function BuildData(LogicServerInfo)
  local IsWin = LogicServerInfo and LogicServerInfo[1]
  local DungeonId = LogicServerInfo and LogicServerInfo[2]
  local RewardDump = LogicServerInfo and LogicServerInfo[3]
  local DungeonRewardDump = LogicServerInfo and LogicServerInfo[4]
  local PlayerTime = LogicServerInfo and LogicServerInfo[5]
  local ClientRes = LogicServerInfo and LogicServerInfo[7] or {}
  local FloorId = GetRiftFloorId(ClientRes)
  local FloorConf = RiftHudUtils.GetFloorConf(FloorId)
  local Floors, DefaultIndex = BuildCandidateFloors(FloorConf)
  local Seconds = tonumber(PlayerTime)
  local CombatData = GetCombatData()
  local Floor = FloorConf and FloorConf.Floor or 0
  local ResultType = FloorConf and FloorConf.FloorType or FLOOR_TYPE.Material
  local bSuccess = false ~= IsWin
  local TimeMs = math.floor((Seconds or 0) * 1000 + 0.5)
  local Rewards = MergeRewards(BuildRewards(RewardDump), BuildRewards(DungeonRewardDump, true))
  return {
    ResultType = ResultType,
    bSuccess = bSuccess,
    FloorId = FloorId,
    Floor = Floor,
    TimeMs = TimeMs,
    bNewRecord = BuildNewRecord(ClientRes, bSuccess, Floor, FloorConf, CombatData),
    Unlock = {
      Count = BuildUnlockCount(FloorConf, CombatData)
    },
    RawTimeRemain = tonumber(ClientRes.RawTimeRemain),
    Trials = BuildTrials(FloorConf, ClientRes.RiftChallengeList),
    Rewards = Rewards,
    TeamSize = GetTeamSize(CombatData),
    Rank = CollectRank(ClientRes),
    Stats = BuildStats(ClientRes, DungeonId, FloorId, Seconds),
    QuickJump = {
      bChecked = true,
      DefaultIndex = DefaultIndex,
      Floors = Floors
    },
    FailTips = BuildFailTips(bSuccess),
    AutoExitSeconds = AUTO_EXIT_SECONDS
  }
end

local function CacheExitToRiftMain(bFromSettlementExit)
  local GameInstance = GWorld and GWorld.GameInstance or nil
  if GameInstance then
    GameInstance:SetExitDungeonData({Type = "Rift", bFromSettlementExit = bFromSettlementExit})
  end
end

local Session = {}
Session.__index = Session

function Session:OnExit()
  if self.bLeaving then
    return
  end
  self.bLeaving = true
  Log("退出结算")
  CacheExitToRiftMain(true)
  local Avatar = GetAvatar()
  if Avatar then
    Avatar:ExitDungeonSettlement()
  end
end

function Session:SetInputBlocked(bBlock)
  local Widget = self.Widget
  if not IsValid(Widget) then
    return
  end
  Widget:BlockAllUIInput(bBlock)
end

function Session:OnEnterFailed()
  self.bEntering = false
  self:SetInputBlocked(false)
end

function Session:OnRetry(Req)
  if self.bEntering then
    return
  end
  local Avatar = GetAvatar()
  if not Avatar then
    return
  end
  self.bEntering = true
  Log("再次挑战 Floor=%s FloorId=%s", tostring(Req and Req.Floor), tostring(Req and Req.FloorId))
  self:SetInputBlocked(true)
  Avatar:EnterDungeonAgain(function(Ret)
    if not ErrorCode:Check(Ret) then
      Log("再次挑战失败 Ret=%s", tostring(Ret))
      self:OnEnterFailed()
      return
    end
    CacheExitToRiftMain()
  end)
end

function Session:OnGotoFloor(Req)
  if self.bEntering then
    return
  end
  local FloorId = tonumber(Req and Req.FloorId)
  if not FloorId then
    Log("前往层缺少 FloorId，忽略")
    return
  end
  local Avatar = GetAvatar()
  if not Avatar then
    return
  end
  self.bEntering = true
  local SquadId = GetRiftSquadId()
  Log("前往 Floor=%s FloorId=%s Index=%s SquadId=%s", tostring(Req.Floor), tostring(FloorId), tostring(Req.Index), tostring(SquadId))
  self:SetInputBlocked(true)
  Avatar:EnterRiftDungeon(FloorId, function(Ret)
    if not ErrorCode:Check(Ret) then
      Log("前往失败 Ret=%s FloorId=%s SquadId=%s", tostring(Ret), tostring(FloorId), tostring(SquadId))
      self:OnEnterFailed()
      return
    end
    CacheExitToRiftMain()
  end, SquadId)
end

function Session:OnQuickJumpChanged(bChecked)
  Log("快速前往=%s", tostring(bChecked))
end

function Session:OnFloorSelected(FloorItem, Index)
  Log("选中层 Floor=%s Index=%s", tostring(FloorItem and FloorItem.Floor), tostring(Index))
end

function Session:OnRankUpdate(RunId)
  if not IsValid(self.Widget) then
    return
  end
  if RunId and self.RunId and self.RunId ~= RunId then
    return
  end
  local Rank = CollectRank(self.ClientRes)
  self.Data.Rank = Rank
  Log("名次下发 局次=%s %s", tostring(self.RunId), FormatRankLog(Rank))
  self:RefreshRank(Rank)
end

function Session:RefreshRank(Rank)
  local Widget = self.Widget
  if not IsValid(Widget) then
    return
  end
  Widget:SetRankData(Rank)
end

function Session:OnClosed()
  Log("界面已关闭")
  SeasonEquipPreview.Clear()
  self.Widget = nil
  if M.Current == self then
    M.Current = nil
  end
end

function M.Open(LogicServerInfo)
  local UIManager = GetUIManager()
  if not UIManager then
    Log("找不到 UIManager，无法打开结算界面")
    return nil
  end
  SeasonEquipPreview.Clear()
  local Data = BuildData(LogicServerInfo)
  Log("打开 类型=%s 成功=%s 层=%s 用时=%sms 剩余=%s 新纪录=%s 解锁=%d 人数=%d 名次=%s 奖励=%d 试炼=%d 死亡=%s 击杀=%s 得分率=%s 失败提示=%d 候选层=%d 选中=%d", Data.ResultType == FLOOR_TYPE.Ranking and "排行" or "材料", tostring(Data.bSuccess), tostring(Data.Floor), tostring(Data.TimeMs), tostring(Data.RawTimeRemain or "-"), tostring(Data.bNewRecord), Data.Unlock.Count, Data.TeamSize, FormatRankLog(Data.Rank), #Data.Rewards, #Data.Trials, tostring(Data.Stats.Death or "-"), tostring(Data.Stats.Kill or "-"), tostring(Data.Stats.ScorePerSec or "-"), Data.FailTips and #Data.FailTips or 0, #Data.QuickJump.Floors, Data.QuickJump.DefaultIndex)
  if 0 == Data.FloorId then
    Log("回包缺少 FloorId，按降级形态显示（层 0 / 无试炼 / 无快速前往）")
  end
  local Widget = UIManager:LoadUINew(UI_NAME, Data)
  if not Widget then
    Log("界面未打开：检查 SystemUI 的 SeasonAbyssSettlement 与蓝图路径")
    return nil
  end
  local ClientRes = LogicServerInfo and LogicServerInfo[7] or {}
  local Instance = setmetatable({
    Widget = Widget,
    Data = Data,
    ClientRes = ClientRes,
    RunId = ClientRes.SeasonDungeon and ClientRes.SeasonDungeon.RunId
  }, Session)
  Widget:BindEventOnExit(Instance, Instance.OnExit)
  Widget:BindEventOnRetry(Instance, Instance.OnRetry)
  Widget:BindEventOnGotoFloor(Instance, Instance.OnGotoFloor)
  Widget:BindEventOnQuickJumpChanged(Instance, Instance.OnQuickJumpChanged)
  Widget:BindEventOnFloorSelected(Instance, Instance.OnFloorSelected)
  Widget:BindEventOnClosed(Instance, Instance.OnClosed)
  if next(Data.Rank) then
    Widget:SetRankData(Data.Rank)
  end
  M.Current = Instance
  return Widget
end

function M.OnSettlementBattleEnterFailed(Ret)
  local Current = M.Current
  if not Current or not IsValid(Current.Widget) then
    return false
  end
  if not Current.bEntering then
    return false
  end
  Log("服务端进本失败，恢复结算页 Ret=%s", tostring(Ret))
  Current:OnEnterFailed()
  return true
end

function M.OnRankUpdate(RunId)
  local Current = M.Current
  if not Current then
    return
  end
  Current:OnRankUpdate(RunId)
end

return M
