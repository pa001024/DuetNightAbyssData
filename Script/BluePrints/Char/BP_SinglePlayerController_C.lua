require("UnLua")
local EMCache = require("EMCache.EMCache")
local msgpack = require("msgpack_core")
local SettingUtils = require("Utils.SettingUtils")
local BP_SinglePlayerController_C = Class()
local EMInputEventConfigs = {
  BeginCursorOver = {
    DelegateName = "OnBeginCursorOver",
    BindingsField = "EMBeginCursorOverBindings",
    SwitchName = "bEnableMouseOverEvents"
  },
  EndCursorOver = {
    DelegateName = "OnEndCursorOver",
    BindingsField = "EMEndCursorOverBindings",
    SwitchName = "bEnableMouseOverEvents"
  },
  Clicked = {
    DelegateName = "OnClicked",
    BindingsField = "EMClickedBindings",
    SwitchName = "bEnableClickEvents"
  },
  Released = {
    DelegateName = "OnReleased",
    BindingsField = "EMReleasedBindings",
    SwitchName = "bEnableClickEvents"
  },
  InputTouchBegin = {
    DelegateName = "OnInputTouchBegin",
    BindingsField = "EMInputTouchBeginBindings",
    SwitchName = "bEnableTouchEvents"
  },
  InputTouchEnd = {
    DelegateName = "OnInputTouchEnd",
    BindingsField = "EMInputTouchEndBindings",
    SwitchName = "bEnableTouchEvents"
  },
  InputTouchEnter = {
    DelegateName = "OnInputTouchEnter",
    BindingsField = "EMInputTouchEnterBindings",
    SwitchName = "bEnableTouchOverEvents"
  },
  InputTouchLeave = {
    DelegateName = "OnInputTouchLeave",
    BindingsField = "EMInputTouchLeaveBindings",
    SwitchName = "bEnableTouchOverEvents"
  }
}
local EMInputSwitchEvents = {
  bEnableMouseOverEvents = {
    "BeginCursorOver",
    "EndCursorOver"
  },
  bEnableClickEvents = {"Clicked", "Released"},
  bEnableTouchEvents = {
    "InputTouchBegin",
    "InputTouchEnd"
  },
  bEnableTouchOverEvents = {
    "InputTouchEnter",
    "InputTouchLeave"
  }
}
BP_SinglePlayerController_C._components = {
  "BluePrints.Char.CharacterComponent.DedicatedServerGMComponent"
}

function BP_SinglePlayerController_C:Initialize(Initializer)
end

function BP_SinglePlayerController_C:ReceiveBeginPlay()
  self.DisableRotaionInputTags = {}
  self.DisablePitchRotationInputTags = {}
  self.GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
  if IsValid(self.GameInputModeSubsystem) then
    self:SetForceFeedbackFromCache()
    self:SetForceFeedbackScaleFromCache()
    self.GameInputModeSubsystem.OnInputMethodChanged:Add(self, self.ChangeForceFeedbackByDevice)
  end
  for _, Config in pairs(EMInputEventConfigs) do
    self[Config.BindingsField] = {}
  end
end

local function ResolveEMInputCallback(Listener, InFunction)
  if not Listener or not InFunction then
    return nil, nil
  end
  if type(InFunction) == "string" then
    return Listener[InFunction]
  end
  if type(InFunction) == "function" then
    return InFunction
  end
  return nil, nil
end

local function GetEMInputBindings(self, EventType)
  local Config = EMInputEventConfigs[EventType]
  if not Config then
    print("[Yoko.Guo] BP_SinglePlayerController_C Line=", debug.getinfo(1).currentline, " eventType is invalid.")
    return nil, nil
  end
  local Bindings = self[Config.BindingsField]
  if not Bindings then
    Bindings = {}
    self[Config.BindingsField] = Bindings
  end
  return Bindings, Config
end

local function EnsureEMInputBindingNode(Bindings, DelegateOwner, Listener)
  local OwnerBindings = Bindings[DelegateOwner]
  if not OwnerBindings then
    OwnerBindings = {}
    Bindings[DelegateOwner] = OwnerBindings
  end
  local ListenerBindings = OwnerBindings[Listener]
  if not ListenerBindings then
    ListenerBindings = {}
    OwnerBindings[Listener] = ListenerBindings
  end
  return ListenerBindings
end

local function HasEMInputBinding(Bindings, DelegateOwner, Listener, Callback)
  local OwnerBindings = Bindings[DelegateOwner]
  if not OwnerBindings then
    return false
  end
  local ListenerBindings = OwnerBindings[Listener]
  if not ListenerBindings then
    return false
  end
  return nil ~= ListenerBindings[Callback]
end

local function RemoveEMInputBindingKey(Bindings, DelegateOwner, Listener, Callback)
  local OwnerBindings = Bindings[DelegateOwner]
  if not OwnerBindings then
    return false
  end
  local ListenerBindings = OwnerBindings[Listener]
  if not ListenerBindings or nil == ListenerBindings[Callback] then
    return false
  end
  ListenerBindings[Callback] = nil
  if nil == next(ListenerBindings) then
    OwnerBindings[Listener] = nil
  end
  if nil == next(OwnerBindings) then
    Bindings[DelegateOwner] = nil
  end
  return true
end

local function GetEMInputDelegate(DelegateOwner, EventType)
  local Config = EMInputEventConfigs[EventType]
  if not Config or not IsValid(DelegateOwner) then
    print("[Yoko.Guo] BP_SinglePlayerController_C Line=", debug.getinfo(1).currentline, " delegateOwner is invalid.")
    return nil, nil
  end
  local Delegate = DelegateOwner[Config.DelegateName]
  if not Delegate then
    print("[Yoko.Guo] BP_SinglePlayerController_C Line=", debug.getinfo(1).currentline, " delegateName is invalid.")
    return nil, Config
  end
  return Delegate, Config
