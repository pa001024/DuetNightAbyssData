require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

local function ToRoman(PageIndex)
  local Roman = Const.RomanNum and Const.RomanNum[PageIndex]
  if type(Roman) == "string" and "" ~= Roman then
    return Roman
  end
  return tostring(PageIndex)
end

local function PlayTabAnimation(Widget, Animation, bSnapEnd)
  if not IsValid(Widget) then
    return
  end
  if Widget.Hover and Widget.Hover ~= Animation then
    Widget:StopAnimation(Widget.Hover)
  end
  if Widget.UnHover and Widget.UnHover ~= Animation then
    Widget:StopAnimation(Widget.UnHover)
  end
  if Widget.Press and Widget.Press ~= Animation then
    Widget:StopAnimation(Widget.Press)
  end
  if Widget.Click and Widget.Click ~= Animation then
    Widget:StopAnimation(Widget.Click)
  end
  if Widget.Click_Add and Widget.Click_Add ~= Animation then
    Widget:StopAnimation(Widget.Click_Add)
  end
  if Widget.Normal and Widget.Normal ~= Animation then
    Widget:StopAnimation(Widget.Normal)
  end
  if not Animation then
    return
  end
  if bSnapEnd then
    Widget:PlayAnimation(Animation, Animation:GetEndTime())
    return
  end
  Widget:PlayAnimation(Animation)
end

function M:Initialize(Initializer)
  self.Content, self.Bindings, self.bPlayClickForward = nil, {}, false
end

function M:OnListItemObjectSet(Content)
  self:UnbindTabInput()
  self.Content = Content
  Content.EntryWidget = self
  local Page = Content.Page
  local TypeIndex = 2
  if Page.bUnlocked then
    TypeIndex = 0
  elseif Page.bCanUnlock then
    TypeIndex = 1
  end
  local Switcher = SeasonBagUI.Get(self, "WS_Type")
  if IsValid(Switcher) and Switcher.SetActiveWidgetIndex then
    Switcher:SetActiveWidgetIndex(TypeIndex)
  end
  if Page.bUnlocked then
    SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Num"), ToRoman(Page.PageIndex))
  end
  if Page.bUnlocked or Page.bCanUnlock then
    SeasonBagUI.BindNamed(self, "Btn_Click", self.OnClick)
    self:BindTabMotion(SeasonBagUI.Get(self, "Btn_Click"))
  end
  self:ApplyTabMotion(self.bPlayClickForward == true)
  self.bPlayClickForward = false
end

function M:ApplyTabMotion(bFromClick)
  local Content = self.Content
  local Page = Content and Content.Page
  if Content and Content.IsSelected and Page and Page.bUnlocked then
    PlayTabAnimation(self, self.Click, not bFromClick)
    return
  end
  if Content and Content.IsSelected and Page and Page.bCanUnlock then
    PlayTabAnimation(self, self.Click_Add, not bFromClick)
    return
  end
  PlayTabAnimation(self, self.Normal, false)
end

function M:CanPreviewMotion()
  local Content = self.Content
  local Page = Content and Content.Page
  if not (IsValid(self) and IsValid(Content) and Page) or Content.IsSelected then
    return false
  end
  return Page.bUnlocked == true or true == Page.bCanUnlock
end

function M:BindTabMotion(Button)
  if not IsValid(Button) then
    return
  end
  Button.OnHovered:Add(self, self.OnHovered)
  Button.OnUnhovered:Add(self, self.OnUnhovered)
  Button.OnPressed:Add(self, self.OnPressed)
  Button.OnReleased:Add(self, self.OnReleased)
end

function M:UnbindTabInput()
  local Button = SeasonBagUI.Get(self, "Btn_Click")
  if IsValid(Button) then
    Button.OnHovered:Remove(self, self.OnHovered)
    Button.OnUnhovered:Remove(self, self.OnUnhovered)
    Button.OnPressed:Remove(self, self.OnPressed)
    Button.OnReleased:Remove(self, self.OnReleased)
  end
  SeasonBagUI.UnbindAll(self)
end

function M:OnHovered()
  if not IsValid(self) or UIUtils.IsMobileInput() or not self:CanPreviewMotion() then
    return
  end
  if self.Click and self:IsAnimationPlaying(self.Click) or self.Click_Add and self:IsAnimationPlaying(self.Click_Add) then
    return
  end
  PlayTabAnimation(self, self.Hover, false)
end

function M:OnUnhovered()
  if not IsValid(self) or UIUtils.IsMobileInput() or not self:CanPreviewMotion() then
    return
  end
  if self.Click and self:IsAnimationPlaying(self.Click) or self.Click_Add and self:IsAnimationPlaying(self.Click_Add) then
    return
  end
  PlayTabAnimation(self, self.UnHover, false)
end

function M:OnPressed()
  if not IsValid(self) or not self:CanPreviewMotion() then
    return
  end
  PlayTabAnimation(self, self.Press, false)
end

function M:OnReleased()
  if not IsValid(self) or not self:CanPreviewMotion() then
    return
  end
  PlayTabAnimation(self, self.Normal, false)
end

function M:OnClick()
  if not IsValid(self) or not IsValid(self.Content) then
    return
  end
  local Page = self.Content.Page
  local OwnerPanel = self.Content.OwnerPanel
  local bClickable = nil ~= Page and (Page.bUnlocked == true or true == Page.bCanUnlock)
  self.bPlayClickForward = bClickable and true ~= self.Content.IsSelected
  if IsValid(OwnerPanel) then
    OwnerPanel:OnStashPage(Page)
  end
  if not IsValid(self.Content) or true ~= self.Content.IsSelected then
    self.bPlayClickForward = false
  end
end

function M:Destruct()
  self:UnbindTabInput()
  self.Content, self.Bindings, self.bPlayClickForward = nil, nil, nil
end

return M
