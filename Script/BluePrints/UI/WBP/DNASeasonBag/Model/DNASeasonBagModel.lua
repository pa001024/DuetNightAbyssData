local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagData = require("BluePrints.UI.WBP.DNASeasonBag.Model.DNASeasonBagData")
local SeasonBagCraftModel = require("BluePrints.UI.WBP.DNASeasonBag.Model.DNASeasonBagCraftModel")
local SeasonBagDetailModel = require("BluePrints.UI.WBP.DNASeasonBag.Model.DNASeasonBagDetailModel")
local EquipItem = require("BluePrints.UI.WBP.DNASeasonEquip.DNASeasonEquipItem")
local CommonConst = require("CommonConst")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.Common.MVC.Model")

function M:Init()
  M.Super.Init(self)
  self.DataRevision, self.DetailProviders, self.CraftOptions = 0, {}, {}
end

function M:IsReady()
  return self:GetItemModule() ~= nil
end

function M:GetItemModule()
  return SeasonBagData.GetItemModule(self:GetAvatar())
end

function M:OnAvatarDataChanged()
  self.DataRevision = (self.DataRevision or 0) + 1
  local Module = self:GetItemModule()
  if Module then
    Module:InvalidateLocationIndex()
  end
end

function M:GetPages(ContainerType)
  local Pages, Module = SeasonBagData.GetPages(ContainerType), self:GetItemModule()
  local bNextUnlock = false
  for _, Page in ipairs(Pages) do
    Page.bUnlocked = nil ~= Module and (ContainerType == SeasonBagCommon.ContainerType.Bag or Module:IsStashPageUnlocked(Page.PageIndex))
    Page.bCanUnlock = false
    if ContainerType == SeasonBagCommon.ContainerType.Stash and not Page.bUnlocked and not bNextUnlock then
      Page.bCanUnlock = true
      bNextUnlock = true
    end
  end
  return Pages
end

function M:GetPage(ContainerType, PageIndex)
  for _, Page in ipairs(self:GetPages(ContainerType)) do
    if Page.PageIndex == PageIndex then
      return Page
    end
  end
end

function M:GetSlot(ContainerType, PageIndex, SlotIndex)
  local Asset, Uid = SeasonBagData.GetAsset(self:GetAvatar(), ContainerType, PageIndex, SlotIndex)
  local Info = SeasonBagData.GetAssetPresentation(Asset, self:GetAvatar())
  Info.ContainerType, Info.PageIndex, Info.SlotIndex = ContainerType, PageIndex, SlotIndex
  Info.ItemUid, Info.bEmpty, Info.bReady, Info.bResolved = Uid, nil == Uid, self:IsReady(), nil == Uid or nil ~= Asset
  return Info
end

function M:GetSeasonState()
  local Avatar = self:GetAvatar()
  local Season = Avatar and Avatar.DNASeason
  local State = {bReady = false}
  if not Season then
    return State
  end
  local TopStage, TopLevel, TopLevelExp = Season.TopStage, Season.TopLevel, Season.TopLevelExp
  if type(TopStage) ~= "number" or 0 ~= TopStage % 1 or TopStage <= 0 or TopStage > CommonConst.DNASeasonTopStageMax or type(TopLevel) ~= "number" or 0 ~= TopLevel % 1 or TopLevel <= 0 or TopLevel > CommonConst.DNASeasonTopLevelMax or type(TopLevelExp) ~= "number" or 0 ~= TopLevelExp % 1 or TopLevelExp < 0 then
    return State
  end
  State.TopStage, State.TopLevel, State.TopLevelExp = TopStage, TopLevel, TopLevelExp
  local SeasonId = Avatar.DNASeasonSeasonId
  if type(SeasonId) ~= "number" or 0 ~= SeasonId % 1 or SeasonId <= 0 then
    return State
  end
  local TopStageTable = DataMgr and DataMgr.TopStage
  local SeasonStages = type(TopStageTable) == "table" and TopStageTable[SeasonId]
  local StageConfig = type(SeasonStages) == "table" and SeasonStages[TopStage]
  if type(StageConfig) == "table" and StageConfig.DNASeasonId == SeasonId and StageConfig.TopStage == TopStage and type(StageConfig.StageName) == "string" and StageConfig.StageName ~= "" then
    State.StageName = StageConfig.StageName
  end
  local TopLevelTable = DataMgr and DataMgr.TopLevel
  local SeasonLevels = type(TopLevelTable) == "table" and TopLevelTable[SeasonId]
  local StageLevels = type(SeasonLevels) == "table" and SeasonLevels[TopStage]
  local LevelConfig = type(StageLevels) == "table" and StageLevels[TopLevel]
  if type(LevelConfig) ~= "table" or LevelConfig.DNASeasonId ~= SeasonId or LevelConfig.TopStage ~= TopStage or LevelConfig.TopLevel ~= TopLevel then
    return State
  end
  local MaxExp = LevelConfig.TopLevelMaxExp
  if type(MaxExp) ~= "number" or 0 ~= MaxExp % 1 or MaxExp <= 0 then
    return State
  end
  State.bReady, State.MaxExp = true, MaxExp
  State.Progress = math.max(0, math.min(1, TopLevelExp / MaxExp))
  return State
