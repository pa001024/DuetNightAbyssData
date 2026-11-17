local SharedDNASeasonUtils = require("Utils.DNASeasonUtils")
local DNASeasonUtils = {}
DNASeasonUtils.DNASeasonTalentAttrTagPrefix = "DNASeasonTalent"

function DNASeasonUtils.MakeDNASeasonTalentAttrTag(TalentId, Index)
  return string.format("%s_%d_%d", DNASeasonUtils.DNASeasonTalentAttrTagPrefix, TalentId, Index)
end

function DNASeasonUtils.IsDNASeasonCombat(Character)
  local GameInstance = GWorld.GameInstance or Character and UE4.UGameplayStatics.GetGameInstance(Character)
  if not GameInstance then
    return false
  end
  return SharedDNASeasonUtils.IsDNASeasonDungeon(GameInstance:GetCurrentDungeonId())
end

local function GetDebugDNASeasonTalentLevels(Levels)
  local Overrides = Const.EditorDNASeasonTalentLevels or {}
  local bUnlockAll = Const.bEditorUnlockAllDNASeasonTalent == true
  if not bUnlockAll and next(Overrides) == nil or UE4.URuntimeCommonFunctionLibrary.IsDistribution() then
    return nil
  end
  local Result = {}
  if bUnlockAll then
    for TalentId, Info in pairs(DataMgr.TalentList) do
      Result[TalentId] = Info.TalentLevelMax or 1
    end
    return Result
  end
  for TalentId, Level in pairs(Levels or {}) do
    Result[TalentId] = Level
  end
  for TalentId, Level in pairs(Overrides) do
    Result[TalentId] = Level
  end
  return Result
end

local function RemoveAppliedDNASeasonTalentAttrs(Character, AttrNames)
  local Applied = Character.DNASeasonTalentApplied
  if not Applied then
    return
  end
  for Tag, Record in pairs(Applied) do
    for AttrName, Zones in pairs(Record.RateValues) do
      for RateIndex in pairs(Zones) do
        Character:SetRateAttr(AttrName, Tag, RateIndex, 0)
      end
      AttrNames[AttrName] = true
    end
    for AttrName in pairs(Record.AddValues) do
      Character:SetAddAttr(AttrName, Tag, 0)
      AttrNames[AttrName] = true
    end
  end
  Character.DNASeasonTalentApplied = nil
end

function DNASeasonUtils.ApplyDNASeasonTalentAttrs(Character, ReplaceAttrs)
  local Talent = ReplaceAttrs and ReplaceAttrs.DNASeasonTalent
  local DebugLevels = GetDebugDNASeasonTalentLevels(Talent and Talent.Levels)
  if not ((Talent or DebugLevels) and Character.IsPlayer) or not Character:IsPlayer() then
    return
  end
  local AttrNames = {}
  RemoveAppliedDNASeasonTalentAttrs(Character, AttrNames)
  if DebugLevels then
    Talent = SharedDNASeasonUtils.CalcDNASeasonTalentAttrs(DebugLevels)
  elseif not DNASeasonUtils.IsDNASeasonCombat(Character) then
    Talent = nil
  end
  if Talent then
    local Applied = {}
    for _, Effect in ipairs(Talent.Effects or {}) do
      local Tag = DNASeasonUtils.MakeDNASeasonTalentAttrTag(Effect.TalentId, Effect.Index)
      local Record = {
        RateValues = {},
        AddValues = {}
      }
      for AttrName, Zones in pairs(Effect.RateValues) do
        Record.RateValues[AttrName] = {}
        for RateIndex, Value in pairs(Zones) do
          Character:SetRateAttr(AttrName, Tag, RateIndex, Value)
          Record.RateValues[AttrName][RateIndex] = true
        end
        AttrNames[AttrName] = true
      end
      for AttrName, Value in pairs(Effect.AddValues) do
        Character:SetAddAttr(AttrName, Tag, Value)
        Record.AddValues[AttrName] = true
        AttrNames[AttrName] = true
      end
      Applied[Tag] = Record
    end
    Character.DNASeasonTalentApplied = Applied
  end
  for AttrName in pairs(AttrNames) do
    Character:UpdateDamageRateAttr(AttrName)
    Character:SetAllWeaponModifier(AttrName)
  end
end

function DNASeasonUtils.PushDNASeasonTalentWeaponModifiers(Character)
  local Applied = Character.DNASeasonTalentApplied
  if not Applied then
    return
  end
  local AttrNames = {}
  for _, Record in pairs(Applied) do
    for AttrName in pairs(Record.RateValues) do
      AttrNames[AttrName] = true
    end
    for AttrName in pairs(Record.AddValues) do
      AttrNames[AttrName] = true
    end
  end
  for AttrName in pairs(AttrNames) do
    Character:SetAllWeaponModifier(AttrName)
  end
end

return DNASeasonUtils
