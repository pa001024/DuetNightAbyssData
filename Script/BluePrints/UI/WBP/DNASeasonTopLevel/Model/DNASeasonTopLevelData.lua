local Common = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelCommon")
local CommonConst = require("CommonConst")
local pairs, ipairs, type = pairs, ipairs, _ENV.type
local M = {}
local ConfigTables = {
  "TalentTree",
  "TalentList",
  "TalentMenu",
  "TalentLevelUp",
  "TopLevel",
  "TopStage",
  "Resource",
  "DNASeasonResource"
}
local CachedSeasonId, CachedSources, CachedConfig, CachedReason

local function PositiveInteger(Value)
  return Common.IsNonNegativeInteger(Value) and Value > 0
end

local function ValidStageCapExp(Value)
  return "number" == type(Value) and Value == Value and Value ~= math.huge and Value ~= -math.huge
end

function M.ReadSeasonContext(Avatar)
  if not Avatar then
    return nil, Common.Reason.AvatarUnavailable
  end
  local SeasonId = Avatar.DNASeasonSeasonId
  if not PositiveInteger(SeasonId) then
    return nil, Common.Reason.StateContractPending
  end
  return {SeasonId = SeasonId, bLoaded = true}
end

function M.ReadState(Avatar)
  if not Avatar then
    return nil, Common.Reason.AvatarUnavailable
  end
  local Season = Avatar.DNASeason
  if not Season then
    return nil, Common.Reason.SeasonDataUnavailable
  end
  if not (PositiveInteger(Season.TopStage) and not (Season.TopStage > CommonConst.DNASeasonTopStageMax) and PositiveInteger(Season.TopLevel)) or Season.TopLevel > CommonConst.DNASeasonTopLevelMax or not Common.IsNonNegativeInteger(Season.TopLevelExp) then
    return nil, Common.Reason.InvalidState
  end
  if type(Season.TalentLevels) ~= "table" then
    return nil, Common.Reason.TalentStateMissing
  end
  for NodeId, Level in pairs(Season.TalentLevels) do
    if not PositiveInteger(NodeId) or not PositiveInteger(Level) then
      return nil, Common.Reason.InvalidTalentState
    end
  end
  local Context = M.ReadSeasonContext(Avatar)
  local SeasonId = "table" == type(Context) and Context.bLoaded == true and PositiveInteger(Context.SeasonId) and Context.SeasonId or nil
  return {
    SeasonId = SeasonId,
    StageId = Season.TopStage,
    Level = Season.TopLevel,
    Exp = Season.TopLevelExp,
    TalentLevels = Season.TalentLevels
  }
end

function M.IsFinalLevel(StageId, Level)
  return StageId == CommonConst.DNASeasonTopStageMax and Level == CommonConst.DNASeasonTopLevelMax
end

local function ReadLevelSnapshot(SeasonId, StageId, Level, Exp)
  if not (PositiveInteger(SeasonId) and PositiveInteger(StageId) and not (StageId > 3) and PositiveInteger(Level)) or not Common.IsNonNegativeInteger(Exp) then
    return nil
  end
  local SeasonRows = DataMgr and DataMgr.TopLevel and DataMgr.TopLevel[SeasonId]
  local StageRows = SeasonRows and SeasonRows[StageId]
  local Row = StageRows and StageRows[Level]
  local bStageCapped = Level == CommonConst.DNASeasonTopLevelMax
  if not (Row and (not bStageCapped or ValidStageCapExp(Row.TopLevelMaxExp))) or not bStageCapped and (not PositiveInteger(Row.TopLevelMaxExp) or Exp > Row.TopLevelMaxExp) then
    return nil
  end
  return {
    SeasonId = SeasonId,
    StageId = StageId,
    StyleIndex = StageId,
    Level = Level,
    Exp = Exp,
    MaxExp = bStageCapped and Exp or Row.TopLevelMaxExp,
    bStageCapped = bStageCapped,
    bCapped = M.IsFinalLevel(StageId, Level)
  }
