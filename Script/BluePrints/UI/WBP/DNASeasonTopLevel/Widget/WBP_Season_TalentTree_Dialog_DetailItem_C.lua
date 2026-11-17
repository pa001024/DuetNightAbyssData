require("UnLua")
local UI = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelUI")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:OnListItemObjectSet(Content)
  local Info = Content and Content.Info or {}
  if Content and Content.bDisableInnerScroll then
    self.List_Detail:DisableScroll(true)
    self.bBonusInnerScrollDisabled = true
  elseif self.bBonusInnerScrollDisabled then
    self.List_Detail:DisableScroll(false)
    self.bBonusInnerScrollDisabled = false
  end
  local Title = UI.Text(Info.TitleKey, Info.Title)
  UI.SetText(self.Text_Title, Title)
  UI.Show(self.Text_Title, "" ~= Title)
  UI.SetText(self.Text_Desc, UI.Text(Info.DescriptionKey, Info.Description))
  self.List_Detail:ClearListItems()
  self.WS_Info:SetActiveWidget(Info.Rows and self.List_Detail or self.Text_Desc)
  for Index, Row in ipairs(Info.Rows or {}) do
    self.List_Detail:AddItem(UI.Content({Info = Row, Index = Index}))
  end
end

function M:BP_OnEntryReleased()
  self:OnListItemObjectSet(nil)
end

return M
