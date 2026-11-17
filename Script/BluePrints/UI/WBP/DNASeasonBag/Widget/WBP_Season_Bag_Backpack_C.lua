require("UnLua")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.WBP_Season_Bag_Stash_C")

function M:Init(OwnerPanel, ContainerType)
  M.Super.Init(self, OwnerPanel, ContainerType)
  self.BagTipsType = SeasonBagCommon.BagTipsType.Backpack
end

function M:BP_GetDesiredFocusTarget()
  return self.List_Item
end

function M:Refresh(View, State)
  M.Super.Refresh(self, View, State)
  SeasonBagUI.Show(self.TabWidget, true, true)
end

function M:BindLeftNavigationRuleCustom(Object, NavigationRuleCustom)
  if not IsValid(self.List_Item) then
    return
  end
  if Object and NavigationRuleCustom then
    self.List_Item:SetNavigationRuleCustom(UE4.EUINavigation.Left, {Object, NavigationRuleCustom})
    return
  end
  self.List_Item:SetNavigationRuleBase(UE4.EUINavigation.Left, UE4.EUINavigationRule.Escape)
end

function M:Detach()
  self:BindLeftNavigationRuleCustom(nil, nil)
  self.BagTipsType = nil
  M.Super.Detach(self)
end

return M