end

function BP_SinglePlayerController_C:RefreshEMInputEventSwitch(EventType)
  local Config = EMInputEventConfigs[EventType]
  if not Config then
    return
  end
  local EventTypes = EMInputSwitchEvents[Config.SwitchName]
  if not EventTypes then
    return
  end
  local bHasBinding = false
  for _, RelatedEventType in ipairs(EventTypes) do
    local Bindings = GetEMInputBindings(self, RelatedEventType)
    if next(Bindings) ~= nil then
      bHasBinding = true
    end
  end
  self[Config.SwitchName] = bHasBinding
  print("[Yoko.Guo] BP_SinglePlayerController_C Line=", debug.getinfo(1).currentline, Config.SwitchName, "inputEventsEnable is ", tostring(bHasBinding))
end

function BP_SinglePlayerController_C:AddEMInputBinding(EventType, DelegateOwner, Listener, InFunction)
  local Bindings = GetEMInputBindings(self, EventType)
  local Delegate = GetEMInputDelegate(DelegateOwner, EventType)
  local Callback = ResolveEMInputCallback(Listener, InFunction)
  if not (Delegate and IsValid(Listener)) or not Callback then
    print("[Yoko.Guo] BP_SinglePlayerController_C Line=", debug.getinfo(1).currentline, " delegateName is invalid.")
    return false
  end
  if HasEMInputBinding(Bindings, DelegateOwner, Listener, Callback) then
    print("[Yoko.Guo] BP_SinglePlayerController_C Line=", debug.getinfo(1).currentline, " indelegate is repeat.")
    return true
  end
  Delegate:Add(Listener, Callback)
  local ListenerBindings = EnsureEMInputBindingNode(Bindings, DelegateOwner, Listener)
  ListenerBindings[Callback] = true
  self:RefreshEMInputEventSwitch(EventType)
  return true
end

function BP_SinglePlayerController_C:RemoveEMInputBinding(EventType, DelegateOwner, Listener, InFunction)
  local Bindings = GetEMInputBindings(self, EventType)
  local Delegate = GetEMInputDelegate(DelegateOwner, EventType)
  local Callback = ResolveEMInputCallback(Listener, InFunction)
  if not (Delegate and IsValid(Listener)) or not Callback then
    return false
  end
  Delegate:Remove(Listener, Callback)
  local Removed = RemoveEMInputBindingKey(Bindings, DelegateOwner, Listener, Callback)
  self:RefreshEMInputEventSwitch(EventType)
  return Removed
end

function BP_SinglePlayerController_C:ClearEMInputBinding(EventType, DelegateOwner)
  local Bindings = GetEMInputBindings(self, EventType)
  local RemovedCount = 0
  local PendingRemove = {}
  for RecordDelegateOwner, OwnerBindings in pairs(Bindings) do
    if nil == DelegateOwner or RecordDelegateOwner == DelegateOwner then
      for RecordListener, ListenerBindings in pairs(OwnerBindings) do
        for RecordCallback, _ in pairs(ListenerBindings) do
          local Delegate = GetEMInputDelegate(RecordDelegateOwner, EventType)
          if Delegate and IsValid(RecordListener) and RecordCallback then
            Delegate:Remove(RecordListener, RecordCallback)
          end
          table.insert(PendingRemove, {
            DelegateOwner = RecordDelegateOwner,
            Listener = RecordListener,
            Callback = RecordCallback
          })
        end
      end
    end
  end
  for _, Record in ipairs(PendingRemove) do
    if RemoveEMInputBindingKey(Bindings, Record.DelegateOwner, Record.Listener, Record.Callback) then
      RemovedCount = RemovedCount + 1
    end
  end
  self:RefreshEMInputEventSwitch(EventType)
  return RemovedCount
end

function BP_SinglePlayerController_C:AddEMOnBeginCursorOver(DelegateOwner, Listener, InFunction)
  return self:AddEMInputBinding("BeginCursorOver", DelegateOwner, Listener, InFunction)
end

function BP_SinglePlayerController_C:RemoveEMOnBeginCursorOver(DelegateOwner, Listener, InFunction)
  return self:RemoveEMInputBinding("BeginCursorOver", DelegateOwner, Listener, InFunction)
end

function BP_SinglePlayerController_C:ClearEMOnBeginCursorOver(DelegateOwner)
  return self:ClearEMInputBinding("BeginCursorOver", DelegateOwner)
end

function BP_SinglePlayerController_C:AddEMOnEndCursorOver(DelegateOwner, Listener, InFunction)
  return self:AddEMInputBinding("EndCursorOver", DelegateOwner, Listener, InFunction)
end

function BP_SinglePlayerController_C:RemoveEMOnEndCursorOver(DelegateOwner, Listener, InFunction)
  return self:RemoveEMInputBinding("EndCursorOver", DelegateOwner, Listener, InFunction)
end

function BP_SinglePlayerController_C:ClearEMOnEndCursorOver(DelegateOwner)
  return self:ClearEMInputBinding("EndCursorOver", DelegateOwner)
end

function BP_SinglePlayerController_C:AddEMOnClicked(DelegateOwner, Listener, InFunction)
  return self:AddEMInputBinding("Clicked", DelegateOwner, Listener, InFunction)
end

function BP_SinglePlayerController_C:RemoveEMOnClicked(DelegateOwner, Listener, InFunction)
  return self:RemoveEMInputBinding("Clicked", DelegateOwner, Listener, InFunction)
