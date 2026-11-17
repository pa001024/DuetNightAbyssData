local CommonConst = require("CommonConst")
local DataUtils = require("Utils.DataUtils")
local DNASeasonUtils = {}
DNASeasonUtils.PopupTempBagFullId = 100448

function DNASeasonUtils.IsDungeonBagForbidden(WorldContext)
  local Context = WorldContext or GWorld and GWorld.GameInstance
  if not IsValid(Context) then
    return false
  end
  local GameState = UE4.UGameplayStatics.GetGameState(Context)
  if not (IsValid(GameState) and GameState.IsInDungeon) or not GameState:IsInDungeon() then
    return false
  end
  local DungeonId = tonumber(GameState.DungeonId)
  if (not DungeonId or 0 == DungeonId) and GWorld and IsValid(GWorld.GameInstance) then
    DungeonId = tonumber(GWorld.GameInstance:GetCurrentDungeonId())
  end
  local DungeonData = DungeonId and DataMgr.Dungeon and DataMgr.Dungeon[DungeonId]
  local NoBag = DungeonData and DungeonData.FbdRule and DungeonData.FbdRule.NoBag
  return 1 == NoBag or true == NoBag
end

function DNASeasonUtils.IsDNASeasonDungeon(DungeonId)
  return DataUtils.IsSeasonDungeon(DungeonId)
end

function DNASeasonUtils.IsTempBackpackHasItem()
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not Avatar.DNASeason then
    return false
  end
  local ItemModule = Avatar.DNASeason.DNASeasonItemModule
  if not ItemModule then
    return false
  end
  for _ in pairs(ItemModule.TemporaryBag or {}) do
    return true
  end
  return false
end

function DNASeasonUtils.GetDNASeasonResourceNum(ResourceId, Avatar)
  if not ResourceId then
    return 0
  end
  Avatar = Avatar or GWorld:GetAvatar()
  if not Avatar then
    return 0
  end
  local SeasonResource = DataMgr.DNASeasonResource and DataMgr.DNASeasonResource[ResourceId]
  local ItemModule = Avatar.DNASeason and Avatar.DNASeason.DNASeasonItemModule
  if SeasonResource and SeasonResource.BagTabId and ItemModule then
    return ItemModule:GetDNASeasonResourceItemCount(ResourceId)
  end
  return Avatar:GetResourceNum(ResourceId) or 0
end

function DNASeasonUtils.GetCurrentTierId()
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not Avatar.DNASeason then
    return CommonConst.DNASeasonDefaultTierId
  end
  return Avatar.DNASeason.CurrentTierId or CommonConst.DNASeasonDefaultTierId
end

function DNASeasonUtils.GetTierDisplayName(TierId)
  local TierConfig = TierId and DataMgr.DNASeasonTier and DataMgr.DNASeasonTier[TierId] or nil
  if type(TierConfig) ~= "table" then
    return nil
  end
  local NameKey = TierConfig.Name
  local NameText = type(NameKey) == "string" and "" ~= NameKey and GText and GText(NameKey) or nil
  local TierNumText = "string" == type(TierConfig.NameTier) and "" ~= TierConfig.NameTier and TierConfig.NameTier or nil
  if not NameText and not TierNumText then
    return nil
  end
  if NameText and TierNumText then
    return string.format("%s %s", NameText, TierNumText)
  end
  return NameText or TierNumText
end

function DNASeasonUtils.GetTierDifficultyText(TierId)
  local DisplayName = DNASeasonUtils.GetTierDisplayName(TierId)
  if DisplayName then
    return DisplayName
  end
  local Format = GText and GText("UI_NestBoss_Difficulty") or "UI_NestBoss_Difficulty"
  return string.format(Format, tostring(TierId or ""))
end

DNASeasonUtils.NestBossBoxKeyCost = 1

function DNASeasonUtils.GetNestBossKeyId(DungeonId)
  local Config = DataMgr.NestBossConfig and DataMgr.NestBossConfig[DungeonId]
  return Config and Config.KeyID
end

function DNASeasonUtils.GetNestBossKeyNum(DungeonId)
  local KeyId = DNASeasonUtils.GetNestBossKeyId(DungeonId)
  if not KeyId then
    return 0
  end
  return DNASeasonUtils.GetDNASeasonResourceNum(KeyId)
end

local NestBossChestKeyIdMap

