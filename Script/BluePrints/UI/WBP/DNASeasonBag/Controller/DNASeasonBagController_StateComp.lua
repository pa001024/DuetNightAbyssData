local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagCraftModel = require("BluePrints.UI.WBP.DNASeasonBag.Model.DNASeasonBagCraftModel")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local pairs, ipairs = pairs, _ENV.ipairs
local Component = {}
local PunchModeOrder = {
  SeasonBagCommon.PunchMode.Add,
  SeasonBagCommon.PunchMode.Inlay,
  SeasonBagCommon.PunchMode.Detach
}
local InlayBagPageIndex = 3

local function HasInlayPreviewQuantity(Controller, Slot, SocketIndex)
  local Used = 1
  for Index, Uid in pairs(Controller.InlayPreviewUids or {}) do
    if Index ~= SocketIndex and Uid == Slot.ItemUid then
      Used = Used + 1
    end
  end
  return Used <= (Slot.Count or 1)
end

local function SameSelection(Left, Right)
  if not Left or not Right then
    return Left == Right
  end
  return Left.ContainerType == Right.ContainerType and Left.PageIndex == Right.PageIndex and Left.SlotIndex == Right.SlotIndex and Left.ItemUid == Right.ItemUid
end

function Component:IsSellBackpackLocked()
  return self.LeftPanel == SeasonBagCommon.LeftPanel.Craft and self.CraftType == SeasonBagCommon.CraftType.Sell
end

function Component:LockSellBackpack()
  self.RightPanel = SeasonBagCommon.RightPanel.Backpack
  self.Selection = nil
end

function Component:IsEnchantSelectionLocked()
  return self.PendingOperation ~= nil and self.PendingOperation.Operation == "Enchant" or nil ~= self.EnchantCandidates
end

function Component:ShowPunchInlayBag()
  if self.LeftPanel ~= SeasonBagCommon.LeftPanel.Craft or self.CraftType ~= SeasonBagCommon.CraftType.Punch or not self.CraftSelection then
    return false
  end
  local Page = self:GetModel():GetPage(SeasonBagCommon.ContainerType.Bag, InlayBagPageIndex)
  if not Page or not Page.bUnlocked then
    return false
  end
  self.RightPanel, self.BagPageIndex, self.Selection = SeasonBagCommon.RightPanel.Backpack, InlayBagPageIndex, nil
  return true
end

function Component:CompletePunchDetach()
  local Pending = self.PendingPunchDetach
  if not Pending then
    return false
  end
  if not (self.LeftPanel == SeasonBagCommon.LeftPanel.Craft and self.CraftType == SeasonBagCommon.CraftType.Punch and self.CraftSelection) or self.CraftSelection.ItemUid ~= Pending.ItemUid then
    self.PendingPunchDetach = nil
    return false
  end
  if not Pending.bSucceeded then
    return false
  end
  local Info = self:GetModel():FindSelection(Pending.ItemUid)
  if not (Info and Info.Sockets) or 0 == #Info.Sockets then
    return false
  end
  for _, Socket in ipairs(Info.Sockets) do
    if not Socket.bEmpty then
      return false
    end
  end
  self.PendingPunchDetach, self.PunchMode = nil, SeasonBagCommon.PunchMode.Inlay
  self.InlayPreviewUids = {}
  self.SocketIndex, self.InlayItemUid, self.InlayPreviewSocketIndex = nil, nil, nil
  self:NormalizeInlaySocketSelection()
  self:ShowPunchInlayBag()
  return true
end

function Component:SyncInlayPreviewSelection()
  local PreviewUids = self.InlayPreviewUids or {}
  local InlayItemUid = self.SocketIndex and PreviewUids[self.SocketIndex] or nil
  self.InlayItemUid = InlayItemUid
  self.InlayPreviewSocketIndex = InlayItemUid and self.SocketIndex or nil
end

