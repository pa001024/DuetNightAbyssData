require("UnLua")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Init(Data)
  Data = Data or {}
  local Nickname = Data.Nickname
  local HeadIconId = Data.HeadIconId
  local bHas = nil ~= Nickname and "" ~= Nickname or nil ~= HeadIconId and 0 ~= HeadIconId
  self:RestoreNormalStyle()
  if self.Text_Name then
    if Nickname and "" ~= Nickname then
      self.Text_Name:SetText(tostring(Nickname))
      self.Text_Name:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    else
      self.Text_Name:SetText("")
      self.Text_Name:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
  end
  if self.Panel_Icon then
    self.Panel_Icon:SetVisibility(bHas and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
end

function M:InitEmpty(Template)
  self:CacheNormalStyle()
  self:SetRenderOpacity(Template and Template:GetRenderOpacity() or 1)
  local TemplateText = Template and Template.Text_Name
  if self.Text_Name then
    if TemplateText then
      self.Text_Name:SetText(TemplateText:GetText())
      self.Text_Name:SetFont(TemplateText.Font)
      self.Text_Name:SetColorAndOpacity(TemplateText.ColorAndOpacity)
      self.Text_Name:SetRenderOpacity(TemplateText:GetRenderOpacity())
    else
      self.Text_Name:SetText(GText("RaidDungeon_Rank_Empty"))
    end
    self.Text_Name:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  if self.Panel_Icon then
    local TemplateIcon = Template and Template.Panel_Icon
    self.Panel_Icon:SetRenderOpacity(TemplateIcon and TemplateIcon:GetRenderOpacity() or 1)
    self.Panel_Icon:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  self.bEmptyStyle = true
end

function M:CacheNormalStyle()
  if self.NormalStyle then
    return
  end
  local Style = {
    RenderOpacity = self:GetRenderOpacity()
  }
  if self.Text_Name then
    Style.Font = self.Text_Name.Font:Copy()
    Style.Color = self.Text_Name.ColorAndOpacity:Copy()
    Style.TextOpacity = self.Text_Name:GetRenderOpacity()
  end
  if self.Panel_Icon then
    Style.IconOpacity = self.Panel_Icon:GetRenderOpacity()
  end
  self.NormalStyle = Style
end

function M:RestoreNormalStyle()
  if not self.bEmptyStyle or not self.NormalStyle then
    return
  end
  local Style = self.NormalStyle
  self:SetRenderOpacity(Style.RenderOpacity or 1)
  if self.Text_Name then
    if Style.Font then
      self.Text_Name:SetFont(Style.Font)
    end
    if Style.Color then
      self.Text_Name:SetColorAndOpacity(Style.Color)
    end
    self.Text_Name:SetRenderOpacity(Style.TextOpacity or 1)
  end
  if self.Panel_Icon then
    self.Panel_Icon:SetRenderOpacity(Style.IconOpacity or 1)
  end
  self.bEmptyStyle = false
end

return M
