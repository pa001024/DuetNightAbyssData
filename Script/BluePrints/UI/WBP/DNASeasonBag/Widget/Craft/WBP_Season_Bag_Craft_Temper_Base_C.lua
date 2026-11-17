require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local AffixValueUtils = require("BluePrints.Combat.DNASeason.DNASeasonAffixValueUtils")
local ipairs, type, string_format = ipairs, type, string.format
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.Craft.WBP_Season_Bag_Craft_Base_C")

local function RefreshCurrency(Icon, Text, Costs)
  local Currency = SeasonBagUI.FindCurrency(Costs)
  if IsValid(Icon) then
    if Currency and Currency.Icon and Icon.Init then
      Icon:Init({
        Icon = Currency.Icon
      })
    end
    SeasonBagUI.Show(Icon, nil ~= Currency)
  end
  SeasonBagUI.SetText(Text, Currency and Currency.Need or "")
  SeasonBagUI.SetCurrencyTextColor(Text, Currency and Currency.bEnough)
end

local function SetButtonText(Widget, Text)
  if not IsValid(Widget) then
    return
  end
  if Widget.SetText then
    Widget:SetText(Text)
  else
    SeasonBagUI.SetText(SeasonBagUI.Get(Widget, "Text_Button"), Text)
  end
end

local function GetPoolName(Option)
  if not Option then
    return ""
  end
  local PoolConfig = (DataMgr.DNASeasonAffixPool or {})[Option.PoolId]
  return PoolConfig and GText(PoolConfig.AffixPoolName) or ""
end

local function FindOption(Options, PoolId)
  for _, Option in ipairs(Options or {}) do
    if Option.PoolId == PoolId then
      return Option
    end
  end
end

function M:BindControls()
  for Index = 1, 5 do
    local FixedIndex = Index
    local FixedName = "Type_" .. FixedIndex
    local Button = SeasonBagUI.Get(self, FixedName)
    if Button then
      Button:SetGamepadIconVisibility(false)
    end
    SeasonBagUI.BindNamed(self, FixedName, function()
      local Option = self.CurrentView and self.CurrentView.Options and self.CurrentView.Options[FixedIndex]
      self:OnSelectPool(Option)
    end, nil, true)
  end
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Title"), GText("UI_EquipCraft_TemperTitle"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Empty"), GText("UI_EquipCraft_TemperDesc"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_CostTitle"), GText("UI_EquipCraft_MaterialNeeded"))
  self:InitTemperGamepadPrompts()
end

function M:InitTemperGamepadPrompts()
  local SelectKey = SeasonBagUI.Get(self, "Controller_Select")
  if IsValid(SelectKey) and SelectKey.CreateCommonKey then
    SelectKey:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.DPadUp
        }
      }
    })
  end
end

function M:GetFirstGamepadTemperType()
  local View = self.CurrentView or {}
  local State = self.CurrentState or {}
  if not View.Equip then
    return nil
  end
  for Index = 1, 5 do
    local Option = View.Options and View.Options[Index]
    local bClickable = nil ~= Option and not State.bBusy and not View.bCrossSeason
    local Widget = SeasonBagUI.Get(self, "Type_" .. Index)
    if bClickable and IsValid(Widget) then
      return Widget
    end
  end
end

function M:IsGamepadFocusTemperType()
  for Index = 1, 5 do
    if UIUtils.HasAnyFocus(SeasonBagUI.Get(self, "Type_" .. Index)) then
      return true
    end
  end
  return false
end

function M:RefreshTemperGamepadPromptVisibility(View, CurInputType)
  local bGamepad = (CurInputType or UIUtils.UtilsGetCurrentInputType()) == ECommonInputType.Gamepad
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Controller_Select"), bGamepad and IsValid(self:GetFirstGamepadTemperType()) and not self:IsGamepadFocusTemperType())
end

function M:QueueRefreshTemperGamepadPrompt()
  local OwnerPanel = self.OwnerPanel
  if OwnerPanel and OwnerPanel.AddDelayFrameFunc then
    OwnerPanel:AddDelayFrameFunc(function()
      if IsValid(self) then
        self:RefreshTemperGamepadPromptVisibility(self.CurrentView)
      end
    end, 1, "SeasonBagTemperPromptFocus")
  end
end

function M:OnUpdateUIStyleByInputTypeChange(CurInputType, CurGamepadName)
  M.Super.OnUpdateUIStyleByInputTypeChange(self, CurInputType, CurGamepadName)
  self:RefreshTemperGamepadPromptVisibility(self.CurrentView, CurInputType)
end

