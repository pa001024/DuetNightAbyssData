require("UnLua")
local M = Class({
  "BluePrints.UI.BP_UIState_C"
})
local TeleportActionName = "Recovery"
local TeleportRequestCD = 1
local HookStopDuration = 1
local TeleportConfirmDialogId = 100267
local GotoConfirmLockCheckInterval = 0.1
local GotoConfirmLockMaxDuration = 3
local GotoConfirmLockTimerKey = "RiftToastWarningGotoConfirmLock"
local DeliveryPendingCheckInterval = 0.1
local DeliveryPendingTimeout = 3
local DeliveryPendingTimerKey = "RiftToastWarningDeliveryPending"
local AlarmSoundEvent = "event:/ui/common/toast_warning_pre"
local TextSoundEvent = "event:/ui/common/toast_warning"
local AlarmSoundTimes = {
  0,
  1.583,
  2.867
}
local TextSoundDelay = 2.85
local AlarmSoundTimerKeyPrefix = "RiftToastWarningAlarmSound"
local TextSoundTimerKey = "RiftToastWarningTextSound"

function M:Initialize(Initializer)
  self._bIsClosing = false
  self.bTeleportRequesting = false
  self.bGotoConfirmLock = false
end

function M:OnLoaded(...)
  M.Super.OnLoaded(self, ...)
  self.bTeleportRequesting = false
  self:ClearGotoConfirmLock()
  self:RemoveTimer(DeliveryPendingTimerKey)
  self:SetGotoBtnEnable(true)
  if self.Text_Toast then
    self.Text_Toast:SetText(GText("UI_Rift_BossAppearTip"))
  end
  self:SetDecorateHitTestInvisible()
  self:ListenForInputAction(TeleportActionName, EInputEvent.IE_Pressed, false, {
    self,
    self.OnTeleportRequest
  })
  self:RefreshKeyInfo(self:GetCurInputType())
  if self.In then
    self:PlayAnimation(self.In)
    self:PlayInSound()
  end
end

function M:PlayInSound()
  self:StopInSound()
  AudioManager(self):PlayUISound(self, AlarmSoundEvent, nil, nil)
  for Index = 2, #AlarmSoundTimes do
    self:AddTimer(AlarmSoundTimes[Index], function()
      if not IsValid(self) then
        return
      end
      AudioManager(self):PlayUISound(self, AlarmSoundEvent, nil, nil)
    end, false, 0, AlarmSoundTimerKeyPrefix .. Index)
  end
  self:AddTimer(TextSoundDelay, function()
    if not IsValid(self) then
      return
    end
    AudioManager(self):PlayUISound(self, TextSoundEvent, nil, nil)
  end, false, 0, TextSoundTimerKey)
end

function M:StopInSound()
  for Index = 2, #AlarmSoundTimes do
    self:RemoveTimer(AlarmSoundTimerKeyPrefix .. Index)
  end
  self:RemoveTimer(TextSoundTimerKey)
end

function M:Destruct()
  self:StopListeningForInputAction(TeleportActionName, EInputEvent.IE_Pressed)
  self:StopInSound()
  self:ClearGotoConfirmLock()
  self:RemoveTimer(DeliveryPendingTimerKey)
  if IsValid(self.GameInputModeSubsystem) then
    self.GameInputModeSubsystem.OnInputMethodChanged:Remove(self, self.OnUpdateUIStyleByInputTypeChange)
  end
end

function M:SetDecorateHitTestInvisible()
  local PanelToast = self.Panel_Toast
  if not IsValid(PanelToast) then
    return
  end
  local Root = PanelToast:GetParent()
  if not IsValid(Root) or not Root.GetChildrenCount then
    return
  end
  for Index = 0, Root:GetChildrenCount() - 1 do
    local Child = Root:GetChildAt(Index)
    if IsValid(Child) and Child:GetName() == "Panel_Alarm" then
      Child:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
      return
    end
  end
end

function M:AddInputMethodChangedListen()
  if not self.GameInputModeSubsystem then
    self.GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
  end
  if not IsValid(self.GameInputModeSubsystem) then
    return
  end
  self.GameInputModeSubsystem.OnInputMethodChanged:Remove(self, self.OnUpdateUIStyleByInputTypeChange)
  self.GameInputModeSubsystem.OnInputMethodChanged:Add(self, self.OnUpdateUIStyleByInputTypeChange)
end

function M:OnUpdateUIStyleByInputTypeChange(CurInputType, CurGamepadName)
  self:RefreshKeyInfo(CurInputType)
end

function M:GetCurInputType()
  if not self.GameInputModeSubsystem then
    self.GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
  end
  if IsValid(self.GameInputModeSubsystem) then
    return self.GameInputModeSubsystem:GetCurrentInputType()
  end
  return ECommonInputType.MouseAndKeyboard
end

function M:RefreshKeyInfo(CurInputType)
  if CommonUtils.GetDeviceTypeByPlatformName(self) ~= "PC" then
    if IsValid(self.WS_Type) then
      self.WS_Type:SetActiveWidgetIndex(1)
    end
    self:BindBtnGotoClick()
    return
  end
  if IsValid(self.WS_Type) then
    self.WS_Type:SetActiveWidgetIndex(0)
  end
  local KeyGoto = self.Key_Goto
  if not IsValid(KeyGoto) then
    return
  end
  if KeyGoto.Key then
    KeyGoto.Key:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  local KeyInfo
  if CurInputType == ECommonInputType.Gamepad then
    local IconList = UIUtils.GetIconListByActionName(TeleportActionName)
    if not IconList or not IconList[1] then
      DebugPrint("Error RiftToastWarning: 手柄键位图标缺失 Recovery")
      return
    end
    KeyInfo = {
      Type = "Img",
      ImgShortPath = IconList[1]
    }
  else
    KeyInfo = {
      Type = "Text",
      Text = CommonUtils:GetActionMappingKeyName(TeleportActionName)
    }
  end
  KeyGoto:CreateCommonKey({
    KeyInfoList = {KeyInfo},
    Desc = GText("UI_Controller_Go"),
    bLongPress = false,
    bButton = true,
    bEnableEvent = true
  })
  KeyGoto:AddExecuteLogic(self, self.OnTeleportRequest)