function DNASeasonUtils.GetNestBossChestKeyInfo(ChestUnitId)
  if not ChestUnitId then
    return nil
  end
  local ChestInfoTable = DataMgr.NestBossChestInfo
  if not ChestInfoTable then
    return nil
  end
  if not NestBossChestKeyIdMap then
    NestBossChestKeyIdMap = {}
    for _, Info in pairs(ChestInfoTable) do
      if Info.ChestUnitId and Info.KeyId then
        NestBossChestKeyIdMap[Info.ChestUnitId] = Info.KeyId
      end
    end
  end
  local KeyId = NestBossChestKeyIdMap[ChestUnitId]
  if not KeyId then
    return nil
  end
  return KeyId, DNASeasonUtils.NestBossBoxKeyCost
end

function DNASeasonUtils.GetNestBossRewardViewId(DungeonId, TierId)
  local Config = DataMgr.NestBossConfig and DataMgr.NestBossConfig[DungeonId]
  local RuleId = Config and Config.SeasonDifficulty
  if not RuleId then
    return nil
  end
  local Group = DataMgr.CommissionsTierRule and DataMgr.CommissionsTierRule[RuleId]
  local Rule = Group and Group[TierId or DNASeasonUtils.GetCurrentTierId()]
  return Rule and Rule.DungeonRewardView
end

function DNASeasonUtils.GetSeasonDungeonRewardIds(DungeonId)
  if not DNASeasonUtils.IsDNASeasonDungeon(DungeonId) then
    return nil
  end
  local Avatar = GWorld:GetAvatar()
  local Run = Avatar and Avatar.SeasonDungeonRun
  local RuleId = Run and Run.CommissionsTierRuleId
  if not RuleId then
    local Commission = DataMgr.DNASeasonCommissions and DataMgr.DNASeasonCommissions[DungeonId]
    RuleId = Commission and Commission.CommissionsRuleId
  end
  if not RuleId then
    local Config = DataMgr.NestBossConfig and DataMgr.NestBossConfig[DungeonId]
    RuleId = Config and Config.SeasonDifficulty
  end
  if not RuleId then
    return nil
  end
  local TierId = DNASeasonUtils.GetTeamLeaderDifficulty()
  local Rule = DataUtils.GetSeasonDungeonRuleConfig(DungeonId, RuleId, TierId)
  local RewardIds = Rule and Rule.DungeonReward
  if not RewardIds or 0 == #RewardIds then
    return nil
  end
  return RewardIds
end

function DNASeasonUtils.GetTeamLeaderDifficulty()
  local Avatar = GWorld:GetAvatar()
  local Run = Avatar and Avatar.SeasonDungeonRun
  local TierId = Run and Run.TierId
  if type(TierId) ~= "number" or TierId <= 0 then
    return CommonConst.DNASeasonDefaultTierId
  end
  return TierId
end

local function IsFinite(Value)
  return type(Value) == "number" and Value == Value and Value > -math.huge and Value < math.huge
end

local function ResolveTalentValue(AttrData, Field, TalentId, Level)
  local Raw = AttrData[Field]
  local Value
  if type(Raw) == "number" then
    Value = Raw + (AttrData.LevelGrow or 0) * Level
  else
    local SkillUtils = require("Utils.SkillUtils")
    Value = SkillUtils.GrowProxyBySkillLevel(CommonConst.DNASeasonTalentGrowType, TalentId, Level, AttrData)[Field]
  end
  if IsFinite(Value) then
    return Value
  end
  return nil, string.format("TalentList[%s] level %s: invalid or missing %s value %s", TalentId, Level, Field, tostring(Raw))
end

function DNASeasonUtils.GetTalentAttributeIdentity(AttrData, Sources)
  local Name, AttrType = AttrData.AttrName, AttrData.Type
  local Types = Sources and Sources.AttributeType
  if "DamageRate" == Name or "DamagedRate" == Name then
    local Tag, Zone = AttrData.DamageTag or AttrData.Tag or "NoTag", AttrData.RateZone or "Normal"
    return Name .. "_" .. tostring(Tag) .. "_" .. tostring(Zone), nil, Tag, Zone
  end
  if nil == AttrType and Types and Types[Name] then
    AttrType = "Normal"
  end
  if nil ~= AttrType then
    if type(AttrType) ~= "string" or "" == AttrType then
      return nil
    end
    return Name .. "_" .. AttrType, AttrType
  end
  return Name
end

