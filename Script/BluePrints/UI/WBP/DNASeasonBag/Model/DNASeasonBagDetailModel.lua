local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local DNASeasonUtils = require("Utils.DNASeasonUtils")
local AffixValueUtils = require("BluePrints.Combat.DNASeason.DNASeasonAffixValueUtils")
local ipairs, pairs, type, table_sort = ipairs, pairs, type, table.sort
local M = {}

function M.GetEquipmentAffixes(Model, bAssist)
  local Items = {}
  for _, Group in ipairs(Model:GetEquipmentView(bAssist).Groups) do
    for _, Slot in ipairs(Group) do
      if not Slot.bEmpty and Slot.bResolved then
        for _, Affix in ipairs(Slot.Affixes or {}) do
          Items[#Items + 1] = {
            ItemUid = Slot.ItemUid,
            Affix = Affix
          }
        end
      end
    end
  end
  return Items
end

function M.GetAffixChoices(Model, Panel, State)
  local Info = State.CraftSelection and Model:FindSelection(State.CraftSelection.ItemUid)
  local View = {
    bReady = nil ~= Info
  }
  if not Info then
    return View
  end
  if "SelectAffix" == Panel then
    local Unique
    if Info.UniqueEquipId and Info.UniqueEquipId > 0 then
      Unique = (DataMgr.DNASeasonUniqueEquip or {})[Info.UniqueEquipId]
      if not Unique or type(Unique.UniqueAffixId) ~= "number" then
        View.Reason = SeasonBagCommon.Reason.ConfigMissing
        return View
      end
    end
    View.Equip = Info
  else
    View.Equip = Info
    View.Items = {}
    local Candidates = State.EnchantCandidates
    if Candidates and Candidates.ItemUid == Info.ItemUid then
      View.TargetAffix = Info.Affixes[Candidates.AffixSlot or 0]
      for _, Affix in ipairs(Candidates.Affixes or {}) do
        View.Items[#View.Items + 1] = {
          ItemUid = Info.ItemUid,
          CandidateIndex = Affix.CandidateIndex,
          AffixId = Affix.AffixId,
          Affix = Affix
        }
      end
      View.Items[#View.Items + 1] = {
        ItemUid = Info.ItemUid,
        CandidateIndex = -1,
        bKeepCurrent = true
      }
    end
  end
  return View
end

function M.GetTemperAffixChoices(Model, Panel, State, DetailContext)
  local PoolId = DetailContext and DetailContext.AffixPoolId
  local Info = State.CraftSelection and Model:FindSelection(State.CraftSelection.ItemUid)
  local View = {
    Items = {},
    bReady = type(Model.IsReady) ~= "function" or Model:IsReady()
  }
  if "number" ~= type(PoolId) or PoolId <= 0 then
    View.Reason = SeasonBagCommon.Reason.InvalidTarget
    return View
  end
  if not Info or not Info.bEquip then
    View.bReady = false
    View.Reason = SeasonBagCommon.Reason.EmptySlot
    return View
  end
  local SlotConfig = (DataMgr.DNASeasonEquipSlot or {})[Info.EquipSlotType]
  local bAllowed = false
  for _, AllowedPoolId in ipairs(SlotConfig and SlotConfig.TemperAffixPoolId or {}) do
    if AllowedPoolId == PoolId then
      bAllowed = true
      break
    end
  end
  if not bAllowed then
    View.Reason = SeasonBagCommon.Reason.InvalidTarget
    return View
  end
  for AffixId, Config in pairs(DataMgr.DNASeasonEquipAffix or {}) do
    if "number" == type(AffixId) and Config.AffixPoolId == PoolId then
      local AffixRange, RangeError = AffixValueUtils.ResolveEquipmentAffixPowerRange(AffixId, Info.EquipBaseScore, Info.MasterworkLevel)
      View.Items[#View.Items + 1] = {
        ItemUid = Info and Info.ItemUid or nil,
        AffixId = AffixId,
        AffixPoolId = PoolId,
        Text = AffixRange and AffixValueUtils.FormatEquipmentAffixRangeText(AffixRange) or "Affix " .. tostring(AffixId) .. " Invalid Range: " .. tostring(RangeError)
      }
    end
  end
  table_sort(View.Items, function(A, B)
    return A.AffixId < B.AffixId
  end)
  return View
