local M = {}
local DEBUG = false
local TAG = "S1_C03_SpConsumeAmmoDrop"

local function Log(...)
  if not DEBUG then
    return
  end
  print(_G.LogTag, "[" .. TAG .. "]", ...)
end

local DEFAULT_SP_COST_PER_DROP = 50
local DEFAULT_DROP_ID = 1003
local DEFAULT_DROP_OFFSET_X = 400
local SKILL_SP_REASON_NAMES = {
  "Skill1",
  "Skill2",
  "OtherSkill",
  "FromSkillEffect",
  "FromDotBuff"
}
local SKILL_SP_REASONS

local function GetSkillSpReasons()
  if SKILL_SP_REASONS then
    return SKILL_SP_REASONS
  end
  local Enum = not EChangedSpReason and UE4 and UE4.EChangedSpReason
  if not Enum then
    return nil
  end
  local Set = {}
  for _, Name in ipairs(SKILL_SP_REASON_NAMES) do
    local Value = Enum[Name]
    if nil ~= Value and -1 ~= Value then
      Set[Value] = true
    else
      Log("[警告] EChangedSpReason 里取不到 %s（拿到 %s），该来源不计入", Name, tostring(Value))
    end
  end
  SKILL_SP_REASONS = Set
  return Set
end

local function GetVar(self, Name, Default)
  local Val = self[Name]
  if nil == Val then
    return Default
  end
  return Val
end

local function GetIntVar(self, Name, Default)
  local Val = GetVar(self, Name, Default)
  if type(Val) ~= "number" then
    return Default
  end
  return math.floor(Val + 0.5)
end

local function SpawnDrop(Character, DropId, Count, OffsetX)
  if not Character or DropId <= 0 or Count <= 0 then
    return
  end
  local GameMode = UE4.UGameplayStatics.GetGameMode(Character)
  if not GameMode then
    return
  end
  local RewardBox = require("BluePrints.Client.CustomTypes.SimpleRewardBox")
  local Rotation = Character:K2_GetActorRotation()
  local BaseLocation = Character:K2_GetActorLocation()
  local Forward = Character:GetActorForwardVector()
  Forward.Z = 0
  Forward = UE4.UKismetMathLibrary.Normal(Forward)
  local OffsetLocation = BaseLocation + Forward * OffsetX
  local Transform = UE4.UKismetMathLibrary.MakeTransform(OffsetLocation, Rotation, UE4.FVector(1, 1, 1))
  local DropCountTable = {}
  DropCountTable[tostring(RewardBox:GetTag("Normal"))] = Count
  local Drops = {}
  Drops[DropId] = DropCountTable
  GameMode:HandleRewardDrop(Drops, CommonConst.RewardReason.PickUp, Transform, {}, nil)
end

function M:BeginPlay()
  self.SpAccum = 0
end

function M:SpChanged(Character, Before, After, Reason)
  if not Character then
    return
  end
  local SkillSpReasons = GetSkillSpReasons()
  if not SkillSpReasons then
    return
  end
  if not SkillSpReasons[Reason] then
    return
  end
  local Delta = Before - After
  if Delta <= 0 then
    return
  end
  if not IsAuthority(Character) then
    return
  end
  local Threshold = GetIntVar(self, "SpCostPerDrop", DEFAULT_SP_COST_PER_DROP)
  if Threshold <= 0 then
    return
  end
  local DropId = GetIntVar(self, "DropId", DEFAULT_DROP_ID)
  local OffsetX = GetIntVar(self, "DropOffsetX", DEFAULT_DROP_OFFSET_X)
  self.SpAccum = (self.SpAccum or 0) + Delta
  local DropCount = 0
  while Threshold <= self.SpAccum do
    self.SpAccum = self.SpAccum - Threshold
    DropCount = DropCount + 1
  end
  if DropCount > 0 then
    SpawnDrop(Character, DropId, DropCount, OffsetX)
  end
end

return M
