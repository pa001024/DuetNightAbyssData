require("UnLua")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Initialize(Initializer)
  self.OwnerPanel, self.SelectedItemUid, self.CraftType = nil, nil, nil
end

function M:Init(OwnerPanel)
  self.OwnerPanel, self.SelectedItemUid, self.CraftType = OwnerPanel, nil, nil
end

function M:Refresh(State)
  self.SelectedItemUid = State.Mode == SeasonBagCommon.Mode.Craft and State.CraftSelection and State.CraftSelection.ItemUid or nil
end

function M:SetCraftType(CraftType)
  if self.CraftType == CraftType then
    return
  end
  self.CraftType = CraftType
  self.SelectedItemUid = nil
  if self.OwnerPanel then
    self.OwnerPanel.Controller:ClearCraftSelection()
  end
end

function M:Close()
  if self.OwnerPanel then
    self.OwnerPanel.Controller:SetMode(SeasonBagCommon.Mode.Bag)
  end
end

function M:Destruct()
  self.OwnerPanel, self.SelectedItemUid, self.CraftType = nil, nil, nil
end

return M
