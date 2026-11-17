local EffectResults = require("BluePrints.Combat.BattleLogic.EffectResults")
local LuaConst = require("EMLuaConst")
local MiscUtils = require("Utils.MiscUtils")

local function DungeonPreloadLog(...)
  if LuaConst.bDungeonPlayerPreloadDebug then
    DebugPrint("DungeonPlayerPreload@", ...)
  end
end

local Component = {}
local AI_DEBUG_BATTLE_PET_HIDE = "AIDeBug_BattlePetHide"

function Component:RegisterInfo(Info)
  if Info then
    self.InfoForInit = Info
  end
  self:TryInitCharacterInfo("InitInfo")
end

function Component:OnRep_ServerBornInfo()
  self.BornInfo = EffectResults.UnpackEffectStruct(self.ServerBornInfo)
end

function Component:OnRep_ServerInitSuccessOld()
  if self.ServerInitSuccess == true then
    print(_G.LogTag, "OnRep_ServerInitSuccess")
    self.AppearanceSuit = EffectResults.UnpackEffectStruct(self.ServerAppearanceSuit)
    self.InfoForInit = self:GetInfoForInit()
    if self.IsFromCache then
      self.InfoForInit.InitType = "FromCache"
    end
    self:SetActorHideTag("login", true)
    self:TryInitCharacterInfo("InitInfo")
  end
end

function Component:GetInfoForInit()
  return {
    RoleId = self.CurrentRoleId,
    UnitId = self.UnitId,
    ShadowModelId = self.ShadowModelId,
    AppearanceSuit = self.AppearanceSuit or EffectResults.UnpackEffectStruct(self.ServerAppearanceSuit)
  }
end

function Component:BeginInitInfo()
  print(_G.LogTag, "BeginInitInfo")
  if self.InitSuccess then
    Battle(self):ShowBattleError("CharacterInitLogic InitSuccess is true, do not init again", self.InitSuccess)
    return
  end
  self:InitCharacterInfo()
end

function Component:InitCharacterInfoForRegionPlayer(Info)
  Info = Info or self.InfoForInit
  if not Info then
    print(_G.LogTag, "InitInfo is nil")
    return
  end
  self.CacheInfo = Info
  if Info.AppearanceSuit then
    self.CurrentSkinId = Info.AppearanceSuit.SkinId
  else
    self.CurrentSkinId = Info.SkinId
  end
  self.ShadowModelId = Info.ShadowModelId or 0
  self:PreInitInfo(Info)
  local PreloadComp = self:GetCharPreloadComp()
  if PreloadComp then
    local Ids = self:ColletctPartMeshIds(Info.AppearanceSuit)
    PreloadComp:PreloadAssetsForRegionPlayer(Ids, {
      self,
      self.RegionPlayerPendingInit
    })
  else
    self:RegionPlayerPendingInit()
  end
end

function Component:RegionPlayerInitInfo(ObjId, EidOverride)
  local RegionSyncSubsys = UE4.URegionSyncSubsystem.GetInstance(self)
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  if not RegionSyncSubsys then
    print(_G.LogTag, "RegionPlayerInitInfo RegionSyncSubsys is nil")
    return
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    print(_G.LogTag, "RegionPlayerInitInfo Avatar is nil")
    return
  end
  if not Avatar.OtherRoleInfo then
    print(_G.LogTag, "RegionPlayerInitInfo Avatar.TempRoleInfo is nil")
    return
  end
  if not CommonUtils.IsObjIdStr(ObjId) then
    print(_G.LogTag, "RegionPlayerInitInfo ObjId is  not a Legal ObjIdStr")
    return
  end
  local LuaObjId = CommonUtils.Str2ObjId(ObjId)
  local RoleInfo = Avatar.OtherRoleInfo[LuaObjId]
  if not RoleInfo then
    print(_G.LogTag, "RegionPlayerInitInfo RoleInfo is nil")
    return
  end
  if EidOverride and EidOverride > 0 then
    RoleInfo.Eid = EidOverride
  end
  self.CacheInfo = RoleInfo
  if RoleInfo.AppearanceSuit then
    self.CurrentSkinId = RoleInfo.AppearanceSuit.SkinId
  else
    self.CurrentSkinId = RoleInfo.SkinId
  end
  self.ShadowModelId = RoleInfo.ShadowModelId or 0
  self:PreInitInfo(RoleInfo)
  self:RegionPlayerPendingInit()
  self:AddInteractiveComponent()
  RoleInfo.CharEid = self.Eid
  if self.RegionInterComp then
    self.RegionInterComp:InitRegionInfo(self.Eid, LuaObjId)
  end
  if self.RegionInterAddFriendComp then
    self.RegionInterAddFriendComp:InitRegionInfo(self.Eid, LuaObjId)
  end
  if self.RegionInterInviteTeamComp then
    self.RegionInterInviteTeamComp:InitRegionInfo(self.Eid, LuaObjId)
  end
  if self.RegionInterPersonInfoComp then
    self.RegionInterPersonInfoComp:InitRegionInfo(self.Eid, LuaObjId)
  end
  EventManager:FireEvent(EventID.OnlineAddOtherPlayer, self.Eid, RoleInfo.Uid, self, LuaObjId)
  EventManager:FireEvent(EventID.AddRegionIndicatorInfo, self.Eid, RoleInfo.Uid, self:K2_GetActorLocation(), LuaObjId)
  self:RegisterOtherWorldPlayerCharacterToSubSystem(ObjId)
  print(_G.LogTag, "RegionPlayerInitInfo Spawn Other Player Character Success Init", RoleInfo.IsCrouching)
  if RoleInfo.MountDatas and 0 ~= RoleInfo.MountDatas.MountId then
    RoleInfo.IsCrouching = false
    self:EnableBattleMount(RoleInfo.MountDatas.MountId, 0, true)
    if LuaConst.bEnableMountPassenger then
      local DriverAvatar = GWorld:GetAvatar()
      if DriverAvatar and DriverAvatar.OtherRoleInfo then
        for PassengerObjId, PassengerInfo in pairs(DriverAvatar.OtherRoleInfo) do
          if PassengerInfo.MountDatas and PassengerInfo.MountDatas.PassengerDriverEid == LuaObjId then
            local Passenger = DriverAvatar:GetBornedChar(PassengerObjId)
            if Passenger then
              Passenger:ReceiveMountPassengerState_Lua(true, self, PassengerInfo.MountDatas.PassengerSocketName)
            end
          end
        end
        if DriverAvatar.LocalMountPassengerInfo and DriverAvatar.LocalMountPassengerInfo.IsMountPassenger and DriverAvatar.LocalMountPassengerInfo.PassengerDriverEid == LuaObjId then
          local Player = UE4.UGameplayStatics.GetPlayerCharacter(GWorld.GameInstance, 0)
          if Player then
            Player:ReceiveMountPassengerState_Lua(true, self, DriverAvatar.LocalMountPassengerInfo.PassengerSocketName)
          end
        end
      end
    end
  end
  if LuaConst.bEnableMountPassenger and RoleInfo.MountDatas and RoleInfo.MountDatas.IsMountPassenger and RoleInfo.MountDatas.PassengerDriverEid then
    RoleInfo.IsCrouching = false
    local Driver = Avatar:GetBornedChar(RoleInfo.MountDatas.PassengerDriverEid)
    if not Driver and Avatar.Eid == RoleInfo.MountDatas.PassengerDriverEid then
      Driver = UE4.UGameplayStatics.GetPlayerCharacter(GWorld.GameInstance, 0)
    end
    if Driver then
      self:ReceiveMountPassengerState_Lua(true, Driver, RoleInfo.MountDatas.PassengerSocketName)
    end
  end
  if RoleInfo.IsCrouching then
    self:SetCrouch(true)
  else
    self:SetCrouch(false)
  end
