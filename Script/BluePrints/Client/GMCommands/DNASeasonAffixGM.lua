if not UE4 or UE4.URuntimeCommonFunctionLibrary.IsDistribution() then
  return {}
end
local DNASeasonAffixGM = {}
local GMSourceIndex = 0

local function GetTarget(self, Eid)
  if Eid and "-" ~= Eid and 0 ~= tonumber(Eid) then
    return Battle(self.Player):GetEntity(tonumber(Eid))
  end
  return self.Player
end

local function ParseFlag(Text, Name)
  if nil == Text then
    return false
  end
  local Lowered = string.lower(tostring(Text))
  if "1" == Lowered or "true" == Lowered then
    return true
  elseif "0" == Lowered or "false" == Lowered then
    return false
  end
  error(Name .. "要填 0 或 1")
end

function DNASeasonAffixGM:DNASeasonAffix(AffixId, AffixLevel, Eid, Ancient, MasterworkLevel, FinalMasterwork)
  AffixId = tonumber(AffixId)
  assert(AffixId, "AffixId要填数字")
  if nil ~= AffixLevel then
    AffixLevel = tonumber(AffixLevel)
  else
    AffixLevel = 1
  end
  assert(AffixLevel and AffixLevel > 0 and AffixLevel == math.floor(AffixLevel), "词缀等级要填大于 0 的整数")
  local bAncient = ParseFlag(Ancient, "太古")
  if nil ~= MasterworkLevel then
    MasterworkLevel = tonumber(MasterworkLevel)
  else
    MasterworkLevel = 0
  end
  assert(MasterworkLevel and MasterworkLevel >= 0 and MasterworkLevel == math.floor(MasterworkLevel), "精造次数要填大于等于 0 的整数")
  local bFinalMasterwork = ParseFlag(FinalMasterwork, "最终精造")
  local Target = GetTarget(self, Eid)
  assert(Target, "找不到目标角色")
  GMSourceIndex = GMSourceIndex + 1
  local Source = "GM_" .. GMSourceIndex
  local bOk = UE4.UDNASeasonAffixLibrary.AddAffix(Target, AffixId, AffixLevel, bAncient, MasterworkLevel, bFinalMasterwork, Source)
  ScreenPrint(string.format("DNASeasonAffix AffixId=%d AffixLevel=%d Ancient=%s MasterworkLevel=%d FinalMasterwork=%s Source=%s %s", AffixId, AffixLevel, tostring(bAncient), MasterworkLevel, tostring(bFinalMasterwork), Source, bOk and "成功" or "失败（看 LogDNASeasonAffix）"))
end

function DNASeasonAffixGM:DNASeasonAffixRemove(AffixId, Source, Eid)
  AffixId = tonumber(AffixId)
  assert(AffixId, "AffixId要填数字")
  assert(Source, "Source要填（添加时打印的，如 GM_1）")
  local Target = GetTarget(self, Eid)
  assert(Target, "找不到目标角色")
  local bOk = UE4.UDNASeasonAffixLibrary.RemoveAffix(Target, AffixId, Source)
  ScreenPrint(string.format("DNASeasonAffixRemove AffixId=%d Source=%s %s", AffixId, Source, bOk and "成功" or "没找到"))
end

function DNASeasonAffixGM:DNASeasonAffixRemoveUid(Uid, Eid)
  Uid = tonumber(Uid)
  assert(Uid, "Uid要填数字（见 gm DNASeasonAffixList）")
  local Target = GetTarget(self, Eid)
  assert(Target, "找不到目标角色")
  local bOk = UE4.UDNASeasonAffixLibrary.RemoveAffixByUid(Target, Uid)
  ScreenPrint(string.format("DNASeasonAffixRemoveUid Uid=%d %s", Uid, bOk and "成功" or "没找到"))
end

function DNASeasonAffixGM:DNASeasonAffixRemoveSource(Source, Eid)
  assert(Source, "Source要填（添加时打印的，如 GM_1）")
  local Target = GetTarget(self, Eid)
  assert(Target, "找不到目标角色")
  local Count = UE4.UDNASeasonAffixLibrary.RemoveAffixesBySource(Target, Source)
  ScreenPrint(string.format("DNASeasonAffixRemoveSource Source=%s 移除了 %d 条", Source, Count))
end

