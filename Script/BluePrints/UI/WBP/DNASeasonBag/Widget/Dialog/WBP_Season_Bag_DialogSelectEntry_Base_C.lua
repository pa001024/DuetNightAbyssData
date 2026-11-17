require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.Dialog.WBP_Season_Bag_DialogBase_C")

function M:BindControls()
  local List = SeasonBagUI.Get(self, "List_Entry")
  if IsValid(List) then
    List.BP_OnItemClicked:Remove(self, self.OnListClicked)
    List.BP_OnItemClicked:Add(self, self.OnListClicked)
  end
end

function M:OnListClicked(Content)
  if Content and Content.Info then
    self:OnSelect(Content.Info)
  end
end

function M:Detach()
  local List = SeasonBagUI.Get(self, "List_Entry")
  if IsValid(List) then
    List.BP_OnItemClicked:Remove(self, self.OnListClicked)
  end
  M.Super.Detach(self)
end

function M:RefreshContent(View)
  M.Super.RefreshContent(self, View)
  if self.Panel == "SelectAffix" then
    SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Tip"), GText("UI_EquipCraft_EnchantSelectAffixHint"))
  end
  local List = SeasonBagUI.Get(self, "List_Entry")
  if not IsValid(List) then
    return
  end
  List:ClearListItems()
  for _, Info in ipairs(View.Items or {}) do
    List:AddItem(SeasonBagUI.Content({Info = Info, OwnerPanel = self}))
  end
end

function M:OnSelect(Info)
  local Selection = SeasonBagController.CraftSelection
  if not Selection or Selection.ItemUid ~= Info.ItemUid then
    return
  end
  if self.Panel == "SelectAffix" then
    SeasonBagController:SetCraftParameter("AffixSlot", Info.AffixSlot)
    SeasonBagController:CloseDetailPanel()
  else
    self:ReportRequestResult(SeasonBagController:RequestSelectEnchantAffix(Info.CandidateIndex))
  end
end

return M