function Component:ResetState()
  self.LeftPanel, self.RightPanel = SeasonBagCommon.LeftPanel.None, SeasonBagCommon.RightPanel.Backpack
  self.BagPageIndex, self.StashPageIndex, self.Selection, self.CraftSelection, self.DetailPanel, self.DetailContext = nil, nil, nil, nil, nil, nil
  self.CurrentSortRule = SeasonBagCommon.SortRule.Score
  self.CraftType, self.RecycleMode, self.PunchMode = SeasonBagCommon.CraftType.Sell, SeasonBagCommon.RecycleMode.Breakdown, SeasonBagCommon.PunchMode.Add
  self.EnchantCandidates, self.PendingRecycleConfirm = nil, nil
  self.RecycleCounts = {}
  self.SocketIndex, self.InlayItemUid, self.InlayPreviewSocketIndex, self.AffixSlot, self.TemperingPoolId, self.TemperingAffixId = nil, nil, nil, nil, nil, nil
  self.InlayPreviewUids = {}
  self.PendingPunchDetach = nil
end

function Component:GetState()
  local InlayPreviewUids = {}
  local Counts = {}
  for Uid, Count in pairs(self.RecycleCounts or {}) do
    Counts[Uid] = Count
  end
  for SocketIndex, ItemUid in pairs(self.InlayPreviewUids or {}) do
    InlayPreviewUids[SocketIndex] = ItemUid
  end
  return {
    LeftPanel = self.LeftPanel,
    RightPanel = self.RightPanel,
    BagPageIndex = self.BagPageIndex,
    bRecycleOnly = self:IsRecycleOnly(),
    bSellBackpackLocked = self:IsSellBackpackLocked(),
    StashPageIndex = self.StashPageIndex,
    Selection = self.Selection,
    CraftSelection = self.CraftSelection,
    CraftType = self.CraftType,
    RecycleMode = self.RecycleMode,
    PunchMode = self.PunchMode,
    RecycleCounts = Counts,
    SocketIndex = self.SocketIndex,
    InlayItemUid = self.InlayItemUid,
    InlayPreviewSocketIndex = self.InlayPreviewSocketIndex,
    InlayPreviewUids = InlayPreviewUids,
    AffixSlot = self.AffixSlot,
    TemperingPoolId = self.TemperingPoolId,
    TemperingAffixId = self.TemperingAffixId,
    DetailPanel = self.DetailPanel,
    EnchantCandidates = self.EnchantCandidates,
    bBusy = self.PendingOperation ~= nil or nil ~= self.PendingRecycleConfirm or nil ~= self.PendingPunchDetach or self.EnchantCandidates ~= nil,
    bCandidatePopupReady = self:HasDetailConfiguration("EnchantCandidates")
  }
end

function Component:NotifyStateChanged()
  self:NotifyEvent(SeasonBagCommon.Event.OnStateChanged, self:GetState())
end

function Component:SetLeftPanel(Panel)
  if not SeasonBagCommon.LeftPanel[Panel] then
    return false
  end
  if self:IsEnchantSelectionLocked() then
    return false, SeasonBagCommon.Reason.Busy
  end
  local bRecycleOnly = self:IsRecycleOnly()
  if bRecycleOnly and Panel == SeasonBagCommon.LeftPanel.Stash then
    return false, SeasonBagCommon.Reason.DungeonRestricted
  end
  local bResetCraft = bRecycleOnly and Panel == SeasonBagCommon.LeftPanel.Craft and self.CraftType ~= SeasonBagCommon.CraftType.Sell
  if bResetCraft then
    self.CraftType, self.RecycleMode = SeasonBagCommon.CraftType.Sell, SeasonBagCommon.RecycleMode.Breakdown
    self:ClearCraftSelection(false)
  end
  if self.LeftPanel == Panel then
    local bRepairSellBackpackLock = false
    if Panel == SeasonBagCommon.LeftPanel.Craft and self.CraftType == SeasonBagCommon.CraftType.Sell then
      bRepairSellBackpackLock = self.RightPanel ~= SeasonBagCommon.RightPanel.Backpack
      self:LockSellBackpack()
    end
    if bResetCraft or bRepairSellBackpackLock then
      self:NotifyStateChanged()
    end
    return true
  end
  local bClosingLeft = Panel == SeasonBagCommon.LeftPanel.None
  self.LeftPanel = Panel
  if Panel == SeasonBagCommon.LeftPanel.Stash then
    self.Selection = nil
  end
  if bClosingLeft and self.RightPanel ~= SeasonBagCommon.RightPanel.Backpack then
    self.RightPanel, self.Selection = SeasonBagCommon.RightPanel.Backpack, nil
  end
  if self:IsSellBackpackLocked() then
    self:LockSellBackpack()
  end
  self:ClearCraftSelection(false)
  self:NotifyStateChanged()
  return true
