require("UnLua")
local DNASeasonTierCommon = require("BluePrints.UI.WBP.DNASeasonTier.Common.DNASeasonTierCommon")
local EntryClickSoundEvent = "event:/ui/common/special_content_01_click"
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local OverlayAnimMap = {
  Used = "Used",
  Selected = "Click",
  Pressed = "Press",
  Hovered = "Hover"
}
local PointerStates = {Hovered = true, Pressed = true}
local DirectSelectStates = {
  Idle = true,
  Hovered = true,
  Pressed = true
}
local InstantPlaybackSpeed = 1000

function M:Initialize(Initializer)
  self.Content = nil
  self.TierId = nil
  self.State = nil
  self.IsSelected = false
  self.IsUsed = false
  self.bLocked = false
  self.bLockApplied = nil
  self.bHovered = false
  self.bPressed = false
  self.bSnapPose = false
  self.EffectAnim = nil
  self.CurrentLevelAnim = nil
  self.bButtonBound = false
  self.bAnimEventBound = false
  self.TierIconPath = nil
end

function M:OnListItemObjectSet(Content)
  if self.Content and self.Content ~= Content and self.Content.Entry == self then
    self.Content.Entry = nil
  end
  self.Content = Content
  self.TierId = Content and Content.TierId or nil
  if Content then
    Content.Entry = self
  end
  self.State = nil
  self.bLockApplied = nil
  self.bHovered = false
  self.bPressed = false
  self.bSnapPose = not Content or not Content.bPlaySelectOnBind
  if Content then
    Content.bPlaySelectOnBind = nil
  end
  self:BindButton()
  self:BindAnimationEvents()
  self:PlayLevelAnimation()
  self:Refresh()
  self:FlushAnimations()
end

function M:BP_OnEntryReleased()
  if self.Content and self.Content.Entry == self then
    self.Content.Entry = nil
  end
  self.Content = nil
end

function M:PlayLevelAnimation()
  local TierLevel = DNASeasonTierCommon.GetTierLevel(self.TierId)
  if not TierLevel then
    return
  end
  local Anim = self["Lv" .. TierLevel]
  if not IsValid(Anim) then
    return
  end
  if self.CurrentLevelAnim == Anim then
    return
  end
  if IsValid(self.CurrentLevelAnim) then
    self:StopAnimation(self.CurrentLevelAnim)
  end
  self.CurrentLevelAnim = Anim
  self:PlayAnimation(Anim)
end

function M:Refresh()
  if self.Content then
    self.IsSelected = self.Content.IsSelected == true
    self.IsUsed = true == self.Content.IsUsed
  end
  self.bLocked = DNASeasonTierCommon.IsTierLocked(self.TierId)
  self:RefreshContent()
  self:RefreshLockAnimation()
  self:RefreshState()
end

function M:CalcState()
  if self.IsUsed then
    return "Used"
  end
  if self.IsSelected then
    return "Selected"
  end
  if self.bPressed then
    return "Pressed"
  end
  if self.bHovered then
    return "Hovered"
  end
  return "Idle"
end

function M:RefreshState()
  if self.IsUsed or self.IsSelected then
    self.bHovered = false
    self.bPressed = false
  end
  self:ApplyState(self:CalcState())
end

function M:ApplyState(NewState)
  local PrevState = self.State
  if PrevState == NewState then
    return
  end
  self.State = NewState
  if self.EffectAnim and self.EffectAnim == self.Normal then
    return
  end
  if PointerStates[NewState] or "Selected" == NewState and DirectSelectStates[PrevState] then
    self:PlayOverlayAnimation()
  elseif "Idle" == NewState and PointerStates[PrevState] then
    if not self:PlayEffectAnimation(self.UnHover) then
      self:PlayResetAnimation()
    end
  else
    self:PlayResetAnimation()
  end
end

