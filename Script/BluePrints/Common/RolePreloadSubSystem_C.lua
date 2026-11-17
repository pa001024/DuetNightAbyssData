require("Unlua")
require("Const")
local AssetPathTable = require("Utils.PreloadAssetPath")
local LuaConst = require("EMLuaConst")
local M = Class()

local function DungeonPreloadLog(...)
  if LuaConst.bDungeonPlayerPreloadDebug then
    DebugPrint("DungeonPlayerPreload@", ...)
  end
end

local PIELoadLimit = false
local PIELoadLimitNum = 5
local bUseAssetPathStaticData = true
UE4.URolePreloadGameInstanceSubsystem.SetUseAssetPathStaticData(bUseAssetPathStaticData)
local DungeonPreloadOutTime = 15
UE4.URolePreloadGameInstanceSubsystem.SetDungeonPreloadOutTime(DungeonPreloadOutTime)

function M:Init_Lua()
  self:SetMaxAsyncLoadNum(15)
  self.DungeonAssetsPreloading = false
  self.DungeonAssetsPreloadFinishCb = nil
  self.OutTimeHandle = nil
end

function M:GetUseAssetPathStaticData()
  return bUseAssetPathStaticData
end

function M:EnableOptimization()
  return Const.EnableDungeonAssetsPreload
end

function M:EnablePIELimit()
  local IsPIE = UE4.URuntimeCommonFunctionLibrary.IsPlayInEditor(self)
  return PIELoadLimit and IsPIE
end

function M:CacheDungeonPhantomAssets_Lua(UnitId)
  if not UnitId then
    return
  end
  local Paths = self:GetPathsTable()
  local BPMeshs = self:PreparePhantomAllBPMesh(UnitId)
  local Montages = self:CommonPrepareAllBattleMontage(EObjType.PhantomCharacter, UnitId)
  Paths = Paths + BPMeshs + Montages
  self:BuildDungeonRoleAssetRequest_Lua(UnitId, Paths)
end

function M:CommonPrepareMonSkillEffects(UnitId)
  local PreloadEffects = require("Utils.MonsterEffectsPath")
  if not PreloadEffects then
    return {}
  end
  local BattleRoleId = UCharacterFunctionLibrary.ResolveMonsterBattleRoleId(self, UnitId)
  if 0 == BattleRoleId then
    return {}
  end
  local RetPathTable = {}
  if PreloadEffects[BattleRoleId] and not IsEmptyTable(PreloadEffects[BattleRoleId]) then
    for _, v in pairs(PreloadEffects[BattleRoleId]) do
      local EffectPath = DataMgr.VisualEffect[v]
      if EffectPath and EffectPath.EffectPath then
        table.insert(RetPathTable, FEMLoadPath(EffectPath.EffectPath))
      end
    end
  end
  return RetPathTable
end

function M:CommonPreparePlayerSkillEffectsExplicit(Data)
  local PreloadEffects = require("Utils.PlayerEffectsPath")
  if not PreloadEffects or not Data then
    return {}
  end
  local RetPathTable = {}
  local ModelId = Data.ModelId
  if not ModelId or 0 == ModelId then
    ModelId = Data.RoleId
  end
  if not ModelId or 0 == ModelId then
    return RetPathTable
  end
  local ModelEffectsTable = PreloadEffects.PlayerEffects[ModelId]
  if ModelEffectsTable and not IsEmptyTable(ModelEffectsTable) then
    for _, v in ipairs(ModelEffectsTable) do
      table.insert(RetPathTable, FEMLoadPath(v))
    end
  end
  local AccessoryIds = Data.AccessoryIds or {}
  local AccessoryEffects = PreloadEffects.AccessoryEffects
  for _, AccessoryId in pairs(AccessoryIds) do
    local EffectsTable = AccessoryEffects and AccessoryEffects[AccessoryId]
    if EffectsTable and not IsEmptyTable(EffectsTable) then
      for _, v in ipairs(EffectsTable) do
        table.insert(RetPathTable, FEMLoadPath(v))
      end
    end
  end
  local AccessoryGroups = PreloadEffects.AccessoryGroups
  local WeaponEffects = PreloadEffects.WeaponEffects
  for _, WeaponId in pairs(Data.WeaponIds or {}) do
    local EffectsTable = WeaponEffects and WeaponEffects[WeaponId]
    if EffectsTable and not IsEmptyTable(EffectsTable) then
      for _, v in ipairs(EffectsTable) do
        table.insert(RetPathTable, FEMLoadPath(v))
      end
    end
    for _, AccessoryId in pairs(AccessoryIds) do
      local AccessoryGroupName = AccessoryGroups and AccessoryGroups[AccessoryId]
      if AccessoryGroupName then
        local WeaponData = DataMgr.BattleWeapon[WeaponId]
        local WeaponBlueprint = WeaponData and string.match(WeaponData.WeaponBlueprint, "([^%.]+)")
        local BlueprintInfo = WeaponBlueprint and DataMgr.WeaponBlueprintId[WeaponBlueprint]
        if BlueprintInfo and BlueprintInfo.WeaponBlueprintId then
          local WeaponFx = DataMgr.WeaponFX[BlueprintInfo.WeaponBlueprintId]
          local GroupEffect = WeaponFx and WeaponFx[AccessoryGroupName]
          if GroupEffect and GroupEffect.FXAsset then
            table.insert(RetPathTable, FEMLoadPath(GroupEffect.FXAsset))
          end
        end
      end
    end
  end
  if Data.IsMainPlayer then
    local MainPlayEffects = PreloadEffects.MainPlayEffects
    for _, v in ipairs(MainPlayEffects) do
      table.insert(RetPathTable, FEMLoadPath(v))
    end
  end
  return RetPathTable