end

function Component:SetRightPanel(Panel)
  if not SeasonBagCommon.RightPanel[Panel] then
    return false
  end
  if self:IsSellBackpackLocked() and Panel ~= SeasonBagCommon.RightPanel.Backpack then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  self.RightPanel, self.Selection = Panel, nil
  self:NotifyStateChanged()
  return true
end

function Component:SelectPage(ContainerType, PageIndex)
  if self:IsRecycleOnly() and ContainerType == SeasonBagCommon.ContainerType.Stash then
    return false, SeasonBagCommon.Reason.DungeonRestricted
  end
  if self:IsSellBackpackLocked() and ContainerType ~= SeasonBagCommon.ContainerType.Bag then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  local Page = self:GetModel():GetPage(ContainerType, PageIndex)
  if not Page then
    return false, SeasonBagCommon.Reason.InvalidPosition
  end
  if not Page.bUnlocked and (ContainerType ~= SeasonBagCommon.ContainerType.Stash or not Page.bCanUnlock) then
    return false, SeasonBagCommon.Reason.StashLocked
  end
  local PreviousBagPageIndex, PreviousStashPageIndex = self.BagPageIndex, self.StashPageIndex
  if ContainerType == SeasonBagCommon.ContainerType.Bag then
    if self.BagPageIndex ~= PageIndex and self.LeftPanel == SeasonBagCommon.LeftPanel.Craft and self.CraftType == SeasonBagCommon.CraftType.Sell then
      self.RecycleCounts = {}
    end
    self.BagPageIndex = PageIndex
  elseif ContainerType == SeasonBagCommon.ContainerType.Stash then
    self.StashPageIndex = PageIndex
  else
    return false, SeasonBagCommon.Reason.InvalidPosition
  end
  if self.BagPageIndex ~= PreviousBagPageIndex or self.StashPageIndex ~= PreviousStashPageIndex then
    self.CurrentSortRule = SeasonBagCommon.SortRule.Score
  end
  self.Selection = nil
  self:NotifyStateChanged()
  return true
end

function Component:ClearCraftSelection(bNotify)
  if self:IsEnchantSelectionLocked() then
    return false, SeasonBagCommon.Reason.Busy
  end
  self.CraftSelection, self.EnchantCandidates = nil, nil
  self.RecycleCounts = {}
  self.SocketIndex, self.InlayItemUid, self.InlayPreviewSocketIndex, self.AffixSlot, self.TemperingPoolId, self.TemperingAffixId = nil, nil, nil, nil, nil, nil
  self.InlayPreviewUids = {}
  self.PendingPunchDetach = nil
  if false ~= bNotify then
    self:NotifyStateChanged()
  end
  local CraftWidget = IsValid(self.BagView) and self.BagView:GetCraftWidget()
  if CraftWidget and IsValid(CraftWidget) and CraftWidget.OnCraftSlotSelected then
    CraftWidget:OnCraftSlotSelected(nil)
  end
  return true
end

function Component:NormalizeInlaySocketSelection(View)
  if self.CraftType ~= SeasonBagCommon.CraftType.Punch or self.PunchMode ~= SeasonBagCommon.PunchMode.Inlay or not self.CraftSelection then
    return false
  end
  View = View or self:GetModel():GetCraftView(self:GetState())
  local FirstEmpty, FirstPreview, bCurrentValid = nil, nil, false
  local Previews = self.InlayPreviewUids or {}
  for _, Socket in ipairs(View.Equip and View.Equip.Sockets or {}) do
    local bPreview = Previews[Socket.SocketIndex] ~= nil
    if bPreview and not FirstPreview then
      FirstPreview = Socket.SocketIndex
    end
    if Socket.SocketIndex == self.SocketIndex then
      bCurrentValid = Socket.bEmpty or bPreview
    end
    if Socket.bEmpty and not FirstEmpty then
      FirstEmpty = Socket.SocketIndex
    end
  end
  if bCurrentValid then
    return false
  end
  local Target = FirstEmpty or FirstPreview
  if self.SocketIndex == Target then
    return false
  end
  self.SocketIndex = Target
  self:SyncInlayPreviewSelection()
  return true
end