function M:RefreshLockAnimation()
  if self.bLockApplied == self.bLocked then
    return
  end
  local Anim = self.bLocked and self.Lock or self.Lock_Normal
  local OtherAnim = self.bLocked and self.Lock_Normal or self.Lock
  if not IsValid(Anim) then
    return
  end
  if IsValid(OtherAnim) then
    self:StopAnimation(OtherAnim)
  end
  self.bLockApplied = self.bLocked
  self:PlayAnimation(Anim)
end

function M:PlayEffectAnimation(Anim, PlaybackSpeed)
  if not IsValid(Anim) then
    return false
  end
  local OldAnim = self.EffectAnim
  self.EffectAnim = Anim
  if IsValid(OldAnim) and OldAnim ~= Anim then
    self:StopAnimation(OldAnim)
  end
  self:PlayAnimation(Anim, 0, 1, UE4.EUMGSequencePlayMode.Forward, PlaybackSpeed or 1)
  return true
end

function M:PlayResetAnimation()
  if not self:PlayEffectAnimation(self.Normal) then
    self:PlayOverlayAnimation()
  end
end

function M:PlayOverlayAnimation()
  local AnimName = OverlayAnimMap[self.State]
  local bSnapPose = self.bSnapPose
  self.bSnapPose = false
  if not AnimName then
    self.EffectAnim = nil
    return
  end
  local PlaybackSpeed
  if self.State == "Selected" and bSnapPose then
    PlaybackSpeed = InstantPlaybackSpeed
  end
  self:PlayEffectAnimation(self[AnimName], PlaybackSpeed)
end

function M:OnNormalFinished()
  if not IsValid(self) or self.EffectAnim ~= self.Normal then
    return
  end
  self.EffectAnim = nil
  self:PlayOverlayAnimation()
end

function M:OnUnHoverFinished()
  if not IsValid(self) or self.EffectAnim ~= self.UnHover then
    return
  end
  self.EffectAnim = nil
  self:PlayResetAnimation()
end

function M:BindAnimationEvents()
  if self.bAnimEventBound then
    return
  end
  if IsValid(self.Normal) then
    self:BindToAnimationFinished(self.Normal, {
      self,
      self.OnNormalFinished
    })
  end
  if IsValid(self.UnHover) then
    self:BindToAnimationFinished(self.UnHover, {
      self,
      self.OnUnHoverFinished
    })
  end
  self.bAnimEventBound = true
end

function M:UnbindAnimationEvents()
  if not self.bAnimEventBound then
    return
  end
  if IsValid(self.Normal) then
    self:UnbindAllFromAnimationFinished(self.Normal)
  end
  if IsValid(self.UnHover) then
    self:UnbindAllFromAnimationFinished(self.UnHover)
  end
  self.bAnimEventBound = false
end