function M:Handle_OnPreviewKeyDown(KeyName)
  if M.Super.Handle_OnPreviewKeyDown(self, KeyName) then
    return true
  end
  if KeyName == UIConst.GamePadKey.DPadUp then
    if self:IsGamepadFocusTemperType() then
      self:QueueRefreshTemperGamepadPrompt()
      return false
    end
    local Target = self:GetFirstGamepadTemperType()
    if IsValid(Target) then
      Target:SetFocus()
      self:RefreshTemperGamepadPromptVisibility(self.CurrentView)
      self:QueueRefreshTemperGamepadPrompt()
      return true
    end
  elseif KeyName == UIConst.GamePadKey.DPadDown then
    self:QueueRefreshTemperGamepadPrompt()
  end
  return false
end

function M:OnSelectPool(Option)
  if not self.OwnerPanel then
    return false
  end
  local View = self.CurrentView or {}
  local State = self.CurrentState or {}
  if State.bBusy then
    return self.OwnerPanel:ReportRequestResult(false, SeasonBagCommon.Reason.Busy)
  end
  if not View.Equip then
    return self.OwnerPanel:ReportRequestResult(false, SeasonBagCommon.Reason.EmptySlot)
  end
  if View.bCrossSeason then
    return self.OwnerPanel:ReportRequestResult(false, SeasonBagCommon.Reason.CrossSeasonRestricted)
  end
  if not Option or not Option.bAvailable then
    return self.OwnerPanel:ReportRequestResult(false, SeasonBagCommon.Reason.InvalidTarget)
  end
  self.OwnerPanel:ReportRequestResult(SeasonBagController:OpenDetailPanel(SeasonBagCommon.DetailPanel.TemperSelect, {
    AffixPoolId = Option.PoolId,
    ItemUid = View.Equip.ItemUid
  }))
end

local function FormatTextEntry(TextKey, Text)
  if Text then
    return string_format(GText(TextKey), Text)
  end
  return ""
end

function M:RefreshContent(View, State)
  M.Super.RefreshContent(self, View, State)
  local CurrentAffix, ReplaceAffix = View.Equip and View.Equip.Affixes[View.Equip.TemperingAffixIdIndex], State.TemperingAffixId
  local Text_Entry_Now = SeasonBagUI.Get(self, "Text_Entry_Now")
  SeasonBagUI.SetText(Text_Entry_Now, "")
  if CurrentAffix then
    local CurrentAffixIndex = View.Equip.TemperingAffixIdIndex
    local EquipAffix = AffixValueUtils.ResolveEquipmentAffix(View.Equip, CurrentAffix, CurrentAffixIndex)
    local CurrentRange = AffixValueUtils.ResolveEquipmentAffixInstancePowerRange(View.Equip, CurrentAffix, CurrentAffixIndex)
    local CurrentText = AffixValueUtils.FormatEquipmentAffixEffectText(EquipAffix, nil, CurrentRange)
    SeasonBagUI.SetText(Text_Entry_Now, FormatTextEntry("UI_EquipCraft_TemperCurrent", CurrentText))
  end
  SeasonBagUI.Show(Text_Entry_Now, nil ~= CurrentAffix)
  SeasonBagUI.Show(SeasonBagUI.Get(self, "SubContent"), self.ItemWidget and true or false)
  local Text_Entry_After = SeasonBagUI.Get(self, "Text_Entry_After")
  SeasonBagUI.SetText(Text_Entry_After, "")
  if ReplaceAffix then
    local ReplaceRange = ReplaceAffix and AffixValueUtils.ResolveEquipmentAffixPowerRange(ReplaceAffix, View.Equip and View.Equip.EquipBaseScore, View.Equip and View.Equip.MasterworkLevel)
    local ReplaceText = AffixValueUtils.FormatEquipmentAffixRangeText(ReplaceRange)
    local TextKey = CurrentAffix and "UI_EquipCraft_TemperReplace" or "UI_EquipCraft_TemperNew"
    SeasonBagUI.SetText(Text_Entry_After, FormatTextEntry(TextKey, ReplaceText))
  end
  SeasonBagUI.Show(Text_Entry_After, nil ~= ReplaceAffix)
  local Text_Preview = SeasonBagUI.Get(self, "Text_Preview")
  SeasonBagUI.SetText(Text_Preview, GText("UI_EquipCraft_TemperRecipeGroup"))
  SeasonBagUI.Show(Text_Preview, View.Equip ~= nil and nil == CurrentAffix)
  local Text_Tip = SeasonBagUI.Get(self, "Text_Tip")
  SeasonBagUI.SetText(Text_Tip, GText("UI_EquipCraft_TemperDesc"))
  SeasonBagUI.Show(Text_Tip, View.Equip and not ReplaceAffix)
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Panel_Cost"), View.Equip ~= nil)
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Text_Empty"), View.Equip == nil)
  RefreshCurrency(SeasonBagUI.Get(self, "Com_Icon"), SeasonBagUI.Get(self, "Text_Num"), View.Costs)
  local SelectedPoolId
  if ReplaceAffix then
    local ReplaceConfig = (DataMgr.DNASeasonEquipAffix or {})[ReplaceAffix]
    SelectedPoolId = ReplaceConfig and ReplaceConfig.AffixPoolId or nil
  end
  for Index = 1, 5 do
    local Widget = SeasonBagUI.Get(self, "Type_" .. Index)
    local Option = View.Options and View.Options[Index]
    SeasonBagUI.Show(Widget, nil ~= Option, true)
    if IsValid(Widget) then
      SetButtonText(Widget, GetPoolName(Option))
      if Widget.SetOwnerPanel then
        Widget:SetOwnerPanel(self)
      end
      if Widget.SetSelected then
        Widget:SetSelected(nil ~= SelectedPoolId and nil ~= Option and Option.PoolId == SelectedPoolId)
      end
    end
  end
  self:RefreshTemperGamepadPromptVisibility(View)