end

function BP_SinglePlayerController_C:ClearEMOnClicked(DelegateOwner)
  return self:ClearEMInputBinding("Clicked", DelegateOwner)
end

function BP_SinglePlayerController_C:AddEMOnReleased(DelegateOwner, Listener, InFunction)
  return self:AddEMInputBinding("Released", DelegateOwner, Listener, InFunction)
end

function BP_SinglePlayerController_C:RemoveEMOnReleased(DelegateOwner, Listener, InFunction)
  return self:RemoveEMInputBinding("Released", DelegateOwner, Listener, InFunction)
end

function BP_SinglePlayerController_C:ClearEMOnReleased(DelegateOwner)
  return self:ClearEMInputBinding("Released", DelegateOwner)
end

function BP_SinglePlayerController_C:AddEMOnInputTouchBegin(DelegateOwner, Listener, InFunction)
  return self:AddEMInputBinding("InputTouchBegin", DelegateOwner, Listener, InFunction)
end

function BP_SinglePlayerController_C:RemoveEMOnInputTouchBegin(DelegateOwner, Listener, InFunction)
  return self:RemoveEMInputBinding("InputTouchBegin", DelegateOwner, Listener, InFunction)
end

function BP_SinglePlayerController_C:ClearEMOnInputTouchBegin(DelegateOwner)
  return self:ClearEMInputBinding("InputTouchBegin", DelegateOwner)
end

function BP_SinglePlayerController_C:AddEMOnInputTouchEnd(DelegateOwner, Listener, InFunction)
  return self:AddEMInputBinding("InputTouchEnd", DelegateOwner, Listener, InFunction)
end

function BP_SinglePlayerController_C:RemoveEMOnInputTouchEnd(DelegateOwner, Listener, InFunction)
  return self:RemoveEMInputBinding("InputTouchEnd", DelegateOwner, Listener, InFunction)
end

function BP_SinglePlayerController_C:ClearEMOnInputTouchEnd(DelegateOwner)
  return self:ClearEMInputBinding("InputTouchEnd", DelegateOwner)
end

function BP_SinglePlayerController_C:AddEMOnInputTouchEnter(DelegateOwner, Listener, InFunction)
  return self:AddEMInputBinding("InputTouchEnter", DelegateOwner, Listener, InFunction)
end

function BP_SinglePlayerController_C:RemoveEMOnInputTouchEnter(DelegateOwner, Listener, InFunction)
  return self:RemoveEMInputBinding("InputTouchEnter", DelegateOwner, Listener, InFunction)
end

function BP_SinglePlayerController_C:ClearEMOnInputTouchEnter(DelegateOwner)
  return self:ClearEMInputBinding("InputTouchEnter", DelegateOwner)
end

function BP_SinglePlayerController_C:AddEMOnInputTouchLeave(DelegateOwner, Listener, InFunction)
  return self:AddEMInputBinding("InputTouchLeave", DelegateOwner, Listener, InFunction)
end

function BP_SinglePlayerController_C:RemoveEMOnInputTouchLeave(DelegateOwner, Listener, InFunction)
  return self:RemoveEMInputBinding("InputTouchLeave", DelegateOwner, Listener, InFunction)
end

function BP_SinglePlayerController_C:ClearEMOnInputTouchLeave(DelegateOwner)
  return self:ClearEMInputBinding("InputTouchLeave", DelegateOwner)
end

function BP_SinglePlayerController_C:GetDefaulAvatarInfo()
  return AvatarUtils:GetDefaultAvatarInfo()
end

function BP_SinglePlayerController_C:GetAvatarInfo()
  return self.AvatarInfo or self:GetDefaulAvatarInfo()
end

function BP_SinglePlayerController_C:SetAvatarInfo(AvatarEidStr, AvatarInfo)
  self.AvatarId = CommonUtils.Str2ObjId(AvatarEidStr)
  self.AvatarEidStr = AvatarEidStr
  self.AvatarInfo = AvatarInfo
  local WheelIndex = AvatarInfo.WheelIndex or 0
  self.PlayerState:SetWheelIndex(WheelIndex)
end

function BP_SinglePlayerController_C:GetRoleId()
  local RoleId = self:_GetRoleId()
  return RoleId or Const.DefaultRoleId
end

function BP_SinglePlayerController_C:_GetRoleId()
  if not self.AvatarInfo then
    return
  end
  local RoleInfo = self.AvatarInfo.RoleInfo
  if not RoleInfo then
    return
  end
  return RoleInfo.RoleId
end

function BP_SinglePlayerController_C:GetSkillInfos()
  if not self.AvatarInfo then
    return
  end
  local RoleInfo = self.AvatarInfo.RoleInfo
  if not RoleInfo then
    return
  end
  return RoleInfo.SkillInfos
end

function BP_SinglePlayerController_C:GetReplaceAttrs()
  if not self.AvatarInfo then
    return
  end
  local RoleInfo = self.AvatarInfo.RoleInfo
  if not RoleInfo then
    return
  end
  return RoleInfo.Attrs
end

function BP_SinglePlayerController_C:GetPlayerLevel()
  if not self.AvatarInfo then
    return
  end
  local RoleInfo = self.AvatarInfo.RoleInfo
  if not RoleInfo then
    return
  end
  return RoleInfo.Level
end

function BP_SinglePlayerController_C:GetPlayerExp()
  if not self.AvatarInfo then
    return
  end
  local RoleInfo = self.AvatarInfo.RoleInfo
  if not RoleInfo then
    return
  end
  return RoleInfo.Exp
