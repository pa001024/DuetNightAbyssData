require("UnLua")
local UI = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelUI")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Init(Info)
  Info = Info or {}
  local bSameEntry = Info.NodeId ~= nil and self.NodeId == Info.NodeId and self.EffectIndex == Info.EffectIndex and self.IsRate == Info.IsRate
  self.NodeId, self.EffectIndex, self.IsRate = Info.NodeId, Info.EffectIndex, Info.IsRate
  self.Button_Area.OnClicked:Remove(self, self.OnEntryClicked)
  self.Button_Area.OnClicked:Add(self, self.OnEntryClicked)
  UI.SetText(self.Text_Attribute, UI.AttributeName(Info))
  local Value = Info.Value
  if Info.AttrConfig then
    Value = CommonUtils.AttrValueToString(Info.AttrConfig, Value, Info.IsRate)
    if Info.Value > 0 then
      Value = "+" .. Value
    end
  end
  UI.SetText(self.Num_Attribute, Value)
  UI.SetText(self.Text_Effect, UI.Text(Info.DescriptionKey, Info.Description))
  self.Button_Area.NormalAnimName = Info.bEffective == true and "Normal" or "None"
  self:StopAnimation(self.Lock)
  self:StopAnimation(self.Normal)
  self:PlayAnimation(Info.bEffective == true and self.Normal or self.Lock)
  UI.Show(self.WidgetSwitcher_Arrow, Info.NodeId ~= nil or nil ~= Info.NameKey or nil ~= Info.Name)
  self.WidgetSwitcher_Arrow:SetActiveWidget(self.Icon_Arrow)
  if not bSameEntry then
    self:SetExpanded(Info.bEffective == false, false)
  end
end

function M:SetExpanded(bExpanded, bAnimate)
  self.bExpanded = bExpanded
  self:UnbindAllFromAnimationFinished(self.Click)
  self:StopAnimation(self.Click)
  if bAnimate then
    UI.Show(self.Overlay_Effect, true)
    self:BindToAnimationFinished(self.Click, {
      self,
      self.OnExpandAnimationFinished
    })
    self:PlayAnimation(self.Click, 0, 1, bExpanded and UE4.EUMGSequencePlayMode.Forward or UE4.EUMGSequencePlayMode.Reverse)
  else
    UI.Show(self.Overlay_Effect, bExpanded)
    self.Icon_Arrow:SetRenderTransformAngle(bExpanded and -180 or 0)
  end
end

function M:OnEntryClicked()
  self:SetExpanded(not self.bExpanded, true)
end

function M:OnExpandAnimationFinished()
  UI.Show(self.Overlay_Effect, self.bExpanded)
end

function M:Destruct()
  self.Button_Area.OnClicked:Remove(self, self.OnEntryClicked)
  self:UnbindAllFromAnimationFinished(self.Click)
end

return M