end

function M:GetEquipHintTextId(View, State)
  local Equip = View.Equip
  local ReplaceAffix = State.TemperingAffixId
  if Equip and not ReplaceAffix then
    return "UI_EquipCraft_TemperRecipeHint"
  end
end

function M:OnInitGamepadView()
  local Type_1 = SeasonBagUI.Get(self, "Type_1")
  local Type_2 = SeasonBagUI.Get(self, "Type_2")
  local Type_3 = SeasonBagUI.Get(self, "Type_3")
  local Type_4 = SeasonBagUI.Get(self, "Type_4")
  local Type_5 = SeasonBagUI.Get(self, "Type_5")
  Type_1:SetNavigationRuleBase(UE4.EUINavigation.Left, UE4.EUINavigationRule.Stop)
  Type_3:SetNavigationRuleBase(UE4.EUINavigation.Right, UE4.EUINavigationRule.Stop)
  Type_4:SetNavigationRuleBase(UE4.EUINavigation.Left, UE4.EUINavigationRule.Stop)
  Type_4:SetNavigationRuleBase(UE4.EUINavigation.Down, UE4.EUINavigationRule.Stop)
  Type_5:SetNavigationRuleBase(UE4.EUINavigation.Right, UE4.EUINavigationRule.Stop)
  Type_5:SetNavigationRuleBase(UE4.EUINavigation.Down, UE4.EUINavigationRule.Stop)
  local Item = SeasonBagUI.Get(self, "Item")
  Type_1:SetNavigationRuleExplicit(UE4.EUINavigation.UP, Item)
  Type_2:SetNavigationRuleExplicit(UE4.EUINavigation.UP, Item)
  Type_3:SetNavigationRuleExplicit(UE4.EUINavigation.UP, Item)
  self.TypeLists = {
    Type_1,
    Type_2,
    Type_3,
    Type_4,
    Type_5
  }
end

function M:OnRefreshGamepadView(CurInputType)
  local Line1, Line2 = {}, {}
  local FocusWidgets = self:ConfigureGamepadHorizontalNavigation(function(Index, Widget)
    local bIsFocusable = Widget:IsVisible()
    Widget.bIsFocusable = bIsFocusable
    if bIsFocusable then
      local LineTable = Index < 4 and Line1 or Line2
      table.insert(LineTable, Widget)
    end
    return bIsFocusable
  end, self.TypeLists, nil, nil)
  self:ConfigureGamepadItemRightNavigation(FocusWidgets[1])
  local Widget1, Widget2 = Line1[#Line2], Line2[1]
  for Index, Widget in ipairs(Line1) do
    if Widget2 then
      Widget:SetNavigationRuleExplicit(UE4.EUINavigation.Down, Widget2)
    else
      Widget:SetNavigationRuleBase(UE4.EUINavigation.Down, UE4.EUINavigationRule.Stop)
    end
  end
  for Index, Widget in ipairs(Line2) do
    if Widget1 then
      Widget:SetNavigationRuleExplicit(UE4.EUINavigation.Up, Widget1)
    else
      Widget:SetNavigationRuleBase(UE4.EUINavigation.Up, UE4.EUINavigationRule.Stop)
    end
  end
end

function M:OnItemAddedToFocusPath(TypeItem)
  self.FocusTypeItem = TypeItem
  self:RefreshTemperGamepadPromptVisibility()
end

function M:OnItemRemovedFromFocusPath(TypeItem)
  if self.FocusTypeItem == TypeItem then
    self.FocusTypeItem = nil
    self:RefreshTemperGamepadPromptVisibility()
  end
end

return M
