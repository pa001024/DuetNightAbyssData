local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagDetailModel = require("BluePrints.UI.WBP.DNASeasonBag.Model.DNASeasonBagDetailModel")
local pairs, type = pairs, _ENV.type
local Component = {}
local DefaultDetailPopupIds = {
  [SeasonBagCommon.DetailPanel.Attribute] = 100451,
  [SeasonBagCommon.DetailPanel.Phantom] = 100452,
  [SeasonBagCommon.DetailPanel.SelectAffix] = 100453,
  [SeasonBagCommon.DetailPanel.EnchantCandidates] = 100454,
  [SeasonBagCommon.DetailPanel.Temporary] = 100459,
  [SeasonBagCommon.DetailPanel.Material] = 100460
}
if SeasonBagCommon.DetailPanel.TemperSelect then
  DefaultDetailPopupIds[SeasonBagCommon.DetailPanel.TemperSelect] = 100455
end
local DefaultDetailProviders = {
  GetAttribute = SeasonBagDetailModel.GetAttributeView,
  GetPhantom = SeasonBagDetailModel.GetPhantomView,
  GetMaterial = SeasonBagDetailModel.GetMaterialView
}

local function WithDefaults(Defaults, Given)
  local Result = {}
  for Key, Value in pairs(Defaults) do
    Result[Key] = Value
  end
  for Key, Value in pairs(Given or {}) do
    Result[Key] = Value
  end
  return Result
end

function Component:ConfigureView(Options)
  self:CloseDetailPanel()
  self.bSeasonDungeon = self:IsSeasonDungeon()
  self.DetailPopupIds = WithDefaults(DefaultDetailPopupIds, Options.DetailPopupIds)
  self:GetModel().DetailProviders = WithDefaults(DefaultDetailProviders, Options.DetailProviders)
  self:GetModel().CraftOptions = Options.CraftOptions or {}
  self.LeftPanel, self.RightPanel = SeasonBagCommon.LeftPanel.None, SeasonBagCommon.RightPanel.Backpack
  if self.bSeasonDungeon then
    self.CraftType, self.RecycleMode = SeasonBagCommon.CraftType.Sell, SeasonBagCommon.RecycleMode.Breakdown
  end
  self.Selection = nil
  self:ClearCraftSelection(false)
end

function Component:HasDetailConfiguration(Panel)
  local Id = self.DetailPopupIds and self.DetailPopupIds[Panel]
  local Context = Id and (DataMgr.CommonPopupUIContext or {})[Id]
  return nil ~= Context and nil ~= (DataMgr.CommonPopupUIStyle or {})[Context.Style]
end