end

function M.ReadLevelProgress(Avatar)
  local Season = Avatar and Avatar.DNASeason
  if not Season then
    return nil
  end
  return ReadLevelSnapshot(Avatar.DNASeasonSeasonId, Season.TopStage, Season.TopLevel, Season.TopLevelExp)
end

local function BuildProgressSegments(Before, After)
  local Segments, Total, Current = {}, 0, Before
  for _ = 1, CommonConst.DNASeasonTopStageMax * CommonConst.DNASeasonTopLevelMax do
    if Current.StageId > After.StageId or Current.StageId == After.StageId and Current.Level > After.Level then
      return nil
    end
    local bLast = Current.StageId == After.StageId and Current.Level == After.Level
    local TargetExp = bLast and After.Exp or Current.MaxExp
    local Count = TargetExp - Current.Exp
    if Count < 0 then
      return nil
    end
    if Count > 0 then
      Segments[#Segments + 1] = {
        StageId = Current.StageId,
        StyleIndex = Current.StyleIndex,
        Level = Current.Level,
        FromExp = Current.Exp,
        ToExp = TargetExp,
        MaxExp = Current.MaxExp,
        Count = Count,
        bStageCapped = Current.bStageCapped
      }
      Total = Total + Count
    end
    if bLast then
      return Segments, Total
    end
    Current = not Current.bStageCapped and ReadLevelSnapshot(After.SeasonId, Current.StageId, Current.Level + 1, 0) or ReadLevelSnapshot(After.SeasonId, Current.StageId + 1, 1, 0)
    if not Current then
      return nil
    end
  end
end

function M.ReadDungeonProgress(Avatar, DungeonId, ClientRes, Rewards, DungeonRewards)
  local Receipt = ClientRes and ClientRes.SeasonDungeon
  local After = M.ReadLevelProgress(Avatar)
  if not (Receipt and Receipt.IsSettled == true and Receipt.RunId ~= nil and After) or Receipt.DNASeasonId ~= After.SeasonId then
    return nil
  end
  local Settlement = Avatar.SeasonDungeonSettlement
  if Settlement and (Settlement.RunId ~= Receipt.RunId or Settlement.DNASeasonId ~= Receipt.DNASeasonId or Settlement.DungeonId ~= DungeonId) then
    return nil
  end
  local Cached = Avatar.DNASeasonTopLevelBefore
  local Before
  if Cached and Cached.RunId == Receipt.RunId and Cached.DungeonId == DungeonId and Cached.SeasonId == After.SeasonId then
    Before = ReadLevelSnapshot(Cached.SeasonId, Cached.StageId, Cached.Level, Cached.Exp)
  end
  local Segments, AppliedExp
  if Before then
    Segments, AppliedExp = BuildProgressSegments(Before, After)
  end
  local Resource = DataMgr.Resource and DataMgr.Resource[7000000]
  
  local function CountExperience(Box)
    if nil == Box then
      return 0
    end
    if "table" ~= type(Box) then
      return nil
    end
    local Resources = Box.Resources
    if nil == Resources then
      return 0
    end
    if "table" ~= type(Resources) then
      return nil
    end
    local Count = Resources[7000000]
    if nil == Count then
      return 0
    end
    if "table" ~= type(Count) then
      return Common.IsNonNegativeInteger(Count) and Count or nil
    end
    local Total = 0
    for _, Value in pairs(Count) do
      if not Common.IsNonNegativeInteger(Value) then
        return nil
      end
      Total = Total + Value
    end
    return Total
  end
  
  local ProcessCount, DungeonCount = CountExperience(Rewards), CountExperience(DungeonRewards)
  local RewardExp
  if nil ~= ProcessCount and nil ~= DungeonCount and Resource and PositiveInteger(Resource.UseParam) then
    RewardExp = (ProcessCount + DungeonCount) * Resource.UseParam
  end
  return {
    Before = Segments and Before or After,
    After = After,
    Segments = Segments or {},
    AppliedExp = AppliedExp,
    RewardExp = RewardExp,
    IconPath = Resource and Resource.Icon
  }