end

function M.GetView(Model, Panel, State, DetailContext)
  if Panel == SeasonBagCommon.DetailPanel.Temporary then
    return Model:GetTemporaryView()
  end
  if "SelectAffix" == Panel or "EnchantCandidates" == Panel then
    return M.GetAffixChoices(Model, Panel, State)
  end
  if Panel == SeasonBagCommon.DetailPanel.TemperPreview or Panel == SeasonBagCommon.DetailPanel.TemperSelect then
    return M.GetTemperAffixChoices(Model, Panel, State, DetailContext)
  end
  local Providers = Model.DetailProviders or {}
  local Key = Panel == SeasonBagCommon.DetailPanel.Material and "GetMaterial" or Panel == SeasonBagCommon.DetailPanel.Phantom and "GetPhantom" or "GetAttribute"
  local Provider = Providers[Key]
  if "function" == type(Provider) then
    local View = Provider(Model:GetAvatar(), State)
    if "table" == type(View) then
      return View
    end
  end
  return {
    bReady = false,
    Reason = SeasonBagCommon.Reason.ContractPending,
    Items = {},
    Groups = {},
    Builds = {},
    EquipmentAffixes = M.GetEquipmentAffixes(Model, Panel == SeasonBagCommon.DetailPanel.Phantom)
  }
end

local SelectedSquads = {}

local function SquadInfoOf(Avatar, Props, Index)
  local Info = {Index = Index}
  for Name, Id in pairs(Props) do
    if "Char" == Name or "Phantom1" == Name or "Phantom2" == Name then
      local Char = "" ~= Id and Avatar.Chars[Id]
      if Char then
        Info[Name .. "Id"], Info[Name .. "Level"] = Char.CharId, Char.Level
      end
    elseif "MeleeWeapon" == Name or "RangedWeapon" == Name or "PhantomWeapon1" == Name or "PhantomWeapon2" == Name then
      local Weapon = "" ~= Id and Avatar.Weapons[Id]
      if Weapon and 0 ~= Weapon.WeaponId then
        Info[Name .. "Id"], Info[Name .. "Level"] = Weapon.WeaponId, Weapon.Level
      end
    elseif "Pet" == Name then
      local Pet = Avatar.Pets and Avatar.Pets[Id]
      if Pet then
        Info.PetId, Info.PetLevel = Pet.Props.PetId, Pet.Level
      end
    end
    Info[Name] = Id
  end
  return Info
end

