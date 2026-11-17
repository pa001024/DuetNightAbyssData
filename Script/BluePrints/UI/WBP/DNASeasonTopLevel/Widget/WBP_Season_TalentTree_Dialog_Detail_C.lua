require("UnLua")
local UI = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelUI")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.UI.UI_PC.Common.Common_Dialog.Common_Dialog_ContentBase")

function M:Initialize(Initializer)
  self.Model, self.Controller, self.ContentMode = nil, nil, nil
  self.bShowingEmpty = false
end

function M:PreInitContent(Params, PopupData, Owner)
  M.Super.PreInitContent(self, Params, PopupData, Owner)
  if self.Controller then
    self.Controller:UnRegisterEvent(self)
  end
  self.Model, self.Controller = Params.Model, Params.Controller
  self.ContentMode = UI.PopupMode.Bonus
  if self.Controller then
    self.Controller:RegisterEvent(self)
  end
end

function M:InitContent(Params, PopupData, Owner)
  M.Super.InitContent(self, Params, PopupData, Owner)
  self:RefreshList()
end

function M:RefreshEmptyState(bShow)
  self.bShowingEmpty = bShow
  if bShow then
    self.Empty.Text_Empty:SetText(GText("UI_SeasonTalent_BonusEmpty"))
  end
  self.WS_Type:SetActiveWidgetIndex(bShow and 1 or 0)
end

function M:RefreshList()
  self.List_Detail:ClearListItems()
  local Info = self.Model and self.Model:GetBonusOverview()
  local Ready = Info and Info.bReady == true
  local Items = Ready and Info.Items or {}
  self:RefreshEmptyState(not Ready or 0 == #Items)
  for _, Section in ipairs(Items) do
    self.List_Detail:AddItem(UI.Content({Info = Section, bDisableInnerScroll = true}))
  end
end

function M:NotifyOnDataChanged()
  self:RefreshList()
end

function M:HandleDialogFocused()
  if self.bShowingEmpty then
    return self.Owner
  end
  return self.List_Detail
end

function M:Destruct()
  if self.Controller then
    self.Controller:UnRegisterEvent(self)
  end
  self.Controller, self.Model, self.ContentMode = nil, nil, nil
  self.bShowingEmpty = false
  M.Super.Destruct(self)
end

return M