function DNASeasonAffixGM:DNASeasonAffixRemoveAll(Eid)
  local Target = GetTarget(self, Eid)
  assert(Target, "找不到目标角色")
  UE4.UDNASeasonAffixLibrary.RemoveAllAffixes(Target)
  ScreenPrint("DNASeasonAffixRemoveAll 已移除全部词缀")
end

function DNASeasonAffixGM:DNASeasonAffixCheck(AffixId, Eid)
  AffixId = tonumber(AffixId)
  assert(AffixId, "AffixId要填数字")
  local Target = GetTarget(self, Eid)
  assert(Target, "找不到目标角色")
  local bActivated = UE4.UDNASeasonAffixLibrary.IsSeasonAffixActivated(Target, AffixId)
  ScreenPrint(string.format("DNASeasonAffixCheck AffixId=%d %s", AffixId, bActivated and "已激活" or "未激活"))
end

function DNASeasonAffixGM:DNASeasonAffixList(Eid)
  local Target = GetTarget(self, Eid)
  assert(Target, "找不到目标角色")
  local Text = UE4.UDNASeasonAffixLibrary.DescribeAffixes(Target)
  print(Text)
  ScreenPrint(Text)
end

local PerfQueryTimes = 20000
local PerfScale = 3
local PerfScaleRounds = 3
local PerfSlots = 8
local PerfAttrPerSlot = 6
local PerfPriceCount = 24
local PerfChurnTimes = 40
local PerfChurnWindow = 10
local PerfKinds = {
  "Attr",
  "Passive",
  "SkillLevel",
  "Replace"
}
local PerfKindName = {
  Attr = "纯属性",
  Passive = "被动",
  SkillLevel = "技能等级",
  Replace = "替换技能"
}
local PerfSpecialKind = {
  passive = "Passive",
  level = "SkillLevel",
  replace = "Replace"
}
local PerfColumns = {
  Attr = "AddAttrs",
  Passive = "PassiveEffectID",
  SkillLevel = "AddSkillLevel",
  Replace = "ActivateSkills"
}

local function ParsePositive(Text, Default, Name)
  if nil == Text then
    return Default
  end
  local Value = tonumber(Text)
  assert(Value and Value > 0 and Value == math.floor(Value), Name .. "要填大于 0 的整数")
  return Value
end

local function Clock()
  return os.clock() * 1000
end

local function Sum(List)
  local Total = 0
  for _, Value in ipairs(List) do
    Total = Total + Value
  end
  return Total
end

local function Scoped(Name, Func, ...)
  local Insights = UE4.UBlueprintInsightsFunctionLibrary
  Insights.PushCPUEventScope(Name)
  local Ok, Result = pcall(Func, ...)
  Insights.PopCPUEventScope()
  if not Ok then
    error(Result, 0)
  end
  return Result
end

local function BuildList(Ids, Count, Once)
  local List, Used = {}, {}
  local Cursor, Misses = 0, 0
  while Count > #List and Misses < #Ids do
    Cursor = Cursor % #Ids + 1
    local AffixId = Ids[Cursor]
    if Once and Once[AffixId] and Used[AffixId] then
      Misses = Misses + 1
    else
      table.insert(List, AffixId)
      Used[AffixId] = true
      Misses = 0
    end
  end
  return List
end

local function AddList(Target, List, Source)
  local CppLibrary = UE4.UDNASeasonAffixLibrary
  for Index, AffixId in ipairs(List) do
    local bOk = CppLibrary.AddAffix(Target, AffixId, 1 + Index % 8, false, 0, false, Source)
    assert(bOk, "AddAffix 失败（词缀组件没挂？见本文件开头的前提；详情看 LogDNASeasonAffix）")
  end
end

local function RemoveSource(Target, Source, Expected)
  local Removed = UE4.UDNASeasonAffixLibrary.RemoveAffixesBySource(Target, Source)
  assert(Removed == Expected, string.format("移除数量对不上：加了 %d 条，移除了 %d 条（来源 %s）", Expected, Removed, Source))
end

local function CountActivated(Target, Ids)
  local Count = 0
  for _, AffixId in ipairs(Ids) do
    if UE4.UDNASeasonAffixLibrary.IsSeasonAffixActivated(Target, AffixId) then
      Count = Count + 1
    end
  end
  return Count
end

