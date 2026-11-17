local Common = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelCommon")
local Data = require("BluePrints.UI.WBP.DNASeasonTopLevel.Model.DNASeasonTopLevelData")
local M = Class("BluePrints.Common.MVC.Model")
M._components = {
  "BluePrints.UI.WBP.DNASeasonTopLevel.Model.DNASeasonTopLevelModel_TalentComp",
  "BluePrints.UI.WBP.DNASeasonTopLevel.Model.DNASeasonTopLevelModel_BonusComp"
}

function M:Init()
  M.Super.Init(self)
  self._Avatar = GWorld:GetAvatar()
  self.bInited = true
  self.DataRevision = 0
  self.Config = nil
  self.TalentIndex = nil
  self.ConfigError = nil
end

function M:Destory()
  self.bInited = false
  self.DataRevision = nil
  self.Config = nil
  self.TalentIndex = nil
  self.ConfigError = nil
  M.Super.Destory(self)
end

function M:GetAvatar()
  return self._Avatar
end

function M:GetCurrencyCount(ResourceId)
  return Data.ReadResourceCount(self:GetAvatar(), {Id = ResourceId})
end

function M:GetContext()
  if not self.bInited then
    return nil, nil, nil, Common.Reason.NotInitialized
  end
  local Avatar = self:GetAvatar()
  if not Avatar then
    return nil, nil, nil, Common.Reason.AvatarUnavailable
  end
  if not Avatar.DNASeason then
    return nil, nil, nil, Common.Reason.SeasonDataUnavailable
  end
  local State, Reason = Data.ReadState(Avatar)
  if not State then
    return nil, nil, nil, Reason or Common.Reason.StateContractPending
  end
  if type(State) ~= "table" or "table" ~= type(State.TalentLevels) or State.SeasonId ~= nil and (not Common.IsNonNegativeInteger(State.SeasonId) or 0 == State.SeasonId) then
    return nil, nil, nil, Common.Reason.InvalidState
  end
  local Config
  Config, Reason = Data.ReadConfig(State.SeasonId)
  if not Config then
    return State, nil, nil, Reason or Common.Reason.ConfigContractPending
  end
  if type(Config) ~= "table" or Config.SeasonId ~= State.SeasonId then
    return State, nil, nil, Common.Reason.InvalidConfig
  end
  if self.Config ~= Config then
    self.Config = Config
    self.TalentIndex, self.ConfigError = self:BuildTalentIndex(Config)
  end
  return State, Config, self.TalentIndex, self.ConfigError
end

function M:GetDataStatus()
  local State, _, Index, Reason = self:GetContext()
  return {
    bReady = nil == Reason and nil ~= Index,
    Reason = Reason,
    bSeasonDataAvailable = self.bInited == true and nil ~= self._Avatar and nil ~= self._Avatar.DNASeason,
    SeasonId = State and State.SeasonId,
    DataRevision = self.DataRevision
  }
end

function M:GetProgressInfo()
  local State, Config, _, Reason = self:GetContext()
  if Reason then
    return {bReady = false, Reason = Reason}
  end
  local Stage = Config.Stages[State.StageId]
  local Levels = Config.Levels and Config.Levels[State.StageId]
  local Row = Levels and Levels[State.Level]
  local bReady = nil ~= Stage and Common.IsNonNegativeInteger(State.Level) and State.Level > 0 and Common.IsNonNegativeInteger(State.Exp) and nil ~= Row and Common.IsNonNegativeInteger(Row.RequiredExp)
  return {
    bReady = bReady,
    Reason = not bReady and Common.Reason.ProgressDataMissing or nil,
    SeasonId = State.SeasonId,
    StageId = State.StageId,
    Level = State.Level,
    Exp = State.Exp,
    MaxExp = Row and Row.RequiredExp,
    bCapped = bReady and Data.IsFinalLevel(State.StageId, State.Level)
  }
end

function M:GetResourceInfo()
  local _, Config, _, Reason = self:GetContext()
  local Result = {
    bReady = nil == Reason,
    Reason = Reason,
    Items = {},
    ByType = {}
  }
  if Reason then
    return Result
  end
  for _, MaterialType in ipairs(Config.MaterialOrder or Common.MaterialOrder) do
    local MaterialConfig = Config.Materials and Config.Materials[MaterialType]
    local Count, ItemReason
    if MaterialConfig then
      Count, ItemReason = Data.ReadResourceCount(self:GetAvatar(), MaterialConfig)
    end
    local bReady = Common.IsNonNegativeInteger(Count)
    if not bReady then
    end
    local Item = {
      MaterialType = MaterialType,
      Config = MaterialConfig,
      Count = bReady and Count or nil,
      bReady = bReady,
      Reason = ItemReason or Common.Reason.ResourceContractPending or nil
    }
    table.insert(Result.Items, Item)
    Result.ByType[MaterialType] = Item
    if not bReady then
      Result.bReady = false
      Result.Reason = Result.Reason or Item.Reason
    end
  end
  return Result
end

function M:OnAvatarDataChanged()
  if not self.bInited then
    return
  end
  self.DataRevision = self.DataRevision + 1
end

function M:GetUIConfig()
  local _, Config = self:GetContext()
  return Config and Config.UI or nil
end

function M:GetStageList()
  local State, _, Index, Reason = self:GetContext()
  local Result = {
    bReady = nil == Reason,
    Reason = Reason,
    SeasonId = State and State.SeasonId,
    Items = {}
  }
  if Reason then
    return Result
  end
  for _, StageId in ipairs(Index.StageIds) do
    table.insert(Result.Items, self:GetStageInfo(StageId))
  end
  return Result
end

function M:GetTalentDetail(NodeId)
  local Info = self:GetTalentInfo(NodeId)
  if not Info.bReady then
    return Info
  end
  local State, Config = self:GetContext()
  Info.Bonuses, Info.BonusReason = Data.ReadBonusInfo(self:GetAvatar(), State, Config, NodeId)
  Info.bBonusReady = Info.Bonuses ~= nil
  Info.Check = Info.Rule and self:CheckTalentOperation(NodeId, Info.Rule.Operation) or nil
  return Info
end

function M:GetBonusOverview()
  if not self.bInited then
    return {
      bReady = false,
      Reason = Common.Reason.NotInitialized,
      Items = {}
    }
  end
  local State, Reason = Data.ReadState(self:GetAvatar())
  if not State then
    return {
      bReady = false,
      Reason = Reason,
      Items = {}
    }
  end
  local Rows
  Rows, Reason = Data.ReadBonusOverview(self:GetAvatar(), State)
  return {
    bReady = nil ~= Rows,
    Reason = Reason,
    Items = Rows and #Rows > 0 and {
      {Rows = Rows}
    } or {}
  }
end

function M:GetPinnedBonuses()
  local Overview = self:GetBonusOverview()
  local Result = {
    bReady = Overview.bReady,
    Reason = Overview.Reason,
    Items = {}
  }
  if not Overview.bReady then
    return Result
  end
  for _, Section in ipairs(Overview.Items) do
    for _, Row in ipairs(Section.Rows or {}) do
      if Row.AttrConfig and 1 == Row.AttrConfig.ShowInDNASeasonBuff then
        Result.Items[#Result.Items + 1] = Row
      end
    end
  end
  return Result
end

AssembleComponents(M)
return M
