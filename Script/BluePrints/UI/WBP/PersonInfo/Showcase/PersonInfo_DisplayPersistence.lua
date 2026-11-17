local DisplayDraft = require("BluePrints.UI.WBP.PersonInfo.Showcase.PersonInfo_DisplayDraft")
local DisplayConfig = require("BluePrints.UI.WBP.PersonInfo.Showcase.PersonInfo_DisplayConfig")
local DisplayRules = require("BluePrints.UI.WBP.PersonInfo.Showcase.PersonInfo_DisplayRules")
local DisplayTypes = require("BluePrints.UI.WBP.PersonInfo.Showcase.PersonInfo_DisplayTypes")
local PersonInfoCommon = require("BluePrints.UI.WBP.PersonInfo.PersonInfoCommon")
local M = {}

local function ExportVectorToArray(VectorValue)
  if not VectorValue then
    return {
      0,
      0,
      0
    }
  end
  return {
    PersonInfoCommon.RoundEditInteger(VectorValue.X),
    PersonInfoCommon.RoundEditInteger(VectorValue.Y),
    PersonInfoCommon.RoundEditInteger(VectorValue.Z)
  }
end

local function ExportRotatorToArray(RotatorValue)
  if not RotatorValue then
    return {
      0,
      0,
      0
    }
  end
  return {
    PersonInfoCommon.RoundEditInteger(RotatorValue.Roll),
    PersonInfoCommon.RoundEditInteger(RotatorValue.Pitch),
    PersonInfoCommon.RoundEditInteger(RotatorValue.Yaw)
  }
end

local function ExportTransform(TransformValue, TransformRotation)
  if not TransformValue then
    return {
      Position = {
        0,
        0,
        0
      },
      Rotation = ExportRotatorToArray(TransformRotation)
    }
  end
  local Translation = TransformValue.Translation or nil
  local RotatorValue = TransformRotation or TransformValue.Rotator or nil
  if not RotatorValue and TransformValue.Rotation and TransformValue.Rotation.ToRotator then
    RotatorValue = TransformValue.Rotation:ToRotator()
  end
  if not RotatorValue and TransformValue.Rotation and TransformValue.Rotation.Rotator then
    RotatorValue = TransformValue.Rotation:Rotator()
  end
  return {
    Position = ExportVectorToArray(Translation),
    Rotation = ExportRotatorToArray(RotatorValue)
  }
end

local function ResolveExportPoseId(ActionData)
  local PoseId = ActionData and ActionData.PoseId or nil
  if nil == PoseId then
    return nil
  end
  local GestureConfig = DataMgr and DataMgr.CustomGesture and DataMgr.CustomGesture[PoseId] or nil
  if not GestureConfig then
    return nil
  end
  return PoseId
end

local function BuildCharacterActionFromPoseId(PoseId)
  if nil == PoseId then
    return nil
  end
  local GestureConfig = PoseId and DataMgr and DataMgr.CustomGesture and DataMgr.CustomGesture[PoseId] or nil
  if not GestureConfig then
    return nil
  end
  local ReleaseWheel = GestureConfig.ReleaseWheel
  if ReleaseWheel and 0 ~= ReleaseWheel then
    local Resource = DataMgr.Resource and DataMgr.Resource[ReleaseWheel] or nil
    return {
      PoseId = PoseId,
      Mode = DisplayTypes.AnimMode.Montage,
      GestureTag = GestureConfig.GestureTag or "Gesture",
      ReleaseWheel = ReleaseWheel,
      ResourceId = ReleaseWheel,
      MontagePath = Resource and Resource.PlayAnim or nil
    }
  end
  return {
    PoseId = PoseId,
    Mode = DisplayTypes.AnimMode.Sequence,
    GestureTag = GestureConfig.GestureTag or "Pose",
    Document = GestureConfig.Document,
    PoseName = GestureConfig.PoseName
  }
end