function M:RefreshContent()
  local TierConfig = DNASeasonTierCommon.GetTierConfig(self.TierId)
  if IsValid(self.Image_Tier) then
    local IconPath = DNASeasonTierCommon.GetTierIconObjectPath(DNASeasonTierCommon.GetTierLevel(self.TierId))
    self.Image_Tier:SetVisibility(IconPath and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
    if IconPath and IconPath ~= self.TierIconPath then
      local Texture = LoadObject(IconPath)
      local Material = self.Image_Tier:GetDynamicMaterial()
      if Texture and Material then
        Material:SetTextureParameterValue("IconTex", Texture)
        self.TierIconPath = IconPath
      end
    elseif not IconPath then
      self.TierIconPath = nil
    end
  end
  local NameKey = TierConfig and TierConfig.Name or nil
  if IsValid(self.Text_Tier) then
    if type(NameKey) == "string" and "" ~= NameKey then
      self.Text_Tier:SetText(GText(NameKey))
    else
      self.Text_Tier:SetText("")
    end
  end
  local TierNumText
  if TierConfig and "string" == type(TierConfig.NameTier) and "" ~= TierConfig.NameTier then
    TierNumText = TierConfig.NameTier
  end
  if IsValid(self.Panel_TierNum) then
    self.Panel_TierNum:SetVisibility(TierNumText and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
  if IsValid(self.Text_Num) and TierNumText then
    self.Text_Num:SetText(TierNumText)
  end
end

function M:BindButton()
  if not IsValid(self.Btn_Click) or self.bButtonBound then
    return
  end
  self.Btn_Click.OnClicked:Add(self, self.OnClicked)
  self.Btn_Click.OnHovered:Add(self, self.OnHovered)
  self.Btn_Click.OnUnhovered:Add(self, self.OnUnhovered)
  self.Btn_Click.OnPressed:Add(self, self.OnPressed)
  self.Btn_Click.OnReleased:Add(self, self.OnReleased)
  self.bButtonBound = true
end

function M:UnbindButton()
  if not IsValid(self.Btn_Click) or not self.bButtonBound then
    return
  end
  self.Btn_Click.OnClicked:Remove(self, self.OnClicked)
  self.Btn_Click.OnHovered:Remove(self, self.OnHovered)
  self.Btn_Click.OnUnhovered:Remove(self, self.OnUnhovered)
  self.Btn_Click.OnPressed:Remove(self, self.OnPressed)
  self.Btn_Click.OnReleased:Remove(self, self.OnReleased)
  self.bButtonBound = false
end

function M:OnClicked()
  if not IsValid(self) or UIUtils.IsGamepadInput() then
    return
  end
  AudioManager(self):PlayUISound(self, EntryClickSoundEvent, nil, nil)
  local OwnerWidget = self.Content and self.Content.OwnerWidget or nil
  if not IsValid(OwnerWidget) or not OwnerWidget.SelectTier then
    return
  end
  OwnerWidget:SelectTier(self.TierId)
end

function M:CanPointerInteract()
  return IsValid(self) and not UIUtils.IsMobileInput() and not UIUtils.IsGamepadInput() and not self.IsUsed and not self.IsSelected
end

function M:OnHovered()
  if not self:CanPointerInteract() then
    return
  end
  self.bHovered = true
  self:RefreshState()
end

function M:OnUnhovered()
  if not self:CanPointerInteract() then
    return
  end
  self.bHovered = false
  self.bPressed = false
  self:RefreshState()
end

function M:OnPressed()
  if not self:CanPointerInteract() then
    return
  end
  self.bPressed = true
  self:RefreshState()
end

function M:OnReleased()
  if not self:CanPointerInteract() then
    return
  end
  self.bPressed = false
  self:RefreshState()
end

function M:OnAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  return UIUtils.Unhandled
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  if not UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    return UIUtils.Unhandled
  end
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if InKeyName == UIConst.GamePadKey.DPadLeft or InKeyName == UIConst.GamePadKey.DPadRight or InKeyName == UIConst.GamePadKey.LeftStickLeft or InKeyName == UIConst.GamePadKey.LeftStickRight then
    return UIUtils.Unhandled
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonBottom then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  local OwnerWidget = self.Content and self.Content.OwnerWidget or nil
  if not IsValid(OwnerWidget) or not OwnerWidget.HandleGamepadPreview then
    return UIUtils.Unhandled
  end
  if OwnerWidget:HandleGamepadPreview(InKeyName) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return UIUtils.Unhandled
end

function M:Destruct()
  self:UnbindButton()
  self:UnbindAnimationEvents()
  if self.Content and self.Content.Entry == self then
    self.Content.Entry = nil
  end
  self.Content = nil
  self.TierId = nil
  self.State = nil
  self.IsSelected = false
  self.IsUsed = false
  self.bLocked = false
  self.bLockApplied = nil
  self.bHovered = false
  self.bPressed = false
  self.bSnapPose = false
  self.EffectAnim = nil
  self.CurrentLevelAnim = nil
  self.TierIconPath = nil
end

return M
