require("UnLua")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

local function Show(Widget, bShow)
  if IsValid(Widget) then
    Widget:SetVisibility(bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
end

local function SetText(Widget, Text)
  if IsValid(Widget) then
    Widget:SetText(Text or "")
  end
end

local function ListContent(Info)
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  Content.Info = Info
  return Content
end

function M:Init(ViewModel)
  self.ViewModel = ViewModel
  self.List_Info:DisableScroll(true)
  self.List_Info:SetConsumeMouseWheel(EConsumeMouseWheel.Never)
  self.List_Info:ClearListItems()
  local Count = 0
  for _, Rows in ipairs({
    ViewModel.AffixRows or {},
    ViewModel.SocketRows or {}
  }) do
    for _, Row in ipairs(Rows) do
      self.List_Info:AddItem(ListContent(Row))
      Count = Count + 1
    end
  end
  Show(self.Panel_Info, Count > 0)
  local LongDescribe = ViewModel.LongDescribe or ""
  if "" ~= LongDescribe then
    SetText(self.Text_LongDescribe, LongDescribe)
  end
  Show(self.Panel_LongDescribe, "" ~= LongDescribe)
end

function M:Clear()
  self.ViewModel = nil
  self.List_Info:ClearListItems()
  SetText(self.Text_LongDescribe, "")
  Show(self.Panel_Info, false)
  Show(self.Panel_LongDescribe, false)
end

return M