function DNASeasonUtils.GetTalentAttributeBonuses(Avatar)
  local Result = {}
  if not (Avatar and Avatar.DNASeason and Avatar.DNASeasonSeasonId) or Avatar.DNASeasonSeasonId <= 0 then
    return Result
  end
  for TalentId, Level in pairs(Avatar.DNASeason.TalentLevels) do
    local Info = DataMgr.TalentList[TalentId]
    if not (Info and IsFinite(Level)) or Level < 1 or Level ~= math.floor(Level) or Level > (Info.TalentLevelMax or 1) then
      return nil, string.format("TalentList[%s]: invalid saved talent level %s", TalentId, tostring(Level))
    end
    local Index = 0
    while Info.AddAttrs and Info.AddAttrs[Index] ~= nil do
      local AttrData = Info.AddAttrs[Index]
      local UnlockLevel = (0 ~= Index or not 1) and Info.LevelUnlock and Info.LevelUnlock[Index]
      if AttrData then
        if not IsFinite(UnlockLevel) or UnlockLevel < 1 or UnlockLevel ~= math.floor(UnlockLevel) then
          return nil, string.format("TalentList[%s]: missing effect unlock level %s", TalentId, Index)
        end
        if Level >= UnlockLevel then
          if type(AttrData) ~= "table" or "string" ~= type(AttrData.AttrName) or AttrData.AttrName == "" or nil == AttrData.Rate and nil == AttrData.Value then
            return nil, string.format("TalentList[%s]: invalid AddAttrs_%s", TalentId, Index)
          end
          local Key, AttrType, Tag, Zone = DNASeasonUtils.GetTalentAttributeIdentity(AttrData, DataMgr)
          if not Key then
            return nil, string.format("TalentList[%s]: invalid attribute type", TalentId)
          end
          local Attr = Result[Key] or {}
          if Key ~= AttrData.AttrName then
            Attr.BaseAttrId, Attr.AttrType, Attr.Tag, Attr.RateZone = AttrData.AttrName, AttrType, Tag, Zone
          end
          for _, Field in ipairs({"Rate", "Value"}) do
            if nil ~= AttrData[Field] then
              local Value, Err = ResolveTalentValue(AttrData, Field, TalentId, Level)
              if nil == Value then
                return nil, Err
              end
              local Sum = (Attr[Field] or 0.0) + Value
              if not IsFinite(Sum) then
                return nil, "Talent attribute sum overflow"
              end
              Attr[Field] = Sum
            end
          end
          Result[Key] = Attr
        end
      end
      Index = Index + 1
    end
  end
  return Result
end

