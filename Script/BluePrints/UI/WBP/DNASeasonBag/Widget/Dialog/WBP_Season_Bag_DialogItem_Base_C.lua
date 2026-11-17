require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local SeasonBagInput = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagInput")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Initialize(Initializer)
  self.Content, self.Bindings, self.ItemContent = nil, {}, nil
  self.bEntryEmpty, self.DetailsAnchor = false, nil
end

function M:OnListItemObjectSet(Content)
  SeasonBagUI.UnbindAll(self)
  if self.Content and self.Content ~= Content and self.Content.SelfWidget == self then
    self.Content.SelfWidget = nil
  end
  self.Content = Content
  if Content then
    Content.SelfWidget = self
  end
  local Info = Content and Content.Info or {bEmpty = true}
  self.bEntryEmpty = Info.bEmpty == true
  self.bIsFocusable = not self.bEntryEmpty
  self.bIsDealWithVirtualAccept = not self.bEntryEmpty
  local Switcher = SeasonBagUI.Get(self, "WS_Type")
  if IsValid(Switcher) then
    Switcher:SetActiveWidgetIndex(self.bEntryEmpty and 1 or 0)
  end
  if self.ItemContent then
    self.ItemContent.ParentWidget = nil
  end
  self.ItemContent, self.DetailsAnchor = nil, nil
  if not self.bEntryEmpty then
    self:RefreshItem(Info)
    self:BindDetailsAnchor()
  end
  self:OnEntryRefreshed()
  if Content and Content.bPendingFocus then
    Content.bPendingFocus = false
    self:SetFocus()
  end
end

function M:RefreshItem(Info)
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Name"), Info.Name or SeasonBagUI.Text(Info.NameKey))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Effect"), Info.Description)
  self.ItemContent = SeasonBagUI.ItemContent(Info, self)
  local Item = SeasonBagUI.Get(self, "Item")
  if IsValid(Item) and Item.Init then
    Item:Init(self.ItemContent)
  end
  if self.bCanTake then
    SeasonBagUI.BindNamed(self, "Btn_Click", self.OnTake)
  end
end

function M:OnEntryRefreshed()
end

function M:BindDetailsAnchor()
  local Item = SeasonBagUI.Get(self, "Item")
  local Anchor = self.ItemContent and IsValid(Item) and Item.Item and Item.Item.ItemDetails_MenuAnchor or nil
  if Anchor and Anchor.SetLastFocusWidget then
    Anchor:SetLastFocusWidget(self)
  end
  self.DetailsAnchor = Anchor
end

function M:OnTake()
  if not (self.bCanTake and self.Content) or not self.Content.Info then
    return
  end
  local Ok, Reason, TextArg = SeasonBagController:RequestTakeTemporaryItem(self.Content.Info.ItemUid)
  if self.Content.OwnerPanel then
    self.Content.OwnerPanel:ReportRequestResult(Ok, Reason, TextArg)
  end
end

function M:OpenDetails()
  local Item = SeasonBagUI.Get(self, "Item")
  local Anchor = self.DetailsAnchor
  if not IsValid(Item) or not Item.OpenItemMenu then
    return
  end
  if Anchor and Anchor.SetLastFocusWidget then
    Anchor:SetLastFocusWidget(self)
  end
  Item:OpenItemMenu()
end

function M:IsDetailsOpen()
  local Anchor = self.DetailsAnchor
  return nil ~= Anchor and nil ~= Anchor.ItemDetailsMenuAnchor and Anchor.ItemDetailsMenuAnchor:IsOpen()
end

function M:CloseDetails()
  if not self:IsDetailsOpen() then
    return false
  end
  local Anchor = self.DetailsAnchor
  if Anchor.CloseItemDetailsWidget then
    Anchor:CloseItemDetailsWidget(true)
  end
  self:SetFocus()
  return true
end

function M:ToggleDetails()
  if not self:CloseDetails() then
    self:OpenDetails()
  end
end

function M:OnDetailsKeyDown(MyGeometry, InKeyEvent)
  local Name = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(InKeyEvent))
  if Name ~= UIConst.GamePadKey.LeftThumb then
    return nil, false
  end
  if IsValid(self) and not SeasonBagUI.IsRepeatKey(InKeyEvent) then
    self:CloseDetails()
  end
  return UE4.UWidgetBlueprintLibrary.Handled(), true
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  if self.bEntryEmpty then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  return SeasonBagInput.PreviewKeyDown(self, MyGeometry, InKeyEvent) or UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  local Key = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(InAnalogInputEvent))
  local Keys = UIConst.GamePadKey
  if Key ~= Keys.LeftAnalogX and Key ~= Keys.LeftAnalogY then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  if self.bEntryEmpty then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return SeasonBagInput.AnalogValueChanged(self, MyGeometry, InAnalogInputEvent) or UE4.UWidgetBlueprintLibrary.Handled()
end

function M:OnFocusReceived(MyGeometry, InFocusEvent)
  local Dialog = self.Content and self.Content.OwnerPanel
  if IsValid(Dialog) and not self.bEntryEmpty then
    Dialog:SetEntryFocused(true)
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnRemovedFromFocusPath(InFocusEvent)
  local Dialog = self.Content and self.Content.OwnerPanel
  if IsValid(Dialog) then
    Dialog:SetEntryFocused(false)
  end
end

function M:OnAccessFocusChanged(bFocused)
  local Dialog = self.Content and self.Content.OwnerPanel
  if not IsValid(Dialog) or not Dialog.SyncAccessFocus then
    return
  end
  Dialog:SyncAccessFocus(true == bFocused)
end

function M:Destruct()
  SeasonBagUI.UnbindAll(self)
  if self.ItemContent then
    self.ItemContent.ParentWidget = nil
  end
  if self.Content and self.Content.SelfWidget == self then
    self.Content.SelfWidget = nil
  end
  self.Content, self.Bindings, self.ItemContent = nil, nil, nil
  self.bEntryEmpty, self.DetailsAnchor = nil, nil
end

return M