end

function BP_SinglePlayerController_C:GetEnhanceLevel()
  if not self.AvatarInfo then
    return
  end
  local RoleInfo = self.AvatarInfo.RoleInfo
  if not RoleInfo then
    return
  end
  return RoleInfo.EnhanceLevel
end

function BP_SinglePlayerController_C:GetGradeLevel()
  if not self.AvatarInfo then
    return
  end
  local RoleInfo = self.AvatarInfo.RoleInfo
  if not RoleInfo then
    return
  end
  return RoleInfo.GradeLevel
end

function BP_SinglePlayerController_C:GetModPassives()
  if not self.AvatarInfo then
    return
  end
  local RoleInfo = self.AvatarInfo.RoleInfo
  if not RoleInfo then
    return
  end
  return RoleInfo.PassiveEffects
end

function BP_SinglePlayerController_C:GetMeleeWeapon()
  local MeleeWeapon
  if self.AvatarInfo then
    MeleeWeapon = self.AvatarInfo.MeleeWeapon
  end
  if MeleeWeapon then
    return MeleeWeapon
  end
  if Const.DeafaultMeleeWeapon then
    return {
      WeaponId = Const.DeafaultMeleeWeapon
    }
  end
end

function BP_SinglePlayerController_C:GetUltraWeapon()
  if not self.AvatarInfo then
    return
  end
  return self.AvatarInfo.UltraWeapon
end

function BP_SinglePlayerController_C:GetRangedWeapon()
  local MeleeWeapon
  if self.AvatarInfo then
    local RangedWeapon = self.AvatarInfo.RangedWeapon
    if RangedWeapon then
      return RangedWeapon
    end
  end
  if Const.DeafaultRangedWeapon then
    return {
      WeaponId = Const.DeafaultRangedWeapon
    }
  end
end

function BP_SinglePlayerController_C:GetSkinId()
  if not self.AvatarInfo then
    return
  end
  local RoleInfo = self.AvatarInfo.RoleInfo
  if not RoleInfo then
    return
  end
  return RoleInfo.SkinId
end

function BP_SinglePlayerController_C:BanSkills(BanSkillNames, BanType)
  local len = BanSkillNames:Num()
  if len <= 0 then
    print("BanSkillNames array is nil")
    return
  end
  for i = 1, len do
    print(_G.LogTag, "BanSkill", BanSkillNames[i])
    self.CurrentBanSkills:AddUnique(BanSkillNames[i])
    if not self:CheckSkillInActive(BanSkillNames[i]) then
      self:SetSkillButtonVisibility(BanSkillNames[i], BanType)
      EventManager:FireEvent(EventID.OnSkillInActive, BanSkillNames[i])
    end
  end
end

function BP_SinglePlayerController_C:UnBanSkills(UnBanType)
  local SkillsShouldUnBan = {}
  for id, BanSkillName in pairs(self.CurrentBanSkills) do
    if not self:CheckSkillInActive(BanSkillName) then
      SkillsShouldUnBan[BanSkillName] = 1
      self:SetSkillButtonVisibility(BanSkillName, UnBanType)
      EventManager:FireEvent(EventID.OnSkillActive, BanSkillName)
    end
  end
  for BanSkillName, _ in pairs(SkillsShouldUnBan) do
    print(_G.LogTag, "UnBanSkill222", BanSkillName, self:CheckSkillInActive(BanSkillName))
    self.CurrentBanSkills:RemoveItem(BanSkillName)
  end
end

function BP_SinglePlayerController_C:ActiveSkills(ActiveSkillNames, ActiveType)
  local len = ActiveSkillNames:Num()
  if len <= 0 then
    print("ActoveSkillNames array is nil")
    return
  end
  for i = 1, len do
    local ret = self:DoActiveSkill(ActiveSkillNames[i])
    if ret then
      EventManager:FireEvent(EventID.OnSkillActive, ActiveSkillNames[i])
    end
    if "UnBan" == ActiveType and self.CurrentBanSkills:Contains(ActiveSkillNames[i]) then
      self.CurrentBanSkills:RemoveItem(ActiveSkillNames[i])
    end
    if self.CurrentBanSkills:Contains(ActiveSkillNames[i]) then
      self:SetSkillButtonVisibility(ActiveSkillNames[i], "Ban")
    else
      self:SetSkillButtonVisibility(ActiveSkillNames[i], ActiveType)
    end
  end
end

function BP_SinglePlayerController_C:InActiveSkills(InActiveSkillNames, InActiveType)
  local len = InActiveSkillNames:Num()
  if len <= 0 then
    print("InActoveSkillNames array is nil")
    return
  end
  print(_G.LogTag, "InActiveSkills", InActiveSkillNames, InActiveType)
  for i = 1, len do
    local ret = self:DoInActiveSkill(InActiveSkillNames[i])
    if ret then
      EventManager:FireEvent(EventID.OnSkillInActive, InActiveSkillNames[i])
    end
    if "Ban" == InActiveType and not self.CurrentBanSkills:Contains(InActiveSkillNames[i]) then
      self.CurrentBanSkills:Add(InActiveSkillNames[i])
    end
    self:SetSkillButtonVisibility(InActiveSkillNames[i], InActiveType)
  end
end

function BP_SinglePlayerController_C:EmptySkills(EmptySkillNames)
  local len = #EmptySkillNames
  if len <= 0 then
    print("EmptySkillNames array is nil")
    return
  end
  print(_G.LogTag, "EmptySkillNames", EmptySkillNames)
  for i = 1, len do
    local ret = self:DoInActiveSkill(EmptySkillNames[i])
    if ret then
      EventManager:FireEvent(EventID.OnSkillInActive, EmptySkillNames[i])
    end
    self:SetSkillButtonVisibility(EmptySkillNames[i], "Empty")
  end