end

function Component:ColletctPartMeshIds(AppearanceSuitInfo)
  if not self.CharacterFashion then
    return {}
  end
  local PartMeshIds = {}
  self.CharacterFashion:ColletctPartMeshIds(AppearanceSuitInfo, PartMeshIds)
  return PartMeshIds
end

function Component:RegionPlayerPendingInit()
  print(_G.LogTag, "RegionPlayerPendingInit")
  if not self.CacheInfo then
    return
  end
  local Info = self.CacheInfo
  if not self.InitSuccess then
    self:RealInitInfo(Info)
  end
end

function Component:InitCharacterInfo(Info)
  Info = Info or self.InfoForInit
  if not Info then
    print(_G.LogTag, "InitInfo is nil")
    return
  end
  self.CacheInfo = Info
  if Info.AppearanceSuit then
    self.CurrentSkinId = Info.AppearanceSuit.SkinId
  else
    self.CurrentSkinId = Info.SkinId
  end
  self.ShadowModelId = Info.ShadowModelId or 0
  self:PreInitInfo(Info)
  self:PrepareWaitInitTags()
  local bStartDungeonPreload = false
  if self:GetWaitInitTag(Const.CharWaitInitTag.AssetsLoading) and self:NeedDungeonPlayerPreload() then
    bStartDungeonPreload = self:StartDungeonPlayerPreload()
    if not bStartDungeonPreload then
      self:SetWaitInitTag(false, Const.CharWaitInitTag.AssetsLoading)
    end
  end
  if not bStartDungeonPreload and not self.InitSuccess and IsEmptyTable(self.WaitInitTags) then
    self:RealInitInfo(Info)
  end
  if self.FromArmory then
    self.Mesh.bComponentUseFixedSkelBounds = false
    self.Mesh.bHasValidBodies = true
  end
end

function Component:AuthorityPreInitInfo(Info)
  if 0 == self.Eid then
    if Info.Eid ~= nil then
      self:SetEid(Info.Eid)
    else
      local GameMode = UE4.UGameplayStatics.GetGameMode(self)
      if GameMode then
        self:SetEid(GameMode:GetBattleEid())
      end
    end
  end
  self:SetDirectSource(Info.DirectSource and Info.DirectSource.Eid)
  self:RawRemoveAllBuff(true)
  self:DestroyActorOnDead_CPP(false, EDeathReason.NoReason, true)
  self:ClearSkill()
  self:ClearAttrs()
  self:ServerResourceDisableBattleMount(true)
end

function Component:ClientPreInitInfo(Info)
  self:DestroyAllCreatures(ECreatureDeathWithCreator.Destroy, EDeathReason.CreatureRawDestroy)
end

function Component:UnpackAvatarInfoNew(Context)
  local AvatarInfo = Context:GetLuaTable("AvatarInfo")
  if not AvatarInfo then
    return
  end
  self.AvatarInfo = AvatarInfo
  local RoleInfo = AvatarInfo.RoleInfo
  if IsAuthority(self) then
    self:SetCurrentExcelWeaponExpand(RoleInfo and RoleInfo.CurrentExcelWeaponExpand or {})
  end
  if RoleInfo then
    for Key, Value in pairs(RoleInfo) do
      if type(Value) == "number" then
        if not Context.IntParams:Find(Key) then
          Context.IntParams:Add(Key, Value)
        end
      elseif type(Value) == "boolean" then
        if not Context.BoolParams:Find(Key) then
          Context.BoolParams:Add(Key, Value)
        end
      elseif type(Value) == "table" and not Context:GetLuaTable(Key) then
        Context:AddLuaTable(Key, Value)
      end
    end
  end
  if not Context:GetLuaTable("MeleeWeapon") then
    Context:AddLuaTable("MeleeWeapon", AvatarInfo.MeleeWeapon)
  end
  if not Context:GetLuaTable("RangedWeapon") then
    Context:AddLuaTable("RangedWeapon", AvatarInfo.RangedWeapon)
  end
  if not Context:GetLuaTable("UltraWeapons") then
    Context:AddLuaTable("UltraWeapons", AvatarInfo.UltraWeapons)
  end
end

function Component:UnpackAvatarInfo(Info)
  if Info.UseMasterRole then
    return
  end
  local AvatarInfo = Info.AvatarInfo
  if AvatarInfo then
    for Key, Value in pairs(AvatarInfo) do
      if not Info[Key] then
        Info[Key] = Value
      end
    end
  end
  Info.AvatarInfo = nil
  local RoleInfo = Info.RoleInfo
  if RoleInfo then
    for Key, Value in pairs(RoleInfo) do
      if not Info[Key] then
        Info[Key] = Value
      end
    end
  end
  Info.RoleInfo = nil
end

