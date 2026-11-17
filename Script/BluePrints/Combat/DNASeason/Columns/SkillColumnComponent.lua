local Library = require("BluePrints.Combat.DNASeason.DNASeasonAffixLibrary")
local State = Library.State
local IsEditor = Library.IsEditor
local ColumnName = "ActivateSkills"
local SkillColumnComponent = {}

local function IsConfigured(Row)
  return type(Row.ActivateSkills) == "table" and next(Row.ActivateSkills) ~= nil
end

local function Describe(Row)
  return "替换技能"
end

local function WhyUnresolved(Token, bTarget)
  if nil == Token or Token:match("^%s*$") then
    return "没填"
  end
  if Token:match("^%s*%d+%s*$") then
    if bTarget then
      return string.format("技能表里没有技能 %s", Token)
    end
    return string.format("角色没有技能 %s", Token)
  end
  return string.format("角色没有「%s」这个类型的技能（类型名拼错了，或这个角色没有这类技能）", Token)
end

local function WhyFailed(Code, From, To)
  if "FromMissing" == Code then
    return string.format("角色身上没有原技能 %d", From)
  elseif "SameSkill" == Code then
    return "原技能和替换成的技能是同一个"
  elseif "ToDataMissing" == Code then
    return string.format("技能表里没有技能 %d（或它的子技能）在原技能当前等级 / 阶级下的数据", To)
  elseif "TypeMismatch" == Code then
    return string.format("技能 %d 和 %d 的技能类型不一致，映射换不了", From, To)
  elseif "AddFailed" == Code then
    return string.format("动态添加技能 %d 失败，详见 Output Log", To)
  elseif "NotServer" == Code then
    return "不是服务器，客户端不加技能"
  end
  return "未知原因"
end

