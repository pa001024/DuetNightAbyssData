require("UnLua")
local string_format = string.format
local GText = _ENV.GText
local STATE_NORMAL = "Normal"
local STATE_HOVER = "Hover"
local STATE_PRESS = "Press"
local STATE_CLICK = "Click"
local STATE_UNHOVER = "UnHover"
local STATE_SELECT = "Select"
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C"
})

function M:Initialize(Initializer)
  self.FloorId = nil
  self.Floor = nil
  self.Parent = nil
  self.FloorContent = nil
  self.bBaseCaptured = false
  self.TierTextVisibility = nil
  self.bSelected = false
  self.bHovered = false
  self.bPressed = false
  self.bClickPlaying = false
  self.ClickLockEndTime = 0
  self.bBGNeedRestore = false
  self.BGRestoreAnim = nil
  self.bUpdatingState = false
  self.bSelectAnimForced = false
  self.CurStateAnim = nil
  self.CurStateName = nil
  self.bTierFloor = false
  self.TipLoopAnim = nil
  self.bTipShowing = nil
end

function M:Construct()
  self:BindInputTypeChangedEvent()
  if self.SetNavigationRuleBase then
    self:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Stop)
    self:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Stop)
  end
  self:CaptureBaseline()
  local Btn = self.Btn_Click
  if not IsValid(Btn) then
    DebugPrint("[SeasonAbyss][LevelItem] Btn_Click 无效，五态将无法播放")
    return
  end
  if Btn.OnClicked then
    Btn.OnClicked:Add(self, self.OnClicked)
  end
  if Btn.OnHovered then
    Btn.OnHovered:Add(self, self.OnHovered)
  end
  if Btn.OnUnhovered then
    Btn.OnUnhovered:Add(self, self.OnUnhovered)
  end
  if Btn.OnPressed then
    Btn.OnPressed:Add(self, self.OnPressed)
  end
  if Btn.OnReleased then
    Btn.OnReleased:Add(self, self.OnReleased)
  end
  self:BindStateAnimFinishedEvents()
  local AnimNames = {
    "Normal",
    "Hover",
    "Press",
    "Click",
    "UnHover",
    "Select",
    "Key_Normal",
    "Key_Hover",
    "Key_Press",
    "Key_Click",
    "Key_UnHover",
    "Key_Select"
  }
  local Missing = {}
  for _, Name in ipairs(AnimNames) do
    if not self:GetAnim(Name) then
      table.insert(Missing, Name)
    end
  end
  if #Missing > 0 then
    DebugPrint("[SeasonAbyss][LevelItem][Anim] 缺失状态动画:", table.concat(Missing, ","))
  end
end

function M:BindStateAnimFinishedEvents()
  for _, AnimSet in pairs(M.AnimSet) do
    for _, AnimName in pairs(AnimSet) do
      local Anim = self:GetAnim(AnimName)
      if Anim then
        self:BindToAnimationFinished(Anim, {
          self,
          self.OnStateAnimFinished
        })
      end
    end
  end
end

function M:BindInputTypeChangedEvent()
  if self.bInputTypeListenAdded then
    return
  end
  if not IsValid(self.GameInputModeSubsystem) then
    DebugPrint("[SeasonAbyss][LevelItem][Anim] GameInputModeSubsystem 无效，设备切换不会刷新动效", "Floor:", self.Floor)
    return
  end
  self.GameInputModeSubsystem.OnInputMethodChanged:Add(self, self.OnUpdateUIStyleByInputTypeChange)
  self.bInputTypeListenAdded = true
end

function M:UnbindInputTypeChangedEvent()
  if not self.bInputTypeListenAdded then
    return
  end
  self.bInputTypeListenAdded = false
  if IsValid(self.GameInputModeSubsystem) then
    self.GameInputModeSubsystem.OnInputMethodChanged:Remove(self, self.OnUpdateUIStyleByInputTypeChange)
  end
end

function M:OnListItemObjectSet(Content)
  self.FloorContent = Content
  if not Content then
    return
  end
  self:Init(Content)
  if Content.bSelected == true then
    self:SetSelect(true, true)
  end
