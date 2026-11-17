local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagCraftModel = require("BluePrints.UI.WBP.DNASeasonBag.Model.DNASeasonBagCraftModel")
local SeasonItemUtils = require("Utils.DNASeasonItemUtils")
local CommonConst = require("CommonConst")
local pairs, ipairs, type, pcall, error, math_floor = pairs, ipairs, type, pcall, error, math.floor
local Component = {}
local DungeonForbiddenOperations = {
  UnlockStash = true,
  PunchAdd = true,
  PunchInlay = true,
  PunchDetach = true,
  Enchant = true,
  EnchantSelect = true,
  Temper = true,
  Masterwork = true
}

function Component:CreateOperationCallback(Operation, Token, OnResult)
  local Avatar, Session, Interaction = self:GetAvatar(), self.SessionId, self.InteractionId
  return function(Ret, ...)
    if not self.bInited or self.SessionId ~= Session or self.InteractionId ~= Interaction or self:GetAvatar() ~= Avatar or self.PendingOperation ~= Token then
      return
    end
    self.PendingOperation = nil
    local Parsed, ParseError = true
    if OnResult then
      Parsed, ParseError = pcall(OnResult, Ret, ...)
    end
    self:NotifyStateChanged()
    self:NotifyEvent(SeasonBagCommon.Event.OnOperationFinished, Operation, Ret, ...)
    if not Parsed then
      error(ParseError, 0)
    end
  end
end

function Component:SendOperation(Operation, Send, OnResult)
  if self:IsRecycleOnly() and DungeonForbiddenOperations[Operation] then
    return false, SeasonBagCommon.Reason.DungeonRestricted
  end
  if not self.bInited or not self:GetModel():IsReady() then
    return false, SeasonBagCommon.Reason.DataUnavailable
  end
  if self.PendingOperation then
    return false, SeasonBagCommon.Reason.Busy
  end
  local Token = {Operation = Operation}
  self.PendingOperation = Token
  local Ok, Err = pcall(Send, self:CreateOperationCallback(Operation, Token, OnResult))
  if not Ok then
    if self.PendingOperation == Token then
      self.PendingOperation = nil
    end
    error(Err, 0)
  end
  self:NotifyStateChanged()
  return true
end

function Component:ValidateMove(Source, Target)
  if self:IsRecycleOnly() and (Source and Source.ContainerType == SeasonBagCommon.ContainerType.Stash or Target and Target.ContainerType == SeasonBagCommon.ContainerType.Stash) then
    return false, SeasonBagCommon.Reason.DungeonRestricted
  end
  local Model = self:GetModel()
  if not Model:IsSelectionValid(Source) or not Target then
    return false, SeasonBagCommon.Reason.InvalidPosition
  end
  if type(Target.PageIndex) ~= "number" or Target.PageIndex ~= math_floor(Target.PageIndex) or "number" ~= type(Target.SlotIndex) or Target.SlotIndex ~= math_floor(Target.SlotIndex) then
    return false, SeasonBagCommon.Reason.InvalidPosition
  end
  if Source.ContainerType == Target.ContainerType and Source.PageIndex == Target.PageIndex and Source.SlotIndex == Target.SlotIndex then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  local Types = SeasonBagCommon.ContainerType
  if Target.ContainerType == Types.Equip then
    if 0 ~= Target.PageIndex or Target.SlotIndex < 1 or Target.SlotIndex > CommonConst.DNASeasonEquipSlotIndex.Max then
      return false, SeasonBagCommon.Reason.InvalidPosition
    end
  elseif Target.ContainerType == Types.Bag or Target.ContainerType == Types.Stash then
    local Page = Model:GetPage(Target.ContainerType, Target.PageIndex)
    if not (Page and Page.bUnlocked) or Target.SlotIndex < 1 or Target.SlotIndex > Page.Capacity then
      return false, SeasonBagCommon.Reason.InvalidPosition
    end
  else
    return false, SeasonBagCommon.Reason.InvalidPosition
  end
  local Module = Model:GetItemModule()
  local Asset = Module:GetDNASeasonAsset(Source.ItemUid)
  if not Asset:IsContainerSlotValid(Target.ContainerType, Target.PageIndex, Target.SlotIndex) then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  local Slot = Model:GetSlot(Target.ContainerType, Target.PageIndex, Target.SlotIndex)
  if not Slot.bResolved then
    return false, SeasonBagCommon.Reason.DataUnavailable
  end
  local Other = Slot.ItemUid and Module:GetDNASeasonAsset(Slot.ItemUid)
  if Other and not Other:IsContainerSlotValid(Source.ContainerType, Source.PageIndex, Source.SlotIndex) then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  return true
end

