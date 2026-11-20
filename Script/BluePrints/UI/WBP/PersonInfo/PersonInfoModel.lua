local PersonInfoCommon = require("BluePrints.UI.WBP.PersonInfo.PersonInfoCommon")
local GuildController = require("BluePrints.UI.WBP.Guild.Controller.GuildController")
local GuildLogoInfo = require("BluePrints.UI.WBP.Guild.Common.GuildLogoInfo")
local DisplayDraft = require("BluePrints.UI.WBP.PersonInfo.Showcase.PersonInfo_DisplayDraft")
local DisplayConfig = require("BluePrints.UI.WBP.PersonInfo.Showcase.PersonInfo_DisplayConfig")
local DisplayPersistence = require("BluePrints.UI.WBP.PersonInfo.Showcase.PersonInfo_DisplayPersistence")
local PersonalInfoCustomTypes = require("BluePrints.Client.CustomTypes.PersonalInfo")
local CommonUtils = require("Utils.CommonUtils")
local ArmoryUtils = require("BluePrints.UI.WBP.Armory.ArmoryUtils")
local M = Class("BluePrints.Common.MVC.Model")
local CustomDisplayServerSupport = PersonInfoCommon.CustomDisplayServerSupport or {}
local CustomDisplayDefaults = PersonInfoCommon.CustomDisplayDefaults

function M:Init()
  M.Super.Init(self)
  self._Avatar = nil
  self:GetAvatar()
  self._ModelInfo = {}
  self._PersonID = nil
  self._DisplayPlan = {}
  self.OtherPersonInfo = nil
  self.OtherBattleDumpInfo = nil
  self._CustomDisplayExtend = {
    PetParamGroup = {},
    Sticker = nil,
    Filter = nil
  }
  self._OwnerCustomDisplayExtend = {
    PetParamGroup = {},
    Sticker = nil,
    Filter = nil
  }
end