end

function M:CommonPreparePlayerSkillEffects(PlayerCharacter, IsPrepareMainPlayer)
  if not IsValid(PlayerCharacter) then
    return {}
  end
  local ModelId = PlayerCharacter.ModelId
  if not ModelId or 0 == ModelId then
    ModelId = PlayerCharacter.CurrentRoleId
  end
  local AccessoryIds = {}
  local AccessoryType2Id = PlayerCharacter.CharacterFashion and PlayerCharacter.CharacterFashion.AccessoryType2Id
  if AccessoryType2Id then
    for _, AccessoryId in pairs(AccessoryType2Id) do
      table.insert(AccessoryIds, AccessoryId)
    end
  end
  local WeaponIds = {}
  if PlayerCharacter.Weapons then
    for _, Weapon in pairs(PlayerCharacter.Weapons) do
      table.insert(WeaponIds, Weapon.WeaponId)
    end
  end
  return self:CommonPreparePlayerSkillEffectsExplicit({
    ModelId = ModelId,
    RoleId = PlayerCharacter.CurrentRoleId,
    AccessoryIds = AccessoryIds,
    WeaponIds = WeaponIds,
    IsMainPlayer = IsPrepareMainPlayer
  })
end

function M:CommonPreparePlayerFrontSightUI(PlayerCharacter)
  local FrontSightUtils = require("Utils.FrontSightUtils")
  if not IsValid(PlayerCharacter) then
    return {}
  end
  local RetPathTable = {}
  local Weapons = {
    PlayerCharacter.RangedWeapon,
    PlayerCharacter.UltraWeapon
  }
  local StyleNames = {}
  for _, Weapon in pairs(Weapons) do
    if IsValid(Weapon) then
      local SightUIName = FrontSightUtils:GetWeaponSightUI(Weapon, PlayerCharacter.ModelId)
      local WeaponStyleNode = FrontSightUtils:GetWeaponStyleNode(SightUIName)
      if WeaponStyleNode and not StyleNames[WeaponStyleNode] then
        local FrontSightUIPath = FrontSightUtils:GetFrontSightUIPath(WeaponStyleNode)
        if FrontSightUIPath then
          StyleNames[WeaponStyleNode] = 1
          table.insert(RetPathTable, FEMLoadPath(FrontSightUIPath))
        end
      end
      local MagazineCapacity = Weapon:GetAttr("MagazineCapacity")
      local AmmoBarStyleName = FrontSightUtils:GetAmmoBarStyle(Weapon, WeaponStyleNode, MagazineCapacity, SightUIName)
      if AmmoBarStyleName and not StyleNames[AmmoBarStyleName] then
        local AmmoBarUIPath = FrontSightUtils:GetAmmoBarUIPath(AmmoBarStyleName)
        if AmmoBarUIPath then
          StyleNames[AmmoBarStyleName] = 1
          table.insert(RetPathTable, FEMLoadPath(AmmoBarUIPath))
        end
      end
    end
  end
  return RetPathTable
end