function Component:NormalizePunchMode(bForceDefault)
  if self.CraftType ~= SeasonBagCommon.CraftType.Punch or not self.CraftSelection then
    return false
  end
  local View = self:GetModel():GetCraftView(self:GetState())
  local Modes = View.PunchModes
  local bModeChanged = false
  if Modes and (bForceDefault or not Modes[self.PunchMode]) then
    for _, Mode in ipairs(PunchModeOrder) do
      if Modes[Mode] then
        bModeChanged = self.PunchMode ~= Mode
        self.PunchMode = Mode
        break
      end
    end
  end
  return self:NormalizeInlaySocketSelection(View) or bModeChanged
end

function Component:SetCraftType(CraftType)
  if not SeasonBagCommon.CraftType[CraftType] then
    return false
  end
  if self:IsRecycleOnly() and CraftType ~= SeasonBagCommon.CraftType.Sell then
    return false, SeasonBagCommon.Reason.DungeonRestricted
  end
  if self:IsEnchantSelectionLocked() then
    return false, SeasonBagCommon.Reason.Busy
  end
  if self.CraftType == CraftType then
    if CraftType == SeasonBagCommon.CraftType.Sell and self:IsSellBackpackLocked() and self.RightPanel ~= SeasonBagCommon.RightPanel.Backpack then
      self:LockSellBackpack()
      self:NotifyStateChanged()
    end
    return true
  end
  self.CraftType = CraftType
  if CraftType == SeasonBagCommon.CraftType.Sell then
    self.RecycleMode = SeasonBagCommon.RecycleMode.Breakdown
    self.RightPanel = SeasonBagCommon.RightPanel.Backpack
  end
  self:ClearCraftSelection(false)
  if self:IsSellBackpackLocked() then
    self:LockSellBackpack()
  end
  self:NotifyStateChanged()
  return true
end

function Component:AutoSelectRecycleItems(RecycleMode)
  if self.LeftPanel ~= SeasonBagCommon.LeftPanel.Craft or self.CraftType ~= SeasonBagCommon.CraftType.Sell then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  RecycleMode = RecycleMode or self.RecycleMode
  if not SeasonBagCommon.RecycleMode[RecycleMode] then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  if self.PendingOperation or self.PendingRecycleConfirm or self:IsEnchantSelectionLocked() then
    return false, SeasonBagCommon.Reason.Busy
  end
  local Model = self:GetModel()
  local ItemModule = Model and Model:GetItemModule()
  if not (Model and Model:IsReady() and ItemModule) or not ItemModule.GetContainer then
    return false, SeasonBagCommon.Reason.DataUnavailable
  end
  local BagType = SeasonBagCommon.ContainerType.Bag
  local ActiveBagPageIndex = self.BagPageIndex
  local Locations = {}
  local Page = ActiveBagPageIndex and Model:GetPage(BagType, ActiveBagPageIndex)
  if Page and Page.bUnlocked then
    local Container = ItemModule:GetContainer(BagType, Page.PageIndex)
    if Container and Container.ForeachSlot then
      Container:ForeachSlot(function(SlotIndex, ItemUid)
        if nil ~= ItemUid and "" ~= ItemUid then
          Locations[#Locations + 1] = {
            ContainerType = BagType,
            PageIndex = Page.PageIndex,
            SlotIndex = SlotIndex,
            ItemUid = ItemUid
          }
        end
      end)
    end
  end
  local TargetState = self:GetState()
  TargetState.RecycleMode = RecycleMode
  local Counts, bAddedEquip = {}, false
  for _, Location in ipairs(Locations) do
    local Slot = Model:GetSlot(Location.ContainerType, Location.PageIndex, Location.SlotIndex)
    local Count = Slot.bEquip and 1 or Slot.Count
    if Slot.bReady and Slot.bResolved and not Slot.bEmpty and (Slot.bEquip or Slot.bInlay) and Slot.ItemUid == Location.ItemUid and not Counts[Location.ItemUid] and type(Count) == "number" and Count > 0 and Count == math.floor(Count) then
      local Selection = SeasonBagCraftModel.GetRecycleSelection(Model, Location.ItemUid, self:IsRecycleOnly(), ActiveBagPageIndex)
      if Selection and Selection.ContainerType == Location.ContainerType and Selection.PageIndex == Location.PageIndex and Selection.SlotIndex == Location.SlotIndex and not SeasonBagUI.GetCraftItemDisabledReason(Selection, TargetState) then
        Counts[Location.ItemUid] = Count
        if Slot.bEquip and not self.RecycleCounts[Location.ItemUid] then
          bAddedEquip = true
        end
      end
    end
  end
  if next(Counts) == nil then
    if self.RecycleMode ~= RecycleMode then
      self.RecycleMode = RecycleMode
      self:NotifyStateChanged()
    end
    return true
  end
  self.RecycleMode, self.RecycleCounts = RecycleMode, Counts
  self:NotifyStateChanged()
  if bAddedEquip then
    self:NotifyEvent(SeasonBagCommon.Event.OnCraftEquipPlaced)
  end
  return true
