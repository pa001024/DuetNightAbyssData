local Library = require("BluePrints.Combat.DNASeason.DNASeasonAffixLibrary")
if not Library.IsEditor() then
  return {}
end
local ValueUtils = require("BluePrints.Combat.DNASeason.DNASeasonAffixValueUtils")
local EditorComponent = {}

function EditorComponent:EditorLuaIsReady()
  return true
end

function EditorComponent:EditorLuaIsCustomAffix(AffixId)
  return Library.ExtraRows[AffixId] ~= nil
end

function EditorComponent:EditorLuaGetCustomDescription(AffixId)
  local Row = Library.ExtraRows[AffixId]
  return Row and Row.AffixDesText or ""
end

local function ParseFuncText(Text)
  if type(Text) ~= "string" then
    return nil
  end
  local Trimmed = Text:match("^%s*(.-)%s*$")
  if "" == Trimmed then
    return nil
  end
  local Func = {}
  for Part in Trimmed:gmatch("[^,]+") do
    local Key, Number = Part:match("^%s*(%a+)%s*:%s*(.-)%s*$")
    Number = tonumber(Number)
    if not (Key and Number) or nil ~= Func[Key] then
      return Trimmed
    end
    Func[Key] = Number
  end
  return Func
end

local function ParseDictText(Text)
  local Trimmed = Text:match("^%s*{?(.-)}?%s*$")
  local Dict = {}
  for Part in Trimmed:gmatch("[^,]+") do
    local Key, Value = Part:match("^%s*([%w_]+)%s*:%s*(.-)%s*$")
    if not Key or "" == Value or nil ~= Dict[Key] then
      return Text
    end
    Value = Value:match("^\"(.*)\"$") or Value:match("^'(.*)'$") or Value
    if tonumber(Value) then
      Dict[Key] = tonumber(Value)
    elseif "True" == Value or "true" == Value or "False" == Value or "false" == Value then
      Dict[Key] = "True" == Value or "true" == Value
    else
      Dict[Key] = Value
    end
  end
  return Dict
end

