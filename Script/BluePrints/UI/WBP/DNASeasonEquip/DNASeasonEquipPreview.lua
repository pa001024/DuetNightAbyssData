local M = {}
local EquipTypes = require("BluePrints.Client.CustomTypes.DNASeasonEquip")
local EquipItem = require("BluePrints.UI.WBP.DNASeasonEquip.DNASeasonEquipItem")
M.ITEM_TYPE = "DNASeasonEquip"
M.ENTRY_WIDGET_PATH = "/Game/UI/WBP/Common/Item/WBP_Com_Item_Season_M.WBP_Com_Item_Season_M_C"
local LOG_TAG = "[SeasonEquipPreview] "
local Previews = {}

local function Log(Fmt, ...)
  local Ok, Text = pcall(string.format, Fmt, ...)
  DebugPrint(LOG_TAG .. (Ok and Text or tostring(Fmt)))
end

local function ToNumber(Value)
  return tonumber(Value)
end

local function TextOf(TextKey)
  if type(TextKey) ~= "string" or "" == TextKey then
    return ""
  end
  local Text = GText(TextKey)
  if nil ~= Text and "" ~= Text then
    return Text
  end
  return TextKey
end

local function IsValidUid(Uid)
  return nil ~= Uid and "" ~= Uid
end

function M.GetShowRarityId(RarityId)
  local Id = ToNumber(RarityId)
  if not Id then
    return nil
  end
  local Config = DataMgr.DNASeasonEquipRarity and DataMgr.DNASeasonEquipRarity[Id]
  local ShowRarityId = Config and ToNumber(Config.ShowRarityId)
  if ShowRarityId and ShowRarityId > 0 then
    return ShowRarityId
  end
  return Id
end

function M.BuildEquip(Uid, Data)
  if not IsValidUid(Uid) then
    return nil, "InvalidUid"
  end
  if type(Data) ~= "table" then
    return nil, "InvalidData"
  end
  local Equip = EquipTypes.DNASeasonEquip()
  if not Equip then
    return nil, "CreateEquipFailed"
  end
  Equip.ItemUid = Uid
  local SeasonId = ToNumber(Data.SeasonId)
  if SeasonId and SeasonId > 0 then
    Equip.SeasonId = SeasonId
  end
  local Ok, Err = pcall(Equip.SerializeFrom, Equip, Data)
  if not Ok then
    Log("SerializeFrom failed Uid=%s Err=%s", tostring(Uid), tostring(Err))
    return nil, "SerializeFailed"
  end
  return Equip
end

function M.Register(Uid, Data, Meta)
  local Equip, Reason = M.BuildEquip(Uid, Data)
  if not Equip then
    return nil, Reason
  end
  Previews[Uid] = {
    Uid = Uid,
    Data = Data,
    Meta = type(Meta) == "table" and Meta or nil,
    Equip = Equip
  }
  return Equip
end

function M.RegisterInstances(Instances)
  if type(Instances) ~= "table" then
    return 0, 0
  end
  local Added, Skipped = 0, 0
  for Uid, Instance in pairs(Instances) do
    local Data = type(Instance) == "table" and (Instance.Data or Instance) or nil
    local Meta
    if type(Instance) == "table" then
      Meta = Instance.Meta or Instance.Tag ~= nil and {
        Tag = Instance.Tag
      } or nil
    end
    local Equip, Reason = M.Register(Uid, Data, Meta)
    if Equip then
      Added = Added + 1
    else
      Skipped = Skipped + 1
      Log("register failed Uid=%s Reason=%s", tostring(Uid), tostring(Reason))
    end
  end
  return Added, Skipped
end

function M.Get(Uid)
  local Record = IsValidUid(Uid) and Previews[Uid] or nil
  return Record and Record.Equip or nil
end

function M.GetRecord(Uid)
  return IsValidUid(Uid) and Previews[Uid] or nil
end

function M.GetData(Uid)
  local Record = M.GetRecord(Uid)
  return Record and Record.Data or nil
end

function M.GetMeta(Uid)
  local Record = M.GetRecord(Uid)
  return Record and Record.Meta or nil
end

function M.IsPreview(Uid)
  return M.GetRecord(Uid) ~= nil
end

function M.Unregister(Uid)
  if IsValidUid(Uid) then
    Previews[Uid] = nil
  end
end

function M.Clear()
  Previews = {}
end