end

local function ReadCost(Sources, Materials, Row)
  if not ("table" == type(Row) and PositiveInteger(Row.ResourceId)) or not PositiveInteger(Row.ResourceNum) then
    return nil
  end
  local Resource = Sources.Resource[Row.ResourceId]
  if "table" ~= type(Resource) or Resource.ResourceId ~= Row.ResourceId then
    return nil
  end
  local MaterialType = Row.ResourceId
  local Material = Materials[MaterialType]
  Materials[MaterialType] = Material or {
    Id = Row.ResourceId,
    ItemType = "Resource",
    Icon = Resource.Icon,
    Rarity = Resource.Rarity or Resource.ResourceRarity or 0
  }
  return {
    MaterialType = MaterialType,
    ResourceId = Row.ResourceId,
    Count = Row.ResourceNum
  }
end

local function HasRows(Rows)
  for _ in pairs(Rows) do
    return true
  end
  return false
end

local function BuildConfig(SeasonId, Sources)
  local SeasonStages = SeasonId and Sources.TopStage[SeasonId]
  local SeasonLevels = SeasonId and Sources.TopLevel[SeasonId]
  if nil ~= SeasonStages and "table" ~= type(SeasonStages) or nil ~= SeasonLevels and "table" ~= type(SeasonLevels) then
    return nil, Common.Reason.InvalidConfig
  end
  if not HasRows(Sources.TalentList) or not HasRows(Sources.TalentTree) then
    return nil, Common.Reason.ConfigContractPending
  end
  local Config = {
    SeasonId = SeasonId,
    Stages = {},
    Talents = {},
    Levels = {},
    Materials = {},
    UpgradeCosts = {},
    UI = {
      StageStyles = {},
      ProgressParameter = "Percent",
      TitleKey = "UI_SeasonTalent_Title",
      OperationSuccessTextKeys = {
        [Common.Operation.Activate] = "UI_SeasonTalent_ActivateSuccess",
        [Common.Operation.Upgrade] = "UI_SeasonTalent_UpgradeSuccess"
      }
    }
  }
  local Kinds = {}
  for Name, Id in pairs(CommonConst.DNASeasonTalentType) do
    Kinds[Id] = Common.NodeKind[Name]
  end
  for Id, Tree in pairs(Sources.TalentTree) do
    if not PositiveInteger(Id) or "table" ~= type(Tree) or Tree.TalentTree ~= Id then
      return nil, Common.Reason.InvalidConfig
    end
    Config.Stages[Id] = {StageId = Id}
    local Style = SeasonStages and SeasonStages[Id]
    if Style then
      if "table" ~= type(Style) or Style.DNASeasonId ~= SeasonId or Style.TopStage ~= Id then
        return nil, Common.Reason.InvalidConfig
      end
      Config.Stages[Id].OpenTime = Style.StageTime
      Config.UI.StageStyles[Id] = {
        Index = Id,
        NameKey = Style.StageName,
        Icon = Style.StageIcon
      }
    end
  end
  local UpgradeCosts = {}
  for TargetLevel, Row in pairs(Sources.TalentLevelUp) do
    if not PositiveInteger(TargetLevel) then
      return nil, Common.Reason.InvalidConfig
    end
    if TargetLevel >= 2 then
      local Cost = ReadCost(Sources, Config.Materials, Row)
      UpgradeCosts[TargetLevel] = Cost
    end
  end
  for Id, Row in pairs(Sources.TalentList) do
    if not (PositiveInteger(Id) and "table" == type(Row) and Row.TalentID == Id and Config.Stages[Row.TalentTree]) or not Kinds[Row.TalentType] then
      return nil, Common.Reason.InvalidConfig
    end
    local Menu = Sources.TalentMenu[Row.TalentType]
    if "table" ~= type(Menu) then
      return nil, Common.Reason.InvalidConfig
    end
    local Cost = ReadCost(Sources, Config.Materials, Menu)
    local bAdvanced = Row.TalentType == CommonConst.DNASeasonTalentType.Advanced
    local MaxLevel = Row.TalentLevelMax
    local Location = "table" == type(Row.IconLoc) and Row.IconLoc or nil
    Config.Talents[Id] = {
      NodeId = Id,
      StageId = Row.TalentTree,
      Kind = Kinds[Row.TalentType],
      MaxLevel = MaxLevel,
      NextNodeIds = Row.UnLock or {},
      ActivationCost = Cost,
      UI = {
        X = Location and Location[1],
        Y = Location and Location[2],
        NameKey = Row.Name,
        TypeNameKey = Menu.TypeName,
        Icon = Row.Icon,
        Style = bAdvanced and "L" or "S"
      }
    }
    if bAdvanced then
      Config.UpgradeCosts[Id] = UpgradeCosts
    end
  end
  for StageId, Rows in pairs(SeasonLevels or {}) do
    if not PositiveInteger(StageId) or "table" ~= type(Rows) then
      return nil, Common.Reason.InvalidConfig
    end
    Config.Levels[StageId] = {}
    for Level, Row in pairs(Rows) do
      if not PositiveInteger(Level) or "table" ~= type(Row) or Row.DNASeasonId ~= SeasonId or Row.TopStage ~= StageId or Row.TopLevel ~= Level then
        return nil, Common.Reason.InvalidConfig
      end
      if Level == CommonConst.DNASeasonTopLevelMax and ValidStageCapExp(Row.TopLevelMaxExp) then
        Config.Levels[StageId][Level] = {RequiredExp = 0}
      elseif Level ~= CommonConst.DNASeasonTopLevelMax and PositiveInteger(Row.TopLevelMaxExp) then
        Config.Levels[StageId][Level] = {
          RequiredExp = Row.TopLevelMaxExp
        }
      end
    end
  end
  Config.MaterialOrder = {}
  for ResourceId in pairs(Config.Materials) do
    table.insert(Config.MaterialOrder, ResourceId)
  end
  table.sort(Config.MaterialOrder)
  return Config