function M:GetPlayerAppearanceAccessoryIds(PlayerCharacter)
  local RetIds = {}
  if not IsValid(PlayerCharacter) then
    DungeonPreloadLog("获取外观配饰失败: 角色无效")
    return RetIds
  end
  local Info = PlayerCharacter.InfoForInit
  if not Info then
    DungeonPreloadLog("获取外观配饰失败: InfoForInit 为空", PlayerCharacter.CurrentRoleId)
    return RetIds
  end
  local Information = Info.AppearanceSuit
  if not Information then
    DungeonPreloadLog("获取外观配饰失败: AppearanceSuit 为空", PlayerCharacter.CurrentRoleId, PlayerCharacter.CurrentSkinId)
    return RetIds
  end
  local SkinId = Information.SkinId or Info.SkinId
  local PartMeshAccessoryId = 0
  local CharPartMeshTable = DataMgr.CharPartMesh
  if SkinId and SkinId > 0 and CharPartMeshTable then
    for AccessoryId, CharPartMeshData in pairs(CharPartMeshTable) do
      if CharPartMeshData and CharPartMeshData.PartName == "PartMesh" then
        local SkinIds = CharPartMeshData.Skin or {}
        for _, Id in pairs(SkinIds) do
          if Id == SkinId then
            PartMeshAccessoryId = AccessoryId
            break
          end
        end
      end
    end
  end
  if PartMeshAccessoryId > 0 then
    table.insert(RetIds, PartMeshAccessoryId)
  end
  local AccessorySuit = Information.AccessorySuit or {}
  local CharPartType = DataMgr.CharPartType
  for AccessoryType, AccessoryTypeIdx in pairs(CommonConst.NewCharAccessoryTypes) do
    local AccessoryId = AccessorySuit[AccessoryTypeIdx]
    if AccessoryId and AccessoryId > 0 and AccessoryId ~= PartMeshAccessoryId and (not CharPartType or not CharPartType[AccessoryType]) then
      table.insert(RetIds, AccessoryId)
      local AccessoryData = DataMgr.CharAccessory[AccessoryId]
      if AccessoryData and AccessoryData.ChildAccessory then
        for _, ChildId in ipairs(AccessoryData.ChildAccessory) do
          if ChildId and ChildId > 0 then
            table.insert(RetIds, ChildId)
          end
        end
      end
    end
  end
  return RetIds
end

function M:GetPlayerAppearancePartIds(PlayerCharacter)
  local RetIds = {}
  if not IsValid(PlayerCharacter) then
    DungeonPreloadLog("获取外观部件失败: 角色无效")
    return RetIds
  end
  local Info = PlayerCharacter.InfoForInit
  if not Info then
    DungeonPreloadLog("获取外观部件失败: InfoForInit 为空", PlayerCharacter.CurrentRoleId)
    return RetIds
  end
  local Information = Info.AppearanceSuit
  if not Information then
    DungeonPreloadLog("获取外观部件失败: AppearanceSuit 为空", PlayerCharacter.CurrentRoleId, PlayerCharacter.CurrentSkinId)
    return RetIds
  end
  local AccessorySuit = Information.AccessorySuit or {}
  local CharPartType = DataMgr.CharPartType
  if CharPartType then
    for AccessoryType, AccessoryTypeIdx in pairs(CommonConst.NewCharAccessoryTypes) do
      local AccessoryId = AccessorySuit[AccessoryTypeIdx]
      if AccessoryId and AccessoryId > 0 and CharPartType[AccessoryType] then
        table.insert(RetIds, AccessoryId)
      end
    end
  end
  local HairId = Information.HairId
  if HairId and HairId > 0 then
    local HairData = DataMgr.Hair and DataMgr.Hair[HairId]
    if HairData and HairData.CharPartId then
      table.insert(RetIds, HairData.CharPartId)
    end
  end
  return RetIds
end

function M:CommonPrepareAllMontage(ObjType, UnitId)
  local ModelData = self:GetModelData(ObjType, UnitId)
  if nil == ModelData then
    return {}
  end
  if not ModelData.MontageFolder then
    return {}
  end
  local MontageFolder = ModelData.MontageFolder
  local AssetStringIndex = UE4.UKismetStringLibrary.FindSubstring(MontageFolder, "Asset/")
  MontageFolder = UE4.UKismetStringLibrary.GetSubstring(MontageFolder, AssetStringIndex, UE4.UKismetStringLibrary.Len(MontageFolder))
  local _, Paths = self.GetFolderAssetPaths(MontageFolder)
  return Paths:ToTable()
