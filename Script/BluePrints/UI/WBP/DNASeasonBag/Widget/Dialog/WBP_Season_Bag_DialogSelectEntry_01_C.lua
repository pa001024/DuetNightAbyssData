require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.Dialog.WBP_Season_Bag_DialogSelectEntry_Base_C")

function M:BindControls()
  self.ListEntry = SeasonBagUI.Get(self, "List_Entry")
  local Owner = self.PopupOwner
  if IsValid(Owner) then
    self.OriginalRightBtnCallbackObj = Owner.RightBtnCallbackObj
    self.OriginalRightBtnClickedCallback = Owner.RightBtnClickedCallback
    Owner.RightBtnCallbackObj = self
    
    function Owner.RightBtnClickedCallback(Content)
      Content:OnConfirm()
    end
  end
end

function M:InitContent(Params, PopupData, Owner)
  M.Super.InitContent(self, Params, PopupData, Owner)
  self.SelectedTarget, self.SelectItem = nil, nil
  self.InitialSelectedIndex, self.SelectedIndex = 0, 0
  self.bInitialFocusPending = true
  self:InitCandidateList(self.CurrentView)
end

function M:InitCandidateList(View)
  local List = self.ListEntry
  if not IsValid(List) then
    List = SeasonBagUI.Get(self, "List_Entry")
    self.ListEntry = List
  end
  if not IsValid(List) then
    return
  end
  List:ClearListItems()
  for _, Affix in ipairs(View and View.Items or {}) do
    List:AddItem(SeasonBagUI.Content({
      Text = Affix.Text,
      Target = {
        ItemUid = Affix.ItemUid,
        AffixPoolId = Affix.AffixPoolId,
        AffixId = Affix.AffixId,
        Text = Affix.Text
      },
      bSelected = self.SelectedTarget ~= nil and self.SelectedTarget.ItemUid == Affix.ItemUid and self.SelectedTarget.AffixPoolId == Affix.AffixPoolId and self.SelectedTarget.AffixId == Affix.AffixId,
      bPanelClick = true,
      OwnerPanel = self
    }))
  end
end

function M:RefreshSelection()
  local Target = self.SelectedTarget
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Select"), GText(Target and "UI_EquipCraft_TemperSelectedAffix" or "UI_EquipCraft_TemperSelectAffixHint"))
  local Entry = SeasonBagUI.Get(self, "Entry")
  if IsValid(Entry) then
    Entry:OnListItemObjectSet(SeasonBagUI.Content({
      Text = Target and Target.Text or "--",
      bPanelClick = false,
      OwnerPanel = self
    }))
  end
  local Owner = self.PopupOwner
  if IsValid(Owner) and Owner.ForbidRightBtn then
    Owner:ForbidRightBtn(false)
  end
end

function M:RefreshContent(View)
  self:RefreshSelection()
end

function M:OnSelectItem(Item, Target)
  if not IsValid(Item) or not Target then
    return false
  end
  if self.SelectItem == Item then
    return true
  end
  local PreviousItem = self.SelectItem
  if IsValid(PreviousItem) then
    PreviousItem:SetSelected(false)
  end
  self.SelectedTarget = Target
  self.SelectItem = Item
  Item:SetSelected(true)
  self:RememberSelectedListItem(Item)
  self:RefreshSelection()
  return true
end

function M:OnConfirm()
  local Target = self.SelectedTarget
  if not Target or type(Target.AffixPoolId) ~= "number" or "number" ~= type(Target.AffixId) then
    return self:ReportRequestResult(false, "InvalidTarget")
  end
  local Ok, Reason = SeasonBagController:RequestSelectTemperAffix(Target.ItemUid, Target.AffixPoolId, Target.AffixId)
  if not Ok then
    self:ReportRequestResult(false, Reason)
  end
  return Ok, Reason
end

function M:Detach()
  local Owner = self.PopupOwner
  if IsValid(Owner) and Owner.RightBtnCallbackObj == self then
    Owner.RightBtnCallbackObj = self.OriginalRightBtnCallbackObj
    Owner.RightBtnClickedCallback = self.OriginalRightBtnClickedCallback
  end
  self.ListEntry, self.SelectedTarget, self.SelectItem = nil, nil, nil
  self.OriginalRightBtnCallbackObj, self.OriginalRightBtnClickedCallback = nil, nil
  M.Super.Detach(self)
end

function M:InitGamepadView()
  self.ListEntry:SetNavigationRuleBase(UE4.EUINavigation.Left, UE4.EUINavigationRule.Stop)
  self.ListEntry:SetNavigationRuleBase(UE4.EUINavigation.Up, UE4.EUINavigationRule.Stop)
  self.ListEntry:SetNavigationRuleBase(UE4.EUINavigation.Down, UE4.EUINavigationRule.Stop)
  self.ListEntry:SetNavigationRuleBase(UE4.EUINavigation.Right, UE4.EUINavigationRule.Stop)
  if not IsValid(self.PopupOwner) or not UIUtils.HasAnyFocus(self.PopupOwner) then
    return
  end
  local Index = self.bInitialFocusPending and self.InitialSelectedIndex or self.SelectedIndex or 0
  self:FocusListEntryAt(Index)
end

function M:HandleDialogFocused()
  return self:GetDesiredListEntryFocus()
end

function M:OnContentPreviewKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if InKeyName == UIConst.GamePadKey.FaceButtonBottom then
    self:OnConfirm()
    return true
  end
  return false
end

function M:OnContentAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InAnalogInputEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if InKeyName == UIConst.GamePadKey.RightAnalogY then
    local DeltaOffset = UKismetInputLibrary.GetAnalogValue(InAnalogInputEvent) * 0.1
    local CurrentOffset = self.ListEntry:GetScrollOffset()
    local NextOffset = math.clamp(CurrentOffset - DeltaOffset, 0, UIUtils.GetMaxScrollOffsetOfListView(self.ListEntry))
    self.ListEntry:SetScrollOffset(NextOffset)
    return UIUtils.Handled
  end
  return UIUtils.Unhandled
end

return M
