local Library = require("BluePrints.Combat.DNASeason.DNASeasonAffixLibrary")
local ValueUtils = require("BluePrints.Combat.DNASeason.DNASeasonAffixValueUtils")
local State = Library.State
local IsEditor = Library.IsEditor
local EntriesOf = ValueUtils.EntriesOf
local PlanEntries = ValueUtils.PlanEntries
local ColumnName = "AddAttrs"
local AttrColumnComponent = {}

local function IsConfigured(Row)
  return type(Row.AddAttrs) == "table"
end

local function ModMultiplierOf(Character, Name)
  local AttributesSet = Character:K2_GetAttributesSet()
  local Multipliers = AttributesSet and AttributesSet.ModMultipliers
  if not Multipliers then
    return 0
  end
  local Names = {}
  local Keys = Multipliers:Keys()
  for Index = 1, Keys:Length() do
    Names[#Names + 1] = Keys:GetRef(Index)
  end
  return ValueUtils.ModMultiplierOf(Name, Names, function(Key)
    return Multipliers:Find(Key)
  end)
end

local function EntryAmount(Character, Entry, Value)
  return ValueUtils.EntryAmount(Entry, Value, {
    ModMultiplier = function(Name)
      return ModMultiplierOf(Character, Name)
    end,
    SkillIntensity = function()
      return Character:GetAttrByConstrain(UE4.EAttrName.SkillIntensity)
    end
  })
end

local function Show(Amount)
  return string.format("%.6g", Amount)
end

local function EntryText(Plan)
  local Amount = Plan.Amount
  local Parts = {}
  if Plan.Entry.AddType == "Rate" then
    Parts[1] = string.format("Rate %s", Show(Amount))
  else
    Parts[1] = string.format("Value %s", Show(Amount))
  end
  local Factors = Plan.Factors
  if Factors.ModMultiplier then
    Parts[#Parts + 1] = "× 魔之楔修正倍率 " .. Show(Factors.ModMultiplier)
  end
  if Factors.SkillIntensity then
    Parts[#Parts + 1] = "× 技能强度 " .. Show(Factors.SkillIntensity)
  end
  if Factors.Limit then
    Parts[#Parts + 1] = "封顶 " .. Show(Factors.Limit)
  end
  local Head = Plan.Entry.AddType == "Rate" and string.format("%s 倍率 %+.6g%%", Plan.AttrName, Amount * 100) or string.format("%s 固定值 %+.6g", Plan.AttrName, Amount)
  return string.format("%s（%s）", Head, table.concat(Parts, "；"))
end

local function Describe(Row)
  local Names = {}
  for _, Entry in ipairs(EntriesOf(Row.AddAttrs) or {}) do
    Names[#Names + 1] = type(Entry) == "table" and tostring(Entry.AttrName or "?") or "?"
  end
  return "附加属性 " .. (#Names > 0 and table.concat(Names, "、") or "?")
end

local function EntryToText(Entry)
  if type(Entry) ~= "table" then
    return tostring(Entry)
  end
  local Order = {}
  for Key in pairs(Entry) do
    if "AttrName" ~= Key and "AddType" ~= Key then
      Order[#Order + 1] = tostring(Key)
    end
  end
  table.sort(Order)
  table.insert(Order, 1, "AddType")
  table.insert(Order, 1, "AttrName")
  local Parts = {}
  for _, Key in ipairs(Order) do
    if nil ~= Entry[Key] then
      Parts[#Parts + 1] = Key .. ":" .. tostring(Entry[Key])
    end
  end
  return table.concat(Parts, ",")
end

local function EditorCheckHandFilledNames(Row, Character, Plans)
  if not IsEditor() or not Row.IsCustom then
    return nil
  end
  local CppLibrary = UE4.UDNASeasonAffixLibrary
  for _, Plan in ipairs(Plans) do
    local RawName = Plan.Entry.AttrName
    if "DamageIgnoreDefence" ~= RawName and DataMgr.AttrConfig[RawName] == nil and nil == DataMgr.AttributeType[RawName] and not CppLibrary.EditorIsValidAttrName(Character, RawName) and not CppLibrary.EditorIsValidAttrName(Character, Plan.AttrName) then
      local Reason = string.format("不认识属性「%s」（属性名拼错了？）", tostring(RawName))
      return #Plans > 1 and string.format("第 %d 条：%s", Plan.Index, Reason) or Reason
    end
  end
end

local function EditorCheckHandFilledValue(Row, Result)
  if IsEditor() and Row.IsCustom and 0 == Result.Value then
    return "数值是 0（或没填），不会有任何效果"
  end
end

local function EditorReportInvalid(Comp, Ctx, Reason)
  if not IsEditor() then
    return
  end
  Comp:EditorReportColumn(Ctx.Uid, ColumnName, Describe(Ctx.Row), State.MissingRef, Reason, "")
end

local function EditorReportApplied(Comp, Ctx, Result, Plans)
  if not IsEditor() then
    return
  end
  local Lines, Names, Seen = {}, {}, {}
  
  local function AddName(Name)
    if not Seen[Name] then
      Seen[Name] = true
      Names[#Names + 1] = Name
    end
  end
  
  for _, Plan in ipairs(Plans) do
    Lines[#Lines + 1] = EntryText(Plan)
    if Plan.AttrName == "ATK" then
      local Elements = {}
      for Element in pairs(DataMgr.Attribute) do
        Elements[#Elements + 1] = "ATK_" .. Element
      end
      table.sort(Elements)
      for _, Name in ipairs(Elements) do
        AddName(Name)
      end
    else
      AddName(Plan.AttrName)
    end
  end
  local Detail = string.format("数值 %s（%s）：%s", Show(Result.Value), ValueUtils.ValueChainText(Result, Ctx), table.concat(Lines, "；"))
  if #Result.Notes > 0 then
    Detail = Detail .. "；" .. table.concat(Result.Notes, "；")
  end
  Comp:EditorReportColumn(Ctx.Uid, ColumnName, Describe(Ctx.Row), State.Applied, Detail, table.concat(Names, ","))
end

local function CallModHook(Character, AttrName)
  local Hook = Character["On" .. AttrName .. "ChangedByMod"]
  if Hook then
    Hook(Character)
  end
end

local function Write(Character, AttrName, Tag, Rate, Value)
  Character:SetTagAttrModifier(AttrName, Tag, Rate, Value)
  Character:UpdateDamageRateAttr(AttrName)
  CallModHook(Character, AttrName)
end

local function AppliedMap(Comp)
  if not Comp.AttrApplied then
    Comp.AttrApplied = {}
  end
  return Comp.AttrApplied
end

local function Apply(Comp, Ctx)
  local Row, Character = Ctx.Row, Ctx.Character
  local Plans, PlanError = PlanEntries(Row, Ctx.AffixId, Ctx.Uid)
  if not Plans then
    EditorReportInvalid(Comp, Ctx, PlanError)
    return
  end
  local NameError = EditorCheckHandFilledNames(Row, Character, Plans)
  if NameError then
    EditorReportInvalid(Comp, Ctx, NameError)
    return
  end
  local Result, CalcError = ValueUtils.GetValue(Ctx)
  if not Result then
    EditorReportInvalid(Comp, Ctx, CalcError)
    return
  end
  local ValueError = EditorCheckHandFilledValue(Row, Result)
  if ValueError then
    EditorReportInvalid(Comp, Ctx, ValueError)
    return
  end
  local Applied = {}
  AppliedMap(Comp)[Ctx.Uid] = Applied
  for _, Plan in ipairs(Plans) do
    Plan.Amount, Plan.Factors = EntryAmount(Character, Plan.Entry, Result.Value)
    local Tag = UE4.UDNASeasonAffixLibrary.MakeAttrTag(Ctx.AffixId, Ctx.Uid, Plan.Index)
    Applied[#Applied + 1] = {
      Tag = Tag,
      AttrName = Plan.AttrName
    }
    local bRate = Plan.Entry.AddType == "Rate"
    Write(Character, Plan.AttrName, Tag, bRate and Plan.Amount or 0, bRate and 0 or Plan.Amount)
  end
  EditorReportApplied(Comp, Ctx, Result, Plans)
end

local function Remove(Comp, Uid)
  local Map = AppliedMap(Comp)
  local Applied = Map[Uid]
  if not Applied then
    return
  end
  Map[Uid] = nil
  local Character = Comp.OwnerCharacter
  for _, Item in ipairs(Applied) do
    Write(Character, Item.AttrName, Item.Tag, 0, 0)
  end
end

function AttrColumnComponent:OnApplyAffix(Ctx)
  if IsConfigured(Ctx.Row) then
    Library.Guard(self, Ctx.Uid, ColumnName, Apply, self, Ctx)
  end
end

function AttrColumnComponent:OnRemoveAffix(Uid)
  Library.Guard(self, nil, ColumnName, Remove, self, Uid)
end

function AttrColumnComponent:EditorCollectRowInfo(Row, Info)
  if IsEditor() and IsConfigured(Row) then
    Info.Parts[#Info.Parts + 1] = Describe(Row)
  end
end

function AttrColumnComponent:EditorAttrEntryTexts(Row)
  local Texts = {}
  if not IsEditor() or not IsConfigured(Row) then
    return Texts
  end
  local Entries = EntriesOf(Row.AddAttrs)
  for _, Entry in ipairs(Entries or {
    Row.AddAttrs
  }) do
    Texts[#Texts + 1] = EntryToText(Entry)
  end
  return Texts
end

function AttrColumnComponent:EditorCollectValuePreview(Ctx, Preview)
  if not IsEditor() or not IsConfigured(Ctx.Row) then
    return
  end
  local Row = Ctx.Row
  local Character = self.OwnerCharacter
  local Plans, PlanError = PlanEntries(Row, tonumber(Row.AffixId) or 0, 0)
  if not Plans then
    Preview.Errors[#Preview.Errors + 1] = "附加属性：" .. PlanError
    return
  end
  local NameError = EditorCheckHandFilledNames(Row, Character, Plans)
  if NameError then
    Preview.Errors[#Preview.Errors + 1] = "附加属性：" .. NameError
    return
  end
  local Result, CalcError = ValueUtils.GetValue(Ctx)
  if not Result then
    Preview.Errors[#Preview.Errors + 1] = "附加属性：" .. CalcError
    return
  end
  local ValueError = EditorCheckHandFilledValue(Row, Result)
  if ValueError then
    Preview.Errors[#Preview.Errors + 1] = "附加属性：" .. ValueError
    return
  end
  local Texts = {}
  for _, Plan in ipairs(Plans) do
    Plan.Amount, Plan.Factors = EntryAmount(Character, Plan.Entry, Result.Value)
    Texts[#Texts + 1] = EntryText(Plan)
  end
  Preview.AttributeSummary = table.concat(Texts, "；")
end

return AttrColumnComponent
