local AvatarUtils = require("BluePrints.Client.AvatarUtils")
local CommonUtils = require("Utils.CommonUtils")
local SkillUtils = require("Utils.SkillUtils")
local M = {}
local MaxMasterworkLevel = 1000

local function ApplyFunc(Func, Value)
  if nil == Func then
    return Value
  end
  if type(Func) ~= "table" then
    return nil, string.format("公式要写成 Dict（Add:数 或 Multi:数），拿到的是 %s", tostring(Func))
  end
  for Key, Number in pairs(Func) do
    if "Add" ~= Key and "Multi" ~= Key then
      return nil, string.format("公式里有不认识的键 %s（只认 Add / Multi，区分大小写）", tostring(Key))
    end
    if type(Number) ~= "number" then
      return nil, string.format("公式 %s 的值要是数字，拿到的是 %s", Key, tostring(Number))
    end
  end
  return Value * (Func.Multi or 1) + (Func.Add or 0)
end

local function StepValue(Min, Max, Total, Level)
  if type(Min) ~= "number" or type(Max) ~= "number" then
    return nil, "词缀表没有 MinValue / MaxValue，词缀等级映射不出数值"
  end
  if Min == Max then
    return Min
  end
  if type(Total) ~= "number" or Total < 1 then
    return nil, "MinValue 和 MaxValue 不同，但词缀表没有 TotalValueLevel，不知道怎么按等级分档"
  end
  if type(Level) ~= "number" or Level <= 0 then
    return nil, string.format("词缀等级缺失或不大于 0（拿到 %s），附加属性的数值要靠它映射", tostring(Level))
  end
  if 1 == Total then
    return Min
  end
  if Total < Level then
    return Max, string.format("词缀等级 %s 超出总档数 %s，按 %s 算", tostring(Level), tostring(Total), tostring(Total))
  end
  return Min + (Max - Min) * (Level - 1) / (Total - 1)
end