local function SquadList(Avatar)
  if not (Avatar and Avatar.Chars) or not Avatar.Chars[Avatar.CurrentChar] then
    return nil
  end
  local Armory = SquadInfoOf(Avatar, {
    Char = Avatar.CurrentChar,
    MeleeWeapon = Avatar.MeleeWeapon,
    RangedWeapon = Avatar.RangedWeapon,
    Pet = Avatar.CurrentPet,
    WheelIndex = Avatar.WheelIndex
  }, 0)
  Armory.Name = GText("UI_ArmourySquad_Title")
  local Squads, Index = {Armory}, 0
  for _, Squad in pairs(Avatar.Squad or {}) do
    Index = Index + 1
    Squads[#Squads + 1] = SquadInfoOf(Avatar, Squad.Props, Index)
  end
  return Squads
end

local function SelectedSquad(Avatar, Squads)
  local Squad = Squads[(SelectedSquads[Avatar.Uid] or 1) + 1]
  if Squad and 0 ~= Squad.Index and (not (Squad.CharId and Squad.MeleeWeaponId) or not Squad.RangedWeaponId) then
    Squad = nil
  end
  return Squad or Squads[1]
end

local function SquadLoadout(Avatar, Squad)
  local Char = Squad.Char and Avatar.Chars[Squad.Char]
  if not Char then
    return nil
  end
  return {
    Char = Char,
    MeleeWeapon = Squad.MeleeWeapon and Avatar.Weapons[Squad.MeleeWeapon] or nil,
    RangedWeapon = Squad.RangedWeapon and Avatar.Weapons[Squad.RangedWeapon] or nil,
    ModSuit = 0 ~= Squad.Index and Squad.ModSuit or nil
  }
end

function M.SelectSquad(Avatar, Index)
  if Avatar and Avatar.Uid ~= nil then
    SelectedSquads[Avatar.Uid] = Index
  end
end

local function AttrDisplayName(AttrName)
  local Config = DataMgr.AttrConfig[AttrName]
  if Config and Config.Name then
    return GText(Config.Name)
  end
  return AttrName
end

local function AttrSort(AttrName)
  local Config = DataMgr.AttrConfig[AttrName]
  return Config and Config.SortIndex1 or 0
end

local function AttrDescText(Config)
  local DescId = Config and Config.AttrDesc
  if "string" ~= type(DescId) or "" == DescId then
    return nil
  end
  local Text = GText(DescId)
  if nil == Text or "" == Text or Text == DescId then
    return nil
  end
  return Text
end

local function LimitAttr(Config, Value, Attrs)
  if Config.AttrLimit then
    local Limit = DataMgr.AttrLimit[Config.AttrLimit]
    return Limit and math.min(Limit.LimitValue, Value) or Value
  end
  if Config.Id == "MagazineCapacity" and type(Attrs.BulletMax) == "number" then
    return math.min(Attrs.BulletMax, Value)
  end
  return Value
end

local function FormatAttrValue(Config, AttrName, Value, bRate)
  local FormatConfig = Config
  if not FormatConfig then
    local Base = AffixValueUtils.DamageRateBaseName(AttrName)
    if Base and DataMgr.AttrConfig then
      FormatConfig = DataMgr.AttrConfig[Base]
    end
  end
  return AffixValueUtils.FormatAttrValue(FormatConfig, AttrName, Value, bRate)
end

local function IsIndividualRateConfig(Config)
  return nil ~= Config and type(Config.Id) == "string" and string.sub(Config.Id, -11) == "_Individual"
end

local function EquipBonusRows(EquipBonus)
  local Rows = {}
  local Individual = {}
  for AttrName, Bonus in pairs(EquipBonus or {}) do
    local Config = AffixValueUtils.DisplayConfigForResolvedAttr(AttrName)
    if IsIndividualRateConfig(Config) then
      local Group = Individual[Config.Id]
      if not Group then
        Group = {
          Config = Config,
          Desc = AttrDescText(Config),
          Multiplier = 1,
          Sort = Config.SortIndex1 or 0
        }
        Individual[Config.Id] = Group
      end
      Group.Multiplier = Group.Multiplier * (1 + (Bonus.Value or 0))
    else
      for Order, AddType in ipairs({"Rate", "Value"}) do
        local Amount = Bonus[AddType]
        if Amount and 0 ~= Amount then
          local Text = FormatAttrValue(Config, AttrName, Amount, "Rate" == AddType)
          Rows[#Rows + 1] = {
            Name = Config and Config.Name and GText(Config.Name) or AttrName,
            Desc = AttrDescText(Config),
            Value = (Amount > 0 and "+" or "") .. Text,
            Sort = Config and Config.SortIndex1 or 0,
            AttrName = AttrName,
            Order = Order
          }
        end
      end
    end
  end
  for ConfigId, Group in pairs(Individual) do
    local Amount = Group.Multiplier - 1
    if 0 ~= Amount then
      local Text = FormatAttrValue(Group.Config, ConfigId, Amount, false)
      Rows[#Rows + 1] = {
        Name = Group.Config.Name and GText(Group.Config.Name) or ConfigId,
        Desc = Group.Desc,
        Value = (Amount > 0 and "+" or "") .. Text,
        Sort = Group.Sort,
        AttrName = ConfigId,
        Order = 0
      }
    end
  end
  table.sort(Rows, function(A, B)
    if A.Sort ~= B.Sort then
      return A.Sort < B.Sort
    end
    if A.AttrName ~= B.AttrName then
      return A.AttrName < B.AttrName
    end
    return A.Order < B.Order
  end)
  return Rows
end

local function CharAttrRows(Values, Loadout, EquipBonus)
  local ArmoryUtils = require("BluePrints.UI.WBP.Armory.ArmoryUtils")
  local Attrs = {}
  for AttrName, Value in pairs(Values) do
    Attrs[AttrName] = Value
  end
  ArmoryUtils:ExtraProcessCharAttrs(Attrs, Loadout.MeleeWeapon, Loadout.RangedWeapon, Loadout.Char)
  local CharId = Loadout.Char.CharId
  local Keys = {}
  for AttrName, Value in pairs(Attrs) do
    if CommonUtils:ShouldDisplayAttr(AttrName, Value, "Char", "Char", CharId) then
      Keys[#Keys + 1] = AttrName
    end
  end
  table.sort(Keys, function(A, B)
    local SortA, SortB = AttrSort(A), AttrSort(B)
    if SortA ~= SortB then
      return SortA < SortB
    end
    return A < B
  end)
  local Rows = {}
  local Shown = {}
  for _, AttrName in ipairs(Keys) do
    Shown[AttrName] = true
    local Config, Value = DataMgr.AttrConfig[AttrName], Attrs[AttrName]
    local Text = Value
    if "string" ~= type(Value) then
      Text = CommonUtils.AttrValueToString(Config, LimitAttr(Config, Value, Attrs))
    end
    Rows[#Rows + 1] = {
      Name = AttrDisplayName(AttrName),
      Value = Text
    }
  end
  local ExtraKeys = {}
  local Individual = {}
  for AttrName, Bonus in pairs(EquipBonus or {}) do
    local HasAmount = type(Bonus.Rate) == "number" and 0 ~= Bonus.Rate or type(Bonus.Value) == "number" and 0 ~= Bonus.Value
    if not Shown[AttrName] and HasAmount then
      local Config = AffixValueUtils.DisplayConfigForResolvedAttr(AttrName)
      if IsIndividualRateConfig(Config) then
        local Group = Individual[Config.Id]
        if not Group then
          Group = {Config = Config, Multiplier = 1}
          Individual[Config.Id] = Group
        end
        Group.Multiplier = Group.Multiplier * (1 + (Bonus.Value or 0))
      else
        ExtraKeys[#ExtraKeys + 1] = AttrName
      end
    end
  end
  table.sort(ExtraKeys, function(A, B)
    local SortA, SortB = AttrSort(A), AttrSort(B)
    if SortA ~= SortB then
      return SortA < SortB
    end
    return A < B
  end)
  for _, AttrName in ipairs(ExtraKeys) do
    local Config = AffixValueUtils.DisplayConfigForResolvedAttr(AttrName)
    local Value, bRate = Attrs[AttrName], false
    if "number" ~= type(Value) and "string" ~= type(Value) then
      local Bonus = EquipBonus[AttrName]
      if type(Bonus.Value) == "number" and 0 ~= Bonus.Value then
        Value = Bonus.Value
      else
        Value = Bonus.Rate or 0
        bRate = true
      end
    elseif Config and "number" == type(Value) then
      Value = LimitAttr(Config, Value, Attrs)
    end
    local Text = Value
    if "string" ~= type(Value) then
      Text = FormatAttrValue(Config, AttrName, Value, bRate)
    end
    Rows[#Rows + 1] = {
      Name = Config and Config.Name and GText(Config.Name) or AttrName,
      Value = Text
    }
  end
  for ConfigId, Group in pairs(Individual) do
    local Amount = Group.Multiplier - 1
    if 0 ~= Amount then
      local Text = FormatAttrValue(Group.Config, ConfigId, Amount, false)
      Rows[#Rows + 1] = {
        Name = Group.Config.Name and GText(Group.Config.Name) or ConfigId,
        Value = Text
      }
    end
  end
  return Rows
end

local function SafeView(Build, Avatar)
  local Ok, View = pcall(Build, Avatar)
  if Ok then
    return View
  end
  print("[DNASeasonBag] 属性详情取数出错：" .. tostring(View))
  return {
    bReady = false,
    Reason = SeasonBagCommon.Reason.DataUnavailable,
    EquipmentAttributes = {},
    Attributes = {},
    Tabs = {}
  }
end

function M.GetAttributeView(Avatar)
  return SafeView(function()
    local Squads = SquadList(Avatar)
    local Squad = Squads and SelectedSquad(Avatar, Squads)
    local Loadout = Squad and SquadLoadout(Avatar, Squad)
    local Result = DNASeasonUtils.GetDNASeasonAttrs(Avatar, DNASeasonUtils.DNASeasonAttrPosition.Main, {
      Native = nil ~= Loadout,
      Equip = true
    }, Loadout)
    local View = {
      bReady = true,
      EquipmentAttributes = EquipBonusRows(Result.EquipBonus),
      Attributes = {},
      Power = "--"
    }
    if Loadout then
      View.Attributes = CharAttrRows(Result.Values, Loadout, Result.EquipBonus)
      local Power = DNASeasonUtils.CalcDNASeasonPower(Result.Values, Result.DamagedRates)
      View.Power = Power and CommonUtils.AttrValueToString({}, math.floor(Power + 0.5)) or "--"
      View.BuildName = nil ~= Squad.Name and Squad.Name ~= "" and Squad.Name or GText("Squad_DefaultName1")
      View.Squad, View.Squads = Squad, Squads
    end
    return View
  end, Avatar)
end

function M.GetPhantomView(Avatar)
  return SafeView(function()
    local Position = DNASeasonUtils.DNASeasonAttrPosition
    local Groups = {
      {
        Position = Position.AssistGroup1,
        TextKey = "UI_SeasonBag_Tab_EquipGroup01"
      },
      {
        Position = Position.AssistGroup2,
        TextKey = "UI_SeasonBag_Tab_EquipGroup02"
      }
    }
    local Tabs = {}
    for Index, Group in ipairs(Groups) do
      local Result = DNASeasonUtils.GetDNASeasonAttrs(Avatar, Group.Position, {Equip = true})
      Tabs[Index] = {
        TabId = Index,
        Text = GText(Group.TextKey),
        Attributes = EquipBonusRows(Result.EquipBonus)
      }
    end
    return {bReady = true, Tabs = Tabs}
  end, Avatar)
end

local function MaterialCount(Avatar, ResourceId)
  if Avatar and type(Avatar.GetResourceNum) == "function" then
    local Count = Avatar:GetResourceNum(ResourceId)
    if "number" == type(Count) then
      return Count
    end
  end
  return 0
end

function M.GetMaterialView(Avatar, State)
  local Groups = {}
  local SeasonRows = DataMgr and DataMgr.DNASeasonResource or {}
  local ResourceRows = DataMgr and DataMgr.Resource or {}
  local TabRows = DataMgr and DataMgr.DNASeasonResourceTab or {}
  local TabOrder = {}
  for TabId, Row in pairs(TabRows) do
    if "number" == type(TabId) and "table" == type(Row) then
      TabOrder[#TabOrder + 1] = TabId
    end
  end
  table_sort(TabOrder)
  for Index, TabId in ipairs(TabOrder) do
    local Row = TabRows[TabId]
    local Items = {}
    Groups[Index] = {
      Key = TabId,
      TitleKey = Row.Name,
      Items = Items
    }
    for _, ResourceId in ipairs(Row.ResourceList or {}) do
      local SeasonResource = SeasonRows[ResourceId]
      if "number" == type(ResourceId) and "table" == type(SeasonResource) and SeasonResource.BagTabId == nil then
        local Resource = ResourceRows[ResourceId]
        local NameKey
        if "table" == type(Resource) then
          NameKey = Resource.ResourceName
        end
        Items[#Items + 1] = {
          ItemId = ResourceId,
          NameKey = NameKey,
          Count = MaterialCount(Avatar, ResourceId)
        }
      end
    end
  end
  return {bReady = true, Groups = Groups}
end

return M
