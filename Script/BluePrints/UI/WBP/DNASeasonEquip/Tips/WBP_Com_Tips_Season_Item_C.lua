require("UnLua")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

local function Show(Widget, bShow)
  if IsValid(Widget) then
    Widget:SetVisibility(bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
end

local function StripRichTextTags(Text)
  if type(Text) ~= "string" then
    return ""
  end
  return Text:gsub("<[^>]+>", "")
end

function M:OnListItemObjectSet(Content)
  self.Content = Content and Content.Info or Content or {}
  local PointStyle = self.Content.PointStyle
  local bShowPoint = type(PointStyle) == "number" and PointStyle >= 0 and PointStyle <= 4
  Show(self.SizeBox_Point, bShowPoint)
  if bShowPoint then
    self.WS_Point:SetActiveWidgetIndex(PointStyle)
  end
  local bDisabled = self.Content.bDisabled == true
  local Text = self.Content.Text or ""
  if bDisabled then
    Text = StripRichTextTags(Text)
  end
  self.Text:SetText(Text)
  if self.Color_Invalid then
    self.Text:SetColorAndOpacity(bDisabled and self.Color_Invalid or self.Color_Normal)
  else
    self.Text:SetRenderOpacity(bDisabled and 0.45 or 1)
  end
  local bShowForgeMark = bShowPoint and 1 == PointStyle and true == self.Content.bHasForgeMark
  Show(self.Point_02, bShowForgeMark and true == self.Content.bAncient)
  Show(self.Point_03, bShowForgeMark and true == self.Content.bFinalMasterwork)
  Show(self.Tempering, bShowForgeMark and true == self.Content.bTempering)
  Show(self.Enchant, bShowForgeMark and true == self.Content.bEnchant)
  if IsValid(self.Groove) then
    local Icon = bShowPoint and 4 == PointStyle and self.Content.Icon and LoadObject(self.Content.Icon) or nil
    self.Groove:SetBrushResourceObject(Icon)
  end
end

return M
