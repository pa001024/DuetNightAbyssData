local DNASeasonDropBonus = {}
local RandomRequireResult, Random = pcall(require, "src.utils.RandomNew")
local DropBonusTypes = {
  ResourceId = true,
  Equip = true,
  EquipRarity = true,
  EquipType = true
}

function DNASeasonDropBonus:ParseDropBonusParam(DropBonusParam)
  if nil == DropBonusParam then
    return {}
  end
  if type(DropBonusParam) ~= "table" then
    return
  end
  local ParamIds = {}
  local ParamCount = 0
  for Index, Value in pairs(DropBonusParam) do
    local TargetId = math.tointeger(tonumber(Value))
    if not (type(Index) == "number" and math.tointeger(Index) == Index and not (Index < 1) and not (Index > #DropBonusParam) and TargetId) or TargetId <= 0 then
      return
    end
    ParamIds[TargetId] = true
    ParamCount = ParamCount + 1
  end
  if ParamCount ~= #DropBonusParam then
    return
  end
  return ParamIds
end

function DNASeasonDropBonus:RebuildDropBonusEffect()
  self.DNASeasonDropBonusEffectForSpecialParamId = {}
  self.DNASeasonDropBonusEffectForSubBonusType = {}
  local Data = DataMgr or {}
  local DropBonusConfig = Data.DNASeasonDropBonus or {}
  for Id, Rate in pairs(self.DropBonusMap) do
    local BonusRate = math.tointeger(tonumber(Rate))
    local Config = DropBonusConfig[Id]
    local SubType = Config and Config.DropBonusType
    if BonusRate and DropBonusTypes[SubType] then
      local ParamIds = self:ParseDropBonusParam(Config.DropBonusParam)
      if ParamIds then
        if next(ParamIds) then
          local Effects = self.DNASeasonDropBonusEffectForSpecialParamId[SubType]
          if not Effects then
            Effects = {}
            self.DNASeasonDropBonusEffectForSpecialParamId[SubType] = Effects
          end
          for TargetId in pairs(ParamIds) do
            Effects[TargetId] = (Effects[TargetId] or 0) + BonusRate
          end
        else
          self.DNASeasonDropBonusEffectForSubBonusType[SubType] = (self.DNASeasonDropBonusEffectForSubBonusType[SubType] or 0) + BonusRate
        end
      end
    end
  end
end

function DNASeasonDropBonus:MergeDropBonusMap(DropBonusMap, IsDelete)
  if type(DropBonusMap) ~= "table" then
    return false
  end
  local Changed = false
  for Id, Rate in pairs(DropBonusMap) do
    local BonusRate = math.tointeger(tonumber(Rate))
    if BonusRate then
      local CurrentRate = self.DropBonusMap[Id] or 0
      local NewRate = CurrentRate
      if IsDelete then
        if 0 ~= CurrentRate then
          NewRate = CurrentRate - BonusRate
          if NewRate <= 0 then
            NewRate = nil
          end
        end
      else
        NewRate = CurrentRate + BonusRate
        if 0 == NewRate then
          NewRate = nil
        end
      end
      if NewRate ~= self.DropBonusMap[Id] then
        self.DropBonusMap[Id] = NewRate
        Changed = true
      end
    end
  end
  return Changed
end

function DNASeasonDropBonus:New(DropBonusMap)
  local _self = {}
  _self.DropBonusMap = {}
  _self.DNASeasonDropBonusEffectForSpecialParamId = {}
  _self.DNASeasonDropBonusEffectForSubBonusType = {}
  setmetatable(_self, {__index = DNASeasonDropBonus})
  _self:MergeDropBonusMap(DropBonusMap, false)
  _self:RebuildDropBonusEffect()
  return _self
end

function DNASeasonDropBonus:AddDropBonus(DropBonusMap)
  if self:MergeDropBonusMap(DropBonusMap, false) then
    self:RebuildDropBonusEffect()
  end
  if ServerPrint and CommonUtils and CommonUtils.TableToString3 then
    ServerPrint("DNASeasonDropBonus:AddDropBonus", CommonUtils.TableToString3(DropBonusMap or {}))
  end
end

function DNASeasonDropBonus:DelDropBonus(DropBonusMap)
  if self:MergeDropBonusMap(DropBonusMap, true) then
    self:RebuildDropBonusEffect()
  end
  if ServerPrint and CommonUtils and CommonUtils.TableToString3 then
    ServerPrint("DNASeasonDropBonus:DelDropBonus", CommonUtils.TableToString3(DropBonusMap or {}))
  end
end

function DNASeasonDropBonus:GetAddRate(SubType, Id)
  local SpecialEffects = self.DNASeasonDropBonusEffectForSpecialParamId[SubType]
  local SpecialRate = SpecialEffects and SpecialEffects[Id] or 0
  local SubTypeRate = self.DNASeasonDropBonusEffectForSubBonusType[SubType] or 0
  return SpecialRate + SubTypeRate
end

function DNASeasonDropBonus:GetAddValue(SubType, Id, Value)
  local Rate = self:GetAddRate(SubType, Id)
  return math.floor(Value * (10000 + Rate) / 10000)
end

function DNASeasonDropBonus:GetRewardDNASeasonDropBonusExtraCount(Count, Rate)
  if Count <= 0 or Rate <= 0 then
    return 0
  end
  local AddCount = Count * Rate
  local Divisible = AddCount // 10000
  local Remainder = AddCount % 10000
  if Remainder > 0 then
    local Roll
    if RandomRequireResult then
      Roll = Random.randInt(0, 9999)
    else
      Roll = math.random(0, 9999)
    end
    if Remainder > Roll then
      Divisible = Divisible + 1
    end
  end
  return Divisible
end

function DNASeasonDropBonus:DNASeasonDropBonusEffectOnce(SimpleRewardBox)
  if next(self.DropBonusMap) == nil then
    return
  end
  if SimpleRewardBox.DropBonusEffectOnce then
    return
  end
  SimpleRewardBox.DropBonusEffectOnce = true
  local ExtraTag = SimpleRewardBox:GetTag("Extra")
  for ResourceId, Counts in pairs(rawget(SimpleRewardBox, "Resources") or {}) do
    local Rate = self:GetAddRate("ResourceId", ResourceId)
    local ExtraCount = self:GetRewardDNASeasonDropBonusExtraCount(SimpleRewardBox:GetCount(Counts), Rate)
    if ExtraCount > 0 then
      SimpleRewardBox:AddResource(ResourceId, ExtraCount, ExtraTag)
    end
  end
  for EquipGenerateGroupId, Counts in pairs(rawget(SimpleRewardBox, "DNASeasonEquipGenerates") or {}) do
    local Rate = self:GetAddRate("Equip", EquipGenerateGroupId)
    local ExtraCount = self:GetRewardDNASeasonDropBonusExtraCount(SimpleRewardBox:GetCount(Counts), Rate)
    if ExtraCount > 0 then
      SimpleRewardBox:AddDNASeasonEquipGenerate(EquipGenerateGroupId, ExtraCount, ExtraTag)
    end
  end
  if next(rawget(SimpleRewardBox, "DropInstances") or {}) then
    return
  end
  for DropId, Counts in pairs(rawget(SimpleRewardBox, "Drops") or {}) do
    local DropInfo = DataMgr.Drop[DropId]
    if DropInfo and DropInfo.UseParam and DropInfo.UseEffectType == CommonConst.DropUseEffectType.GetRandomEquip then
      local Rate = self:GetAddRate("Equip", DropInfo.UseParam)
      local ExtraCount = self:GetRewardDNASeasonDropBonusExtraCount(SimpleRewardBox:GetCount(Counts), Rate)
      if ExtraCount > 0 then
        SimpleRewardBox:AddDrop(DropId, ExtraCount, ExtraTag)
      end
    end
  end
end

return DNASeasonDropBonus
