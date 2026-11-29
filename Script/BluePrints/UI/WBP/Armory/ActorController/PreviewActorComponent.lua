require("UnLua")
local ArmoryUtils = require("BluePrints.UI.WBP.Armory.ArmoryUtils")
local ActorController = require("BluePrints.UI.WBP.Armory.ActorController.Armory_ActorController")
local M = {}

local function CloneCustomAttr(Source)
  if not Source or not Source.__Class__ then
    return nil
  end
  local AttrClass = Source.__Class__
  return AttrClass:load(AttrClass:binary_dump(Source))
end

function M:CreatePreviewActor(Params)
  if not self.ActorController then
    local Char, Weapon
    if Params.Type == "Char" then
      Char = Params.Target
    else
      Weapon = Params.Target
    end
    self.NeedDestroyActorController = true
    self.ActorController = ActorController:New({
      ViewUI = self,
      IsPreviewMode = true,
      Char = Char,
      Weapon = Weapon,
      Avatar = self._DummyAvatar,
      bNeedEndCamera = false,
      EPreviewSceneType = Params.EPreviewSceneType or CommonConst.EPreviewSceneType.PreviewCommon,
      SkyBoxIndex = Params.SkyBoxIndex
    })
  end
  return self.ActorController
end

function M:CreatePreviewTargetData(Params)
  local Avatar = GWorld:GetAvatar()
  if Params.Type == "Char" then
    local RealChar = Avatar.Chars[Avatar.CurrentChar]
    local Char = RealChar
    local SkinData
    if Params.SkinId then
      SkinData = DataMgr.Skin[Params.SkinId]
    elseif Params.HairId then
      SkinData = DataMgr.Hair[Params.HairId]
    end
    local bInheritCurrentChar = Params.bInheritCurrentCharAppearance == true
    if SkinData or bInheritCurrentChar then
      local bNeedDummy = SkinData and SkinData.CharId and (not RealChar or SkinData.CharId ~= RealChar.CharId) or bInheritCurrentChar or Params.SystemType == "BattlePass" or Params.SkinId and RealChar and RealChar:GetAppearance().SkinId ~= Params.SkinId
      local TargetCharId = SkinData and SkinData.CharId or RealChar and RealChar.CharId
      if bNeedDummy and TargetCharId then
        local DummyAvatar = ArmoryUtils:CreateNewDummyAvatar(ArmoryUtils.PreviewTargetStates.Prime, {
          CharIds = {TargetCharId}
        })
        self._DummyAvatar = DummyAvatar
        if self.ActorController then
          self.ActorController:SetAvatar(self._DummyAvatar)
        end
        local _, temp = next(DummyAvatar.Chars)
        Char = temp
        if bInheritCurrentChar and RealChar and TargetCharId == RealChar.CharId then
          local ClonedAppearance = CloneCustomAttr(RealChar:GetAppearance())
          if ClonedAppearance then
            Char.AppearanceSuits[Char.CurrentAppearanceIndex] = ClonedAppearance
          end
          local ClonedCommonChar = CloneCustomAttr(Avatar.CommonChars and Avatar.CommonChars[TargetCharId])
          if ClonedCommonChar then
            DummyAvatar.CommonChars[TargetCharId] = ClonedCommonChar
          end
          Char.GradeLevel = RealChar.GradeLevel
          Char.ExtraGradeLevel = RealChar.ExtraGradeLevel
        end
        local AppearanceSuit = Char:GetAppearance()
        if Params.SkinId then
          AppearanceSuit.SkinId = Params.SkinId
        end
        if Params.HairId then
          AppearanceSuit.HairId = Params.HairId
        end
        if Params.Accessory then
          for k, v in pairs(Params.Accessory) do
            AppearanceSuit.Accessory[k] = v
          end
        end
        if Params.AccessoryCustomParams then
          for k, v in pairs(Params.AccessoryCustomParams) do
            AppearanceSuit.AccessoryCustomParams[k] = v
          end
        end
        if Params.OverrideAccessoryId then
          local AccessoryData = DataMgr.CharAccessory[Params.OverrideAccessoryId]
          local AccessoryType = AccessoryData and AccessoryData.AccessoryType
          local AccessorySlot = AccessoryType and CommonConst.NewCharAccessoryTypes[AccessoryType]
          if AccessorySlot then
            local OldAccessoryId = AppearanceSuit.Accessory[AccessorySlot]
            AppearanceSuit.Accessory[AccessorySlot] = Params.OverrideAccessoryId
            if OldAccessoryId and -1 ~= OldAccessoryId and OldAccessoryId ~= Params.OverrideAccessoryId then
              AppearanceSuit.AccessoryCustomParams[OldAccessoryId] = nil
            end
          end
        end
      end
    end
    return Char
  elseif Params.Type == "Weapon" then
    local Weapon
    if Params.SkinId then
      local WeaponId
      local SkinData = DataMgr.WeaponSkin[Params.SkinId]
      local AppType
      if SkinData then
        AppType = SkinData.ApplicationType
      else
        SkinData = DataMgr.Weapon[Params.SkinId]
        if SkinData then
          WeaponId = Params.SkinId
          AppType = SkinData.SkinApplicationType[1]
        end
      end
      if nil == WeaponId then
        for key, value in pairs(DataMgr.Weapon) do
          if UIUtils.CanApplyWeaponSkin(value.WeaponId, AppType) then
            WeaponId = value.WeaponId
            break
          end
        end
      end
      if WeaponId then
        local DummyAvatar = ArmoryUtils:CreateNewDummyAvatar(ArmoryUtils.PreviewTargetStates.Prime, {
          WeaponIds = {WeaponId}
        })
        local _, temp = next(DummyAvatar.Weapons)
        Weapon = temp
        Weapon:GetAppearance().SkinId = Params.SkinId
        Weapon:AddSkin(Params.SkinId)
        if Params.Accessory then
          local AppearanceSuit = Weapon:GetAppearance()
          for k, v in pairs(Params.Accessory) do
            AppearanceSuit.Accessory[k] = v
          end
        end
        if Params.bReuseDummyAvatar and self._DummyAvatar then
          self._DummyAvatar.Weapons = self._DummyAvatar.Weapons or {}
          self._DummyAvatar.Weapons[Weapon.Uuid] = Weapon
        else
          self._DummyAvatar = DummyAvatar
          if self.ActorController then
            self.ActorController:SetAvatar(self._DummyAvatar)
          end
        end
      end
    else
      Weapon = Avatar.Weapons[Avatar.MeleeWeapon]
      Weapon = Weapon or Avatar.Weapons[Avatar.RangedWeapon]
    end
    return Weapon
  end
