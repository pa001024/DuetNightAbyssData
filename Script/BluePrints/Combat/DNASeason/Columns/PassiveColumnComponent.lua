local Library = require("BluePrints.Combat.DNASeason.DNASeasonAffixLibrary")
local State = Library.State
local IsEditor = Library.IsEditor
local ColumnName = "PassiveEffectID"
local PassiveColumnComponent = {}

local function IsConfigured(Row)
  return Row.PassiveEffectID ~= nil
end

local function Describe(Row)
  return "被动 " .. tostring(Row.PassiveEffectID)
end

local function DescribeHolder(Passive)
  local Ok, Text = pcall(function()
    local AffixUid = Passive.OwnerDNASeasonAffixUid
    if AffixUid and 0 ~= AffixUid then
      return "词缀 #" .. tostring(AffixUid)
    end
    local Skill = Passive.OwnerSkill
    if Skill then
      return "技能 " .. tostring(Skill.SkillId)
    end
    local Buff = Passive.OwnerBuff
    if Buff then
      return "Buff " .. tostring(Buff.BuffId)
    end
    if Passive.OwnerWeapon then
      return "武器"
    end
    if Passive.OwnerRole and 0 ~= Passive.OwnerRole then
      return "角色被动"
    end
    if Passive.OwnerPet and 0 ~= Passive.OwnerPet then
      return "宠物"
    end
    return nil
  end)
  return Ok and Text or "来源不明"
end

local function EditorReportApplied(Comp, Ctx, Outcome, Holder)
  if not IsEditor() then
    return
  end
  local StateCode, Detail
  if "NoRow" == Outcome then
    StateCode, Detail = State.MissingRef, "被动表里没有 " .. tostring(Ctx.Row.PassiveEffectID)
  elseif "Created" == Outcome then
    StateCode, Detail = State.Applied, "已挂上"
  elseif "Existing" == Outcome then
    StateCode, Detail = State.Applied, "角色身上已有这个被动（" .. DescribeHolder(Holder) .. "），本条词缀不重复挂、只记账；那一份走了会由本条接手"
  else
    StateCode, Detail = State.MissingRef, "被动没有创建出来（蓝图路径找不到、没配 BPPath / LuaPath，或不在服务器上），详见 Output Log"
  end
  Comp:EditorReportColumn(Ctx.Uid, ColumnName, Describe(Ctx.Row), StateCode, Detail, "")
end

local function AppliedMap(Comp)
  if not Comp.PassiveApplied then
    Comp.PassiveApplied = {}
  end
  return Comp.PassiveApplied
end

local function Apply(Comp, Ctx)
  local PassiveId = Ctx.Row.PassiveEffectID
  if not DataMgr.PassiveEffect[PassiveId] then
    EditorReportApplied(Comp, Ctx, "NoRow")
    return
  end
  local Character = Ctx.Character
  local Created = Character:AddPassiveEffectByDNASeasonAffix(PassiveId, Ctx.Uid)
  if Created then
    AppliedMap(Comp)[Ctx.Uid] = PassiveId
    EditorReportApplied(Comp, Ctx, "Created")
    return
  end
  local Existing = Character:GetPassiveEffectById(PassiveId)
  if Existing then
    AppliedMap(Comp)[Ctx.Uid] = PassiveId
    EditorReportApplied(Comp, Ctx, "Existing", Existing)
    return
  end
  EditorReportApplied(Comp, Ctx, "NotCreated")
end

local function Remove(Comp, Uid)
  local Map = AppliedMap(Comp)
  if not Map[Uid] then
    return
  end
  Map[Uid] = nil
  Comp.OwnerCharacter:RemovePassiveEffectByDNASeasonAffix(Uid)
end

local function Recover(Comp)
  local Map = Comp.PassiveApplied
  if not Map or not next(Map) then
    return
  end
  local Character = Comp.OwnerCharacter
  if not IsValid(Character) then
    return
  end
  local Uids = {}
  for Uid in pairs(Map) do
    Uids[#Uids + 1] = Uid
  end
  table.sort(Uids)
  for _, Uid in ipairs(Uids) do
    local PassiveId = Map[Uid]
    if PassiveId and DataMgr.PassiveEffect[PassiveId] then
      Character:RemovePassiveEffectByDNASeasonAffix(Uid)
      Character:AddPassiveEffectByDNASeasonAffix(PassiveId, Uid)
    end
  end
end

function PassiveColumnComponent:OnApplyAffix(Ctx)
  if IsConfigured(Ctx.Row) then
    Library.Guard(self, Ctx.Uid, ColumnName, Apply, self, Ctx)
  end
end

function PassiveColumnComponent:OnRemoveAffix(Uid)
  Library.Guard(self, nil, ColumnName, Remove, self, Uid)
end

function PassiveColumnComponent:OnCharacterRecover()
  Library.Guard(self, nil, ColumnName, Recover, self)
end

function PassiveColumnComponent:EditorCollectRowInfo(Row, Info)
  if IsEditor() and IsConfigured(Row) then
    Info.Parts[#Info.Parts + 1] = Describe(Row)
  end
end

return PassiveColumnComponent