local function ExportCharacterParamGroup(Draft)
  local CharParamGroup = {}
  for SlotIndex, Slot in ipairs(Draft and Draft.CharacterSlots or {}) do
    if DisplayDraft:IsCharacterSlotOccupied(Slot) and Slot.CharData and Slot.CharData.CharId then
      local TransformInfo = ExportTransform(Slot.Transform, Slot.TransformRotation)
      local PoseId = ResolveExportPoseId(Slot.Action)
      local WeaponId = tonumber(Slot.WeaponData and Slot.WeaponData.WeaponId or nil)
      local AppearancePlan = Slot.Appearance and Slot.Appearance.CurrentPlanIndex or nil
      local CharParam = {
        CharId = Slot.CharData.CharId,
        AppearancePlan = AppearancePlan and AppearancePlan > 0 and AppearancePlan or 1,
        Position = TransformInfo.Position,
        Rotation = TransformInfo.Rotation,
        SlotIndex = Slot.SlotIndex or SlotIndex
      }
      if PoseId then
        CharParam.PoseId = PoseId
      end
      if WeaponId and WeaponId > 0 then
        CharParam.WeaponId = WeaponId
      end
      table.insert(CharParamGroup, CharParam)
    end
  end
  return CharParamGroup
end

local function ExportItemParamGroup(Draft)
  local ItemParamGroup = {}
  for SlotIndex, Slot in ipairs(Draft and Draft.ItemSlots or {}) do
    if DisplayDraft:IsItemSlotOccupied(Slot) and Slot.ItemData then
      local TransformInfo = ExportTransform(Slot.Transform, Slot.TransformRotation)
      local ItemId = tonumber(Slot.ItemData.ItemId)
      if ItemId then
        ItemParamGroup[ItemId] = {
          Id = ItemId,
          SlotIndex = Slot.SlotIndex or SlotIndex,
          Position = TransformInfo.Position,
          Rotation = TransformInfo.Rotation
        }
      end
    end
  end
  return ItemParamGroup
end

local function BuildSceneInitialLightParam(SceneId)
  local CustomDisplayDefaults = PersonInfoCommon.CustomDisplayDefaults
  local DefaultLightDirection = CustomDisplayDefaults.LightDirection or {}
  local InitialLightData = DisplayConfig:GetSceneLightInitialParams(SceneId)
  if InitialLightData then
    return {
      Intensity = InitialLightData.LightIntensity or CustomDisplayDefaults.LightIntensity,
      Direction = {
        InitialLightData.Roll or 0,
        InitialLightData.Pitch or 0,
        InitialLightData.Yaw or 0
      }
    }
  end
  return {
    Intensity = CustomDisplayDefaults.LightIntensity,
    Direction = {
      DefaultLightDirection[1] or 0,
      DefaultLightDirection[2] or 0,
      DefaultLightDirection[3] or 0
    }
  }
end

local function ExportLightParam(Draft)
  local CustomDisplayDefaults = PersonInfoCommon.CustomDisplayDefaults
  local LightParam = Draft and Draft.Scene and Draft.Scene.LightParam or nil
  if type(LightParam) ~= "table" then
    return BuildSceneInitialLightParam(Draft and Draft.Scene and Draft.Scene.SceneId or nil)
  end
  local Direction = LightParam.Direction
  if type(Direction) ~= "table" then
    Direction = {
      LightParam.Roll or 0,
      LightParam.Pitch or 0,
      LightParam.Yaw or 0
    }
  end
  return {
    Intensity = LightParam.Intensity or LightParam.LightIntensity or CustomDisplayDefaults.LightIntensity,
    Direction = {
      Direction[1] or 0,
      Direction[2] or 0,
      Direction[3] or 0
    }
  }
end