end

function M:UpdateAccessoryCamera(AccessoryId, AccessoryType)
  if self.ActorController:IsWeaponActorLoading() then
    return
  end
  if self.ActorController then
    local _AccessoryType = AccessoryType
    if not _AccessoryType then
      local Data = DataMgr.CharAccessory[AccessoryId]
      if Data then
        _AccessoryType = Data and Data.AccessoryType
      else
        Data = DataMgr.CharPartMesh[AccessoryId]
        _AccessoryType = Data and Data.AccessoryType
      end
    end
    self.ActorController.CameraOffsetAccessoryId = AccessoryId
    self.ActorController:SetMontageAndCamera(CommonConst.ArmoryType.Char, _AccessoryType, CommonConst.ArmoryTag.Appearance)
  end
end

function M:SwitchWeaponAccessoryPreview(TabIdx)
  local Avatar = GWorld:GetAvatar()
  if not self.ActorController or not Avatar then
    return
  end
  local WeaponToDisplay
  if 1 == TabIdx then
    WeaponToDisplay = Avatar.Weapons[Avatar.MeleeWeapon]
  elseif 2 == TabIdx then
    WeaponToDisplay = Avatar.Weapons[Avatar.RangedWeapon]
  else
    return
  end
  if not WeaponToDisplay then
    return
  end
  local AccessoryId = self.CurRoleContent and self.CurRoleContent.AccessoryId
  if not AccessoryId then
    return
  end
  self.ActorController.ExCameraOffset = self.WeaponCameraOffset
  self.ActorController:ChangeSingleWeapon(WeaponToDisplay)
  self.ActorController:ChangeWeaponAccessory(AccessoryId, CommonConst.WeaponAccessoryTypes.Accessory)
end

function M:ClearCharAccessoryPreview()
  local Avatar = self.ActorController:GetAvatar()
  if not Avatar then
    return
  end
  self.ActorController:StopPlayerFX()
  self.ActorController:DestroyCreature(CommonConst.CharAccessoryTypes.FX_Dead)
  self.ActorController:DestroyCreature(CommonConst.CharAccessoryTypes.FX_Body)
  self.ActorController:StopPlayerMontage()
  self.ActorController:DestroyPlayerMeleeWeapon()
  if self.ActorController.ArmoryPlayer then
    self.ActorController.ArmoryPlayer:RemoveAllEffectCreature(false)
  end
  self.ActorController.CurrentAppearanceInfo = self.ActorController.CurrentAppearanceInfo or {}
  self.ActorController.CurrentAppearanceInfo.AccessorySuit = {}
  self.ActorController:ChangeCharAppearance(self.ActorController.CurrentAppearanceInfo)
end

function M:Destruct()
  if self.NeedDestroyActorController and self.ActorController then
    self.ActorController:OnDestruct()
  end
end

AssembleComponents(M)
return M