end

function M:BindBtnGotoClick()
  local BtnGoto = self.Btn_Goto
  if not IsValid(BtnGoto) then
    return
  end
  BtnGoto:SetText(GText("UI_Controller_Go"))
  BtnGoto:BindSingleEventOnClicked(self, self.OnMobileGotoClicked)
end

function M:OnMobileGotoClicked()
  if self._bIsClosing then
    return
  end
  if self.bGotoConfirmLock or UIManager(self):GetUIObj("CommonDialog") then
    return
  end
  self.bGotoConfirmLock = true
  self:StartGotoConfirmLockWatch()
  local CommonDialogParams = {
    RightCallbackFunction = function()
      self:OnTeleportRequest()
    end,
    LeftCallbackFunction = nil,
    CloseBtnCallbackFunction = nil,
    AutoFocus = true
  }
  UIManager(self):ShowCommonPopupUI(TeleportConfirmDialogId, CommonDialogParams, self)
end

function M:StartGotoConfirmLockWatch()
  local StartTime = UE4.UKismetSystemLibrary.GetGameTimeInSeconds(self) or 0
  self:AddTimer(GotoConfirmLockCheckInterval, function()
    if not IsValid(self) then
      return
    end
    local Now = UE4.UKismetSystemLibrary.GetGameTimeInSeconds(self) or 0
    if UIManager(self):GetUIObj("CommonDialog") or Now - StartTime >= GotoConfirmLockMaxDuration then
      self:ClearGotoConfirmLock()
    end
  end, true, 0, GotoConfirmLockTimerKey)
end

function M:ClearGotoConfirmLock()
  self.bGotoConfirmLock = false
  self:RemoveTimer(GotoConfirmLockTimerKey)
end

function M:OnTeleportRequest()
  if self._bIsClosing or self.bTeleportRequesting then
    return
  end
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if not IsValid(Player) or not Player.RPCComponent then
    return
  end
  self.bTeleportRequesting = true
  self:AddTimer(TeleportRequestCD, function()
    if IsValid(self) then
      self.bTeleportRequesting = false
    end
  end)
  local GameStateObj = GameState(self)
  if GameStateObj then
    GameStateObj.ShouldStopHookInDungeonDelivery = true
    self:AddTimer(HookStopDuration, function()
      if IsValid(GameStateObj) then
        GameStateObj.ShouldStopHookInDungeonDelivery = false
      end
    end)
  end
  Player.RPCComponent:NotifyServerStartDelivery()
  self:SetGotoBtnEnable(false)
  self:StartDeliveryPendingWatch()
  DebugPrint("RiftToastWarning: 短按发起传送")
end

function M:SetGotoBtnEnable(bEnable)
  if CommonUtils.GetDeviceTypeByPlatformName(self) == "PC" then
    return
  end
  local BtnGoto = self.Btn_Goto
  if not IsValid(BtnGoto) or not BtnGoto.ForbidBtn then
    return
  end
  BtnGoto:ForbidBtn(not bEnable)
end

function M:StartDeliveryPendingWatch()
  self:RemoveTimer(DeliveryPendingTimerKey)
  local StartTime = UE4.UKismetSystemLibrary.GetGameTimeInSeconds(self) or 0
  self:AddTimer(DeliveryPendingCheckInterval, function()
    if not IsValid(self) then
      return
    end
    local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
    if IsValid(Player) and Player.DungeonDeliveryTakeoffTag then
      self:RemoveTimer(DeliveryPendingTimerKey)
      return
    end
    local Now = UE4.UKismetSystemLibrary.GetGameTimeInSeconds(self) or 0
    if Now - StartTime >= DeliveryPendingTimeout then
      self:RemoveTimer(DeliveryPendingTimerKey)
      self:SetGotoBtnEnable(true)
    end
  end, true, 0, DeliveryPendingTimerKey)
end

function M:Close()
  if self._bIsClosing then
    return
  end
  self._bIsClosing = true
  self.IsBeginToClose = true
  self:StopListeningForInputAction(TeleportActionName, EInputEvent.IE_Pressed)
  self:StopInSound()
  if self.In then
    self:StopAnimation(self.In)
  end
  if self.Out then
    self:UnbindAllFromAnimationFinished(self.Out)
    self:BindToAnimationFinished(self.Out, {
      self,
      self.RealClose
    })
    self:PlayAnimation(self.Out)
    return
  end
  self:RealClose()
end

function M:ReloadWhileClosing(...)
  if not self._bIsClosing then
    return
  end
  self._bIsClosing = false
  self.IsBeginToClose = false
  if self.Out then
    self:UnbindAllFromAnimationFinished(self.Out)
    self:StopAnimation(self.Out)
  end
  self:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self:StopListeningForInputAction(TeleportActionName, EInputEvent.IE_Pressed)
  self:OnLoaded(...)
end

return M