local function ExportCameraParam(Draft)
  local CameraData = Draft and Draft.Camera or nil
  local LocalPosition = CameraData and CameraData.LocalPosition or nil
  local LocalRotation = CameraData and CameraData.LocalRotation or nil
  local Offset = CameraData and CameraData.Offset or nil
  local Rotation = CameraData and CameraData.Rotation or nil
  local Distance = CameraData and CameraData.Distance or nil
  return {
    Position = {
      LocalPosition and LocalPosition.X or Distance or 0,
      LocalPosition and LocalPosition.Y or Offset and Offset.Horizontal or 0,
      LocalPosition and LocalPosition.Z or Offset and Offset.Vertical or 0
    },
    Rotation = {
      LocalRotation and LocalRotation.Roll or 0,
      LocalRotation and LocalRotation.Pitch or Rotation and Rotation.Pitch or 0,
      LocalRotation and LocalRotation.Yaw or Rotation and Rotation.Yaw or 0
    }
  }
end

local function ExportPetParamGroup(Draft)
  local PetParamGroup = {}
  for SlotIndex, Slot in ipairs(Draft and Draft.PetSlots or {}) do
    local PetData = Slot and Slot.PetData or nil
    if DisplayDraft:IsPetSlotOccupied(Slot) and PetData then
      local ExportSlotIndex = Slot.SlotIndex or SlotIndex
      local TransformInfo = ExportTransform(Slot.Transform, Slot.TransformRotation)
      PetParamGroup[ExportSlotIndex] = {
        PetId = PetData.PetId,
        UniqueId = PetData.UniqueId,
        Position = TransformInfo.Position,
        Rotation = TransformInfo.Rotation
      }
    end
  end
  return PetParamGroup
end

local function ExportStickerParam(Draft)
  local Sticker = Draft and Draft.Other and Draft.Other.Sticker or nil
  if type(Sticker) ~= "table" then
    return {}
  end
  local StickerId = tonumber(Sticker.StickerId or Sticker.Id)
  if not StickerId then
    return {}
  end
  return {
    StickerId = StickerId,
    Position2D = {
      tonumber(Sticker.PosX) or 0,
      tonumber(Sticker.PosY) or 0
    },
    Scale = tonumber(Sticker.Scale) or 1
  }
end

local function ExportFilterParam(Draft)
  local Filter = Draft and Draft.Other and Draft.Other.Filter or nil
  if type(Filter) ~= "table" then
    return nil
  end
  local FilterId = tonumber(Filter.FilterId)
  if not FilterId or FilterId <= 0 then
    FilterId = tonumber(Filter.Id)
  end
  if not FilterId or FilterId <= 0 then
    return nil
  end
  return {
    Id = FilterId,
    Intensity = Filter.Intensity or 0
  }
end

function M:BuildInitialDraft(Params)
  Params = Params or {}
  local Draft = DisplayDraft:CreateEmpty(Params.SceneId)
  if Params.Char then
    DisplayRules:AssignCharacterToSlot(Draft, 1, Params.Char, Params.Avatar, Params.AppearanceInfo)
  end
  DisplayConfig:ApplySceneDefaults(Draft, true, Params.SceneId)
  return Draft
end

function M:BuildSceneInitialLightParam(SceneId)
  return BuildSceneInitialLightParam(SceneId)
end

function M:ReadSceneLightData(Draft, SceneId)
  local LightParam = Draft and Draft.Scene and Draft.Scene.LightParam or nil
  if type(LightParam) ~= "table" then
    return nil
  end
  local Direction = LightParam.Direction or {}
  return {
    Roll = Direction[1] or LightParam.Roll or 0,
    Pitch = Direction[2] or LightParam.Pitch or 0,
    Yaw = Direction[3] or LightParam.Yaw or 0,
    LightIntensity = LightParam.Intensity or LightParam.LightIntensity or 0,
    HasUserLight = true
  }
end

function M:BuildSceneLightSaveData(Draft)
  return ExportLightParam(Draft)
end