function Component:PreInitInfo(Info)
  self:UnpackAvatarInfo(Info)
  if IsAuthority(self) then
    self:SetCurrentExcelWeaponExpand(Info.CurrentExcelWeaponExpand or {})
  end
  self.FromOtherWorld = Info.FromOtherWorld or false
  self.FromArmory = Info.FromArmory or false
  if self.FromOtherWorld and not self.FromArmory and not Info.IsDungeonEnd and self:IsPlayer() then
    if IsValid(self.AudioListener) then
      self.AudioListener:K2_DestroyComponent(self)
    end
    self.AudioListener = nil
  end
  self.IsSettlementOtherRole = Info.IsSettlementOtherRole or false
  self.InfoForInit = Info
  if Info.ChangeRole then
    self:ResetIdle()
  end
  self:SetActorHideTag("login", true)
  if not self.BornInfo then
    self.BornInfo = EffectResults.Result()
  end
  if IsAuthority(self) then
    self:AuthorityPreInitInfo(Info)
  else
    self:ClientPreInitInfo(Info)
  end
  self.InitSuccess = false
  self.UnitId = Info.UnitId
  self.PreRoleId = self.CurrentRoleId
  self:SetCurrentRoleId(Info.RoleId)
  self:SetExtraModelIds()
  self:PreloadSummonMonster(self.PreRoleId)
  self.BattleCharInfo = self:GetDataInfo(self.CurrentRoleId)
  self.WaitInitTags = {}
  self.CacheInfo = Info
  self.bCharacterActive = true
  self.PlayDieEffect = false
  self.PlayBodyAccessoryEffect = false
end

function Component:PreInitAssets(Info)
end

function Component:PrepareWaitInitTags()
  if not self.IsSimplePlayer and self:NeedPreloadAssets() then
    self:SetWaitInitTag(true, Const.CharWaitInitTag.AssetsLoading)
  end
  if self:NeedDungeonPlayerPreload() then
    self:SetWaitInitTag(true, Const.CharWaitInitTag.AssetsLoading)
  end
  if not IsEmptyTable(self.WaitInitTags) then
    self:SetCharacterActive(false, "Init")
  end
end

function Component:NeedDungeonPlayerPreload()
  if IsDedicatedServer(self) or self.IsSimplePlayer then
    return false
  end
  if not self:IsPlayer() then
    return false
  end
  if not LuaConst.EnablePIEDungeonPlayerPreload and UE4.URuntimeCommonFunctionLibrary.IsPlayInEditor(self) then
    return false
  end
  if self.FromOtherWorld then
    return false
  end
  if not GWorld or not GWorld:GetAvatar() then
    return false
  end
  local GameInstance = GWorld.GameInstance
  if GameInstance and GameInstance.IsInTempScene and GameInstance:IsInTempScene() then
    return false
  end
  local Travel = WorldTravelSubsystem(self)
  if not Travel or not Travel:IsDungeonWorld() then
    return false
  end
  if self:IsMainPlayer() then
    return LuaConst.EnableMainPlayerDungeonPreload == true
  end
  if IsClient(self) and self:GetLocalRole() == Const.ROLE_SimulatedProxy then
    return true == LuaConst.EnableTeammateDungeonPreload
  end
  return false
end

function Component:GetDungeonPlayerPreloadElapsedMS()
  if not self.DungeonPlayerPreloadStartTime then
    return 0
  end
  return (UE4.UGameplayStatics.GetRealTimeSeconds(self) - self.DungeonPlayerPreloadStartTime) * 1000
end

function Component:StartDungeonPlayerPreload()
  local PreloadSystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self, UE4.URolePreloadGameInstanceSubsystem)
  if not PreloadSystem or not PreloadSystem:EnableOptimization() then
    DungeonPreloadLog("预加载系统不可用(EnableOptimization=false)，跳过等待", self.Eid, self.CurrentRoleId)
    return false
  end
  self.DungeonPlayerPreloadGen = (self.DungeonPlayerPreloadGen or 0) + 1
  local Gen = self.DungeonPlayerPreloadGen
  self.DungeonPlayerPreloadFinished = false
  self.DungeonPlayerPreloadStartTime = UE4.UGameplayStatics.GetRealTimeSeconds(self)
  local TimeOut = LuaConst.DungeonPlayerPreloadTimeOut or 10.0
  DungeonPreloadLog("发起按玩家预加载", self.Eid, self.CurrentRoleId, "IsMain=" .. tostring(self:IsMainPlayer()), "超时=" .. tostring(TimeOut) .. "s")
  self:AddTimer(TimeOut, function()
    if self.DungeonPlayerPreloadGen ~= Gen or self.DungeonPlayerPreloadFinished then
      return
    end
    self.DungeonPlayerPreloadFinished = true
    DungeonPreloadLog(string.format("资产预加载超时放行 实际耗时 %.1f ms", self:GetDungeonPlayerPreloadElapsedMS()), self.Eid, self.CurrentRoleId)
    self:SetWaitInitTag(false, Const.CharWaitInitTag.AssetsLoading)
  end, false)
  local Started = PreloadSystem:PreloadDungeonPlayerAssets(self, {
    self,
    function(_, bSuccess)
      if self.DungeonPlayerPreloadGen ~= Gen or self.DungeonPlayerPreloadFinished then
        return
      end
      self.DungeonPlayerPreloadFinished = true
      DungeonPreloadLog(string.format("资产预加载完成 实际耗时 %.1f ms", self:GetDungeonPlayerPreloadElapsedMS()), self.Eid, self.CurrentRoleId, "bSuccess=" .. tostring(bSuccess))
      self:SetWaitInitTag(false, Const.CharWaitInitTag.AssetsLoading)
    end
  })
  if not Started then
    self.DungeonPlayerPreloadFinished = true
    DungeonPreloadLog("未发起(无路径或同 UnitId 已有缓存)，跳过等待", self.Eid, self.CurrentRoleId)
    return false
  end
  return true
end

function Component:NeedPreloadAssets()
  if self.GetCharPreloadComp and self:GetCharPreloadComp() then
    return self:GetCharPreloadComp():NeedPreloadAssets()
  end
  return false
end

function Component:NeedCacheLoadAssets()
  local IsPIE = UE4.URuntimeCommonFunctionLibrary.IsPlayInEditor(self)
  if IsPIE or IsDedicatedServer(self) then
    return false
  end
  if self:NeedDungeonPlayerPreload() then
    return false
  end
  local Res = false
  if self.GetCharPreloadComp and self:GetCharPreloadComp() then
    Res = self:GetCharPreloadComp():NeedCacheLoadAssets()
  end
  if Res then
    local GameState = UE4.UGameplayStatics.GetGameState(self)
    print(_G.LogTag, "---NeedCacheLoadAssets---", GameState.bPreloadAssetsReady, self.DelayCacheLoadPlayerAssets)
    if not GameState.bPreloadAssetsReady then
      self.DelayCacheLoadPlayerAssets = true
      Res = false
    end
  end
  return Res
end