function DNASeasonUtils.CalcDNASeasonTalentAttrs(TalentLevels)
  local Result = {
    Levels = {},
    Effects = {}
  }
  local TalentIds = {}
  for TalentId, Level in pairs(TalentLevels) do
    Result.Levels[TalentId] = Level
    TalentIds[#TalentIds + 1] = TalentId
  end
  table.sort(TalentIds)
  for _, TalentId in ipairs(TalentIds) do
    local Level = TalentLevels[TalentId]
    local Info = DataMgr.TalentList[TalentId]
    if not Info then
      print(string.format("[DNASeasonTalent] 节点表里没有天赋节点 %s，跳过", tostring(TalentId)))
    end
    local Index = 0
    while Info and Info.AddAttrs and Info.AddAttrs[Index] ~= nil do
      local AttrData = Info.AddAttrs[Index]
      local UnlockLevel = (0 ~= Index or not 1) and Info.LevelUnlock and Info.LevelUnlock[Index]
      if IsFinite(UnlockLevel) and Level >= UnlockLevel then
        local UniqueName = table.concat({
          "DNASeasonTalent:[",
          TalentId,
          "]AddAttrs_",
          Index
        })
        local AttrName = AvatarUtils:GetAttrNameFromAttrData(AttrData, UniqueName)
        local Effect = {
          TalentId = TalentId,
          Index = Index,
          RateValues = {},
          AddValues = {}
        }
        for _, Field in ipairs({"Rate", "Value"}) do
          if nil ~= AttrData[Field] then
            local Value, Err = ResolveTalentValue(AttrData, Field, TalentId, Level)
            if nil == Value then
              print("[DNASeasonTalent] " .. Err)
            elseif "Rate" == Field and "ATK" == AttrName then
              for Element in pairs(DataMgr.Attribute) do
                Effect.RateValues["ATK_" .. Element] = {
                  [CommonConst.RateIndex.GlobalATK] = Value
                }
              end
            elseif "Rate" == Field then
              Effect.RateValues[AttrName] = {
                [CommonConst.RateIndex.Default] = Value
              }
            elseif "ATK" == AttrName then
              print(string.format("[DNASeasonTalent] %s：ATK 只能用 Rate（同魔之楔），这条跳过", UniqueName))
            else
              Effect.AddValues[AttrName] = Value
            end
          end
        end
        if next(Effect.RateValues) or next(Effect.AddValues) then
          Result.Effects[#Result.Effects + 1] = Effect
        end
      end
      Index = Index + 1
    end
  end
  return Result
end

function DNASeasonUtils.DumpDNASeasonTalentAttrs(Avatar)
  local Ok, Result = pcall(function()
    local Levels = {}
    if Avatar and Avatar.DNASeason and Avatar.DNASeasonSeasonId and Avatar.DNASeasonSeasonId > 0 then
      for TalentId, Level in pairs(Avatar.DNASeason.TalentLevels or {}) do
        if Level > 0 then
          Levels[TalentId] = Level
        end
      end
    end
    return DNASeasonUtils.CalcDNASeasonTalentAttrs(Levels)
  end)
  if not Ok then
    print("[DNASeasonTalent] dump：算赛季天赋属性出错，按没有天赋处理：" .. tostring(Result))
    return {
      Levels = {},
      Effects = {}
    }
  end
  return Result
end

DNASeasonUtils.DNASeasonAttrPosition = {
  Main = 0,
  AssistGroup1 = 1,
  AssistGroup2 = 2
}

local function CopyTable(Source)
  local Copy = {}
  for Key, Value in pairs(Source or {}) do
    Copy[Key] = Value
  end
  return Copy
end

local function MergeZones(IntoRates, IntoAdds, Rates, Adds)
  for AttrName, Zones in pairs(Rates) do
    local Target = IntoRates[AttrName] or {}
    IntoRates[AttrName] = Target
    for Zone, Rate in pairs(Zones) do
      Target[Zone] = (Target[Zone] or 0) + Rate
    end
  end
  for AttrName, Value in pairs(Adds) do
    IntoAdds[AttrName] = (IntoAdds[AttrName] or 0) + Value
  end
end

local function DiffValues(After, Before)
  local Result = {}
  for AttrName, Value in pairs(After) do
    local Old = Before[AttrName] or 0
    if type(Value) == "number" and type(Old) == "number" and Value ~= Old then
      Result[AttrName] = Value - Old
    end
  end
  return Result
end

local function CollectEquipLayer(Avatar, Position, Character, CharElement, Out)
  local AffixDumpUtils = require("BluePrints.Client.DNASeasonAffixDumpUtils")
  local ValueUtils = require("BluePrints.Combat.DNASeason.DNASeasonAffixValueUtils")
  local PhantomIndex = Position ~= DNASeasonUtils.DNASeasonAttrPosition.Main and Position or nil
  for AffixSeq, Affix in ipairs(AffixDumpUtils.CollectAffixes(Avatar, PhantomIndex)) do
    local Row = DataMgr.DNASeasonEquipAffix[Affix.AffixId]
    if Row and type(Row.AddAttrs) == "table" then
      local Plans, PlanError = ValueUtils.PlanEntries(Row, Affix.AffixId, AffixSeq)
      local Result, CalcError = ValueUtils.CalcValue(Row, Affix.RollLevel, Affix.IsAncient, Affix.MasterworkLevel, Affix.IsFinalMasterwork)
      if not Plans or not Result then
        print(string.format("[DNASeasonAttrs] 词缀 %d 的附加属性不算：%s", Affix.AffixId, tostring(PlanError or CalcError)))
      else
        for _, Plan in ipairs(Plans) do
          local AttrName, AddType = Plan.AttrName, Plan.Entry.AddType
          local Amount = ValueUtils.EntryAmount(Plan.Entry, Result.Value, Character)
          local Bonus = Out.EquipBonus[AttrName] or {}
          Out.EquipBonus[AttrName] = Bonus
          Bonus[AddType] = (Bonus[AddType] or 0) + Amount
          Out.Sources[#Out.Sources + 1] = {
            Layer = "Equip",
            ItemUid = Affix.Source,
            AffixId = Affix.AffixId,
            Index = Plan.Index,
            AttrName = AttrName,
            AddType = AddType,
            Amount = Amount
          }
          ValueUtils.AddToZones(Out.Rates, Out.Adds, AttrName, AddType, Amount, CharElement)
          local Zone = "Value" == AddType and string.match(AttrName, "^DamagedRate_[^_]+_(.+)$")
          if Zone then
            Out.DamagedRates[Zone] = (Out.DamagedRates[Zone] or 0) + Amount
          end
        end
      end
    end
  end
end

function DNASeasonUtils.GetDNASeasonAttrs(Avatar, Position, Layers, Loadout)
  local ValueUtils = require("BluePrints.Combat.DNASeason.DNASeasonAffixValueUtils")
  local Out = {
    EquipBonus = {},
    Sources = {},
    DamagedRates = {},
    Rates = {},
    Adds = {}
  }
  local Char = Layers.Native and Loadout and Loadout.Char
  local Dump, BaseValues, Rates, Adds, Current
  if Char then
    local Info = {
      Char = Char,
      MeleeWeapon = Loadout.MeleeWeapon,
      RangedWeapon = Loadout.RangedWeapon
    }
    if Loadout.ModSuit then
      Info.ModSuit = Loadout.ModSuit
      require("BluePrints.Client.AvatarUtils"):InitModInfo(Avatar, Info, Char)
      Dump = Char:DumpBattleAttr(Avatar, Info)
    else
      Dump = Char:DumpDefaultBattleAttr(Avatar, Info)
    end
    BaseValues = Char:CalcBaseValue(Dump.CardValues, Dump.CardLevelValues)
    Rates, Adds = {}, CopyTable(Dump.ModAddValues)
    for AttrName, Zones in pairs(Dump.ModRateValues) do
      Rates[AttrName] = CopyTable(Zones)
    end
    Current = Dump.TotalValues
    Out.Values, Out.Layers = Current, {
      Native = CopyTable(Current)
    }
  end
  
  local function AddLayer(Name, LayerRates, LayerAdds)
    if not Char then
      return
    end
    MergeZones(Rates, Adds, LayerRates, LayerAdds)
    local After = Char:CalcTotalValue(CopyTable(Dump.CardValues), BaseValues, Rates, Adds)
    Out.Layers[Name] = DiffValues(After, Current)
    Current, Out.Values = After, After
  end
  
  if Layers.Talent and Position == DNASeasonUtils.DNASeasonAttrPosition.Main then
    local TalentRates, TalentAdds = {}, {}
    for _, Effect in ipairs(DNASeasonUtils.DumpDNASeasonTalentAttrs(Avatar).Effects) do
      MergeZones(TalentRates, TalentAdds, Effect.RateValues, Effect.AddValues)
      Out.Sources[#Out.Sources + 1] = {
        Layer = "Talent",
        TalentId = Effect.TalentId,
        Index = Effect.Index,
        RateValues = Effect.RateValues,
        AddValues = Effect.AddValues
      }
    end
    AddLayer("Talent", TalentRates, TalentAdds)
  end
  if Layers.Equip then
    local Multipliers = Dump and Dump.ModMultiplier or {}
    local Names = {}
    for Name in pairs(Multipliers) do
      Names[#Names + 1] = Name
    end
    table.sort(Names)
    local Character = {
      ModMultiplier = function(Name)
        return ValueUtils.ModMultiplierOf(Name, Names, function(Key)
          return Multipliers[Key]
        end)
      end,
      SkillIntensity = function()
        return Current and Current.SkillIntensity or 1
      end
    }
    local CharElement = Char and Char:BattleData().Attribute
    CollectEquipLayer(Avatar, Position, Character, CharElement, Out)
    AddLayer("Equip", Out.Rates, Out.Adds)
  end
  Out.Rates, Out.Adds = nil, nil
  return Out
end

function DNASeasonUtils.CalcDNASeasonPower(Values, DamagedRates)
  local MaxHp, MaxES, DEF = Values.MaxHp or 0, Values.MaxES or 0, Values.DEF or 0
  local DefenceReduce = DEF + 300 > 0 and DEF / (DEF + 300) or 0
  local EHP = MaxES + MaxHp / (1 - DefenceReduce)
  local Taken = 1
  for _, Rate in pairs(DamagedRates or {}) do
    Taken = Taken * math.max(0, 1 + Rate)
  end
  if Taken <= 0 then
    return nil
  end
  return EHP / Taken
end

return DNASeasonUtils
