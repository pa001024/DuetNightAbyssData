local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonItemUtils = require("Utils.DNASeasonItemUtils")
local ipairs, pairs, type, table_sort = ipairs, pairs, type, table.sort
local Component = {}
local RecycleConfirmPopupId = 100457
local CommonItemRarity = {
  [1] = 1,
  [2] = 3,
  [3] = 3,
  [4] = 5,
  [5] = 5,
  [10] = 6
}

local function ResolveRecycleEquipIcon(Info)
  local Unique = Info.UniqueEquipId and (DataMgr.DNASeasonUniqueEquip or {})[Info.UniqueEquipId]
  local Icon = Info.IconId and (DataMgr.DNASeasonEquipIcon or {})[Info.IconId]
  return Unique and (Unique.EquipIcon or Unique.Icon or Unique.IconPath) or Icon and (Icon.EquipIcon or Icon.Icon or Icon.IconPath)
end

local function BuildRecycleConfirmParams(View, Mode, Avatar)
  local bBreakdown = Mode == SeasonBagCommon.RecycleMode.Breakdown
  local Params = {
    Title = "UI_Tips",
    YesButtonText = bBreakdown and "UI_EquipCraft_RecycleConfirm" or "UI_EquipCraft_RecycleConfirm2",
    LeftText = GText(bBreakdown and "UI_EquipCraft_RecycleDecompose" or "UI_EquipCraft_RecycleSell"),
    RightText = GText(bBreakdown and "UI_EquipCraft_RecycleGainMaterial" or "UI_EquipCraft_RecycleGainResource"),
    StuffInfoList = {},
    RewardList = {}
  }
  for _, Info in ipairs(View.Items or {}) do
    if Info.bEquip then
      Params.StuffInfoList[#Params.StuffInfoList + 1] = {
        StuffId = Info.IconId or 1,
        Uuid = Info.ItemUid,
        ItemUid = Info.ItemUid,
        DNASeasonItemUid = Info.ItemUid,
        Avatar = Avatar,
        StuffType = "DNASeasonEquip",
        StuffCount = 1,
        StuffIcon = Info.Icon or ResolveRecycleEquipIcon(Info),
        StuffName = Info.NameKey and GText(Info.NameKey) or "",
        Rarity = CommonItemRarity[Info.Rarity] or Info.Rarity or 1
      }
    else
      Params.StuffInfoList[#Params.StuffInfoList + 1] = {
        StuffId = Info.ItemId,
        Uuid = Info.ItemUid,
        ItemUid = Info.ItemUid,
        DNASeasonItemUid = Info.ItemUid,
        Avatar = Avatar,
        StuffType = "Resource",
        StuffCount = View.ItemCounts[Info.ItemUid],
        StuffIcon = Info.Icon,
        StuffName = Info.NameKey and GText(Info.NameKey) or "",
        Rarity = Info.Rarity or 1
      }
    end
  end
  for _, Reward in ipairs(bBreakdown and View.Rewards or View.SellRewards or {}) do
    Params.RewardList[#Params.RewardList + 1] = {
      StuffId = Reward.ItemId,
      StuffType = "Resource",
      StuffIcon = Reward.Icon,
      Rarity = Reward.Rarity or 1,
      Count = Reward.Count
    }
  end
  return Params
end

local function IsSelectableEnchantAffixSlot(Equip, AffixSlot)
  local Affix = Equip and Equip.Affixes and Equip.Affixes[AffixSlot]
  if not Affix or not Affix.bResolved then
    return false
  end
  local bBase = AffixSlot == Equip.BaseAffixIdIndex
  local bTempering = AffixSlot == Equip.TemperingAffixIdIndex
  if bBase or bTempering then
    return false
  end
  if Equip.UniqueEquipId and Equip.UniqueEquipId > 0 then
    local Unique = (DataMgr.DNASeasonUniqueEquip or {})[Equip.UniqueEquipId]
    if not Unique or type(Unique.UniqueAffixId) ~= "number" or Affix.AffixId == Unique.UniqueAffixId then
      return false
    end
  end
  return not Equip.EnchantAffixIdIndex or not (Equip.EnchantAffixIdIndex > 0) or AffixSlot == Equip.EnchantAffixIdIndex
end

local function CopyEnchantCandidates(FinalAffixList)
  if "table" ~= type(FinalAffixList) or 2 ~= #FinalAffixList then
    return nil
  end
  local Candidates = {}
  for CandidateIndex, Affix in ipairs(FinalAffixList) do
    if "table" ~= type(Affix) or type(Affix.AffixId) ~= "number" or Affix.AffixId <= 0 or "number" ~= type(Affix.RollLevel) or Affix.RollLevel <= 0 or type(Affix.IsAncient) ~= "boolean" then
      return nil
    end
    Candidates[#Candidates + 1] = {
      CandidateIndex = CandidateIndex,
      AffixId = Affix.AffixId,
      RollLevel = Affix.RollLevel,
      IsAncient = Affix.IsAncient
    }
  end
  return Candidates
