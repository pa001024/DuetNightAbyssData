local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagModel = require("BluePrints.UI.WBP.DNASeasonBag.Model.DNASeasonBagModel")
local SeasonBagCraftModel = require("BluePrints.UI.WBP.DNASeasonBag.Model.DNASeasonBagCraftModel")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local DNASeasonItemUtils = require("Utils.DNASeasonItemUtils")
local pairs, ipairs, type, pcall, error, math_floor = pairs, ipairs, type, pcall, error, math.floor
local M = Class("BluePrints.Common.MVC.Controller")
M._components = {
  "BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController_StateComp",
  "BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController_OperationComp",
  "BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController_CraftComp",
  "BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController_DetailComp"
}

function M:IsSeasonDungeon()
  local Context = GWorld and GWorld.GameInstance
  if not IsValid(Context) then
    return false
  end
  local State = UE4.UGameplayStatics.GetGameState(Context)
  return IsValid(State) and State.IsDNASeasonDungeon ~= nil and State:IsDNASeasonDungeon() == true
end

function M:IsRecycleOnly()
  return self.bSeasonDungeon == true or self:IsSeasonDungeon()
end

function M:Init()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return false, SeasonBagCommon.Reason.DataUnavailable
  end
  if self.bInited and self:GetAvatar() == Avatar then
    return true
  end
  if self.bInited then
    self:Destory()
  end
  M.Super.Init(self)
  self.SessionId, self.InteractionId = (self.SessionId or 0) + 1, (self.InteractionId or 0) + 1
  self.BagView, self.bOpeningBag, self.PendingOperation = nil, false, nil
  self.DetailView, self.DetailPopupIds = nil, {}
  EventManager:AddEvent(EventID.OnResourcesChanged, self, self.OnResourcesChanged)
  self:ResetState()
  self:EnsurePages()
  return true
end

function M:OpenBag(OptionParams, OwnerPanel)
  local Options = OptionParams or {}
  local bReady, Reason = self:Init()
  if not bReady then
    return nil, Reason
  end
  if self.bOpeningBag then
    return nil, SeasonBagCommon.Reason.ViewOpening
  end
  if IsValid(self.BagView) then
    if self.BagView.bClosing then
      return nil, SeasonBagCommon.Reason.ViewClosing
    end
    if not self.BagView.bAttached then
      return nil, SeasonBagCommon.Reason.ViewOpening
    end
    return self.BagView
  end
  local Context = OwnerPanel or GWorld.GameInstance
  if not IsValid(Context) then
    return nil, SeasonBagCommon.Reason.InvalidTarget
  end
  local Parent = Options.ParentWidget
  if nil == Parent then
    self.bOpeningBag = true
    local bSuccess, View = pcall(M.Super.OpenView, self, Context, SeasonBagCommon.MainUIName, Context, Options)
    self.bOpeningBag = false
    if not bSuccess then
      error(View, 0)
    end
    if not IsValid(View) then
      return nil, SeasonBagCommon.Reason.ViewCreateFailed
    end
    if View.bClosing then
      return nil, View.InitFailureReason or SeasonBagCommon.Reason.ViewClosing
    end
    self.BagView = View
    return View
  else
    self.bOpeningBag = true
    local bSuccess, View, OpenReason = pcall(self.CreateBagView, self, OwnerPanel, Options)
    self.bOpeningBag = false
    if not bSuccess then
      self:DiscardBagView(self.BagView)
      error(View, 0)
    end
    return View, OpenReason
  end
end

function M:CreateBagView(OwnerPanel, Options)
  local Path = self:IsPC() and SeasonBagUI.Assets.PC or SeasonBagUI.Assets.Mobile
  local View = SeasonBagUI.Create(OwnerPanel or GWorld.GameInstance, Path, Options.ParentWidget == nil, Options.ZOrder or 0)
  if not IsValid(View) then
    return nil, SeasonBagCommon.Reason.ViewCreateFailed
  end
  if type(View.Init) ~= "function" or "function" ~= type(View.DetachController) or "function" ~= type(View.Close) then
    self:DiscardBagView(View)
    return nil, SeasonBagCommon.Reason.ViewBindingMissing
  end
  self.BagView = View
  local Params = {}
  for Key, Value in pairs(Options) do
    Params[Key] = Value
  end
  local bReady, Reason = View:Init(OwnerPanel, Params)
  if not bReady then
    self:DiscardBagView(View)
    return nil, Reason or SeasonBagCommon.Reason.DataUnavailable
  end
  if Options.ParentWidget and not IsValid(Options.ParentWidget:AddChild(View)) then
    self:DiscardBagView(View)
    return nil, SeasonBagCommon.Reason.ViewMountFailed
  end
  if self:IsPC() then
    View:RefreshOpInfoByInputDevice(UIUtils.UtilsGetCurrentInputType())
  end
  return View
