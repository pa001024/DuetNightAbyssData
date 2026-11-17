local M = {}

function M.Find(Owner, WidgetName)
  local Tree = Owner.WidgetTree
  local Root = Tree and Tree.RootWidget
  if not Root then
    return nil
  end
  local Level = {Root}
  while #Level > 0 do
    local Children = {}
    for _, Widget in ipairs(Level) do
      if UE4.UKismetSystemLibrary.GetObjectName(Widget) == WidgetName then
        return Widget
      end
      if Widget.GetChildrenCount then
        for i = 0, Widget:GetChildrenCount() - 1 do
          Children[#Children + 1] = Widget:GetChildAt(i)
        end
      end
    end
    Level = Children
  end
  return nil
end

return M
