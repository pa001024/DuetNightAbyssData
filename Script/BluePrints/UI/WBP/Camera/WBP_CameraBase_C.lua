require("UnLua")
local EMCache = require("EMCache.EMCache")
local EDetectTargetMethods = {
  ProjectToScreen = 1,
  LineTrace = 2,
  ProjectToScreenAndLineTrace = 3
}
local M = Class("BluePrints.UI.BP_UIState_C")
M._components = {
  "BluePrints.UI.WBP.Camera.CameraParameterComponent"
}
local Rotation = FRotator()
local Position = FVector()
local HitResult = FHitResult()

function M:ReceiveEnterState(StackAction)
  M.Super.ReceiveEnterState(self, StackAction)
  if IsValid(self.ScreenshotWidget) and self.ScreenshotWidget:IsVisible() then
    self.ScreenshotWidget:SetFocus()
  end
end

function M:Construct()
  M.Super.Construct(self)
  self:InitConstValue()
  self.FocalLengthSlider:_SetExtraText(GText("UI_CameraSystem_CameraFocalLength"))
  local PlayerController = UE4.UGameplayStatics.GetPlayerController(self, 0)
  self.GuideLine:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(PlayerController)
  self.CameraIndexes = {
    1,
    2,
    3
  }
  self.Controller = self:GetOwningPlayer()
  self.Player = self.Controller:K2_GetPawn()
  self.ActorsToIgnore = TArray(AActor)
  self.ActorsToIgnore:Add(self.Player)
  self.CameraManager = self.Controller.PlayerCameraManager
  self.PlayerCapsuleRadius = self.Player.CapsuleComponent:GetScaledCapsuleRadius()
  self.CameraProbeSize = math.min(self.CameraProbeSize, self.PlayerCapsuleRadius - 0.1)
  self.PlayerCapsuleHalfHeight = self.Player.CapsuleComponent:GetScaledCapsuleHalfHeight()
  self.PlayerLocation = self.Player:K2_GetActorLocation()
  self.PlayerForward = self.Player:GetActorForwardVector()
  self:CreateCamera()
  self.TraceStartLocation = FVector(0, 0, 0)
  self.TraceStartLocation.X = self.PlayerLocation.X
  self.TraceStartLocation.Y = self.PlayerLocation.Y
  self.TraceStartLocation.Z = self.PlayerLocation.Z + self.PlayerCapsuleHalfHeight - self.PlayerCapsuleRadius
  self.Camera:SetMoveRange(self.PlayerLocation, self.CameraMoveMaxRang)
  self.CurCameraIndex = 0
  if self.FocalLengthSlider then
    self.FocalLengthSlider:BindEvents({
      EventObj = self,
      OnSliderChangedEvent = self.OnFocalLengthSliderValueChanged
    })
  end
  self.RollScrollMin = -180
  self.RollScrollMax = 180
  self.CameraTrans = {}
  self.Main:SetVisibility(UIConst.VisibilityOp.Visible)
  self.SoundFlags = {}
  self.SoundPaths = {
    Camera_Motor = "event:/ui/common/camera_move"
  }
  self.AudioManager = AudioManager(self)
  self.CurCharHiddenState = 0
  self.CharType = {
    Char = 1,
    Player = 2,
    NPC = 4,
    Monster = 8,
    Pet = 16,
    All = 31
  }
  self.bHasFoundTargets = false
  self.IsShotTargetSucceeded = false
  self.CloseCallback = nil
  self.ActorTickableStates = {}
  self.Btn_Parameter:BindEventOnClicked(self, self.ShowParameterWidget)
  self.Btn_Shoot:BindEventOnClicked(self, self.Screenshot)
  self.GameInputModeSubsystem:SetNavigateWidgetOpacity(0)
  GWorld.GameInstance:SetDynamicResolution("PhotoCameraMain", true)
end

function M:InitConstValue()
  local Data = DataMgr.GlobalConstant
  
  local function GetDataValue(DataRow)
    return DataRow and DataRow.ConstantValue
  end
  
  self.CameraMoveSpeedX = GetDataValue(Data.PhotoCameraForwardAdjustSpeed) or 20
  self.CameraMoveSpeedY = GetDataValue(Data.PhotoCameraHorizontalAdjustSpeed) or 20
  self.CameraMoveSpeedZ = GetDataValue(Data.PhotoCameraVerticalAdjustSpeed) or 20
  self.CameraMoveMaxRang = GetDataValue(Data.PhotoCamaraMoveMaxRange) or 1000
  self.CameraProbeSize = GetDataValue(Data.PhotoCameraSphereCollisionRadius) or 20
  self.YawSpeed = GetDataValue(Data.PhotoCameraYawPitchAdjustSpeed) or 1
  self.PitchSpeed = self.YawSpeed
  self.RollSpeed = GetDataValue(Data.PhotoCameraRollAdjustSpeed) or 1
  self.RollSpeed = self.RollSpeed + 0.01
  self.RotYawGamepadCoe = GetDataValue(Data.RotYawGamepadCoe) or 2.5
  self.RotPitchGamepadCoe = GetDataValue(Data.RotPitchGamepadCoe) or 2.5
  local V1 = FVector()
  V1.X = GetDataValue(Data.PhotoCameraPrefabCameraRelativeLocationX) or 0
  V1.Y = GetDataValue(Data.PhotoCameraPrefabCameraRelativeLocationY) or 20
  V1.Z = GetDataValue(Data.PhotoCameraPrefabCameraRelativeLocationZ) or 0
  self.FreeCameraOffset = V1
  local V2 = FVector()
  V2.X = GetDataValue(Data.PhotoCameraPrefabPortraitRelativeLocationX) or 0
  V2.Y = GetDataValue(Data.PhotoCameraPrefabPortraitRelativeLocationY) or 500
  V2.Z = GetDataValue(Data.PhotoCameraPrefabPortraitRelativeLocationZ) or 0
  self.PortraitCameraOffset = V2
  self.MaxFocalLength = GetDataValue(Data.PhotoCameraMaxFocalLength) or 100
  self.MinFocalLength = GetDataValue(Data.PhotoCameraMinFocalLength) or 1
  self.FocalLengthSpeed = GetDataValue(Data.PhotoCameraFocalLengthAdjustSpeed) or 10
end