function M.GetUids()
  local Uids = {}
  for Uid in pairs(Previews) do
    Uids[#Uids + 1] = Uid
  end
  table.sort(Uids, function(A, B)
    return tostring(A) < tostring(B)
  end)
  return Uids
end

function M.BuildIconView(Uid, ItemModule)
  local Equip = M.Get(Uid)
  if not Equip then
    return nil, "PreviewNotFound"
  end
  return EquipItem.BuildIconView(ItemModule, Equip, Equip.ItemUid, TextOf)
end

function M.BuildDisplayModel(Uid, ItemModule)
  local Equip = M.Get(Uid)
  if not Equip then
    return nil, "PreviewNotFound"
  end
  local IconViewModel, Reason = M.BuildIconView(Uid, ItemModule)
  if not IconViewModel then
    return nil, Reason
  end
  if IconViewModel.Icon == nil or IconViewModel.Icon == "" then
    return nil, "MissingIcon"
  end
  return {
    Uid = Uid,
    Icon = IconViewModel.Icon,
    RarityId = Equip.RarityId,
    NameText = EquipItem.GetEquipDisplayName(Equip),
    IconViewModel = IconViewModel
  }
end

local function TagToBonusType(Tag)
  if "Extra" == Tag then
    return 1
  elseif "First" == Tag then
    return 2
  end
  return nil
end

function M.ResolveBonusType(Uid, bExtra)
  local Meta = M.GetMeta(Uid)
  local Tag = Meta and Meta.Tag or nil
  if nil ~= Tag then
    return TagToBonusType(Tag)
  end
  return true == bExtra and 1 or nil
end

function M.BuildItemContent(Item, Parent, Options)
  if type(Item) ~= "table" or not IsValidUid(Item.Uid) then
    return nil, "InvalidEntry"
  end
  local Model, Reason = M.BuildDisplayModel(Item.Uid)
  if not Model then
    return nil, Reason
  end
  local Opt = type(Options) == "table" and Options or {}
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  Content.Type = M.ITEM_TYPE
  Content.ItemType = M.ITEM_TYPE
  Content.Uuid = Item.Uid
  Content.Id = Item.Id or 1
  Content.Icon = Model.Icon
  Content.ParentWidget = Parent
  Content.Avatar = GWorld and GWorld:GetAvatar() or nil
  Content.Rarity = Model.RarityId
  Content.IsShowDetails = Opt.IsShowDetails ~= false
  Content.bNotShowAccess = true
  Content.bHideLock = true == Opt.bHideLock
  Content.DNASeasonIconViewModel = Model.IconViewModel
  Content.BonusType = M.ResolveBonusType(Item.Uid, Item.bExtra)
  return Content
end

function M.BuildEntry(Uid, Extra, ItemModule)
  if not IsValidUid(Uid) then
    return nil, "InvalidUid"
  end
  local Model, Reason = M.BuildDisplayModel(Uid, ItemModule)
  if not Model then
    return nil, Reason
  end
  local Options = type(Extra) == "table" and Extra or {}
  return {
    ItemType = M.ITEM_TYPE,
    Uid = Uid,
    Id = 1,
    Count = 1,
    Icon = Model.Icon,
    Rarity = M.GetShowRarityId(Model.RarityId),
    RarityId = Model.RarityId,
    bExtra = Options.bExtra == true or nil,
    bIsSpecial = true == Options.bIsSpecial or nil
  }
end

function M.AppendFromInstances(List, Instances, Extra)
  if type(List) ~= "table" or type(Instances) ~= "table" then
    return 0
  end
  local Uids = {}
  for Uid in pairs(Instances) do
    Uids[#Uids + 1] = Uid
  end
  table.sort(Uids, function(A, B)
    return tostring(A) < tostring(B)
  end)
  local Added = 0
  for _, Uid in ipairs(Uids) do
    if not M.IsPreview(Uid) then
      local Instance = Instances[Uid]
      M.RegisterInstances({
        [Uid] = Instance
      })
    end
    local Entry, Reason = M.BuildEntry(Uid, Extra)
    if Entry then
      List[#List + 1] = Entry
      Added = Added + 1
    else
      Log("skip entry Uid=%s Reason=%s", tostring(Uid), tostring(Reason))
    end
  end
  return Added
end

function M.AppendFromRewardBox(List, RewardDump, Extra)
  if type(RewardDump) ~= "table" then
    return 0
  end
  return M.AppendFromInstances(List, RewardDump.DNASeasonEquipInstances, Extra)
end

function M.GetEntryClassPath()
  return M.ENTRY_WIDGET_PATH
end

function M.HasSeasonEntry(List)
  if type(List) ~= "table" then
    return false
  end
  for _, Item in ipairs(List) do
    if type(Item) == "table" and Item.ItemType == M.ITEM_TYPE then
      return true
    end
  end
  return false
end

return M
