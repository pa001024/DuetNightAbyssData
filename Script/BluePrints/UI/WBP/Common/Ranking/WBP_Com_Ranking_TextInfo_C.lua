require("UnLua")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local TextHorizontalPadding = 40

local function DisableTextAutoWrap(TextBlock)
  if TextBlock and TextBlock.SetAutoWrapText then
    TextBlock:SetAutoWrapText(false)
  end
end

function M:Init(Data)
  Data = Data or {}
  if not self._bAutoWrapDisabled then
    self._bAutoWrapDisabled = true
    DisableTextAutoWrap(self.Text_Score_1)
    DisableTextAutoWrap(self.Text_Score_2)
  end
  local Text1 = Data.Text1
  local Text2 = Data.Text2
  local bHasText1 = nil ~= Text1 and "" ~= Text1
  local bHasText2 = nil ~= Text2 and "" ~= Text2
  local bHasValue = bHasText1 or bHasText2
  if self.WS_Type then
    self.WS_Type:SetActiveWidgetIndex(bHasValue and 0 or 1)
  end
  if not bHasValue then
    return
  end
  if self.Text_Score_1 then
    if bHasText1 then
      self.Text_Score_1:SetText(tostring(Text1))
      self.Text_Score_1:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    else
      self.Text_Score_1:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
  end
  if self.Text_Score_2 then
    if bHasText2 then
      self.Text_Score_2:SetText(tostring(Text2))
      self.Text_Score_2:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    else
      self.Text_Score_2:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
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

local function IsTextVisible(TextBlock)
  if not TextBlock or not TextBlock.GetVisibility then
    return false
  end
  return TextBlock:GetVisibility() ~= UIConst.VisibilityOp.Collapsed
end

function M:MeasureDataWidth(Data)
  local Width = 0
  local HasValue = false
  for Index, Key in ipairs({"Text1", "Text2"}) do
    local Value = Data[Key]
    local TextBlock = 1 == Index and self.Text_Score_1 or self.Text_Score_2
    if nil ~= Value and "" ~= Value and TextBlock then
      HasValue = true
      Width = math.max(Width, UE4.UUIFunctionLibrary.MeasureFont(tostring(Value), TextBlock.Font, 1).X)
    end
  end
  if not HasValue then
    local TextBlock = self.Text_Score_1 or self.Text_Score_2
    if TextBlock then
      Width = UE4.UUIFunctionLibrary.MeasureFont("--", TextBlock.Font, 1).X
    end
  end
  return math.ceil(Width + TextHorizontalPadding)
end

function M:GetNaturalWidth()
  local TextWidth = 0
  if not self.WS_Type or 0 ~= self.WS_Type:GetActiveWidgetIndex() then
    local TextBlock = self.Text_Score_1 or self.Text_Score_2
    if TextBlock then
      TextWidth = UE4.UUIFunctionLibrary.MeasureFont("--", TextBlock.Font, 1).X
    end
  else
    for _, TextBlock in ipairs({
      self.Text_Score_1,
      self.Text_Score_2
    }) do
      if IsTextVisible(TextBlock) then
        local Width = UE4.UUIFunctionLibrary.MeasureFont(TextBlock:GetText(), TextBlock.Font, 1).X
        TextWidth = math.max(TextWidth, Width)
      end
    end
  end
  return math.ceil(TextWidth + TextHorizontalPadding)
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