end

function BP_SinglePlayerController_C:UnEmptySkills(UnEmptySkillNames)
  local len = #UnEmptySkillNames
  if len <= 0 then
    print("EmptySkillNames array is nil")
    return
  end
  print(_G.LogTag, "EmptySkillNames", UnEmptySkillNames)
  for i = 1, len do
    local ret = self:DoActiveSkill(UnEmptySkillNames[i])
    if ret then
      EventManager:FireEvent(EventID.OnSkillActive, UnEmptySkillNames[i])
    end
    self:SetSkillButtonVisibility(UnEmptySkillNames[i], "UnEmpty")
  end
end

function BP_SinglePlayerController_C:InActiveSkillsInHooking(HookingSkillNames)
  local len = HookingSkillNames:Num()
  if len <= 0 then
    print("InActiveSkillsInHooking SkillNames array is nil")
    return
  end
  print(_G.LogTag, "HookingSkillNames", HookingSkillNames)
  for i = 1, len do
    if not self:CheckSkillInActive(HookingSkillNames[i]) then
      local ret = self:DoInActiveSkill(HookingSkillNames[i])
      if ret then
        EventManager:FireEvent(EventID.OnSkillInActive, HookingSkillNames[i])
      end
      self:SetSkillButtonVisibility(HookingSkillNames[i], "Hooking")
    end
  end
end

function BP_SinglePlayerController_C:ActiveSkillsEndHooking(EndHookingSkillNames)
  local len = EndHookingSkillNames:Num()
  if len <= 0 then
    print("ActiveSkillsEndHooking SkillNames array is nil")
    return
  end
  print(_G.LogTag, "EndHookingSkillNames", EndHookingSkillNames)
  for i = 1, len do
    if self:CheckSkillInActive(EndHookingSkillNames[i]) and self:GetSkillState(EndHookingSkillNames[i]) == "Hooking" then
      local ret = self:DoActiveSkill(EndHookingSkillNames[i])
      if ret then
        EventManager:FireEvent(EventID.OnSkillActive, EndHookingSkillNames[i])
      end
      self:SetSkillButtonVisibility(EndHookingSkillNames[i], "EndHooking")
    end
  end
end

function BP_SinglePlayerController_C:SetAndForbidWeaponByWeaponTag(WeaponTags, bForbid, ForbidTag, bHideWhenForbid)
  self:SetForbiddenWeapon(WeaponTags, bForbid, ForbidTag, bHideWhenForbid)
  self:ForbidWeapon()
end

function BP_SinglePlayerController_C:SetForbiddenWeapon(WeaponTags, bForbid, ForbidTag, bHideWhenForbid)
  if not self.ForbiddenWeaponInfo then
    self.ForbiddenWeaponInfo = {}
  end
  for _, WeaponTag in pairs(WeaponTags) do
    if not self.ForbiddenWeaponInfo[WeaponTag] then
      self.ForbiddenWeaponInfo[WeaponTag] = {}
    end
    self.ForbiddenWeaponInfo[WeaponTag][ForbidTag] = {bForbid = bForbid, bHideWhenForbid = bHideWhenForbid}
  end
end

function BP_SinglePlayerController_C:ForbidWeapon()
  local Player = self:GetMyPawn()
  if self.ForbiddenWeaponInfo then
    for WeaponTag, ForbidTagAndInfo in pairs(self.ForbiddenWeaponInfo) do
      for ForbidTag, Info in pairs(ForbidTagAndInfo) do
        Player:ForbidWeaponByWeaponTag(WeaponTag, Info.bForbid, ForbidTag, Info.bHideWhenForbid)
      end
    end
  end
end

function BP_SinglePlayerController_C:SetSkillButtonVisibility(SkillName, StateName)
  self.SkillStates:Add(SkillName, StateName)
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  local UIManger = GameInstance:GetGameUIManager()
  local Widget = UIManger:GetUIObj("BattleMain")
  if not Widget then
    print(_G.LogTag, "UIManager get widget BattleMain failed")
    return
  end
  Widget = Widget.Char_Skill
  if not Widget then
    print(_G.LogTag, "BattleMain上找不到Char_Skill这个控件")
    return
  end
  Widget:ChangeSkillButtonState(SkillName, StateName)
end

function BP_SinglePlayerController_C:K2_ClientWasKicked(Reason)
  print(_G.LogTag, "Client was Kicked For the Reason", Reason)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  Avatar:OnClientWasKicked(Reason)
  local bVoteStart = "VoteStart" == Reason
  local bPlayEnd = "PlayEnd" == Reason
  if bVoteStart or bPlayEnd then
    Avatar:ExitDungeon()
    if bVoteStart then
      local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
      local LoadingUI = GameInstance:GetLoadingUI()
      if LoadingUI then
        LoadingUI:AddDynamic(function()
          UIManager(self):ShowUITip("CommonToastMain", GText("UI_SYSTEM_VOTEKICK"), 3)
        end)
      end
    end
    return
  end
  GWorld.NetworkMgr:DisconnectAndReturnLogin()
end

