require("UnLua")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:OnListItemObjectSet(Content)
  if not Content then
    return
  end
  self.Text_Name:SetText(Content.Name or "")
  self:RefreshIcon(Content.IconPath)
  self:PlayResultAnim(Content.bSuccess ~= false)
end

function M:RefreshIcon(IconPath)
  if not IconPath or "" == IconPath then
    self.Icon_Trial:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  local Texture = LoadObject(IconPath)
  if not Texture then
    DebugPrint("[AbyssSettle][TrialItem] 图标加载失败:", IconPath)
    self.Icon_Trial:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  self.Icon_Trial:SetBrushResourceObject(Texture)
  self.Icon_Trial:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
end

function M:PlayResultAnim(bSuccess)
  self:StopAllAnimations()
  self:PlayAnimation(bSuccess and self.Success or self.Fail)
end

return M
