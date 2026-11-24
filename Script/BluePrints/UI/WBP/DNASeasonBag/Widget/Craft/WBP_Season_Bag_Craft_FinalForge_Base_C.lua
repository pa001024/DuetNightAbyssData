require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local AffixValueUtils = require("BluePrints.Combat.DNASeason.DNASeasonAffixValueUtils")
local string_format = string.format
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

local function FindFinalAffix(Item)
  local AffixIndex = Item and Item.FinalMasterworkAffixIdIndex
  return Item and Item.Affixes and Item.Affixes[AffixIndex], AffixIndex
end

local function FindBaseAffix(Item)
  local AffixIndex = Item and Item.BaseAffixIdIndex
  return Item and Item.Affixes and Item.Affixes[AffixIndex], AffixIndex
end

local function FormatNextBaseAffix(Equip, BaseAffix)
  if not Equip or not BaseAffix then
    return ""
  end
  local NextEquip = {
    MasterworkLevel = (tonumber(Equip.MasterworkLevel) or 0) + 1
  }
  local PreviewAffix = {
    AffixId = BaseAffix.AffixId,
    RollLevel = BaseAffix.RollLevel,
    IsAncient = false,
    bAncient = false
  }
  return AffixValueUtils.FormatEquipmentAffixEffectText(AffixValueUtils.ResolveEquipmentAffix(NextEquip, PreviewAffix))
end

function M:BindControls()
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Title"), GText("UI_EquipCraft_RefineTitle"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Empty"), GText("UI_EquipCraft_RefineDesc"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_CostTitle"), GText("UI_EquipCraft_MaterialNeeded"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_EntryTitle"), GText("UI_EquipCraft_RefineCurrentAffix"))
end

function M:RefreshContent(View, State)
  M.Super.RefreshContent(self, View, State)
  local Equip, bFinal = View.Equip, View.bFinalMasterwork == true
  local FirstEntry, SecondEntry = SeasonBagUI.Get(self, "ForgeEntry_1"), SeasonBagUI.Get(self, "ForgeEntry_2")
  local FinalAffix, FinalAffixIndex = FindFinalAffix(Equip)
  local BaseAffix = FindBaseAffix(Equip)
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Preview"), GText(FinalAffix and "UI_EquipCraft_RefineChangeAffixTitle" or "UI_EquipCraft_RefineResultPreview"))
  local Text_Desc = SeasonBagUI.Get(self, "Text_Desc")
  if not bFinal then
    SeasonBagUI.Show(Text_Desc, true)
    SeasonBagUI.SetText(Text_Desc, GText("UI_EquipCraft_RefineDesc"))
    if IsValid(FirstEntry) and FirstEntry.Init then
      local Progress = string_format(GText("UI_EquipCraft_RefineProgress"), (tonumber(Equip and Equip.MasterworkLevel) or 0) + 1, View.MaxMasterworkCount or 0)
      FirstEntry:Init({Description = Progress})
    end
  else
    SeasonBagUI.Show(Text_Desc, not FinalAffix)
    SeasonBagUI.SetText(Text_Desc, GText("UI_EquipCraft_RefineFinalDesc"))
    if FinalAffix then
      local EquipAffix = AffixValueUtils.ResolveEquipmentAffix(Equip, FinalAffix, FinalAffixIndex)
      SecondEntry:Init({
        Description = AffixValueUtils.FormatEquipmentAffixEffectText(EquipAffix)
      })
    end
  end
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Text_EntryTitle"), bFinal and nil ~= FinalAffix)
  SeasonBagUI.Show(FirstEntry, not bFinal)
  SeasonBagUI.Show(SecondEntry, bFinal and nil ~= FinalAffix)
  RefreshCurrency(SeasonBagUI.Get(self, "Com_Icon"), SeasonBagUI.Get(self, "Text_Num"), View.Costs)
end

function M:OnInitGamepadView(CurInputType)
  self:ConfigureGamepadItemRightNavigation()
end

return M