end

function Component:SetCraftMode(Field, Value)
  if self:IsEnchantSelectionLocked() then
    return false, SeasonBagCommon.Reason.Busy
  end
  local Enum = "RecycleMode" == Field and SeasonBagCommon.RecycleMode or "PunchMode" == Field and SeasonBagCommon.PunchMode
  if not Enum or not Enum[Value] then
    return false
  end
  if "RecycleMode" == Field and Value == SeasonBagCommon.RecycleMode.Breakdown and self.CraftType == SeasonBagCommon.CraftType.Sell then
    local Model, Counts = self:GetModel(), {}
    local TargetState = self:GetState()
    TargetState.RecycleMode = Value
    for ItemUid, Count in pairs(self.RecycleCounts) do
      local Selection = SeasonBagCraftModel.GetRecycleSelection(Model, ItemUid, self:IsRecycleOnly(), self.BagPageIndex)
      if Selection and not SeasonBagUI.GetCraftItemDisabledReason(Selection, TargetState) then
        Counts[ItemUid] = Count
      end
    end
    self.RecycleCounts = Counts
  end
  self[Field] = Value
  if "PunchMode" == Field then
    self.PendingPunchDetach = nil
    self:NormalizeInlaySocketSelection()
  end
  self:NotifyStateChanged()
  return true
end

function Component:SetCraftParameter(Field, Value)
  if self:IsEnchantSelectionLocked() then
    return false, SeasonBagCommon.Reason.Busy
  end
  if "SocketIndex" ~= Field and "InlayItemUid" ~= Field and "AffixSlot" ~= Field and "TemperingPoolId" ~= Field and "TemperingAffixId" ~= Field then
    return false
  end
  if "InlayItemUid" == Field and self.SocketIndex then
    self.InlayPreviewUids = self.InlayPreviewUids or {}
    if self.InlayPreviewUids[self.SocketIndex] == Value then
      return true
    end
  end
  if "TemperingPoolId" == Field and self.TemperingPoolId ~= Value then
    self.TemperingAffixId = nil
  end
  self[Field] = Value
  if "SocketIndex" == Field then
    self:SyncInlayPreviewSelection()
  elseif "InlayItemUid" == Field and self.SocketIndex then
    self.InlayPreviewUids[self.SocketIndex] = Value
    self:SyncInlayPreviewSelection()
  end
  if "InlayItemUid" == Field then
    self:NotifyStateChanged()
  end
  return true
end

function Component:ClearSelection()
  if not self.Selection then
    return false
  end
  self.Selection = nil
  self:NotifyEvent(SeasonBagCommon.Event.OnSelectionChanged, self:GetState())
  return true
end

function Component:RequestReturnCraftItem(Source)
  local Reason = SeasonBagCommon.Reason
  if self.LeftPanel ~= SeasonBagCommon.LeftPanel.Craft or self.CraftType == SeasonBagCommon.CraftType.Sell then
    return false, Reason.InvalidTarget
  end
  if self:GetState().bBusy or self:IsEnchantSelectionLocked() or self.DetailPanel then
    return false, Reason.Busy
  end
  if not (Source and self.CraftSelection) or self.CraftSelection.ItemUid ~= Source.ItemUid then
    return false, Reason.InvalidTarget
  end
  local Types = SeasonBagCommon.ContainerType
  if Source.ContainerType ~= Types.Bag and Source.ContainerType ~= Types.Equip then
    return false, Reason.InvalidTarget
  end
  local Model = self:GetModel()
  if not Model:IsSelectionValid(Source) then
    return false, Reason.InvalidPosition
  end
  return self:ClearCraftSelection()
