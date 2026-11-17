require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local AffixValueUtils = require("BluePrints.Combat.DNASeason.DNASeasonAffixValueUtils")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.Dialog.WBP_Season_Bag_DialogBase_C")

function M:BindControls()
  self.ListEntry = SeasonBagUI.Get(self, "List_Entry")
  local Owner = self.PopupOwner
  if IsValid(Owner) then
    self.OriginalRightBtnCallbackObj = Owner.RightBtnCallbackObj
    self.OriginalRightBtnClickedCallback = Owner.RightBtnClickedCallback
    self.OriginalDontCloseWhenRightBtnClicked = Owner.DontCloseWhenRightBtnClicked
    Owner.RightBtnCallbackObj = self
    
    function Owner.RightBtnClickedCallback(Content)
      return Content:OnConfirm()
    end
    
    Owner.DontCloseWhenRightBtnClicked = true
  end
  self.bSubmitting = false
end

function M:InitContent(Params, PopupData, Owner)
  self.bCandidateDialogInitialized, self.bSelectionProtocolSent = false, false
  M.Super.InitContent(self, Params, PopupData, Owner)
  local View = self.CurrentView or {}
  self:InitCandidateList(View)
end

function M:InitCandidateList(View)
  self.SelectedTarget, self.SelectItem = nil, nil
  local List = self.ListEntry
  if not IsValid(List) then
    List = SeasonBagUI.Get(self, "List_Entry")
    self.ListEntry = List
  end
  if not IsValid(List) then
    return
  end
  List:ClearListItems()
  local SelectIndex
  for Index, Choice in ipairs(View and View.Items or {}) do
    local Text
    if Choice.bKeepCurrent then
      Text = GText("UI_EquipCraft_EnchantNoChange")
      self.SelectedTarget = {
        ItemUid = Choice.ItemUid,
        CandidateIndex = Choice.CandidateIndex
      }
      SelectIndex = Index - 1
    else
      local EquipAffix = AffixValueUtils.ResolveEquipmentAffix(View.Equip, Choice.Affix, Choice.Affix.SlotIndex)
      Text = AffixValueUtils.FormatEquipmentAffixEffectText(EquipAffix)
    end
    List:AddItem(SeasonBagUI.Content({
      Text = Text,
      Target = {
        ItemUid = Choice.ItemUid,
        CandidateIndex = Choice.CandidateIndex
      },
      bSelected = Choice.bKeepCurrent,
      bPanelClick = true,
      OwnerPanel = self
    }))
  end
  self.InitialSelectedIndex = SelectIndex or 0
  self.SelectedIndex = self.InitialSelectedIndex
  self.bInitialFocusPending = true
  self.bCandidateDialogInitialized = self.SelectedTarget ~= nil and -1 == self.SelectedTarget.CandidateIndex
end

function M:RefreshConfirmButton()
  local Owner = self.PopupOwner
  if IsValid(Owner) and Owner.ForbidRightBtn then
    Owner:ForbidRightBtn(false)
  end
end

function M:RefreshContent(View)
  View = View or {}
  self:RefreshConfirmButton()
  local Entry = SeasonBagUI.Get(self, "Entry")
  local TargetAffix = View.TargetAffix
  if IsValid(Entry) and TargetAffix then
    local EquipAffix = AffixValueUtils.ResolveEquipmentAffix(View.Equip, TargetAffix, TargetAffix.SlotIndex)
    Entry.Text_Entry:SetText(AffixValueUtils.FormatEquipmentAffixEffectText(EquipAffix))
  end
end

function M:OnSelectItem(Item, Target)
  if not (IsValid(Item) and Target) or type(Target.CandidateIndex) ~= "number" then
    return false
  end
  if self.SelectItem == Item then
    return true
  end
  local PreviousItem = self.SelectItem
  if IsValid(PreviousItem) then
    PreviousItem:SetSelected(false)
  end
  self.SelectedTarget, self.SelectItem = Target, Item
  Item:SetSelected(true)
  self:RememberSelectedListItem(Item)
  self:RefreshConfirmButton()
  return true
end

function M:SubmitCandidate(CandidateIndex)
  if self.bSubmitting then
    return self:ReportRequestResult(false, "Busy")
  end
  self.bSubmitting = true
  self:RefreshConfirmButton()
  self.bSelectionProtocolSent = true
  local Ok, Reason = SeasonBagController:RequestSelectEnchantAffix(CandidateIndex)
  if not Ok then
    self.bSelectionProtocolSent = false
    self.bSubmitting = false
    self:RefreshConfirmButton()
    self:ReportRequestResult(false, Reason)
  end
  return Ok, Reason
end

function M:OnConfirm()
  local Target = self.SelectedTarget
  if not Target or type(Target.CandidateIndex) ~= "number" then
    return self:ReportRequestResult(false, "InvalidTarget")
  end
  return self:SubmitCandidate(Target.CandidateIndex)
end

function M:NotifyOnOperationFinished(Operation, Ret)
  if "EnchantSelect" == Operation then
    self.bSubmitting = false
  end
  M.Super.NotifyOnOperationFinished(self, Operation, Ret)
end

function M:Detach()
  local bSendKeepCurrent = self.bCandidateDialogInitialized and not self.bSelectionProtocolSent
  if bSendKeepCurrent then
    self.bSelectionProtocolSent = true
  end
  self.bCandidateDialogInitialized = false
  local Owner = self.PopupOwner
  if IsValid(Owner) and Owner.RightBtnCallbackObj == self then
    Owner.RightBtnCallbackObj = self.OriginalRightBtnCallbackObj
    Owner.RightBtnClickedCallback = self.OriginalRightBtnClickedCallback
    Owner.DontCloseWhenRightBtnClicked = self.OriginalDontCloseWhenRightBtnClicked
  end
  self.ListEntry, self.SelectedTarget, self.SelectItem, self.bSubmitting = nil, nil, nil, nil
  self.OriginalRightBtnCallbackObj, self.OriginalRightBtnClickedCallback = nil, nil
  self.OriginalDontCloseWhenRightBtnClicked = nil
  M.Super.Detach(self)
  if bSendKeepCurrent then
    local bCallOk, bRequestAccepted, Reason = pcall(function()
      return SeasonBagController:RequestSelectEnchantAffix(-1)
    end)
    if not bCallOk then
      DebugPrint("Enchant candidate dialog fallback request failed: " .. tostring(bRequestAccepted))
    elseif not bRequestAccepted then
      DebugPrint("Enchant candidate dialog fallback request rejected: " .. tostring(Reason))
    end
  end
  self.bSelectionProtocolSent = nil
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
