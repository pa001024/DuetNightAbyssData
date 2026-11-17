require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.Dialog.WBP_Season_Bag_DialogBase_C")

function M:RefreshContent(View)
  M.Super.RefreshContent(self, View)
  local List = SeasonBagUI.Get(self, "List_Entry")
  if not IsValid(List) then
    return
  end
  local Items = View.Items or {}
  List:ClearListItems()
  for _, Affix in ipairs(Items) do
    List:AddItem(SeasonBagUI.Content({
      Text = Affix.Text,
      bPanelClick = false
    }))
  end
  self:ShowGamepadScrollBtn(#Items > 0)
end

function M:OnContentAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  if SeasonBagUI.IsScrollStick(InAnalogInputEvent) then
    SeasonBagUI.ScrollListByStick(SeasonBagUI.Get(self, "List_Entry"), InAnalogInputEvent)
  end
end

function M:HandleDialogFocused()
  local List = SeasonBagUI.Get(self, "List_Entry")
  if IsValid(List) then
    List.bIsFocusable = true
  end
  return List
end

function M:SetGamepadNavigateCursorOpacity(Opacity)
  local GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
  if not GameInputModeSubsystem then
    return
  end
  if GameInputModeSubsystem.SetNavigateWidgetOpacity then
    GameInputModeSubsystem:SetNavigateWidgetOpacity(Opacity)
  end
end

function M:InitGamepadView()
  self:SetGamepadNavigateCursorOpacity(0)
  if not IsValid(self.PopupOwner) or not UIUtils.HasAnyFocus(self.PopupOwner) then
    return
  end
  local FocusTarget = self:HandleDialogFocused()
  if IsValid(FocusTarget) then
    FocusTarget:SetFocus()
  end
end

function M:InitKeyboardView()
end

function M:Destruct()
  self:SetGamepadNavigateCursorOpacity(1)
  M.Super.Destruct(self)
end

return M