function Component:RealInitInfo(Info)
  if IsAuthority(self) and not self.FromOtherWorld then
    self:AuthorityInitInfo(Info)
    self:SnapShotInitInfo(Info)
  end
  self:CommonInitInfo(Info)
  if IsStandAlone(self) or not IsAuthority(self) then
    self:ClientInitInfo(Info)
  end
  self.ServerInitSuccess = true
  self.InitSuccess = true
  self:ApplyCommonURO()
  self:PostInitInfo(Info)
  if Info.PreReadyCallback then
    Info.PreReadyCallback(self)
  end
  self:OnCharacterReady(Info)
  self:SetIsCharacterReady(true)
  if Info.LoadFinishCallback then
    Info.LoadFinishCallback(self)
  end
  if self:NeedCacheLoadAssets() then
    self:GetCharPreloadComp():CacheLoadAssets()
  end
  self:OnCharacterInitOver()
  if not self:IsMainPlayer() then
    return
  end
  self.ShouldTickVisible = true
  if self.RangedWeapon == nil then
    return
  end
  local RangedWeaponId = self.RangedWeapon.WeaponId
  local WeaponData = DataMgr.BattleWeapon[RangedWeaponId]
  if WeaponData and WeaponData.IsForceEnablePhysics then
    if UE4.UCharacterFunctionLibrary.SetMonsterPhysicsForceEnable(self:GetWorld(), true) then
      DebugPrint("@gulinan RealInitInfo Enable physics, WeaponId: ", RangedWeaponId)
    end
  elseif UE4.UCharacterFunctionLibrary.SetMonsterPhysicsForceEnable(self:GetWorld(), false) then
    DebugPrint("@gulinan RealInitInfo Disable physics, WeaponId: ", RangedWeaponId)
  end
end

function Component:PostInitInfo(Info)
  if not self.bCharacterActive then
    self:SetCharacterActive(true, "Init")
  end
  if self:IsMonster() then
    self:DelayAdjustIfPossibleButAlwaysSpawn()
  end
  self.CacheInfo = nil
  if self:IsMainPlayer() then
    self:ClearInputCache()
  end
end

function Component:SetCharacterActive(bActive, Tag)
  self.bCharacterActive = bActive
  if not self.bCharacterActive then
    self:SetActorHideTag(Tag, true)
    self:AddGravityModifier(UE4.EGravityModifierTag.CharInit, 0)
    self:GetMovementComponent().Velocity = FVector(0, 0, 0)
    self.DefaultCapsuleCollisionType = self.CapsuleComponent:GetCollisionEnabled()
    self.CapsuleComponent:SetCollisionEnabled(ECollisionEnabled.NoCollision)
    if self.MonsterHitedCapsule then
      self.DefaultHitCapsuleCollisionType = self.MonsterHitedCapsule:GetCollisionEnabled()
      self.MonsterHitedCapsule:SetCollisionEnabled(ECollisionEnabled.NoCollision)
    else
      self.DefaultHitCapsuleCollisionType = ECollisionEnabled.NoCollision
    end
  else
    self:SetActorHideTag(Tag, false)
    self.CapsuleComponent:SetCollisionEnabled(self.DefaultCapsuleCollisionType)
    if self.MonsterHitedCapsule then
      self.MonsterHitedCapsule:SetCollisionEnabled(self.DefaultHitCapsuleCollisionType)
    end
    self:RemoveGravityModifier(UE4.EGravityModifierTag.CharInit)
  end
end

function Component:SetWaitInitTag(bWait, Tag)
  self.WaitInitTags[Tag] = bWait or nil
  if IsEmptyTable(self.WaitInitTags) then
    self:RealInitInfo(self.CacheInfo)
  end
end

function Component:GetWaitInitTag(Tag)
  return not IsEmptyTable(self.WaitInitTags) and self.WaitInitTags[Tag]
end

function Component:CommonInitInfo(Info)
  Battle(self):AddEntity(self.Eid, self)
  self:InitCharacterTag()
  if Info.FromOtherWorld then
  else
    self:AddRoleSkill(self.CurrentRoleId, self:GetSkillInitInfo(Info.SkillInfos))
  end
  self.CurrentSkinId = Info.AppearanceSuit and Info.AppearanceSuit.SkinId or Info.SkinId
  self.ShadowModelId = Info.ShadowModelId or 0
  if self.CurrentCompositeMesh then
    self.CurrentCompositeMesh = nil
  end
  self:LoadCurrentModel()
  self.EnableAnimGravity = 0
  self.UsingAnimGravity = false
  self.bJetJump = false
  self.EnableAnimFly = false
  if self.BattleCharInfo then
    self.bJetJump = self.BattleCharInfo.EnableJetJump or false
    self.EnableAnimFly = self.BattleCharInfo.EnableAnimFly or false
  end
  print(_G.LogTag, "bJetJump", self.bJetJump)
  self:PlayerCommonInit(Info)
end

function Component:LoadCurrentModel()
  self:GetCharModelComponent():LoadCurrentModel()
end

function Component:AuthorityInitInfo(Info)
  self.UnitType = Info.UnitType
  if not self:IsAIControlled() then
    local Level = Info.Level or 1
    self:SetAttr("Level", Level)
    self:SetCharLevel(Level)
    self:SetAttr("Exp", Info.Exp or 0)
    self:SetAttr("GradeLevel", Info.GradeLevel or Const.DefaultCharGrade)
    self:SetAttr("EnhanceLevel", Info.EnhanceLevel or 0)
    if Info.Camp then
      self:SetCamp(Info.Camp)
    end
  end
  self:SetTableAttr(Info.ReplaceAttrs)
  if self:IsPlayer() then
    self:SetStartLevelId()
  else
    self:UpdateCurrentLevelId()
    if self.CurrentLevelId:Length() > 0 then
      self:SetSpawnLevelId(self.CurrentLevelId:Get(1))
    end
  end
  self.AvatarQuestRoleID = Info.AvatarQuestRoleID or 0
end

function Component:SetPlayerInfo(Info)
  self.EndPointTransform = nil
  if Info.PlayerHp then
    self:SetHpFromInitRestore(math.min(Info.PlayerHp, self:GetAttr("MaxHp")))
    self:CalcHpPercent()
  end
  if Info.PlayerSp then
    self:SetAttr("Sp", math.min(Info.PlayerSp, self:GetAttr("MaxSp")))
  end
  if Info.PlayerES then
    self:SetAttr("ES", math.min(Info.PlayerES, self:GetAttr("MaxES")))
  end
  if Info.DeathInfo then
    self:SetDeathInfo(Info.DeathInfo)
  end
end

function Component:SnapShotInitInfo(Info)
end