function Component:OpenDetailPanel(Panel, DetailContext)
  if self:IsRecycleOnly() and (Panel == SeasonBagCommon.DetailPanel.SelectAffix or Panel == SeasonBagCommon.DetailPanel.EnchantCandidates or Panel == SeasonBagCommon.DetailPanel.TemperSelect or Panel == SeasonBagCommon.DetailPanel.TemperPreview) then
    return false, SeasonBagCommon.Reason.DungeonRestricted
  end
  local Valid = false
  for _, Value in pairs(SeasonBagCommon.DetailPanel) do
    if Value == Panel then
      Valid = true
      break
    end
  end
  if not Valid or not IsValid(self.BagView) then
    return false, SeasonBagCommon.Reason.InvalidTarget
  end
  local Id = self.DetailPopupIds and self.DetailPopupIds[Panel]
  local Context = Id and (DataMgr.CommonPopupUIContext or {})[Id]
  if not Context or not (DataMgr.CommonPopupUIStyle or {})[Context.Style] then
    return false, SeasonBagCommon.Reason.ConfigMissing
  end
  if Panel == SeasonBagCommon.DetailPanel.SelectAffix or Panel == SeasonBagCommon.DetailPanel.EnchantCandidates or Panel == SeasonBagCommon.DetailPanel.TemperSelect or Panel == SeasonBagCommon.DetailPanel.TemperPreview then
    local CraftView = self:GetModel():GetCraftView(self:GetState())
    if CraftView.Equip and CraftView.Equip.bCrossSeason then
      return false, SeasonBagCommon.Reason.CrossSeasonRestricted
    end
    local View = self:GetModel():GetDetailView(Panel, self:GetState(), DetailContext)
    if not View.bReady then
      return false, SeasonBagCommon.Reason.DataUnavailable
    end
    if View.Reason then
      return false, View.Reason
    end
    if (Panel == SeasonBagCommon.DetailPanel.SelectAffix or Panel == SeasonBagCommon.DetailPanel.EnchantCandidates) and not View.Equip then
      return false, SeasonBagCommon.Reason.InvalidTarget
    end
    if Panel ~= SeasonBagCommon.DetailPanel.SelectAffix and 0 == #(View.Items or {}) then
      return false, SeasonBagCommon.Reason.InvalidTarget
    end
  end
  self:CloseDetailPanel()
  self.DetailContext = DetailContext
  if IsValid(self.BagView) and self.BagView.SaveCurrentFocusedWidget then
    self.BagView:SaveCurrentFocusedWidget()
  end
  if self.BagView.CloseBagTips then
    self.BagView:CloseBagTips()
  end
  local Session, Interaction, Popup = self.SessionId, self.InteractionId
  local Params = {
    ConfigData = {
      Model = self:GetModel(),
      Controller = self,
      Panel = Panel,
      DetailContext = DetailContext
    },
    OnCloseCallbackObj = self,
    OnCloseCallbackFunction = function()
      if self.SessionId ~= Session or self.InteractionId ~= Interaction then
        return
      end
      if self.DetailView == Popup then
        self.DetailView, self.DetailPanel, self.DetailContext = nil, nil, nil
        self:NotifyStateChanged()
      elseif self.DetailView ~= nil then
        return
      end
      local Bag = self.BagView
      if not IsValid(Bag) or Bag.bClosing or UIUtils.UtilsGetCurrentInputType() ~= ECommonInputType.Gamepad then
        return
      end
      local bRestored = Bag.FocusToSavedWidget and Bag:FocusToSavedWidget()
      if not bRestored then
        Bag:SetFocus()
      end
    end
  }
  if Panel == SeasonBagCommon.DetailPanel.Temporary then
    Params.DontCloseWhenRightBtnClicked = true
    Params.RightGamepadKey = UIConst.GamePadKey.FaceButtonTop
    Params.RightGamepadImg = UIConst.GamePadImgKey.FaceButtonTop
    Params.RightCallbackObj = self
    
    function Params.RightCallbackFunction()
      local Ok, Reason, TextArg = self:RequestTakeAllTemporaryItems()
      if IsValid(self.BagView) then
        self.BagView:ReportRequestResult(Ok, Reason, TextArg)
      end
    end
  elseif Panel == SeasonBagCommon.DetailPanel.EnchantCandidates then
    Params.DisableEscClose = true
    Params.DisableMaskClose = true
    Params.DontCloseWhenRightBtnClicked = true
  elseif Panel == SeasonBagCommon.DetailPanel.SelectAffix then
    Params.DontCloseWhenRightBtnClicked = true
  elseif Panel == SeasonBagCommon.DetailPanel.TemperSelect then
    Params.DontCloseWhenRightBtnClicked = true
  end
  Popup = self:OpenPopUp(self.BagView, Id, Params)
  if not IsValid(Popup) then
    return false, SeasonBagCommon.Reason.ViewCreateFailed
  end
  self.DetailView, self.DetailPanel = Popup, Panel
  if Panel == SeasonBagCommon.DetailPanel.Material or Panel == SeasonBagCommon.DetailPanel.Temporary then
    self.Selection = nil
  end
  self:NotifyStateChanged()
  self:NotifyEvent(SeasonBagCommon.Event.OnDetailRequested, Panel)
  return true
end

function Component:CloseDetailPanel()
  local View = self.DetailView
  self.DetailView, self.DetailPanel, self.DetailContext = nil, nil, nil
  if IsValid(View) and type(View.Close) == "function" then
    View:Close()
  end
end

function Component:InvalidateViewRequests(View)
  if self.BagView ~= View then
    return
  end
  self.InteractionId, self.PendingOperation, self.PendingRecycleConfirm = (self.InteractionId or 0) + 1, nil, nil
  self:ClearCraftSelection(false)
end

return Component
