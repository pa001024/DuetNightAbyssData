require("UnLua")
local ComRankingUtils = require("BluePrints.UI.WBP.Common.Ranking.ComRankingUtils")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Construct()
  self.RankIconTextures = {}
  for _, Path in ipairs(ComRankingUtils.RankIconPath) do
    table.insert(self.RankIconTextures, LoadObject(Path))
  end
end

function M:Init(Data)
  Data = Data or {}
  local RankNum = Data.RankNum
  local RankNumText = Data.RankNumText
  if nil == RankNumText and (nil == RankNum or RankNum <= 0) then
    if self.WS_Type then
      self.WS_Type:SetActiveWidgetIndex(1)
    end
    return
  end
  if self.WS_Type then
    self.WS_Type:SetActiveWidgetIndex(0)
  end
  if RankNumText then
    if self.Text_Ranking then
      self.Text_Ranking:SetText(GText(RankNumText))
    end
    if self.Image_RankIcon then
      self.Image_RankIcon:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    return
  end
  if RankNum >= 1 and RankNum <= 3 then
    if self.Image_RankIcon then
      self.Image_RankIcon:SetVisibility(UIConst.VisibilityOp.Visible)
      local IconTexture = self.RankIconTextures[RankNum] or LoadObject(ComRankingUtils.RankIconPath[RankNum])
      self.Image_RankIcon:SetBrushFromTexture(IconTexture)
    end
  elseif self.Image_RankIcon then
    self.Image_RankIcon:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if self.Text_Ranking then
    self.Text_Ranking:SetText(RankNum)
  end
end

function M:GetContentSlot()
  return self.WS_Type and UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(self.WS_Type)
end

function M:GetDesignWidth()
  if not self._DesignWidth then
    local Slot = self:GetContentSlot()
    self._DesignWidth = Slot and Slot:GetSize().X or 0
  end
  return self._DesignWidth
end

function M:MeasureDataWidth(Data)
  local RankNum = tonumber(Data.RankNum) or 0
  local Text = Data.RankNumText and GText(Data.RankNumText) or RankNum > 0 and tostring(RankNum) or "--"
  local Width = self.Text_Ranking and UE4.UUIFunctionLibrary.MeasureFont(Text, self.Text_Ranking.Font, 1).X or 0
  if not Data.RankNumText and RankNum >= 1 and RankNum <= 3 then
    if self._MeasurementIconWidth == nil then
      self:Init({RankNum = 1})
      self:ForceLayoutPrepass()
      self._MeasurementIconWidth = self.Image_RankIcon and self.Image_RankIcon:GetDesiredSize().X or 0
    end
    Width = math.max(Width, self._MeasurementIconWidth)
  end
  return math.ceil(Width + 40)
end

function M:GetNaturalWidth()
  self:ForceLayoutPrepass()
  local Width = 0
  if self.Text_Ranking then
    local Text = self.WS_Type and 0 == self.WS_Type:GetActiveWidgetIndex() and self.Text_Ranking:GetText() or "--"
    Width = UE4.UUIFunctionLibrary.MeasureFont(Text, self.Text_Ranking.Font, 1).X
  end
  if self.WS_Type and 0 == self.WS_Type:GetActiveWidgetIndex() and self.Image_RankIcon and self.Image_RankIcon:GetVisibility() ~= UIConst.VisibilityOp.Collapsed then
    Width = math.max(Width, self.Image_RankIcon:GetDesiredSize().X)
  end
  return math.ceil(Width + 40)
end

function M:SetColumnWidth(Width)
  if type(Width) ~= "number" or Width <= 0 then
    return
  end
  self:GetDesignWidth()
  local Slot = self:GetContentSlot()
  if not Slot then
    return
  end
  local Size = Slot:GetSize()
  if math.abs(Size.X - Width) < 0.5 then
    return
  end
  Slot:SetSize(UE4.FVector2D(Width, Size.Y))
end

return M