function M:InitUIInfo(Name, IsInUIMode, EventList, Params)
  M.Super.InitUIInfo(self, Name, IsInUIMode, EventList, Params)
  USequenceFunctionLibrary.SetViewTarget(self:GetOwningPlayer(), self.Camera)
  AudioManager(self):PlayUISound(self, "event:/ui/common/camera_frame_in", "Camera_Opened", nil)
  self.InitParams = Params or nil
  if self.InitParams ~= nil then
    EventManager:FireEvent(EventID.OnInitScreenshotParams, self.InitParams)
    self:SetInitParams(self.InitParams)
  else
    self.InitParams = {}
    EventManager:FireEvent(EventID.OnInitScreenshotParams, self.InitParams)
    self:SetInitParams(self.InitParams)
    local CurGamePause = UE4.UGameplayStatics.IsGamePaused(self)
    if CurGamePause then
    else
    end
    self:UISetGamePaused(self.WidgetName or self.ConfigName, CurGamePause)
  end
  if self.InitParams.IsAprilFoolsDayActivity then
    local FoolsDaySubsystem = USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self, UFoolsDaySubsystem)
    if FoolsDaySubsystem then
      FoolsDaySubsystem:OnCameraPanelOpened(self.InitParams.AFDTransformID)
    end
  end
  self.Main:SetVisibility(UIConst.VisibilityOp.Visible)
  self:BlockAllUIInput(true, "SP_DisplayOnly")
  self:ResetCamera()
  self.bHasAnyOperation = false
  self.PlayerController = self:GetOwningPlayer()
  self:SaveAndSetNPCTickableState()
  if self.Camera then
    local HitResults = TArray(FHitResult)
    UE4.UKismetSystemLibrary.SphereTraceMulti(self.Camera, self.Camera:K2_GetActorLocation(), self.Camera:K2_GetActorLocation(), self.CameraMoveMaxRang, UE4.ETraceTypeQuery.TraceOverlap, false, nil, EDrawDebugTrace.None, HitResults, true)
    self.bNeedUpdateLODCharacterOnce = true
    self.NeedUpdateLODCharacter = {}
    for _, value in pairs(HitResults) do
      if nil ~= value.Actor and nil ~= value.Actor.IsCharacter and value.Actor:IsCharacter() and not table.findValue(self.NeedUpdateLODCharacter, value.Actor) then
        self.NeedUpdateLODCharacter[#self.NeedUpdateLODCharacter + 1] = value.Actor
      end
    end
  end
end

function M:SetInitParams(Params)
  self.InitFocalLength = Params.FocalLength
  self.TargetPointNames = Params.TargetPointNames
  self.Text_TargetFound = Params.Text_TargetFound
  self.Text_TargetNotFound = Params.Text_TargetNotFound
  self.LookAtTargetName = Params.LookAtTargetName
  self.DetectTargetMethod = Params.DetectTargetMethod or EDetectTargetMethods.ProjectToScreen
  self.TargetActors = nil
  if self.TargetPointNames then
    self.TargetActors = {}
    local GameState = UE4.UGameplayStatics.GetGameState(self)
    if GameState then
      for key, value in pairs(self.TargetPointNames) do
        self.TargetActors[value] = GameState:GetTargetPoint(value) or GameState.StaticCreatorStringNameMap:FindRef(value)
      end
      self.InitLookAtTarget = GameState:GetTargetPoint(self.LookAtTargetName) or GameState.StaticCreatorStringNameMap:FindRef(self.LookAtTargetName)
    end
  end
  if Params.TargetActors then
    self.TargetActors = self.TargetActors or {}
    for key, value in pairs(Params.TargetActors) do
      self.TargetActors[key] = value
    end
  end
  if self.TargetActors and next(self.TargetActors) and not Params.IsLargeRange then
    self.FindTarget.Panel_FindTarget:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
    self.FindTarget.Border_FindTarget:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
    self.FindTarget:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
  else
    self.FindTarget.Panel_FindTarget:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.FindTarget.Border_FindTarget:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.FindTarget:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  self.FindTarget.Panel_FailToast:SetVisibility(UIConst.VisibilityOp.Visible)
  self.FindTarget.Panel_SuccessToast:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.FindTarget.Text_LostTarget:SetText(self.Text_TargetNotFound)
  self.bHasFoundTargets = false
  if Params.IsAprilFoolsDayActivity then
    self.bFindTargetEveryFrame = false
  else
    self.bFindTargetEveryFrame = true
  end
  self.CloseCallback = Params.CloseCallback
  self.OnShotTargetSuccess = Params.OnShotTargetSuccess
  self:ApplyStartHiddenParams(Params)
  if Params.LockHiddenList and #Params.LockHiddenList > 0 then
    for i = 1, #Params.LockHiddenList do
      if Params.LockHiddenList[i] then
        self:SetLockHiddenButton(Params.LockHiddenList[i], true)
      end
    end
  else
    self:SetLockAllHiddenButton(false)
  end
  local InitForcePaus = true
  if nil ~= Params and nil ~= Params.bForceGamePause then
    InitForcePaus = Params.bForceGamePause
  end
  self:NotifyGamePauseChange(InitForcePaus)
  self:SetLockGamePause(Params.bLockGamePause)
  self:SetLockCameraPos(Params.bLockCameraPos)
  if type(Params.StartPos) == "string" and Params.StartPos ~= "" then
    local OutConvertedVector, OutIsValid = UE4.UKismetStringLibrary.Conv_StringToVector(Params.StartPos)
    if OutIsValid then
      self.Camera:SetLocation(OutConvertedVector)
      self.Camera:SetRotation(self.Camera:K2_GetActorRotation())
      self.OriginalCameraTransform.Translation = self.Camera:K2_GetActorLocation()
      Params.bUseStartPos = true
    end
  end
  if "string" == type(Params.StartRotation) and "" ~= Params.StartRotation then
    local RotartionString = Params.StartRotation
    RotartionString = string.gsub(RotartionString, "[itchawol]", "")
    local OutConvertedRotator, OutIsValid = UE4.UKismetStringLibrary.Conv_StringToRotator(RotartionString)
    if OutIsValid then
      self.Camera:SetRotation(OutConvertedRotator)
      self.OriginalCameraTransform.Rotation = self.Camera:K2_GetActorRotation():ToQuat()
      Params.bUseStartRotation = true
    end
  end
  self.bDisableCustom = Params.bDisableCustom
  if self.bDisableCustom then
    self.Btn_Customize:SetVisibility(UIConst.VisibilityOp.Collapsed)
  else
    self.Btn_Customize:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  self.bDisableCameraParameter = Params.bDisableCameraParameter
  if self.bDisableCameraParameter then
    self.Btn_Parameter:SetVisibility(UIConst.VisibilityOp.Collapsed)
  else
    self.Btn_Parameter:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
end

function M:OnLoaded(...)
  M.Super.OnLoaded(self, ...)
  self:BlockAllUIInput(false)
  self.bHasAnyOperation = false
  self:AddDispatcher(EventID.OnTeamRecoveryStateChange, self, function(self, Eid, Type, PrevType)
    if Eid == self.Player:GetEid() then
      if Type == UE4.ETeamRecoveryState.Dying then
        self.IsNeedCloseWorldMenu = true
        self:Close()
      end
      local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
      local UIManager = GameInstance:GetGameUIManager()
      if UIManager then
        local AprilFoolDayHUD = UIManager:GetUI("AprilFoolDayHUD")
        if AprilFoolDayHUD then
          AprilFoolDayHUD.CloseByChild = true
        end
        local MenuWorld = UIManager:GetUI("MenuWorld")
        if MenuWorld then
          MenuWorld.CloseByChild = true
        end
      end
    end
  end)
  self:InitTaskInfo()
end

function M:InitTaskInfo()
  local CameraGameUtils = require("BluePrints.UI.WBP.Activity.PC.CameraGame.CameraGameUtils")
  if self.InitParams and self.InitParams.EventId and self.InitParams.EventId == CameraGameUtils.GetEventId() then
    if self.TaskBar then
      self.TaskBar:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    return
  end
  local ClientEventUtils = require("BluePrints.Common.ClientEvent.ClientEventUtils")
  local CurrentEvent = ClientEventUtils:GetCurrentDoingDynamicEvent()
  if CurrentEvent then
    local TaskPanel
    local UIManager = GWorld.GameInstance:GetGameUIManager()
    local BattleMainUI = UIManager:GetUIObj("BattleMain")
    if nil ~= BattleMainUI then
      TaskPanel = BattleMainUI.Pos_DynamicEvent:GetChildAt(0)
    end
    self.TaskBar.Text_TaskName:SetText(GText(CurrentEvent.DynamicQuestConfig.DynName))
    if nil ~= TaskPanel then
      self.TaskBar.Text_TaskContent:SetText(TaskPanel.Text_Describe:GetText())
    end
    self.TaskBar:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    self.TaskBar.Panel_Lock:SetVisibility(UIConst.VisibilityOp.Collapsed)
  else
    self.TaskBar:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function M:FlushCameraPausedLODMeshes()
  if not self.NeedPauseNextFrameMeshes then
    return
  end
  for _, Mesh in pairs(self.NeedPauseNextFrameMeshes) do
    if IsValid(Mesh) then
      Mesh:SetTickableWhenPaused(false)
      if Mesh:GetComponentTickInterval() > 0 then
        local bTickEnabled = Mesh:IsComponentTickEnabled()
        Mesh:SetComponentTickEnabled(false)
        if bTickEnabled then
          Mesh:SetComponentTickEnabled(true)
        end
      end
      if Mesh.GetOwner and Mesh:GetOwner() then
        DebugPrint(TXTTag, "Reset mesh tickable when gamepause, Character: " .. tostring(Mesh:GetOwner():GetName()) .. "ForcedLOD: " .. tostring(Mesh:GetForcedLOD()))
      end
    end
  end
  self.NeedPauseNextFrameMeshes = {}
end

function M:Tick(MyGeometry, InDeltaTime)
  if self.CameraManager then
    local CameraLocation = self.CameraManager:GetCameraLocation()
    Position.X = self.PlayerLocation.X
    Position.Y = self.PlayerLocation.Y
    Position.Z = self.PlayerLocation.Z
    local Dis2D = (CameraLocation.X - Position.X) ^ 2 + (CameraLocation.Y - Position.Y) ^ 2
    if Dis2D < self.PlayerCapsuleRadius * self.PlayerCapsuleRadius and CameraLocation.Z < Position.Z + self.PlayerCapsuleHalfHeight and CameraLocation.Z > Position.Z - self.PlayerCapsuleHalfHeight then
      if not self.Player.bHidden then
        self.Player:SetActorHideTag("CameraScreenshotTick", true)
      end
    elseif self.Player.bHidden and 0 == self.CharType.Char & self.CurCharHiddenState then
      self.Player:SetActorHideTag("CameraScreenshotTick", false)
    end
  end
  for key, value in pairs(self.SoundPaths) do
    if self.SoundFlags[key] then
      self:PlayMotorSound(key)
    elseif not self.SoundFlags[key] then
      self:PauseMotorSound(key)
    end
  end
  self:TickFindTargets()
  if UE4.UGameplayStatics.IsGamePaused(self) and self.NeedPauseNextFrameMeshes then
    self:FlushCameraPausedLODMeshes()
  end
  if UE4.UGameplayStatics.IsGamePaused(self) and self.NeedUpdateLODCharacter and #self.NeedUpdateLODCharacter > 0 and self.bNeedUpdateLODCharacterOnce then
    self.NeedPauseNextFrameMeshes = {}
    self.bNeedUpdateLODCharacterOnce = false
    local HighestLod = 0
    local PlatformName = UE4.UUIFunctionLibrary.GetDevicePlatformName(self)
    if string.lower(PlatformName) == CommonConst.CHANNEL_OS.ANDROID or string.lower(PlatformName) == CommonConst.CHANNEL_OS.IOS then
      HighestLod = 1
    end
    for _, Character in pairs(self.NeedUpdateLODCharacter) do
      if IsValid(Character) and Character.Mesh and Character.Mesh.SetTickableWhenPaused and Character.Mesh:GetForcedLOD() ~= HighestLod + 1 then
        Character.Mesh:SetForcedLOD(HighestLod + 1)
        Character.Mesh:SetTickableWhenPaused(true)
        self.NeedPauseNextFrameMeshes[#self.NeedPauseNextFrameMeshes + 1] = Character.Mesh
        DebugPrint("@gulinan Update LOD for Character: " .. tostring(Character:GetName()) .. " bChanged: " .. tostring(1))
      end
    end
  end
end

local function GetTargetLoc(Actor, TargetsLoc)
  if not TargetsLoc[Actor] then
    if Actor.AFDTransformStaticMeshComponent then
      TargetsLoc[Actor] = Actor.AFDTransformStaticMeshComponent:K2_GetComponentLocation()
    else
      TargetsLoc[Actor] = Actor:K2_GetActorLocation()
      if Actor.CapsuleComponent then
        TargetsLoc[Actor].Z = TargetsLoc[Actor].Z - Actor.CapsuleComponent:GetScaledCapsuleHalfHeight()
      end
    end
  end
  return TargetsLoc[Actor]
end

local ScreenPos = FVector2D()
local HitResult = FHitResult()

function M:TryFindTargets()
  if self.TargetActors == nil then
    return
  end
  self.bFindTarget = false
  local ContinueFindTarget = true
  local TargetsLoc = {}
  if 0 ~= EDetectTargetMethods.ProjectToScreen & self.DetectTargetMethod then
    local ViewPortScale = UWidgetLayoutLibrary.GetViewportScale(self)
    local RangeWidget = self.FindTarget.Border_FindTarget
    if self.InitParams.IsLargeRange then
      RangeWidget = self
    end
    local Geo = RangeWidget:GetTickSpaceGeometry()
    local LeftTop = USlateBlueprintLibrary.GetLocalTopLeft(Geo) * ViewPortScale
    local Size = USlateBlueprintLibrary.GetLocalSize(Geo) * ViewPortScale
    for key, value in pairs(self.TargetActors) do
      UGameplayStatics.ProjectWorldToScreen(self.PlayerController, GetTargetLoc(value, TargetsLoc), ScreenPos, false)
      if ScreenPos.X > LeftTop.X and ScreenPos.Y > LeftTop.Y and ScreenPos.X < LeftTop.X + Size.X and ScreenPos.Y < LeftTop.Y + Size.Y then
        self.bFindTarget = true
      else
        self.bFindTarget = false
        break
      end
    end
    ContinueFindTarget = self.bFindTarget
  end
  if ContinueFindTarget and 0 ~= EDetectTargetMethods.LineTrace & self.DetectTargetMethod and self.CameraManager then
    local CameraLocation = self.CameraManager:GetCameraLocation()
    for key, value in pairs(self.TargetActors) do
      local bHit = UE4.UKismetSystemLibrary.LineTraceSingle(self, CameraLocation, GetTargetLoc(value, TargetsLoc), 0, false, nil, 0, HitResult, true)
      if bHit and HitResult.Actor == value and not HitResult.Actor.bHidden then
        self.bFindTarget = true
      else
        self.bFindTarget = false
        break
      end
    end
  end
  if self.bFindTarget then
    if not self.bHasFoundTargets then
      self.FindTarget:StopAnimation(self.FindTarget.Out)
      self.FindTarget:PlayAnimation(self.FindTarget.In)
      self.FindTarget:StopAnimation(self.FindTarget.Fail_In)
      self.FindTarget:PlayAnimation(self.FindTarget.Success_In)
      self.FindTarget.Text_FindTarget:SetText(self.Text_TargetFound)
      self.FindTarget.Panel_FailToast:SetVisibility(UIConst.VisibilityOp.Collapsed)
      self.FindTarget.Panel_SuccessToast:SetVisibility(UIConst.VisibilityOp.Visible)
      self.bHasFoundTargets = true
      if self.InitParams.IsAprilFoolsDayActivity then
        self.bHasPlayedFoundSound = true
        self.bHasPlayedNotFoundSound = true
      end
      if not self.bHasPlayedFoundSound then
        AudioManager(self):PlayUISound(self, "event:/ui/common/task_target_detect", "Camera_Target_Found", nil)
        self.bHasPlayedFoundSound = true
        self.bHasPlayedNotFoundSound = false
      end
    end
  elseif self.bHasFoundTargets then
    self.FindTarget:StopAnimation(self.FindTarget.In)
    self.FindTarget:PlayAnimation(self.FindTarget.Out)
    self.FindTarget:StopAnimation(self.FindTarget.Success_In)
    self.FindTarget:PlayAnimation(self.FindTarget.Fail_In)
    self.FindTarget.Text_LostTarget:SetText(self.Text_TargetNotFound)
    self.FindTarget.Panel_FailToast:SetVisibility(UIConst.VisibilityOp.Visible)
    self.FindTarget.Panel_SuccessToast:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.bHasFoundTargets = false
    if nil ~= self.bHasPlayedFoundSound and not self.bHasPlayedNotFoundSound then
      AudioManager(self):PlayUISound(self, "event:/ui/common/task_target_lost", "Camera_Target_Not_Found", nil)
      self.bHasPlayedFoundSound = false
      self.bHasPlayedNotFoundSound = true
    end
  end
end

function M:TickFindTargets()
  if self.IsShotTargetSucceeded then
    return
  end
  if self.bFindTargetEveryFrame then
    self:TryFindTargets()
  end
end

function M:PlayMotorSound(key)
  if not self.AudioManager:IsSoundPlaying(self, key) then
    self.AudioManager:PlayUISound(self, self.SoundPaths[key], key, nil)
  end
  AudioManager(self):SetEventSoundParam(self, key, {drag = 1})
  self:RemoveTimer("DelayPauseMotorSound")
end

function M:PauseMotorSound(key)
  if not self:IsExistTimer("DelayPauseMotorSound") then
    self:AddTimer(0.1, function()
      if self.AudioManager:IsSoundPlaying(self, key) then
        AudioManager(self):SetEventSoundParam(self, key, {drag = 0})
      end
    end, false, 0, "DelayPauseMotorSound")
  end
end

function M:CreateCamera()
  self.OriginalCameraTransform = FTransform()
  local StartLocation = self.CameraManager:GetCameraLocation()
  local Diff = StartLocation - self.PlayerLocation
  if Diff:Size() >= self.CameraMoveMaxRang then
    Diff:Normalize()
    self.OriginalCameraTransform.Translation = self.PlayerLocation + Diff * self.CameraMoveMaxRang
  else
    self.OriginalCameraTransform.Translation = StartLocation
  end
  self.OriginalCameraTransform.Rotation = self.CameraManager:GetCameraRotation():ToQuat()
  self.Camera = self:GetWorld():SpawnActor(LoadClass("/Game/AssetDesign/Camera/BP_ScreenshotCamera.BP_ScreenshotCamera_C"), self.OriginalCameraTransform, UE4.ESpawnActorCollisionHandlingMethod.AdjustIfPossibleButAlwaysSpawn, nil, nil, nil)
  if not IsValid(self.Camera) then
    self:Close()
  end
  self.Camera.ProbeSize = self.CameraProbeSize
  self.Camera.LocationAlpha = 4
  self.Camera.RotationAlpha = 16
  self.Camera:SetActiveCamera(0)
end

function M:ToggleHideSelf()
  self.bSelfHidden = not self.bSelfHidden
  if self.bSelfHidden then
    AudioManager(self):PlayUISound(self, "event:/ui/common/camera_reset", "Camera_HideUI", nil)
    self:PlayAnimation(self.Hide_Out or self.Auto_Out)
    self.Main:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
  else
    UIUtils.PlayCommonBtnSe(self)
    self:PlayAnimation(self.Hide_In or self.Auto_In)
    self.Main:SetVisibility(UIConst.VisibilityOp.Visible)
  end
end

function M:OnHideRoleBtnClicked()
  self:OnHideBtnClickedImp(UIConst.PhotoCameraHiddenButton.Role, self.CharType.Char)
end

function M:OnHidePlayerBtnClicked()
  self:OnHideBtnClickedImp(UIConst.PhotoCameraHiddenButton.Player, self.CharType.Player)
end

function M:OnHideNPCBtnClicked()
  self:OnHideBtnClickedImp(UIConst.PhotoCameraHiddenButton.NPC, self.CharType.NPC)
end

function M:OnHideMonsterBtnClicked()
  self:OnHideBtnClickedImp(UIConst.PhotoCameraHiddenButton.Monster, self.CharType.Monster)
end

function M:OnHidePetBtnClicked()
  self:OnHideBtnClickedImp(UIConst.PhotoCameraHiddenButton.Pet, self.CharType.Pet)
end

function M:ApplyStartHiddenParams(Params)
  if not Params or not self.CharType then
    return
  end
  local HiddenState = self.CurCharHiddenState or 0
  if Params.bStartHiddenRole then
    HiddenState = HiddenState | self.CharType.Char
  end
  if Params.bStartHiddenPlayer then
    HiddenState = HiddenState | self.CharType.Player
  end
  if Params.bStartHiddenNPC then
    HiddenState = HiddenState | self.CharType.NPC
  end
  if Params.bStartHiddenMonster then
    HiddenState = HiddenState | self.CharType.Monster
  end
  if Params.bStartHiddenPet then
    HiddenState = HiddenState | self.CharType.Pet
  end
  if HiddenState == (self.CurCharHiddenState or 0) then
    return
  end
  self:SetCharHiddengState(HiddenState)
  for HiddenButtonType, CharacterType in pairs({
    [UIConst.PhotoCameraHiddenButton.Role] = self.CharType.Char,
    [UIConst.PhotoCameraHiddenButton.Player] = self.CharType.Player,
    [UIConst.PhotoCameraHiddenButton.NPC] = self.CharType.NPC,
    [UIConst.PhotoCameraHiddenButton.Monster] = self.CharType.Monster,
    [UIConst.PhotoCameraHiddenButton.Pet] = self.CharType.Pet
  }) do
    if self[HiddenButtonType] and self[HiddenButtonType].SetHiddenState then
      self[HiddenButtonType]:SetHiddenState(0 ~= CharacterType & self.CurCharHiddenState)
    end
  end
  self:UpdateCheckBox()
end

function M:OnHideBtnClickedImp(HiddenButtonType, CharacterType)
  local HiddenButton = self[HiddenButtonType]
  if HiddenButton and HiddenButton.bLocked then
    return
  end
  self:SetCharHiddengState(CharacterType ~ self.CurCharHiddenState)
  AudioManager(self):PlayUISound(self, "event:/ui/common/click", "Camera_HideCharacter", nil)
  if HiddenButton and HiddenButton.SetHiddenState then
    HiddenButton:SetHiddenState(0 ~= CharacterType & self.CurCharHiddenState)
  end
  self:UpdateCheckBox()
end

function M:SetCharHiddengState(CharHiddenState)
  self.bHasAnyOperation = true
  self:HideChar(CharHiddenState)
  self:HidePlayer(CharHiddenState)
  self:HideNPC(CharHiddenState)
  self:HideMonster(CharHiddenState)
  self:HidePet(CharHiddenState)
  self.CurCharHiddenState = CharHiddenState
end

function M:HideChar(HiddenState)
  if self.CharType.Char & HiddenState ~= self.CharType.Char & self.CurCharHiddenState then
    local bHide = 0 ~= self.CharType.Char & HiddenState
    self.Player:SetActorHideTag("CameraScreenshot", bHide)
    self.Player:HideAllEffectCreature("CameraScreenshot", bHide)
  end
end

function M:HidePlayer(HiddenState)
  if self.CharType.Player & HiddenState ~= self.CharType.Player & self.CurCharHiddenState then
    local bHide = 0 ~= self.CharType.Player & HiddenState
    local GameState = UE4.UGameplayStatics.GetGameState(self)
    local GamePlayers = GameState and GameState:GetAllOtherPlayers():ToTable()
    for Index, OtherPlayer in pairs(GamePlayers) do
      if OtherPlayer ~= self.Player and IsValid(OtherPlayer) then
        if OtherPlayer.SetActorHideTag then
          OtherPlayer:SetActorHideTag("CameraScreenshot", bHide)
        end
        if OtherPlayer.HideAllEffectCreature then
          OtherPlayer:HideAllEffectCreature("CameraScreenshot", bHide)
        end
      end
    end
  end
end

function M:HideNPC(HiddenState)
  if self.CharType.NPC & HiddenState ~= self.CharType.NPC & self.CurCharHiddenState then
    local bHide = 0 ~= self.CharType.NPC & HiddenState
    local GameInstance = GWorld.GameInstance
    local GameState = UE4.UGameplayStatics.GetGameState(GameInstance)
    if not GameState then
      return
    end
    local NpcMap = GameState.NpcMap:ToTable()
    for _, entity in pairs(NpcMap) do
      if IsValid(entity) then
        entity:SetActorHideTag("CameraScreenshot", bHide)
      end
    end
    local CustomNpcSet = GameState.CustomNpcSet:ToTable()
    for _, entity in pairs(CustomNpcSet) do
      if IsValid(entity) then
        entity:SetCustomNpcHideTag("CameraScreenshot", bHide)
      end
    end
    local PetsMap = GameState.PetCharacterMap:ToTable()
    for _, entity in pairs(PetsMap) do
      if IsValid(entity) then
        entity:SetActorHideTag("CameraScreenshot", bHide)
      end
    end
  end
end

function M:HideMonster(HiddenState)
  if self.CharType.Monster & HiddenState ~= self.CharType.Monster & self.CurCharHiddenState then
    local bHide = 0 ~= self.CharType.Monster & HiddenState
    local GameInstance = GWorld.GameInstance
    local GameState = UE4.UGameplayStatics.GetGameState(GameInstance)
    if not GameState then
      return
    end
    local Entities = GameState.MonsterMap:ToTable()
    for _, entity in pairs(Entities) do
      if entity.IsMonster and entity:IsMonster() then
        if entity.SetActorHideTag then
          entity:SetActorHideTag("CameraScreenshot", bHide)
        else
          entity:SetActorHiddenInGame(bHide)
        end
      end
    end
  end
end

function M:HidePet(HiddenState)
  if self.CharType.Pet & HiddenState ~= self.CharType.Pet & self.CurCharHiddenState then
    local bHide = 0 ~= self.CharType.Pet & HiddenState
    local BattlePet = self.Player:GetBattlePet()
    if BattlePet then
      BattlePet:HideBattlePet("CameraScreenshot", bHide)
    end
  end
end

function M:ResetCamera()
  AudioManager(self):PlayUISound(self, "event:/ui/common/camera_reset", "Camera_ResetCamera", nil)
  self.bHasAnyOperation = true
  if self.CurCameraIndex and self["ResetCamera" .. self.CurCameraIndex] then
    self["ResetCamera" .. self.CurCameraIndex](self)
  end
  self:ResetFocalLength()
end

function M:ResetCamera0()
  local OriRotation
  if self.InitParams.bUseStartRotation then
    OriRotation = UKismetMathLibrary.Quat_Rotator(self.OriginalCameraTransform.Rotation)
  elseif self.LookAtTargetName and self.TargetActors[self.LookAtTargetName] then
    local LookAtTarget = self.TargetActors[self.LookAtTargetName]
    OriRotation = UKismetMathLibrary.FindLookAtRotation(self.Camera:K2_GetActorLocation(), LookAtTarget:K2_GetActorLocation())
  elseif self.InitLookAtTarget then
    OriRotation = UKismetMathLibrary.FindLookAtRotation(self.Camera:K2_GetActorLocation(), self.InitLookAtTarget:K2_GetActorLocation())
  else
    OriRotation = UKismetMathLibrary.Quat_Rotator(self.OriginalCameraTransform.Rotation)
  end
  local OriLocation = self.OriginalCameraTransform.Translation
  Rotation.Roll = OriRotation.Roll
  Rotation.Pitch = OriRotation.Pitch
  Rotation.Yaw = OriRotation.Yaw
  self.Camera:SetRotation(Rotation)
  Position.X = OriLocation.X
  Position.Y = OriLocation.Y
  Position.Z = OriLocation.Z
  if self.InitParams.bUseStartPos then
    self.Camera:SetLocation(Position)
  else
    UKismetSystemLibrary.SphereTraceSingle(self, self.TraceStartLocation, Position, self.CameraProbeSize, UE4.ETraceTypeQuery.Camera, false, self.ActorsToIgnore, 0, HitResult, true)
    if HitResult.bBlockingHit then
      self.Camera:SetLocation(HitResult.Location)
    else
      self.Camera:SetLocation(Position)
    end
  end
end

function M:ResetCamera1()
  local StartLoc = self.TraceStartLocation
  local StartRot
  local DesiredLoc = FVector(0, 0, 0)
  if self.Player.Mesh then
    DesiredLoc = self.Player.Mesh:GetSocketLocation("Sight")
    StartRot = self.Player.Mesh:K2_GetComponentRotation()
  else
    StartRot = self.Player.CapsuleComponent:K2_GetComponentRotation()
    StartRot.Yaw = StartRot.Yaw - 90
  end
  local Forward = self.PlayerForward
  local LookAtRotation = UKismetMathLibrary.FindLookAtRotation(Forward + StartLoc, StartLoc)
  DesiredLoc = DesiredLoc + UKismetMathLibrary.GreaterGreater_VectorRotator(self.PortraitCameraOffset, StartRot)
  self.Camera:SetRotation(LookAtRotation)
  UKismetSystemLibrary.SphereTraceSingle(self, StartLoc, DesiredLoc, self.CameraProbeSize, UE4.ETraceTypeQuery.Camera, false, self.ActorsToIgnore, 0, HitResult, true)
  if HitResult.bBlockingHit then
    self.Camera:SetLocation(HitResult.Location)
  else
    self.Camera:SetLocation(DesiredLoc)
  end
end

function M:ResetCamera2()
  local StartLoc = self.TraceStartLocation
  local StartRot
  local DesiredLoc = FVector(0, 0, 0)
  if self.Player.Mesh then
    DesiredLoc = self.Player.Mesh:GetSocketLocation("Sight")
    StartRot = self.Player.Mesh:K2_GetComponentRotation()
  else
    StartRot = self.Player.CapsuleComponent:K2_GetComponentRotation()
    StartRot.Yaw = StartRot.Yaw - 90
  end
  local Forward = self.Player:GetActorForwardVector()
  local LookAtRotation = UKismetMathLibrary.FindLookAtRotation(StartLoc, Forward + StartLoc)
  DesiredLoc = DesiredLoc + UKismetMathLibrary.GreaterGreater_VectorRotator(self.FreeCameraOffset, StartRot)
  self.Camera:SetRotation(LookAtRotation)
  UKismetSystemLibrary.SphereTraceSingle(self, StartLoc, DesiredLoc, self.CameraProbeSize, UE4.ETraceTypeQuery.Camera, false, self.ActorsToIgnore, 0, HitResult, true)
  if HitResult.bBlockingHit then
    self.Camera:SetLocation(HitResult.Location, false, nil, false)
  else
    self.Camera:SetLocation(DesiredLoc, false, nil, false)
  end
end

function M:ResetFocalLength()
  if self.InitFocalLength then
    self.Camera.OriginalFocalLengths[1] = self.InitFocalLength
  end
  self.Camera:ResetFocalLength()
  if self.FocalLengthSlider then
    local MinFocalLength, MaxFocalLength = self.Camera:GetFocalLengthRange()
    if MinFocalLength < self.MinFocalLength then
      MinFocalLength = self.MinFocalLength
    end
    MaxFocalLength = self.MaxFocalLength
    self.SliderClickInterval = 1
    self.FocalLengthSlider:InitSliderValue(self.Camera:GetActiveCamera().CurrentFocalLength, MinFocalLength, MaxFocalLength, self.SliderClickInterval)
  end
end

function M:ChangeCamera(CameraIndex)
  self.bHasAnyOperation = true
  AudioManager(self):PlayUISound(self, "event:/ui/common/camera_mode_switch", "Camera_ChangeCamera", nil)
  if IsValid(self.Camera) then
    self.CameraTrans[self.CurCameraIndex + 1] = {
      Location = self.Camera:K2_GetActorLocation(),
      Rotation = self.Camera:K2_GetActorRotation()
    }
    self.CurCameraIndex = CameraIndex
    self.Camera:SetActiveCamera(CameraIndex)
    self.Camera:ApplySeparateTranslucencyForFocus()
    if not self.CameraTrans[CameraIndex + 1] then
      self:ResetCamera()
    else
      local TransInfo = self.CameraTrans[self.CurCameraIndex + 1]
      self.Camera:SetLocation(TransInfo.Location)
      self.Camera:SetRotation(TransInfo.Rotation)
      local CameraComponent = self.Camera:GetActiveCamera()
      self.FocalLengthSlider:SetSliderValue(CameraComponent.CurrentFocalLength)
    end
  end
end

function M:Screenshot()
  if self.bSelfHidden or self.Main:GetVisibility() ~= UIConst.VisibilityOp.Visible then
    return
  end
  self.bTakeAnyPhoto = true
  if not self.IsShotTargetSucceeded and not self.bFindTargetEveryFrame then
    self:TryFindTargets()
  end
  if not self.IsShotTargetSucceeded then
    self.IsShotTargetSucceeded = self.bHasFoundTargets
  end
  if self.IsShotTargetSucceeded then
    if not self.InitParams.IsAprilFoolsDayActivity then
      UIManager(self):ShowUITip("CommonTopTips", string.format(GText("UI_CameraSystem_QuestFinished_Default")))
    end
    self.FindTarget.Text_FindTarget:SetText(GText("UI_CameraSystem_QuestFinished_Default"))
    self.FindTarget.Panel_FailToast:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.FindTarget.Panel_SuccessToast:SetVisibility(UIConst.VisibilityOp.Visible)
    self.bHasFoundTargets = true
    if self.OnShotTargetSuccess then
      self.OnShotTargetSuccess()
    end
  end
  local CacheValue = EMCache:Get("ScreenQuality") or 1
  local GameUserSettings = UGameUserSettings.GetGameUserSettings()
  local ScreenResolution = GameUserSettings:GetScreenResolution()
  if ScreenResolution then
    DebugPrint("ScreenResolution get success")
  end
  DebugPrint("Current Screen Resolution: " .. ScreenResolution.X .. "x" .. ScreenResolution.Y)
  local DesktopResolution = GameUserSettings:GetDesktopResolution()
  DebugPrint("Current DesktopResolution: " .. DesktopResolution.X .. "x" .. DesktopResolution.Y)
  local AspectRatio = ScreenResolution.X / ScreenResolution.Y
  local Height = 1080
  local Width = math.floor(Height * AspectRatio)
  if Height > Width then
    Width = 1080
    Height = math.floor(Width / AspectRatio)
  end
  if self.bNeedCaptureActors then
    self:SetSceneCaptureComponent(self.Camera.SceneCaptureComponent2D)
  else
    self:SetSceneCaptureComponent(nil)
  end
  rawset(self, "bScreenshotProcessing", true)
  self:ScreenshotCPP(Width, Height, CacheValue)
end

function M:GetCameraComponent()
  return self.Camera:GetActiveCamera()
end

function M:BP_OnSceneCapturedTest(RT1, RT2)
end

function M:BP_OnScreenshotFinished(Image)
  rawset(self, "bScreenshotProcessing", false)
  if not IsValid(Image) then
    return
  end
  self:ShowScreenshotWidget(Image)
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar:ServerTargetFinish(CommonConst.TargetTakePhotoCount, -1, 1)
  end
  EventManager:FireEvent(EventID.OnScreenshotToken)
  HeroUSDKSubsystem(self):UploadTrackLog_Lua("camera_use")
end

function M:ShowScreenshotWidget(Image)
  if not IsValid(self.ScreenshotWidget) then
    if self.InitParams and self.InitParams.IsAprilFoolsDayActivity then
      self.ScreenshotWidget = UIManager(self):CreateWidget(UIConst.ScreenshotWidget_AprilFools)
    else
      self.ScreenshotWidget = UIManager(self):CreateWidget(UIConst.ScreenshotWidget)
    end
    self.Main:AddChild(self.ScreenshotWidget)
    local CanvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self.ScreenshotWidget)
    local Anchors = FAnchors()
    Anchors.Minimum = FVector2D(0, 0)
    Anchors.Maximum = FVector2D(1, 1)
    CanvasSlot:SetAnchors(Anchors)
    CanvasSlot:SetOffsets(FMargin(0, 0, 0, 0))
  end
  if IsValid(self.ScreenshotWidget) then
    local Params = {
      Image = Image,
      Parent = self,
      OnHiddenCallback = self.OnScreenshotWidgetHidden,
      EventId = self.InitParams.EventId,
      EventParams = self.InitParams.EventParams,
      bHasFoundTargets = self.bHasFoundTargets,
      bAprilFoolsDayActivity = self.InitParams.IsAprilFoolsDayActivity
    }
    self.ScreenshotWidget:Init(Params)
    self.bScreenshotWidgetShow = true
    self.ScreenshotWidget:SetFocus()
  end
end

function M:OnScreenshotWidgetHidden(bSaved)
  if bSaved then
    self.bHasAnyOperation = false
  end
  self.bScreenshotWidgetShow = false
  self:SetFocus()
  if self.InitParams and self.InitParams.IsAprilFoolsDayActivity then
    self.IsShotTargetSucceeded = false
  end
end

function M:MoveCamera(X, Y, Z)
  if self.bLockCameraPos then
    return
  end
  self.bHasAnyOperation = true
  X = X * self.CameraMoveSpeedX
  Y = Y * self.CameraMoveSpeedY
  Z = Z * self.CameraMoveSpeedZ
  self.Camera:Move(X, Y, Z, self.ActorsToIgnore)
end

function M:SetFocalLength(FocalLength)
  self.bHasAnyOperation = true
  local CameraComponent = self.Camera:GetActiveCamera()
  FocalLength = math.clamp(FocalLength, self.MinFocalLength, self.MaxFocalLength)
  local BeforFocalLength = CameraComponent.CurrentFocalLength
  CameraComponent:SetCurrentFocalLength(FocalLength)
  if CameraComponent.CurrentFocalLength ~= BeforFocalLength then
    AudioManager(self):PlayUISound(self, "event:/ui/common/slider_value_change", "Camera_FocalLength", nil)
    AudioManager(self):PlayUISound(self, "event:/ui/common/camera_move_scale_change", "Camera_Move_Scale_Change", nil)
  end
end

function M:RotateCamera(Roll, Pitch, Yaw)
  self.bHasAnyOperation = true
  Roll = Roll * self.RollSpeed
  Pitch = Pitch * -self.PitchSpeed
  Yaw = Yaw * self.YawSpeed
  self.Camera:Rotate(Roll, Pitch, Yaw)
end

function M:RotateCameraRoll(Roll)
  self.bHasAnyOperation = true
  if 0 ~= Roll then
    AudioManager(self):PlayUISound(self, "event:/ui/common/camera_scale_change", "Camera_Roll", nil)
    self:PlayMotorSound("Camera_Motor")
    self.Camera.DesiredRotation.Roll = math.floor(self.Camera.DesiredRotation.Roll + Roll * self.RollSpeed + 0.5)
    if self.Camera.DesiredRotation.Roll <= -180 then
      self.Camera.DesiredRotation.Roll = math.max(-179.89999, self.Camera.DesiredRotation.Roll)
    elseif self.Camera.DesiredRotation.Roll >= 180 then
      self.Camera.DesiredRotation.Roll = math.min(179.89999, self.Camera.DesiredRotation.Roll)
    end
    self.Camera.CurRotation.Roll = self.Camera.DesiredRotation.Roll
    self.Camera:SetRotation(self.Camera.CurRotation)
  end
end

function M:CalcRollPercent(Roll)
  Roll = UKismetMathLibrary.NormalizeAxis(Roll)
  if Roll > 0 then
    return Roll / self.RollScrollMax * 0.5 + 0.5
  else
    return 0.5 - Roll / self.RollScrollMin * 0.5
  end
end

function M:SetRollPercent(Percent)
  local DesiredRoll
  if Percent > 0.5 then
    DesiredRoll = self.RollScrollMax * ((Percent - 0.5) / 0.5)
  else
    DesiredRoll = self.RollScrollMin * ((0.5 - Percent) / 0.5)
  end
  self:SetRoll(DesiredRoll)
end

function M:SetRoll(DesiredRoll, bNotifyEvent)
  self.bHasAnyOperation = true
  AudioManager(self):PlayUISound(self, "event:/ui/common/camera_scale_change", "Camera_Roll", nil)
  self:PlayMotorSound("Camera_Motor")
  self.Camera.DesiredRotation.Roll = DesiredRoll
  self.Camera:SetRotation(self.Camera.DesiredRotation)
end

function M:GetRoll()
  return self.Camera.DesiredRotation.Roll
end

function M:RoundRoll()
  self.Camera.DesiredRotation.Roll = math.floor(self.Camera.DesiredRotation.Roll + 0.5)
  self.Camera:SetRotation(self.Camera.DesiredRotation)
end

function M:CheckHasAnyOperationOrClose()
  self.AudioManager:PlayUISound(self, "event:/ui/common/click_btn_return", "Camera_Close", nil)
  if self.bSelfHidden then
    self:ToggleHideSelf()
  else
    local bHasCustomizeOperation = self.HasCameraCustomizeExitOperation and self:HasCameraCustomizeExitOperation() == true
    if self.bHasAnyOperation or bHasCustomizeOperation then
      local function func1()
      end
      
      local function func2()
        self:Close()
      end
      
      local Params = {
        LeftCallbackFunction = func1,
        CloseBtnCallbackFunction = func1,
        RightCallbackFunction = func2
      }
      local PopupUI = UIManager(self):ShowCommonPopupUI(100087, Params, self)
      if PopupUI then
        PopupUI:SetFocus()
      end
    else
      self:Close()
    end
  end
end

function M:Close()
  self:BlockAllUIInput(true)
  self.GameInputModeSubsystem:SetNavigateWidgetOpacity(1)
  for key, value in pairs(self.SoundPaths) do
    self.AudioManager:StopSound(self, key)
  end
  M.Super.Close(self)
  self.Main:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
end

function M:Destruct()
  self:BlockAllUIInput(false)
  self:FlushCameraPausedLODMeshes()
  GWorld.GameInstance:SetDynamicResolution("PhotoCameraMain", false)
  self:SetCharHiddengState(0)
  self.Player:SetActorHideTag("CameraScreenshotTick", false)
  self:RecoverActorTickableState()
  if IsValid(self.Camera) then
    self.Camera:K2_DestroyActor()
  end
  M.Super.Destruct(self)
  if self.CloseCallback then
    local function OnUnloadUI(_self, UIName)
      if UIName == self.WidgetName then
        EventManager:RemoveEvent(EventID.UnLoadUI, _self)
        
        self.CloseCallback({
          IsSucceeded = self.IsShotTargetSucceeded,
          From = self.InitParams.From,
          IsTakeAnyPhoto = self.bTakeAnyPhoto
        })
      end
    end
    
    EventManager:AddEvent(EventID.UnLoadUI, self, OnUnloadUI)
  end
  if self.InitParams ~= nil or self.InitParams ~= {} then
    self:UISetGamePaused(self.WidgetName or self.ConfigName, false)
  end
  if self.NeedUpdateLODCharacter then
    for _, Character in pairs(self.NeedUpdateLODCharacter) do
      if IsValid(Character) and IsValid(Character.Mesh) then
        Character.Mesh:SetForcedLOD(0)
        DebugPrint("@gulinan Reset force lod to 0: " .. tostring(Character:GetName()))
      end
    end
  end
end

function M:SaveAndSetNPCTickableState()
  self.ActorTickableStates = {}
  local GameInstance = GWorld.GameInstance
  local GameState = UE4.UGameplayStatics.GetGameState(GameInstance)
  if not GameState then
    return
  end
  local NpcCharacterMap = GameState.NpcCharacterMap:ToTable()
  for _, entity in pairs(NpcCharacterMap) do
    self:SaveAndSetActorTickableState(entity, self.ActorTickableStates)
  end
  local CustomNpcSet = GameState.CustomNpcSet:ToTable()
  for _, entity in pairs(CustomNpcSet) do
    self:SaveAndSetActorTickableState(entity, self.ActorTickableStates)
  end
end

function M:SaveAndSetActorTickableState(TargetActor, TickableStates)
  if not IsValid(TargetActor) then
    return
  end
  TickableStates[TargetActor] = TargetActor:GetTickableWhenPaused()
  TargetActor:SetTickableWhenPaused(false)
  local Components = TargetActor:K2_GetComponentsByClass(UActorComponent:StaticClass())
  if Components then
    for _, _Component in pairs(Components) do
      _Component:SetTickableWhenPaused(false)
    end
  end
  if URuntimeCommonFunctionLibrary.ObjIsChildOf(TargetActor, ACharacterBase) then
    local Attaches = TargetActor:GetAllAttaches()
    for _, Actor in pairs(Attaches) do
      self:SaveAndSetActorTickableState(Actor, TickableStates)
    end
  end
end

function M:RecoverActorTickableState()
  for actor, bTickable in pairs(self.ActorTickableStates) do
    if IsValid(actor) then
      actor:SetTickableWhenPaused(bTickable)
      local Components = actor:K2_GetComponentsByClass(UActorComponent:StaticClass())
      if Components then
        for _, _Component in pairs(Components) do
          _Component:SetTickableWhenPaused(bTickable)
        end
      end
    end
  end
end

function M:NotifyGamePauseChange(IsGamePause)
  if self.bLockGamePause then
    return
  end
  if IsGamePause then
    if self.NeedUpdateLODCharacter and #self.NeedUpdateLODCharacter > 0 then
      self.bNeedUpdateLODCharacterOnce = true
    end
  else
    self:FlushCameraPausedLODMeshes()
  end
  self:UISetGamePaused(self.WidgetName or self.ConfigName, IsGamePause)
end

function M:SetLockGamePause(bNewLock)
  rawset(self, "bLockGamePause", bNewLock or false)
  if bNewLock then
  else
  end
  local TxtOpacity = bNewLock and 0.7 or 1
end

function M:GetLockGamePause()
  return rawget(self, "bLockGamePause")
end

function M:SetLockHiddenButton(HiddenButton, bNewLock)
  if nil == HiddenButton or nil == self[HiddenButton] then
    return
  end
  self[HiddenButton]:SetLockState(bNewLock)
  local TxtOpacity = bNewLock and 0.7 or 1
  if self.Text_Hide_All then
    self.Text_Hide_All:SetOpacity(TxtOpacity)
  end
end

function M:SetLockAllHiddenButton(bNewLock)
end

function M:SetLockHiddenAllButton(bNewLock)
  self.bAllHiddenButtonLocked = bNewLock
end

function M:SetLockCameraPos(bNewLock)
  self.bLockCameraPos = bNewLock
end

function M:OnGamePauseBtnLockedClick()
  self:PlayAnimation(self.Pause_Warning)
end

function M:OnHiddenAllBtnLockedClick()
  self:PlayAnimation(self.AllHide_Warning)
end

AssembleComponents(M)
return M