function M:CacheOtherRaidRankRecord(Uid, RankRecord)
  if nil == Uid or type(RankRecord) ~= "table" then
    return
  end
  if not self.OtherRaidRankRecordByUid then
    self.OtherRaidRankRecordByUid = {}
    self.OtherRaidRankRecordOrder = {}
  end
  local Key = tostring(Uid)
  local Cache = self.OtherRaidRankRecordByUid
  local Order = self.OtherRaidRankRecordOrder
  if nil == Cache[Key] then
    Order[#Order + 1] = Key
    while #Order > 16 do
      local OldKey = table.remove(Order, 1)
      Cache[OldKey] = nil
    end
  end
  Cache[Key] = RankRecord
  if nil ~= self._PendingRaidUid and self._PendingRaidUid == Key then
    local Cb = self._PendingRaidReady
    self._PendingRaidUid = nil
    self._PendingRaidReady = nil
    if Cb then
      Cb(RankRecord)
    end
  end
end

function M:WaitOtherRaidRankRecord(Uid, Callback)
  if nil == Uid then
    return
  end
  self._PendingRaidUid = tostring(Uid)
  self._PendingRaidReady = Callback
end

function M:CancelWaitOtherRaidRankRecord()
  self._PendingRaidUid = nil
  self._PendingRaidReady = nil
end

function M:GetOtherRaidRankRecord(Uid)
  if nil == Uid or not self.OtherRaidRankRecordByUid then
    return nil
  end
  return self.OtherRaidRankRecordByUid[tostring(Uid)]
end

function M:GetOtherPersonUid()
  if self:IsOwener() then
    return nil
  end
  return self._PersonID
end

function M:HasRaidSeasonHistory()
  local Info = self.OtherPersonInfo
  local Records = Info and Info.RaidSeasonsRecord
  return type(Records) == "table" and next(Records) ~= nil
end

function M:InitData(PlayerInfo)
  if self._Avatar == nil then
    self._Avatar = GWorld:GetAvatar()
  end
  if nil ~= PlayerInfo then
    self._PersonID = PlayerInfo.Uuid
    self.OtherPersonInfo = PlayerInfo
  else
    self._PersonID = nil
    self.OtherPersonInfo = nil
  end
  self.OtherRaidSeasonRankRecord = nil
  self.OtherInfoReadyTime = GWorld and GWorld.GetCurrentTime and GWorld:GetCurrentTime() or nil
  self:CancelWaitOtherRaidRankRecord()
  self._DisplayPlan = {}
  self._DisplayPlan.CharDisplayPlans = {
    [1] = {},
    [2] = {},
    [3] = {}
  }
  self._DisplayPlan.WeaponDisplayPlans = {
    [1] = {},
    [2] = {},
    [3] = {}
  }
  if nil ~= self._PersonID then
    local CharInfo = self:ChangeToCharBattleDumpInfo(PlayerInfo.Char)
    local WeaponInfo = self:ChangeToWeaponBattleDumpInfo(PlayerInfo.Weapon)
    self.OtherBattleDumpInfo = {
      Char = CharInfo,
      Weapon = WeaponInfo,
      WeaponForgeLevel = PlayerInfo.WeaponForgeLevel or 0
    }
    self.OtherPersonInfo = PlayerInfo
    local CustomDisplay = PlayerInfo.CustomDisplay or {}
    local CustomCharParams = CustomDisplay.CharParamGroup or {}
    for i = 1, 3 do
      if self.OtherPersonInfo.Char[i] then
        self.OtherPersonInfo.Char[i].RoleId = self.OtherPersonInfo.Char[i].CharId
        local CustomParam = CustomCharParams[i]
        self._DisplayPlan.CharDisplayPlans[i] = {
          CharId = self.OtherPersonInfo.Char[i].CharId,
          AppearancePlan = CustomParam and CustomParam.AppearancePlan or nil,
          ModPlan = CustomParam and CustomParam.ModPlan or nil
        }
      end
      if self.OtherPersonInfo.Weapon[i] then
        self.OtherPersonInfo.Weapon[i].RoleId = self.OtherPersonInfo.Weapon[i].WeaponId
        self._DisplayPlan.WeaponDisplayPlans[i] = {
          WeaponId = self.OtherPersonInfo.Weapon[i].WeaponId
        }
      end
    end
  else
    for i = 1, 3 do
      if nil ~= self._Avatar.PersonalInfo.CharDisplay[i] then
        if nil == self._Avatar.Chars[self._Avatar.PersonalInfo.CharDisplay[i].Id] then
          self._Avatar.PersonalInfo.CharDisplay[i].Id = -1
        end
        self._DisplayPlan.CharDisplayPlans[i] = {
          CharId = self._Avatar.PersonalInfo.CharDisplay[i].Id,
          AppearancePlan = self._Avatar.PersonalInfo.CharDisplay[i].AppearancePlan,
          ModPlan = self._Avatar.PersonalInfo.CharDisplay[i].ModPlan
        }
      end
      if nil ~= self._Avatar.PersonalInfo.WeaponDisplay[i] then
        if nil == self._Avatar.Weapons[self._Avatar.PersonalInfo.WeaponDisplay[i].Id] then
          self._Avatar.PersonalInfo.WeaponDisplay[i].Id = -1
        end
        self._DisplayPlan.WeaponDisplayPlans[i] = {
          WeaponId = self._Avatar.PersonalInfo.WeaponDisplay[i].Id,
          ModPlan = self._Avatar.PersonalInfo.WeaponDisplay[i].ModPlan
        }
      end
    end
  end
  for i = 1, 3 do
    local Plan = self._DisplayPlan.CharDisplayPlans[i]
    if nil == Plan then
      self._DisplayPlan.CharDisplayPlans[i] = {CharId = -1}
    elseif nil == Plan.CharId then
      Plan.CharId = -1
    end
    Plan = self._DisplayPlan.WeaponDisplayPlans[i]
    if nil == Plan then
      self._DisplayPlan.WeaponDisplayPlans[i] = {WeaponId = -1}
    elseif nil == Plan.WeaponId then
      Plan.WeaponId = -1
    end
  end
  local CustomDisplayForExtend
  if nil ~= self._PersonID then
    CustomDisplayForExtend = PlayerInfo and PlayerInfo.CustomDisplay or nil
    self:_CacheCustomDisplayExtend(CustomDisplayForExtend, true)
  else
    self:_RestoreActiveCustomDisplayExtendFromOwner()
    CustomDisplayForExtend = self._Avatar and self._Avatar.PersonalInfo and self._Avatar.PersonalInfo.CustomDisplay or nil
    self:_CacheCustomDisplayExtend(CustomDisplayForExtend, false)
  end
end

function M:fakaini()
  local i = 1
  for __, char in pairs(self._Avatar.Chars) do
    if i > 3 then
      break
    end
    self._DisplayPlan.CharDisplayPlans[i] = {
      CharId = char.Uuid,
      AppearancePlan = 1,
      ModPlan = 2
    }
    i = i + 1
  end
  i = 1
  for __, weapon in pairs(self._Avatar.Weapons) do
    if i > 3 then
      break
    end
    self._DisplayPlan.WeaponDisplayPlans[i] = {
      WeaponId = weapon.Uuid,
      ModPlan = 2
    }
    i = i + 1
  end
end

function M:SetPersonID(PersonID)
  self._PersonID = PersonID
end

function M:GetDisplayContent()
  local DisplayContent = {
    CharContent = {},
    WeaponContent = {}
  }
  if self:IsOwener() then
    for index, Plan in ipairs(self._DisplayPlan.CharDisplayPlans) do
      local uuid = Plan.CharId
      local CharData = {}
      if -1 ~= uuid then
        local id = self._Avatar.Chars[uuid].CharId
        CharData.Id = id
        local IconPath = DataMgr.Char[id].Icon
        CharData.Icon = IconPath
        local Rarity = DataMgr.Char[id].CharRarity
        CharData.Rarity = Rarity
        CharData.ItemType = "Char"
        CharData.Level = self._Avatar.Chars[uuid].Level
      else
        CharData.Id = uuid
      end
      DisplayContent.CharContent[index] = CharData
    end
    for index, Plan in ipairs(self._DisplayPlan.WeaponDisplayPlans) do
      local WeaponData = {}
      local uuid = Plan.WeaponId
      if -1 ~= uuid then
        local id = self._Avatar.Weapons[uuid].WeaponId
        WeaponData.Id = id
        local IconPath = DataMgr.Weapon[id].Icon
        WeaponData.Icon = IconPath
        local Rarity = DataMgr.Weapon[id].WeaponRarity
        WeaponData.Rarity = Rarity
        WeaponData.Level = self._Avatar.Weapons[uuid].Level
      else
        WeaponData.Id = -1
      end
      DisplayContent.WeaponContent[index] = WeaponData
    end
  else
    for i = 1, 3 do
      local CharData = {}
      if self.OtherPersonInfo and self.OtherPersonInfo.Char and self.OtherPersonInfo.Char[i] then
        local id = self.OtherPersonInfo.Char[i].CharId
        CharData.Id = id
        local IconPath = DataMgr.Char[id].Icon
        CharData.Icon = IconPath
        local Rarity = DataMgr.Char[id].CharRarity
        CharData.Rarity = Rarity
        CharData.ItemType = "Char"
        CharData.Level = self.OtherPersonInfo.Char[i].Level
      else
        CharData.Id = -1
      end
      DisplayContent.CharContent[i] = CharData
    end
    for i = 1, 3 do
      local WeaponData = {}
      if self.OtherPersonInfo and self.OtherPersonInfo.Weapon and self.OtherPersonInfo.Weapon[i] then
        local id = self.OtherPersonInfo.Weapon[i].WeaponId
        WeaponData.Id = id
        local IconPath = DataMgr.Weapon[id].Icon
        WeaponData.Icon = IconPath
        WeaponData.ItemType = "Weapon"
        local Rarity = DataMgr.Weapon[id].WeaponRarity
        WeaponData.Rarity = Rarity
        WeaponData.Level = self.OtherPersonInfo.Weapon[i].Level
      else
        WeaponData.Id = -1
      end
      DisplayContent.WeaponContent[i] = WeaponData
    end
    DisplayContent.Birthday = self.OtherPersonInfo.Birthday
  end
  return DisplayContent
end

function M:GetCharSuitIndex(index)
  if -1 == index or nil == index then
    DebugPrint("index 不能为-1或0")
    return
  end
  local Uuid = self._DisplayPlan.CharDisplayPlans[index].CharId
  local suitindex = self._DisplayPlan.CharDisplayPlans[index].AppearancePlan
  if -1 == suitindex or 0 == suitindex then
    DebugPrint("外观方案为-1或0")
  end
  return Uuid, suitindex
end

function M:GetShowCharBaseInfo(index)
  if -1 == index then
    return nil
  end
  local CharId
  if self:IsOwener() then
    CharId = self._Avatar.Chars[self._DisplayPlan.CharDisplayPlans[index].CharId].CharId
  elseif self.OtherPersonInfo and self.OtherPersonInfo.Char[index] and self.OtherPersonInfo.Char[index].CharId then
    CharId = self.OtherPersonInfo.Char[index].CharId
  else
    return nil
  end
  local ElmtType = DataMgr.BattleChar[CharId].Attribute
  local IconName = "Armory_" .. ElmtType
  local AttributeIcon = LoadObject("/Game/UI/Texture/Dynamic/Atlas/Armory/T_" .. IconName .. ".T_" .. IconName)
  local Rarity = DataMgr.Char[CharId].CharRarity
  local Name = DataMgr.Char[CharId].CharName
  if not self:IsOwener() and (160101 == CharId or 1601 == CharId) and self.OtherPersonInfo and self.OtherPersonInfo.Nickname then
    Name = self.OtherPersonInfo.Nickname
  end
  local CharData = {
    AttributeIcon = AttributeIcon,
    Rarity = Rarity,
    Name = Name
  }
  return CharData
end

function M:GetShowCharData(index)
  if self:IsOwener() then
    local CharData = self._Avatar.Chars[self._DisplayPlan.CharDisplayPlans[index].CharId]
    return CharData
  else
    for i, Char in pairs(self._fakeAvatar.Chars) do
      if Char.CharId == self.OtherBattleDumpInfo.Char[index].RoleId then
        return Char
      end
    end
    ScreenPrint("未找到对应的武器数据" .. debug.traceback())
    return self._fakeAvatar.Chars[index]
  end
end

function M:GetShowWeaponData(index)
  if -1 == index then
    return nil
  end
  if self:IsOwener() then
    local WeaponData = self._Avatar.Weapons[self._DisplayPlan.WeaponDisplayPlans[index].WeaponId]
    return WeaponData
  else
    for i, weapon in pairs(self._fakeAvatar.Weapons) do
      if weapon.WeaponId == self.OtherBattleDumpInfo.Weapon[index].WeaponId then
        return weapon
      end
    end
    ScreenPrint("未找到对应的武器数据" .. debug.traceback())
  end
end

function M:IsOwener()
  if self._PersonID ~= nil then
    return false
  else
    return true
  end
end

function M:GetPersonalBaseInfo()
  local _ModelInfo = {}
  if self:IsOwener() then
    _ModelInfo.PlayerName = self._Avatar.Nickname
    _ModelInfo.PlayerSignature = self._Avatar.Signature
    _ModelInfo.CurrentLevel = self._Avatar.Level
    _ModelInfo.HeadIconId = self._Avatar.HeadIconId
    _ModelInfo.HeadFrameId = self._Avatar.HeadFrameId
    _ModelInfo.Uid = self._Avatar.Uid
    _ModelInfo.IsOwner = true
    _ModelInfo.TitleFrame = self._Avatar.TitleFrame
    _ModelInfo.TitleAfter = self._Avatar.TitleAfter
    _ModelInfo.TitleBefore = self._Avatar.TitleBefore
    self:FillOwnerGuildBaseInfo(_ModelInfo, self._Avatar)
  else
    _ModelInfo.PlayerName = self.OtherPersonInfo.Nickname
    _ModelInfo.PlayerSignature = self.OtherPersonInfo.Signature
    _ModelInfo.CurrentLevel = self.OtherPersonInfo.Level
    _ModelInfo.HeadIconId = self.OtherPersonInfo.HeadIconId
    _ModelInfo.HeadFrameId = self.OtherPersonInfo.HeadFrameId
    _ModelInfo.Uid = self.OtherPersonInfo.Uuid
    _ModelInfo.TitleFrame = self.OtherPersonInfo.TitleFrame
    _ModelInfo.TitleAfter = self.OtherPersonInfo.TitleAfter
    _ModelInfo.TitleBefore = self.OtherPersonInfo.TitleBefore
    self:FillGuildBaseInfo(_ModelInfo, self.OtherPersonInfo)
  end
  return _ModelInfo
end

function M:GetPersonalInfoBackground()
  local BackgroundId
  if self:IsOwener() then
    BackgroundId = self._Avatar.PersonalInfo.BackgroundIds and self._Avatar.PersonalInfo.BackgroundIds[CommonConst.PersonalInfoBgType.PersonalInfo] or nil
  else
    BackgroundId = self.OtherPersonInfo.BackgroundIds and self.OtherPersonInfo.BackgroundIds[CommonConst.PersonalInfoBgType.PersonalInfo] or nil
  end
  if BackgroundId and -1 ~= BackgroundId then
    local BgConfig = DataMgr.Background[BackgroundId]
    if BgConfig then
      return BgConfig.PersonalInfoWidget or nil
    end
  end
  return nil
end

function M:GetCustomDisplaySceneId()
  local DefaultSceneId = 101
  if self:IsOwener() then
    local PersonalInfo = self._Avatar and self._Avatar.PersonalInfo or nil
    local CustomDisplay = PersonalInfo and PersonalInfo.CustomDisplay or nil
    return CustomDisplay and CustomDisplay.SceneId or DefaultSceneId
  end
  local CustomDisplay = self.OtherPersonInfo and self.OtherPersonInfo.CustomDisplay or nil
  return CustomDisplay and CustomDisplay.SceneId or DefaultSceneId
end

function M:GetOwnedCustomDisplaySceneIdList()
  if not self:IsOwener() then
    return {}
  end
  local Avatar = self._Avatar or GWorld:GetAvatar()
  local SceneIdList = Avatar and Avatar.PersonalInfoSceneList or nil
  local Result = {}
  for _, SceneId in ipairs(SceneIdList or {}) do
    if type(SceneId) == "number" then
      Result[#Result + 1] = SceneId
    end
  end
  return Result
end

function M:GetOwnedCustomDisplayGestureIdList()
  if not self:IsOwener() then
    return {}
  end
  local Avatar = self._Avatar or GWorld:GetAvatar()
  local GestureIdList = Avatar and Avatar.PersonalInfoGestureList or nil
  local Result = {}
  for _, PoseId in ipairs(GestureIdList or {}) do
    if type(PoseId) == "number" then
      Result[#Result + 1] = PoseId
    end
  end
  return Result
end

function M:HasOwnedCustomDisplayScene(SceneId)
  if not self:IsOwener() then
    return true
  end
  if type(SceneId) ~= "number" then
    return false
  end
  for _, OwnedSceneId in ipairs(self:GetOwnedCustomDisplaySceneIdList()) do
    if OwnedSceneId == SceneId then
      return true
    end
  end
  return false
end

function M:HasOwnedCustomDisplayGesture(PoseId)
  if not self:IsOwener() then
    return true
  end
  if type(PoseId) ~= "number" then
    return false
  end
  for _, OwnedPoseId in ipairs(self:GetOwnedCustomDisplayGestureIdList()) do
    if OwnedPoseId == PoseId then
      return true
    end
  end
  return false
end

function M:GetOwnedCustomDisplayStickerIdList()
  if not self:IsOwener() then
    return {}
  end
  local Avatar = self._Avatar or GWorld:GetAvatar()
  local StickIdList = Avatar and Avatar.PersonalInfoStickList or nil
  local Result = {}
  for _, StickId in ipairs(StickIdList or {}) do
    if type(StickId) == "number" then
      Result[#Result + 1] = StickId
    end
  end
  return Result
end

function M:HasOwnedCustomDisplaySticker(StickerId)
  if not self:IsOwener() then
    return true
  end
  StickerId = tonumber(StickerId)
  if not StickerId then
    return false
  end
  local Avatar = self._Avatar or GWorld:GetAvatar()
  local StickList = Avatar and Avatar.PersonalInfoStickList or nil
  if not StickList then
    return false
  end
  if StickList.HasValue then
    return StickList:HasValue(StickerId)
  end
  for _, OwnedStickId in ipairs(self:GetOwnedCustomDisplayStickerIdList()) do
    if OwnedStickId == StickerId then
      return true
    end
  end
  return false
end

function M:IsValidOwnedCustomDisplaySticker(StickerId)
  StickerId = tonumber(StickerId)
  if not StickerId or StickerId <= 0 then
    return false
  end
  local Cfg = DataMgr.CustomStick and DataMgr.CustomStick[StickerId]
  if not Cfg then
    return false
  end
  return self:HasOwnedCustomDisplaySticker(StickerId)
end

function M:GetFirstOwnedCustomDisplaySceneId(FallbackSceneId)
  if not self:IsOwener() then
    return FallbackSceneId or self:GetCustomDisplaySceneId()
  end
  if type(FallbackSceneId) == "number" and self:HasOwnedCustomDisplayScene(FallbackSceneId) then
    return FallbackSceneId
  end
  local CurrentSceneId = self:GetCustomDisplaySceneId()
  if self:HasOwnedCustomDisplayScene(CurrentSceneId) then
    return CurrentSceneId
  end
  local SceneIdList = self:GetOwnedCustomDisplaySceneIdList()
  if #SceneIdList > 0 then
    return SceneIdList[1]
  end
  return FallbackSceneId or CurrentSceneId or 101
end

local function NormalizeCustomDisplayInfo(CustomDisplayInfo)
  if type(CustomDisplayInfo) ~= "table" then
    return CustomDisplayInfo
  end
  local CharParamGroup = CustomDisplayInfo.CharParamGroup
  if type(CharParamGroup) == "table" then
    for _, CharParam in ipairs(CharParamGroup) do
      if type(CharParam) == "table" then
        local PoseId = CharParam.PoseId
        local GestureConfig = PoseId and DataMgr.CustomGesture and DataMgr.CustomGesture[PoseId] or nil
        if not GestureConfig then
          CharParam.PoseId = nil
        end
      end
    end
  end
  return CustomDisplayInfo
end

local function ResolveCustomDisplaySlotIndex(CharParam, FallbackIndex)
  local SlotIndex = tonumber(CharParam and CharParam.SlotIndex or nil) or FallbackIndex
  if type(SlotIndex) ~= "number" or SlotIndex <= 0 then
    return FallbackIndex
  end
  return SlotIndex
end

local function EnrichStickerData(Sticker)
  return DisplayPersistence:BuildStickerDisplayData(Sticker)
end

function M:ResolveDisplayStickerData(Sticker)
  if type(Sticker) ~= "table" then
    return nil
  end
  local StickerId = tonumber(Sticker.StickerId or Sticker.Id)
  if not StickerId or not self:IsValidOwnedCustomDisplaySticker(StickerId) then
    return nil
  end
  return EnrichStickerData(Sticker)
end

local function BuildStickerParam(Sticker)
  local StickerData = EnrichStickerData(Sticker)
  if not StickerData then
    return {}
  end
  return {
    StickerId = tonumber(StickerData.StickerId),
    Position2D = {
      tonumber(StickerData.PosX) or 0,
      tonumber(StickerData.PosY) or 0
    },
    Scale = tonumber(StickerData.Scale) or 1
  }
end

local function EnrichFilterData(Filter)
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
    FilterId = FilterId,
    Intensity = tonumber(Filter.Intensity) or CustomDisplayDefaults.FilterIntensity
  }
end

local function BuildFilterSaveParam(Filter)
  if type(Filter) ~= "table" then
    return {}
  end
  local FilterId = tonumber(Filter.Id)
  if not FilterId or FilterId <= 0 then
    FilterId = tonumber(Filter.FilterId)
  end
  if not FilterId or FilterId <= 0 then
    return {}
  end
  return {
    Id = FilterId,
    Intensity = tonumber(Filter.Intensity) or 0
  }
end

local function CloneCustomDisplayExtend(Source)
  Source = Source or {}
  local PetParamGroup = {}
  for _, Entry in ipairs(DisplayPersistence:CollectPetParamEntries(Source.PetParamGroup)) do
    local PetParam = Entry.Param
    PetParamGroup[Entry.Index] = {
      PetId = PetParam.PetId,
      UniqueId = PetParam.UniqueId,
      Position = PetParam.Position,
      Rotation = PetParam.Rotation
    }
  end
  return {
    PetParamGroup = PetParamGroup,
    Sticker = EnrichStickerData(Source.StickerParam or Source.Sticker),
    Filter = EnrichFilterData(Source.Filter)
  }
end

function M:_CacheCustomDisplayExtend(Info, bReplace)
  local Source = Info
  if type(Source) ~= "table" then
    Source = {}
  elseif CommonUtils and CommonUtils.BinaryDump then
    local Ok, Dump = pcall(CommonUtils.BinaryDump, Source)
    if Ok and type(Dump) == "table" then
      Source = Dump
    end
  end
  if true == bReplace then
    self._CustomDisplayExtend = {
      PetParamGroup = "table" == type(Source.PetParamGroup) and Source.PetParamGroup or {},
      Sticker = EnrichStickerData(Source.StickerParam or Source.Sticker),
      Filter = EnrichFilterData(Source.Filter)
    }
    return
  end
  local Extend = self._CustomDisplayExtend or {
    PetParamGroup = {},
    Sticker = nil,
    Filter = nil
  }
  if "table" == type(Source.PetParamGroup) then
    Extend.PetParamGroup = Source.PetParamGroup
  end
  if "table" == type(Source.StickerParam) or "table" == type(Source.Sticker) then
    Extend.Sticker = EnrichStickerData(Source.StickerParam or Source.Sticker)
  end
  if "table" == type(Source.Filter) then
    Extend.Filter = EnrichFilterData(Source.Filter)
  end
  self._CustomDisplayExtend = Extend
end

function M:_SyncOwnerCustomDisplayExtendFromActive()
  self._OwnerCustomDisplayExtend = CloneCustomDisplayExtend(self._CustomDisplayExtend)
end

function M:_RestoreActiveCustomDisplayExtendFromOwner()
  self._CustomDisplayExtend = CloneCustomDisplayExtend(self._OwnerCustomDisplayExtend)
end

function M:_GetCustomDisplayRawTable()
  local PersonalInfo
  if self:IsOwener() then
    PersonalInfo = self._Avatar and self._Avatar.PersonalInfo or nil
  else
    PersonalInfo = self.OtherPersonInfo
  end
  local CustomDisplay = PersonalInfo and PersonalInfo.CustomDisplay or nil
  if not CustomDisplay then
    return nil
  end
  local Raw
  if CommonUtils and CommonUtils.BinaryDump then
    local Ok, Dump = pcall(CommonUtils.BinaryDump, CustomDisplay)
    if Ok and type(Dump) == "table" then
      Raw = Dump
    end
  end
  if type(Raw) ~= "table" then
    Raw = {
      SceneId = CustomDisplay.SceneId,
      CharParamGroup = CustomDisplay.CharParamGroup,
      CameraParam = CustomDisplay.CameraParam,
      LightParam = CustomDisplay.LightParam,
      ItemParamGroup = CustomDisplay.ItemParamGroup,
      PetParamGroup = CustomDisplay.PetParamGroup,
      StickerParam = CustomDisplay.StickerParam,
      Sticker = CustomDisplay.Sticker,
      Filter = CustomDisplay.Filter
    }
  end
  local Extend = self._CustomDisplayExtend or {}
  if CustomDisplayServerSupport.Pet == true then
    local bUseExtend = "table" ~= type(Raw.PetParamGroup) or 0 == #DisplayPersistence:CollectPetParamEntries(Raw.PetParamGroup)
    if bUseExtend then
      Raw.PetParamGroup = Extend.PetParamGroup or {}
    end
  else
    Raw.PetParamGroup = nil
  end
  if "table" ~= type(Raw.Sticker) then
    Raw.Sticker = EnrichStickerData(Raw.StickerParam)
  end
  if "table" ~= type(Raw.Sticker) then
    Raw.Sticker = Extend.Sticker
  end
  if CustomDisplayServerSupport.Filter == true then
    if "table" ~= type(Raw.Filter) then
      Raw.Filter = Extend.Filter
    end
  else
    Raw.Filter = nil
  end
  return Raw
end

function M:_BuildCurrentCustomDisplaySaveBase()
  local Draft = self:GetCustomDisplayDraft()
  if Draft then
    return DisplayPersistence:ExportSaveData(Draft)
  end
  local Raw = self:_GetCustomDisplayRawTable() or {}
  return {
    SceneId = Raw.SceneId or self:GetCustomDisplaySceneId(),
    CharParamGroup = Raw.CharParamGroup or {},
    CameraParam = Raw.CameraParam,
    LightParam = Raw.LightParam,
    ItemParamGroup = Raw.ItemParamGroup or {},
    PetParamGroup = Raw.PetParamGroup or {},
    StickerParam = BuildStickerParam(Raw.Sticker or Raw.StickerParam),
    Filter = BuildFilterSaveParam(Raw.Filter)
  }
end

function M:GetPetData()
  local Raw = self:_GetCustomDisplayRawTable()
  local Group = Raw and Raw.PetParamGroup or nil
  if type(Group) ~= "table" then
    return {}
  end
  return Group
end

function M:GetStickerData()
  local Raw = self:_GetCustomDisplayRawTable()
  return self:ResolveDisplayStickerData(Raw and Raw.Sticker or nil)
end

function M:GetFilterData()
  local Raw = self:_GetCustomDisplayRawTable()
  return EnrichFilterData(Raw and Raw.Filter or nil)
end

function M:SavePetData(PetParamGroup, Callback)
  local SaveData = self:_BuildCurrentCustomDisplaySaveBase()
  SaveData.PetParamGroup = type(PetParamGroup) == "table" and PetParamGroup or {}
  return self:SaveCustomDisplay(SaveData, Callback)
end

function M:SaveStickerData(StickerData, Callback)
  local SaveData = self:_BuildCurrentCustomDisplaySaveBase()
  SaveData.StickerParam = BuildStickerParam(StickerData)
  return self:SaveCustomDisplay(SaveData, Callback)
end

function M:SaveFilterData(FilterData, Callback)
  local SaveData = self:_BuildCurrentCustomDisplaySaveBase()
  SaveData.Filter = EnrichFilterData(FilterData)
  return self:SaveCustomDisplay(SaveData, Callback)
end

function M:_FindOwnerCharByCharId(CharId)
  if not self._Avatar or not CharId then
    return nil, nil
  end
  CharId = tonumber(CharId)
  for Uuid, CharData in pairs(self._Avatar.Chars or {}) do
    if CharData and tonumber(CharData.CharId) == CharId then
      return CharData, Uuid
    end
  end
  return nil, nil
end

function M:_FindOwnerWeaponByWeaponId(WeaponId)
  if not self._Avatar or not WeaponId then
    return nil
  end
  WeaponId = tonumber(WeaponId)
  for _, WeaponData in pairs(self._Avatar.Weapons or {}) do
    if WeaponData and tonumber(WeaponData.WeaponId) == WeaponId then
      return WeaponData
    end
  end
  return nil
end

function M:_FindFakeCharByCharId(CharId)
  if not CharId then
    return nil
  end
  CharId = tonumber(CharId)
  local Avatar = self:GetFakeAvatar()
  for _, CharData in pairs(Avatar and Avatar.Chars or {}) do
    if CharData and tonumber(CharData.CharId) == CharId then
      return CharData
    end
  end
  return nil
end

function M:_FindFakeWeaponByWeaponId(WeaponId)
  if not WeaponId then
    return nil
  end
  WeaponId = tonumber(WeaponId)
  local Avatar = self:GetFakeAvatar()
  for _, WeaponData in pairs(Avatar and Avatar.Weapons or {}) do
    if WeaponData and tonumber(WeaponData.WeaponId) == WeaponId then
      return WeaponData
    end
  end
  return nil
end

function M:_GetOwnerAppearanceByDisplay(CharUuid, DisplayUnit)
  if not CharUuid or not self._Avatar then
    return nil
  end
  local CharData = self._Avatar.Chars and self._Avatar.Chars[CharUuid] or nil
  if not CharData then
    return nil
  end
  local ResolvedDisplayUnit = DisplayUnit
  if not ResolvedDisplayUnit then
    local PersonalInfo = self._Avatar.PersonalInfo
    local CharDisplayList = PersonalInfo and PersonalInfo.CharDisplay or nil
    local DisplayCount = CharDisplayList and CharDisplayList.Length and CharDisplayList:Length() or 0
    for Index = 1, DisplayCount do
      local Candidate = CharDisplayList:Get(Index)
      if Candidate and Candidate.Id == CharUuid then
        ResolvedDisplayUnit = Candidate
        break
      end
    end
  end
  local AppearancePlan = ResolvedDisplayUnit and ResolvedDisplayUnit.AppearancePlan or nil
  if AppearancePlan and AppearancePlan > 0 then
    return CharData:DumpAppearanceSuit(self._Avatar, AppearancePlan)
  end
  return nil
end

function M:_GetOtherCustomDisplayAppearance(CharId, SlotIndex)
  local CustomDisplay = self.OtherPersonInfo and self.OtherPersonInfo.CustomDisplay or nil
  local CharParamGroup = CustomDisplay and CustomDisplay.CharParamGroup or nil
  if not CharParamGroup then
    return nil
  end
  for Index, CharParam in ipairs(CharParamGroup) do
    local ParamSlotIndex = ResolveCustomDisplaySlotIndex(CharParam, Index)
    if ParamSlotIndex == SlotIndex and CharParam and CharParam.CharId == CharId then
      return CharParam.Appearance
    end
  end
  return nil
end

function M:GetDisplayPreviewSourceSlots()
  local Slots = {}
  if self:IsOwener() then
    local PersonalInfo = self._Avatar and self._Avatar.PersonalInfo or nil
    local CharDisplayList = PersonalInfo and PersonalInfo.CharDisplay or nil
    local WeaponDisplayList = PersonalInfo and PersonalInfo.WeaponDisplay or nil
    for SlotIndex = 1, 3 do
      local CharDisplay = CharDisplayList and CharDisplayList.Get and CharDisplayList:Get(SlotIndex) or nil
      local CharUuid = CharDisplay and CharDisplay.Id or nil
      local CharData = CharUuid and self._Avatar and self._Avatar.Chars and self._Avatar.Chars[CharUuid] or nil
      if CharData then
        local WeaponDisplay = WeaponDisplayList and WeaponDisplayList.Get and WeaponDisplayList:Get(SlotIndex) or nil
        local WeaponUuid = WeaponDisplay and WeaponDisplay.Id or nil
        Slots[SlotIndex] = {
          CharData = CharData,
          Avatar = self._Avatar,
          WeaponData = WeaponUuid and self._Avatar.Weapons and self._Avatar.Weapons[WeaponUuid] or nil,
          Appearance = self:_GetOwnerAppearanceByDisplay(CharUuid, CharDisplay)
        }
      end
    end
    return Slots
  end
  for SlotIndex = 1, 3 do
    local CharInfo = self.OtherPersonInfo and self.OtherPersonInfo.Char and self.OtherPersonInfo.Char[SlotIndex] or nil
    if CharInfo and CharInfo.CharId then
      local WeaponInfo = self.OtherPersonInfo and self.OtherPersonInfo.Weapon and self.OtherPersonInfo.Weapon[SlotIndex] or nil
      local ServerAppearance = self:_GetOtherCustomDisplayAppearance(CharInfo.CharId, SlotIndex) or CharInfo.Appearance
      Slots[SlotIndex] = {
        CharData = self:_FindFakeCharByCharId(CharInfo.CharId),
        Avatar = self:GetFakeAvatar(),
        WeaponData = WeaponInfo and WeaponInfo.WeaponId and self:_FindFakeWeaponByWeaponId(WeaponInfo.WeaponId) or nil,
        Appearance = ServerAppearance and DisplayPersistence:BuildAppearanceSuitFromServerAppearance(ServerAppearance) or nil
      }
    end
  end
  return Slots
end

function M:GetCustomDisplayDraft()
  local PersonalInfo
  if self:IsOwener() then
    PersonalInfo = self._Avatar and self._Avatar.PersonalInfo or nil
  else
    PersonalInfo = self.OtherPersonInfo
  end
  local CustomDisplay = PersonalInfo and PersonalInfo.CustomDisplay or nil
  if not CustomDisplay then
    return nil
  end
  CustomDisplay = NormalizeCustomDisplayInfo(CustomDisplay)
  local Draft = DisplayDraft:CreateEmpty(CustomDisplay.SceneId)
  local Avatar = self:IsOwener() and self._Avatar or self:GetFakeAvatar()
  local CustomDisplayRaw = self:_GetCustomDisplayRawTable() or CustomDisplay
  for Index, CharParam in ipairs(CustomDisplay.CharParamGroup or {}) do
    local SlotIndex = ResolveCustomDisplaySlotIndex(CharParam, Index)
    local Slot = DisplayDraft:GetCharacterSlot(Draft, SlotIndex)
    local CharData, CharUuid
    if CharParam and CharParam.CharId then
      if self:IsOwener() then
        CharData, CharUuid = self:_FindOwnerCharByCharId(CharParam.CharId)
      else
        CharData = self:_FindFakeCharByCharId(CharParam.CharId)
      end
    end
    if CharData then
      Slot.CharData = CharData
      Slot.Avatar = Avatar
      Slot.Transform = DisplayPersistence:BuildTransformFromServerParam(CharParam)
      Slot.TransformRotation = DisplayPersistence:BuildTransformRotationFromServerParam(CharParam)
      Slot.Action = DisplayPersistence:BuildCharacterActionFromServerParam(CharParam)
      if self:IsOwener() then
        local DisplayUnit
        if (CharParam.AppearancePlan or 0) > 0 then
          DisplayUnit = {
            AppearancePlan = CharParam.AppearancePlan
          }
        end
        Slot.Appearance = self:_GetOwnerAppearanceByDisplay(CharUuid, DisplayUnit)
      elseif CharParam.Appearance then
        Slot.Appearance = DisplayPersistence:BuildAppearanceSuitFromServerAppearance(CharParam.Appearance)
      end
      local CharParamWeaponId = tonumber(CharParam.WeaponId)
      if CharParamWeaponId and 0 ~= CharParamWeaponId then
        if self:IsOwener() then
          Slot.WeaponData = self:_FindOwnerWeaponByWeaponId(CharParamWeaponId)
        else
          Slot.WeaponData = self:_FindFakeWeaponByWeaponId(CharParamWeaponId)
        end
      end
      if Slot.WeaponData and Slot.Action == nil then
        Slot.Action = DisplayPersistence:BuildDefaultWeaponAction(Slot.WeaponData)
      end
    end
  end
  Draft.Camera = DisplayPersistence:BuildCameraDataFromServerParam(CustomDisplay.CameraParam) or Draft.Camera
  local OwnerAvatar = self:IsOwener() and (self._Avatar or GWorld:GetAvatar()) or nil
  DisplayPersistence:ApplySaveDataToDraft(Draft, {
    SceneId = CustomDisplayRaw.SceneId or CustomDisplay.SceneId,
    LightParam = CustomDisplayRaw.LightParam or CustomDisplay.LightParam,
    ItemParamGroup = CustomDisplayRaw.ItemParamGroup or CustomDisplay.ItemParamGroup,
    PetParamGroup = CustomDisplayRaw.PetParamGroup,
    Filter = CustomDisplayRaw.Filter
  }, OwnerAvatar)
  Draft.Other.Sticker = self:GetStickerData()
  return Draft
end

function M:Destory()
  M.Super.Destory(self)
end

function M:GetWeaponUuid()
  return self._Avatar.WeaponUuid
end

function M:GetHeadIcon()
  local HeadFrameId = self._ModelInfo.HeadIconId
  if HeadFrameId then
    if -1 == HeadFrameId then
      return nil
    else
      local Path = DataMgr.HeadFrame[HeadFrameId].SmallIcon
      local ImageResource = LoadObject(Path)
      return ImageResource
    end
  end
end

function M:GetDisplayItemsUuid(bisweapon, index)
  local str
  if true == bisweapon then
    str = "Weapon"
  else
    str = "Char"
  end
  local uuid = self._DisplayPlan[str .. "DisplayPlans"][index][str .. "Id"]
  return uuid
end

function M:GetTemporModelPlan(bisweapon, index, Plans)
  local str, tempplans
  if true == bisweapon then
    str = "Weapon"
    tempplans = Plans.TempWeaponShowPlan
  else
    str = "Char"
    tempplans = Plans.TempCharShowPlan
  end
  if nil ~= tempplans and tempplans[index] then
    local plan = tempplans[index]
    return plan
  else
    return self._DisplayPlan[str .. "DisplayPlans"][index]
  end
end

function M:GetTemporModelBoxItemData(bisweapon, index, Plans)
  local data = self:GetTempEditBoxItemData(bisweapon, index, Plans)
  if -1 == data then
    return nil
  end
  if nil == data then
    return self:GetEditBoxItemData(bisweapon, index)
  end
  return data
end

function M:GetEditBoxItemData(bisweapon, index)
  local str
  if true == bisweapon then
    str = "Weapon"
  else
    str = "Char"
  end
  local uuid = self._DisplayPlan[str .. "DisplayPlans"][index][str .. "Id"]
  if -1 == uuid then
    return nil
  end
  local id = self._Avatar[str .. "s"][uuid][str .. "Id"]
  local data = {}
  local IconPath = DataMgr[str][id].GachaIcon
  data.image = LoadObject(IconPath)
  data.name = DataMgr[str][id][str .. "Name"]
  data.lv = self._Avatar[str .. "s"][uuid].Level
  local Rarity = DataMgr[str][id][str .. "Rarity"]
  data.Rarity = Rarity
  if bisweapon then
    data.Tag = self._Avatar[str .. "s"][uuid].WeaponTag
  end
  data.Uuid = uuid
  return data
end

function M:GetTempEditBoxItemData(bisweapon, index, Plans)
  local str, tempplan
  if true == bisweapon then
    str = "Weapon"
    tempplan = Plans.TempWeaponShowPlan
  else
    str = "Char"
    tempplan = Plans.TempCharShowPlan
  end
  local uuid
  if nil ~= tempplan and tempplan[index] then
    uuid = tempplan[index][str .. "Id"]
  end
  if -1 == uuid then
    return -1
  elseif nil == uuid then
    return nil
  end
  local id = self._Avatar[str .. "s"][uuid][str .. "Id"]
  local data = {}
  local IconPath = DataMgr[str][id].GachaIcon
  data.image = LoadObject(IconPath)
  data.name = DataMgr[str][id][str .. "Name"]
  data.lv = self._Avatar[str .. "s"][uuid].Level
  local Rarity = DataMgr[str][id][str .. "Rarity"]
  data.Rarity = Rarity
  if bisweapon then
    data.Tag = self._Avatar[str .. "s"][uuid].WeaponTag
  end
  data.Uuid = uuid
  return data
end

function M:GetItemName(bisweapon, content)
  local str
  if bisweapon then
    str = "Weapon"
  else
    str = "Char"
  end
  local id = content.UnitId
  return DataMgr[str][id][str .. "Name"]
end

function M:GetItemUuid(content)
  local id = content.Uuid
  return id
end

function M:SaveShowPlan(TempCharShowPlan, TempWeaponShowPlan)
  local strs = {"Char", "Weaqpon"}
  if nil ~= TempCharShowPlan then
    for i = 1, 3 do
      if nil ~= TempCharShowPlan[i] then
        local Plan = TempCharShowPlan[i]
        self:LocalUpdateCharDisplay(i, Plan.CharId, Plan.AppearancePlan, Plan.ModPlan)
      end
    end
    self:SortCharDisplay()
    for i = 1, 3 do
      if nil ~= self._DisplayPlan.CharDisplayPlans[i] then
        local Plan = self._DisplayPlan.CharDisplayPlans[i]
        if -1 ~= Plan.CharId and self._Avatar.PersonalInfo.CharDisplay[i] then
          self._Avatar:UpdateCharDisplay(self.ReallyUpdate, i, Plan.CharId, Plan.AppearancePlan, Plan.ModPlan)
        elseif -1 ~= Plan.CharId and not self._Avatar.PersonalInfo.CharDisplay[i] then
          self._Avatar:AddCharDisplay(self.ReallyUpdate, Plan.CharId, Plan.AppearancePlan, Plan.ModPlan)
        end
      end
    end
    for i = 3, 1, -1 do
      if nil ~= self._DisplayPlan.CharDisplayPlans[i] then
        local Plan = self._DisplayPlan.CharDisplayPlans[i]
        if -1 == Plan.CharId and self._Avatar.PersonalInfo.CharDisplay[i] then
          self._Avatar:RemoveCharDisplay(self.ReallyUpdate, i)
        end
      end
    end
  end
  if nil ~= TempWeaponShowPlan then
    for i = 1, 3 do
      if nil ~= TempWeaponShowPlan[i] then
        local Plan = TempWeaponShowPlan[i]
        self:LocalUpdateWeaponDisplay(i, Plan.WeaponId, Plan.ModPlan)
      end
    end
    self:SortWeaponDisplay()
    for i = 1, 3 do
      if nil ~= self._DisplayPlan.WeaponDisplayPlans[i] then
        local Plan = self._DisplayPlan.WeaponDisplayPlans[i]
        if -1 ~= Plan.WeaponId and self._Avatar.PersonalInfo.WeaponDisplay[i] then
          self._Avatar:UpdateWeaponDisplay(self.ReallyUpdate, i, Plan.WeaponId, Plan.ModPlan)
        elseif -1 ~= Plan.WeaponId and not self._Avatar.PersonalInfo.WeaponDisplay[i] then
          self._Avatar:AddWeaponDisplay(self.ReallyUpdate, Plan.WeaponId, Plan.ModPlan)
        end
      end
    end
    for i = 3, 1, -1 do
      if nil ~= self._DisplayPlan.WeaponDisplayPlans[i] then
        local Plan = self._DisplayPlan.WeaponDisplayPlans[i]
        if -1 == Plan.WeaponId and self._Avatar.PersonalInfo.WeaponDisplay[i] then
          self._Avatar:RemoveWeaponDisplay(self.ReallyUpdate, i)
        end
      end
    end
  end
end

function M:SaveCustomDisplay(CustomDisplayInfo, Callback)
  if not self:IsOwener() then
    DebugPrint("SaveCustomDisplay only owner can save")
    return false
  end
  local Avatar = self._Avatar
  if not Avatar or not CustomDisplayInfo then
    DebugPrint("SaveCustomDisplay Invalid arguments")
    return false
  end
  CustomDisplayInfo = NormalizeCustomDisplayInfo(CustomDisplayInfo)
  CustomDisplayInfo.Filter = BuildFilterSaveParam(CustomDisplayInfo.Filter)
  
  local function OnSaveCallback(ret)
    local bSuccess = ErrorCode:Check(ret)
    if bSuccess and self._Avatar == Avatar and Avatar.PersonalInfo then
      self:_CacheCustomDisplayExtend({
        PetParamGroup = CustomDisplayServerSupport.Pet == true and CustomDisplayInfo.PetParamGroup or {},
        StickerParam = CustomDisplayInfo.StickerParam or BuildStickerParam(CustomDisplayInfo.Sticker),
        Filter = true == CustomDisplayServerSupport.Filter and CustomDisplayInfo.Filter or nil
      }, true)
      self:_SyncOwnerCustomDisplayExtendFromActive()
      local ConfirmedCustomDisplayInfo = {
        SceneId = CustomDisplayInfo.SceneId,
        CharParamGroup = CustomDisplayInfo.CharParamGroup,
        CameraParam = CustomDisplayInfo.CameraParam,
        LightParam = CustomDisplayInfo.LightParam,
        ItemParamGroup = true == CustomDisplayServerSupport.Item and CustomDisplayInfo.ItemParamGroup or {},
        PetParamGroup = CustomDisplayServerSupport.Pet == true and CustomDisplayInfo.PetParamGroup or {},
        StickerParam = CustomDisplayInfo.StickerParam or BuildStickerParam(CustomDisplayInfo.Sticker),
        Filter = true == CustomDisplayServerSupport.Filter and CustomDisplayInfo.Filter or {}
      }
      Avatar.PersonalInfo.CustomDisplay = PersonalInfoCustomTypes.PersonalInfoCustomDisplay(ConfirmedCustomDisplayInfo)
      Avatar.LocalCustomDisplayRevision = (Avatar.LocalCustomDisplayRevision or 0) + 1
    end
    if Callback then
      Callback(ret)
    end
  end
  
  Avatar:SetCustomDisplay(OnSaveCallback, CustomDisplayInfo)
  return true
end

function M:SaveCustomDisplayDraft(DisplayEditor, Callback)
  local SaveData = DisplayEditor and DisplayEditor.ExportSaveData and DisplayEditor:ExportSaveData() or nil
  if not SaveData then
    DebugPrint("SaveCustomDisplayDraft Invalid arguments")
    return false
  end
  local CharParamGroup = SaveData.CharParamGroup or {}
  local ItemParamGroup = SaveData.ItemParamGroup or {}
  local ItemCount = 0
  for _ in pairs(ItemParamGroup) do
    ItemCount = ItemCount + 1
  end
  DebugPrint(string.format("PersonInfoSaveCustomDisplay: SceneId=%s CharCount=%s ItemCount=%s", tostring(SaveData.SceneId), tostring(#CharParamGroup), tostring(ItemCount)))
  for Index, CharParam in ipairs(CharParamGroup) do
    local Position = CharParam.Position or {}
    local Rotation = CharParam.Rotation or {}
    DebugPrint(string.format("PersonInfoSaveCustomDisplay: slot=%s CharId=%s AppearancePlan=%s WeaponId=%s PoseId=%s Pos=(%s,%s,%s) Rot=(%s,%s,%s)", tostring(CharParam.SlotIndex or Index), tostring(CharParam.CharId), tostring(CharParam.AppearancePlan), tostring(CharParam.WeaponId), tostring(CharParam.PoseId), tostring(Position[1]), tostring(Position[2]), tostring(Position[3]), tostring(Rotation[1]), tostring(Rotation[2]), tostring(Rotation[3])))
  end
  for ItemId, ItemParam in pairs(ItemParamGroup) do
    local Position = ItemParam.Position or {}
    local Rotation = ItemParam.Rotation or {}
    DebugPrint(string.format("PersonInfoSaveCustomDisplay: itemId=%s slot=%s Pos=(%s,%s,%s) Rot=(%s,%s,%s)", tostring(ItemId), tostring(ItemParam.SlotIndex), tostring(Position[1]), tostring(Position[2]), tostring(Position[3]), tostring(Rotation[1]), tostring(Rotation[2]), tostring(Rotation[3])))
  end
  return self:SaveCustomDisplay(SaveData, Callback)
end

function M:GetDisplayCharInfos()
  local CharInfos = {}
  if self:IsOwener() then
    local Avatar = GWorld:GetAvatar()
    for index = 1, 3 do
      if -1 == self._DisplayPlan.CharDisplayPlans[index].CharId then
        return CharInfos
      end
      local Char = self._Avatar.Chars[self._DisplayPlan.CharDisplayPlans[index].CharId]
      local ExtraModSuitIndex = self._DisplayPlan.CharDisplayPlans[index].ModPlan
      local AppearanceIndex = self._DisplayPlan.CharDisplayPlans[index].AppearancePlan
      local CharInfo = AvatarUtils:GetCharBattleInfo(Avatar, Char, ExtraModSuitIndex).RoleInfo
      CharInfo.AppearanceSuit = Char:DumpAppearanceSuit(Avatar, AppearanceIndex)
      table.insert(CharInfos, CharInfo)
    end
  else
    CharInfos = self.OtherBattleDumpInfo.Char
  end
  return CharInfos
end

function M:GetDisplayWeaponInfos()
  local WeaponInfos = {}
  if self:IsOwener() then
    local Avatar = GWorld:GetAvatar()
    for index = 1, 3 do
      if -1 == self._DisplayPlan.WeaponDisplayPlans[index].WeaponId then
        return WeaponInfos
      end
      local Weapon = self._Avatar.Weapons[self._DisplayPlan.WeaponDisplayPlans[index].WeaponId]
      local ExtraModSuitIndex = self._DisplayPlan.WeaponDisplayPlans[index].ModPlan
      local AvatarInfo = AvatarUtils:GetWeaponBattleInfo(Avatar, Weapon, ExtraModSuitIndex)
      local WeaponInfo
      if Weapon:IsMelee() then
        WeaponInfo = AvatarInfo.MeleeWeapon
      else
        WeaponInfo = AvatarInfo.RangedWeapon
      end
      table.insert(WeaponInfos, WeaponInfo)
    end
  else
    WeaponInfos = self.OtherBattleDumpInfo.Weapon
  end
  return WeaponInfos
end

function M:GetAvatarForgeLevel()
  local WeaponForgeLevel = 0
  if self:IsOwener() then
    local Avatar = GWorld:GetAvatar()
    WeaponForgeLevel = Avatar.WeaponForgeLevel
  else
    WeaponForgeLevel = self.OtherBattleDumpInfo.WeaponForgeLevel
  end
  return WeaponForgeLevel
end

function M:ChangeToCharBattleDumpInfo(CharInfos)
  local Chars = {}
  for i, CharInfo in ipairs(CharInfos) do
    local Appearance = CharInfo.Appearance or {}
    local CurrentPlanIndex = Appearance.CurrentPlanIndex or 1
    local AppearanceSuit = {
      Colors = Appearance.SkinColors and Appearance.SkinColors[CurrentPlanIndex],
      SkinId = Appearance.SkinId,
      SkinLevel = Appearance.SkinSelectedLevel or Appearance.SkinLevel or 1,
      AccessorySuit = Appearance.Accessory or {},
      AccessoryCustomParams = Appearance.AccessoryCustomParams or {},
      HairId = Appearance.HairId,
      HairColors = Appearance.HairColors,
      IsShowPartMesh = Appearance.IsShowPartMesh,
      IsCornerVisible = Appearance.IsCornerVisible,
      CharId = CharInfo.CharId
    }
    local SkillInfos = {}
    for _, Skill in ipairs(CharInfo.Skills) do
      if 1 ~= Skill.LockState then
        local bOnlyPhantom = false
        local SkillData = DataMgr.Skill[Skill.SkillId][Skill.Level][CharInfo.GradeLevel]
        if SkillData then
          bOnlyPhantom = SkillData.OnlyPhantom
        end
        if bOnlyPhantom then
        else
          local SkillInfo = {}
          SkillInfo.Level = Skill.Level
          SkillInfo.ExtraLevel = Skill.ExtraLevel
          if 0 ~= CharInfo.GradeLevel then
            SkillInfo.Grade = CharInfo.GradeLevel
          end
          table.insert(SkillInfos, {
            SkillId = Skill.SkillId,
            SkillInfo = SkillInfo
          })
        end
      end
    end
    local SlotData = {}
    local ModData = {}
    for Index, ModSuit in ipairs(CharInfo.ModSuit) do
      table.insert(SlotData, {
        ModEid = ModSuit.Mod and ModSuit.Mod.ModId or nil,
        SlotId = Index,
        Polarity = ModSuit.Polarity
      })
      if ModSuit.Mod then
        table.insert(ModData, {
          Uuid = ModSuit.Mod.ModId,
          ModId = ModSuit.Mod.ModId,
          Level = ModSuit.Mod.Level,
          CurrentModCardLevel = ModSuit.Mod.CurrentModCardLevel
        })
      end
    end
    local Char = {
      AppearanceSuit = AppearanceSuit,
      RoleId = CharInfo.CharId,
      Level = CharInfo.Level,
      GradeLevel = CharInfo.GradeLevel,
      EnhanceLevel = CharInfo.EnhanceLevel,
      SkillInfos = SkillInfos,
      SlotData = SlotData,
      ModData = ModData,
      SkillTreeInfos = CharInfo.SkillTree,
      ModSuitIndex = 1
    }
    table.insert(Chars, Char)
  end
  return Chars
end

function M:ChangeToWeaponBattleDumpInfo(WeaponInfos)
  local Weapons = {}
  for i, WeaponInfo in ipairs(WeaponInfos) do
    local AppearanceInfo = {
      SkinId = WeaponInfo.Appearance.SkinId,
      AccessoryId = WeaponInfo.Appearance.Accessory[1],
      Colors = {
        Colors = WeaponInfo.Appearance.SkinColors[WeaponInfo.Appearance.CurrentPlanIndex],
        SpecialColor = WeaponInfo.Appearance.SpecialColor[WeaponInfo.Appearance.CurrentPlanIndex]
      }
    }
    local SlotData = {}
    local ModData = {}
    for Index, ModSuit in ipairs(WeaponInfo.ModSuit) do
      table.insert(SlotData, {
        ModEid = ModSuit.Mod and ModSuit.Mod.ModId or nil,
        SlotId = Index,
        Polarity = ModSuit.Polarity
      })
      if ModSuit.Mod then
        table.insert(ModData, {
          Uuid = ModSuit.Mod.ModId,
          ModId = ModSuit.Mod.ModId,
          Level = ModSuit.Mod.Level,
          CurrentModCardLevel = ModSuit.Mod.CurrentModCardLevel
        })
      end
    end
    local Weapon = {
      AppearanceInfo = AppearanceInfo,
      WeaponId = WeaponInfo.WeaponId,
      Level = WeaponInfo.Level,
      GradeLevel = WeaponInfo.GradeLevel,
      HyperCardLevel = WeaponInfo.HyperCardLevel,
      EnhanceLevel = WeaponInfo.EnhanceLevel,
      SlotData = SlotData,
      ModData = ModData,
      ModSuitIndex = 1,
      HyperTalent = WeaponInfo.HyperTalent
    }
    table.insert(Weapons, Weapon)
  end
  return Weapons
end

function M:LocalUpdateCharDisplay(index, CharId, AppearancePlan, ModPlan)
  self._DisplayPlan.CharDisplayPlans[index] = {
    CharId = CharId or -1,
    AppearancePlan = AppearancePlan or 1,
    ModPlan = ModPlan or 1
  }
end

function M:LocalUpdateWeaponDisplay(index, WeaponId, ModId)
  self._DisplayPlan.WeaponDisplayPlans[index] = {
    WeaponId = WeaponId or -1,
    ModPlan = ModId or 1
  }
end

function M:ReallyUpdate()
  DebugPrint("yklua66 SuccessCallback")
end

function M:SortCharDisplay()
  local j = 1
  for i = 1, #self._DisplayPlan.CharDisplayPlans do
    local temp = self._DisplayPlan.CharDisplayPlans[i]
    if nil ~= temp and -1 ~= temp.CharId then
      if i ~= j then
        self._DisplayPlan.CharDisplayPlans[j] = self._DisplayPlan.CharDisplayPlans[i]
        self._DisplayPlan.CharDisplayPlans[i] = {CharId = -1}
      end
      j = j + 1
    end
  end
  for k = j, #self._DisplayPlan.CharDisplayPlans do
    self._DisplayPlan.CharDisplayPlans[k] = {CharId = -1}
  end
end

function M:SortWeaponDisplay()
  local j = 1
  for i = 1, #self._DisplayPlan.WeaponDisplayPlans do
    local temp = self._DisplayPlan.WeaponDisplayPlans[i]
    if nil ~= temp and -1 ~= temp.WeaponId then
      if i ~= j then
        self._DisplayPlan.WeaponDisplayPlans[j] = self._DisplayPlan.WeaponDisplayPlans[i]
        self._DisplayPlan.WeaponDisplayPlans[i] = {WeaponId = -1}
      end
      j = j + 1
    end
  end
  for k = j, #self._DisplayPlan.WeaponDisplayPlans do
    self._DisplayPlan.WeaponDisplayPlans[k] = {WeaponId = -1}
  end
end

function M:GetAppearanceAndModPlan(bisweapon, index)
  local str, plan = "Char", self._DisplayPlan.CharDisplayPlans[index]
  if true == bisweapon then
    str = "Weapon"
    plan = self._DisplayPlan.WeaponDisplayPlans[index]
  end
  if nil ~= plan then
    if bisweapon then
      return 1, plan.ModPlan
    else
      return plan.AppearancePlan, plan.ModPlan
    end
  else
    return 1, 1
  end
end

function M:GetFakeAvatar()
  if self._fakeAvatar == nil then
    local CharInfos = {}
    local AddedCharIds = {}
    for i = 1, 3 do
      local DumpChar = self.OtherBattleDumpInfo.Char[i]
      if DumpChar then
        AddedCharIds[DumpChar.RoleId] = true
        CharInfos[#CharInfos + 1] = DumpChar
      end
    end
    local CustomDisplay = self.OtherPersonInfo and self.OtherPersonInfo.CustomDisplay or nil
    local CharParamGroup = CustomDisplay and CustomDisplay.CharParamGroup or nil
    local ExtraWeaponIds = {}
    if CharParamGroup then
      for _, CharParam in ipairs(CharParamGroup) do
        local CharId = CharParam and CharParam.CharId
        if CharId and not AddedCharIds[CharId] then
          AddedCharIds[CharId] = true
          CharInfos[#CharInfos + 1] = {
            RoleId = CharId,
            Level = 1,
            ModSuitIndex = 1
          }
        end
        local WeaponId = CharParam and tonumber(CharParam.WeaponId)
        if WeaponId and WeaponId > 0 then
          ExtraWeaponIds[WeaponId] = true
        end
      end
    end
    local WeaponInfos = {}
    local AddedWeaponIds = {}
    for i = 1, 3 do
      local DumpWeapon = self.OtherBattleDumpInfo.Weapon[i]
      if DumpWeapon then
        WeaponInfos[#WeaponInfos + 1] = DumpWeapon
        AddedWeaponIds[tonumber(DumpWeapon.WeaponId)] = true
      end
    end
    for WeaponId in pairs(ExtraWeaponIds) do
      if not AddedWeaponIds[WeaponId] then
        WeaponInfos[#WeaponInfos + 1] = {
          WeaponId = WeaponId,
          Level = 1,
          ModSuitIndex = 1,
          AppearanceInfo = {
            Colors = {},
            AccessoryId = -1
          }
        }
      end
    end
    ArmoryUtils:CreateDummyAvatar({
      CharInfos = CharInfos,
      WeaponInfos = WeaponInfos,
      WeaponForgeLevel = self.OtherBattleDumpInfo.WeaponForgeLevel
    })
    ArmoryUtils:SwitchPreviewTargetState(ArmoryUtils.PreviewTargetStates.Custom)
    local Avatar = ArmoryUtils:GetAvatar()
    self._fakeAvatar = Avatar
    return Avatar
  else
    return self._fakeAvatar
  end
end

function M:DeleteFakeAvatar()
  if self._fakeAvatar ~= nil then
    ArmoryUtils:DestroyDummyAvatar()
    self._fakeAvatar = nil
  end
end

function M:GetDataPageVisibility()
  if self:IsOwener() then
    ScreenPrint("不应该获取自己界面的可见性")
  else
    return self.OtherPersonInfo.Visible
  end
end

function M:ClearModel()
  self._ModelInfo = {}
  self._PersonID = nil
  self._DisplayPlan = {}
  self.OtherPersonInfo = nil
  self.OtherBattleDumpInfo = nil
  self.OtherInfoReadyTime = nil
  self:CancelWaitOtherRaidRankRecord()
  self._CustomDisplayExtend = {
    PetParamGroup = {},
    Sticker = nil,
    Filter = nil
  }
end

function M:GetGuildWarHistoryBaseInfo()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return {}
  end
  if self:IsOwener() then
    return {
      Uid = Avatar.Uid,
      Nickname = Avatar.Nickname,
      Level = Avatar.Level,
      HeadIconId = Avatar.HeadIconId,
      HeadFrameId = Avatar.HeadFrameId,
      TitleBefore = Avatar.TitleBefore,
      TitleAfter = Avatar.TitleAfter,
      TitleFrame = Avatar.TitleFrame
    }
  end
  local Other = self.OtherPersonInfo or {}
  return {
    Uid = Other.Uuid,
    Nickname = Other.Nickname,
    Level = Other.Level,
    HeadIconId = Other.HeadIconId,
    HeadFrameId = Other.HeadFrameId,
    TitleBefore = Other.TitleBefore,
    TitleAfter = Other.TitleAfter,
    TitleFrame = Other.TitleFrame
  }
end

function M:BuildGuildWarHistoryTopN(BaseInfo, RankRecord)
  local List = {}
  if type(RankRecord) ~= "table" then
    RankRecord = {}
  end
  for SeasonId, Record in pairs(RankRecord) do
    if type(Record) == "table" then
      local RankInfo = {}
      RankInfo.Uid = BaseInfo.Uid
      RankInfo.Nickname = BaseInfo.Nickname
      RankInfo.Level = BaseInfo.Level
      RankInfo.HeadFrameId = BaseInfo.HeadFrameId
      RankInfo.HeadIconId = BaseInfo.HeadIconId
      RankInfo.TitleBefore = BaseInfo.TitleBefore
      RankInfo.TitleAfter = BaseInfo.TitleAfter
      RankInfo.TitleFrame = BaseInfo.TitleFrame
      RankInfo.Score = Record.Score
      RankInfo.Floor = Record.Floor
      RankInfo.PassTime = Record.PassTime
      RankInfo.Rank = Record.Rank
      RankInfo.DisplayRank = Record.Rank
      RankInfo.MaxSquad = Record.Squad
      RankInfo.SeasonId = Record.SeasonId or SeasonId
      RankInfo.UpdateTime = Record.UpdateTime
      RankInfo.PreRaidGroupId = Record.PreRaidGroupId
      table.insert(List, RankInfo)
    end
  end
  table.sort(List, function(a, b)
    local A = a.SeasonId or 0
    local B = b.SeasonId or 0
    if A == B then
      return (a.UpdateTime or 0) > (b.UpdateTime or 0)
    end
    return A > B
  end)
  return List
end

function M:FillGuildBaseInfo(TargetInfo, SourceInfo)
  if type(TargetInfo) ~= "table" or type(SourceInfo) ~= "table" then
    return
  end
  TargetInfo.GuildId = tonumber(SourceInfo.GuildId or 0) or 0
  TargetInfo.GuildSimpleInfo = SourceInfo.GuildSimpleInfo
  TargetInfo.GuildName = SourceInfo.GuildName
  TargetInfo.GuildLogoInfo = SourceInfo.GuildLogoInfo
  TargetInfo.GuildLogo = SourceInfo.GuildLogo
end

function M:FillOwnerGuildBaseInfo(TargetInfo, Avatar)
  if type(TargetInfo) ~= "table" or type(Avatar) ~= "table" then
    return
  end
  TargetInfo.GuildId = tonumber(Avatar.GuildId or 0) or 0
  if TargetInfo.GuildId <= 0 then
    return
  end
  local CurrGuild = GuildController:GetModel():GetCurrGuild()
  if type(CurrGuild) ~= "table" then
    return
  end
  TargetInfo.GuildSimpleInfo = CurrGuild
  TargetInfo.GuildName = CurrGuild.Name
  TargetInfo.GuildLogoInfo = CurrGuild.LogoInfo
  TargetInfo.GuildLogo = CurrGuild.LogoInfo
end

local function GetGuildDisplayData(SourceInfo)
  if type(SourceInfo) ~= "table" then
    return 0, "", nil, nil
  end
  local GuildSimpleInfo = "table" == type(SourceInfo.GuildSimpleInfo) and SourceInfo.GuildSimpleInfo or nil
  local GuildId = tonumber(GuildSimpleInfo and (GuildSimpleInfo.GuildId or GuildSimpleInfo.GuildID or GuildSimpleInfo.Id) or SourceInfo.GuildId or SourceInfo.GuildID or 0) or 0
  local GuildName = GuildSimpleInfo and (GuildSimpleInfo.Name or GuildSimpleInfo.GuildName) or SourceInfo.GuildName or ""
  local GuildLogo = GuildSimpleInfo and (GuildSimpleInfo.LogoInfo or GuildSimpleInfo.Logo or GuildSimpleInfo.GuildLogoInfo or GuildSimpleInfo.GuildLogo) or SourceInfo.GuildLogoInfo or SourceInfo.GuildLogo
  return GuildId, GuildName, GuildLogo, GuildSimpleInfo
end

function M:GetOtherPersonGuildId()
  if self:IsOwener() or type(self.OtherPersonInfo) ~= "table" then
    return 0
  end
  local GuildId = select(1, GetGuildDisplayData(self.OtherPersonInfo))
  return GuildId
end

function M:HasOtherPersonGuildDisplayInfo()
  if self:IsOwener() or type(self.OtherPersonInfo) ~= "table" then
    return false
  end
  local GuildId, GuildName, GuildLogo = GetGuildDisplayData(self.OtherPersonInfo)
  if GuildId <= 0 then
    return true
  end
  if "" == GuildName then
    return false
  end
  return GuildLogoInfo.Parse(GuildLogo) ~= nil
end

function M:ShouldRequestOtherGuildSimpleInfo()
  if self:IsOwener() then
    return false
  end
  local GuildId = self:GetOtherPersonGuildId()
  if GuildId <= 0 then
    return false
  end
  return not self:HasOtherPersonGuildDisplayInfo()
end

function M:ApplyOtherGuildSimpleInfo(GuildSimpleInfo)
  if self:IsOwener() or type(self.OtherPersonInfo) ~= "table" or type(GuildSimpleInfo) ~= "table" then
    return false
  end
  local CurrentGuildId = self:GetOtherPersonGuildId()
  local NewGuildId = tonumber(GuildSimpleInfo.GuildId or 0) or 0
  if CurrentGuildId <= 0 or NewGuildId <= 0 or CurrentGuildId ~= NewGuildId then
    return false
  end
  self.OtherPersonInfo.GuildId = NewGuildId
  self.OtherPersonInfo.GuildSimpleInfo = GuildSimpleInfo
  self.OtherPersonInfo.GuildName = GuildSimpleInfo.Name or self.OtherPersonInfo.GuildName
  self.OtherPersonInfo.GuildLogoInfo = GuildSimpleInfo.LogoInfo or self.OtherPersonInfo.GuildLogoInfo
  self.OtherPersonInfo.GuildLogo = GuildSimpleInfo.LogoInfo or GuildSimpleInfo.Logo or self.OtherPersonInfo.GuildLogo
  return true
end

return M
