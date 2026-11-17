require("UnLua")
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C"
})

function M:Initialize(Initializer)
  self.Data = nil
  self.Content = nil
end

function M:OnListItemObjectSet(Content)
  self.Content = Content
  self:SetData(Content)
end

function M:SetData(Data)
  if not Data then
    return
  end
  self.Data = Data
  if self.Text_Name then
    self.Text_Name:SetText(Data.Text_Name or "")
  end
  if self.Text_Data then
    self.Text_Data:SetText(Data.Text_Data or "")
  end
  if self.WS_BG then
    self.WS_BG:SetActiveWidgetIndex(((Data.Index or 1) - 1) % 2)
  end
end

function M:ResetDisplay()
  self.Data = nil
  self.Content = nil
  if self.Text_Name then
    self.Text_Name:SetText("")
  end
  if self.Text_Data then
    self.Text_Data:SetText("")
  end
  if self.WS_BG then
    self.WS_BG:SetActiveWidgetIndex(0)
  end
end

function M:BP_OnEntryReleased()
  self:ResetDisplay()
end

function M:Destruct()
  self:ResetDisplay()
end

return M
