require("UnLua")
local ActivityUtils = require("Blueprints.UI.WBP.Activity.ActivityUtils")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:ApplyEventInfo(EventId)
  local EventConfig = DataMgr.EventMain[EventId]
  if not EventConfig then
    return
  end
  if IsValid(self.Text_Title) and EventConfig.EventName then
    self.Text_Title:SetText(GText(EventConfig.EventName))
  end
  if EventConfig.EventDes then
    if IsValid(self.Text_ActivityDesc) then
      self.Text_ActivityDesc:SetText(GText(EventConfig.EventDes))
    end
    if IsValid(self.Text_ActivityDesc_White) then
      self.Text_ActivityDesc_White:SetText(GText(EventConfig.EventDes))
    end
    ActivityUtils.SetUpJustifyOfJap(self.Text_ActivityDesc, self.Text_ActivityDesc_White)
  end
  self.EventRule = EventConfig.EventRule
  self:ApplyEventRule()
end

function M:ApplyEventRule()
  local bShow = type(self.EventRule) == "string" and self.EventRule ~= ""
  if IsValid(self.Group_ActivityQa) then
    local Visibility = UIConst.VisibilityOp.Collapsed
    if bShow then
      Visibility = UIConst.VisibilityOp.SelfHitTestInvisible
    end
    self.Group_ActivityQa:SetVisibility(Visibility)
  end
  if not bShow or not IsValid(self.Com_BtnExplanation) then
    return
  end
  if IsValid(self.Text_ActivityDescTitle) then
    self.Text_ActivityDescTitle:SetText(GText("UI_Common_Rule"))
  end
  self.Com_BtnExplanation:Init({
    ClickCallback = self.OnClickEventRule,
    OwnerWidget = self,
    Desc = "UI_Common_Rule"
  })
  self:BindEventRuleGamepadKey()
  self:UpdateExplanationStyle(UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad)
end

function M:BindEventRuleGamepadKey()
  if not IsValid(self.Com_BtnExplanation) or not IsValid(self.Com_BtnExplanation.Com_KeyImg) then
    return
  end
  self.Com_BtnExplanation.Com_KeyImg:CreateCommonKey({
    KeyInfoList = {
      {
        Type = "Img",
        ImgShortPath = UIConst.GamePadImgKey.SpecialRight
      }
    }
  })
end

function M:UpdateExplanationStyle(bUseGamePad)
  if not IsValid(self.Com_BtnExplanation) then
    return
  end
  self.Com_BtnExplanation:UpdateUIStyleInPlatform(true == bUseGamePad)
end

function M:OpenEventRuleByGamepad()
  if type(self.EventRule) ~= "string" or self.EventRule == "" then
    return false
  end
  if not IsValid(self.Com_BtnExplanation) then
    return false
  end
  self.Com_BtnExplanation:OnBtnClick()
  return true
end

function M:OnClickEventRule()
  if type(self.EventRule) ~= "string" or self.EventRule == "" then
    return
  end
  UIManager(self):ShowCommonPopupUI(100192, {
    LongText = GText(self.EventRule),
    ShowBKeyClose = true
  }, self)
end

function M:ApplyActivityTime(EventEndUnix, bEventEnded)
  self:HidePhaseWidgets()
  self:ApplyPhaseCountdown(EventEndUnix, bEventEnded)
end

function M:HidePhaseWidgets()
  if IsValid(self.Group_Season) then
    self.Group_Season:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if IsValid(self.Bar_Progress) then
    self.Bar_Progress:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if IsValid(self.Line_Split_1) then
    self.Line_Split_1:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if IsValid(self.Line_Split_2) then
    self.Line_Split_2:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function M:CollectSegmentBounds(PhaseCount)
  local Bounds = {0}
  local bFromSplitLine = not IsValid(self["Line_Split_" .. PhaseCount])
  local Index = 1
  while bFromSplitLine and PhaseCount > Index do
    local SplitLine = self["Line_Split_" .. Index]
    local Slot = IsValid(SplitLine) and UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(SplitLine) or nil
    if Slot then
      Bounds[Index + 1] = Slot:GetAnchors().Minimum.X
      Index = Index + 1
    else
      bFromSplitLine = false
    end
  end
  if not bFromSplitLine then
    Index = 1
    while PhaseCount > Index do
      Bounds[Index + 1] = Index / PhaseCount
      Index = Index + 1
    end
  end
  Bounds[PhaseCount + 1] = 1
  return Bounds
end

function M:CalcFillRatio(PhaseIndex, PhaseRatio, PhaseCount)
  if type(PhaseIndex) ~= "number" or type(PhaseRatio) ~= "number" or type(PhaseCount) ~= "number" then
    return 0
  end
  if PhaseIndex < 1 or PhaseCount < PhaseIndex then
    return 0
  end
  if PhaseRatio < 0 then
    PhaseRatio = 0
  end
  if PhaseRatio > 1 then
    PhaseRatio = 1
  end
  local Bounds = self:CollectSegmentBounds(PhaseCount)
  local SegmentStart = Bounds[PhaseIndex]
  return SegmentStart + (Bounds[PhaseIndex + 1] - SegmentStart) * PhaseRatio
end

function M:ApplyPhaseIndex(PhaseIndex)
  if not IsValid(self.Group_Season) then
    return
  end
  if type(PhaseIndex) ~= "number" or not IsValid(self.Text_Season) then
    self.Group_Season:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  self.Text_Season:SetText(string.format(GText("UI_Season_Main_Phase"), PhaseIndex))
  self.Group_Season:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
end

function M:ApplyBarFill(FillRatio)
  if not IsValid(self.Bar_Progress) then
    return
  end
  local Slot = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(self.Bar_Progress)
  if not Slot then
    return
  end
  local OldAnchors = Slot:GetAnchors()
  local Anchors = FAnchors()
  Anchors.Minimum = FVector2D(0, OldAnchors.Minimum.Y)
  Anchors.Maximum = FVector2D(FillRatio, OldAnchors.Maximum.Y)
  Slot:SetAnchors(Anchors)
  local Offsets = Slot:GetOffsets()
  Offsets.Left = 0
  Offsets.Right = 0
  Slot:SetOffsets(Offsets)
end

function M:ApplyPhaseCountdown(PhaseEndUnix, bPhasesEnded)
  if not IsValid(self.Activity_Time) then
    return
  end
  local TimeWidget = self.Activity_Time.Com_Time
  if not IsValid(TimeWidget) then
    TimeWidget = self.Activity_Time
  end
  if bPhasesEnded then
    if IsValid(TimeWidget.Text_TimeTitle) then
      TimeWidget.Text_TimeTitle:SetText(GText("UI_Event_Title_TimeOver"))
    end
    if IsValid(TimeWidget.Text_TimeDesc) then
      TimeWidget.Text_TimeDesc:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    self.Activity_Time:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    return
  end
  if IsValid(TimeWidget.Text_TimeDesc) then
    TimeWidget.Text_TimeDesc:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  if not PhaseEndUnix or not TimeWidget.SetTimeText then
    self.Activity_Time:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  local TimeDict = UIUtils.GetLeftTimeStrStyle2(PhaseEndUnix)
  TimeWidget:SetTimeText(GText("UI_GameEvent_EventTimeRemain"), TimeDict)
  self.Activity_Time:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
end

return M