end

function M:CommonPrepareAllExceptBattleMontage(ObjType, UnitId)
  return {}
end

function M:GetModelData(ObjType, UnitId)
  if ObjType == EObjType.MonsterCharacter then
    local Data = DataMgr.Monster[UnitId]
    local ModelData = DataMgr.Model[Data.ModelId]
    return ModelData
  elseif ObjType == EObjType.PhantomCharacter then
    local PhantomData = DataMgr.Phantom[UnitId]
    local PhantomRoleInfo = DataMgr.BattleChar[PhantomData.BattleRoleId]
    local ModelData = DataMgr.Model[PhantomRoleInfo.ModelId]
    return ModelData
  elseif ObjType == EObjType.PlayerCharacter then
    local PlayerRoleInfo = DataMgr.BattleChar[UnitId]
    local ModelData = DataMgr.Model[PlayerRoleInfo.ModelId]
    return ModelData
  elseif ObjType == EObjType.NpcCharacter then
    local NpcData = DataMgr.Npc[UnitId]
    local ModelData = NpcData and NpcData.ModelId and DataMgr.Model[NpcData.ModelId]
    return ModelData
  else
    return nil
  end
end

function M:GetPathsTable()
  local Paths = setmetatable({}, {
    __add = function(Paths, newtable)
      for i = 1, #newtable do
        table.insert(Paths, #Paths + 1, newtable[i])
      end
      return Paths
    end
  })
  return Paths
end

function M:CacheDungeonGameAssetsOuter_Test(FinishCallback)
  self.DungeonAssetsPreloading = true
  self.DungeonAssetsPreloadFinishCb = FinishCallback
  self.LoadingUnitNum = 0
  self.DungeonLoadingRequests = {}
  self:EnableLimitLoadNum(false)
  local GameState = UE4.UGameplayStatics.GetGameState(self)
  self.Players = GameState and GameState:GetAllPlayer():ToTable()
  if self.Players then
    for _, PlayerCharacter in pairs(self.Players) do
      self:PreloadPlayerAssets(PlayerCharacter)
      self:PreloadSummonAssets(PlayerCharacter.CurrentRoleId)
    end
  else
    DebugPrint("CacheDungeonGameAssetsOuter  Can Not Find PlayerInfo!!!!!!!!!!!!!!!")
  end
  local MonsterIds = {7002001, 7003001}
  if MonsterIds and #MonsterIds > 0 then
    for i = 1, #MonsterIds do
      self:CacheDungeonMonsterAssets_Lua(MonsterIds[i], true)
    end
  end
  if self.OutTimeHandle then
    UE4.UKismetSystemLibrary.K2_ClearAndInvalidateTimerHandle(self, self.OutTimeHandle)
    self.OutTimeHandle = nil
  end
  
  local function OutTimeFunc()
    GWorld.logger.errorlog("wzj- 副本资源预加载超时, 超时时间:" .. DungeonPreloadOutTime .. "秒")
    self:PreloadDungeonGameAssetsFinished_Lua()
  end
  
  self.OutTimeHandle = UE4.UKismetSystemLibrary.K2_SetTimerDelegate({self, OutTimeFunc}, DungeonPreloadOutTime, false, 0)
  self:ConsumeDungeonRoleAssetRequest_Lua()
  return true
end

function M:GetSupplementaryDataFromLua(ModelId, Type, Label)
  local Out = {}
  if not AssetPathTable or not ModelId then
    return Out
  end
  local TypeName = Type and tostring(Type) or ""
  local LabelName = Label and tostring(Label) or ""
  local ModelEntry = AssetPathTable[ModelId]
  if not ModelEntry then
    return Out
  end
  local TypeEntry = ModelEntry[TypeName]
  if not TypeEntry then
    return Out
  end
  
  local function ProcressSingleLabel(inLabel)
    local all = TypeEntry[inLabel]
    if all and type(all) == "table" then
      for _, p in ipairs(all) do
        table.insert(Out, p)
      end
    end
  end
  
  if "" == LabelName or nil == LabelName or "None" == LabelName then
    for k, _ in pairs(TypeEntry) do
      ProcressSingleLabel(k)
    end
  else
    ProcressSingleLabel(LabelName)
  end
  return Out
end

return M