local function RunEquip(Target, List, Rounds)
  local Total = {
    Add = 0,
    Remove = 0,
    AddWorst = 0
  }
  for Round = 1, Rounds do
    local Source = "Perf_Equip_" .. Round
    local T0 = Clock()
    AddList(Target, List, Source)
    local AddMs = Clock() - T0
    T0 = Clock()
    RemoveSource(Target, Source, #List)
    Total.Remove = Total.Remove + Clock() - T0
    Total.Add = Total.Add + AddMs
    Total.AddWorst = math.max(Total.AddWorst, AddMs)
  end
  return Total
end

local function RunSpawn(Target, List, Rounds)
  local CppLibrary = UE4.UDNASeasonAffixLibrary
  local Library = require("BluePrints.Combat.DNASeason.DNASeasonAffixLibrary")
  local Affixes = {}
  for Index, AffixId in ipairs(List) do
    table.insert(Affixes, {
      AffixId = AffixId,
      RollLevel = 1 + Index % 8,
      IsAncient = false,
      MasterworkLevel = 0,
      IsFinalMasterwork = false,
      Source = "Perf_Spawn"
    })
  end
  local Total = {Init = 0, Remove = 0}
  for _ = 1, Rounds do
    local T0 = Clock()
    Library.InitFromDump(Target, Affixes)
    Total.Init = Total.Init + Clock() - T0
    assert(CppLibrary.IsSeasonAffixActivated(Target, Affixes[1].AffixId), "InitFromDump 之后词缀没挂上（词缀组件没挂？见本文件开头的前提）")
    T0 = Clock()
    CppLibrary.RemoveAllAffixes(Target)
    Total.Remove = Total.Remove + Clock() - T0
  end
  return Total
end

local function RunQuery(Target, List)
  local CppLibrary = UE4.UDNASeasonAffixLibrary
  local Source = "Perf_Query"
  AddList(Target, List, Source)
  local Total = {Hit = 0, Miss = 0}
  local T0 = Clock()
  for _ = 1, PerfQueryTimes do
    CppLibrary.IsSeasonAffixActivated(Target, List[1])
  end
  Total.Hit = Clock() - T0
  T0 = Clock()
  for _ = 1, PerfQueryTimes do
    CppLibrary.IsSeasonAffixActivated(Target, 0)
  end
  Total.Miss = Clock() - T0
  RemoveSource(Target, Source, #List)
  return Total
end

local function Ratio(Per, BasePer)
  if BasePer > 0 then
    return string.format("x%.1f", Per / BasePer)
  end
  return "-"
end

local function Report(Lines)
  local Text = table.concat(Lines, "\n")
  print(Text)
  ScreenPrint(Text)
end

local function HasReplacement(Row)
  return type(Row.ActivateSkills) == "table" and next(Row.ActivateSkills) ~= nil
end

local function KindsOf(Row, bReplaceUsable)
  local Kinds = {}
  if type(Row.AddAttrs) == "table" then
    table.insert(Kinds, "Attr")
  end
  if Row.PassiveEffectID ~= nil then
    table.insert(Kinds, "Passive")
  end
  if "table" == type(Row.AddSkillLevel) then
    table.insert(Kinds, "SkillLevel")
  end
  if bReplaceUsable then
    table.insert(Kinds, "Replace")
  end
  return Kinds
end

local function PlanReplacements(Target, Ids)
  local Usable, Skipped, Taken = {}, {}, {}
  for _, AffixId in ipairs(Ids) do
    local Row = DataMgr.DNASeasonEquipAffix[AffixId]
    if HasReplacement(Row) then
      local Configured = 0
      for Key in pairs(Row.ActivateSkills) do
        if "SkillOwner" ~= Key then
          Configured = Configured + 1
        end
      end
      local Froms = {}
      for From in pairs(UE4.UDNASeasonAffixLibrary.ParseActivateSkills(Target, AffixId)) do
        table.insert(Froms, From)
      end
      table.sort(Froms)
      local Reason
      if Configured > #Froms then
        Reason = "有技能类型名在这个角色上解析不出来"
      else
        for _, From in ipairs(Froms) do
          if not Target:GetSkill(From) then
            Reason = string.format("原技能 %d 不在这个角色身上", From)
          elseif Taken[From] then
            Reason = string.format("原技能 %d 已被词缀 %d 替换", From, Taken[From])
          end
          if Reason then
            break
          end
        end
      end
      if Reason then
        table.insert(Skipped, {AffixId = AffixId, Reason = Reason})
      else
        Usable[AffixId] = true
        for _, From in ipairs(Froms) do
          Taken[From] = AffixId
        end
      end
    end
  end
  return Usable, Skipped
end

local function RowView(AffixId, Keep)
  local View = {}
  for Key, Value in pairs(DataMgr.DNASeasonEquipAffix[AffixId]) do
    View[Key] = Value
  end
  for Kind, Column in pairs(PerfColumns) do
    if not Keep[Kind] then
      View[Column] = nil
    end
  end
  return View
end

local function WithRowViews(Views, Func)
  local Library = require("BluePrints.Combat.DNASeason.DNASeasonAffixLibrary")
  local GetRow = Library.GetRow
  
  function Library.GetRow(AffixId)
    return Views[AffixId] or GetRow(AffixId)
  end
  
  local Ok, Err = pcall(Func)
  Library.GetRow = GetRow
  if not Ok then
    error(Err, 0)
  end
end

local function ReplacementLine(Used, Skipped)
  if 0 == #Used and 0 == #Skipped then
    return nil
  end
  local Line = string.format("替换技能：用上 %d 条（%s），同一条同时只挂一次", #Used, #Used > 0 and table.concat(Used, "、") or "无")
  if #Skipped > 0 then
    local SkippedText = {}
    for _, Item in ipairs(Skipped) do
      table.insert(SkippedText, string.format("%d（%s）", Item.AffixId, Item.Reason))
    end
    Line = Line .. string.format("；用不了、压测时去掉替换技能这一列的 %d 条：%s", #Skipped, table.concat(SkippedText, "、"))
  end
  return Line
end

function DNASeasonAffixGM:DNASeasonAffixPerf(Count, Rounds, AffixId, Eid)
  Count = ParsePositive(Count, 40, "数量")
  Rounds = ParsePositive(Rounds, 10, "轮数")
  local Target = GetTarget(self, Eid)
  assert(Target, "找不到目标角色")
  local Ids = {}
  if nil ~= AffixId and "-" ~= AffixId then
    AffixId = tonumber(AffixId)
    assert(AffixId and DataMgr.DNASeasonEquipAffix[AffixId], "AffixId要填词缀表里有的词缀")
    Ids[1] = AffixId
  else
    for Id in pairs(DataMgr.DNASeasonEquipAffix) do
      table.insert(Ids, Id)
    end
    table.sort(Ids)
  end
  assert(#Ids > 0, "词缀表是空的")
  local Usable, Skipped = PlanReplacements(Target, Ids)
  local Views = {}
  for _, Item in ipairs(Skipped) do
    Views[Item.AffixId] = RowView(Item.AffixId, {
      Attr = true,
      Passive = true,
      SkillLevel = true
    })
  end
  local List = BuildList(Ids, Count, Usable)
  local AffixCount = #List
  local ScaleIds = {}
  for _, Id in ipairs(Ids) do
    if not Usable[Id] then
      table.insert(ScaleIds, Id)
    end
  end
  local ScaleBaseList, ScaleList = BuildList(ScaleIds, Count), BuildList(ScaleIds, Count * PerfScale)
  local CppLibrary = UE4.UDNASeasonAffixLibrary
  local Equip, Spawn, Query, ScaleEquip, ScaleSpawn
  CppLibrary.RemoveAllAffixes(Target)
  local Ok, Err = pcall(WithRowViews, Views, function()
    Equip = Scoped("DNASeasonAffixPerf_Equip", RunEquip, Target, List, Rounds)
    Spawn = Scoped("DNASeasonAffixPerf_Spawn", RunSpawn, Target, List, Rounds)
    Query = Scoped("DNASeasonAffixPerf_Query", RunQuery, Target, List)
    if #ScaleList > 0 then
      ScaleEquip = Scoped("DNASeasonAffixPerf_EquipScale", function()
        return {
          Base = RunEquip(Target, ScaleBaseList, PerfScaleRounds),
          Scaled = RunEquip(Target, ScaleList, PerfScaleRounds)
        }
      end)
      ScaleSpawn = Scoped("DNASeasonAffixPerf_SpawnScale", function()
        return {
          Base = RunSpawn(Target, ScaleBaseList, PerfScaleRounds),
          Scaled = RunSpawn(Target, ScaleList, PerfScaleRounds)
        }
      end)
    end
  end)
  CppLibrary.RemoveAllAffixes(Target)
  if not Ok then
    error(Err, 0)
  end
  local Leftover = CountActivated(Target, Ids)
  
  local function Per(Total, RoundCount, Number)
    return Total / RoundCount / Number
  end
  
  local EquipAdd, EquipRemove = Per(Equip.Add, Rounds, AffixCount), Per(Equip.Remove, Rounds, AffixCount)
  local SpawnInit, SpawnRemove = Per(Spawn.Init, Rounds, AffixCount), Per(Spawn.Remove, Rounds, AffixCount)
  local InList = {}
  for _, Id in ipairs(List) do
    InList[Id] = true
  end
  local UsedIds, SkippedInList = {}, {}
  for _, Id in ipairs(Ids) do
    if InList[Id] and Usable[Id] then
      table.insert(UsedIds, Id)
    end
  end
  for _, Item in ipairs(Skipped) do
    if InList[Item.AffixId] then
      table.insert(SkippedInList, Item)
    end
  end
  local Lines = {
    string.format("DNASeasonAffixPerf 数量=%d%s 轮数=%d 词缀种类=%d 编辑器=%s", AffixCount, Count > AffixCount and string.format("（要 %d 条：带替换技能的词缀同一条只挂一次，凑不满）", Count) or "", Rounds, #Ids, tostring(UE4.URuntimeCommonFunctionLibrary.IsInUEEditor()))
  }
  local ReplaceLine = ReplacementLine(UsedIds, SkippedInList)
  if ReplaceLine then
    table.insert(Lines, ReplaceLine)
  end
  table.insert(Lines, string.format("穿脱 x%d：添加 %.2f ms/轮（%.3f ms/条，最慢一轮 %.1f ms）  移除 %.2f ms/轮（%.3f ms/条）", AffixCount, Equip.Add / Rounds, EquipAdd, Equip.AddWorst, Equip.Remove / Rounds, EquipRemove))
  table.insert(Lines, string.format("出生 x%d：InitFromDump %.2f ms/轮（%.3f ms/条）  RemoveAllAffixes %.2f ms/轮（%.3f ms/条）", AffixCount, Spawn.Init / Rounds, SpawnInit, Spawn.Remove / Rounds, SpawnRemove))
  table.insert(Lines, string.format("查询：命中 %.2f 微秒/次  未命中 %.2f 微秒/次（各 %d 次）", Query.Hit * 1000 / PerfQueryTimes, Query.Miss * 1000 / PerfQueryTimes, PerfQueryTimes))
  if ScaleEquip then
    local function ScaleRatio(Result, Key)
      local Before = Per(Result.Base[Key], PerfScaleRounds, #ScaleBaseList)
      
      local After = Per(Result.Scaled[Key], PerfScaleRounds, #ScaleList)
      return After, Ratio(After, Before)
    end
    
    local ScaledEquipAdd, EquipAddRatio = ScaleRatio(ScaleEquip, "Add")
    local ScaledEquipRemove, EquipRemoveRatio = ScaleRatio(ScaleEquip, "Remove")
    local ScaledSpawnInit, SpawnInitRatio = ScaleRatio(ScaleSpawn, "Init")
    local ScaledSpawnRemove, SpawnRemoveRatio = ScaleRatio(ScaleSpawn, "Remove")
    table.insert(Lines, string.format("规模 %d → %d 条（各 %d 轮%s），单条平均耗时 / 放大前：穿脱添加 %.3f ms（%s）  穿脱移除 %.3f ms（%s）  出生 Init %.3f ms（%s）  出生移除 %.3f ms（%s）", #ScaleBaseList, #ScaleList, PerfScaleRounds, #ScaleIds < #Ids and "，不含只能挂一次的替换技能词缀" or "", ScaledEquipAdd, EquipAddRatio, ScaledEquipRemove, EquipRemoveRatio, ScaledSpawnInit, SpawnInitRatio, ScaledSpawnRemove, SpawnRemoveRatio))
  else
    table.insert(Lines, "规模：只有只能挂一次的替换技能词缀，放大不了")
  end
  table.insert(Lines, string.format("收尾后残留词缀：%d 种%s", Leftover, 0 == Leftover and "" or "（异常！）"))
  Report(Lines)
end

local function ClassifyAffixes(Target, SpecialName)
  local Ids = {}
  for AffixId in pairs(DataMgr.DNASeasonEquipAffix) do
    table.insert(Ids, AffixId)
  end
  table.sort(Ids)
  local Usable, Skipped = PlanReplacements(Target, Ids)
  local Pools = {
    Attr = {},
    Passive = {},
    SkillLevel = {},
    Replace = {}
  }
  local Views, Split, Unused = {}, {}, 0
  for _, AffixId in ipairs(Ids) do
    local Row = DataMgr.DNASeasonEquipAffix[AffixId]
    local Kinds = KindsOf(Row, Usable[AffixId])
    if 0 == #Kinds then
      Unused = Unused + 1
    else
      local Kind = Kinds[1]
      if "replace" == SpecialName and Usable[AffixId] then
        Kind = "Replace"
      else
        for _, Candidate in ipairs(Kinds) do
          if #Pools[Candidate] < #Pools[Kind] then
            Kind = Candidate
          end
        end
      end
      table.insert(Pools[Kind], AffixId)
      if #Kinds > 1 then
        table.insert(Split, {AffixId = AffixId, Kind = Kind})
      end
      if #Kinds > 1 or HasReplacement(Row) and "Replace" ~= Kind then
        Views[AffixId] = RowView(AffixId, {
          [Kind] = true
        })
      end
    end
  end
  return Pools, Views, Split, Skipped, Unused
end

local function BuildLayout(Pools, SpecialName)
  assert(#Pools.Attr > 0, "词缀表里没有配了附加属性的词缀，凑不出纯属性")
  local Kinds = {}
  for _, Kind in ipairs({
    "Passive",
    "SkillLevel",
    "Replace"
  }) do
    if ("mix" == SpecialName or PerfSpecialKind[SpecialName] == Kind) and #Pools[Kind] > 0 then
      table.insert(Kinds, Kind)
    end
  end
  assert(#Kinds > 0, "词缀表里没有这一类特殊词缀：" .. SpecialName)
  local Taken, KindCursor = {
    Passive = 0,
    SkillLevel = 0,
    Replace = 0
  }, 0
  
  local function NextSpecial()
    for _ = 1, #Kinds do
      KindCursor = KindCursor % #Kinds + 1
      local Kind = Kinds[KindCursor]
      local Pool = Pools[Kind]
      if "Replace" ~= Kind or Taken.Replace < #Pool then
        Taken[Kind] = Taken[Kind] + 1
        return Pool[(Taken[Kind] - 1) % #Pool + 1]
      end
    end
    return nil
  end
  
  local Layout = {}
  for Slot = 1, PerfSlots do
    local Piece = {}
    for Index = 1, PerfAttrPerSlot do
      Piece[Index] = Pools.Attr[((Slot - 1) * PerfAttrPerSlot + Index - 1) % #Pools.Attr + 1]
    end
    local Special = NextSpecial()
    assert(Special, string.format("替换技能只有 %d 条能用，不够 %d 件各用一条（同一条替换技能同时只能生效一次）", #Pools.Replace, PerfSlots))
    Piece[PerfAttrPerSlot + 1] = Special
    Layout[Slot] = Piece
  end
  return Layout
end

local function RunPieces(Target, Layout, Rounds)
  local Total = {
    Equip = {},
    SwapRemove = {},
    SwapAdd = {},
    Unequip = {},
    SwapWorst = 0
  }
  for Slot = 1, PerfSlots do
    Total.Equip[Slot], Total.SwapRemove[Slot], Total.SwapAdd[Slot], Total.Unequip[Slot] = 0, 0, 0, 0
  end
  for Round = 1, Rounds do
    local Sources = {}
    for Slot = 1, PerfSlots do
      Sources[Slot] = string.format("Perf_Slot%d_R%d", Slot, Round)
      local T0 = Clock()
      AddList(Target, Layout[Slot], Sources[Slot])
      Total.Equip[Slot] = Total.Equip[Slot] + Clock() - T0
    end
    for Slot = 1, PerfSlots do
      local T0 = Clock()
      RemoveSource(Target, Sources[Slot], #Layout[Slot])
      local T1 = Clock()
      Sources[Slot] = string.format("Perf_Swap%d_R%d", Slot, Round)
      AddList(Target, Layout[Slot], Sources[Slot])
      local T2 = Clock()
      Total.SwapRemove[Slot] = Total.SwapRemove[Slot] + T1 - T0
      Total.SwapAdd[Slot] = Total.SwapAdd[Slot] + T2 - T1
      Total.SwapWorst = math.max(Total.SwapWorst, T2 - T0)
    end
    for Slot = 1, PerfSlots do
      local T0 = Clock()
      RemoveSource(Target, Sources[Slot], #Layout[Slot])
      Total.Unequip[Slot] = Total.Unequip[Slot] + Clock() - T0
    end
  end
  return Total
end

local function RunChurn(Target, Layout, Times)
  local Sources, Costs = {}, {}
  for Slot = 1, PerfSlots do
    Sources[Slot] = "Perf_Churn_Slot" .. Slot
    AddList(Target, Layout[Slot], Sources[Slot])
  end
  for Index = 1, Times do
    local Slot = (Index - 1) % PerfSlots + 1
    local NewSource = "Perf_Churn_" .. Index
    local T0 = Clock()
    RemoveSource(Target, Sources[Slot], #Layout[Slot])
    AddList(Target, Layout[Slot], NewSource)
    Costs[Index] = Clock() - T0
    Sources[Slot] = NewSource
  end
  for Slot = 1, PerfSlots do
    RemoveSource(Target, Sources[Slot], #Layout[Slot])
  end
  return Costs
end

local function WindowAverage(Costs, From, To)
  local Total = 0
  for Index = From, To do
    Total = Total + Costs[Index]
  end
  return Total / (To - From + 1)
end

function DNASeasonAffixGM:DNASeasonAffixPerfLoadout(Rounds, Special, Eid)
  Rounds = ParsePositive(Rounds, 10, "轮数")
  local SpecialName = "mix"
  if nil ~= Special and "-" ~= Special then
    SpecialName = string.lower(tostring(Special))
    assert("mix" == SpecialName or PerfSpecialKind[SpecialName], "特殊词缀要填 mix / passive / level / replace")
  end
  local Target = GetTarget(self, Eid)
  assert(Target, "找不到目标角色")
  local Pools, Views, Split, Skipped, Unused = ClassifyAffixes(Target, SpecialName)
  local Layout = BuildLayout(Pools, SpecialName)
  local Flat, AllIds = {}, {}
  for _, Piece in ipairs(Layout) do
    for _, AffixId in ipairs(Piece) do
      table.insert(Flat, AffixId)
    end
  end
  local ReplaceOnce = {}
  for _, Kind in ipairs(PerfKinds) do
    for _, AffixId in ipairs(Pools[Kind]) do
      table.insert(AllIds, AffixId)
      ReplaceOnce[AffixId] = "Replace" == Kind or nil
    end
  end
  local CppLibrary = UE4.UDNASeasonAffixLibrary
  local Warm, Prices, Spawn, Run, Costs = nil, {}
  CppLibrary.RemoveAllAffixes(Target)
  local Ok, Err = pcall(WithRowViews, Views, function()
    Warm = Scoped("DNASeasonAffixPerf_LoadoutWarmup", function()
      return {
        Spawn = RunSpawn(Target, Flat, 1),
        Pieces = RunPieces(Target, Layout, 1)
      }
    end)
    for _, Kind in ipairs(PerfKinds) do
      local Pool = Pools[Kind]
      if #Pool > 0 then
        local PriceList = BuildList(Pool, PerfPriceCount, ReplaceOnce)
        Prices[Kind] = {
          List = PriceList,
          Total = Scoped("DNASeasonAffixPerf_LoadoutPrice_" .. Kind, RunEquip, Target, PriceList, Rounds)
        }
      end
    end
    Spawn = Scoped("DNASeasonAffixPerf_LoadoutSpawn", RunSpawn, Target, Flat, Rounds)
    Run = Scoped("DNASeasonAffixPerf_LoadoutPieces", RunPieces, Target, Layout, Rounds)
    Costs = Scoped("DNASeasonAffixPerf_LoadoutChurn", RunChurn, Target, Layout, PerfChurnTimes)
  end)
  CppLibrary.RemoveAllAffixes(Target)
  if not Ok then
    error(Err, 0)
  end
  local Leftover = CountActivated(Target, AllIds)
  local PerSlot = PerfAttrPerSlot + 1
  local AffixCount = PerfSlots * PerSlot
  local PoolText = {}
  for _, Kind in ipairs(PerfKinds) do
    table.insert(PoolText, string.format("%s %d 种", PerfKindName[Kind], #Pools[Kind]))
  end
  local PoolLine = "词缀池：" .. table.concat(PoolText, " / ")
  if 0 == #Pools.Replace then
    PoolLine = PoolLine .. "（替换技能这一类没测到）"
  end
  if Unused > 0 then
    PoolLine = PoolLine .. string.format("；另有 %d 种没用上（没配局内功能，或只配了这个角色用不了的替换技能）", Unused)
  end
  local SplitText = {}
  for _, Kind in ipairs(PerfKinds) do
    local SplitIds = {}
    for _, Item in ipairs(Split) do
      if Item.Kind == Kind then
        table.insert(SplitIds, Item.AffixId)
      end
    end
    if #SplitIds > 0 then
      table.insert(SplitText, PerfKindName[Kind] .. " " .. table.concat(SplitIds, "、"))
    end
  end
  local PriceText = {}
  for _, Kind in ipairs(PerfKinds) do
    local Price = Prices[Kind]
    if Price then
      table.insert(PriceText, string.format("%s %.3f / %.3f", PerfKindName[Kind], Price.Total.Add / Rounds / #Price.List, Price.Total.Remove / Rounds / #Price.List))
    end
  end
  local WarmPieces = Sum(Warm.Pieces.Equip) + Sum(Warm.Pieces.SwapRemove) + Sum(Warm.Pieces.SwapAdd) + Sum(Warm.Pieces.Unequip)
  local EquipRound = Sum(Run.Equip) / Rounds
  local SwapRemovePer = Sum(Run.SwapRemove) / Rounds / PerfSlots
  local SwapAddPer = Sum(Run.SwapAdd) / Rounds / PerfSlots
  local UnequipRound = Sum(Run.Unequip) / Rounds
  local ChurnFirst = WindowAverage(Costs, 1, PerfChurnWindow)
  local ChurnLast = WindowAverage(Costs, PerfChurnTimes - PerfChurnWindow + 1, PerfChurnTimes)
  local ChurnWorst = 0
  for _, Cost in ipairs(Costs) do
    ChurnWorst = math.max(ChurnWorst, Cost)
  end
  local Lines = {
    string.format("DNASeasonAffixPerfLoadout %d 件 x %d 条 = %d 条（%d 纯属性 + %d 特殊，特殊词缀=%s）轮数=%d 编辑器=%s", PerfSlots, PerSlot, AffixCount, PerfSlots * PerfAttrPerSlot, PerfSlots, SpecialName, Rounds, tostring(UE4.URuntimeCommonFunctionLibrary.IsInUEEditor())),
    PoolLine
  }
  if #Split > 0 then
    table.insert(Lines, string.format("配了多个功能的 %d 条拆成单功能用：%s", #Split, table.concat(SplitText, "；")))
  end
  local ReplaceLine = ReplacementLine(Pools.Replace, Skipped)
  if ReplaceLine then
    table.insert(Lines, ReplaceLine)
  end
  table.insert(Lines, string.format("冷启动（第一次，含加载资源等，不算进下面的数字）：出生 %.1f ms，逐件一轮 %.1f ms", Warm.Spawn.Init, WarmPieces))
  table.insert(Lines, "单价（ms/条，添加 / 移除）：" .. table.concat(PriceText, "  "))
  table.insert(Lines, string.format("出生 x%d：InitFromDump %.2f ms（%.3f ms/条）  销毁 RemoveAllAffixes %.2f ms", AffixCount, Spawn.Init / Rounds, Spawn.Init / Rounds / AffixCount, Spawn.Remove / Rounds))
  table.insert(Lines, string.format("逐件穿上（每件 %d 条逐条加，不批量）：每件 %.2f ms，第 1 件 %.2f → 第 %d 件 %.2f，全套 %.2f ms", PerSlot, EquipRound / PerfSlots, Run.Equip[1] / Rounds, PerfSlots, Run.Equip[PerfSlots] / Rounds, EquipRound))
  table.insert(Lines, string.format("逐件换（身上有其余 %d 条，移除旧的 + 穿回新的）：每件 %.2f ms（移除 %.2f + 穿上 %.2f），最慢一次 %.1f ms", AffixCount - PerSlot, SwapRemovePer + SwapAddPer, SwapRemovePer, SwapAddPer, Run.SwapWorst))
  table.insert(Lines, string.format("逐件卸下：每件 %.2f ms，全套 %.2f ms", UnequipRound / PerfSlots, UnequipRound))
  table.insert(Lines, string.format("反复换装 x%d：前 %d 次平均 %.2f ms，后 %d 次平均 %.2f ms（%s），最慢一次 %.1f ms", PerfChurnTimes, PerfChurnWindow, ChurnFirst, PerfChurnWindow, ChurnLast, Ratio(ChurnLast, ChurnFirst), ChurnWorst))
  table.insert(Lines, string.format("收尾后残留词缀：%d 种%s", Leftover, 0 == Leftover and "" or "（异常！）"))
  Report(Lines)
end

return DNASeasonAffixGM