end

local function GetInlayRequests(Controller)
  local Requests = {}
  for SocketIndex, InlayItemUid in pairs(Controller.InlayPreviewUids or {}) do
    if "number" == type(SocketIndex) and nil ~= InlayItemUid then
      Requests[#Requests + 1] = {SocketIndex = SocketIndex, InlayItemUid = InlayItemUid}
    end
  end
  if 0 == #Requests and Controller.SocketIndex and Controller.InlayItemUid then
    Requests[1] = {
      SocketIndex = Controller.SocketIndex,
      InlayItemUid = Controller.InlayItemUid
    }
  end
  table_sort(Requests, function(A, B)
    return A.SocketIndex < B.SocketIndex
  end)
  return Requests
end

local function CanReceiveItemList(Controller, ItemList)
  if not Controller:GetModel():GetItemModule() or not Controller:GetAvatar() then
    return false, SeasonBagCommon.Reason.DataUnavailable
  end
  if not SeasonItemUtils.CheckAddItemList(Controller:GetAvatar(), ItemList) then
    return false, SeasonBagCommon.Reason.BagFull
  end
  return true
end

local function GetBreakdownRewardItemList(View)
  local ItemList = {}
  for _, Reward in ipairs(View.Rewards or {}) do
    ItemList[Reward.ItemId] = (ItemList[Reward.ItemId] or 0) + (Reward.Count or 0)
  end
  return ItemList
end

local function CanRecycleRewardsEnterBag(Controller, View)
  if Controller.RecycleMode ~= SeasonBagCommon.RecycleMode.Breakdown then
    return true
  end
  return CanReceiveItemList(Controller, GetBreakdownRewardItemList(View))
end

local function GetDetachItemList(Controller, ItemUid)
  local Module = Controller:GetModel():GetItemModule()
  local Equip = Module and Module:GetDNASeasonAsset(ItemUid)
  if not Equip then
    return nil, SeasonBagCommon.Reason.DataUnavailable
  end
  local ItemList = {}
  for _, InlayItemUid in ipairs(Equip.Sockets or {}) do
    if InlayItemUid and "" ~= InlayItemUid then
      local InlayItem = Module:GetDNASeasonItem(InlayItemUid)
      if not InlayItem or type(InlayItem.ItemId) ~= "number" then
        return nil, SeasonBagCommon.Reason.DataUnavailable
      end
      ItemList[InlayItem.ItemId] = (ItemList[InlayItem.ItemId] or 0) + (InlayItem.Count or 1)
    end
  end
  return ItemList
end

function Component:RequestRecycle()
  local View = self:GetModel():GetCraftView(self:GetState())
  if self.CraftType ~= SeasonBagCommon.CraftType.Sell or not View.bCanSubmit then
    return false, View.Reason or SeasonBagCommon.Reason.InvalidTarget
  end
  local Items, Mode = {}, self.RecycleMode
  for _, Info in ipairs(View.Items) do
    Items[#Items + 1] = {
      ItemUid = Info.ItemUid,
      Count = View.ItemCounts[Info.ItemUid]
    }
  end
  local CanReceive, Reason = CanRecycleRewardsEnterBag(self, View)
  if not CanReceive then
    return false, Reason
  end
  return self:SendOperation(Mode, function(Callback)
    if Mode == SeasonBagCommon.RecycleMode.Sell then
      self:GetAvatar():DNASeasonEquipSell(Callback, Items)
    else
      self:GetAvatar():DNASeasonEquipBreakdown(Callback, Items)
    end
  end, function(Ret)
    if Ret == ErrorCode.RET_SUCCESS then
      self:ClearCraftSelection(false)
    end
  end)
end

function Component:OpenRecycleConfirm()
  local View = self:GetModel():GetCraftView(self:GetState())
  if self.CraftType ~= SeasonBagCommon.CraftType.Sell or not View.bCanSubmit then
    return false, View.Reason or SeasonBagCommon.Reason.InvalidTarget
  end
  local CanReceive, Reason = CanRecycleRewardsEnterBag(self, View)
  if not CanReceive then
    return false, Reason
  end
  if self.PendingRecycleConfirm then
    return false, SeasonBagCommon.Reason.Busy
  end
  if not IsValid(self.BagView) then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  local Context = (DataMgr.CommonPopupUIContext or {})[RecycleConfirmPopupId]
  if not Context or not (DataMgr.CommonPopupUIStyle or {})[Context.Style] then
    return false, SeasonBagCommon.Reason.ConfigMissing
  end
  local Token, Session, Interaction, BagView = {}, self.SessionId, self.InteractionId, self.BagView
  self.PendingRecycleConfirm = Token
  self:NotifyStateChanged()
  if self.BagView.CloseBagTips then
    self.BagView:CloseBagTips()
  end
  local Params = BuildRecycleConfirmParams(View, self.RecycleMode, self:GetAvatar())
  Params.RightCallbackObj = self
  
  function Params.RightCallbackFunction()
    if not self.bInited or self.SessionId ~= Session or self.InteractionId ~= Interaction or self.BagView ~= BagView or self.PendingRecycleConfirm ~= Token then
      return
    end
    self.PendingRecycleConfirm = nil
    local Ok, Reason = self:RequestRecycle()
    if IsValid(BagView) then
      BagView:ReportRequestResult(Ok, Reason)
    end
    if not Ok then
      self:NotifyStateChanged()
    end
  end
  
  Params.OnCloseCallbackObj = self
  
  function Params.OnCloseCallbackFunction()
    if self.SessionId == Session and self.InteractionId == Interaction and self.PendingRecycleConfirm == Token then
      self.PendingRecycleConfirm = nil
      self:NotifyStateChanged()
    end
  end
  
  local Popup = self:OpenPopUp(BagView, RecycleConfirmPopupId, Params)
  if not IsValid(Popup) then
    if self.PendingRecycleConfirm == Token then
      self.PendingRecycleConfirm = nil
      self:NotifyStateChanged()
    end
    return false, SeasonBagCommon.Reason.ViewCreateFailed
  end
  return true
end

function Component:RequestCraft()
  if self.CraftType == SeasonBagCommon.CraftType.Sell then
    return self:RequestRecycle()
  end
  local View = self:GetModel():GetCraftView(self:GetState())
  if not View.bCanSubmit then
    return false, View.Reason
  end
  local Uid, Kind, Avatar = View.Equip.ItemUid, self.CraftType, self:GetAvatar()
  if Kind == SeasonBagCommon.CraftType.Punch then
    return self:RequestPunch(Uid)
  end
  if Kind == SeasonBagCommon.CraftType.Enchant then
    return self:RequestEnchant(Uid)
  end
  if Kind == SeasonBagCommon.CraftType.Temper then
    local AffixId = self.TemperingAffixId
    return self:SendOperation("Temper", function(Callback)
      Avatar:DNASeasonEquipTemper(Callback, Uid, AffixId)
    end)
  end
  return self:SendOperation("Masterwork", function(Callback)
    Avatar:DNASeasonEquipMasterwork(Callback, Uid)
  end)
end

function Component:RequestCraftWithConfirmation()
  if self.CraftType == SeasonBagCommon.CraftType.Sell then
    return self:OpenRecycleConfirm()
  end
  return self:RequestCraft()
end

function Component:RequestSelectTemperAffix(ItemUid, AffixPoolId, AffixId)
  if self.DetailPanel ~= SeasonBagCommon.DetailPanel.TemperSelect or "number" ~= type(AffixPoolId) or "number" ~= type(AffixId) then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  local Selection = self.CraftSelection
  if not Selection or Selection.ItemUid ~= ItemUid then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  local View = self:GetModel():GetDetailView(SeasonBagCommon.DetailPanel.TemperSelect, self:GetState(), self.DetailContext)
  local bValid = false
  for _, Affix in ipairs(View.Items or {}) do
    if Affix.AffixPoolId == AffixPoolId and Affix.AffixId == AffixId then
      bValid = true
      break
    end
  end
  if not bValid then
    return false, View.Reason or SeasonBagCommon.Reason.InvalidTarget
  end
  self.TemperingPoolId, self.TemperingAffixId = AffixPoolId, AffixId
  self:CloseDetailPanel()
  self:NotifyStateChanged()
  return true
end

function Component:RequestPunch(ItemUid)
  local Mode = self.PunchMode
  if Mode == SeasonBagCommon.PunchMode.Inlay then
    local Requests = GetInlayRequests(self)
    if 0 == #Requests then
      return false, SeasonBagCommon.Reason.InvalidTarget
    end
    
    local function SendNext(RequestIndex)
      local Request = Requests[RequestIndex]
      return self:SendOperation("PunchInlay", function(Callback)
        self:GetAvatar():DNASeasonEquipSocket(Callback, ItemUid, Request.SocketIndex, Request.InlayItemUid)
      end, function(Ret)
        if Ret ~= ErrorCode.RET_SUCCESS then
          return
        end
        if self.CraftSelection and self.CraftSelection.ItemUid == ItemUid and (self.InlayPreviewUids or {})[Request.SocketIndex] == Request.InlayItemUid then
          self.InlayPreviewUids[Request.SocketIndex] = nil
          self:SyncInlayPreviewSelection()
        elseif self.CraftSelection and self.CraftSelection.ItemUid == ItemUid and nil == next(self.InlayPreviewUids or {}) and self.SocketIndex == Request.SocketIndex and self.InlayItemUid == Request.InlayItemUid then
          self.InlayItemUid, self.InlayPreviewSocketIndex = nil, nil
        end
        self:NormalizeInlaySocketSelection()
        if Requests[RequestIndex + 1] then
          SendNext(RequestIndex + 1)
        end
      end)
    end
    
    return SendNext(1)
  end
  if Mode == SeasonBagCommon.PunchMode.Detach then
    if self:IsRecycleOnly() then
      return false, SeasonBagCommon.Reason.DungeonRestricted
    end
    local ItemList, ItemListReason = GetDetachItemList(self, ItemUid)
    if not ItemList then
      return false, ItemListReason
    end
    if not SeasonItemUtils.CheckAddItemListWithTemporaryBag(self:GetAvatar(), ItemList) then
      return false, SeasonBagCommon.Reason.BagFull
    end
    local Pending = {ItemUid = ItemUid, bSucceeded = false}
    if self.PendingPunchDetach or self.PendingOperation then
      return false, SeasonBagCommon.Reason.Busy
    end
    self.PendingPunchDetach = Pending
    local Ok, Reason = self:SendOperation("PunchDetach", function(Callback)
      self:GetAvatar():DNASeasonEquipUnEquipAllSockets(Callback, ItemUid)
    end, function(Ret)
      if self.PendingPunchDetach ~= Pending then
        return
      end
      if Ret == ErrorCode.RET_SUCCESS then
        Pending.bSucceeded = true
        self:CompletePunchDetach()
      else
        self.PendingPunchDetach = nil
        self:NormalizePunchMode(false)
      end
    end)
    if not Ok and self.PendingPunchDetach == Pending then
      self.PendingPunchDetach = nil
    end
    return Ok, Reason
  end
  return self:SendOperation("Punch" .. Mode, function(Callback)
    local Avatar = self:GetAvatar()
    Avatar:DNASeasonEquipCreateSocket(Callback, ItemUid)
  end)
end

function Component:RequestEnchant(ItemUid)
  if not self:HasDetailConfiguration("EnchantCandidates") then
    return false, SeasonBagCommon.Reason.ConfigMissing
  end
  local Slot = self.AffixSlot
  return self:SendOperation("Enchant", function(Callback)
    self:GetAvatar():DNASeasonEquipEnchant(Callback, ItemUid, Slot)
  end, function(Ret, FinalAffixList)
    if Ret ~= ErrorCode.RET_SUCCESS then
      return
    end
    local Candidates = CopyEnchantCandidates(FinalAffixList)
    if not Candidates then
      return
    end
    if not self.CraftSelection or self.CraftSelection.ItemUid ~= ItemUid then
      return
    end
    self.EnchantCandidates = {
      ItemUid = ItemUid,
      AffixSlot = Slot,
      Affixes = Candidates
    }
    self:OpenDetailPanel("EnchantCandidates")
  end)
end

function Component:RequestSelectEnchantTarget(ItemUid, AffixSlot)
  if self.DetailPanel ~= SeasonBagCommon.DetailPanel.SelectAffix or "number" ~= type(AffixSlot) then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  local Selection = self.CraftSelection
  if not Selection or Selection.ItemUid ~= ItemUid then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  local View = self:GetModel():GetDetailView(SeasonBagCommon.DetailPanel.SelectAffix, self:GetState())
  local Equip = View.Equip
  if not View.Reason and Equip and Equip.ItemUid == ItemUid and IsSelectableEnchantAffixSlot(Equip, AffixSlot) then
    self.AffixSlot = AffixSlot
    self:CloseDetailPanel()
    self:NotifyStateChanged()
    return true
  end
  return false, View.Reason or SeasonBagCommon.Reason.InvalidTarget
end

function Component:RequestSelectEnchantAffix(CandidateIndex)
  local Candidates = self.EnchantCandidates
  if not Candidates or not self:GetModel():FindSelection(Candidates.ItemUid) then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  local bValid = -1 == CandidateIndex
  for _, Affix in ipairs(Candidates.Affixes or {}) do
    if Affix.CandidateIndex == CandidateIndex then
      bValid = true
      break
    end
  end
  if not bValid then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  return self:SendOperation("EnchantSelect", function(Callback)
    self:GetAvatar():DNASeasonEquipEnchantSelectAffixId(Callback, Candidates.ItemUid, CandidateIndex)
  end, function(Ret)
    if Ret == ErrorCode.RET_SUCCESS and self.EnchantCandidates == Candidates then
      self.EnchantCandidates = nil
      if "EnchantCandidates" == self.DetailPanel then
        self:CloseDetailPanel()
      end
    end
  end)
end

return Component