function BP_SinglePlayerController_C:RealShowDungeonPickUpRewardUI(Params, RewardType)
  DebugPrint("RealShowDungeonPickUpRewardUI", RewardType, Params:Get(3))
  local Rewards
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local Tag = 1 == Params:Get(3) and "Extra" or "Normal"
  local InnerTag = Avatar.CachedDungeonRewards:GetTag(Tag)
  if RewardType == CommonConst.DataType.Resource then
    Rewards = RewardUtils:GetResources({}, Params:Get(1), Params:Get(2))
    Avatar.CachedDungeonRewards:AddResource(Rewards, nil, InnerTag)
    UIUtils.ShowDungeonRewardUI(Rewards, CommonConst.RewardReason.MonsterDead, "Resource")
  elseif RewardType == CommonConst.DataType.Mod then
    Rewards = RewardUtils:GetMod(Params:Get(1))
    Avatar.CachedDungeonRewards:AddMod(Rewards, nil, InnerTag)
    UIUtils.ShowDungeonRewardUI(Rewards, CommonConst.RewardReason.MonsterDead, "Mod")
  end
end

function BP_SinglePlayerController_C:GetCurrentDungeonRewards(Rewards)
  local DSEntity = GWorld:GetDSEntity()
  if not DSEntity then
    print(_G.LogTag, "GetCurrentDungeonRewards DSEntity is nil")
    return
  end
  local CurrentRewardsTable = DSEntity:GetCurrentRewards(self.AvatarEidStr)
  local RewardsBytes = msgpack.pack(CurrentRewardsTable)
  Rewards:SetBytes(RewardsBytes, #RewardsBytes)
end

function BP_SinglePlayerController_C:SendCurrentDungeonRewards_Lua(Rewards)
  local RewardsBytes = Rewards:GetBytes()
  if not RewardsBytes then
    return
  end
  local RewardsTable = msgpack.unpack(RewardsBytes)
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar:CacheDungeonRewards(RewardsTable)
  end
end

function BP_SinglePlayerController_C:NotifyClientToCloseLoading_Lua(bInActivePlayer)
  print(_G.LogTag, "CloseLoading", bInActivePlayer)
  self.bMapLoadingFinished = true
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  
  local function EnterSuccessFunc()
    local Avatar = GWorld:GetAvatar()
    if Avatar then
      Avatar:AvatarStatusEnterSuccess()
    end
    print(_G.LogTag, "EnterSuccessFunc FireEvent")
    EventManager:FireEvent(EventID.OnNotifyClientToCloseLoading)
    if not IsValid(self) then
      return
    end
    local Player = self:GetMyPawn()
    if Player and not Player:IsDead() then
      if not bInActivePlayer then
        Player:ClientPlayEnterMontage()
      else
        Player:SetCharacterTagIdle()
      end
    end
  end
  
  local UI = GameInstance:GetLoadingUI()
  if UI then
    UI:AddDynamic(EnterSuccessFunc)
    UI:AddQuene(Const.MaxLoadingPercentage)
  else
    EnterSuccessFunc()
  end
  local Player = self:GetMyPawn()
  if not Player then
    DebugPrint("NotifyClientToCloseLoading 拿不到Player")
    return
  end
  Player:RemoveGravityModifier(UE4.EGravityModifierTag.LoadLevel)
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if GameState then
    DebugPrint("NotifyClientToCloseLoading 触发OnRep_DungeonEvent_Lua IsCanFreshDungeonEvent", GameState.IsCanFreshDungeonEvent)
    if not GameState.IsCanFreshDungeonEvent then
      GameState.IsCanFreshDungeonEvent = true
      GameState:OnRep_DungeonEvent_Lua()
    end
    GameState:OnRep_GuideEids()
    local LevelLoader = GameState:GetCurrentLevelLoader()
    if LevelLoader and LevelLoader.IsWorldLoader and IsClient(self) then
      self:SetViewTargetWithBlend(Player)
    end
    local PlayerState = GameState:GetPlayerState(Player.Eid)
    if PlayerState then
      PlayerState:OnRep_PlayerGuideEids()
    end
  else
    DebugPrint("NotifyClientToCloseLoading 拿不到GameState")
  end
end

function BP_SinglePlayerController_C:IsPlayEnd()
  if not IsDedicatedServer(self) then
    return false
  end
  if GWorld.bDebugServer then
    return false
  end
  local DSEntity = GWorld:GetDSEntity()
  if DSEntity and rawget(DSEntity.HasLeaveAvatars, self.AvatarEidStr) ~= nil then
    return true
  end
  return false
end

function BP_SinglePlayerController_C:OnNetCleanup_Lua(UConnection)
end

function BP_SinglePlayerController_C:OnRealDisconnect_Lua()
  local GameMode = GWorld.GameInstance:GetCurrentGameMode()
  GameMode:ForceFinishPlayerByFailed({
    self.AvatarEidStr
  })
end

function BP_SinglePlayerController_C:SetBornTrans()
  local GameMode = GWorld.GameInstance:GetCurrentGameMode()
  if GameMode.LevelLoader then
    GameMode.LevelLoader:SetEnteredPlayerTrans(self)
  end
end

function BP_SinglePlayerController_C:NotifyClientGameEnd_Lua(IsWin, ScenePlayers, PlayerEndReason)
  local PlayerCharacter = self:GetMyPawn()
  PlayerCharacter:DisableInput(self)
  local MessageStr = ScenePlayers:GetBytes()
  GWorld.GameInstance.IsDSOnDungeonFinish = true
  
  local function RealNotifyClientGameEnd_Lua()
    print(_G.LogTag, "DedicatedServer_OnDungeonFinish RealNotifyClientGameEnd_Lua  IsWin", IsWin, MessageStr, PlayerEndReason)
    if self.ReconnectTag then
      EventManager:RemoveEvent(EventID.CloseLoading, self)
    end
    local UIBattleMain = UIManager(self):GetUI("BattleMain")
    UIBattleMain:HidePlayerDeadUI()
    local Avatar = GWorld:GetAvatar()
    if not Avatar then
      print(_G.LogTag, "Avatar is nil")
      return
    end
    local BattleInfo
    if Avatar:IsInDungeon() then
      BattleInfo = GWorld.GameInstance:GetCurrentDungeonId()
    elseif Avatar:IsInHardBoss() then
      BattleInfo = Avatar.HardBossInfo
    end
    local msgpack = require("msgpack_core")
    GWorld.GameInstance:OnPlayerControllerGameEnd(IsWin, BattleInfo, msgpack.unpack(MessageStr))
    if "OnTimeoutInit" == PlayerEndReason then
      GameState(self):ShowDungeonToast_Lua("UI_HardBossDg_LoadingTimeOut", 2, EToastType.Common)
    end
  end
  
  if GWorld.GameInstance:GetLoadingUI() then
    print(_G.LogTag, "DedicatedServer_OnDungeonFinish GetLoading", IsWin, MessageStr)
    self.ReconnectTag = true
    EventManager:AddEvent(EventID.CloseLoading, self, RealNotifyClientGameEnd_Lua)
    return
  end
  print(_G.LogTag, "DedicatedServer_OnDungeonFinish NotifyClientGameEnd_Lua", IsWin, MessageStr)
  RealNotifyClientGameEnd_Lua()
end

function BP_SinglePlayerController_C:AddDisableRotationInputTag(Tag)
  self.DisableRotaionInputTags[Tag] = 1
  self.bLockRotate = true
end

function BP_SinglePlayerController_C:RemoveDisableRotationInputTag(Tag)
  self.DisableRotaionInputTags[Tag] = nil
  self:EnableRotationInput()
end

function BP_SinglePlayerController_C:RemoveAllDisableRotationInputTag()
  self.DisableRotaionInputTags = {}
  self:EnableRotationInput()
end

function BP_SinglePlayerController_C:EnableRotationInput()
  if not next(self.DisableRotaionInputTags) then
    self.bLockRotate = false
  end
end

function BP_SinglePlayerController_C:AddDisablePitchRotationInputTag(Tag)
  self.DisablePitchRotationInputTags[Tag] = 1
  self.bLockPitchRotate = true
end

function BP_SinglePlayerController_C:RemoveDisablePitchRotationInputTag(Tag)
  self.DisablePitchRotationInputTags[Tag] = nil
  self:EnablePitchRotationInput()
end

function BP_SinglePlayerController_C:RemoveAllDisablePitchRotationInputTag()
  self.DisablePitchRotationInputTags = {}
  self:EnablePitchRotationInput()
end

function BP_SinglePlayerController_C:EnablePitchRotationInput()
  if not next(self.DisablePitchRotationInputTags) then
    self.bLockPitchRotate = false
  end
end

function BP_SinglePlayerController_C:CheckDedicatedServerCondition_Lua(ConditionCheckId, ConditionString)
  local ConditionValue = 0
  local ConditionName, Params = ConditionUtils:UnpackParams(ConditionString)
  if ConditionUtils["Judge" .. ConditionName](nil, Params) then
    ConditionValue = 1
  end
  if IsDedicatedServer(self) then
    self:OnCheckDedicatedServerCondition(ConditionCheckId, ConditionString, ConditionValue)
  else
    self:OnCheckDedicatedServerCondition_Lua(ConditionCheckId, ConditionString, ConditionValue)
  end
end

function BP_SinglePlayerController_C:OnCheckDedicatedServerCondition_Lua(ConditionCheckId, ConditionString, ConditionValue)
  print(_G.LogTag, "OnCheckDedicatedServerCondition_Lua")
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  Avatar:OnCheckDedicatedServerCondition(ConditionCheckId, ConditionString, ConditionValue)
end

function BP_SinglePlayerController_C:GetCombatStatistics()
  local PlayerCharacter = self:GetMyPawn()
  if not PlayerCharacter then
    return {}
  end
  if not PlayerCharacter.UploadBDCTrackInfo then
    return {}
  end
  local Json = require("rapidjson")
  local BDCUploadSystem = USubsystemBlueprintLibrary.GetWorldSubsystem(self, UBDCUploadSubsystem)
  local WeaponUseInfoStr = BDCUploadSystem:GetUploadBDCTrackStructInfo("weapon_skill_usage_json")
  local SkillUseInfoStr = BDCUploadSystem:GetSkillUsageTrackInfo()
  local CondemnSkillCount = BDCUploadSystem:GetCondemnSkillUseCount()
  local Ret = {
    weapon_skill_usage_json = "" ~= WeaponUseInfoStr and Json.decode(WeaponUseInfoStr) or {},
    skill_usage_json = "" ~= SkillUseInfoStr and Json.decode(SkillUseInfoStr) or {},
    player_hurt_number = PlayerCharacter:GetTakedDamage(),
    player_damage_number = PlayerCharacter:GetFinalDamage(),
    bullet_jump_number = PlayerCharacter:GetBulletJumpCount(),
    sliding_tackle_number = PlayerCharacter:GetSlideCount(),
    jump_number = PlayerCharacter.UploadBDCTrackInfo and PlayerCharacter.UploadBDCTrackInfo.JumpCount and PlayerCharacter.UploadBDCTrackInfo.JumpCount or 0,
    double_jump_number = PlayerCharacter.UploadBDCTrackInfo and PlayerCharacter.UploadBDCTrackInfo.JumpSecondCount and PlayerCharacter.UploadBDCTrackInfo.JumpSecondCount or 0,
    climb_wall_number = PlayerCharacter.UploadBDCTrackInfo and PlayerCharacter.UploadBDCTrackInfo.JumpWallCount and PlayerCharacter.UploadBDCTrackInfo.JumpWallCount or 0,
    fly_shoot_number = PlayerCharacter:GetFlyShootCount(),
    sentence_number = CondemnSkillCount or 0,
    death_number = PlayerCharacter.UploadBDCTrackInfo and PlayerCharacter.UploadBDCTrackInfo.DeadCount and PlayerCharacter.UploadBDCTrackInfo.DeadCount or 0,
    recovery_number = PlayerCharacter.UploadBDCTrackInfo and PlayerCharacter.UploadBDCTrackInfo.RecoveryCount and PlayerCharacter.UploadBDCTrackInfo.RecoveryCount or 0,
    phantom_damage_json = PlayerCharacter:GetAllPhantomDamage():ToTable(),
    phantom_json = PlayerCharacter:GetCurPhantomInfo()
  }
  return Ret
end

function BP_SinglePlayerController_C:SetStoryModeState(IsOpenStoryMode, Tag)
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  if nil == GameState then
    DebugPrint("Error: GameState is nil")
    return
  end
  if not self.InStoryModeTags then
    self.InStoryModeTags = {}
  end
  if IsOpenStoryMode then
    self.InStoryModeTags[Tag] = 1
  else
    self.InStoryModeTags[Tag] = nil
  end
  local IsInStoryMode = self:GetStoryModeState()
  local IsInStoryModeString = "F"
  if IsInStoryMode then
    IsInStoryModeString = "T"
  end
  GameState:TriggerCondition("InStoryMode", IsInStoryModeString)
  local BattleMainUI = UIManager(self):GetUIObj("BattleMain")
  if BattleMainUI then
    BattleMainUI:InitBtnList()
  end
  if IsOpenStoryMode then
    AudioManager(self):AddAuANotifyForbidTag("StoryMode")
  else
    AudioManager(self):RemoveAuANotifyForbidTag("StoryMode")
  end
end

function BP_SinglePlayerController_C:GetStoryModeState()
  local IsInStoryMode = false
  if not self.InStoryModeTags or IsEmptyTable(self.InStoryModeTags) then
    IsInStoryMode = false
  else
    IsInStoryMode = true
  end
  return IsInStoryMode
end

function BP_SinglePlayerController_C:SetForceFeedbackFromCache()
  local GamepadForceFeedback = EMCache:Get("ForceFeedback")
  local CurMode = self.GameInputModeSubsystem:GetCurrentInputType()
  DebugPrint("@zyh 获取到的GamepadForceFeedback", GamepadForceFeedback)
  if nil == GamepadForceFeedback then
    local DefaultFeedback = DataMgr.Option.ForceFeedback.DefaultValue
    if "True" == DefaultFeedback then
      DefaultFeedback = true
    else
      DefaultFeedback = false
    end
    EMCache:Set("ForceFeedback", DefaultFeedback)
    if CurMode == ECommonInputType.Gamepad then
      self.bForceFeedbackEnabled = DefaultFeedback
    else
      self.bForceFeedbackEnabled = false
    end
  elseif CurMode == ECommonInputType.Gamepad then
    self.bForceFeedbackEnabled = GamepadForceFeedback
  else
    self.bForceFeedbackEnabled = false
  end
end

function BP_SinglePlayerController_C:SwitchForceFeedback(bForceFeedback)
  local CurMode = self.GameInputModeSubsystem:GetCurrentInputType()
  if CurMode == ECommonInputType.Gamepad then
    self.bForceFeedbackEnabled = bForceFeedback
  end
  EMCache:Set("ForceFeedback", bForceFeedback)
end

function BP_SinglePlayerController_C:ChangeForceFeedbackByDevice(CurInputDevice, CurGamepadName)
  if CurInputDevice == ECommonInputType.Gamepad then
    local GamepadForceFeedback = EMCache:Get("ForceFeedback")
    self.bForceFeedbackEnabled = GamepadForceFeedback
  else
    self.bForceFeedbackEnabled = false
  end
end

function BP_SinglePlayerController_C:SetForceFeedbackScaleFromCache()
  local FeedbackScale = EMCache:Get("ForceFeedbackScale")
  local ScaleValue
  if not FeedbackScale then
    local DefaultScale = DataMgr.Option.ForceFeedbackScale and tonumber(DataMgr.Option.ForceFeedbackScale.SubOptionDefaultValue[2]) or 2
    ScaleValue = Const.ForceFeedbackScale[DefaultScale]
    EMCache:Set("ForceFeedbackScale", DefaultScale)
  else
    ScaleValue = Const.ForceFeedbackScale[FeedbackScale]
  end
  self.ForceFeedbackScale = ScaleValue
end

function BP_SinglePlayerController_C:SwitchForceFeedbackScale(Scale)
  local ScaleValue = Const.ForceFeedbackScale[Scale]
  self.ForceFeedbackScale = ScaleValue
  EMCache:Set("ForceFeedbackScale", Scale)
  local ForceEffectObject = LoadObject("/Game/AssetDesign/Controller/FE_Light.FE_Light")
  if ForceEffectObject then
    self:K2_ClientPlayForceFeedback(ForceEffectObject, "SettingTest", false, true, false)
  end
end

function BP_SinglePlayerController_C:GetEmCache(OptionId)
  local Res = SettingUtils.GetEMCacheForBL(OptionId)
  if type(Res) == "number" then
    return Res, false
  elseif type(Res) == "boolean" then
    return -1, Res
  end
  return -1, false
end

AssembleComponents(BP_SinglePlayerController_C)
return BP_SinglePlayerController_C
