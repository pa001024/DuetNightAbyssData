require("UnLua")
local UI = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelUI")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Construct()
  self:SetLevelInfo(nil)
end

function M:SetLevelInfo(Info)
  local Style = Info and Info.StyleIndex
  local bValid = (1 == Style or 2 == Style or 3 == Style) and type(Info.Level) == "number" and Info.Level > 0 and Info.Level < math.huge and 0 == Info.Level % 1
  UI.Show(self, bValid)
  UI.SetText(self.Text_Level, bValid and Info.Level or nil)
  if not bValid then
    return
  end
  UI.SetIcon(self.BG, self["Image_Level_" .. Style])
  self.Text_Level:SetFont(self["Font_Level_" .. Style])
end

function M:SetTopTalentLevel(Level)
  local bValid = type(Level) == "number" and Level > 0 and Level < math.huge and 0 == Level % 1
  UI.Show(self, bValid)
  UI.SetText(self.Text_Level, bValid and Level or nil)
end

return M
