local Library = require("BluePrints.Combat.DNASeason.DNASeasonAffixLibrary")
local ValueUtils = require("BluePrints.Combat.DNASeason.DNASeasonAffixValueUtils")
local CommonUtils = require("Utils.CommonUtils")
local State = Library.State
local ColumnName = "AddSkillLevel"
local SkillLevelColumnComponent = {}

local function ToInteger(Number)
  return type(Number) == "number" and math.tointeger(Number) or nil
end

local function Show(Value)
  return type(Value) == "string" and string.format("%q", Value) or tostring(Value)
end

local function IsConfigured(Row)
  return type(Row.AddSkillLevel) == "table"
end

local function AppliedMap(Comp)
  if not Comp.SkillLevelApplied then
    Comp.SkillLevelApplied = {}
  end
  return Comp.SkillLevelApplied
end

local function Parse(Data)
  for Key in pairs(Data) do
    if "SkillID" ~= Key and "SkillType" ~= Key then
      return nil, string.format("AddSkillLevel 只配置 SkillID / SkillType，等级数由词缀最终数值确定；不支持 %s", tostring(Key))
    end
  end
  local RawIds, RawTypes = Data.SkillID or {}, Data.SkillType or {}
  if type(RawIds) ~= "table" or type(RawTypes) ~= "table" then
    return nil, "SkillID / SkillType 要写成列表（方括号，如 SkillID:[1020102]）"
  end
  if 0 == #RawIds and 0 == #RawTypes then
    return nil, "SkillID 和 SkillType 至少要写一个，不然不知道给哪个技能加"
  end
  local Ids, Types = {}, {}
  for _, RawId in ipairs(RawIds) do
    local SkillId = ToInteger(RawId)
    if not SkillId or not DataMgr.Skill[SkillId] then
      return nil, string.format("SkillID 里的 %s 不是技能表里的技能号", Show(RawId))
    end
    Ids[#Ids + 1] = SkillId
  end
  for _, Name in ipairs(RawTypes) do
    if "string" ~= type(Name) or not DataMgr.SkillType[Name] then
      return nil, string.format("SkillType 里的 %s 不是技能类型表里的类型名（区分大小写）", Show(Name))
    end
    Types[#Types + 1] = Name
  end
  return {Ids = Ids, Types = Types}
end

local function ResolveConfig(Ctx)
  local Config, Err = Parse(Ctx.Row.AddSkillLevel)
  if not Config then
    return nil, Err
  end
  local Result, CalcError = ValueUtils.GetValue(Ctx)
  if not Result then
    return nil, CalcError
  end
  Config.Value = ToInteger(Result.Value)
  if not Config.Value then
    Config.Value = CommonUtils.Round(Result.Value)
    Config.Warning = string.format("附加技能等级的词缀最终数值 %.17g 不是整数，当前配置不正确，请检查 DNASeasonEquipAffix 配置；本次按四舍五入后的 %+d 级生效", Result.Value, Config.Value)
  end
  Config.Result = Result
  return Config
end

local IsEditor = Library.IsEditor

local function Describe(Row, Value)
  if Value then
    return string.format("技能等级 %+d", Value)
  end
  return "技能等级附加"
end

local function HitText(SkillId, Base, Now, Value)
  local Text = string.format("技能 %d：基础 %d 级，现在 %d 级", SkillId, Base, Now)
  local Cap = DataMgr.DataConst.MaxSkillLevel
  if Value > 0 and Now >= Cap then
    return Text .. string.format("（到等级上限 %d 就停了）", Cap)
  elseif Value < 0 and Now <= 1 then
    return Text .. "（最低 1 级）"
  elseif Value > 0 and Now < Base + Value then
    return Text .. string.format("（这个技能的数据只配到 %d 级）", Now)
  end
  return Text
end

local function EditorReportInvalid(Comp, Ctx, Err)
  if not IsEditor() then
    return
  end
  Comp:EditorReportColumn(Ctx.Uid, ColumnName, Describe(Ctx.Row), State.MissingRef, Err, "")
  if not Ctx.Row.IsCustom then
    Comp:EditorReportBattleError(string.format("词缀 %d (Uid %d) 的技能等级附加配置有问题：%s", Ctx.AffixId, Ctx.Uid, Err))
  end
end

local function EditorReportApplied(Comp, Ctx, Config, IdList, TypeList)
  if not IsEditor() then
    return
  end
  Comp.SkillLevelEditorSaved = Comp.SkillLevelEditorSaved or {}
  Comp.SkillLevelEditorSaved[Ctx.Uid] = {
    Ctx = Ctx,
    Config = Config,
    IdList = IdList,
    TypeList = TypeList
  }
  local Character = Ctx.Character
  local Skills = Character.SkillsComponent
  local Hits = Skills:FindSkillIdsByIdOrType(IdList, TypeList):ToTable()
  local Lines = {}
  if Config.Result then
    Lines[#Lines + 1] = string.format("词缀最终数值 %.17g，生效等级 %+d", Config.Result.Value, Config.Value)
    if Config.Warning then
      Lines[#Lines + 1] = Config.Warning
    end
    for _, Note in ipairs(Config.Result.Notes) do
      Lines[#Lines + 1] = Note
    end
  end
  local IsHit = {}
  for _, SkillId in ipairs(Hits) do
    IsHit[SkillId] = true
    Lines[#Lines + 1] = HitText(SkillId, Skills:GetSkillBaseLevel(SkillId), Skills:EditorGetSkillEffectiveLevel(SkillId), Config.Value)
  end
  local bHasNonSubSkillId = false
  for _, SkillId in ipairs(Config.Ids) do
    if Skills:EditorIsSkillLevelFollower(SkillId) then
      Lines[#Lines + 1] = string.format("目标技能 ID %d 是子技能，无法直接附加等级，请附加到主技能上", SkillId)
    else
      bHasNonSubSkillId = true
      if not IsHit[SkillId] then
        Lines[#Lines + 1] = string.format("技能 %d 暂不在身上，加进来时生效", SkillId)
      end
    end
  end
  local Separator = Ctx.Row.IsCustom and "\n" or "，"
  local Detail = table.concat(Lines, Separator)
  local ReportState = State.Applied
  if 0 == #Hits then
    if 0 == #Config.Types and #Config.Ids > 0 and not bHasNonSubSkillId then
      ReportState = State.MissingRef
      Detail = "不生效：" .. Detail
    else
      Detail = "现在没有命中的技能，之后加进来的会生效" .. ("" ~= Detail and "：" .. Detail or "")
    end
  end
  Comp:EditorReportColumn(Ctx.Uid, ColumnName, Describe(Ctx.Row, Config.Value), ReportState, Detail, "")
end

local function Apply(Comp, Ctx)
  local Config, Err = ResolveConfig(Ctx)
  if not Config then
    EditorReportInvalid(Comp, Ctx, Err)
    return
  end
  if Config.Warning then
    Battle(Ctx.Character):StandardShowBattleErrorLua(UE4.EShowBattleErrorType.DNASeason, "[赛季词缀] 附加技能等级最终数值不是整数，请检查当前配置", string.format("词缀 %d (Uid %d)，词缀等级 %s：%s", Ctx.AffixId, Ctx.Uid, tostring(Ctx.RollLevel), Config.Warning), false)
  end
  local IdList, TypeList = TArray(0), TArray("")
  for _, SkillId in ipairs(Config.Ids) do
    IdList:Add(SkillId)
  end
  for _, Name in ipairs(Config.Types) do
    TypeList:Add(Name)
  end
  local Tag = string.format("DNASeasonAffix_%d_%d_SkillLevel", Ctx.AffixId, Ctx.Uid)
  AppliedMap(Comp)[Ctx.Uid] = Tag
  Ctx.Character.SkillsComponent:ServerSetSkillLevelModifier(Tag, IdList, TypeList, Config.Value)
  EditorReportApplied(Comp, Ctx, Config, IdList, TypeList)
end

local function Remove(Comp, Uid)
  local Map = AppliedMap(Comp)
  local Tag = Map[Uid]
  if not Tag then
    return
  end
  Map[Uid] = nil
  local Character = Comp.OwnerCharacter
  if IsValid(Character) and Character.SkillsComponent then
    Character.SkillsComponent:ServerRemoveSkillLevelModifiersByTag(Tag)
  end
end

function SkillLevelColumnComponent:OnApplyAffix(Ctx)
  if IsConfigured(Ctx.Row) then
    Library.Guard(self, Ctx.Uid, ColumnName, Apply, self, Ctx)
  end
end

function SkillLevelColumnComponent:OnRemoveAffix(Uid)
  Library.Guard(self, nil, ColumnName, Remove, self, Uid)
end

function SkillLevelColumnComponent:EditorCollectRowInfo(Row, Info)
  if IsEditor() and IsConfigured(Row) then
    Info.Parts[#Info.Parts + 1] = Describe(Row)
  end
end

function SkillLevelColumnComponent:EditorCollectValuePreview(Ctx, Preview)
  if not IsEditor() or not IsConfigured(Ctx.Row) then
    return
  end
  local Config, Err = ResolveConfig(Ctx)
  if not Config then
    Preview.Errors[#Preview.Errors + 1] = "技能等级附加：" .. Err
    return
  end
  Preview.SkillLevelValue = Config.Value
  if Config.Result then
    Preview.Chains[#Preview.Chains + 1] = string.format("词缀最终数值 %.17g → 生效等级 %+d", Config.Result.Value, Config.Value)
    if Config.Warning then
      Preview.Chains[#Preview.Chains + 1] = Config.Warning
    end
  end
end

function SkillLevelColumnComponent:EditorLuaOnSkillsChanged()
  local Saved = self.SkillLevelEditorSaved
  if not IsEditor() or not Saved then
    return
  end
  local Applied = AppliedMap(self)
  for Uid, Args in pairs(Saved) do
    if Applied[Uid] then
      EditorReportApplied(self, Args.Ctx, Args.Config, Args.IdList, Args.TypeList)
    else
      Saved[Uid] = nil
    end
  end
end

return SkillLevelColumnComponent