local function BuildCustomRow(DefText)
  local Def = {
    SkillFrom = {},
    SkillTo = {},
    SkillLevelIds = {},
    SkillLevelTypes = {},
    AttrEntries = {}
  }
  for Line in DefText:gmatch("[^\r\n]+") do
    local Key, Value = Line:match("^([^=]+)=(.*)$")
    if "SkillFrom" == Key then
      Def.SkillFrom[#Def.SkillFrom + 1] = Value
    elseif "SkillTo" == Key then
      Def.SkillTo[#Def.SkillTo + 1] = Value
    elseif "SkillLevelId" == Key then
      Def.SkillLevelIds[#Def.SkillLevelIds + 1] = tonumber(Value)
    elseif "SkillLevelType" == Key then
      Def.SkillLevelTypes[#Def.SkillLevelTypes + 1] = Value
    elseif "AttrEntry" == Key then
      Def.AttrEntries[#Def.AttrEntries + 1] = ParseDictText(Value)
    elseif Key then
      Def[Key] = Value
    end
  end
  local Row = {
    AffixDesText = Def.Description or "",
    SyncToClient = Def.SyncToClient == "1"
  }
  local PassiveId = tonumber(Def.PassiveEffectId) or 0
  if 0 ~= PassiveId then
    Row.PassiveEffectID = PassiveId
  end
  local SkillPairs = {}
  for Index = 1, math.max(#Def.SkillFrom, #Def.SkillTo) do
    SkillPairs[#SkillPairs + 1] = {
      From = Def.SkillFrom[Index] or "",
      To = Def.SkillTo[Index] or ""
    }
  end
  if #SkillPairs > 0 then
    Row.ActivateSkills = SkillPairs
  end
  if #Def.AttrEntries > 0 then
    Row.AddAttrs = Def.AttrEntries
  end
  Row.MinValue, Row.MaxValue = tonumber(Def.MinValue), tonumber(Def.MaxValue)
  Row.TotalValueLevel = tonumber(Def.TotalValueLevel)
  Row.AncientFunc = ParseFuncText(Def.AncientFunc)
  Row.AffixUpdatePerLvFunc = ParseFuncText(Def.AffixUpdatePerLvFunc)
  Row.MaxAffixUpdateFunc = ParseFuncText(Def.MaxAffixUpdateFunc)
  if #Def.SkillLevelIds > 0 or #Def.SkillLevelTypes > 0 then
    Row.AddSkillLevel = {
      SkillID = Def.SkillLevelIds,
      SkillType = Def.SkillLevelTypes
    }
  end
  return Row
end

function EditorComponent:EditorLuaRegisterCustomAffix(AffixId, DefText)
  local Row = BuildCustomRow(DefText)
  Row.IsCustom = true
  Library.ExtraRows[AffixId] = Row
end

function EditorComponent:EditorLuaPreviewAttrValue(AffixId, DefText, RollLevel, bAncient, MasterworkLevel, bFinalMasterwork)
  local Row
  if 0 == AffixId then
    Row = BuildCustomRow(DefText)
    Row.IsCustom = true
  else
    Row = Library.GetRow(AffixId)
  end
  if not Row then
    return ""
  end
  local Ctx = {
    Row = Row,
    RollLevel = RollLevel,
    bAncient = bAncient,
    MasterworkLevel = MasterworkLevel,
    bFinalMasterwork = bFinalMasterwork
  }
  local Result, Error = ValueUtils.GetValue(Ctx)
  if not Result then
    return [[
State=Error
Error=]] .. tostring(Error):gsub("[\r\n]+", " ")
  end
  local Preview = {
    Chains = {},
    Errors = {}
  }
  self:EditorCollectValuePreview(Ctx, Preview)
  local Summary = string.format("词缀最终数值 %.17g", Result.Value)
  local Notes = {}
  for _, Note in ipairs(Result.Notes) do
    Notes[#Notes + 1] = Note
  end
  for _, Message in ipairs(Preview.Errors) do
    Notes[#Notes + 1] = Message
  end
  local Lines = {
    "State=Ok",
    "Summary=" .. Summary,
    "Chain=" .. ValueUtils.ValueChainText(Result, Ctx) .. (#Preview.Chains > 0 and "；" .. table.concat(Preview.Chains, "；") or "")
  }
  if Preview.SkillLevelValue ~= nil then
    Lines[#Lines + 1] = "SkillLevelValue=" .. tostring(Preview.SkillLevelValue)
  end
  if Preview.AttributeSummary then
    Lines[#Lines + 1] = "AttributeSummary=" .. Preview.AttributeSummary
  end
  if #Notes > 0 then
    Lines[#Lines + 1] = "Notes=" .. table.concat(Notes, "；")
  end
  return table.concat(Lines, "\n")
end

function EditorComponent:EditorLuaDescribeRow(AffixId)
  local Row = Library.GetRow(AffixId)
  if not Row then
    return ""
  end
  local Info = {
    Parts = {},
    RollSlots = 0
  }
  self:EditorCollectRowInfo(Row, Info)
  return table.concat(Info.Parts, " · ")
end

function EditorComponent:EditorLuaRollSlotCount(AffixId)
  local Row = Library.GetRow(AffixId)
  if not Row then
    return 0
  end
  return type(Row.MinValue) == "number" and "number" == type(Row.MaxValue) and 1 or 0
end

local function FuncToText(Func)
  if nil == Func then
    return nil
  end
  if type(Func) ~= "table" then
    return tostring(Func)
  end
  local Parts = {}
  for _, Key in ipairs({"Add", "Multi"}) do
    if nil ~= Func[Key] then
      Parts[#Parts + 1] = Key .. ":" .. tostring(Func[Key])
    end
  end
  local Others = {}
  for Key, Number in pairs(Func) do
    if "Add" ~= Key and "Multi" ~= Key then
      Others[#Others + 1] = tostring(Key) .. ":" .. tostring(Number)
    end
  end
  table.sort(Others)
  for _, Text in ipairs(Others) do
    Parts[#Parts + 1] = Text
  end
  return table.concat(Parts, ",")
end

function EditorComponent:EditorLuaDescribeRowDef(AffixId)
  local Row = Library.GetRow(AffixId)
  if not Row or Row.IsCustom then
    return ""
  end
  local Lines = {}
  
  local function Add(Key, Value)
    if nil ~= Value and "" ~= Value then
      Lines[#Lines + 1] = Key .. "=" .. tostring(Value)
    end
  end
  
  Add("PassiveEffectId", Row.PassiveEffectID)
  if type(Row.ActivateSkills) == "table" then
    local SkillPairs = {}
    for From, To in pairs(Row.ActivateSkills) do
      if "SkillOwner" ~= From then
        SkillPairs[#SkillPairs + 1] = {
          From = tostring(From),
          To = tostring(To)
        }
      end
    end
    table.sort(SkillPairs, function(A, B)
      local NumberA, NumberB = tonumber(A.From), tonumber(B.From)
      if NumberA and NumberB then
        return NumberA < NumberB
      end
      return A.From < B.From
    end)
    for _, Pair in ipairs(SkillPairs) do
      Lines[#Lines + 1] = "SkillPair=" .. Pair.From .. ">" .. Pair.To
    end
  end
  for _, Text in ipairs(self:EditorAttrEntryTexts(Row)) do
    Add("AttrEntry", Text)
  end
  Add("MinValue", Row.MinValue)
  Add("MaxValue", Row.MaxValue)
  Add("TotalValueLevel", Row.TotalValueLevel)
  Add("AncientFunc", FuncToText(Row.AncientFunc))
  Add("AffixUpdatePerLvFunc", FuncToText(Row.AffixUpdatePerLvFunc))
  Add("MaxAffixUpdateFunc", FuncToText(Row.MaxAffixUpdateFunc))
  local SkillLevel = Row.AddSkillLevel
  if type(SkillLevel) == "table" then
    for _, SkillId in ipairs("table" == type(SkillLevel.SkillID) and SkillLevel.SkillID or {}) do
      Add("SkillLevelId", SkillId)
    end
    for _, Name in ipairs("table" == type(SkillLevel.SkillType) and SkillLevel.SkillType or {}) do
      Add("SkillLevelType", Name)
    end
  end
  Add("SyncToClient", self:LuaIsClientSyncAffix(AffixId) and 1 or 0)
  return table.concat(Lines, "\n")
end

return EditorComponent