local function EditorResolveHandFilled(Character, Row)
  if not IsEditor() or not Row.IsCustom then
    return nil
  end
  local CppLibrary = UE4.UDNASeasonAffixLibrary
  local Entries = {}
  for Index, Pair in ipairs(Row.ActivateSkills) do
    local From = CppLibrary.EditorResolveSkillToken(Character, Pair.From)
    local To = CppLibrary.EditorResolveSkillTarget(Character, Pair.To)
    local Entry = {
      Index = Index,
      From = From,
      To = To
    }
    if From <= 0 or To <= 0 then
      local Reasons = {}
      if From <= 0 then
        Reasons[#Reasons + 1] = "原技能：" .. WhyUnresolved(Pair.From, false)
      end
      if To <= 0 then
        Reasons[#Reasons + 1] = "替换成：" .. WhyUnresolved(Pair.To, true)
      end
      Entry.Failed = table.concat(Reasons, "；")
    end
    Entries[#Entries + 1] = Entry
  end
  return Entries, 0
end

local function EditorReportApplied(Comp, Ctx, Entries, Dropped)
  if not IsEditor() then
    return
  end
  local bCustom = Ctx.Row.IsCustom
  local Lines = {}
  local Count = 0
  local BattleErrors = {}
  for _, Entry in ipairs(Entries) do
    local Prefix = bCustom and string.format("第%d对 ", Entry.Index) or ""
    local Status = Entry.Status
    if "Unresolved" == Status then
      Lines[#Lines + 1] = string.format("%s✗ %s", Prefix, Entry.Failed)
    elseif "Duplicate" == Status then
      Lines[#Lines + 1] = string.format("%s✗ 原技能 %d 这一行前面已经替换过了（同一行里同一个原技能只认第一对）", Prefix, Entry.From)
    elseif "Ok" == Status then
      local Note = ""
      if Entry.Code == "Added" then
        Note = "（目标技能不在身上，已动态添加）"
      elseif Entry.Code == "Existing" then
        Note = "（目标技能已在身上，只映射）"
      end
      Count = Count + 1
      Lines[#Lines + 1] = string.format("%s✓ 技能 %d → %d%s", Prefix, Entry.From, Entry.To, Note)
    else
      local Note
      if "NotSynced" == Status then
        Note = "技能还没同步下来，到齐后再生效"
      else
        Note = WhyFailed(Entry.Code, Entry.From, Entry.To)
        if Entry.Code ~= "FromMissing" then
          BattleErrors[#BattleErrors + 1] = string.format("技能 %d → %d：%s", Entry.From, Entry.To, Note)
        end
      end
      Lines[#Lines + 1] = string.format("%s✗ 技能 %d → %d：%s", Prefix, Entry.From, Entry.To, Note)
    end
  end
  if Dropped > 0 then
    local Text = string.format("有 %d 对没解析出来（技能类型名对不上当前角色，或角色没有那个类型的技能）", Dropped)
    Lines[#Lines + 1] = "✗ " .. Text
  end
  if not Ctx.bClient and not bCustom then
    for _, Text in ipairs(BattleErrors) do
      Comp:EditorReportBattleError(string.format("词缀 %d (Uid %d) 的替换技能配置有问题：%s", Ctx.AffixId, Ctx.Uid, Text))
    end
  end
  local Separator = bCustom and "\n" or "，"
  if 0 == Count then
    local Detail = #Lines > 0 and table.concat(Lines, Separator) or "没有解析出可替换的技能"
    Comp:EditorReportColumn(Ctx.Uid, ColumnName, Describe(Ctx.Row), State.MissingRef, Detail, "")
  else
    Comp:EditorReportColumn(Ctx.Uid, ColumnName, Describe(Ctx.Row), State.Applied, table.concat(Lines, Separator), "")
  end
end

local function AppliedMap(Comp)
  if not Comp.SkillApplied then
    Comp.SkillApplied = {}
  end
  return Comp.SkillApplied
end

local function SkillRow(SkillId, Level, Grade)
  local Levels = DataMgr.Skill[SkillId]
  local Grades = Levels and Levels[Level]
  return Grades and Grades[Grade]
end

local function PrepareOnServer(Character, Tag, From, To)
  if From == To then
    return "SameSkill"
  end
  local FromSkill = Character:GetSkill(From)
  if not FromSkill then
    return "FromMissing"
  end
  local Level, Grade = Character.SkillsComponent:GetSkillBaseLevel(From), FromSkill.SkillGrade
  if not Character:GetSkill(To) then
    local ToRow = SkillRow(To, Level, Grade)
    if not ToRow then
      return "ToDataMissing"
    end
    local FromRow = SkillRow(From, Level, Grade)
    if FromRow and FromRow.SkillType ~= ToRow.SkillType then
      return "TypeMismatch"
    end
  end
  local Result = UE4.EDynamicSkillResult
  local Code = Character.SkillsComponent:ServerAddDynamicSkill(Tag, To, Level, Grade, FromSkill.Weapon, true)
  if Code == Result.Added then
    return "Added"
  elseif Code == Result.Existing then
    return "Existing"
  elseif Code == Result.DataMissing then
    return "ToDataMissing"
  elseif Code == Result.AddFailed then
    return "AddFailed"
  end
  return "NotServer"
end

local function ResolveTable(Character, AffixId, Row)
  local Parsed = UE4.UDNASeasonAffixLibrary.ParseActivateSkills(Character, AffixId)
  local Entries = {}
  for From, To in pairs(Parsed) do
    Entries[#Entries + 1] = {From = From, To = To}
  end
  table.sort(Entries, function(A, B)
    return A.From < B.From
  end)
  for Index, Entry in ipairs(Entries) do
    Entry.Index = Index
  end
  local Configured = 0
  for Key in pairs(Row.ActivateSkills) do
    if "SkillOwner" ~= Key then
      Configured = Configured + 1
    end
  end
  return Entries, Configured - #Entries
end

local function Apply(Comp, Ctx)
  local Character = Ctx.Character
  local bClient = Ctx.bClient
  local Tag = string.format("DNASeasonAffix_%d_%d_Skill", Ctx.AffixId, Ctx.Uid)
  AppliedMap(Comp)[Ctx.Uid] = Tag
  local Entries, Dropped = EditorResolveHandFilled(Character, Ctx.Row)
  if not Entries then
    Entries, Dropped = ResolveTable(Character, Ctx.AffixId, Ctx.Row)
  end
  local Skills = TMap(0, 0)
  local Seen = {}
  for _, Entry in ipairs(Entries) do
    if Entry.Failed then
      Entry.Status = "Unresolved"
    elseif Seen[Entry.From] then
      Entry.Status = "Duplicate"
    elseif bClient then
      Entry.Status = Character:GetSkill(Entry.From) and Character:GetSkill(Entry.To) and "Ok" or "NotSynced"
    else
      Entry.Code = PrepareOnServer(Character, Tag, Entry.From, Entry.To)
      Entry.Status = (Entry.Code == "Added" or Entry.Code == "Existing") and "Ok" or "Failed"
    end
    if Entry.Status == "Ok" then
      Seen[Entry.From] = true
      Skills:Add(Entry.From, Entry.To)
    end
  end
  EditorReportApplied(Comp, Ctx, Entries, Dropped)
  Character:SetForceSkillsByDNASeasonAffix(Ctx.Uid, Skills)
end

local function Remove(Comp, Uid)
  local Map = AppliedMap(Comp)
  local Tag = Map[Uid]
  if not Tag then
    return
  end
  Map[Uid] = nil
  local Character = Comp.OwnerCharacter
  Character:SetForceSkillsByDNASeasonAffix(Uid, TMap(0, 0))
  local Skills = Character.SkillsComponent
  if Skills then
    Skills:ServerRemoveDynamicSkillsByOwner(Tag)
  end
end

function SkillColumnComponent:OnApplyAffix(Ctx)
  if IsConfigured(Ctx.Row) then
    Library.Guard(self, Ctx.Uid, ColumnName, Apply, self, Ctx)
  end
end

function SkillColumnComponent:OnRemoveAffix(Uid)
  Library.Guard(self, nil, ColumnName, Remove, self, Uid)
end

function SkillColumnComponent:OnApplyAffixOnClient(Ctx)
  if IsConfigured(Ctx.Row) then
    Library.Guard(self, Ctx.Uid, ColumnName, Apply, self, Ctx)
  end
end

function SkillColumnComponent:OnRemoveAffixOnClient(Uid)
  Library.Guard(self, nil, ColumnName, Remove, self, Uid)
end

SkillColumnComponent.ClientColumn = {IsConfigured = IsConfigured}

function SkillColumnComponent:EditorCollectRowInfo(Row, Info)
  if IsEditor() and IsConfigured(Row) then
    Info.Parts[#Info.Parts + 1] = Describe(Row)
  end
end

return SkillColumnComponent
