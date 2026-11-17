require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Initialize(Initializer)
  self.Content, self.Bindings, self.bSelected = nil, {}, false
end

function M:OnListItemObjectSet(Content)
  SeasonBagUI.UnbindAll(self)
  self.Content = Content
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Entry"), Content and Content.Text or "")
  SeasonBagUI.BindNamed(self, "Btn_Click", self.OnClick)
  local Button = SeasonBagUI.Get(self, "Btn_Click")
  if IsValid(Button) and Button.TryOverrideSoundFunc then
    Button.AudioEventPath = "event:/ui/common/special_content_01_click"
    Button.AudioPlayCase = EUIAudioPlayCase.OnMouseDown
  end
  self.bIsDealWithVirtualAccept = true
  self.bIsFocusable = true
  if self.SetIsFocusable then
    self:SetIsFocusable(true)
  end
  local BG_Widget = Content and Content.bPanelClick and "Panel_Click" or "Panel_NotClick"
  SeasonBagUI.Switch(SeasonBagUI.Get(self, "WS_BG"), SeasonBagUI.Get(self, BG_Widget))
  self:SetSelected(Content and true == Content.bSelected)
  if Content and Content.bSelected then
    self:OnSelectItem()
  end
end

function M:OnClick()
  local Button = SeasonBagUI.Get(self, "Btn_Click")
  if self.Content and self.Content.Target and (not IsValid(Button) or not Button.TryOverrideSoundFunc) then
    AudioManager(self):PlayUISound(self, "event:/ui/common/special_content_01_click", nil, nil)
  end
  self:OnSelectItem()
end

function M:Destruct()
  SeasonBagUI.UnbindAll(self)
  self.Content, self.Bindings, self.bSelected = nil, nil, nil
end

function M:BP_GetDesiredFocusTarget()
  return self
end

function M:OnSelectItem()
  if self.Content and self.Content.OwnerPanel and self.Content.Target then
    self.Content.OwnerPanel:OnSelectItem(self, self.Content.Target)
  end
end

function M:SetSelected(bSelected)
  self.bSelected = true == bSelected
  self:RefreshSelectionVisual()
end

function M:RefreshSelectionVisual()
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Panel_Select"), self.bSelected)
  self:StopAllAnimations()
  if self.bSelected then
    self:PlayAnimation(self.Press)
  else
    self:PlayAnimation(self.Normal)
  end
end

function M:OnAddedToFocusPath(InFocusEvent)
  if self.Content and self.Content.OwnerPanel and self.Content.Target then
    self.Content.OwnerPanel:OnSelectItem(self, self.Content.Target)
  end
end

return M
