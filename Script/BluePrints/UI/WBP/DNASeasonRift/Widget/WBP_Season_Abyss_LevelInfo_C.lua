require("UnLua")
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C"
})

function M:Initialize(Initializer)
  self.Content = nil
end

function M:OnListItemObjectSet(Content)
  self.Content = Content
  if not Content then
    DebugPrint("[RiftDetail][InfoDesc] OnListItemObjectSet 收到 nil Content")
    return
  end
  if not self.Text_Desc then
    DebugPrint("[RiftDetail][InfoDesc] 条目缺少 Text_Desc（蓝图变量名变更或未勾 Is Variable），文案未写入")
    return
  end
  self.Text_Desc:SetText(Content.DetailDesc or "")
end

function M:Destruct()
  self.Content = nil
end

return M
