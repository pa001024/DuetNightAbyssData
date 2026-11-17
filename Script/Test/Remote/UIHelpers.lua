local M = {}

function M.GetUI(manager, path)
  assert(manager, "UIManager unavailable")
  local current
  for part in path:gmatch("[^./]+") do
    if not current then
      current = manager:GetUIObj(part)
    else
      current = current[part]
    end
    if not current then
      return nil
    end
  end
  return current
end

function M.Click(widget)
  assert(widget, "Click requires a widget")
  assert(widget:GetIsEnabled(), "widget is disabled")
  assert(widget:IsVisible(), "widget is not visible")
  if widget:IsA(UE4.UButton:StaticClass()) then
    widget.OnClicked:Broadcast()
    return
  end
  local common = require("BluePrints.UI.UI_PC.Common.Common_Button.Common_Button_PC")
  if widget.OnBtnClicked == common.OnBtnClicked then
    widget:OnBtnClicked()
    return
  end
  error("unsupported logical click; inspect source and call its explicit API")
end

return M
