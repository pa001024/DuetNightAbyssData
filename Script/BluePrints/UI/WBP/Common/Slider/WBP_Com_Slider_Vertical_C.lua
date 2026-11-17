require("UnLua")
local M = Class({
  "BluePrints.UI.WBP.Common.Slider.WBP_Com_Slider_C"
})

function M:Construct()
  self.SliderType = "Vertical"
  M.Super.Construct(self)
end

function M:Init(ConfigData)
  rawset(self, "GamePadMinKeyPath", "Down")
  rawset(self, "GamePadAddKeyPath", "Up")
  M.Super.Init(self, ConfigData)
  if not ConfigData or not ConfigData.ThumbGamepadIcon then
    self.ThumbGamepadIcon = "RVH"
  end
end

function M:MiniMaxUseGamePadStyle(UseGamePadStyle)
end

function M:ButonUseGamePadStyle(UseGamePadStyle)
  self.ButtonInGamePadStyle = UseGamePadStyle
  local Visibility = UseGamePadStyle and UE4.ESlateVisibility.Collapsed or UE4.ESlateVisibility.Visible
  local ActiveIndex = UseGamePadStyle and 1 or 0
  if self.WS_Min then
    self.WS_Min:SetVisibility(Visibility)
    self.WS_Min:SetActiveWidgetIndex(ActiveIndex)
  end
  if self.WS_Add then
    self.WS_Add:SetVisibility(Visibility)
    self.WS_Add:SetActiveWidgetIndex(ActiveIndex)
  end
end

return M