function M:BuildDraftFromSceneSpec(SceneSpec)
  local SceneData = SceneSpec and SceneSpec.Scene or nil
  local Draft = DisplayDraft:CreateEmpty(SceneData and SceneData.SceneId or nil)
  if not SceneSpec then
    return Draft
  end
  local CharacterSlotIndex = 1
  local PetSlotIndex = 1
  local ItemSlotIndex = 1
  for _, Entity in ipairs(SceneSpec.Entities or {}) do
    if Entity.Type == DisplayTypes.EntityType.Char then
      local Slot = DisplayDraft:GetCharacterSlot(Draft, CharacterSlotIndex)
      Slot.CharData = Entity.Source and Entity.Source.CharData or nil
      Slot.Avatar = Entity.Source and Entity.Source.Avatar or nil
      Slot.Appearance = Entity.Appearance
      Slot.WeaponData = Entity.Source and Entity.Source.WeaponData or nil
      Slot.Action = Entity.Anim
      if Slot.Action and Slot.Action.PoseId and Slot.Action.ReleaseWheel == nil and nil == Slot.Action.Document then
        Slot.Action = BuildCharacterActionFromPoseId(Slot.Action.PoseId)
      end
      Slot.Transform = Entity.Transform
      CharacterSlotIndex = CharacterSlotIndex + 1
    elseif Entity.Type == DisplayTypes.EntityType.Pet then
      local Slot = DisplayDraft:GetPetSlot(Draft, PetSlotIndex)
      Slot.PetData = Entity.Source and Entity.Source.PetData or nil
      Slot.OwnerEntityId = Entity.OwnerEntityId
      Slot.Transform = Entity.Transform
      PetSlotIndex = PetSlotIndex + 1
    elseif Entity.Type == DisplayTypes.EntityType.Item then
      local Slot = DisplayDraft:GetItemSlot(Draft, ItemSlotIndex)
      Slot.ItemData = Entity.Source and Entity.Source.ItemData or nil
      Slot.Transform = Entity.Transform
      ItemSlotIndex = ItemSlotIndex + 1
    end
  end
  DisplayRules:NormalizeCharacterSlots(Draft)
  DisplayRules:NormalizePetSlots(Draft)
  Draft.Scene = SceneSpec.Scene or Draft.Scene
  Draft.Other = SceneSpec.Other or Draft.Other
  Draft.Camera = SceneSpec.Camera or Draft.Camera
  DisplayConfig:ApplySceneDefaults(Draft, nil == Draft.Camera or nil == Draft.Camera.LimitConfig)
  return Draft
end

local CustomDisplayServerSupport = PersonInfoCommon.CustomDisplayServerSupport or {}

function M:BuildTransformFromServerParam(ParamInfo)
  if type(ParamInfo) ~= "table" then
    return nil
  end
  local Position = ParamInfo.Position
  local Rotation = ParamInfo.Rotation
  if type(Position) ~= "table" and type(Rotation) ~= "table" then
    return nil
  end
  local Location = FVector(PersonInfoCommon.RoundEditInteger(Position and Position[1]), PersonInfoCommon.RoundEditInteger(Position and Position[2]), PersonInfoCommon.RoundEditInteger(Position and Position[3]))
  local Rotator = FRotator(PersonInfoCommon.RoundEditInteger(Rotation and Rotation[2]), PersonInfoCommon.RoundEditInteger(Rotation and Rotation[3]), PersonInfoCommon.RoundEditInteger(Rotation and Rotation[1]))
  return FTransform(Rotator:ToQuat(), Location, FVector(1, 1, 1))
end

function M:BuildTransformRotationFromServerParam(ParamInfo)
  local Rotation = ParamInfo and ParamInfo.Rotation or nil
  if type(Rotation) ~= "table" then
    return nil
  end
  return {
    Roll = PersonInfoCommon.RoundEditInteger(Rotation[1]),
    Pitch = PersonInfoCommon.RoundEditInteger(Rotation[2]),
    Yaw = PersonInfoCommon.RoundEditInteger(Rotation[3])
  }
end