end

function Component:RequestPlaceCraftItem(Source, SocketIndex, TargetItemUid)
  local Reason = SeasonBagCommon.Reason
  if self.LeftPanel ~= SeasonBagCommon.LeftPanel.Craft then
    return false, Reason.InvalidTarget
  end
  if self:GetState().bBusy or self:IsEnchantSelectionLocked() or self.DetailPanel then
    return false, Reason.Busy
  end
  local Types = SeasonBagCommon.ContainerType
  if not Source or Source.ContainerType ~= Types.Bag and Source.ContainerType ~= Types.Equip then
    return false, Reason.InvalidPosition
  end
  if Source.ContainerType == Types.Equip and (self.CraftType == SeasonBagCommon.CraftType.Sell or nil ~= SocketIndex) then
    return false, Reason.InvalidPosition
  end
  local Model = self:GetModel()
  if not Model:IsSelectionValid(Source) then
    return false, Reason.InvalidPosition
  end
  local Slot = Model:GetSlot(Source.ContainerType, Source.PageIndex, Source.SlotIndex)
  if nil ~= SocketIndex then
    if not (self.CraftType == SeasonBagCommon.CraftType.Punch and self.PunchMode == SeasonBagCommon.PunchMode.Inlay and not Slot.bEquip and SeasonBagUI.IsInlayResource(Slot.ItemId) and self.CraftSelection) or self.CraftSelection.ItemUid ~= TargetItemUid then
      return false, Reason.InvalidTarget
    end
    local Equip = Model:FindSelection(TargetItemUid)
    local Socket = Equip and Equip.Sockets and Equip.Sockets[SocketIndex]
    if not Socket then
      return false, Reason.InvalidTarget
    end
    if not HasInlayPreviewQuantity(self, Slot, SocketIndex) then
      return false, Reason.InvalidTarget
    end
    local Disabled = SeasonBagUI.GetCraftItemDisabledReason(Equip, self)
    if Disabled then
      return false, Disabled
    end
    self.SocketIndex = SocketIndex
    self.InlayPreviewUids = self.InlayPreviewUids or {}
    self.InlayPreviewUids[SocketIndex] = Slot.ItemUid
    self:SyncInlayPreviewSelection()
    self:NotifyStateChanged()
    self:NotifyEvent(SeasonBagCommon.Event.OnCraftInlayPlaced)
    return true
  end
  if self.CraftType ~= SeasonBagCommon.CraftType.Sell and not Slot.bEquip then
    return false, Reason.InvalidTarget
  end
  local Disabled = SeasonBagUI.GetCraftItemDisabledReason(Slot, self)
  if Disabled then
    return false, Disabled
  end
  if self.CraftType == SeasonBagCommon.CraftType.Sell then
    local Valid, Reject = SeasonBagCraftModel.GetRecycleSelection(Model, Slot.ItemUid, self:IsRecycleOnly(), self.BagPageIndex)
    if not Valid then
      return false, Reject
    end
    if self.RecycleCounts[Slot.ItemUid] then
      return true
    end
  elseif self.CraftSelection and self.CraftSelection.ItemUid == Slot.ItemUid then
    return true
  end
  return self:ToggleCraftSlot(Slot.ContainerType, Slot.PageIndex, Slot.SlotIndex)
end

function Component:SelectSlot(ContainerType, PageIndex, SlotIndex, bNotify)
  if self:IsRecycleOnly() and ContainerType == SeasonBagCommon.ContainerType.Stash then
    return false, SeasonBagCommon.Reason.DungeonRestricted
  end
  local Slot = self:GetModel():GetSlot(ContainerType, PageIndex, SlotIndex)
  if not Slot.bReady or not Slot.bResolved then
    return false, SeasonBagCommon.Reason.DataUnavailable
  end
  local Previous = self.Selection
  self.Selection = not Slot.bEmpty and Slot or nil
  if false ~= bNotify and self.LeftPanel ~= SeasonBagCommon.LeftPanel.Craft then
    self:NotifyStateChanged()
  elseif not SameSelection(Previous, self.Selection) then
    self:NotifyEvent(SeasonBagCommon.Event.OnSelectionChanged, self:GetState())
  end
  return true
end

