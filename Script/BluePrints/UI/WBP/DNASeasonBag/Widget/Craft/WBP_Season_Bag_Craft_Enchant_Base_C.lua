require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local AffixValueUtils = require("BluePrints.Combat.DNASeason.DNASeasonAffixValueUtils")
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.Craft.WBP_Season_Bag_Craft_Base_C")

local function IsFirstEnchant(View)
  local Equip = View and View.Equip
  return nil ~= Equip and (not Equip.EnchantAffixIdIndex or not (Equip.EnchantAffixIdIndex > 0))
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

function M:BindControls()
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Title"), GText("UI_EquipCraft_EnchantTitle"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Empty"), GText("UI_EquipCraft_EnchantDesc"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Top"), GText("UI_EquipCraft_EnchantCurrentAffix"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Bottom"), GText("UI_EquipCraft_EnchantReplaceDesc"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_CostTitle"), GText("UI_EquipCraft_MaterialNeeded"))
  local Btn_Select = SeasonBagUI.Get(self, "Btn_Select")
  SetButtonText(Btn_Select, GText("UI_EquipCraft_EnchantSelectAffixTitle"))
  Btn_Select:SetGamepadIconVisibility(false)
  SeasonBagUI.BindNamed(self, "Btn_Select", self.OnSelectAffix)
  local Entry = SeasonBagUI.Get(self, "Entry")
  local Switch = SeasonBagUI.Get(Entry, "Btn_Switch")
  SeasonBagUI.Show(Switch, false)
  self.Bindings[#self.Bindings + 1] = {
    Button = Switch,
    Callback = self.OnSelectAffix
  }
end

function M:RefreshContent(View, State)
  M.Super.RefreshContent(self, View, State)
  local Equip = View.Equip
  local Affix = Equip and Equip.Affixes[State.AffixSlot or Equip.EnchantAffixIdIndex]
  local Entry = SeasonBagUI.Get(self, "Entry")
  if Affix and Entry then
    local EquipAffix = AffixValueUtils.ResolveEquipmentAffix(Equip, Affix, State.AffixSlot)
    Entry.Text_Entry:SetText(AffixValueUtils.FormatEquipmentAffixEffectText(EquipAffix))
  end
  self.FocusSlotSelectedWidget = Affix and SeasonBagUI.Get(self, "Item") or SeasonBagUI.Get(self, "Btn_Select")
  SeasonBagUI.Switch(SeasonBagUI.Get(self, "WS_Entry"), Affix and Entry or SeasonBagUI.Get(self, "Btn_Select"))
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Text_Top"), nil ~= Affix)
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Text_Bottom"), nil ~= Affix)
  RefreshCurrency(SeasonBagUI.Get(self, "Com_Icon"), SeasonBagUI.Get(self, "Text_Num"), View.Costs)
end

function M:GetEquipHintTextId(View, State)
  local Equip = View.Equip
  if not Equip then
    return nil
  end
  local Affixes = Equip.Affixes or {}
  local Affix = Affixes[State.AffixSlot or Equip.EnchantAffixIdIndex]
  if not Affix then
    return "UI_EquipCraft_EnchantSelectAffixHint"
  end
end

function M:OnSelectAffix()
  local Equip = self.CurrentView and self.CurrentView.Equip
  local Current = Equip and Equip.Affixes and Equip.Affixes[self.CurrentState and self.CurrentState.AffixSlot or 0]
  local DetailContext = {
    DefaultAffixSlot = self.CurrentState and self.CurrentState.AffixSlot or Equip and Equip.EnchantAffixIdIndex
  }
  if self.OwnerPanel then
    self.OwnerPanel:ReportRequestResult(SeasonBagController:OpenDetailPanel("SelectAffix", DetailContext))
  end
end

function M:OnConfirm()
  if not (self.CurrentView and self.CurrentView.bCanSubmit) or not IsFirstEnchant(self.CurrentView) then
    return M.Super.OnConfirm(self)
  end
  local Params = {
    AutoFocus = true,
    RightCallbackObj = self,
    RightCallbackFunction = function()
      self:ConfirmFirstEnchant()
    end
  }
  return UIManager(self):ShowCommonPopupUI(100456, Params, self) ~= nil
end

function M:ConfirmFirstEnchant()
  local View = SeasonBagController:GetModel():GetCraftView(SeasonBagController:GetState())
  if View and View.bCanSubmit and IsFirstEnchant(View) then
    return M.Super.OnConfirm(self)
  end
end

function M:GetEnchantEntryFocusTarget()
  local Equip = self.CurrentView and self.CurrentView.Equip
  local AffixSlot = self.CurrentState and self.CurrentState.AffixSlot
  local Affix = Equip and AffixSlot and Equip.Affixes[AffixSlot]
  if Affix then
    local Entry = SeasonBagUI.Get(self, "Entry")
    return Entry and SeasonBagUI.Get(Entry, "Btn_Switch")
  end
  return SeasonBagUI.Get(self, "Btn_Select")
end

function M:OnInitGamepadView()
  local Btn_Select = SeasonBagUI.Get(self, "Btn_Select")
  self:StopWidgetNavigation(Btn_Select)
  local Entry = SeasonBagUI.Get(self, "Entry")
  local Btn_Switch = Entry and SeasonBagUI.Get(Entry, "Btn_Switch")
  self:StopWidgetNavigation(Btn_Switch)
end

function M:OnRefreshGamepadView(CurInputType)
  local Target = self:GetEnchantEntryFocusTarget()
  self:ConfigureGamepadItemRightNavigation(Target)
end

return M