function Component:RequestMoveItem(Source, Target)
  local Valid, Reason = self:ValidateMove(Source, Target)
  if not Valid then
    return false, Reason
  end
  self.PendingMoveSound = {
    SourceType = Source.ContainerType,
    TargetType = Target.ContainerType
  }
  local Ok, SendReason = self:SendOperation("Move", function(Callback)
    self:GetAvatar():DNASeasonMoveItem(Callback, Source.ContainerType, Source.PageIndex, Source.SlotIndex, Target.ContainerType, Target.PageIndex, Target.SlotIndex)
  end)
  if not Ok then
    self.PendingMoveSound = nil
  end
  return Ok, SendReason
end

function Component:RequestSecondaryAction(Info)
  if self:IsRecycleOnly() and Info and Info.ContainerType == SeasonBagCommon.ContainerType.Stash then
    return false, SeasonBagCommon.Reason.DungeonRestricted
  end
  if not self:GetModel():IsSelectionValid(Info) then
    return false, SeasonBagCommon.Reason.InvalidPosition
  end
  local Current = self:GetModel():GetSlot(Info.ContainerType, Info.PageIndex, Info.SlotIndex)
  local Action = self:GetSlotAction(Current.ContainerType, nil, nil, Current.bEquip == true)
  if "Unselect" == Action or "Select" == Action then
    return self:ToggleCraftSlot(Current.ContainerType, Current.PageIndex, Current.SlotIndex)
  end
  local Types, TargetType, Page, Index = SeasonBagCommon.ContainerType
  local Asset = self:GetModel():GetItemModule():GetDNASeasonAsset(Current.ItemUid)
  if "Equip" == Action then
    Index = self:ResolveEquipTargetIndex(Current.EquipSlotType)
    TargetType, Page = Types.Equip, 0
  elseif "Deposit" == Action then
    local Current = self:GetModel():GetPage(Types.Stash, self.StashPageIndex)
    if not Current or not Current.bUnlocked then
      return false, SeasonBagCommon.Reason.StashLocked
    end
    local LaterPages, EarlierPages, bReached = {}, {}, false
    for _, StashPage in ipairs(self:GetModel():GetPages(Types.Stash)) do
      if StashPage.bUnlocked then
        if bReached or StashPage.PageIndex == self.StashPageIndex then
          bReached = true
          LaterPages[#LaterPages + 1] = StashPage
        else
          EarlierPages[#EarlierPages + 1] = StashPage
        end
      end
    end
    for _, OrderedPages in ipairs({LaterPages, EarlierPages}) do
      for _, StashPage in ipairs(OrderedPages) do
        Index = SeasonItemUtils.GetFirstFreeContainerSlot(self:GetAvatar(), Types.Stash, StashPage.PageIndex)
        if Index and Index >= 1 then
          Page = StashPage.PageIndex
          break
        end
        Index = nil
      end
      if Index and Index >= 1 then
        break
      end
    end
    if not Index or Index < 1 then
      return false, SeasonBagCommon.Reason.StashFull
    end
    TargetType = Types.Stash
  else
    TargetType = Types.Bag
    Page = Asset:GetDNASeasonBagPage()
    Index = Page and SeasonItemUtils.GetFirstFreeContainerSlot(self:GetAvatar(), TargetType, Page)
    if not Index or Index < 1 then
      return false, SeasonBagCommon.Reason.BagFull
    end
  end
  if not Index or Index < 1 then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  return self:RequestMoveItem(Current, {
    ContainerType = TargetType,
    PageIndex = Page,
    SlotIndex = Index
  })
end

function Component:ResolveEquipTargetIndex(EquipSlotType)
  local Candidates = CommonConst.DNASeasonEquipRule[EquipSlotType] or {}
  local Model = self:GetModel()
  for _, Candidate in ipairs(Candidates) do
    local Target = Model:GetSlot(SeasonBagCommon.ContainerType.Equip, 0, Candidate)
    if Target and Target.bResolved and Target.bEmpty then
      return Candidate
    end
  end
  local BagView = self.BagView
  local ComparisonSlotIndex = IsValid(BagView) and BagView.GetComparisonSlotIndex and BagView:GetComparisonSlotIndex() or nil
  if nil ~= ComparisonSlotIndex then
    for _, Candidate in ipairs(Candidates) do
      if Candidate == ComparisonSlotIndex then
        local Target = Model:GetSlot(SeasonBagCommon.ContainerType.Equip, 0, Candidate)
        if Target and Target.bResolved and not Target.bEmpty then
          return Candidate
        end
        break
      end
    end
  end
  return Candidates[1]
end

function Component:RequestUnlockStashPage(PageIndex)
  if self:IsRecycleOnly() then
    return false, SeasonBagCommon.Reason.DungeonRestricted
  end
  local Page = self:GetModel():GetPage(SeasonBagCommon.ContainerType.Stash, PageIndex)
  if not self:GetModel():IsReady() or not Page then
    return false, SeasonBagCommon.Reason.DataUnavailable
  end
  if Page.bUnlocked then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  for Id, Need in pairs(Page.UnlockResource or {}) do
    local Owned = SeasonBagCraftModel.GetResourceCount(self:GetModel(), Id)
    if nil == Owned then
      return false, SeasonBagCommon.Reason.DataUnavailable
    end
    if Need > Owned then
      return false, SeasonBagCommon.Reason.NotEnoughResource
    end
  end
  return self:SendOperation("UnlockStash", function(Callback)
    self:GetAvatar():DNASeasonUnlockStashPage(Callback, PageIndex)
  end)
end

local function GetTemporaryItemNeed(Asset, Module, NewIds)
  if Asset:IsEquip() then
    return 1
  end
  if NewIds[Asset.ItemId] then
    return 0
  end
  if 0 == Module:GetDNASeasonResourceItemCount(Asset.ItemId) then
    return 1
  end
  return 0
end

local function MarkTemporaryItemNeed(Asset, Need, NewIds)
  if Need > 0 and not Asset:IsEquip() then
    NewIds[Asset.ItemId] = true
  end
end

function Component:GetBagTabFullToastIds(Pages)
  local Tabs = DataMgr.DNASeasonBagTab
  local Ids = {}
  for _, PageIndex in ipairs(Pages or {}) do
    local Row = Tabs and Tabs[PageIndex]
    local ToastId = Row and Row.FullToast
    if "string" ~= type(ToastId) or "" == ToastId then
      ToastId = tostring(PageIndex) .. " Full(Debug)"
    end
    Ids[#Ids + 1] = ToastId
  end
  return Ids
end

function Component:CanTakeTemporaryItems(Items)
  local Module, Needs, NewIds = self:GetModel():GetItemModule(), {}, {}
  for _, Info in ipairs(Items) do
    local Asset = Module and Module:GetDNASeasonAsset(Info.ItemUid)
    if not Asset then
      return false, SeasonBagCommon.Reason.DataUnavailable
    end
    local Page = Asset:GetDNASeasonBagPage()
    if not Page or not self:GetModel():GetPage(SeasonBagCommon.ContainerType.Bag, Page) then
      return false, SeasonBagCommon.Reason.ConfigMissing
    end
    local Need = GetTemporaryItemNeed(Asset, Module, NewIds)
    MarkTemporaryItemNeed(Asset, Need, NewIds)
    Needs[Page] = (Needs[Page] or 0) + Need
  end
  for Page, Need in pairs(Needs) do
    if Need > Module:GetDNASeasonBagFreeSlotCount(Page) then
      return false, SeasonBagCommon.Reason.BagFull, Page
    end
  end
  return true
end

function Component:CollectTakeableTemporaryItems(Items)
  local Module, NewIds, FreeSlots = self:GetModel():GetItemModule(), {}, {}
  local Takeable, Remaining, FailReason, FullPages, SeenPage = {}, {}, nil, {}, {}
  for _, Info in ipairs(Items) do
    local Asset = Module and Module:GetDNASeasonAsset(Info.ItemUid)
    local Page = Asset and Asset:GetDNASeasonBagPage()
    local bInvalid = not Asset or not Page or not self:GetModel():GetPage(SeasonBagCommon.ContainerType.Bag, Page)
    local Need, Free
    if not bInvalid then
      Need = GetTemporaryItemNeed(Asset, Module, NewIds)
      Free = FreeSlots[Page]
      if nil == Free then
        Free = Module:GetDNASeasonBagFreeSlotCount(Page)
      end
    end
    if bInvalid or Need > Free then
      Remaining[#Remaining + 1] = Info
      if not bInvalid then
        if not SeenPage[Page] then
          SeenPage[Page] = true
          FullPages[#FullPages + 1] = Page
        end
      else
        FailReason = FailReason or not Asset and SeasonBagCommon.Reason.DataUnavailable or SeasonBagCommon.Reason.ConfigMissing
      end
    else
      MarkTemporaryItemNeed(Asset, Need, NewIds)
      Takeable[#Takeable + 1] = Info
      FreeSlots[Page] = Free - Need
    end
  end
  return Takeable, Remaining, FailReason, FullPages
end

function Component:RequestTakeAllTemporaryItems()
  local View = self:GetModel():GetTemporaryView()
  if not View.bReady or not View.bOrderReady then
    return false, SeasonBagCommon.Reason.DataUnavailable
  end
  if 0 == (View.Count or 0) then
    return false, SeasonBagCommon.Reason.EmptySlot
  end
  local Takeable, _, FailReason, FullPages = self:CollectTakeableTemporaryItems(View.Items)
  local ToastIds = self:GetBagTabFullToastIds(FullPages)
  if 0 == #Takeable then
    self.PendingTempBagPartial, self.PendingTempBagFullToasts = nil, nil
    if 0 == #ToastIds then
      return false, FailReason or SeasonBagCommon.Reason.BagFull
    end
    return false, SeasonBagCommon.Reason.BagPageFull, ToastIds
  end
  self.PendingTempBagPartial = #ToastIds > 0
  self.PendingTempBagFullToasts = #ToastIds > 0 and ToastIds or nil
  local Ok, Reason, TextArg = self:TakeTemporaryItems(Takeable)
  if not Ok then
    self.PendingTempBagPartial, self.PendingTempBagFullToasts = nil, nil
    return Ok, Reason, TextArg
  end
  return Ok, Reason
end

function Component:TakeTemporaryItems(Items)
  local Uids = {}
  for _, Info in ipairs(Items or {}) do
    Uids[#Uids + 1] = Info.ItemUid
  end
  if #Uids > 0 then
    local Valid, Reason, Page = self:CanTakeTemporaryItems(Items)
    if not Valid then
      if Reason ~= SeasonBagCommon.Reason.BagFull then
        return false, Reason
      end
      return false, SeasonBagCommon.Reason.BagPageFull, self:GetBagTabFullToastIds({Page})
    end
  end
  return self:SendOperation("TakeTemporary", function(Callback)
    self:GetAvatar():DNASeasonTakeOutTemporaryBag(Callback, Uids)
  end)
end

function Component:RequestTakeTemporaryItem(ItemUid)
  for _, Info in ipairs(self:GetModel():GetTemporaryView().Items) do
    if Info.ItemUid == ItemUid and Info.bResolved then
      return self:TakeTemporaryItems({Info})
    end
  end
  return false, SeasonBagCommon.Reason.EmptySlot
end

function Component:RequestSetFavorite(Selection, bFavorite)
  if self:IsRecycleOnly() and Selection and Selection.ContainerType == SeasonBagCommon.ContainerType.Stash then
    return false, SeasonBagCommon.Reason.DungeonRestricted
  end
  if not self:GetModel():IsSelectionValid(Selection) then
    return false, SeasonBagCommon.Reason.InvalidPosition
  end
  local Info = self:GetModel():GetSlot(Selection.ContainerType, Selection.PageIndex, Selection.SlotIndex)
  if not Info.bEquip or Info.bLocked == (true == bFavorite) then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  return self:SendOperation("Favorite", function(Callback)
    self:GetAvatar():DNASeasonEquipSetFavorite(Callback, Selection.ItemUid, true == bFavorite)
  end)
end

function Component:RequestSetTemporaryFavorite(ItemUid, bFavorite)
  local Module = self:GetModel():GetItemModule()
  local Asset = Module and ItemUid and Module:GetDNASeasonAsset(ItemUid)
  if not (Asset and Asset.IsEquip and Asset:IsEquip()) or Asset.IsFavorite == (true == bFavorite) then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  return self:SendOperation("Favorite", function(Callback)
    self:GetAvatar():DNASeasonEquipSetFavorite(Callback, ItemUid, true == bFavorite)
  end)
end

function Component:RequestSort(ContainerType, PageIndex)
  if self:IsRecycleOnly() and ContainerType == SeasonBagCommon.ContainerType.Stash then
    return false, SeasonBagCommon.Reason.DungeonRestricted
  end
  local Page = self:GetModel():GetPage(ContainerType, PageIndex)
  if not Page then
    return false, SeasonBagCommon.Reason.InvalidPosition
  end
  if not Page.bUnlocked then
    local Reason = ContainerType == SeasonBagCommon.ContainerType.Stash and SeasonBagCommon.Reason.StashLocked or SeasonBagCommon.Reason.InvalidPosition
    return false, Reason
  end
  local Module = self:GetModel():GetItemModule()
  local Container = Module and Module.GetContainer and Module:GetContainer(ContainerType, PageIndex)
  local SlotList = Container and Container.SlotList
  local bEmpty = true
  if SlotList then
    if type(SlotList.IsEmpty) == "function" then
      bEmpty = SlotList:IsEmpty()
    else
      bEmpty = next(SlotList) == nil
    end
  end
  if bEmpty then
    return false, SeasonBagCommon.Reason.EmptySort
  end
  local SortRule = self.CurrentSortRule or SeasonBagCommon.SortRule.Score
  local Ok, Reason = self:SendOperation("Sort", function(Callback)
    self:GetAvatar():DNASeasonItemContainerSort(Callback, ContainerType, PageIndex, SortRule)
  end)
  if Ok then
    self.CurrentSortRule = SortRule == SeasonBagCommon.SortRule.Score and SeasonBagCommon.SortRule.Rarity or SeasonBagCommon.SortRule.Score
  end
  return Ok, Reason
end

return Component