function Component:ClearRecycleItem(Info)
  if self.LeftPanel ~= SeasonBagCommon.LeftPanel.Craft or self.CraftType ~= SeasonBagCommon.CraftType.Sell then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  if self:GetState().bBusy then
    return false, SeasonBagCommon.Reason.Busy
  end
  if not Info or not self:GetModel():IsSelectionValid(Info) then
    return false, SeasonBagCommon.Reason.InvalidPosition
  end
  local Selection, Reason = SeasonBagCraftModel.GetRecycleSelection(self:GetModel(), Info.ItemUid, self:IsRecycleOnly(), self.BagPageIndex)
  if not Selection or not Selection.bInlay then
    return false, Reason or SeasonBagCommon.Reason.InvalidTarget
  end
  self.RecycleCounts[Info.ItemUid] = nil
  self:NotifyEvent(SeasonBagCommon.Event.OnRecycleQuantityChanged, self:GetState(), Info.ItemUid)
  return true
end

function Component:ToggleCraftSlot(ContainerType, PageIndex, SlotIndex)
  if self.LeftPanel ~= SeasonBagCommon.LeftPanel.Craft then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  if self:IsRecycleOnly() and ContainerType == SeasonBagCommon.ContainerType.Stash then
    return false, SeasonBagCommon.Reason.DungeonRestricted
  end
  if self:IsEnchantSelectionLocked() then
    return false, SeasonBagCommon.Reason.Busy
  end
  if self.CraftType == SeasonBagCommon.CraftType.Sell and self:GetState().bBusy then
    return false, SeasonBagCommon.Reason.Busy
  end
  local Slot = self:GetModel():GetSlot(ContainerType, PageIndex, SlotIndex)
  if not Slot.bReady or not Slot.bResolved then
    return false, SeasonBagCommon.Reason.DataUnavailable
  end
  local bAddedEquip = false
  local bPlacedInlay = false
  if not Slot.bEmpty then
    if self.CraftType == SeasonBagCommon.CraftType.Sell then
      if ContainerType ~= SeasonBagCommon.ContainerType.Bag or PageIndex ~= self.BagPageIndex then
        return false, SeasonBagCommon.Reason.InvalidPosition
      end
    elseif not Slot.bEquip then
      local Equip = self.CraftSelection and self:GetModel():FindSelection(self.CraftSelection.ItemUid)
      if not (self.CraftType == SeasonBagCommon.CraftType.Punch and self.PunchMode == SeasonBagCommon.PunchMode.Inlay and ContainerType == SeasonBagCommon.ContainerType.Bag and SeasonBagUI.IsInlayResource(Slot.ItemId) and Equip and Equip.Sockets) or not Equip.Sockets[self.SocketIndex] then
        return false, SeasonBagCommon.Reason.InvalidTarget
      end
    end
    local DisabledReason = SeasonBagUI.GetCraftItemDisabledReason(Slot, self)
    if DisabledReason then
      return false, DisabledReason
    end
    if self.CraftType == SeasonBagCommon.CraftType.Sell then
      local Selection, Reason = SeasonBagCraftModel.GetRecycleSelection(self:GetModel(), Slot.ItemUid, self:IsRecycleOnly(), self.BagPageIndex)
      if not Selection then
        return false, Reason
      end
      if Slot.bInlay then
        local MaxCount = Slot.Count
        if type(MaxCount) ~= "number" or MaxCount < 1 or MaxCount ~= math.floor(MaxCount) then
          return false, SeasonBagCommon.Reason.DataUnavailable
        end
        local Count = self.RecycleCounts[Slot.ItemUid] or 0
        if MaxCount <= Count then
          return true
        end
        self.RecycleCounts[Slot.ItemUid] = Count + 1
        self:NotifyEvent(SeasonBagCommon.Event.OnRecycleQuantityChanged, self:GetState(), Slot.ItemUid)
        return true
      end
      local bFound = self.RecycleCounts[Slot.ItemUid] ~= nil
      if bFound then
        self.RecycleCounts[Slot.ItemUid] = nil
      else
        self.RecycleCounts[Slot.ItemUid] = 1
      end
      bAddedEquip = not bFound and Slot.bEquip
    elseif Slot.bEquip then
      if self.CraftSelection and self.CraftSelection.ItemUid == Slot.ItemUid then
        self:ClearCraftSelection(false)
        self:NotifyStateChanged()
        return true
      end
      local bNewCraftSelection = not self.CraftSelection or self.CraftSelection.ItemUid ~= Slot.ItemUid
      if bNewCraftSelection then
        self:ClearCraftSelection(false)
      end
      self.CraftSelection = Slot
      bAddedEquip = bNewCraftSelection
      if self.CraftType == SeasonBagCommon.CraftType.Enchant and Slot.EnchantAffixIdIndex and Slot.EnchantAffixIdIndex > 0 then
        self.AffixSlot = Slot.EnchantAffixIdIndex
      end
      if bNewCraftSelection then
        self:NormalizePunchMode(true)
      end
    elseif self.CraftType == SeasonBagCommon.CraftType.Punch then
      self.InlayPreviewUids = self.InlayPreviewUids or {}
      if self.SocketIndex then
        if not HasInlayPreviewQuantity(self, Slot, self.SocketIndex) then
          return false, SeasonBagCommon.Reason.InvalidTarget
        end
        self.InlayPreviewUids[self.SocketIndex] = Slot.ItemUid
        bPlacedInlay = true
        local Equip = self:GetModel():FindSelection(self.CraftSelection.ItemUid)
        for _, Socket in ipairs(Equip and Equip.Sockets or {}) do
          if Socket.bEmpty and not self.InlayPreviewUids[Socket.SocketIndex] then
            self.SocketIndex = Socket.SocketIndex
            break
          end
        end
      end
      self:SyncInlayPreviewSelection()
    end
  end
  self:NotifyStateChanged()
  local CraftWidget = IsValid(self.BagView) and self.BagView:GetCraftWidget()
  if CraftWidget and IsValid(CraftWidget) and CraftWidget.OnCraftSlotSelected then
    CraftWidget:OnCraftSlotSelected(Slot)
  end
  if bAddedEquip then
    self:NotifyEvent(SeasonBagCommon.Event.OnCraftEquipPlaced)
  end
  if bPlacedInlay then
    self:NotifyEvent(SeasonBagCommon.Event.OnCraftInlayPlaced)
  end
  return true