function Component:GetAvatarBuffList()
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  local PlayerController, AvatarBuffs
  if self:IsPhantom() then
    PlayerController = self.PhantomOwner:GetController()
  else
    PlayerController = self:GetController()
  end
  if GameMode and PlayerController then
    if IsStandAlone(PlayerController) then
      local Avatar = GWorld:GetAvatar()
      if Avatar then
        AvatarBuffs = Avatar.ServerBuffs
      end
    else
      local AvatarEid = PlayerController.AvatarEidStr
      local AvatarInfo = GameMode.AvatarInfos[AvatarEid]
      if not AvatarInfo then
        return
      end
      AvatarBuffs = AvatarInfo.PlayerInfo.ServerBuffs
    end
  end
  return AvatarBuffs
end

function Component:GetAvatarBuffList_Cpp()
  local AvatarBuffs = self:GetAvatarBuffList() or {}
  local RetArr = TArray(UE4.FAvatarBuffInfo)
  if AvatarBuffs then
    for _, BuffInfo in pairs(AvatarBuffs) do
      local BuffInfoCpp = UE4.FAvatarBuffInfo()
      BuffInfoCpp.BuffId = BuffInfo.BuffId
      BuffInfoCpp.BuffLevel = BuffInfo.Level
      RetArr:Add(BuffInfoCpp)
    end
  end
  return RetArr
end

function Component:InitAvatarBuffs()
  local AvatarBuffs = self:GetAvatarBuffList()
  local Battle = Battle(self)
  if AvatarBuffs then
    for _, BuffInfo in pairs(AvatarBuffs) do
      local BuffData = DataMgr.Buff[BuffInfo.BuffId]
      if not BuffData or 1 == BuffData.IsAvatarBuff and not self:IsPlayer() then
      elseif Battle then
        Battle:AddAvatarBuffToTarget(self, self, BuffInfo.BuffId, -1, 0, BuffInfo.Level)
      end
    end
  end
end

function Component:ClientInitInfo(Info)
  if Info.FromOtherWorld then
    self:SetCharacterTagIdle()
    return
  end
  if self:IsPlayer() and not Info.ChangeRole then
    if self:JudgeIfPlayLevelEnter() and not Info.ChangeRole then
      self:SetCharacterTag("LevelEnter")
      self.ShouldPlayEnterMontage = true
    else
      self:SetCharacterTagIdle()
    end
    self:InitUIWidgetComponent()
    if IsValid(self.BillboardComponent) then
      self.BillboardComponent:InitPlayerBillBoard(self, "Char")
    end
    if self.BP_RecoverInteractiveComponent then
      self.BP_RecoverInteractiveComponent:InitCharInfo()
    end
    if self:IsMainPlayer() and (IsClient(self) or IsStandAlone(self)) then
      self:SetupCameraControlComponent()
      self.UploadBDCTrackInfo = {}
    end
    local PlayerState = self:GetEMPlayerState()
    if PlayerState then
      local WheelIndex = PlayerState.WheelIndex
      DebugPrint("gmy@CharacterInitLogic Component:ClientInitInfo", WheelIndex, self.SquadWheelIndex)
      if WheelIndex > 0 then
        self.SquadWheelIndex = WheelIndex
      else
        self.SquadWheelIndex = -1
      end
    end
  end
  if self:GetLocalRole() == Const.ROLE_AutonomousProxy and self:IsPlayer() then
    self:ServerNotifyAutonomousInit()
  end
end

function Component:FormatWeaponInfo(TempWeapon, DumpWeaponInfo)
  MiscUtils.FormatWeaponInfo(TempWeapon, DumpWeaponInfo)
end

function Component:ClientPlayEnterMontage()
  if not self.ShouldPlayEnterMontage then
    return
  end
  local Callback = {
    OnCompleted = self.OnLevelEnterComplete,
    OnInterrupted = self.OnLevelEnterInterrupted
  }
  if self.PlayerAnimInstance then
    self.PlayerAnimInstance:SetKawaiiPhysics_Cpp("LevelEnter")
  end
  if self.NpcAnimInstance then
    self.NpcAnimInstance:SetKawaiiPhysics_Cpp("LevelEnter")
  end
  self:PlayActionMontage("Interactive/LevelFinish", "LevelEnter_Montage", Callback)
end