end

function M:BP_OnEntryReleased()
  if self.StopAllAnimations then
    self:StopAllAnimations()
  end
  self.FloorContent = nil
  self.bSelected = false
  self.bSelectAnimForced = false
  self.bHovered = false
  self.bPressed = false
  self.bClickPlaying = false
  self.ClickLockEndTime = 0
  self.CurStateAnim = nil
  self.CurStateName = nil
  self.bTipShowing = nil
  self.TipLoopAnim = nil
end

function M:Init(Params)
  Params = Params or {}
  self.FloorId = Params.FloorId
  self.Floor = Params.Floor
  self.Parent = Params.Parent
  self.bSelected = false
  self.bSelectAnimForced = false
  self.bHovered = false
  self.bPressed = false
  self.bClickPlaying = false
  self.bTierFloor = Params.bTierFloor == true
  if self.Title_Level then
    self.Title_Level:SetText(string_format(GText("Raid_Season_Floor_UI_Floor"), self.Floor or 0))
  end
  if self.Text_Tier then
    if Params.TierText then
      self.Text_Tier:SetText(Params.TierText)
      self.TierTextVisibility = UIConst.VisibilityOp.SelfHitTestInvisible
    else
      self.Text_Tier:SetText("")
      self.TierTextVisibility = UIConst.VisibilityOp.Collapsed
    end
    self.Text_Tier:SetVisibility(self.TierTextVisibility)
  end
  if self.Icon_Finish then
    local bPassed = true == Params.bPassed
    self.Icon_Finish:SetVisibility(bPassed and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
  self:CaptureBaseline()
  self:PlayStateAnim(STATE_NORMAL)
  self:SetJumpTip(Params.JumpTipText)
  return self
end

M.AnimSet = {
  Normal = {
    [STATE_NORMAL] = "Normal",
    [STATE_HOVER] = "Hover",
    [STATE_PRESS] = "Press",
    [STATE_CLICK] = "Click",
    [STATE_UNHOVER] = "UnHover",
    [STATE_SELECT] = "Select"
  },
  Key = {
    [STATE_NORMAL] = "Key_Normal",
    [STATE_HOVER] = "Key_Hover",
    [STATE_PRESS] = "Key_Press",
    [STATE_CLICK] = "Key_Click",
    [STATE_UNHOVER] = "Key_UnHover",
    [STATE_SELECT] = "Key_Select"
  }
}

function M:GetAnimSet()
  if self.bTierFloor then
    return M.AnimSet.Key
  end
  return M.AnimSet.Normal
end

M.TipLoopAnimName = "Loop"

function M:IsGamepadInput()
  return UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad
end

function M:IsListScrolling()
  local Parent = self.Parent
  if not Parent or not Parent.IsFloorListScrolling then
    return false
  end
  return Parent:IsFloorListScrolling() == true
end

function M:ApplyHoverStateAfterScroll(MousePos)
  if self:IsGamepadInput() then
    return
  end
  self.bPressed = false
  local bUnder = false
  if MousePos and self.GetCachedGeometry then
    bUnder = UE4.USlateBlueprintLibrary.IsUnderLocation(self:GetCachedGeometry(), MousePos) == true
  end
  self.bHovered = bUnder
  if self:IsSelectedFloor() then
    return
  end
  if bUnder then
    if self.CurStateName ~= STATE_HOVER then
      self:PlayStateAnim(STATE_HOVER)
    end
  elseif self.CurStateName == STATE_HOVER or self.CurStateName == STATE_UNHOVER then
    self:PlayStateAnim(STATE_NORMAL)
  end
end

function M:GetAnim(AnimName)
  self.AnimCache = self.AnimCache or {}
  local Cached = self.AnimCache[AnimName]
  if nil == Cached then
    Cached = false
    if self.GetAnimationByName then
      local Anim = self:GetAnimationByName(AnimName)
      if IsValid(Anim) then
        Cached = Anim
      end
    end
    if not Cached then
      local PropertyAnim = self[AnimName]
      if IsValid(PropertyAnim) then
        Cached = PropertyAnim
      end
    end
    self.AnimCache[AnimName] = Cached
  end
  if Cached then
    return Cached
  end
  return nil
end

M.AnimTargetNames = {
  "Main",
  "BG",
  "VX_Bg",
  "VX_Bg_1",
  "VX_Key",
  "VX_KeyWave2",
  "VX_KeySelect3",
  "Content",
  "Title_Level",
  "Text_Tier"
}

function M:CaptureBaseline()
  if self.bBaseCaptured then
    return
  end
  self.bBaseCaptured = true
  self.Baseline = {}
  for _, Name in ipairs(M.AnimTargetNames) do
    local Widget = self[Name]
    if IsValid(Widget) then
      local Snapshot = {
        Opacity = Widget.GetRenderOpacity and Widget:GetRenderOpacity() or nil,
        Visibility = Widget.GetVisibility and Widget:GetVisibility() or nil
      }
      if Widget.GetColorAndOpacity then
        Snapshot.Color = Widget:GetColorAndOpacity()
      end
      self.Baseline[Name] = Snapshot
    end
  end
end

function M:RestoreBaseline()
  if not self.Baseline then
    return
  end
  for Name, Snapshot in pairs(self.Baseline) do
    local Widget = self[Name]
    if IsValid(Widget) then
      if Snapshot.Opacity and Widget.SetRenderOpacity then
        Widget:SetRenderOpacity(Snapshot.Opacity)
      end
      if Snapshot.Visibility and Widget.SetVisibility then
        Widget:SetVisibility(Snapshot.Visibility)
      end
      if Snapshot.Color and Widget.SetColorAndOpacity then
        Widget:SetColorAndOpacity(Snapshot.Color)
      end
    end
  end
  if IsValid(self.Text_Tier) and self.TierTextVisibility ~= nil then
    self.Text_Tier:SetVisibility(self.TierTextVisibility)
  end
end

function M:ClearHoverMaterial()
  if not self.bBGNeedRestore then
    return
  end
  self.bBGNeedRestore = false
  local Anim = self.BGRestoreAnim
  self.BGRestoreAnim = nil
  if not IsValid(Anim) then
    local AnimName = self:GetAnimSet()[STATE_UNHOVER]
    Anim = AnimName and self:GetAnim(AnimName) or nil
  end
  if not IsValid(Anim) then
    return
  end
  local Length = Anim.GetEndTime and Anim:GetEndTime() or 0
  local StartAt = math.max(0, (Length or 0) - 0.01)
  local Ok, Err = pcall(function()
    self:PlayAnimation(Anim, StartAt, 1, EUMGSequencePlayMode.Forward, 1)
  end)
  if not Ok then
    DebugPrint("[SeasonAbyss][LevelItem][Brush] 快进清材质失败:", Err, "Floor:", self.Floor)
    return
  end
end

function M:PlayStateAnim(StateName)
  if self.bUpdatingState then
    return
  end
  local AnimName = self:GetAnimSet()[StateName]
  if not AnimName then
    return
  end
  local Anim = self:GetAnim(AnimName)
  if not Anim then
    if not self.bWarnedMissingAnim then
      self.bWarnedMissingAnim = true
      DebugPrint("[SeasonAbyss][LevelItem][Anim] 取不到状态动画:", AnimName)
    end
    return
  end
  if StateName == self.CurStateName and self.CurStateAnim == Anim and self:IsAnimationPlaying(Anim) then
    return
  end
  if self.bClickPlaying and StateName ~= STATE_NORMAL then
    local Now = UE4.UKismetSystemLibrary.GetGameTimeInSeconds(self)
    if not self.ClickLockEndTime or Now and Now >= self.ClickLockEndTime then
      self.bClickPlaying = false
    else
      return
    end
  end
  if self.bPressed and not self.bHovered then
    self.bPressed = false
  end
  if self.bPressed and self.bHovered and (StateName == STATE_HOVER or StateName == STATE_UNHOVER) then
    return
  end
  self.bUpdatingState = true
  local Ok, Err = pcall(function()
    if StateName == STATE_NORMAL or StateName == STATE_SELECT then
      self:StopAllAnimations()
      self:RestoreBaseline()
      self:ClearHoverMaterial()
    elseif IsValid(self.CurStateAnim) and self.CurStateAnim ~= Anim then
      self:StopAnimation(self.CurStateAnim)
    end
    self.CurStateAnim = Anim
    self.CurStateName = StateName
    self.bClickPlaying = StateName == STATE_CLICK
    if StateName == STATE_HOVER or StateName == STATE_PRESS then
      self.bBGNeedRestore = true
      local UnHoverAnimName = self:GetAnimSet()[STATE_UNHOVER]
      self.BGRestoreAnim = UnHoverAnimName and self:GetAnim(UnHoverAnimName) or nil
    end
    if StateName == STATE_CLICK then
      local Length = Anim.GetEndTime and Anim:GetEndTime() or 0.2
      local Now = UE4.UKismetSystemLibrary.GetGameTimeInSeconds(self) or 0
      self.ClickLockEndTime = Now + (Length or 0) + 0.05
    end
    self:PlayAnimation(Anim)
    self:PlayTipLoop()
  end)
  self.bUpdatingState = false
  if not Ok then
    DebugPrint("[SeasonAbyss][LevelItem][Anim] 异常:", StateName, Err)
  end
end

function M:OnStateAnimFinished()
  if not IsValid(self) or self.bUpdatingState then
    return
  end
  if self.bClickPlaying then
    local ClickName = self:GetAnimSet()[STATE_CLICK]
    local ClickAnim = ClickName and self:GetAnim(ClickName)
    if IsValid(ClickAnim) and self:IsAnimationPlaying(ClickAnim) then
      return
    end
  end
  local bWasClick = self.bClickPlaying
  self.bClickPlaying = false
  if bWasClick and self.bSelected then
    return
  end
  local Stable
  if self.bPressed then
    Stable = STATE_PRESS
  elseif self.bSelected then
    Stable = nil
  else
    Stable = self.bHovered and STATE_HOVER or STATE_NORMAL
  end
  if Stable and Stable ~= self.CurStateName then
    self:PlayStateAnim(Stable)
    return
  end
  if self.CurStateName == STATE_NORMAL and (not IsValid(self.CurStateAnim) or not self:IsAnimationPlaying(self.CurStateAnim)) then
    self:RestoreTextColorFromBaseline()
  end
end

function M:RestoreTextColorFromBaseline()
  if not self.Baseline then
    return
  end
  for _, Name in ipairs({
    "Title_Level",
    "Text_Tier"
  }) do
    local Snapshot = self.Baseline[Name]
    local Widget = self[Name]
    if Snapshot and Snapshot.Color and IsValid(Widget) and Widget.SetColorAndOpacity then
      Widget:SetColorAndOpacity(Snapshot.Color)
    end
  end
end

function M:OnUpdateUIStyleByInputTypeChange(CurInputType, CurGamepadName)
  local bGamepad = CurInputType == ECommonInputType.Gamepad
  self.bPressed = false
  if self.bClickPlaying then
    self.ClickLockEndTime = 0
  end
  if bGamepad then
    self.bHovered = false
    if self.bSelected then
      self:PlayStateAnim(STATE_SELECT)
    elseif self.CurStateName == STATE_HOVER or self.CurStateName == STATE_UNHOVER then
      self:PlayStateAnim(STATE_NORMAL)
    end
  else
    self.bHovered = not self:IsHovered() and IsValid(self.Btn_Click) and self.Btn_Click:IsHovered()
    if self.bSelected then
      if not self.bSelectAnimForced then
        self:PlayStateAnim(STATE_NORMAL)
      end
    elseif self.bHovered then
      self:PlayStateAnim(STATE_HOVER)
    end
  end
end

function M:SetSelect(bSelected, bForceSelectAnim)
  if self.bSelected == bSelected then
    if bSelected and bForceSelectAnim then
      self:PlayStateAnim(STATE_SELECT)
    end
    return
  end
  self.bSelected = bSelected
  if bSelected then
    self:ClearHoverMaterial()
    self.bSelectAnimForced = true == bForceSelectAnim
    if self.bSelectAnimForced or self:IsGamepadInput() then
      self:PlayStateAnim(STATE_SELECT)
    end
  else
    self.bSelectAnimForced = false
    self:PlayStateAnim(self.bHovered and STATE_HOVER or STATE_NORMAL)
  end
end

function M:ResetStateAnim()
  self.bUpdatingState = true
  local Ok, Err = pcall(function()
    self:StopAllAnimations()
  end)
  self.bSelected = false
  self.bHovered = false
  self.bPressed = false
  self.bClickPlaying = false
  self.ClickLockEndTime = 0
  self.bSelectAnimForced = false
  self.CurStateAnim = nil
  self.CurStateName = nil
  self.bUpdatingState = false
  if not Ok then
    DebugPrint("[SeasonAbyss][LevelItem][Sel] ResetStateAnim 停动画异常:", Err, "Floor:", self.Floor)
  end
  self:PlayStateAnim(STATE_NORMAL)
end

function M:OnClicked()
  if self.Parent and self.Parent.OnClickFloorItem then
    self.Parent:OnClickFloorItem(self.FloorId, self)
  end
end

function M:OnAddedToFocusPath(InFocusEvent)
  if not self:IsGamepadInput() then
    return
  end
  local Parent = self.Parent
  if Parent and Parent.OnFloorFocused and self.FloorId then
    Parent:OnFloorFocused(self.FloorId)
  end
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  if not UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  local Parent = self.Parent
  if Parent and Parent.Handle_OnGamePadPreview then
    local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
    if Parent:Handle_OnGamePadPreview(InKeyName) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:SetJumpTip(Text)
  local bShow = type(Text) == "string" and "" ~= Text
  if IsValid(self.Text_Tip) then
    self.Text_Tip:SetText(bShow and Text or "")
  end
  local Show = UIConst.VisibilityOp.SelfHitTestInvisible
  local Hide = UIConst.VisibilityOp.Collapsed
  for _, Name in ipairs({
    "Content_Tip",
    "Panel_Tip",
    "BG_Tip"
  }) do
    local Widget = self[Name]
    if IsValid(Widget) then
      Widget:SetVisibility(bShow and Show or Hide)
    end
  end
  self.bTipShowing = bShow
  if bShow then
    self:PlayTipLoop()
  else
    self:StopTipLoop()
  end
end

function M:IsTipShowing()
  if self.bTipShowing ~= nil then
    return self.bTipShowing == true
  end
  local Tip = self.Content_Tip or self.Panel_Tip or self.BG_Tip
  if not IsValid(Tip) then
    return false
  end
  return Tip:GetVisibility() ~= UIConst.VisibilityOp.Collapsed
end

function M:PlayTipLoop()
  if not self:IsTipShowing() then
    return
  end
  local Anim = self:GetAnim(M.TipLoopAnimName)
  if not Anim then
    return
  end
  if self.TipLoopAnim == Anim and self:IsAnimationPlaying(Anim) then
    return
  end
  self.TipLoopAnim = Anim
  local Ok, Err = pcall(function()
    self:PlayAnimation(Anim, 0, 0, EUMGSequencePlayMode.Forward, 1)
  end)
  if not Ok then
    DebugPrint("[SeasonAbyss][LevelItem][Anim] Loop 播放异常:", Err, "Floor:", self.Floor)
  end
end

function M:StopTipLoop()
  local Anim = self.TipLoopAnim
  self.TipLoopAnim = nil
  if not IsValid(Anim) then
    return
  end
  if self:IsAnimationPlaying(Anim) then
    self:StopAnimation(Anim)
  end
end

function M:IsSelectedFloor()
  if self.bSelected then
    return true
  end
  local Parent = self.Parent
  if Parent and self.FloorId then
    local CurFloorId = Parent.CurSelectedFloorId or Parent.CurFloorId
    if nil ~= CurFloorId then
      return CurFloorId == self.FloorId
    end
  end
  return false
end

function M:IsPointerReallyInside(MyGeometry, MouseEvent)
  local Geo = MyGeometry
  if not Geo and self.GetCachedGeometry then
    Geo = self:GetCachedGeometry()
  end
  local Pos = MouseEvent and UE4.UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(MouseEvent) or nil
  if not Geo or not Pos then
    return true
  end
  return UE4.USlateBlueprintLibrary.IsUnderLocation(Geo, Pos) == true
end

function M:OnHovered()
  if self:IsGamepadInput() then
    return
  end
  self.bHovered = true
  if self:IsListScrolling() then
    return
  end
  if self:IsSelectedFloor() then
    return
  end
  self:PlayStateAnim(STATE_HOVER)
end

function M:OnUnhovered()
  if self:IsGamepadInput() then
    return
  end
  self.bHovered = false
  self.bPressed = false
  if self:IsListScrolling() then
    return
  end
  if self:IsSelectedFloor() then
    return
  end
  self:PlayStateAnim(STATE_UNHOVER)
end

function M:OnPressed()
  if self:IsGamepadInput() then
    return
  end
  if self:IsSelectedFloor() then
    return
  end
  self.bPressed = true
  if self:IsListScrolling() then
    return
  end
  self:PlayStateAnim(STATE_PRESS)
end

function M:OnReleased()
  if self:IsGamepadInput() then
    return
  end
  self.bPressed = false
  if self:IsSelectedFloor() then
    return
  end
  self:PlayStateAnim(STATE_CLICK)
end

function M:OnMouseEnter(MyGeometry, MouseEvent)
  if not self:IsGamepadInput() then
    if not self:IsPointerReallyInside(MyGeometry, MouseEvent) then
      return UE4.UWidgetBlueprintLibrary.Unhandled()
    end
    self.bHovered = true
    if not self:IsListScrolling() and not self:IsSelectedFloor() then
      self:PlayStateAnim(STATE_HOVER)
    end
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnMouseLeave(MouseEvent)
  if not self:IsGamepadInput() then
    self.bHovered = false
    self.bPressed = false
    if not self:IsListScrolling() and not self:IsSelectedFloor() then
      self:PlayStateAnim(STATE_UNHOVER)
    end
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnMouseButtonDown(MyGeometry, MouseEvent)
  local Key = MouseEvent and UE4.UKismetInputLibrary.PointerEvent_GetEffectingButton(MouseEvent)
  if not Key or Key.KeyName ~= "LeftMouseButton" then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  if not self:IsGamepadInput() then
    if self:IsSelectedFloor() then
      return UE4.UWidgetBlueprintLibrary.Unhandled()
    end
    self.bPressed = true
    self:PlayStateAnim(STATE_PRESS)
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnMouseButtonUp(MyGeometry, MouseEvent)
  local Key = MouseEvent and UE4.UKismetInputLibrary.PointerEvent_GetEffectingButton(MouseEvent)
  local bLeftUp = Key and Key.KeyName == "LeftMouseButton"
  local bPressedHere = self.bPressed
  self.bPressed = false
  if not bLeftUp or not bPressedHere then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  if not self:IsGamepadInput() and not self:IsSelectedFloor() then
    self:PlayStateAnim(STATE_CLICK)
  end
  self:OnClicked()
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:Destruct()
  if IsValid(self.Btn_Click) then
    self.Btn_Click.OnClicked:Remove(self, self.OnClicked)
    self.Btn_Click.OnHovered:Remove(self, self.OnHovered)
    self.Btn_Click.OnUnhovered:Remove(self, self.OnUnhovered)
    self.Btn_Click.OnPressed:Remove(self, self.OnPressed)
    self.Btn_Click.OnReleased:Remove(self, self.OnReleased)
  end
  self:UnbindInputTypeChangedEvent()
  self.CurStateAnim = nil
  self.CurStateName = nil
  self.TipLoopAnim = nil
  self.bTipShowing = nil
  self.FloorId = nil
  self.Floor = nil
  self.Parent = nil
  self.FloorContent = nil
  self.TierTextVisibility = nil
end

return M