end

function M:GetContainerView(ContainerType, PageIndex)
  local Page = self:GetPage(ContainerType, PageIndex)
  local View = {
    ContainerType = ContainerType,
    PageIndex = PageIndex,
    Slots = {},
    Occupied = 0,
    Capacity = Page and Page.Capacity or 0,
    bUnlocked = Page and Page.bUnlocked or false,
    bReady = self:IsReady()
  }
  for Index = 1, View.Capacity do
    local Slot = self:GetSlot(ContainerType, PageIndex, Index)
    View.Slots[#View.Slots + 1] = Slot
    if not Slot.bEmpty then
      View.Occupied = View.Occupied + 1
    end
  end
  return View
end

function M:GetEquipmentView(bAssist)
  local View = {
    bAssist = bAssist,
    Groups = {},
    bReady = self:IsReady()
  }
  local First, Last = 1, CommonConst.DNASeasonEquipSlotIndex.MainRing2
  if bAssist then
    First, Last = CommonConst.DNASeasonEquipSlotIndex.Assist1Amulet, CommonConst.DNASeasonEquipSlotIndex.Max
  end
  for Index = First, Last do
    local GroupIndex = bAssist and (Index <= CommonConst.DNASeasonEquipSlotIndex.Assist1Shield and 1 or 2) or 1
    View.Groups[GroupIndex] = View.Groups[GroupIndex] or {}
    local Group = View.Groups[GroupIndex]
    Group[#Group + 1] = self:GetSlot(SeasonBagCommon.ContainerType.Equip, 0, Index)
  end
  return View
end

function M:GetTemporaryView()
  local Module = self:GetItemModule()
  local View = {
    Items = {},
    bReady = nil ~= Module,
    bOrderReady = nil ~= Module
  }
  local Ordered = {}
  for Index, Uid in ipairs(Module and Module.TemporaryBag or {}) do
    local Asset = Module:GetDNASeasonAsset(Uid)
    local Info = SeasonBagData.GetAssetPresentation(Asset, self:GetAvatar())
    if Asset and Asset.IsEquip and Asset:IsEquip() then
      Info.Name = EquipItem.GetEquipDisplayName(Asset)
    end
    Info.ItemUid, Info.TemporarySlotIndex, Info.bResolved = Uid, Index, nil ~= Asset
    Info.bReady, Info.bEmpty = true, false
    Ordered[#Ordered + 1] = Info
    if not Asset then
      View.bOrderReady = false
    end
  end
  for Index = #Ordered, 1, -1 do
    View.Items[#View.Items + 1] = Ordered[Index]
  end
  View.Count = #View.Items
  return View
end

function M:IsSelectionValid(Selection)
  if not Selection then
    return false
  end
  local Slot = self:GetSlot(Selection.ContainerType, Selection.PageIndex, Selection.SlotIndex)
  return Slot.bReady and Slot.bResolved and not Slot.bEmpty and Slot.ItemUid == Selection.ItemUid
end

function M:FindSelection(ItemUid)
  local Module = self:GetItemModule()
  if not Module or not ItemUid then
    return
  end
  for _, Location in ipairs(Module:GetDNASeasonAssetLocations(ItemUid)) do
    local Slot = self:GetSlot(Location.ContainerType, Location.PageIndex, Location.SlotIndex)
    if Slot.bResolved and Slot.ItemUid == ItemUid then
      return Slot
    end
  end
end

function M:GetCraftView(State)
  return SeasonBagCraftModel.GetView(self, State)
end

function M:GetDetailView(Panel, State, DetailContext)
  return SeasonBagDetailModel.GetView(self, Panel, State, DetailContext)
end

function M:Destory()
  self.DataRevision, self.DetailProviders, self.CraftOptions = nil, nil, nil
  M.Super.Destory(self)
end

return M