function Component:OnCharacterReady(Info)
  self:SetActorHideTag("login", false)
  if Info.UltraWeapons then
    local ValidUltraWeapons = {}
    for _, WeaponInfo in ipairs(Info.UltraWeapons) do
      if WeaponInfo.WeaponId and 0 ~= WeaponInfo.WeaponId then
        table.insert(ValidUltraWeapons, WeaponInfo)
      end
    end
    Info.UltraWeapons = ValidUltraWeapons
  end
  if Info.FromOtherWorld then
    if self.PreviewModel then
      self:ClearWeapon()
    else
      if Info.IsDungeonEnd then
        self:ServerSetUpWeapons(Info.MeleeWeapon, Info.RangedWeapon, Info.UltraWeapons)
      else
        self:ServerSetUpWeapons(Info.MeleeWeapon, Info.RangedWeapon, nil)
      end
      if Info.ShowWeapon then
        self:ChangeUsingWeaponByType(Info.ShowWeapon)
      end
    end
    self.DontInitColor = true
    self:HandleModelFashion()
    self.Overridden.OnCharacterReady(self)
    self.Overridden.ReceiveBeginPlay(self)
    self:ReceiveOnCharacterReady()
    if not Info.IsDungeonEnd then
      self:HandleHidePet(Info)
    end
    return
  end
  self:GetBossDestructableComponent()
  local IsAut = IsAuthority(self)
  if IsAut then
    if not self:IsSummonMonster() then
      self:ServerSetRoleMod(Info.RoleId, Info.ModPassives, false)
    end
    self:ServerSetUpWeapons(Info.MeleeWeapon, Info.RangedWeapon, Info.UltraWeapons)
    self:InitAllWeaponModifier(Info.ReplaceAttrs)
    self:ServerSetUpDestructableBody()
    self:InitAvatarBuffs(Info)
    if Info.Pet and self:IsPlayer() then
      local PetId = Info.Pet.PetId
      local CurBattlePet = self:GetBattlePet()
      if PetId then
        local AffixList = TArray(0)
        if Info.Pet.EntryIds then
          for i, EntryId in ipairs(Info.Pet.EntryIds) do
            local Data = DataMgr.PetEntry[EntryId]
            if Data then
              AffixList:Add(EntryId)
            end
          end
        end
        if CurBattlePet and 0 ~= CurBattlePet.BattlePetId then
          self:ServerRemoveBattlePet()
        end
        local PetLevel = Info.Pet.PetLevel or 1
        self:ServerSetBattlePet(PetId, PetLevel, true, AffixList)
        self:HandleHidePet()
      end
    end
    if Info.DNASeasonAffixes then
      require("BluePrints.Combat.DNASeason.DNASeasonAffixLibrary").InitFromDump(self, Info.DNASeasonAffixes)
    end
  elseif self.GetAccessories then
    for _, Accessory in pairs(self:GetAccessories()) do
      Accessory:InitAccessoryInfo(Accessory.AccessoryId)
    end
  end
  print(_G.LogTag, "LXZ OnCharacterReady", self:GetName(), self:IsMainPlayer(), Info.ChangeRole)
  if self:IsMainPlayer() and not Info.ChangeRole then
    local FXPreloadGameInstanceSubsystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self, UE4.UFXPreloadGameInstanceSubsystem)
    if FXPreloadGameInstanceSubsystem then
      local ModelId = self:GetCharModelComponent():GetCurrentModelId()
      local ModelData = DataMgr.Model[ModelId]
      local Prefix = ModelData.MontagePrefix
      if Prefix and string.find(Prefix, "_") == string.len(Prefix) then
        Prefix = string.sub(Prefix, 1, -2)
        FXPreloadGameInstanceSubsystem:PreloadCharacterFX(Prefix)
      end
    end
    self:AddInteractiveTrigger()
    local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
    local LoadingUI = GameInstance:GetLoadingUI()
    if LoadingUI and LoadingUI.bIsInLoading then
      self:SetCanInteractiveTrigger(false, "Loading")
    end
  end
  self:SetInteractiveTriggerDistance(self:GetAttr("DropDistance"))
  if self:IsPlayer() and not Info.ChangeRole then
    local function ClientTryEndLoading()
      local GameState = UE4.URuntimeCommonFunctionLibrary.GetCurrentGameState(self)
      
      if not GameState.PlayerReady then
        GameState.PlayerReady = true
        GameState:TryEndLoading("PlayerReady")
      end
    end
    
    if IsAuthority(self) then
      self:InitRegionBattleStateObject()
      if self:GetController() then
        local GameMode = UE4.UGameplayStatics.GetGameMode(self)
        local AvatarEidStr = self:GetController().AvatarEidStr
        if GameMode.LevelLoader and not GameMode.AlreadyInit then
          GameMode.LevelLoader:SetInitTrans(self:GetOwner())
        end
        GameMode:OnCharacterReady(AvatarEidStr, self)
        GameMode:TryTriggerOnInit(AvatarEidStr)
        self:TryCreatePhantomBySquad(GameMode, AvatarEidStr)
      end
    else
      ClientTryEndLoading()
    end
    if IsStandAlone(self) then
      ClientTryEndLoading()
    end
  end
  if IsDedicatedServer(self) and IsAuthority(self) and self.BornInfo and not self.BornInfo.IsEmpty then
    self.ServerBornInfo = self.BornInfo:ToEffectStruct()
  end
  self:ZeroComboCount(UE4.EClearComboReason.Timelimit)
  self.DontInitColor = true
  self:HandleModelFashion()
  self:RefreshActorHideTag()
  self.Overridden.OnCharacterReady(self)
  self.Overridden.ReceiveBeginPlay(self)
  self:ReceiveOnCharacterReady()
  if not self:IsMainPlayer() and (self:IsPlayer() or self:IsPhantom()) then
    EventManager:FireEvent(EventID.ShowTeammateBloodUI, self.Eid, self:IsPlayer(), self)
  end
  if self:IsMainPlayer() then
    if Info.ChangeRole then
      EventManager:FireEvent(EventID.ChangeRole)
    end
    local Controller = self:GetController()
    Controller:ForbidWeapon()
    if IsClient(self) or IsStandAlone(self) then
      self:InitSceneStartUI()
    end
    EventManager:FireEvent(EventID.OnMainCharacterInitReady, self.Eid)
    EventManager:FireEvent(EventID.OnCharacterInitSuitRecover)
  else
    EventManager:FireEvent(EventID.OnCharacterInitReady, self.Eid)
  end
  if self:IsPhantom() then
    EventManager:FireEvent(EventID.OnPhantomInitReady, self.Eid)
  end
  if Info.ChangeRole then
    self.WeaponPos = Const.Shoulder
    if not self:IsNPC() then
      self.EMAnimInstance = self.Mesh:GetAnimInstance()
      if self.EMAnimInstance and not self.EMAnimInstance.Begining then
        self.EMAnimInstance:AnimInstanceRestart()
      end
    else
      self.NpcAnimInstance = self.Mesh:GetAnimInstance()
      if self.NpcAnimInstance and not self.NpcAnimInstance.Begining then
        self.NpcAnimInstance:AnimInstanceRestart()
      end
    end
  end
  if IsAuthority(self) then
    self:SetPlayerInfo(Info)
  end
  self.InfoForInit.ChangeRole = true
  if IsDedicatedServer(self) or self.IsMainPlayer and self:IsMainPlayer() then
    self:CheckAndApplyDungeonForbidSkills()
  end
end

function Component:HandleHidePet(Info)
  if Info then
    AIDeBugLog.Log(AI_DEBUG_BATTLE_PET_HIDE, "APPLY_SOURCE", {
      Source = "Info",
      IsPlayer = self:IsPlayer(),
      InfoShowPet = Info.ShowPet,
      Next = self:IsPlayer() and "APPLY_DONE" or "DONE"
    })
    if self:IsPlayer() then
      local bHidePet = Info.ShowPet == false
      self:HideBattlePet("ArmoryHidePet", bHidePet)
      AIDeBugLog.Done(AI_DEBUG_BATTLE_PET_HIDE, {
        Source = "Info",
        ShowPet = Info.ShowPet,
        bHidePet = bHidePet,
        Tag = "ArmoryHidePet"
      })
    end
  else
    local bHidePet = false
    local Avatar = GWorld:GetAvatar()
    if Avatar then
      bHidePet = not Avatar.ShowPet
      AIDeBugLog.Log(AI_DEBUG_BATTLE_PET_HIDE, "APPLY_SOURCE", {
        Source = "Avatar",
        AvatarShowPet = Avatar.ShowPet,
        bHidePet = bHidePet,
        Next = "APPLY_DONE"
      })
    else
      local Controller = self:GetController()
      local GameMode = UE4.UGameplayStatics.GetGameMode(self)
      if GameMode and Controller then
        local AvatarEid = Controller.AvatarEidStr
        local AvatarInfo = GameMode.AvatarInfos[AvatarEid]
        local PlayerInfo = AvatarInfo and AvatarInfo.PlayerInfo
        if PlayerInfo then
          bHidePet = not PlayerInfo.ShowPet
          AIDeBugLog.Log(AI_DEBUG_BATTLE_PET_HIDE, "APPLY_SOURCE", {
            Source = "GameModePlayerInfo",
            AvatarEid = AvatarEid,
            ShowPet = PlayerInfo.ShowPet,
            bHidePet = bHidePet,
            Next = "APPLY_DONE"
          })
        else
          AIDeBugLog.Abort(AI_DEBUG_BATTLE_PET_HIDE, "APPLY_SOURCE", "ShowPetMissing", {
            AvatarEid = AvatarEid,
            HasAvatarInfo = nil ~= AvatarInfo,
            HasPlayerInfo = nil ~= PlayerInfo,
            DefaultHide = bHidePet
          })
        end
      else
        AIDeBugLog.Abort(AI_DEBUG_BATTLE_PET_HIDE, "APPLY_SOURCE", "SourceMissing", {
          HasController = nil ~= Controller,
          HasGameMode = nil ~= GameMode,
          DefaultHide = bHidePet
        })
      end
    end
    self:HideBattlePet("ArmoryHidePet", bHidePet)
    AIDeBugLog.Done(AI_DEBUG_BATTLE_PET_HIDE, {
      Source = "NoInfo",
      bHidePet = bHidePet,
      Tag = "ArmoryHidePet"
    })
  end