end

function M:ReleaseBagView(View)
  if self.BagView ~= View then
    return
  end
  self:CloseDetailPanel()
  self.BagView = nil
  self.bSeasonDungeon = nil
  self.InteractionId, self.PendingOperation = (self.InteractionId or 0) + 1, nil
  self:ResetState()
  self:EnsurePages()
end

function M:DiscardBagView(View)
  self:ReleaseBagView(View)
  if not IsValid(View) then
    return
  end
  if View.Discard then
    View:Discard()
  else
    if View.DetachController then
      View:DetachController()
    end
    View:RemoveFromParent()
  end
end

function M:GetModel()
  return SeasonBagModel
end

function M:GetEventName()
  return EventID.DNASeasonBagControllerEvent
end

function M:EnsurePages()
  local PreviousBagPageIndex, PreviousStashPageIndex = self.BagPageIndex, self.StashPageIndex
  local Pages = SeasonBagModel:GetPages(SeasonBagCommon.ContainerType.Bag)
  if not SeasonBagModel:GetPage(SeasonBagCommon.ContainerType.Bag, self.BagPageIndex) then
    self.BagPageIndex = Pages[1] and Pages[1].PageIndex
  end
  local Page = SeasonBagModel:GetPage(SeasonBagCommon.ContainerType.Stash, self.StashPageIndex)
  if not Page or not Page.bUnlocked and not Page.bCanUnlock then
    self.StashPageIndex = nil
    for _, Item in ipairs(SeasonBagModel:GetPages(SeasonBagCommon.ContainerType.Stash)) do
      if Item.bUnlocked then
        self.StashPageIndex = Item.PageIndex
        break
      end
    end
  end
  if self.BagPageIndex ~= PreviousBagPageIndex or self.StashPageIndex ~= PreviousStashPageIndex then
    self.CurrentSortRule = SeasonBagCommon.SortRule.Score
  end
end

function M:OnAvatarDataChanged(Avatar)
  if not self.bInited or self:GetAvatar() ~= Avatar then
    return
  end
  SeasonBagModel:OnAvatarDataChanged()
  self:EnsurePages()
  if self.Selection and not SeasonBagModel:IsSelectionValid(self.Selection) then
    self.Selection = SeasonBagModel:FindSelection(self.Selection.ItemUid)
  end
  self.CraftSelection = self.CraftSelection and SeasonBagModel:FindSelection(self.CraftSelection.ItemUid)
  local Counts = {}
  for Uid, SelectedCount in pairs(self.RecycleCounts) do
    local Info = SeasonBagCraftModel.GetRecycleSelection(SeasonBagModel, Uid, self:IsRecycleOnly(), self.BagPageIndex)
    if Info then
      local Count = Info.bEquip and 1 or math.min(SelectedCount, Info.Count or 0)
      if Count > 0 then
        Counts[Uid] = Count
      end
    end
  end
  self.RecycleCounts = Counts
  if self.EnchantCandidates and not SeasonBagModel:FindSelection(self.EnchantCandidates.ItemUid) then
    self.EnchantCandidates = nil
  end
  self:ClearInvalidInlayPreviews()
  self:CompletePunchDetach()
  if not self.PendingPunchDetach then
    self:NormalizePunchMode(false)
  end
  self:NotifyEvent(SeasonBagCommon.Event.OnDataChanged, SeasonBagModel.DataRevision)
end

function M:OnResourcesChanged(ResourceId)
  if DNASeasonItemUtils.IsDNASeasonItemResource(ResourceId) then
    return
  end
  self:OnAvatarDataChanged(self:GetAvatar())
end

function M:Destory()
  if not self.bInited then
    return
  end
  EventManager:RemoveEvent(EventID.OnResourcesChanged, self)
  self.SessionId = (self.SessionId or 0) + 1
  self:CloseDetailPanel()
  self:DiscardBagView(self.BagView)
  self:ResetState()
  self.PendingOperation, self.bOpeningBag, self.DetailView, self.DetailPopupIds = nil, false, nil, nil
  M.Super.Destory(self)
end

AssembleComponents(M)
return M