end

function Component:ClearInvalidInlayPreviews()
  local PreviewUids = self.InlayPreviewUids or {}
  local Info = self.CraftSelection and self:GetModel():FindSelection(self.CraftSelection.ItemUid)
  local bChanged = false
  for SocketIndex, ItemUid in pairs(PreviewUids) do
    local Socket = Info and Info.Sockets and Info.Sockets[SocketIndex]
    if not Socket or Socket.ItemUid == ItemUid or not self:GetModel():FindSelection(ItemUid) then
      PreviewUids[SocketIndex], bChanged = nil, true
    end
  end
  self:SyncInlayPreviewSelection()
  return bChanged
end

function Component:GetSlotAction(ContainerType, BagTipsType, bSelectTag, bEquip)
  if self.LeftPanel == SeasonBagCommon.LeftPanel.Craft then
    if BagTipsType == SeasonBagCommon.BagTipsType.CraftMaterial then
      return ""
    end
    if BagTipsType == SeasonBagCommon.BagTipsType.CraftStash then
      return "Unselect"
    end
    if self.CraftType == SeasonBagCommon.CraftType.Sell and false == bEquip and ContainerType == SeasonBagCommon.ContainerType.Bag then
      return "Select"
    end
    return bSelectTag and "Unselect" or "Select"
  end
  if self.LeftPanel == SeasonBagCommon.LeftPanel.Stash then
    if self.RightPanel == SeasonBagCommon.RightPanel.Equipping and ContainerType == SeasonBagCommon.ContainerType.Stash and bEquip then
      return "Equip"
    end
    return ContainerType == SeasonBagCommon.ContainerType.Stash and "Withdraw" or "Deposit"
  end
  return ContainerType == SeasonBagCommon.ContainerType.Equip and "Unequip" or "Equip"
end

function Component:NavigateBack()
  if self:IsEnchantSelectionLocked() then
    return true
  end
  if self.DetailPanel then
    self:CloseDetailPanel()
    self:NotifyStateChanged()
    return true
  end
  if self.LeftPanel ~= SeasonBagCommon.LeftPanel.None then
    self:SetLeftPanel(SeasonBagCommon.LeftPanel.None)
    return true
  end
  return false
end

return Component