end

function Component:CheckAndApplyDungeonForbidSkills()
  DebugPrint("lgc@ CheckAndApplyDungeonForbidSkills")
  if not self.ForbidAllSkillsByBuff then
    return
  end
  local DungeonId = GWorld.GameInstance:GetCurrentDungeonId()
  if GWorld.GameInstance:IsNullDungeonId(DungeonId) then
    DebugPrint("lgc@ CheckAndApplyDungeonForbidSkills NullDungeonId")
    self:ForbidAllSkillsByBuff(false)
    return
  end
  local DungeonData = DataMgr.Dungeon[DungeonId]
  if not DungeonData then
    DebugPrint("lgc@ CheckAndApplyDungeonForbidSkills not DungeonData")
    self:ForbidAllSkillsByBuff(false)
    return
  end
  local FbdRule = DungeonData.FbdRule
  if not FbdRule then
    DebugPrint("lgc@ CheckAndApplyDungeonForbidSkills not FbdRule")
    self:ForbidAllSkillsByBuff(false)
    return
  end
  if FbdRule.NoSkill and 0 ~= FbdRule.NoSkill and self.ForbidAllSkillsByBuff then
    self:ForbidAllSkillsByBuff(true)
  else
    DebugPrint("lgc@ CheckAndApplyDungeonForbidSkills not FbdRule.NoSkill")
    self:ForbidAllSkillsByBuff(false)
  end
end

function Component:TryCreatePhantomBySquad(GameMode, AvatarEidStr)
  if not GameMode:GetDungeonComponent() then
    DebugPrint("TryCreatePhantomBySquad not Valid", self.Eid, AvatarEidStr)
    return
  end
  if URuntimeCommonFunctionLibrary.IsWorldCompositionEnabled(self) then
    if GameMode.AlreadyInit then
      DebugPrint("TryCreatePhantomBySquad WC AlreadyInit, Create", self.Eid, AvatarEidStr)
      self:CreatePhantomBySquad(AvatarEidStr, GameMode)
    else
      DebugPrint("TryCreatePhantomBySquad WC, Register to OnInit", self.Eid, AvatarEidStr)
      GameMode.EMGameState:RegisterGameModeEvent("OnInit", self, function()
        DebugPrint("TryCreatePhantomBySquad WC, Create", self.Eid, AvatarEidStr)
        self:CreatePhantomBySquad(AvatarEidStr, GameMode)
      end)
    end
  else
    DebugPrint("TryCreatePhantomBySquad not WC, Create", self.Eid, AvatarEidStr)
    self:CreatePhantomBySquad(AvatarEidStr, GameMode)
  end
end

function Component:HandleModelFashion()
  if not IsStandAlone(self) and not IsClient(self) then
    return
  end
  if not self.CharacterFashion then
    return
  end
  self.CharacterFashion:CreateAllDynamicMaterialNew()
  if not self.BuffManager then
    return
  end
  if self.BuffManager.ChangeModelId > 0 then
    return
  end
  if self.DontInitColor then
    self.DontInitColor = false
    return
  end
  self.CharacterFashion:InitColorsWithInfo()
end

function Component:GetBossDestructableComponent()
  local PartComponents = self:K2_GetComponentsByClass(UDestructableBodyComponent:StaticClass())
  if 0 == PartComponents:Num() then
    return
  end
  self.DestructParts = {}
  for Id, _Comp in pairs(PartComponents) do
    self.DestructParts[_Comp.PartId] = _Comp
  end
  if not self.SocketMap then
    self.SocketMap = {}
  end
  if not self.HpNum then
    self.HpNum = 0
  end
  self.MaxHpNum = PartComponents:Num()
end

function Component:PlayerCommonInit(Info)
  if self:IsPlayer() or self:IsPhantom() then
    self:SetupActionLogicPramas()
    self:InitAnimIntanceParam()
    self:InitAppearanceSuit(Info.AppearanceSuit or self.AppearanceSuit)
  end
end

function Component:GetNewSkinId(Context)
  local CurrentSkinId
  if not Context then
    return CurrentSkinId
  end
  local Info = Context:GetLuaTable("AppearanceSuit") or self.AppearanceSuit
  if Info and Info.SkinId then
    return Info.SkinId
  end
  return CurrentSkinId
end

function Component:NewPlayerCommonInit(Context)
  if self:IsPlayer() or self:IsPhantom() then
    self:SetupActionLogicPramas()
    self:InitAnimIntanceParam()
    self:InitAppearanceSuit(Context:GetLuaTable("AppearanceSuit") or self.AppearanceSuit)
  end
end

function Component:SyncAppearanceSuit(AppearanceSuit)
  self.AppearanceSuit = AppearanceSuit
  if not IsAuthority(self) or self.ServerAppearanceSuit == nil then
    return
  end
  local Result
  if AppearanceSuit then
    Result = EffectResults.Result()
    for Key, Value in pairs(AppearanceSuit) do
      if "CharId" ~= Key and "IsShowPartMesh" ~= Key then
        Result[Key] = Value
      end
    end
    Result = Result:ToEffectStruct(self.ServerAppearanceSuit, EffectResults.Schemas.CharAppearanceSuit)
  else
    Result = FEffectStruct()
  end
  self.ServerAppearanceSuit = Result
end