end

function M.ReadConfig(SeasonId)
  if nil ~= SeasonId and not PositiveInteger(SeasonId) then
    return nil, Common.Reason.InvalidState
  end
  if not DataMgr then
    return nil, Common.Reason.ConfigContractPending
  end
  local Sources, bCached = {}, CachedSeasonId == SeasonId and nil ~= CachedSources
  for _, Name in ipairs(ConfigTables) do
    Sources[Name] = DataMgr[Name]
    if "table" ~= type(Sources[Name]) then
      return nil, Common.Reason.ConfigContractPending
    end
    if not CachedSources or CachedSources[Name] ~= Sources[Name] then
      bCached = false
    end
  end
  if bCached then
    return CachedConfig, CachedReason
  end
  CachedConfig, CachedReason = BuildConfig(SeasonId, Sources)
  CachedSeasonId, CachedSources = SeasonId, Sources
  return CachedConfig, CachedReason
end

function M.ReadResourceCount(Avatar, MaterialConfig)
  local State, Reason = M.ReadState(Avatar)
  if not State then
    return nil, Reason
  end
  if not ("table" == type(MaterialConfig) and PositiveInteger(MaterialConfig.Id) and DataMgr) or "table" ~= type(DataMgr.DNASeasonResource) then
    return nil, Common.Reason.ResourceContractPending
  end
  local ResourceId = MaterialConfig.Id
  local SeasonResource = DataMgr.DNASeasonResource[ResourceId]
  local Count
  if SeasonResource and SeasonResource.BagTabId ~= nil then
    local Items = Avatar.DNASeason.DNASeasonItemModule
    if not (PositiveInteger(SeasonResource.BagTabId) and Items) or "table" ~= type(Items.OwnItemList) or "table" ~= type(Items.BagContainers) or type(Items.GetDNASeasonResourceItemCount) ~= "function" then
      return nil, Common.Reason.ResourceContractPending
    end
    Count = Items:GetDNASeasonResourceItemCount(ResourceId)
  else
    if "table" ~= type(Avatar.Resources) or "function" ~= type(Avatar.GetResourceNum) then
      return nil, Common.Reason.ResourceContractPending
    end
    Count = Avatar:GetResourceNum(ResourceId)
  end
  if not Common.IsNonNegativeInteger(Count) then
    return nil, Common.Reason.ResourceContractPending
  end
  return Count