function M.CalcValue(Row, RollLevel, bAncient, MasterworkLevel, bFinalMasterwork)
  local Notes = {}
  local Base, Err
  if bAncient then
    if type(Row.MaxValue) ~= "number" then
      return nil, "太古词缀要用词缀表的 MaxValue，但这一行没有"
    end
    Base, Err = ApplyFunc(Row.AncientFunc, Row.MaxValue)
    if nil == Base then
      return nil, "太古公式（AncientFunc）：" .. Err
    end
    if Row.AncientFunc == nil then
      Notes[#Notes + 1] = "词缀表没配 AncientFunc，太古按最大值不变"
    end
  else
    local Note
    Base, Note = StepValue(Row.MinValue, Row.MaxValue, Row.TotalValueLevel, RollLevel)
    if nil == Base then
      return nil, Note
    end
    if Note then
      Notes[#Notes + 1] = Note
    end
  end
  local Count = math.max(0, math.floor(tonumber(MasterworkLevel) or 0))
  if Count > MaxMasterworkLevel then
    Notes[#Notes + 1] = string.format("精造次数 %d 太大，按 %d 算", Count, MaxMasterworkLevel)
    Count = MaxMasterworkLevel
  end
  local Refined = Base
  for _ = 1, Count do
    Refined, Err = ApplyFunc(Row.AffixUpdatePerLvFunc, Refined)
    if nil == Refined then
      return nil, "每级精造公式（AffixUpdatePerLvFunc）：" .. Err
    end
  end
  local Value = Refined
  if bFinalMasterwork then
    Value, Err = ApplyFunc(Row.MaxAffixUpdateFunc, Refined)
    if nil == Value then
      return nil, "最终精造公式（MaxAffixUpdateFunc）：" .. Err
    end
  end
  return {
    Value = Value,
    Base = Base,
    Refined = Refined,
    Count = Count,
    bFixed = Row.MinValue == Row.MaxValue,
    Notes = Notes
  }
end

function M.GetValue(Ctx)
  if not Ctx.bValueCalculated then
    Ctx.ValueResult, Ctx.ValueError = M.CalcValue(Ctx.Row, Ctx.RollLevel, Ctx.bAncient, Ctx.MasterworkLevel, Ctx.bFinalMasterwork)
    Ctx.bValueCalculated = true
  end
  return Ctx.ValueResult, Ctx.ValueError
end

function M.ValueChainText(Result, Ctx)
  local Level = Ctx.RollLevel
  local Steps = {}
  if Ctx.bAncient then
    Steps[#Steps + 1] = "太古 " .. string.format("%.6g", Result.Base)
  elseif nil ~= Level and not Result.bFixed then
    Steps[#Steps + 1] = string.format("词缀等级 %s → %s", tostring(Level), string.format("%.6g", Result.Base))
  else
    Steps[#Steps + 1] = "固定值 " .. string.format("%.6g", Result.Base)
  end
  if Result.Count > 0 then
    Steps[#Steps + 1] = string.format("精造 %d 次 → %s", Result.Count, string.format("%.6g", Result.Refined))
  end
  if Ctx.bFinalMasterwork then
    Steps[#Steps + 1] = "最终精造 → " .. string.format("%.6g", Result.Value)
  end
  return table.concat(Steps, "；")
end

function M.ResolveInlayAffix(InlayItemId, EquipSlotType)
  if type(InlayItemId) ~= "number" or InlayItemId <= 0 then
    return nil, "InvalidInlayItemId"
  end
  if type(EquipSlotType) ~= "number" or EquipSlotType <= 0 or EquipSlotType ~= math.floor(EquipSlotType) then
    return nil, "InvalidEquipSlotType"
  end
  local InlayConfig = DataMgr.DNASeasonEquipInlay and DataMgr.DNASeasonEquipInlay[InlayItemId]
  local AffixSlots = InlayConfig and InlayConfig.InlayAffixId
  if type(AffixSlots) ~= "table" then
    return nil, "MissingInlayAffixConfig"
  end
  local AffixId
  for ConfiguredAffixId, Slots in pairs(AffixSlots) do
    if type(ConfiguredAffixId) == "number" and ConfiguredAffixId > 0 and type(Slots) == "table" then
      for _, ConfiguredSlotType in ipairs(Slots) do
        if ConfiguredSlotType == EquipSlotType then
          if nil ~= AffixId then
            return nil, "MultipleInlayAffixesForEquipSlotType"
          end
          AffixId = ConfiguredAffixId
          break
        end
      end
    end
  end
  if nil == AffixId then
    return nil, "NoInlayAffixForPosition"
  end
  local Row = DataMgr.DNASeasonEquipAffix and DataMgr.DNASeasonEquipAffix[AffixId]
  if not Row then
    return nil, "MissingAffixConfig"
  end
  local Result, Error = M.CalcValue(Row, 1, false, 0, false)
  if nil == Result then
    return nil, Error
  end
  return {
    AffixId = AffixId,
    Row = Row,
    RollLevel = 1,
    IsAncient = false,
    Result = Result
  }
end

local Keys = {
  AttrName = true,
  AddType = true,
  Type = true,
  DamageTag = true,
  Tag = true,
  RateZone = true,
  IndividualRateZone = true,
  ElementType = true,
  AllowModMultiplier = true,
  AllowSkillIntensity = true,
  SupLimitRate = true,
  SupLimitValue = true,
  Rate = "数不写在这里：AddType 写 Rate 或 Value，数是词缀算出来的",
  Value = "数不写在这里：AddType 写 Rate 或 Value，数是词缀算出来的",
  LevelGrow = "数是词缀算出来的，不按这里的等级成长",
  Stackable = "这是 Buff 的层数，词缀没有层数",
  RateUseValue = "用的是加 Buff 时传进来的值，词缀没有",
  ValueUseValue = "用的是加 Buff 时传进来的值，词缀没有",
  BaseUseValue = "用的是加 Buff 时传进来的值，词缀没有",
  IsCharAttr = "这是武器专属的",
  IsWeaponMastery = "这是武器专属的",
  HyperWeaponSkillTreeID = "这是武器专属的"
}
local DamageRateNames = {DamageRate = true, DamagedRate = true}
local ElementTypes = {
  Dark = true,
  Water = true,
  Fire = true,
  Thunder = true,
  Wind = true,
  Light = true
}

function M.EntriesOf(AttrConfig)
  if type(AttrConfig) ~= "table" then
    return nil, string.format("AddAttrs 要是 table，拿到的是 %s", tostring(AttrConfig))
  end
  local Numbers, bSingle = {}, false
  for Key in pairs(AttrConfig) do
    if math.type(Key) == "integer" then
      Numbers[#Numbers + 1] = Key
    else
      bSingle = true
    end
  end
  if bSingle then
    if #Numbers > 0 then
      return nil, "AddAttrs 同时有一列 AddAttrs 和带编号的 AddAttrs_N，只用一种写法"
    end
    return {AttrConfig}
  end
  if 0 == #Numbers then
    return nil, "AddAttrs 里一条都没有"
  end
  table.sort(Numbers)
  local Entries = {}
  for _, Number in ipairs(Numbers) do
    Entries[#Entries + 1] = AttrConfig[Number]
  end
  return Entries
end

function M.CheckEntry(Entry)
  if type(Entry) ~= "table" then
    return string.format("要写成「键:值」的 Dict，拿到的是 %s", tostring(Entry))
  end
  local Names = {}
  for Key in pairs(Entry) do
    Names[#Names + 1] = tostring(Key)
  end
  table.sort(Names)
  for _, Key in ipairs(Names) do
    local Known = Keys[Key]
    if nil == Known then
      return string.format("不认识的键 %s", Key)
    elseif true ~= Known then
      return string.format("%s：%s", Key, Known)
    end
  end
  local Name, AddType = Entry.AttrName, Entry.AddType
  if type(Name) ~= "string" or "" == Name then
    return "没写 AttrName"
  end
  if "Rate" ~= AddType and "Value" ~= AddType then
    return string.format("AddType 要写 Rate（倍率）或 Value（固定值），拿到的是 %s（以前写在 Type 里的加成方式，现在写 AddType）", tostring(AddType))
  end
  if nil ~= Entry.Type then
    local Types = not DamageRateNames[Name] and DataMgr.AttributeType[Name]
    if not Types then
      return string.format("%s 没有子类型，Type 不起作用（伤害倍率用 DamageTag / RateZone 区分）", Name)
    elseif nil == Types[Entry.Type] then
      return string.format("%s 没有子类型 %s（AttributeType 表里没登记）", Name, tostring(Entry.Type))
    end
  end
  if nil ~= Entry.RateZone and nil == DataMgr.DamageRateZone[Entry.RateZone] then
    return string.format("乘区表 DamageRateZone 里没有 RateZone %s", tostring(Entry.RateZone))
  end
  if nil ~= Entry.ElementType and ("BonusDamage" ~= Name or Entry.Type ~= "Skill" or not ElementTypes[Entry.ElementType]) then
    return string.format("ElementType 只配 BonusDamage + Type:Skill，元素是 Dark / Water / Fire / Thunder / Wind / Light 之一，拿到的是 %s", tostring(Entry.ElementType))
  end
  for _, Key in ipairs({
    "IndividualRateZone",
    "AllowSkillIntensity"
  }) do
    if nil ~= Entry[Key] and 1 ~= Entry[Key] and true ~= Entry[Key] then
      return string.format("%s 写 1 表示开，不要就别写，拿到的是 %s", Key, tostring(Entry[Key]))
    end
  end
  if nil ~= Entry.AllowSkillIntensity and "Value" ~= AddType then
    return "AllowSkillIntensity 只乘 Value（同 Buff），AddType 是 Rate 时不起作用"
  end
  for _, Limit in ipairs({
    {
      "SupLimitRate",
      "Rate"
    },
    {
      "SupLimitValue",
      "Value"
    }
  }) do
    local Key, Way = Limit[1], Limit[2]
    if nil ~= Entry[Key] and (type(Entry[Key]) ~= "number" or AddType ~= Way) then
      return string.format("%s 要写数字，而且只在 AddType 是 %s 时起作用，拿到的是 %s", Key, Way, tostring(Entry[Key]))
    end
  end
  if nil ~= Entry.AllowModMultiplier and "string" ~= type(Entry.AllowModMultiplier) then
    return string.format("AllowModMultiplier 要写修正倍率的名字（如 Fire，全部写 All），拿到的是 %s", tostring(Entry.AllowModMultiplier))
  end
end

function M.ResolveAttrName(Entry, UniqueName)
  local Name = Entry.AttrName
  local DamageTag = Entry.DamageTag or Entry.Tag or "NoTag"
  if DamageRateNames[Name] and Entry.IndividualRateZone ~= nil then
    return string.format("%s_%s_%s", Name, DamageTag, UniqueName)
  elseif "DamageIgnoreDefence" == Name then
    return "DamageIgnoreDefence_" .. DamageTag
  end
  local AttrName = AvatarUtils:GetAttrNameFromAttrData(Entry, UniqueName)
  if nil ~= Entry.ElementType then
    AttrName = AttrName .. "_" .. Entry.ElementType
  end
  return AttrName
end

function M.PlanEntries(Row, AffixId, Uid)
  if type(Row) ~= "table" then
    return nil, string.format("词缀配置行要是 table，拿到的是 %s", tostring(Row))
  end
  local Entries, Err = M.EntriesOf(Row.AddAttrs)
  if not Entries then
    return nil, Err
  end
  local Plans = {}
  for Index, Entry in ipairs(Entries) do
    local EntryError = M.CheckEntry(Entry)
    if EntryError then
      return nil, #Entries > 1 and string.format("第 %d 条：%s", Index, EntryError) or EntryError
    end
    local UniqueName = string.format("DNASeasonAffix:[%d]Uid:[%d]AddAttrs:[%d]", AffixId, Uid, Index)
    Plans[Index] = {
      Entry = Entry,
      Index = Index,
      AttrName = M.ResolveAttrName(Entry, UniqueName)
    }
  end
  return Plans
end

local function GetLocalizedText(TextKey)
  if type(TextKey) ~= "string" or "" == TextKey then
    return ""
  end
  local Text = GText(TextKey)
  return Text ~= TextKey and Text or ""
end

function M.FormatDescValue(ValueText, CastTo)
  if CastTo then
    return SkillUtils.FormatDescValue1(ValueText, CastTo)
  end
  return SkillUtils.FormatDescValue2(ValueText)
end

local function FormatAffixDescValues(AffixConfig, ResolvedAffix, FormatValue)
  local Text = GetLocalizedText(AffixConfig.AffixDes)
  if "" == Text then
    return ""
  end
  for Index, DescValue in ipairs(AffixConfig.DescValues or {}) do
    if type(DescValue) == "string" then
      local CastTo
      Text, CastTo = SkillUtils.ReplaceAndChekDescValueCast(Text, Index)
      local ValueText = SkillUtils.CalcSkillDesc(DescValue, tonumber(ResolvedAffix.RollLevel) or 0, nil, true)
      ValueText = M.FormatDescValue(ValueText, CastTo)
      ValueText = FormatValue and FormatValue(ValueText, ResolvedAffix) or ValueText
      Text = string.gsub(Text, "#" .. Index, function()
        return (string.gsub(ValueText, "%%%%", "%%"))
      end)
    end
  end
  return Text
end

local function ResolveDisplayAttrConfig(Entry, DefaultDisplayKey)
  local DisplayKey = DefaultDisplayKey
  if Entry.IndividualRateZone ~= nil and (Entry.AttrName == "DamageRate" or Entry.AttrName == "DamagedRate") then
    DisplayKey = Entry.AttrName .. "_" .. (Entry.DamageTag or Entry.Tag or "NoTag") .. "_Individual"
  end
  local AttrConfig = DataMgr.AttrConfig and DataMgr.AttrConfig[DisplayKey]
  if not AttrConfig and (Entry.AttrName == "DamageRate" or Entry.AttrName == "DamagedRate") and Entry.IndividualRateZone == nil and (Entry.DamageTag or Entry.Tag or "NoTag") == "NoTag" and Entry.RateZone and Entry.RateZone ~= "Normal" then
    AttrConfig = DataMgr.AttrConfig and DataMgr.AttrConfig[Entry.AttrName .. "_" .. Entry.RateZone]
  end
  if not AttrConfig and (Entry.AttrName == "DamageRate" or Entry.AttrName == "DamagedRate") and Entry.IndividualRateZone == nil and (Entry.DamageTag or Entry.Tag or "NoTag") == "NoTag" and (Entry.RateZone or "Normal") == "Normal" then
    AttrConfig = DataMgr.AttrConfig and DataMgr.AttrConfig[Entry.AttrName]
  end
  return DisplayKey, AttrConfig
end

function M.DamageRateBaseName(ResolvedName)
  if type(ResolvedName) ~= "string" then
    return nil
  end
  if "DamagedRate" == ResolvedName or string.sub(ResolvedName, 1, 12) == "DamagedRate_" then
    return "DamagedRate"
  end
  if "DamageRate" == ResolvedName or string.sub(ResolvedName, 1, 11) == "DamageRate_" then
    return "DamageRate"
  end
  return nil
end

function M.DisplayConfigForResolvedAttr(ResolvedName)
  local Base = M.DamageRateBaseName(ResolvedName)
  if not Base or ResolvedName == Base then
    return DataMgr.AttrConfig and DataMgr.AttrConfig[ResolvedName]
  end
  local Rest = string.sub(ResolvedName, #Base + 2)
  local Tag, Zone = string.match(Rest, "^([^_]+)_(.+)$")
  local Entry = {
    AttrName = Base,
    DamageTag = Tag or "NoTag",
    RateZone = Zone
  }
  if Zone and string.find(Zone, "DNASeasonAffix:", 1, true) then
    Entry.IndividualRateZone = 1
    Entry.RateZone = nil
  end
  local _, AttrConfig = ResolveDisplayAttrConfig(Entry, ResolvedName)
  return AttrConfig
end

local function FormatAffixNumberText(ValueText)
  if CommonConst.SystemLanguage == CommonConst.SystemLanguages.FR then
    return CommonUtils.FormatNumInFrench(ValueText)
  end
  local IntegerText, FractionText = string.match(ValueText, "^(-?%d+)%.?(%d*)$")
  if not IntegerText then
    return ValueText
  end
  local Count
  repeat
    IntegerText, Count = string.gsub(IntegerText, "^(-?%d+)(%d%d%d)", "%1,%2")
  until 0 == Count
  return IntegerText .. ("" ~= FractionText and "." .. FractionText or "")
end

local function FormatAffixRoundedNumber(Value)
  local Integer = math.floor(Value)
  local Fraction = Value - Integer
  local ValueText = tostring(Integer + (Fraction + 1.0E-6 >= 0.5 and 0.5 or 0))
  return FormatAffixNumberText(ValueText)
end

local function FormatAffixFineNumber(Value)
  local ValueText = string.format("%.2f", Value)
  ValueText = string.gsub(ValueText, "0+$", "")
  ValueText = string.gsub(ValueText, "%.$", "")
  return FormatAffixNumberText(ValueText)
end

local function ConvertAffixAttrDisplayValue(Entry, AttrConfig, Value)
  local bNegative = Value < 0
  Value = math.abs(Value)
  local bDamageRate = Entry.AttrName == "DamageRate" or Entry.AttrName == "DamagedRate"
  local bIsRate = Entry.AddType == "Rate"
  if AttrConfig and AttrConfig.NumCorrect and not bIsRate then
    Value = Value * AttrConfig.NumCorrect
  end
  local bPercent = AttrConfig and (AttrConfig.IsPercent or bIsRate) or bDamageRate
  if bPercent then
    Value = Value * 100
  end
  return bNegative and -Value or Value, bPercent
end

local function FormatAffixAttrUnsignedValue(Entry, AttrConfig, Value, bFinePrecision)
  local DisplayValue, bPercent = ConvertAffixAttrDisplayValue(Entry, AttrConfig, Value)
  local AbsValue = math.abs(DisplayValue)
  local ValueText
  if bFinePrecision and bPercent then
    local FineValue = math.floor(AbsValue * 20 + 0.5 + 1.0E-8) / 20
    ValueText = FormatAffixFineNumber(FineValue)
  else
    ValueText = FormatAffixRoundedNumber(AbsValue)
  end
  if bPercent then
    local Percent = CommonConst.SystemLanguage == CommonConst.SystemLanguages.FR and " %" or "%"
    ValueText = ValueText .. Percent
  end
  return ValueText
end

function M.FormatAttrValue(AttrConfig, AttrName, Value, bRate, bFinePrecision)
  local Entry = {
    AttrName = AttrName,
    AddType = bRate and "Rate" or "Value"
  }
  return (Value < 0 and "-" or "") .. FormatAffixAttrUnsignedValue(Entry, AttrConfig, Value, bFinePrecision)
end

local function FormatSignedAffixAttrValue(Entry, AttrConfig, Value, bFinePrecision)
  local ValueText = M.FormatAttrValue(AttrConfig, Entry.AttrName, Value, Entry.AddType == "Rate", bFinePrecision)
  return Value < 0 and ValueText or "+" .. ValueText
end

local function FormatAffixAttrRangeValue(Entry, AttrConfig, MinValue, MaxValue, bAdaptivePrecision)
  local MinDisplayValue, bMinPercent = ConvertAffixAttrDisplayValue(Entry, AttrConfig, MinValue)
  local MaxDisplayValue, bMaxPercent = ConvertAffixAttrDisplayValue(Entry, AttrConfig, MaxValue)
  
  local function FormatUnsigned(DisplayValue)
    local ValueText = FormatAffixRoundedNumber(math.abs(DisplayValue))
    if bMinPercent then
      local Percent = CommonConst.SystemLanguage == CommonConst.SystemLanguages.FR and " %" or "%"
      ValueText = ValueText .. Percent
    end
    return ValueText
  end
  
  local MinText, MaxText = FormatUnsigned(MinDisplayValue), FormatUnsigned(MaxDisplayValue)
  if bAdaptivePrecision and bMinPercent and bMaxPercent and MinText == MaxText then
    local FineMin, FineMax
    if MinDisplayValue == MaxDisplayValue then
      local Rounded = math.floor(math.abs(MinDisplayValue) * 20 + 0.5 + 1.0E-8) / 20
      if MinDisplayValue < 0 then
        Rounded = -Rounded
      end
      FineMin, FineMax = Rounded, Rounded
    else
      FineMin = math.floor(MinDisplayValue * 20 + 1.0E-8) / 20
      FineMax = math.ceil(MaxDisplayValue * 20 - 1.0E-8) / 20
    end
    
    local function FormatFine(DisplayValue)
      local ValueText = FormatAffixFineNumber(math.abs(DisplayValue))
      local Percent = CommonConst.SystemLanguage == CommonConst.SystemLanguages.FR and " %" or "%"
      return ValueText .. Percent
    end
    
    MinText, MaxText = FormatFine(FineMin), FormatFine(FineMax)
    MinDisplayValue, MaxDisplayValue = FineMin, FineMax
  end
  local MinNumber, MinUnit = string.match(MinText, "^(.*)(%%)$")
  local MaxNumber, MaxUnit = string.match(MaxText, "^(.*)(%%)$")
  if MinNumber and MaxNumber and MinUnit == MaxUnit then
    MinText, MaxText = MinNumber, MaxNumber
  end
  local Unit = MinUnit and MaxUnit and MinUnit == MaxUnit and MinUnit or ""
  local RangeSeparator = "~"
  if MinDisplayValue >= 0 and MaxDisplayValue >= 0 then
    return "+[" .. MinText .. RangeSeparator .. MaxText .. "]" .. Unit
  end
  
  local function FormatSignedRangeValue(DisplayValue, ValueText)
    return (DisplayValue < 0 and "-" or "+") .. ValueText .. Unit
  end
  
  return "[" .. FormatSignedRangeValue(MinDisplayValue, MinText) .. RangeSeparator .. FormatSignedRangeValue(MaxDisplayValue, MaxText) .. "]"
end

local function NeedsFineAffixPrecision(Entry, AttrConfig, MinValue, MaxValue)
  local MinDisplayValue, bMinPercent = ConvertAffixAttrDisplayValue(Entry, AttrConfig, MinValue)
  local MaxDisplayValue, bMaxPercent = ConvertAffixAttrDisplayValue(Entry, AttrConfig, MaxValue)
  return bMinPercent and bMaxPercent and FormatAffixRoundedNumber(math.abs(MinDisplayValue)) == FormatAffixRoundedNumber(math.abs(MaxDisplayValue))
end

function M.FormatEquipmentAffixRangeValueText(AffixRange)
  if not AffixRange or not AffixRange.Row then
    return ""
  end
  if type(AffixRange.Row.AddAttrs) == "table" then
    local Plans = M.PlanEntries(AffixRange.Row, tonumber(AffixRange.AffixId) or 0, 0)
    if not Plans then
      return ""
    end
    local Texts = {}
    for _, Plan in ipairs(Plans) do
      local _, AttrConfig = ResolveDisplayAttrConfig(Plan.Entry, Plan.AttrName)
      local ValueText = FormatAffixAttrRangeValue(Plan.Entry, AttrConfig, AffixRange.MinValue, AffixRange.MaxValue, true)
      Texts[#Texts + 1] = string.gsub(ValueText, "^%+", "")
    end
    return table.concat(Texts, " / ")
  end
  if AffixRange.Row.AddSkillLevel ~= nil then
    local MinValue = CommonUtils.Round(AffixRange.MinValue)
    local MaxValue = CommonUtils.Round(AffixRange.MaxValue)
    local ValueText = FormatAffixAttrRangeValue({AttrName = "SkillLevel", AddType = "Value"}, nil, MinValue, MaxValue, false)
    return string.gsub(ValueText, "^%+", "")
  end
  return ""
end

local function FormatAffixAddAttrs(ResolvedAffix, FormatValue, AffixRange)
  local AffixConfig = ResolvedAffix.Row
  if type(AffixConfig.AddAttrs) ~= "table" then
    return "", "AddAttrs 不是有效的属性配置"
  end
  local Plans, PlanError = M.PlanEntries(AffixConfig, tonumber(ResolvedAffix.AffixId) or 0, 0)
  if not Plans then
    return "", PlanError
  end
  local Result = ResolvedAffix.Result
  if nil == Result then
    return "", "MissingInlayAffixValue"
  end
  local Texts = {}
  for _, Plan in ipairs(Plans) do
    local DisplayKey, AttrConfig = ResolveDisplayAttrConfig(Plan.Entry, Plan.AttrName)
    local AttrName = GetLocalizedText(AttrConfig and AttrConfig.Name)
    if "" == AttrName then
      AttrName = DisplayKey
    end
    local bFinePrecision = AffixRange and NeedsFineAffixPrecision(Plan.Entry, AttrConfig, AffixRange.MinValue, AffixRange.MaxValue)
    local ValueText = FormatSignedAffixAttrValue(Plan.Entry, AttrConfig, Result.Value, bFinePrecision)
    ValueText = FormatValue and FormatValue(ValueText, ResolvedAffix) or ValueText
    Texts[#Texts + 1] = AttrName .. " " .. ValueText
  end
  return table.concat(Texts, "\n")
end

local function FormatAffixDescValueRange(AffixConfig, MinRollLevel, MaxRollLevel)
  local Text = GetLocalizedText(AffixConfig.AffixDes)
  if "" == Text then
    return ""
  end
  MinRollLevel = MinRollLevel or 1
  MaxRollLevel = MaxRollLevel or tonumber(AffixConfig.TotalValueLevel) or 1
  for Index, DescValue in ipairs(AffixConfig.DescValues or {}) do
    if type(DescValue) == "string" then
      local CastTo
      Text, CastTo = SkillUtils.ReplaceAndChekDescValueCast(Text, Index)
      local MinText = M.FormatDescValue(SkillUtils.CalcSkillDesc(DescValue, MinRollLevel, nil, true), CastTo)
      local MaxText = M.FormatDescValue(SkillUtils.CalcSkillDesc(DescValue, MaxRollLevel, nil, true), CastTo)
      local ValueText = MinText .. "~" .. MaxText
      Text = string.gsub(Text, "#" .. Index, function()
        return (string.gsub(ValueText, "%%%%", "%%"))
      end)
    end
  end
  return Text
end

local function FormatAffixAddAttrsRange(Range)
  local AffixConfig = Range.Row
  if type(AffixConfig.AddAttrs) ~= "table" then
    return "", "AddAttrs 不是有效的属性配置"
  end
  local Plans, PlanError = M.PlanEntries(AffixConfig, tonumber(Range.AffixId) or 0, 0)
  if not Plans then
    return "", PlanError
  end
  local Texts = {}
  for _, Plan in ipairs(Plans) do
    local DisplayKey, AttrConfig = ResolveDisplayAttrConfig(Plan.Entry, Plan.AttrName)
    local AttrName = GetLocalizedText(AttrConfig and AttrConfig.Name)
    if "" == AttrName then
      AttrName = DisplayKey
    end
    local RangeText = FormatAffixAttrRangeValue(Plan.Entry, AttrConfig, Range.MinValue, Range.MaxValue, true)
    Texts[#Texts + 1] = AttrName .. " " .. RangeText
  end
  return table.concat(Texts, "\n")
end

local function FormatAffixEffectText(ResolvedAffix, FormatValue, AffixRange, bUnique)
  if not ResolvedAffix or not ResolvedAffix.Row then
    return ""
  end
  local AffixConfig = ResolvedAffix.Row
  if AffixConfig.AddSkillLevel ~= nil and not bUnique then
    local ValueText = string.format("%d", CommonUtils.Round(ResolvedAffix.Result.Value))
    ValueText = FormatValue and FormatValue(ValueText, ResolvedAffix) or ValueText
    local AffixDes = AffixConfig.AffixDes and GText(AffixConfig.AffixDes) or ""
    return "" ~= AffixDes and AffixDes .. " +" .. ValueText or "+" .. ValueText
  end
  local Text = FormatAffixDescValues(AffixConfig, ResolvedAffix, FormatValue)
  if nil ~= AffixConfig.AddAttrs then
    local AttrText, Err = FormatAffixAddAttrs(ResolvedAffix, FormatValue, AffixRange)
    if "" ~= AttrText then
      return "" ~= Text and Text .. "\n" .. AttrText or AttrText
    end
    local ErrorText = "Affix " .. tostring(ResolvedAffix.AffixId) .. " Invalid AddAttrs: " .. tostring(Err)
    return "" ~= Text and Text .. "\n" .. ErrorText or ErrorText
  end
  if "" ~= Text then
    return Text
  end
  return "Affix " .. tostring(ResolvedAffix.AffixId) .. " Missing AffixDes"
end

function M.FormatInlayEffectText(InlayAffix)
  return FormatAffixEffectText(InlayAffix)
end

function M.ResolveEquipmentAffix(Equip, Affix, AffixIndex)
  if type(Equip) ~= "table" then
    return nil, "InvalidEquip"
  end
  local AffixId = Affix and tonumber(Affix.AffixId)
  if not AffixId or AffixId <= 0 then
    return nil, "InvalidAffix"
  end
  local Row = DataMgr.DNASeasonEquipAffix and DataMgr.DNASeasonEquipAffix[AffixId]
  if not Row then
    return nil, "MissingAffixConfig"
  end
  local IsAncient = Affix.IsAncient == true or true == Affix.bAncient
  local bPassiveDescriptionOnly = Row.PassiveEffectID ~= nil and nil == Row.MinValue and nil == Row.MaxValue and nil == Row.AddAttrs
  if bPassiveDescriptionOnly then
    return {
      Row = Row,
      AffixId = AffixId,
      RollLevel = Affix.RollLevel,
      IsAncient = IsAncient,
      Result = nil,
      bPassiveDescriptionOnly = true
    }
  end
  local Result, Error = M.CalcValue(Row, Affix.RollLevel, IsAncient, Equip.MasterworkLevel, AffixIndex == tonumber(Equip.FinalMasterworkAffixIdIndex))
  if not Result then
    return nil, Error
  end
  return {
    Row = Row,
    AffixId = AffixId,
    RollLevel = Affix.RollLevel,
    IsAncient = IsAncient,
    Result = Result
  }
end

function M.FormatEquipmentAffixEffectText(EquipAffix, FormatValue, AffixRange, bUnique)
  return FormatAffixEffectText(EquipAffix, FormatValue, AffixRange, bUnique)
end

function M.ResolveEquipmentAffixRange(AffixId)
  if type(AffixId) ~= "number" or AffixId <= 0 then
    return nil, "InvalidAffixId"
  end
  local Row = DataMgr.DNASeasonEquipAffix and DataMgr.DNASeasonEquipAffix[AffixId]
  if not Row then
    return nil, "MissingAffixConfig"
  end
  if "number" ~= type(Row.MinValue) or "number" ~= type(Row.MaxValue) then
    return nil, "MissingAffixValueRange"
  end
  return {
    Row = Row,
    AffixId = AffixId,
    MinValue = Row.MinValue,
    MaxValue = Row.MaxValue,
    bFixed = Row.MinValue == Row.MaxValue
  }
end

function M.ResolveEquipmentAffixPowerRange(AffixId, EquipBaseScore, MasterworkLevel)
  local AffixRange, RangeError = M.ResolveEquipmentAffixRange(AffixId)
  if not AffixRange then
    return nil, RangeError
  end
  if type(EquipBaseScore) ~= "number" or EquipBaseScore <= 0 or EquipBaseScore ~= math.floor(EquipBaseScore) then
    return AffixRange, "InvalidEquipBaseScore"
  end
  local PlanId = AffixRange.Row.PlanId
  if type(PlanId) ~= "number" or PlanId <= 0 or PlanId ~= math.floor(PlanId) then
    return AffixRange, "InvalidAffixPlanId"
  end
  local AffixLevelConfig
  for _, Candidate in pairs(DataMgr.DNASeasonAffixLevel or {}) do
    if type(Candidate) == "table" and Candidate.Power == EquipBaseScore then
      AffixLevelConfig = Candidate
      break
    end
  end
  if not AffixLevelConfig then
    return AffixRange, "MissingAffixLevelConfig"
  end
  local MinRollLevel = AffixLevelConfig.MinValueLevel
  local MaxRollLevel = AffixLevelConfig.MaxValueLevel
  if type(MinRollLevel) == "table" then
    MinRollLevel = MinRollLevel[PlanId]
  end
  if type(MaxRollLevel) == "table" then
    MaxRollLevel = MaxRollLevel[PlanId]
  end
  if type(MinRollLevel) ~= "number" or type(MaxRollLevel) ~= "number" or MinRollLevel <= 0 or MinRollLevel > MaxRollLevel or MinRollLevel ~= math.floor(MinRollLevel) or MaxRollLevel ~= math.floor(MaxRollLevel) then
    return AffixRange, "InvalidAffixRollLevelRange"
  end
  local MinResult, MinError = M.CalcValue(AffixRange.Row, MinRollLevel, false, MasterworkLevel, false)
  if not MinResult then
    return AffixRange, MinError
  end
  local MaxResult, MaxError = M.CalcValue(AffixRange.Row, MaxRollLevel, false, MasterworkLevel, false)
  if not MaxResult then
    return AffixRange, MaxError
  end
  AffixRange.MinValue, AffixRange.MaxValue = MinResult.Value, MaxResult.Value
  AffixRange.MinRollLevel, AffixRange.MaxRollLevel = MinRollLevel, MaxRollLevel
  AffixRange.bFixed = MinResult.Value == MaxResult.Value
  return AffixRange
end

function M.ResolveEquipmentAffixInstanceRange(Equip, Affix, AffixIndex)
  local ResolvedAffix, ResolveError = M.ResolveEquipmentAffix(Equip, Affix, AffixIndex)
  if not ResolvedAffix then
    return nil, ResolveError
  end
  if ResolvedAffix.bPassiveDescriptionOnly then
    return nil, "MissingAffixValueRange"
  end
  local Row = ResolvedAffix.Row
  local MaxRollLevel = tonumber(Row.TotalValueLevel) or 1
  local bFinalMasterwork = AffixIndex == tonumber(Equip.FinalMasterworkAffixIdIndex)
  local MinResult, MinError = M.CalcValue(Row, 1, ResolvedAffix.IsAncient, Equip.MasterworkLevel, bFinalMasterwork)
  if not MinResult then
    return nil, MinError
  end
  local MaxResult, MaxError = M.CalcValue(Row, MaxRollLevel, ResolvedAffix.IsAncient, Equip.MasterworkLevel, bFinalMasterwork)
  if not MaxResult then
    return nil, MaxError
  end
  return {
    Row = Row,
    AffixId = ResolvedAffix.AffixId,
    MinValue = MinResult.Value,
    MaxValue = MaxResult.Value,
    bFixed = MinResult.Value == MaxResult.Value
  }
end

function M.ResolveEquipmentAffixInstancePowerRange(Equip, Affix, AffixIndex)
  local ResolvedAffix, ResolveError = M.ResolveEquipmentAffix(Equip, Affix, AffixIndex)
  if not ResolvedAffix then
    return nil, ResolveError
  end
  if ResolvedAffix.bPassiveDescriptionOnly then
    return nil, "MissingAffixValueRange"
  end
  local PowerRange, PowerError = M.ResolveEquipmentAffixPowerRange(ResolvedAffix.AffixId, Equip.EquipBaseScore, Equip.MasterworkLevel)
  if not PowerRange then
    return nil, PowerError
  end
  local Row = ResolvedAffix.Row
  local MinRollLevel = PowerRange.MinRollLevel or 1
  local MaxRollLevel = PowerRange.MaxRollLevel or tonumber(Row.TotalValueLevel) or 1
  local bFinalMasterwork = AffixIndex == tonumber(Equip.FinalMasterworkAffixIdIndex)
  local MinResult, MinError = M.CalcValue(Row, MinRollLevel, ResolvedAffix.IsAncient, Equip.MasterworkLevel, bFinalMasterwork)
  if not MinResult then
    return nil, MinError
  end
  local MaxResult, MaxError = M.CalcValue(Row, MaxRollLevel, ResolvedAffix.IsAncient, Equip.MasterworkLevel, bFinalMasterwork)
  if not MaxResult then
    return nil, MaxError
  end
  return {
    Row = Row,
    AffixId = ResolvedAffix.AffixId,
    MinValue = MinResult.Value,
    MaxValue = MaxResult.Value,
    MinRollLevel = MinRollLevel,
    MaxRollLevel = MaxRollLevel,
    bFixed = MinResult.Value == MaxResult.Value,
    bAncient = ResolvedAffix.IsAncient,
    bFinalMasterwork = bFinalMasterwork,
    PowerRangeError = PowerError
  }
end

function M.FormatEquipmentAffixRangeText(AffixRange)
  if not AffixRange or not AffixRange.Row then
    return ""
  end
  local AffixConfig = AffixRange.Row
  if AffixConfig.AddSkillLevel ~= nil then
    local ValueText = M.FormatEquipmentAffixRangeValueText(AffixRange)
    local AffixDes = AffixConfig.AffixDes and GText(AffixConfig.AffixDes) or ""
    return "" ~= AffixDes and AffixDes .. " " .. ValueText or ValueText
  end
  local Text = FormatAffixDescValueRange(AffixConfig, AffixRange.MinRollLevel, AffixRange.MaxRollLevel)
  if nil ~= AffixConfig.AddAttrs then
    local AttrText, Err = FormatAffixAddAttrsRange(AffixRange)
    if "" ~= AttrText then
      Text = "" ~= Text and Text .. "\n" .. AttrText or AttrText
    else
      local ErrorText = "Affix " .. tostring(AffixRange.AffixId) .. " Invalid AddAttrs: " .. tostring(Err)
      Text = "" ~= Text and Text .. "\n" .. ErrorText or ErrorText
    end
  end
  if "" ~= Text then
    return Text
  end
  return "Affix " .. tostring(AffixRange.AffixId) .. " Missing AffixDes"
end

function M.ModMultiplierOf(Name, Names, Get)
  if "All" ~= Name then
    return Get(Name) or 0
  end
  local Independent = {}
  for _, Key in ipairs(CommonConst.IndependentModMultiplier) do
    Independent[Key] = true
  end
  local Total = 0
  for _, Key in ipairs(Names) do
    if not Independent[Key] then
      Total = Total + (Get(Key) or 0)
    end
  end
  return Total
end

function M.EntryAmount(Entry, Value, Character)
  local Amount, Factors = Value, {}
  if Entry.AllowModMultiplier ~= nil then
    Factors.ModMultiplier = 1 + Character.ModMultiplier(Entry.AllowModMultiplier)
    Amount = Amount * Factors.ModMultiplier
  end
  if nil ~= Entry.AllowSkillIntensity then
    Factors.SkillIntensity = Character.SkillIntensity()
    Amount = Amount * Factors.SkillIntensity
  end
  local Limit = Entry.SupLimitRate or Entry.SupLimitValue
  if nil ~= Limit and Amount > Limit then
    Factors.Limit = Limit
    Amount = Limit
  end
  return Amount, Factors
end

function M.AddToZones(RateValues, AddValues, AttrName, AddType, Amount, CharElement)
  local function AddRate(Name, Zone)
    local Zones = RateValues[Name] or {}
    
    RateValues[Name] = Zones
    Zones[Zone] = (Zones[Zone] or 0) + Amount
  end
  
  if "ATK" == AttrName then
    if "Rate" == AddType then
      for Element in pairs(DataMgr.Attribute) do
        AddRate("ATK_" .. Element, CommonConst.RateIndex.GlobalATK)
      end
    elseif CharElement then
      local Name = "ATK_" .. CharElement
      AddValues[Name] = (AddValues[Name] or 0) + Amount
    end
  elseif "Rate" == AddType then
    AddRate(AttrName, CommonConst.RateIndex.Default)
  else
    AddValues[AttrName] = (AddValues[AttrName] or 0) + Amount
  end
end

return M