function M:CollectPetParamEntries(PetParamGroup)
  local Entries = {}
  if type(PetParamGroup) ~= "table" then
    return Entries
  end
  if type(PetParamGroup.Keys) == "function" and "function" == type(PetParamGroup.Get) then
    for _, Key in ipairs(PetParamGroup:Keys() or {}) do
      local Index = tonumber(Key)
      local PetParam = PetParamGroup:Get(Key)
      if Index and type(PetParam) == "table" then
        Entries[#Entries + 1] = {Index = Index, Param = PetParam}
      end
    end
  else
    for Key, PetParam in pairs(PetParamGroup) do
      local Index = tonumber(Key)
      if Index and type(PetParam) == "table" then
        Entries[#Entries + 1] = {Index = Index, Param = PetParam}
      end
    end
  end
  table.sort(Entries, function(EntryA, EntryB)
    return EntryA.Index < EntryB.Index
  end)
  return Entries
end

local function CollectImportItemEntries(ItemParamGroup)
  local Entries = {}
  if type(ItemParamGroup) ~= "table" then
    return Entries
  end
  for Key, ItemParam in pairs(ItemParamGroup) do
    if type(ItemParam) == "table" then
      local ItemId = tonumber(ItemParam.ItemId) or tonumber(ItemParam.Id) or tonumber(Key)
      if ItemId then
        Entries[#Entries + 1] = {
          ItemId = ItemId,
          SlotIndex = tonumber(ItemParam.SlotIndex),
          Param = ItemParam
        }
      end
    end
  end
  table.sort(Entries, function(EntryA, EntryB)
    if EntryA.SlotIndex and EntryB.SlotIndex then
      if EntryA.SlotIndex == EntryB.SlotIndex then
        return EntryA.ItemId < EntryB.ItemId
      end
      return EntryA.SlotIndex < EntryB.SlotIndex
    end
    if EntryA.SlotIndex then
      return true
    end
    if EntryB.SlotIndex then
      return false
    end
    return EntryA.ItemId < EntryB.ItemId
  end)
  return Entries
end

local function BuildImportPetData(PetParam, OwnerAvatar)
  if type(PetParam) ~= "table" then
    return nil
  end
  local UniqueId = tonumber(PetParam.UniqueId)
  local PetId = tonumber(PetParam.PetId)
  if (not (PetId and DataMgr.Pet) or not DataMgr.Pet[PetId]) and UniqueId and OwnerAvatar and OwnerAvatar.Pets then
    local OwnedPet = OwnerAvatar.Pets[UniqueId]
    PetId = OwnedPet and tonumber(OwnedPet.PetId) or nil
  end
  if not (PetId and DataMgr.Pet) or not DataMgr.Pet[PetId] then
    return nil
  end
  return {PetId = PetId, UniqueId = UniqueId}
end

local function ImportLightParam(SaveData, SceneId)
  local CustomDisplayDefaults = PersonInfoCommon.CustomDisplayDefaults
  local LightParam = SaveData and SaveData.LightParam or nil
  if type(LightParam) ~= "table" then
    return BuildSceneInitialLightParam(SceneId)
  end
  local DirectionSource = LightParam.Direction
  if type(DirectionSource) ~= "table" then
    DirectionSource = {
      LightParam.Roll or 0,
      LightParam.Pitch or 0,
      LightParam.Yaw or 0
    }
  end
  return {
    Intensity = LightParam.Intensity or LightParam.LightIntensity or CustomDisplayDefaults.LightIntensity,
    Direction = {
      DirectionSource[1] or 0,
      DirectionSource[2] or 0,
      DirectionSource[3] or 0
    }
  }
end

local function ImportFilterParam(Filter)
  if CustomDisplayServerSupport.Filter ~= true then
    return nil
  end
  if type(Filter) ~= "table" then
    return nil
  end
  local FilterId = tonumber(Filter.FilterId)
  if not FilterId or FilterId <= 0 then
    FilterId = tonumber(Filter.Id)
  end
  if not FilterId or FilterId <= 0 then
    return nil
  end
  local CustomDisplayDefaults = PersonInfoCommon.CustomDisplayDefaults
  return {
    FilterId = FilterId,
    Intensity = tonumber(Filter.Intensity) or CustomDisplayDefaults.FilterIntensity
  }
end

local function ClearItemSlots(Draft)
  local Count = DisplayConfig:GetItemSlotCount()
  DisplayDraft:EnsureItemSlots(Draft, Count)
  for _, Slot in ipairs(Draft.ItemSlots) do
    Slot.ItemData = nil
    Slot.Transform = nil
    Slot.TransformRotation = nil
  end
end

local function ClearPetSlots(Draft)
  local Count = DisplayConfig:GetPetSlotCount()
  DisplayDraft:EnsurePetSlots(Draft, Count)
  for _, Slot in ipairs(Draft.PetSlots) do
    Slot.PetData = nil
    Slot.OwnerEntityId = nil
    Slot.Transform = nil
    Slot.TransformRotation = nil
  end
end

local function ImportItemSlots(Draft, ItemParamGroup)
  if CustomDisplayServerSupport.Item ~= true then
    return
  end
  ClearItemSlots(Draft)
  local UsedItemSlotIndices = {}
  local ItemSlotCount = DisplayConfig:GetItemSlotCount()
  local FallbackItemEntries = {}
  for _, ItemEntry in ipairs(CollectImportItemEntries(ItemParamGroup)) do
    local SlotIndex = ItemEntry.SlotIndex
    if not SlotIndex or 0 ~= SlotIndex % 1 or SlotIndex < 1 or ItemSlotCount < SlotIndex or UsedItemSlotIndices[SlotIndex] then
      FallbackItemEntries[#FallbackItemEntries + 1] = ItemEntry
    else
      local ItemData = DataMgr.CustomItem and DataMgr.CustomItem[ItemEntry.ItemId] or nil
      if ItemData then
        UsedItemSlotIndices[SlotIndex] = true
        local Slot = DisplayDraft:GetItemSlot(Draft, SlotIndex)
        Slot.ItemData = ItemData
        Slot.Transform = M:BuildTransformFromServerParam(ItemEntry.Param)
        Slot.TransformRotation = M:BuildTransformRotationFromServerParam(ItemEntry.Param)
      end
    end
  end
  local FallbackIndex = 1
  for _, ItemEntry in ipairs(FallbackItemEntries) do
    while ItemSlotCount >= FallbackIndex and UsedItemSlotIndices[FallbackIndex] do
      FallbackIndex = FallbackIndex + 1
    end
    if ItemSlotCount < FallbackIndex then
      break
    end
    local ItemData = DataMgr.CustomItem and DataMgr.CustomItem[ItemEntry.ItemId] or nil
    if ItemData then
      UsedItemSlotIndices[FallbackIndex] = true
      local Slot = DisplayDraft:GetItemSlot(Draft, FallbackIndex)
      Slot.ItemData = ItemData
      Slot.Transform = M:BuildTransformFromServerParam(ItemEntry.Param)
      Slot.TransformRotation = M:BuildTransformRotationFromServerParam(ItemEntry.Param)
    end
  end
end

local function ImportPetSlots(Draft, PetParamGroup, OwnerAvatar)
  if CustomDisplayServerSupport.Pet ~= true then
    return
  end
  ClearPetSlots(Draft)
  for _, Entry in ipairs(M:CollectPetParamEntries(PetParamGroup)) do
    local PetParam = Entry.Param
    if type(PetParam) == "table" then
      local PetData = BuildImportPetData(PetParam, OwnerAvatar)
      if PetData then
        local Slot = DisplayDraft:GetPetSlot(Draft, Entry.Index)
        Slot.PetData = PetData
        Slot.Transform = M:BuildTransformFromServerParam(PetParam)
        Slot.TransformRotation = M:BuildTransformRotationFromServerParam(PetParam)
      end
    end
  end
end

function M:BuildAppearanceSuitFromServerAppearance(ServerAppearance)
  if not ServerAppearance then
    return nil
  end
  local CurrentPlanIndex = ServerAppearance.CurrentPlanIndex or 1
  local CurrentHairPlanIndex = ServerAppearance.CurrentHairPlanIndex or 1
  local SkinColors = ServerAppearance.SkinColors or {}
  local HairColors = ServerAppearance.HairColors or {}
  local AccessorySuit = {}
  for AccessoryTypeIndex, AccessoryId in pairs(ServerAppearance.Accessory or {}) do
    local NumericAccessoryId = tonumber(AccessoryId)
    if NumericAccessoryId and NumericAccessoryId > 0 then
      AccessorySuit[AccessoryTypeIndex] = NumericAccessoryId
    end
  end
  
  local function ResolveColorPlan(Colors, PlanIndex)
    local PlanColors = Colors[PlanIndex]
    if type(PlanColors) == "table" then
      return PlanColors
    end
    return Colors
  end
  
  return {
    SkinId = ServerAppearance.SkinId,
    SkinLevel = ServerAppearance.SkinSelectedLevel or ServerAppearance.SkinLevel or 1,
    HairId = ServerAppearance.HairId,
    Colors = ResolveColorPlan(SkinColors, CurrentPlanIndex),
    HairColors = ResolveColorPlan(HairColors, CurrentHairPlanIndex),
    AccessorySuit = AccessorySuit,
    AccessoryCustomParams = ServerAppearance.AccessoryCustomParams or {},
    IsShowPartMesh = ServerAppearance.IsShowPartMesh,
    IsCornerVisible = ServerAppearance.IsCornerVisible,
    CurrentPlanIndex = CurrentPlanIndex,
    CharId = ServerAppearance.CharId
  }
end

function M:BuildCameraDataFromServerParam(CameraParam)
  if not CameraParam then
    return nil
  end
  local Position = CameraParam.Position
  local Rotation = CameraParam.Rotation
  if type(Position) ~= "table" or type(Rotation) ~= "table" then
    return nil
  end
  if nil == Position[1] or nil == Position[2] or nil == Position[3] or nil == Rotation[1] or nil == Rotation[2] or nil == Rotation[3] then
    return nil
  end
  local PositionX = Position[1] or 0
  local PositionY = Position[2] or 0
  local PositionZ = Position[3] or 0
  local RotationRoll = Rotation[1] or 0
  local RotationPitch = Rotation[2] or 0
  local RotationYaw = Rotation[3] or 0
  if 0 == PositionX and 0 == PositionY and 0 == PositionZ and 0 == RotationRoll and 0 == RotationPitch and 0 == RotationYaw then
    DebugPrint("PersonInfo_DisplayPersistence: ignore zero camera param")
    return nil
  end
  local LocalPosition = {
    X = PositionX,
    Y = PositionY,
    Z = PositionZ
  }
  local LocalRotation = {
    Roll = RotationRoll,
    Pitch = RotationPitch,
    Yaw = RotationYaw
  }
  return {
    LocalPosition = LocalPosition,
    LocalRotation = LocalRotation,
    Offset = {
      Horizontal = LocalPosition.Y or 0,
      Vertical = LocalPosition.Z or 0
    },
    Distance = LocalPosition.X or 0,
    Rotation = {
      Pitch = LocalRotation.Pitch or 0,
      Yaw = LocalRotation.Yaw or 0
    },
    HasCustomCamera = true
  }
end

function M:BuildCharacterActionFromServerParam(CharParam)
  if not CharParam then
    return nil
  end
  local PoseId = CharParam.PoseId
  if nil == PoseId then
    return nil
  end
  local GestureConfig = PoseId and DataMgr.CustomGesture and DataMgr.CustomGesture[PoseId] or nil
  if not GestureConfig then
    return nil
  end
  local ReleaseWheel = GestureConfig.ReleaseWheel
  if ReleaseWheel and 0 ~= ReleaseWheel then
    local Resource = DataMgr.Resource and DataMgr.Resource[ReleaseWheel] or nil
    return {
      PoseId = PoseId,
      Mode = DisplayTypes.AnimMode.Montage,
      GestureTag = GestureConfig.GestureTag or "Gesture",
      ReleaseWheel = ReleaseWheel,
      ResourceId = ReleaseWheel,
      MontagePath = Resource and Resource.PlayAnim or nil
    }
  end
  return {
    PoseId = PoseId,
    Mode = DisplayTypes.AnimMode.Sequence,
    GestureTag = GestureConfig.GestureTag or "Pose",
    Document = GestureConfig.Document,
    PoseName = GestureConfig.PoseName
  }
end

function M:BuildDefaultWeaponAction(WeaponData)
  if not WeaponData then
    return nil
  end
  local PoseTag = "Melee"
  if WeaponData.HasTag and WeaponData:HasTag("Ranged") then
    PoseTag = "Ranged"
  end
  return {PoseTag = PoseTag}
end

function M:BuildStickerDisplayData(Sticker)
  if type(Sticker) ~= "table" then
    return nil
  end
  local StickerId = tonumber(Sticker.StickerId or Sticker.Id)
  if not StickerId or StickerId <= 0 then
    return nil
  end
  local Position2D = Sticker.Position2D
  local PosX = Sticker.PosX
  local PosY = Sticker.PosY
  if nil == PosX and type(Position2D) == "table" then
    PosX = Position2D[1]
  end
  if nil == PosY and type(Position2D) == "table" then
    PosY = Position2D[2]
  end
  local Cfg = DataMgr.CustomStick and DataMgr.CustomStick[StickerId] or nil
  return {
    StickerId = StickerId,
    PosX = tonumber(PosX) or 0,
    PosY = tonumber(PosY) or 0,
    Scale = tonumber(Sticker.Scale) or 1,
    Icon = Sticker.Icon or Cfg and Cfg.Icon or nil,
    StickerPath = Sticker.StickerPath or Cfg and Cfg.StickerPath or Sticker.Icon or Cfg and Cfg.Icon or nil,
    Name = Sticker.Name or Cfg and Cfg.Name or nil
  }
end

function M:ApplySaveDataToDraft(Draft, SaveData, OwnerAvatar)
  if type(Draft) ~= "table" or type(SaveData) ~= "table" then
    return nil
  end
  Draft.Scene = "table" == type(Draft.Scene) and Draft.Scene or {}
  local SceneId = tonumber(SaveData.SceneId)
  if SceneId and SceneId > 0 then
    Draft.Scene.SceneId = SceneId
  end
  Draft.Scene.LightParam = ImportLightParam(SaveData, Draft.Scene.SceneId)
  ImportItemSlots(Draft, SaveData.ItemParamGroup)
  ImportPetSlots(Draft, SaveData.PetParamGroup, OwnerAvatar)
  Draft.Other = "table" == type(Draft.Other) and Draft.Other or {}
  Draft.Other.Filter = ImportFilterParam(SaveData.Filter)
  local Sticker = SaveData.Sticker
  if type(Sticker) ~= "table" then
    Sticker = SaveData.StickerParam
  end
  Draft.Other.Sticker = M:BuildStickerDisplayData(Sticker)
  return Draft
end

function M:ExportSaveData(Draft)
  Draft = Draft or DisplayDraft:CreateEmpty()
  return {
    SceneId = Draft.Scene and Draft.Scene.SceneId or nil,
    CharParamGroup = ExportCharacterParamGroup(Draft),
    ItemParamGroup = ExportItemParamGroup(Draft),
    LightParam = ExportLightParam(Draft),
    CameraParam = ExportCameraParam(Draft),
    PetParamGroup = ExportPetParamGroup(Draft),
    StickerParam = ExportStickerParam(Draft),
    Filter = ExportFilterParam(Draft)
  }
end

return M