function Component:InitAnimIntanceParam()
  if self.EMAnimInstance then
    local ModelId = self:GetCharModelComponent():GetCurrentModelId()
    local ModelData = DataMgr.Model[ModelId]
    if self.EMAnimInstance.RunStopStartTime then
      self.EMAnimInstance.RunStopStartTime = ModelData.RunStopStartTime or Const.RunStopStartTime
    end
    self:InitKawaiiParams(ModelData)
  end
  if self.NpcAnimInstance then
    local ModelId = self:GetCharModelComponent():GetCurrentModelId()
    local ModelData = DataMgr.Model[ModelId]
    self.NpcAnimInstance.RunStopStartTime = ModelData.RunStopStartTime or Const.RunStopStartTime
    self:InitKawaiiParams(ModelData)
  end
end

function Component:InitKawaiiParams(ModelData)
  if self.PlayerAnimInstance then
    if not ModelData.KawaiiIdList then
      local PlayerAnimInstance = self.PlayerAnimInstance
      local DefaultKawaiiLayer = UE4.EKawaiiLayerState.EKLS_Default
      if PlayerAnimInstance.ArtDebugSwitch then
        DefaultKawaiiLayer = UE4.EKawaiiLayerState.EKLS_Battle
      end
      PlayerAnimInstance:SetKawiiLayerState(DefaultKawaiiLayer)
      return
    end
    for i, v in pairs(ModelData.KawaiiIdList) do
      if DataMgr.KawaiiParams[v] then
        local KawaiiType = DataMgr.KawaiiParams[v].KawaiiType
        self.KawaiiIdMap:Add(KawaiiType, v)
        print(_G.LogTag, "InitKawaiiParamsInitKawaiiParams", KawaiiType, v)
      end
    end
    self.PlayerAnimInstance:SetKawaiiPhysics_Cpp("LevelEnter")
  end
  if self.NpcAnimInstance then
    if ModelData.KawaiiIdList then
      for i, v in pairs(ModelData.KawaiiIdList) do
        if DataMgr.KawaiiParams[v] then
          local KawaiiType = DataMgr.KawaiiParams[v].KawaiiType
          self.KawaiiIdMap:Add(KawaiiType, v)
          print(_G.LogTag, "InitKawaiiParamsInitKawaiiParams", KawaiiType, v)
        end
      end
    end
    self.NpcAnimInstance:SetKawaiiPhysics_Cpp("LevelEnter")
  end
end

function Component:InitAppearanceSuit(AppearanceSuit)
  if AppearanceSuit then
    if self.CharacterFashion then
      self.CharacterFashion:InitAppearanceSuit(AppearanceSuit)
    end
    self:SyncAppearanceSuit(AppearanceSuit)
  else
    self:ClearAllSuitItem()
    self:InitPartMeshCompWithDefault()
    if self.CharacterFashion then
      self.CharacterFashion:StopCreateEffectTimer(true)
      self.CharacterFashion:RemoveAllSkinLevelUpVisEffect()
      self.CharacterFashion:RemoveAllSkinLevelUpEffectCreature()
    end
  end
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    return
  end
  if not self.CharacterFashion then
    return
  end
  if AppearanceSuit then
    return
  end
  AppearanceSuit = {}
  AppearanceSuit.AccessorySuit = self.CharacterFashion:GetDefaultAccessorySuit()
  self:SyncAppearanceSuit(AppearanceSuit)
  self.CharacterFashion:InitAppearanceSuit(AppearanceSuit)
end

function Component:SetStartLevelId()
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  if not GameMode then
    return
  end
  local levelLoader = GameMode:GetLevelLoader()
  if not (levelLoader and levelLoader.enterLevelID) or type(levelLoader.enterLevelID) ~= "string" then
    return
  end
  local array = TArray("")
  array:Add(levelLoader.enterLevelID)
  self:SetCurrentLevelId(array)
end

function Component:JudgeIfPlayLevelEnter()
  if MiscUtils.IsSimulatedProxy(self) then
    return false
  end
  if not GWorld:GetAvatar() then
    return false
  end
  local PlayerState = self:GetEMPlayerState()
  if PlayerState and PlayerState.bIsEMInactive == true then
    DebugPrint("Tianyi@ 重连不需要LevelEnter")
    return false
  elseif not PlayerState then
    DebugPrint("Tianyi@ PlayState is nullptr")
  end
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self)
  if GameInstance.NeedPlayTempSceneMonstage then
    GameInstance.NeedPlayTempSceneMonstage = false
    return false
  end
  local CurrentDungeonId = GameInstance and GameInstance:GetCurrentDungeonId()
  if CurrentDungeonId and DataMgr.Dungeon[CurrentDungeonId] and DataMgr.Dungeon[CurrentDungeonId].IsPlayLevelEnter then
    return true
  end
  return false
end

function Component:OnLuaCleanAllTimer()
  self:CleanTimer()
end

function Component:OnCharacterInitSuitRecover()
  local GameMode = UE4.UGameplayStatics.GetGameMode(self)
  local Avatar = GWorld:GetAvatar()
  EventManager:RemoveEvent(EventID.OnCharacterInitSuitRecover, self)
  if self:IsMainPlayer() and IsValid(GameMode) and Avatar and Avatar:CheckCurrentSubRegion() and (IsClient(self) or IsStandAlone(self)) then
    GameMode:InitRegionSuit(Avatar, Avatar:GetSubRegionId2RegionId())
  end
end

function Component:SetInteractiveTriggerDistance(NewDropDistance)
  if not IsValid(self.InteractiveTriggerComponent) then
    return
  end
  self.InteractiveTriggerComponent:SetInteractiveTriggerDistance(NewDropDistance)
end

function Component:CreatePhantomBySquad(AvatarEidStr, GameMode)
  if nil == GameMode or nil == AvatarEidStr then
    DebugPrint("gmy@CharacterInitLogic Component:CreatePhantomBySquad", "invalid params", AvatarEidStr)
    return
  end
  local AvatarInfos = GameMode.AvatarInfos
  if nil == AvatarInfos then
    DebugPrint("gmy@CharacterInitLogic Component:CreatePhantomBySquad", "invalid AvatarInfos", AvatarEidStr)
    return
  end
  local AvatarInfo = AvatarInfos[AvatarEidStr]
  if nil == AvatarInfo then
    DebugPrint("gmy@CharacterInitLogic Component:CreatePhantomBySquad", "invalid AvatarInfo", AvatarEidStr)
    return
  end
  local PhantomInfo = AvatarInfo.PhantomInfo
  if PhantomInfo then
    for Index, Data in ipairs(PhantomInfo) do
      if Data.RoleInfo and Data.RoleInfo.RoleId then
        self:CreatePhantom(Data.RoleInfo.RoleId, 1, Data, {IsSpawnBySquad = 1, TeamIndex = Index})
      end
    end
  end
end

return Component
