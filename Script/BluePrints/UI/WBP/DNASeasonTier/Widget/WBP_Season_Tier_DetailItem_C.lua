require("UnLua")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Initialize(Initializer)
  self.Content = nil
  self.TextKey = nil
end

function M:OnListItemObjectSet(Content)
  self.Content = Content
  self.TextKey = Content and Content.TextKey or nil
  self:Refresh()
end

function M:Refresh()
  if self.Content then
    self.TextKey = self.Content.TextKey
  end
  if not IsValid(self.Text_Effect) then
    return
  end
  if type(self.TextKey) == "string" and self.TextKey ~= "" then
    self.Text_Effect:SetText(GText(self.TextKey))
    return
  end
  self.Text_Effect:SetText("")
end

function M:Destruct()
  self.Content = nil
  self.TextKey = nil
end

return M