end

local TalentGrowType = "DNASeasonTalent"

local function FiniteNumber(Value)
  return "number" == type(Value) and Value == Value and Value ~= math.huge and Value ~= -math.huge
end

local function ReadBonusTable(Sources, Name)
  local Loaded, Rows = pcall(function()
    return Sources and Sources[Name]
  end)
  return Loaded and "table" == type(Rows) and Rows or nil
end

local function ReadEffectValue(Sources, NodeId, Level, Value)
  if FiniteNumber(Value) then
    return Value
  end
  local Index = "string" == type(Value) and Value:match("^#([1-9]%d*)$")
  if not Index then
    return nil, Common.Reason.InvalidConfig
  end
  local Grow = ReadBonusTable(Sources, "SkillGrow")
  local Family = Grow and Grow[TalentGrowType]
  local Node = "table" == type(Family) and Family[NodeId]
  local Row = "table" == type(Node) and Node[Level]
  local Parameter = "table" == type(Row) and Row[tonumber(Index)]
  if "table" ~= type(Parameter) or not FiniteNumber(Parameter.Value) then
    return nil, Common.Reason.BonusContractPending
  end
  return Parameter.Value
end

local function ReadNodeEffects(Sources, NodeId, Level, IncludeLocked)
  local Talents = ReadBonusTable(Sources, "TalentList")
  local Node = Talents and Talents[NodeId]
  if "table" ~= type(Node) or "table" ~= type(Node.AddAttrs) then
    return nil, Common.Reason.BonusContractPending
  end
  if Node.TalentID ~= NodeId then
    return nil, Common.Reason.InvalidConfig
  end
  local Indices, Result = {}, {}
  for Index in pairs(Node.AddAttrs) do
    if not Common.IsNonNegativeInteger(Index) then
      return nil, Common.Reason.InvalidConfig
    end
    Indices[#Indices + 1] = Index
  end
  table.sort(Indices)
  for _, Index in ipairs(Indices) do
    local Effect = Node.AddAttrs[Index]
    local Description = Node.EEXDesc and Node.EEXDesc[Index]
    if 0 == Index and Node.Desc ~= nil then
      Description = Node.Desc
    end
    local Unlock = (0 ~= Index or not 1) and Node.LevelUnlock and Node.LevelUnlock[Index]
    if not PositiveInteger(Unlock) then
      return nil, Common.Reason.InvalidConfig
    end
    local bEffective = Level >= Unlock
    if IncludeLocked or bEffective then
      if nil ~= Description and "string" ~= type(Description) then
        return nil, Common.Reason.InvalidConfig
      end
      if "table" ~= type(Effect) or "string" ~= type(Effect.AttrName) or Effect.AttrName == "" or nil == Effect.Rate and nil == Effect.Value then
        return nil, Common.Reason.InvalidConfig
      end
      local Utils = require("Utils.DNASeasonUtils")
      local AttrId, AttrType, Tag, Zone = Utils.GetTalentAttributeIdentity(Effect, Sources)
      if not AttrId then
        return nil, Common.Reason.InvalidConfig
      end
      local ValueLevel = math.max(Level, 1)
      for _, Field in ipairs({"Rate", "Value"}) do
        local Raw = Effect[Field]
        if nil ~= Raw then
          local Value, Reason = ReadEffectValue(Sources, NodeId, ValueLevel, Raw)
          if nil == Value then
            return nil, Reason
          end
          if "number" == type(Raw) and nil ~= Effect.LevelGrow then
            if not FiniteNumber(Effect.LevelGrow) then
              return nil, Common.Reason.InvalidConfig
            end
            Value = Value + Effect.LevelGrow * ValueLevel
            if not FiniteNumber(Value) then
              return nil, Common.Reason.InvalidConfig
            end
          end
          Result[#Result + 1] = {
            NodeId = NodeId,
            EffectIndex = Index,
            AttrId = AttrId,
            BaseAttrId = Effect.AttrName,
            AttrType = AttrType,
            Tag = Tag,
            RateZone = Zone,
            Value = Value,
            IsRate = "Rate" == Field,
            DescriptionKey = Description,
            bEffective = bEffective
          }
        end
      end
    end
  end
  return Result
end

local function FindBonusAttr(Row, Attrs)
  if not Attrs then
    return nil, false
  end
  local Attr = Attrs[Row.AttrId]
  if Attr then
    return Attr, true
  end
  if Row.Tag == "NoTag" and Row.RateZone and Row.RateZone ~= "Normal" and Row.BaseAttrId then
    Attr = Attrs[Row.BaseAttrId .. "_" .. Row.RateZone]
    if Attr then
      return Attr, true
    end
  end
  return Attrs[Row.BaseAttrId], false
end

local TypedAttributeNames = {
  WeaponATKModifierRate = "Attr_ATK_Name",
  WeaponCRDModifierRate = "Attr_CRD_Name",
  TriggerProbModifierRate = "Attr_TriggerProbModifierValue_Name"
}

local function ApplyBonusDisplay(Row, Attrs)
  local Attr, bQualified = FindBonusAttr(Row, Attrs)
  Row.bQualifiedAttrName = bQualified
  local FallbackName = Row.BaseAttrId and TypedAttributeNames[Row.BaseAttrId]
  if Row.AttrType and ("table" == type(Attr) or FallbackName) then
    Row.NameKey = "table" == type(Attr) and Attr.Name or FallbackName
    if not Row.NameKey or Row.NameKey == "" then
      Row.NameKey = FallbackName
    end
    Row.AttrConfig = "table" == type(Attr) and Attr or {IsPercent = true}
    Row.bMissingAttrConfig = type(Row.NameKey) ~= "string" or Row.NameKey == ""
  elseif "table" == type(Attr) then
    Row.NameKey, Row.AttrConfig = Attr.Name, Attr
    Row.bMissingAttrConfig = type(Attr.Name) ~= "string" or Attr.Name == ""
  else
    Row.Name, Row.bMissingAttrConfig = Row.AttrId, true
  end
  Row.SortIndex = Row.AttrConfig and Row.AttrConfig.SortIndex1
end

function M.ReadBonusInfo(Avatar, State, Config, NodeId)
  local Sources = DataMgr
  local SavedLevel = State and State.TalentLevels and State.TalentLevels[NodeId]
  local Level = PositiveInteger(SavedLevel) and SavedLevel or 0
  local Rows, Reason = ReadNodeEffects(Sources, NodeId, Level, true)
  if not Rows then
    return nil, Reason
  end
  local Attrs = ReadBonusTable(Sources, "AttrConfig")
  for _, Row in ipairs(Rows) do
    ApplyBonusDisplay(Row, Attrs)
  end
  return {Rows = Rows}
end

function M.ReadHarmonyInfo(Avatar, State, Config)
  return nil, Common.Reason.BonusContractPending
end

function M.IsRequestApplied(Avatar, Request, Response)
  if Response and Response.bSuccess ~= true then
    return false
  end
  local State, Reason = M.ReadState(Avatar)
  if not State then
    return nil, Reason
  end
  if not PositiveInteger(State.SeasonId) or not PositiveInteger(Request.SeasonId) then
    return nil, Common.Reason.StateContractPending
  end
  if State.SeasonId ~= Request.SeasonId then
    return false, Common.Reason.SeasonChanged
  end
  local Level = State.TalentLevels[Request.NodeId]
  return PositiveInteger(Request.TargetLevel) and PositiveInteger(Level) and Level >= Request.TargetLevel
end

function M.ReadTalentAttributeBonuses(Avatar)
  if not Avatar or type(Avatar.GetDNASeasonTalentAttributeBonuses) ~= "function" then
    return nil, Common.Reason.BonusContractPending
  end
  local Context, Reason = M.ReadSeasonContext(Avatar)
  if not Context then
    return nil, Reason
  end
  local Loaded, Bonuses = pcall(Avatar.GetDNASeasonTalentAttributeBonuses, Avatar)
  if not Loaded or nil == Bonuses then
    return nil, Common.Reason.BonusContractPending
  end
  if "table" ~= type(Bonuses) then
    return nil, Common.Reason.InvalidState
  end
  local Rows = {}
  for AttrId, Bonus in pairs(Bonuses) do
    if "string" ~= type(AttrId) or "" == AttrId or "table" ~= type(Bonus) or nil == Bonus.Rate and nil == Bonus.Value or nil ~= Bonus.BaseAttrId and ("string" ~= type(Bonus.BaseAttrId) or "" == Bonus.BaseAttrId) or nil ~= Bonus.AttrType and ("string" ~= type(Bonus.AttrType) or "" == Bonus.AttrType) or nil ~= Bonus.Tag and "string" ~= type(Bonus.Tag) or nil ~= Bonus.RateZone and "string" ~= type(Bonus.RateZone) then
      return nil, Common.Reason.InvalidState
    end
    for _, Field in ipairs({"Rate", "Value"}) do
      local Value = Bonus[Field]
      if nil ~= Value then
        if not FiniteNumber(Value) then
          return nil, Common.Reason.InvalidState
        end
        Rows[#Rows + 1] = {
          AttrId = AttrId,
          BaseAttrId = Bonus.BaseAttrId,
          AttrType = Bonus.AttrType,
          Tag = Bonus.Tag,
          RateZone = Bonus.RateZone,
          Value = Value,
          IsRate = "Rate" == Field
        }
      end
    end
  end
  return Rows
end

function M.ReadBonusOverview(Avatar, State)
  local Attributes, Reason = M.ReadTalentAttributeBonuses(Avatar)
  if nil == Attributes then
    return nil, Reason or Common.Reason.BonusContractPending
  end
  local Attrs = ReadBonusTable(DataMgr, "AttrConfig")
  if "table" ~= type(Attributes) or not Attrs then
    return nil, Common.Reason.BonusContractPending
  end
  local Rows = {}
  for _, Row in pairs(Attributes) do
    if "table" ~= type(Row) or type(Row.AttrId) ~= "string" or type(Row.Value) ~= "number" or Row.Value ~= Row.Value or Row.Value == math.huge or Row.Value == -math.huge or nil ~= Row.IsRate and type(Row.IsRate) ~= "boolean" then
      return nil, Common.Reason.InvalidState
    end
    local Attr = FindBonusAttr(Row, Attrs)
    if Row.AttrType or "table" ~= type(Attr) or Attr.ShowInInspector == true then
      ApplyBonusDisplay(Row, Attrs)
      Rows[#Rows + 1] = Row
    end
  end
  table.sort(Rows, function(A, B)
    local Left = type(A.SortIndex) == "number" and A.SortIndex or math.huge
    local Right = type(B.SortIndex) == "number" and B.SortIndex or math.huge
    if Left ~= Right then
      return Left < Right
    end
    if A.AttrId ~= B.AttrId then
      return A.AttrId < B.AttrId
    end
    return A.IsRate == true and B.IsRate ~= true
  end)
  return Rows
end

return M
