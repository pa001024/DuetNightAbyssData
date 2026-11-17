require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local AffixValueUtils = require("BluePrints.Combat.DNASeason.DNASeasonAffixValueUtils")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.Dialog.WBP_Season_Bag_DialogSelectEntry_Base_C")

local function IsSelectableRandomAffix(Equip, AffixSlot)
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
    if not Unique or Affix.AffixId == Unique.UniqueAffixId then
      return false
    end
  end
  return not Equip.EnchantAffixIdIndex or not (Equip.EnchantAffixIdIndex > 0) or AffixSlot == Equip.EnchantAffixIdIndex
end

local function GetEquip(View)
  return View and View.Equip
end

function M:SelectDefaultAffixSlot(View)
  local Equip = GetEquip(View)
  local PreviousAffixSlot = Equip and self.SelectedEquipUid == Equip.ItemUid and self.SelectedAffixSlot or nil
  self.SelectedEquipUid = Equip and Equip.ItemUid
  self.SelectedAffixSlot = nil
  for AffixSlot in ipairs(Equip and Equip.Affixes or {}) do
    if IsSelectableRandomAffix(Equip, AffixSlot) and AffixSlot == PreviousAffixSlot then
      self.SelectedAffixSlot = AffixSlot
      return
    end
  end
  for AffixSlot in ipairs(Equip and Equip.Affixes or {}) do
    if IsSelectableRandomAffix(Equip, AffixSlot) and AffixSlot == self.DefaultAffixSlot then
      self.SelectedAffixSlot = AffixSlot
      return
    end
  end
  for AffixSlot in ipairs(Equip and Equip.Affixes or {}) do
    if IsSelectableRandomAffix(Equip, AffixSlot) then
      self.SelectedAffixSlot = AffixSlot
      return
    end
  end
end

function M:PreInitContent(Params, PopupData, Owner)
  M.Super.PreInitContent(self, Params, PopupData, Owner)
  local DetailContext = Params and Params.ConfigData and Params.ConfigData.DetailContext
  self.DefaultAffixSlot = DetailContext and DetailContext.DefaultAffixSlot or nil
end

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
  local View = self.CurrentView or {}
  self.SelectItem = nil
  self:SelectDefaultAffixSlot(View)
  self.InitialSelectedIndex, self.SelectedIndex = 0, 0
  self.bInitialFocusPending = true
  self:InitEntries(View)
end

function M:RefreshContent(View)
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Tip"), GText("UI_EquipCraft_EnchantSelectTip"))
end

function M:InitEntries(View)
  local ListEntry = self.ListEntry
  local Equip = GetEquip(View)
  if not IsValid(ListEntry) then
    return
  end
  ListEntry:ClearListItems()
  local InitialAffixSlot = self.SelectedAffixSlot
  local SelectIndex, ListIndex = nil, 0
  for AffixSlot, Affix in ipairs(Equip and Equip.Affixes or {}) do
    if IsSelectableRandomAffix(Equip, AffixSlot) then
      if AffixSlot == InitialAffixSlot then
        SelectIndex = ListIndex
      end
      local Target = {
        ItemUid = Equip.ItemUid,
        AffixSlot = AffixSlot
      }
      local EquipAffix = AffixValueUtils.ResolveEquipmentAffix(Equip, Affix, AffixSlot)
      ListEntry:AddItem(SeasonBagUI.Content({
        Text = AffixValueUtils.FormatEquipmentAffixEffectText(EquipAffix),
        Target = Target,
        bSelected = Target.AffixSlot == InitialAffixSlot,
        bPanelClick = true,
        OwnerPanel = self
      }))
      ListIndex = ListIndex + 1
    end
  end
  self.SelectedAffixSlot = InitialAffixSlot
  self.InitialSelectedIndex = SelectIndex or 0
  self.SelectedIndex = self.InitialSelectedIndex
end

function M:OnSelectItem(Item, Target)
  if self.SelectItem == Item then
    return true
  end
  local PreviousItem = self.SelectItem
  if IsValid(PreviousItem) then
    PreviousItem:SetSelected(false)
  end
  self.SelectedAffixSlot = Target.AffixSlot
  self.SelectItem = Item
  Item:SetSelected(true)
  self:RememberSelectedListItem(Item)
  return true
end

function M:OnConfirm()
  local Equip = GetEquip(self.CurrentView)
  local Target = Equip and {
    ItemUid = Equip.ItemUid,
    AffixSlot = self.SelectedAffixSlot
  } or nil
  if not Target or type(Target.AffixSlot) ~= "number" then
    return self:ReportRequestResult(false, "InvalidTarget")
  end
  local Ok, Reason = SeasonBagController:RequestSelectEnchantTarget(Target.ItemUid, Target.AffixSlot)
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
  self.ListEntry, self.SelectedAffixSlot, self.SelectItem, self.DefaultAffixSlot = nil, nil, nil, nil
  self.SelectedEquipUid = nil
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
