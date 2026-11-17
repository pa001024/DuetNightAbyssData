require("UnLua")
local SkillUtils = require("Utils.SkillUtils")
local UpgradeUtils = require("Utils.UpgradeUtils")
local HyperWeaponUtils = require("Utils.HyperWeaponUtils")
local Utils = require("Utils")
local CharCom = require("BluePrints.Client.CustomTypes.Character")
local CharacterCommon = require("BluePrints.Client.CustomTypes.CharacterCommon")
local WeaponCom = require("BluePrints.Client.CustomTypes.Weapon")
local ModCom = require("BluePrints.Client.CustomTypes.Mod")
local PetCom = require("BluePrints.Client.CustomTypes.Pet")
local EMCache = require("EMCache.EMCache")
local M = {}
M.ArmoryMainTabNames = {
  Char = CommonConst.ArmoryTag.Char,
  Melee = CommonConst.ArmoryTag.Melee,
  Ranged = CommonConst.ArmoryTag.Ranged,
  UWeapon = CommonConst.ArmoryTag.UWeapon,
  Pet = CommonConst.ArmoryType.Pet,
  BattleWheel = "BattleWheel",
  Weapon = "Weapon"
}
M.ArmorySubTabNames = {
  Attribute = "Attribute",
  Skill = CommonConst.ArmoryTag.Skill,
  Grade = CommonConst.ArmoryTag.Grade,
  HyperGrade = CommonConst.ArmoryTag.HyperGrade,
  Appearance = "Appearance",
  Files = "Files",
  Entry = "Entry",
  WeaponMastery = "WeaponMastery"
}
M.ArmorySubPageName = {
  Mod = "Mod",
  LevelUp = "LevelUp",
  SkillDetail = "SkillDetail",
  Skin = "Skin",
  Files = "Files",
  Grade = "Grade",
  PetMix = "PetMix",
  PetEnhance = "PetEnhance"
}
M.FilesTabType = {"CharVoice", "Record"}
M.ModSuitName = {
  "UI_MOD_PLAN1",
  "UI_MOD_PLAN2",
  "UI_MOD_PLAN3"
}
M.PreviewTargetStates = {
  Prime = 0,
  Max = 1,
  Custom = 2
}
M.AutoAssistReddotNodeName = {
  SquadEntranceNew = "ArmorySquadAutoAssistEntranceNew",
  AutoAssistEntryNew = "ArmorySquadAutoAssistEntryNew"
}

function M:NewCharOrWeaponItemContent(Target, Type, Tag, bNotReddot, ReddotFrom)
  local Obj = NewObject(UIUtils.GetCommonItemContentClass())
  rawset(Obj, "Uuid", Target.Uuid)
  rawset(Obj, "Type", Type)
  rawset(Obj, "ItemType", Type)
  rawset(Obj, "Tag", Tag)
  rawset(Obj, "UnitId", Target[Type .. "Id"])
  rawset(Obj, "UnitName", GText(Target[Type .. "Name"]))
  rawset(Obj, "Rarity", Target[Type .. "Rarity"])
  rawset(Obj, "Icon", Target:Data().Icon)
  rawset(Obj, "Level", Target.Level)
  rawset(Obj, "GradeLevel", Target.GradeLevel)
  if "Weapon" == Type then
    rawset(Obj, "bIncarnon", HyperWeaponUtils.IsHyperWeapon(Target.WeaponId))
  end
  local Element = DataMgr["Battle" .. Type][Obj.UnitId].Attribute
  if Element then
    local IconName = "Armory_" .. Element
    rawset(Obj, "AttrIcon", "/Game/UI/Texture/Dynamic/Atlas/Armory/T_" .. IconName .. ".T_" .. IconName)
  end
  if not bNotReddot then
    local IsNew, Upgradeable, HasReward = M["TryAddNew" .. Type .. "Reddot"](M, Target)
    rawset(Obj, "IsNew", IsNew)
    rawset(Obj, "Upgradeable", Upgradeable)
    rawset(Obj, "HasReward", HasReward)
  end
  if not bNotReddot and Obj.bIncarnon then
    rawset(Obj, "HasWeaponForgeReward", GWorld:GetAvatar():IsWeaponHasForgeReward(Target.WeaponId))
  end
  if "Archive" == ReddotFrom then
    rawset(Obj, "IsNew", M.TryAddArchiveNewReddot(M, Obj, Tag))
  end
  if Obj.Upgradeable or Obj.HasReward or Obj.HasWeaponForgeReward then
    rawset(Obj, "RedDotType", UIConst.RedDotType.CommonRedDot)
  elseif Obj.IsNew then
    rawset(Obj, "RedDotType", UIConst.RedDotType.NewRedDot)
  end
  rawset(Obj, "IsLocked", Target.IsLock and Target:IsLock())
  rawset(Obj, "LockType", Obj.IsLocked and 1 or 0)
  rawset(Obj, "SortPriority", Target:Data().SortPriority or 0)
  return Obj
end

function M:TryAddArchiveNewReddot(Content, Tag)
  if not ReddotManager.GetTreeNode("ArchiveNew" .. Tag) then
    return
  end
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail("ArchiveNew" .. Tag)
  return 1 == CacheDetail[Content.UnitId]
end

function M:NewCommonItemContent(Target, Type)
  local Obj = NewObject(UIUtils.GetCommonItemContentClass())
  rawset(Obj, "Uuid", Target.Uuid)
  rawset(Obj, "Id", Target[Type .. "Id"])
  rawset(Obj, "ItemType", Type)
  rawset(Obj, "Rarity", Target[Type .. "Rarity"])
  rawset(Obj, "Icon", Target:Data().Icon)
  rawset(Obj, "SortPriority", Target:Data().SortPriority or 0)
  return Obj
end

function M:CopyCharOrWeaponItemContent(Content)
  local Obj = {}
  Obj.Uuid = Content.Uuid
  Obj.Type = Content.Type
  Obj.ItemType = Content.ItemType
  Obj.Tag = Content.Tag
  Obj.UnitId = Content.UnitId
  Obj.Rarity = Content.Rarity
  Obj.Icon = Content.Icon
  Obj.Level = Content.Level
  Obj.AttrIcon = Content.AttrIcon
  Obj.IsNew = Content.IsNew
  Obj.GradeLevel = Content.GradeLevel
  Obj.SortPriority = Content.SortPriority
  return Obj
end

function M:NewPetItemContent(Target, bNotReddot)
  local Obj = NewObject(UIUtils.GetCommonItemContentClass())
  rawset(Obj, "UniqueId", Target.UniqueId)
  rawset(Obj, "Uuid", Target.UniqueId)
  rawset(Obj, "BreakNum", Target.BreakNum)
  rawset(Obj, "Type", CommonConst.ArmoryType.Pet)
  rawset(Obj, "ItemType", CommonConst.ArmoryType.Pet)
  rawset(Obj, "Tag", CommonConst.ArmoryType.Pet)
  rawset(Obj, "UnitId", Target.PetId)
  local Data = DataMgr.Pet[Obj.UnitId]
  if Target.Name and Target.Name ~= "" then
    rawset(Obj, "UnitName", Target.Name)
  else
    rawset(Obj, "UnitName", GText(Data.Name))
  end
  rawset(Obj, "Rarity", Data.Rarity)
  rawset(Obj, "Icon", Data.Icon)
  rawset(Obj, "LockType", Target.IsLock and 1 or 0)
  rawset(Obj, "SortPriority", Data.SortPriority or 0)
  rawset(Obj, "IsResourcePet", Target:IsResourcePet())
  if Obj.IsResourcePet then
    rawset(Obj, "PetEntry", {
      Target.Entry and Target.Entry[1]
    })
  else
    rawset(Obj, "Level", Target.Level)
  end
  rawset(Obj, "IsPremium", Target:IsPremium())
  if not bNotReddot then
    local IsNew, _ = M.TryAddNewPetReddot(M, Target)
    rawset(Obj, "IsNew", IsNew)
    if Obj.IsNew then
      rawset(Obj, "RedDotType", UIConst.RedDotType.NewRedDot)
    end
  end
  return Obj
end

function M:NewPetItemContentWithEntry(Target)
  local Obj = self:NewPetItemContent(Target)
  Obj.PetEntry = {}
  for i, v in pairs(Target.Entry) do
    if 0 ~= v then
      table.insert(Obj.PetEntry, v)
    end
  end
  return Obj
end

function M:NewResourceItemContent(Target)
  local Data = Target:Data()
  local Obj = NewObject(UIUtils.GetCommonItemContentClass())
  rawset(Obj, "Count", GText("INFINITY_SYMBOL"))
  rawset(Obj, "Type", CommonConst.DataType.Resource)
  rawset(Obj, "ItemType", CommonConst.DataType.Resource)
  rawset(Obj, "UnitId", Target.ResourceId)
  rawset(Obj, "ResourceSType", Target.ResourceSType)
  rawset(Obj, "IsEquiped", false)
  rawset(Obj, "Rarity", Data.Rarity or 0)
  rawset(Obj, "Icon", Data.Icon)
  rawset(Obj, "CharId", Data.UseParam)
  return Obj
end

function M:NewModItemContent(Target, Type)
  Type = Type or CommonConst.ArmoryType.Mod
  local Obj = NewObject(UIUtils.GetCommonItemContentClass())
  rawset(Obj, "Uuid", Target.Uuid)
  rawset(Obj, "Type", Type)
  rawset(Obj, "ItemType", Type)
  rawset(Obj, "UnitId", Target[Type .. "Id"])
  rawset(Obj, "UnitName", DataMgr[Obj.Type][Obj.UnitId].Name)
  rawset(Obj, "ItemName", Obj.UnitName)
  rawset(Obj, "Rarity", Target.Rarity)
  rawset(Obj, "Polarity", Target.Polarity)
  rawset(Obj, "Icon", Target.Icon)
  rawset(Obj, "AddAttrs", Target.AddAttrs)
  rawset(Obj, "Level", Target.Level)
  rawset(Obj, "CardLevel", Target.CurrentModCardLevel or 0)
  rawset(Obj, "Cost", Target.Cost)
  return Obj
end

function M:SortItemContents(InOutArr, OrderByAttrNames, SortType, CurrentContent, ExCmpFunc)
  local OrderBy = OrderByAttrNames
  ExCmpFunc = ExCmpFunc or function(a, b)
  end
  local CmpCopy, ExCmpRes
  
  local function Cmp(a, b, Idx)
    if CurrentContent then
      if a == CurrentContent then
        return true
      end
      if b == CurrentContent then
        return false
      end
    end
    ExCmpRes = ExCmpFunc(a, b)
    if nil ~= ExCmpRes then
      return ExCmpRes
    elseif a[OrderBy[Idx]] == b[OrderBy[Idx]] then
      if OrderBy[Idx + 1] then
        return CmpCopy(a, b, Idx + 1)
      end
    elseif SortType == CommonConst.ASC then
      return (a[OrderBy[Idx]] or 1) < (b[OrderBy[Idx]] or 1)
    else
      return (a[OrderBy[Idx]] or 1) > (b[OrderBy[Idx]] or 1)
    end
  end
  
  CmpCopy = Cmp
  
  local function SortFunc(a, b)
    return Cmp(a, b, 1)
  end
  
  table.sort(InOutArr, SortFunc)
end

function M.IsOwnedCmpFunc(a, b)
  if a.IsOwned ~= b.IsOwned then
    if a.IsOwned then
      return true
    else
      return false
    end
  elseif a.IsStar ~= b.IsStar then
    if a.IsStar then
      return true
    else
      return false
    end
  end
end

function M:SortEntryPets(Pets, SortKind, IsASC)
  local IsAffixSort = 3 == SortKind
  SortKind = 2 == SortKind and 2 or 1
  IsASC = nil == IsASC and true or IsASC
  local AffixSortData
  if IsAffixSort then
    AffixSortData = {}
    local Avatar = self:GetAvatar()
    for _, Content in ipairs(Pets) do
      local UniqueId = Content.UniqueId or Content.Uuid
      local Pet = Avatar and Avatar.Pets and UniqueId and Avatar.Pets[UniqueId]
      local EntryCount, BestEntryId, BestEntryLevel = 0, 0, 0
      for _, Id in pairs(Pet and Pet.Entry or Content.PetEntry or {}) do
        if 0 ~= Id then
          EntryCount = EntryCount + 1
          local EntryData = DataMgr.PetEntry[Id]
          if EntryData then
            local BattlePetId = EntryData.BattlePetID or 0
            local BattlePetLevel = EntryData.BattlePetLevel or 0
            if BestEntryLevel < BattlePetLevel or BattlePetLevel == BestEntryLevel and BestEntryId < BattlePetId then
              BestEntryId = BattlePetId
              BestEntryLevel = BattlePetLevel
            end
          end
        end
      end
      AffixSortData[Content] = {
        EntryCount,
        BestEntryId,
        BestEntryLevel,
        Content.Rarity or 0,
        Pet and Pet.Level or Content.Level or 0
      }
    end
  end
  
  local function getEntryId(pet)
    return pet.PetEntry and pet.PetEntry[1] or 0
  end
  
  local function getEntryRarity(pet)
    local entryId = getEntryId(pet)
    local entryData = entryId > 0 and DataMgr.PetEntry[entryId]
    return entryData and entryData.Rarity or 0
  end
  
  local function getEntryCount(pet)
    return pet.PetEntry and #pet.PetEntry or 0
  end
  
  local function compare(a, b)
    local aIsResource = not not a.IsResourcePet
    local bIsResource = not not b.IsResourcePet
    if aIsResource ~= bIsResource then
      if IsAffixSort or IsASC then
        return aIsResource
      else
        return bIsResource
      end
    end
    if AffixSortData then
      local aData, bData = AffixSortData[a], AffixSortData[b]
      if aData[1] ~= bData[1] then
        return aData[1] > bData[1]
      end
      if aData[1] > 0 then
        for Idx = 2, 5 do
          if aData[Idx] ~= bData[Idx] then
            if IsASC then
              return aData[Idx] > bData[Idx]
            else
              return aData[Idx] < bData[Idx]
            end
          end
        end
      end
    end
    if aIsResource then
      if 2 == SortKind then
        local aEntryId, bEntryId = getEntryId(a), getEntryId(b)
        if aEntryId ~= bEntryId then
          if IsASC then
            return aEntryId < bEntryId
          else
            return aEntryId > bEntryId
          end
        end
        if a.UnitId ~= b.UnitId then
          if IsASC then
            return a.UnitId > b.UnitId
          else
            return a.UnitId < b.UnitId
          end
          return a.UnitId > b.UnitId
        end
        return false
      else
        local aRarity, bRarity = getEntryRarity(a), getEntryRarity(b)
        if aRarity ~= bRarity then
          if IsASC then
            return aRarity > bRarity
          else
            return aRarity < bRarity
          end
        end
        local aEntryId, bEntryId = getEntryId(a), getEntryId(b)
        if aEntryId ~= bEntryId then
          if IsASC then
            return aEntryId < bEntryId
          else
            return aEntryId > bEntryId
          end
        end
        if a.UnitId ~= b.UnitId then
          return a.UnitId > b.UnitId
        end
        return false
      end
    elseif 1 == SortKind then
      local aRarity = a.Rarity or 0
      local bRarity = b.Rarity or 0
      if aRarity ~= bRarity then
        if IsASC then
          return aRarity > bRarity
        else
          return aRarity < bRarity
        end
      end
      local aCount, bCount = getEntryCount(a), getEntryCount(b)
      if aCount ~= bCount then
        if IsASC then
          return aCount > bCount
        else
          return aCount < bCount
        end
      end
      local aPriority = a.SortPriority or 0
      local bPriority = b.SortPriority or 0
      if aPriority ~= bPriority then
        if IsASC then
          return aPriority > bPriority
        else
          return aPriority < bPriority
        end
      end
      return false
    else
      local aCount, bCount = getEntryCount(a), getEntryCount(b)
      if aCount ~= bCount then
        if IsASC then
          return aCount < bCount
        else
          return aCount > bCount
        end
      end
      if a.UnitId ~= b.UnitId then
        if IsASC then
          return a.UnitId > b.UnitId
        else
          return a.UnitId < b.UnitId
        end
      end
      return false
    end
  end
  
  table.sort(Pets, compare)
  return Pets
end

function M:CustomDebugSort(arr, cmp)
  if type(arr) ~= "table" then
    error("Invalid array")
  end
  if type(cmp) ~= "function" then
    error("Invalid compare function")
  end
  for i = 2, #arr do
    local current = arr[i]
    local j = i - 1
    print(string.format("[DebugSort] 第%d轮比较：当前元素索引=%d，值=%s", i, i, tostring(current)))
    while j >= 1 and cmp(current, arr[j]) do
      print(string.format("  比较 current=%s vs arr[%d]=%s → 结果=%s", tostring(current), j, tostring(arr[j]), tostring(cmp(current, arr[j]))))
      arr[j + 1] = arr[j]
      j = j - 1
    end
    arr[j + 1] = current
    print(string.format("  插入完成，最终位置=%d\n", j + 1))
  end
  return arr
end

function M:SetContentIsSelected(Content, IsSelected)
  if Content then
    Content.IsSelected = IsSelected
    if Content.Widget then
      Content.Widget:SetIsSelected(IsSelected)
    end
    if Content.UI then
      Content.UI:SetIsSelected(IsSelected)
    end
  end
end

function M:SetItemIsSelected(Content, IsSelect)
  if Content then
    Content.IsSelect = IsSelect
    Content.IsSelected = IsSelect
    if Content.Widget then
      Content.Widget:SetSelected(IsSelect)
    end
    if Content.SelfWidget then
      Content.SelfWidget:SetSelected(IsSelect)
    end
  end
end

function M:SetItemInGear(Content, bInGear)
  if Content then
    Content.bInGear = bInGear
    if Content.Widget then
      Content.Widget:SetInGear(bInGear)
    end
    if Content.SelfWidget then
      Content.SelfWidget:SetInGear(bInGear)
    end
  end
end

function M:SetItemInStarTarget(Content, bInStarTarget)
  if Content then
    Content.IsStar = bInStarTarget
    local Avatar = GWorld:GetAvatar()
    local Weapon = Content.Uuid and Avatar.Weapons[Content.Uuid]
    Weapon = Weapon or Avatar.Weapons[CommonUtils.Str2ObjId(Content.Uuid)]
    local AssisterId = Weapon and Weapon.AssisterId
    local IsAssister = false
    if AssisterId and DataMgr.Resource[AssisterId] then
      IsAssister = true
    end
    if not IsAssister and Content.Widget then
      Content.Widget:SetInStarTarget(Content.bInGear, bInStarTarget)
    end
    if Content.SelfWidget then
      Content.SelfWidget:SetCollectionStar(bInStarTarget)
    end
  end
end

function M:SetItemSelectTag(Content, bSelectTag)
  if Content then
    Content.bSelectTag = bSelectTag
    if Content.Widget then
      Content.Widget:SetItemSelect(bSelectTag)
    end
    if Content.SelfWidget then
      Content.SelfWidget:SetItemSelect(bSelectTag)
      if bSelectTag then
        Content.SelfWidget:SetWeaponPhantomIcon(nil)
      else
        Content.SelfWidget:SetWeaponPhantomIcon(Content.Uuid)
      end
    end
  end
end

function M:SetItemLevel(Content, Level)
  if Content then
    Content.Level = Level
    if Content.Widget then
      Content.Widget:SetLevel(Level)
    end
    if Content.SelfWidget then
      Content.SelfWidget:SetLevel(Level)
    end
  end
end

function M:ResetResourcePetEntryIcons(Content, EntryId)
  if Content then
    Content.PetEntry = {EntryId}
    if Content.Widget then
      Content.Widget:SetPetEntryId(EntryId)
    end
    if Content.SelfWidget then
      Content.SelfWidget:SetPetEntryId(EntryId)
    end
  end
end

function M:SetContentPhantomIcon(Content)
  if Content then
    if Content.Widget and Content.Widget.SetWeaponPhantomIcon then
      Content.Widget:SetWeaponPhantomIcon(Content.Uuid)
    end
    if Content.SelfWidget and Content.SelfWidget.SetWeaponPhantomIcon then
      Content.SelfWidget:SetWeaponPhantomIcon(Content.Uuid)
    end
  end
end

function M:GenPetPassiveEffectDesc(PetBattleData, BaseLevel, ExpectLevel)
  local Desc = PetBattleData.PassiveEffectDesc and GText(PetBattleData.PassiveEffectDesc) or ""
  if not PetBattleData.PassiveEffectDescParameter then
    return Desc
  end
  ExpectLevel = nil == ExpectLevel and BaseLevel or ExpectLevel
  for i, DescValue in pairs(PetBattleData.PassiveEffectDescParameter) do
    local Percent = string.match(DescValue, "%%") or ""
    local ValStr = ""
    ValStr = "" == ValStr and self:_SkillGrowDesc(DescValue, BaseLevel, ExpectLevel, Percent) or ValStr
    Desc = string.gsub(Desc, "#" .. i, ValStr)
  end
  return Desc
end

function M:GetPetSkillLevel(BreakLevel)
  return BreakLevel + 1
end

function M:GetPet(UniqueId)
  local Avatar = GWorld:GetAvatar()
  return Avatar.Pets[UniqueId]
end

function M:GetMod(ModUuid)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  if not ModUuid then
    return
  end
  ModUuid = CommonUtils.Str2ObjId(ModUuid)
  return Avatar.Mods[ModUuid]
end

function M:GetBlackPath(Path)
  local Strs = Split(Path, ".")
  for i, _ in pairs(Strs) do
    Strs[i] = Strs[i] .. "_B"
  end
  return table.concat(Strs, ".")
end

function M:GenModPassiveEffectDesc(ModConf, BaseLevel, ExpectLevel)
  local Desc = ModConf.PassiveEffectsDesc and GText(ModConf.PassiveEffectsDesc) or ""
  if not ModConf.DescValues then
    return Desc
  end
  ExpectLevel = nil == ExpectLevel and BaseLevel or ExpectLevel
  local CastTo
  for i, DescValue in pairs(ModConf.DescValues) do
    Desc, CastTo = SkillUtils.ReplaceAndChekDescValueCast(Desc, i)
    if nil ~= string.find(DescValue, "math.floor") then
      CastTo = {"int"}
    end
    local Percent = string.match(DescValue, "%%") or ""
    local ValStr = self:_ModAttrGrowDesc2(DescValue, BaseLevel, ExpectLevel, Percent, CastTo)
    ValStr = "" == ValStr and self:_SkillGrowDesc(DescValue, BaseLevel, ExpectLevel, Percent, CastTo) or ValStr
    Desc = string.gsub(Desc, "#" .. i, ValStr)
  end
  return Desc
end

local function _GetModAttrConf(DescValue, ModId, AttrIdx, ValueType)
  local ModConf = DataMgr.Mod[ModId]
  if not ModConf.AddAttrs then
    error("被动效果数值的ModId填错了!!!" .. "策划检查一下" .. DescValue, 0)
    return nil
  end
  local ModAttrConf = ModConf.AddAttrs[AttrIdx]
  if not ModAttrConf then
    error("被动效果数值的AddAttrs[索引]索引填错了!!!" .. "策划检查一下" .. DescValue, 0)
    return nil
  end
  return ModAttrConf
end

function M:_ModAttrGrowDesc2(DescValue, BaseLevel, ExpectLevel, Percent, CastTo, ForbidFormat)
  if string.match(DescValue, "GetModValue") then
    local function _GetModValue(GetModValue_Level)
      return function(ModId, AttrIdx, ValueType)
        local ModAttrConf = _GetModAttrConf(DescValue, ModId, AttrIdx, ValueType)
        
        if not ModAttrConf then
          return 0
        end
        local Res = M:CalcModAttrByLevel(ModAttrConf, GetModValue_Level or 0, ValueType, ModId)
        return Res
      end
    end
    
    local OldValStr = SkillUtils.SplitEval(DescValue, "$", {
      GetModValue = _GetModValue(BaseLevel)
    }) .. Percent
    local NewValStr = SkillUtils.SplitEval(DescValue, "$", {
      GetModValue = _GetModValue(ExpectLevel)
    }) .. Percent
    if not ForbidFormat then
      OldValStr = SkillUtils.FormatDescValue1(OldValStr, CastTo)
      NewValStr = SkillUtils.FormatDescValue1(NewValStr, CastTo)
    end
    return OldValStr ~= NewValStr and OldValStr .. " -> " .. string.format("<H>%s</>", NewValStr) or NewValStr
  end
  if string.match(DescValue, "GetModPolarity") then
    local function _GetModPolarity()
      return function(ModId, AttrIdx, ValueType)
        if not DataMgr.Mod[ModId] then
          return DataMgr.ModPolarity[CommonConst.NonePolarity].Char
        end
        local Polarity = DataMgr.Mod[ModId].Polarity
        return DataMgr.ModPolarity[Polarity].Char
      end
    end
    
    local ValStr = SkillUtils.SplitEval(DescValue, "$", {
      GetModPolarity = _GetModPolarity()
    })
    return ValStr
  end
  return ""
end

function M:_SkillGrowDesc(DescValue, BaseLevel, ExpectLevel, Percent, CastTo, ForbidFormat)
  local OldValStr = SkillUtils.CalcSkillDesc(DescValue, BaseLevel, nil, true) .. Percent
  local NewValStr = SkillUtils.CalcSkillDesc(DescValue, ExpectLevel, nil, true) .. Percent
  local bRepeatModLevel = string.find(DescValue, "RepeatModLevel")
  if not ForbidFormat and not bRepeatModLevel then
    OldValStr = SkillUtils.FormatDescValue1(OldValStr, CastTo)
    NewValStr = SkillUtils.FormatDescValue1(NewValStr, CastTo)
  end
  return OldValStr ~= NewValStr and OldValStr .. " -> " .. string.format("<H>%s</>", NewValStr) or NewValStr
end

function M:GenModAttrData(ModAttrConf, ModLevel, AttrConf, ModId)
  local IsRate = ModAttrConf.Rate ~= nil
  local Value = M:CalcModAttrByLevel(ModAttrConf, ModLevel, nil, ModId)
  local ValueStr = CommonUtils.AttrValueToString(AttrConf, Value, IsRate)
  ValueStr = (Value > 0 and "+" or "") .. ValueStr
  return Value, ValueStr
end

function M:CalcModAttrByLevel(ModAttrConf, ModLevel, ValueType, ModId)
  local IsRate = ModAttrConf.Rate ~= nil
  local Base = IsRate and ModAttrConf.Rate or ModAttrConf.Value
  if ValueType then
    if string.lower(ValueType) == "rate" then
      Base = ModAttrConf.Rate
      IsRate = true
    elseif string.lower(ValueType) == "value" then
      Base = ModAttrConf.Value
      IsRate = false
    end
  end
  if type(Base) ~= "number" then
    local AttrData = SkillUtils.GrowProxy("Mod", ModId, {
      GetSkillLevelInfo = function(self)
        return {SkillLevel = ModLevel}
      end
    }, ModAttrConf)
    local Value = tonumber(IsRate and AttrData.Rate or AttrData.Value)
    if not Value then
      DebugPrint(ErrorTag, string.format("ModId: %s 的SkillGrow配置有问题，缺少等级%s的成长数值，请检查SkillGrow表", ModId, ModLevel))
      return 0
    end
    return Value
  end
  return Base + (ModAttrConf.LevelGrow or 0) * ModLevel
end

local DefaultCharAccessoryIds = {
  [CommonConst.CharAccessoryTypes.FX_Dead] = DataMgr.GlobalConstant.DefautFXDead.ConstantValue,
  [CommonConst.CharAccessoryTypes.FX_Teleport] = DataMgr.GlobalConstant.DefautFXTeleport.ConstantValue,
  [CommonConst.CharAccessoryTypes.FX_PlungingATK] = DataMgr.GlobalConstant.DefaultFXPlungingATK.ConstantValue,
  [CommonConst.CharAccessoryTypes.FX_HelixLeap] = DataMgr.GlobalConstant.DefaultFXHelixLeap.ConstantValue
}

function M:GetDefaultCharAccessoryIds()
  return DefaultCharAccessoryIds
end

local function GetOrAddTreeNode(NodeName, ...)
  if not ReddotManager.GetTreeNode(NodeName) then
    ReddotManager.AddNode(NodeName, ...)
  end
  return ReddotManager.GetTreeNode(NodeName)
end

local ReddotCreateFunctions = {}

function ReddotCreateFunctions.CreateCharReddotInfos(M)
  local Avatar = GWorld:GetAvatar()
  local AllChars = Avatar.Chars
  for Uuid, Char in pairs(AllChars) do
    M:TryAddNewCharReddot(Char, CommonUtils.ObjId2Str(Uuid))
    M:TryAddNewUltraGradeCharReddot(Char)
  end
  
  local function RemoveUnknownChars(CacheDetail)
    if CacheDetail then
      local Uuid
      for key, _ in pairs(CacheDetail) do
        Uuid = CommonUtils.Str2ObjId(key)
        if nil == AllChars[Uuid] then
          M:SetItemReddotRead({
            ItemType = CommonConst.DataType.Char,
            Uuid = Uuid
          }, true, true, true)
        end
      end
    end
  end
  
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(DataMgr.ReddotNode.NewChar.Name)
  RemoveUnknownChars(CacheDetail)
  ReddotManager.AddNode(DataMgr.ReddotNode.NewReleasedChar.Name, nil, 1, nil, nil)
  for CharId, value in pairs(DataMgr.Char) do
    M:TryAddUnlockableCharReddot(CharId)
    M:TryAddNewReleasedCharReddot(CharId)
    if not CommonUtils.IsCurrentVersionNewRelease(CommonConst.DataType.Char, CharId) or DataMgr.CharacterAttributeSwitch[CharId] then
      M:_SetReddotReadCommon(CharId, DataMgr.ReddotNode.NewReleasedChar.Name, false)
    end
  end
end

function ReddotCreateFunctions.CreateCharSkillReddotInfos(M)
  local Avatar = GWorld:GetAvatar()
  for Uuid, Char in pairs(Avatar.Chars) do
    for _, CharSkill in pairs(Char.Skills) do
      local Ret = SkillUtils.CalcSkillCanLvup(CharSkill.SkillId, CharSkill.Level, CharSkill.Level + 1, Uuid)
      M:TryAddNewCharSkillReddot(CharSkill, CharSkill.SkillId, Uuid, Ret.CanLevelUp)
    end
  end
end

function ReddotCreateFunctions.CreateWeaponReddotInfos(M)
  local Avatar = GWorld:GetAvatar()
  local AllWeapons = Avatar.Weapons
  for Uuid, Weapon in pairs(AllWeapons) do
    M:TryAddNewWeaponReddot(Weapon, CommonUtils.ObjId2Str(Uuid))
    M:TryAddWeaponAppearanceReddot(Weapon.WeaponId)
  end
  
  local function RemoveUnknownWeapons(CacheDetail, WeaponTag)
    if CacheDetail then
      local Uuid
      for key, _ in pairs(CacheDetail) do
        Uuid = CommonUtils.Str2ObjId(key)
        if nil == AllWeapons[Uuid] then
          M:SetItemReddotRead({
            ItemType = CommonConst.DataType.Weapon,
            Tag = WeaponTag,
            Uuid = Uuid
          }, true, true, true)
        end
      end
    end
  end
  
  local MeleeCacheDetail = ReddotManager.GetLeafNodeCacheDetail(CommonConst.WeaponType.MeleeWeapon)
  RemoveUnknownWeapons(MeleeCacheDetail, CommonConst.WeaponType.MeleeWeapon)
  local RangedCacheDetail = ReddotManager.GetLeafNodeCacheDetail(CommonConst.WeaponType.RangedWeapon)
  RemoveUnknownWeapons(RangedCacheDetail, CommonConst.WeaponType.RangedWeapon)
  M:TryAddMeleeWeaponForgeRewardReddot()
  M:TryAddRangedWeaponForgeRewardReddot()
end

function ReddotCreateFunctions.CreateResourceReddotInfos()
  local Avatar = GWorld:GetAvatar()
  local WheelItems = {}
  for _, Wheel in pairs(Avatar.Wheels) do
    for _, Slot in ipairs(Wheel) do
      if Slot.ResourceId ~= nil and 0 ~= Slot.ResourceId then
        WheelItems[Slot.ResourceId] = 1
      end
    end
  end
  local AllResources = Avatar.Resources
  for RId, Resource in pairs(AllResources) do
    M:TryAddNewResourceReddot(Resource, RId)
    if Resource.Count <= 0 or WheelItems[RId] then
      M:SetItemReddotRead({
        ItemType = CommonConst.DataType.Resource,
        UnitId = RId
      }, true, true)
    end
  end
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(DataMgr.ReddotNode.ArmoryBattleItem.Name)
  if CacheDetail then
    for key, IsNew in pairs(CacheDetail) do
      local ResourceId = tonumber(key)
      if nil == AllResources[ResourceId] then
        M:SetItemReddotRead({
          ItemType = CommonConst.DataType.Resource,
          UnitId = tonumber(key)
        }, true, true, true)
      end
      if DataMgr.Resource[ResourceId] and DataMgr.Resource[ResourceId].UseParam and 1 == IsNew then
        M:SetGroupPhantomItemReddotRead(DataMgr.Resource[ResourceId].UseParam)
      end
    end
  end
end

function ReddotCreateFunctions.CreateModReddotInfos(M)
  local Avatar = GWorld:GetAvatar()
  local AllModIds = {}
  for Uuid, Mod in pairs(Avatar.Mods) do
    if Mod.Count > 0 and 0 == Mod.Level then
      if Mod:Data() then
        local NodeName = CommonConst.DataType.Mod .. Mod.ApplicationType
        M:_TryAddNewReddotCommon(Mod.ModId, NodeName)
      end
      AllModIds[Mod.ModId] = CommonUtils.ObjId2Str(Uuid)
    end
  end
  if not next(AllModIds) then
    return
  end
  for ApplicationType, _ in pairs(DataMgr.ModTag) do
    local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(CommonConst.DataType.Mod .. ApplicationType)
    for key, _ in pairs(CacheDetail or {}) do
      if not AllModIds[key] or DataMgr.Mod[key].ApplicationType ~= ApplicationType then
        M:SetItemReddotRead({
          UnitId = key,
          ApplicationType = ApplicationType,
          ItemType = CommonConst.DataType.Mod
        }, true, false, true)
      end
    end
  end
end

function ReddotCreateFunctions.CreateRecordReddotInfos(M)
  pcall(M.InitAllCharRecordReddot, M)
end

function ReddotCreateFunctions.CreateCharVoiceReddotInfos(M)
end

local CharAppearanceReddotInfoCreated = {}

local function CreateOneCharAppearanceReddotInfos(CharId)
  if CharAppearanceReddotInfoCreated[CharId] then
    return
  end
  local Avatar = GWorld:GetAvatar()
  local CommonChar = Avatar.CommonChars[CharId]
  local AllAccessorys = Avatar.CharAccessorys
  local CharAllSkin = CommonChar.OwnedSkins
  for _, Skin in pairs(CharAllSkin) do
    if Skin.SkinId ~= CommonChar.CharId then
      M:TryAddNewCharSkinReddot(Skin.SkinId, CommonChar.CharId)
    end
    for AccessoryType, value in pairs(CommonConst.NewCharAccessoryTypes) do
      local LeafNodeName = CommonConst.DataType.CharAccessory .. AccessoryType .. Skin.SkinId
      local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(LeafNodeName)
      if CacheDetail then
        for key, _ in pairs(CacheDetail) do
          key = tonumber(key)
          if nil == AllAccessorys[key] or not CommonUtils.IsCurrentTimeRelease(CommonConst.DataType.CharAccessory, key) then
            M:SetItemReddotRead({
              ItemType = CommonConst.DataType.CharAccessory,
              AccessoryId = key
            }, true, true, true)
          end
        end
      end
    end
  end
  local LeafNodeName = CommonConst.DataType.Char .. CommonConst.DataType.Skin .. CommonChar.CharId
  if not ReddotManager.GetTreeNode(LeafNodeName) then
    ReddotManager.AddNode(LeafNodeName, nil, 1)
  end
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(LeafNodeName)
  if CacheDetail then
    for key, _ in pairs(CacheDetail) do
      key = tonumber(key)
      if nil == CharAllSkin[key] or not CommonUtils.IsCurrentTimeRelease(CommonConst.DataType.Skin, key) then
        M:SetItemReddotRead({
          ItemType = CommonConst.DataType.Skin,
          SkinId = key
        }, true, true, true)
      end
    end
  end
  local CharAllHair = CommonChar.OwnedHairs
  for HairId, Hair in pairs(CharAllHair) do
    if HairId ~= CommonChar.CharId then
      M:TryAddNewCharHairReddot(HairId, CommonChar.CharId)
    end
  end
  local LeafNodeName = CommonConst.DataType.Char .. CommonConst.DataType.Hair .. CommonChar.CharId
  if not ReddotManager.GetTreeNode(LeafNodeName) then
    ReddotManager.AddNode(LeafNodeName, nil, 1)
  end
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(LeafNodeName)
  local CharAllHairs = CommonChar.OwnedHairs
  if CacheDetail then
    for key, _ in pairs(CacheDetail) do
      key = tonumber(key)
      if nil == CharAllHairs[key] or not CommonUtils.IsCurrentTimeRelease(CommonConst.DataType.Hair, key) then
        M:SetItemReddotRead({
          ItemType = CommonConst.DataType.Hair,
          HairId = key
        }, true, true, true)
      end
    end
  end
  M:CreateSkinLevelUpReddot()
  local CharGroupId = DataMgr.CharacterAttributeSwitch[CharId] and DataMgr.CharacterAttributeSwitch[CharId].CharGroupId
  local SkinNodeName = CommonConst.DataType.Char .. CommonConst.DataType.Skin .. CharId
  local HairNodeName = CommonConst.DataType.Char .. CommonConst.DataType.Hair .. CharId
  GetOrAddTreeNode(SkinNodeName, nil, true)
  GetOrAddTreeNode(HairNodeName, nil, true)
  CharAppearanceReddotInfoCreated[CharId] = true
end

function ReddotCreateFunctions.CreateCharAppearanceReddotInfos(M)
  local Avatar = GWorld:GetAvatar()
  local AllAccessorys = Avatar.CharAccessorys
  local AccessoryIds = {}
  local DefaultAcceesories = {
    [CommonConst.CharAccessoryTypes.FX_Dead] = DataMgr.GlobalConstant.DefautFXDead.ConstantValue,
    [CommonConst.CharAccessoryTypes.FX_Teleport] = DataMgr.GlobalConstant.DefautFXTeleport.ConstantValue,
    [CommonConst.CharAccessoryTypes.FX_PlungingATK] = DataMgr.GlobalConstant.DefaultFXPlungingATK.ConstantValue,
    [CommonConst.CharAccessoryTypes.FX_HelixLeap] = DataMgr.GlobalConstant.DefaultFXHelixLeap.ConstantValue
  }
  for _, AccessoryId in pairs(AllAccessorys) do
    AccessoryIds[AccessoryId] = true
    local CharAccessoryData = DataMgr.CharAccessory[AccessoryId]
    if CharAccessoryData and CharAccessoryData.AccessoryType and (not DefaultAcceesories[CharAccessoryData.AccessoryType] or AccessoryId ~= DefaultAcceesories[CharAccessoryData.AccessoryType] and CommonUtils.IsCurrentTimeRelease(CommonConst.DataType.CharAccessory, AccessoryId)) then
      for _, SkinId in ipairs(CharAccessoryData.Skin or {""}) do
        M:TryAddNewCharAccessoryReddot(AccessoryId, SkinId)
      end
    end
  end
  for AccessoryType, value in pairs(CommonConst.NewCharAccessoryTypes) do
    local LeafNodeName = CommonConst.DataType.CharAccessory .. AccessoryType
    GetOrAddTreeNode(LeafNodeName, nil, true)
    local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(LeafNodeName)
    if CacheDetail then
      for key, _ in pairs(CacheDetail) do
        key = tonumber(key)
        local Data = DataMgr.CharAccessory[key]
        if nil == AccessoryIds[key] or nil == Data or Data.AccessoryType ~= AccessoryType or key == DefaultAcceesories[AccessoryType] or not CommonUtils.IsCurrentTimeRelease(CommonConst.DataType.CharAccessory, key) then
          M:SetItemReddotRead({
            ItemType = CommonConst.DataType.CharAccessory,
            AccessoryId = key,
            AccessoryType = AccessoryType
          }, true, true, true)
        end
      end
    end
  end
  CharAppearanceReddotInfoCreated = {}
  local NewCharAppearanceChildNodes = {}
  for _, Char in pairs(Avatar.Chars) do
    local CharId = Char.CharId
    CreateOneCharAppearanceReddotInfos(CharId)
    local SkinNodeName = CommonConst.DataType.Char .. CommonConst.DataType.Skin .. CharId
    local HairNodeName = CommonConst.DataType.Char .. CommonConst.DataType.Hair .. CharId
    local CharGroupId = DataMgr.CharacterAttributeSwitch[CharId] and DataMgr.CharacterAttributeSwitch[CharId].CharGroupId
    if not CharGroupId then
      NewCharAppearanceChildNodes[SkinNodeName] = GetOrAddTreeNode(SkinNodeName, nil, true) and 1
      NewCharAppearanceChildNodes[HairNodeName] = GetOrAddTreeNode(HairNodeName, nil, true) and 1
    end
  end
  for AccessoryType, _ in pairs(CommonConst.NewCharAccessoryTypes) do
    local AccessoryNodeName = CommonConst.DataType.CharAccessory .. AccessoryType
    NewCharAppearanceChildNodes[AccessoryNodeName] = GetOrAddTreeNode(AccessoryNodeName, nil, true) and 1
  end
  local AllCommonCharHairs = Avatar.CommonCharHairs
  for HairId, Hair in pairs(AllCommonCharHairs) do
    M:TryAddNewCharHairReddot(HairId)
  end
  local CommonHairNodeName = CommonConst.DataType.Char .. CommonConst.DataType.Hair
  NewCharAppearanceChildNodes[CommonHairNodeName] = GetOrAddTreeNode(CommonHairNodeName, nil, true) and 1
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(CommonHairNodeName)
  if CacheDetail then
    for key, _ in pairs(CacheDetail) do
      key = tonumber(key)
      if nil == AllCommonCharHairs[key] or nil == DataMgr.Hair[key] or not CommonUtils.IsCurrentTimeRelease(CommonConst.DataType.Hair, key) then
        M:SetItemReddotRead({
          ItemType = CommonConst.DataType.Hair,
          HairId = key
        }, true, true, true)
      end
    end
  end
  local ProcessedGroups = {}
  for _, value in pairs(DataMgr.CharacterAttributeSwitch or {}) do
    if not ProcessedGroups[value.CharGroupId] then
      ProcessedGroups[value.CharGroupId] = true
      NewCharAppearanceChildNodes["CharGroupNewAppearance" .. value.CharGroupId] = GetOrAddTreeNode("CharGroupNewAppearance" .. value.CharGroupId) and 1
    end
  end
  if not IsEmptyTable(NewCharAppearanceChildNodes) then
    ReddotManager.AddNode("NewCharAppearance", NewCharAppearanceChildNodes, Const.ReddotCacheType.NoneCache, nil, "Appearance.NewCharAppearance")
  end
end

function ReddotCreateFunctions.CreateWeaponAppearanceReddotInfos(M)
  local Avatar = GWorld:GetAvatar()
  if not ReddotManager.GetTreeNode(CommonConst.DataType.WeaponAccessory) then
    ReddotManager.AddNode(CommonConst.DataType.WeaponAccessory, nil, 1)
  end
  local AllAccessorys = Avatar.WeaponAccessorys
  local AccessoryIds = {}
  for _, AccessoryId in pairs(AllAccessorys) do
    AccessoryIds[AccessoryId] = true
    local AccessoryData = DataMgr.WeaponAccessory[AccessoryId]
    if AccessoryData and CommonUtils.IsCurrentTimeRelease(CommonConst.DataType.WeaponAccessory, AccessoryId) then
      M:TryAddNewWeaponAccessoryReddot(AccessoryId)
      if AccessoryData.StanceFXType ~= CommonConst.WeaponAccessoryTypes.Accessory then
        M:TryAddNewWeaponStanceFXReddot(AccessoryId)
      end
    end
  end
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(CommonConst.DataType.WeaponAccessory)
  if CacheDetail then
    for key, _ in pairs(CacheDetail) do
      key = tonumber(key)
      if nil == AccessoryIds[key] or not CommonUtils.IsCurrentTimeRelease(CommonConst.DataType.WeaponAccessory, key) then
        M:SetItemReddotRead({
          ItemType = CommonConst.DataType.WeaponAccessory,
          AccessoryId = key
        }, true, true, true)
      end
    end
  end
  local AllWeaponSkins = Avatar.OwnedWeaponSkins
  for SkinId, _ in pairs(AllWeaponSkins) do
    local SkinData = DataMgr.WeaponSkin[SkinId]
    if SkinData and CommonUtils.IsCurrentTimeRelease(CommonConst.DataType.WeaponSkin, SkinId) then
      M:TryAddNewWeaponSkinReddot(SkinId)
    end
  end
  local AllWeaponSkinApplicationType = {}
  for WeaponId, value in pairs(DataMgr.Weapon) do
    if value.SkinApplicationType then
      for _, ApplicationType in ipairs(value.SkinApplicationType) do
        AllWeaponSkinApplicationType[ApplicationType] = true
      end
    end
  end
  for key, value in pairs(AllWeaponSkinApplicationType) do
    local LeftNodeName = CommonConst.DataType.WeaponSkin .. key
    if not ReddotManager.GetTreeNode(LeftNodeName) then
      ReddotManager.AddNode(LeftNodeName, nil, 1)
    end
    local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(LeftNodeName)
    if CacheDetail then
      for key, _ in pairs(CacheDetail) do
        key = tonumber(key)
        if nil == AllWeaponSkins[key] or not CommonUtils.IsCurrentTimeRelease(CommonConst.DataType.WeaponSkin, key) then
          M:SetItemReddotRead({
            ItemType = CommonConst.DataType.WeaponSkin,
            SkinId = key
          }, true, true, true)
        end
      end
    end
  end
  local OwnedWeaponIds = {}
  for _, Weapon in pairs(Avatar.Weapons) do
    OwnedWeaponIds[Weapon.WeaponId] = true
  end
  local NewMeleeAppearanceChildNodes = {}
  local NewRangedAppearanceChildNodes = {}
  for WeaponId, value in pairs(DataMgr.Weapon) do
    if OwnedWeaponIds[WeaponId] and value.SkinApplicationType then
      for _, ApplicationType in ipairs(value.SkinApplicationType) do
        local ContrastData = DataMgr.WeaponTypeContrast[ApplicationType]
        local LeafNodeName = CommonConst.DataType.WeaponSkin .. ApplicationType
        if ContrastData and ContrastData.WeaponTagfilter == "MeleeType" then
          NewMeleeAppearanceChildNodes[LeafNodeName] = 1
        elseif ContrastData and ContrastData.WeaponTagfilter == "RangedType" then
          NewRangedAppearanceChildNodes[LeafNodeName] = 1
        end
      end
    end
  end
  if not IsEmptyTable(NewMeleeAppearanceChildNodes) then
    ReddotManager.AddNode("NewMeleeAppearance", NewMeleeAppearanceChildNodes)
  end
  if not IsEmptyTable(NewRangedAppearanceChildNodes) then
    ReddotManager.AddNode("NewRangedAppearance", NewRangedAppearanceChildNodes)
  end
end

function ReddotCreateFunctions.CreatePetReddotInfos(M)
  local Avatar = GWorld:GetAvatar()
  local AllPets = Avatar.Pets
  for UniqueId, Pet in pairs(AllPets) do
    M:TryAddNewPetReddot(Pet, UniqueId)
  end
  local PetCacheDetail = ReddotManager.GetLeafNodeCacheDetail(CommonConst.DataType.Pet) or {}
  local ResourcePetCacheDetail = ReddotManager.GetLeafNodeCacheDetail("Resource" .. CommonConst.DataType.Pet) or {}
  for key, _ in pairs(ResourcePetCacheDetail) do
    if AllPets[tonumber(key)] == nil then
      M:SetItemReddotRead({
        ItemType = CommonConst.DataType.Pet,
        UniqueId = key
      }, true, true, true)
    end
  end
  for key, _ in pairs(PetCacheDetail) do
    if AllPets[tonumber(key)] == nil then
      M:SetItemReddotRead({
        ItemType = CommonConst.DataType.Pet,
        UniqueId = key
      }, true, true, true)
    end
  end
  M:TryInitPetIsShowReddot()
end

function M:TryInitPetIsShowReddot()
  local PetIsShow = EMCache:Get("PetIsShowNew", true)
  if not PetIsShow then
    M:_TryAddNewReddotCommon("PetIsShow", DataMgr.ReddotNode.PetIsShow.Name, true)
  end
end

function M:SetPetIsShowReddotRead()
  EMCache:Set("PetIsShowNew", true, true)
  M:_SetReddotReadCommon("PetIsShow", DataMgr.ReddotNode.PetIsShow.Name, false)
end

function M:CreateReddotInfos(ItemType)
  if not ItemType or "" == ItemType then
    return
  end
  local FunctionName = "Create" .. ItemType .. "ReddotInfos"
  if ReddotCreateFunctions[FunctionName] then
    return ReddotCreateFunctions[FunctionName](M)
  end
end

function M:SetReddotRead(Content, ReadNew, ReadUpgradeable, bDeleteCache)
  if self.IsPreviewMode then
    return
  end
  if not Content then
    return
  end
  local functions = {}
  
  function functions.SetCharReddotRead()
    local UuidStr = CommonUtils.ObjId2Str(Content.Uuid)
    if ReadNew then
      M:_SetReddotReadCommon(UuidStr, DataMgr.ReddotNode.NewChar.Name, bDeleteCache)
    end
    if ReadUpgradeable then
      M:_SetReddotReadCommon(UuidStr, DataMgr.ReddotNode.PromoteChar.Name, bDeleteCache)
    end
  end
  
  function functions.SetCharSkillReddotRead()
    local NodeName = Content.Type .. CommonUtils.ObjId2Str(Content.CharUuid)
    local CacheKey = Content.SkillId
    M:_SetReddotReadCommon(CacheKey, NodeName)
  end
  
  function functions.SetWeaponReddotRead()
    local UuidStr = CommonUtils.ObjId2Str(Content.Uuid)
    M:_SetReddotReadCommon(UuidStr, Content.Tag, bDeleteCache)
  end
  
  function functions.SetResourceReddotRead()
    local ResData = DataMgr.Resource[Content.UnitId]
    if not ResData then
      local Avatar = GWorld:GetAvatar()
      if not Avatar then
        return
      end
      ResData = Avatar.Resources[Content.UnitId]
    end
    if not ResData then
      return
    end
    local bBattleItem = string.match(ResData.Type, "BattleItem")
    if not bBattleItem then
      return
    end
    M:_SetReddotReadCommon(Content.UnitId, DataMgr.ReddotNode.ArmoryBattleItem.Name, bDeleteCache)
  end
  
  function functions.SetModReddotRead()
    local ApplicationType = Content.ApplicationType
    local ModId = Content.UnitId
    ApplicationType = ApplicationType or DataMgr.Mod[ModId].ApplicationType
    local NodeName = CommonConst.DataType.Mod .. ApplicationType
    M:_SetReddotReadCommon(ModId, NodeName, bDeleteCache)
  end
  
  function functions.SetRecordReddotRead()
    local NodeName = table.concat({
      M.FilesTabType[2],
      Content.CharId,
      Content.ReddotType
    }, "_")
    local CacheKey = table.concat({
      Content.CharId,
      Content.CharDataTarget
    }, "_")
    M:_SetReddotReadCommon(CacheKey, NodeName)
  end
  
  function functions.SetCharVoiceReddotRead()
    local NodeName = table.concat({
      M.FilesTabType[1],
      Content.CharId,
      Content.ReddotType
    }, "_")
    local CacheKey = table.concat({
      Content.CharId,
      Content.VoiceId
    }, "_")
    M:_SetReddotReadCommon(CacheKey, NodeName)
  end
  
  function functions.SetCharAccessoryReddotRead()
    local AccessoryId = Content.AccessoryId
    local Data = DataMgr.CharAccessory[AccessoryId]
    if not Data then
      return
    end
    local NodeNamePre = CommonConst.DataType.CharAccessory .. Data.AccessoryType
    for _, CharId in ipairs(Data.Char or {""}) do
      local NodeName = NodeNamePre .. CharId
      M:_SetReddotReadCommon(AccessoryId, NodeName)
    end
  end
  
  function functions.SetPetReddotRead()
    local UniqueIdStr = Content.UniqueId
    M:_SetReddotReadCommon(UniqueIdStr, Content.Type, bDeleteCache)
  end
  
  if functions["Set" .. Content.Type .. "ReddotRead"] then
    functions["Set" .. Content.Type .. "ReddotRead"]()
    if ReadNew then
      Content.IsNew = false
    end
    if ReadUpgradeable then
      Content.Upgradeable = false
    end
    if Content.UI and Content.UI.SetReddot then
      Content.UI:SetReddot(Content.IsNew, Content.Upgradeable)
    end
    if Content.Widget and Content.Widget.SetReddot then
      Content.Widget:SetReddot(Content.IsNew, Content.Upgradeable)
    end
  end
end

function M:SetGroupPhantomItemReddotRead(CharId)
  if not CharId then
    return
  end
  if DataMgr.CharacterAttributeSwitch[CharId] then
    local CharGroupId = DataMgr.CharacterAttributeSwitch[CharId].CharGroupId
    if CharGroupId then
      local CharIds = {}
      for key, value in pairs(DataMgr.CharacterAttributeSwitch) do
        if value.CharGroupId == CharGroupId then
          CharIds[value.CharId] = true
        end
      end
      for key, ResourceId in pairs(DataMgr.ResourceSType2Resource.PhantomItem) do
        local CharId = DataMgr.Resource[ResourceId] and DataMgr.Resource[ResourceId].UseParam
        if CharId and CharIds[CharId] then
          M:_SetReddotReadCommon(ResourceId, DataMgr.ReddotNode.ArmoryBattleItem.Name, bDeleteCache)
        end
      end
    end
  end
end

local SetReddotReadFunctions = {
  SetCharReddotRead = function(self, Content, ReadNew, ReadUpgradeable, bDeleteCache)
    if tonumber(Content.Uuid) == nil and CommonUtils.IsObjId(Content.Uuid) then
      local UuidStr = CommonUtils.ObjId2Str(Content.Uuid)
      if ReadNew then
        M:_SetReddotReadCommon(UuidStr, DataMgr.ReddotNode.NewChar.Name, bDeleteCache)
      end
      if ReadUpgradeable then
        M:_SetReddotReadCommon(UuidStr, DataMgr.ReddotNode.PromoteChar.Name, bDeleteCache)
      end
    end
    if ReadNew and Content.UnitId then
      M:_SetReddotReadCommon(Content.UnitId, DataMgr.ReddotNode.NewReleasedChar.Name, bDeleteCache)
    end
  end,
  SetCharSkillReddotRead = function(self, Content, ReadNew, ReadUpgradeable, bDeleteCache)
    local NodeName = Content.Type .. CommonUtils.ObjId2Str(Content.CharUuid)
    local CacheKey = Content.SkillId
    M:_SetReddotReadCommon(CacheKey, NodeName)
  end,
  SetWeaponReddotRead = function(self, Content, ReadNew, ReadUpgradeable, bDeleteCache)
    local UuidStr = CommonUtils.ObjId2Str(Content.Uuid)
    M:_SetReddotReadCommon(UuidStr, Content.Tag, bDeleteCache)
  end,
  SetResourceReddotRead = function(self, Content, ReadNew, ReadUpgradeable, bDeleteCache)
    local ResData = DataMgr.Resource[Content.UnitId]
    if not ResData then
      local Avatar = GWorld:GetAvatar()
      if not Avatar then
        return
      end
      ResData = Avatar.Resources[Content.UnitId]
    end
    if not ResData then
      return
    end
    local bBattleItem = string.match(ResData.Type, "BattleItem")
    if not bBattleItem then
      return
    end
    if ResData.UseParam then
      M:SetGroupPhantomItemReddotRead(ResData.UseParam)
    end
    M:_SetReddotReadCommon(Content.UnitId, DataMgr.ReddotNode.ArmoryBattleItem.Name, bDeleteCache)
  end,
  SetModReddotRead = function(self, Content, ReadNew, ReadUpgradeable, bDeleteCache)
    local ApplicationType = Content.ApplicationType
    local ModId = Content.UnitId
    ApplicationType = ApplicationType or DataMgr.Mod[ModId].ApplicationType
    local NodeName = CommonConst.DataType.Mod .. ApplicationType
    M:_SetReddotReadCommon(ModId, NodeName, bDeleteCache)
  end,
  SetRecordReddotRead = function(self, Content, ReadNew, ReadUpgradeable, bDeleteCache)
    local NodeName = table.concat({
      M.FilesTabType[2],
      Content.CharId,
      Content.ReddotType
    }, "_")
    local CacheKey = table.concat({
      Content.CharId,
      Content.CharDataTarget
    }, "_")
    M:_SetReddotReadCommon(CacheKey, NodeName)
  end,
  SetCharVoiceReddotRead = function(self, Content, ReadNew, ReadUpgradeable, bDeleteCache)
    local NodeName = table.concat({
      M.FilesTabType[1],
      Content.CharId,
      Content.ReddotType
    }, "_")
    local CacheKey = table.concat({
      Content.CharId,
      Content.VoiceId
    }, "_")
    M:_SetReddotReadCommon(CacheKey, NodeName)
  end,
  SetCharAccessoryReddotRead = function(self, Content, ReadNew, ReadUpgradeable, bDeleteCache)
    local AccessoryId = Content.AccessoryId
    local Data = DataMgr.CharAccessory[AccessoryId]
    if not Data then
      return
    end
    local NodeNamePre = CommonConst.DataType.CharAccessory .. (Content.AccessoryType or Data.AccessoryType)
    for _, SkinId in ipairs(Data.Skin or {""}) do
      local NodeName = NodeNamePre .. SkinId
      M:_SetReddotReadCommon(AccessoryId, NodeName)
    end
  end,
  SetSkinReddotRead = function(self, Content, ReadNew, ReadUpgradeable, bDeleteCache)
    if not Content.CharId then
      return
    end
    local NodeName = CommonConst.DataType.Char .. CommonConst.DataType.Skin .. Content.CharId
    M:_SetReddotReadCommon(Content.SkinId, NodeName)
  end,
  SetHairReddotRead = function(self, Content, ReadNew, ReadUpgradeable, bDeleteCache)
    local NodeName
    if Content.CharId then
      NodeName = CommonConst.DataType.Char .. CommonConst.DataType.Hair .. Content.CharId
      M:_SetReddotReadCommon(Content.HairId, NodeName)
    end
    NodeName = CommonConst.DataType.Char .. CommonConst.DataType.Hair
    M:_SetReddotReadCommon(Content.HairId, NodeName)
  end,
  SetWeaponSkinReddotRead = function(self, Content, ReadNew, ReadUpgradeable, bDeleteCache)
    local SkinId = Content.SkinId
    local Data = DataMgr.WeaponSkin[SkinId]
    if not Data then
      return
    end
    local NodeName = CommonConst.DataType.WeaponSkin .. (Data.ApplicationType or "")
    M:_SetReddotReadCommon(SkinId, NodeName)
  end,
  SetWeaponAccessoryReddotRead = function(self, Content, ReadNew, ReadUpgradeable, bDeleteCache)
    local AccessoryId = Content.AccessoryId
    local Data = DataMgr.WeaponAccessory[AccessoryId]
    if not Data then
      return
    end
    if Data.StanceFXType == CommonConst.WeaponAccessoryTypes.Accessory then
      local NodeName = CommonConst.DataType.WeaponAccessory
      M:_SetReddotReadCommon(AccessoryId, NodeName)
    else
      local ModApplicationType = DataMgr.WeaponAccessoryId2ModApplicationType[AccessoryId]
      if ModApplicationType then
        local NodeName = "WeaponStanceFX" .. ModApplicationType
        M:_SetReddotReadCommon(AccessoryId, NodeName)
      end
    end
  end,
  SetPetReddotRead = function(self, Content, ReadNew, ReadUpgradeable, bDeleteCache)
    local UniqueIdStr = Content.UniqueId
    local NodeName = CommonConst.DataType.Pet
    M:_SetReddotReadCommon(UniqueIdStr, "Resource" .. NodeName, bDeleteCache)
    M:_SetReddotReadCommon(UniqueIdStr, NodeName, bDeleteCache)
    EventManager:FireEvent(EventID.OnPetReddotRead, UniqueIdStr, Content)
  end
}

function M:SetItemReddotRead(Content, ReadNew, ReadUpgradeable, bDeleteCache)
  if self.IsPreviewMode then
    return
  end
  if not Content then
    return
  end
  if SetReddotReadFunctions["Set" .. (Content.ItemType or Content.Type) .. "ReddotRead"] then
    SetReddotReadFunctions["Set" .. (Content.ItemType or Content.Type) .. "ReddotRead"](self, Content, ReadNew, ReadUpgradeable, bDeleteCache)
    if ReadNew then
      Content.IsNew = false
    end
    if ReadUpgradeable then
      Content.Upgradeable = false
    end
    M:UpdateContentRetDotType(Content)
  end
end

function M:UpdateContentRetDotType(Content)
  if Content.IsNew then
    Content.RedDotType = UIConst.RedDotType.NewRedDot
  elseif Content.Upgradeable or Content.HasReward or Content.Unlockable or Content.HasWeaponForgeReward then
    Content.RedDotType = UIConst.RedDotType.CommonRedDot
  else
    Content.RedDotType = nil
  end
  if Content.SelfWidget and Content.SelfWidget.SetRedDot then
    Content.SelfWidget:SetRedDot(Content.RedDotType)
  end
  if Content.Widget and Content.Widget.SetReddot then
    Content.Widget:SetReddot(Content.RedDotType)
  end
end

function M:TryAddNewUltraGradeCharReddot(Char)
  if Char:HasUltraGradeLevel() and not Char:IsExtraGradeLevelUnlocked() then
    return M:_TryAddNewReddotCommon(Char.CharId, DataMgr.ReddotNode.NewUltraGradeChar.Name)
  end
  return false
end

function M:SetUltraGradeCharReddotRead(CharId)
  M:_SetReddotReadCommon(CharId, DataMgr.ReddotNode.NewUltraGradeChar.Name)
end

function M:SetArchiveReddotRead(Content)
  if not Content.IsNew then
    return
  end
  Content.IsNew = false
  if Content.Upgradeable then
    Content.RedDotType = UIConst.RedDotType.CommonRedDot
  else
    Content.RedDotType = nil
  end
  if Content.SelfWidget and Content.SelfWidget.SetRedDot then
    Content.SelfWidget:SetRedDot(Content.RedDotType)
  end
  if Content.Widget and Content.Widget.SetReddot then
    Content.Widget:SetReddot(Content.RedDotType)
  end
  local NodeName
  if Content.Type == "Char" then
    NodeName = DataMgr.ReddotNode.ArchiveNewChar.Name
  elseif Content.Tag == "Melee" then
    NodeName = DataMgr.ReddotNode.ArchiveNewMelee.Name
  elseif Content.Tag == "Ranged" then
    NodeName = DataMgr.ReddotNode.ArchiveNewRanged.Name
  end
  if NodeName then
    if not ReddotManager.GetTreeNode(NodeName) then
      ReddotManager.AddNode(NodeName)
    end
    local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(NodeName)
    if 1 == CacheDetail[Content.UnitId] then
      CacheDetail[Content.UnitId] = 0
      ReddotManager.DecreaseLeafNodeCount(NodeName)
    end
  end
end

function M:SetReddotsRead(Contents, ReadNew, ReadUpgradeable)
  for _, Content in pairs(Contents) do
    self:SetItemReddotRead(Content, ReadNew, ReadUpgradeable)
  end
end

function M:TryAddNewModReddot(Mod, ModId)
  if Mod.Level > 0 then
    return
  end
  if 0 == Mod.Count then
    return
  end
  if self.IsPreviewMode then
    return
  end
  if not Mod:Data() then
    print(_G.LogTag, "红点添加失败，Mod的表数据无效，无效Id: " .. Mod.ModId)
    return false
  end
  if nil == ModId then
    ModId = Mod.ModId
  end
  self:TryAddNewModBookReddot(Mod, ModId)
  local NodeName = CommonConst.DataType.Mod .. Mod.ApplicationType
  return M:_TryAddNewReddotCommon(ModId, NodeName)
end

function M:TryAddNewModBookReddot(Mod, ModId)
  if nil == ModId then
    ModId = Mod.ModId
  end
  ModId = tonumber(ModId)
  if not ModId then
    return
  end
  local ArchiveId = DataMgr.ModId2ArchiveId and DataMgr.ModId2ArchiveId[ModId]
  if not ArchiveId then
    return
  end
  local ModArchiveInfo = DataMgr.ModGuideBookArchive[ArchiveId]
  if not ModArchiveInfo then
    return
  end
  local TabConf = DataMgr.ModGuideBookArchiveTab[ModArchiveInfo.TabId]
  if not TabConf or not TabConf.ReddotNode then
    return
  end
  local ReddotNode = TabConf.ReddotNode
  if not ReddotManager.GetTreeNode("ModArchive") then
    ReddotManager.AddNodeEx("ModArchive")
  end
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(ReddotNode)
  CacheDetail = CacheDetail or {}
  if not CacheDetail.NewNum then
    CacheDetail.NewNum = 0
  end
  if not CacheDetail.States then
    CacheDetail.States = {}
  end
  local ModBookModsViewState = EMCache:Get("ModBookModsViewState", true) or {}
  if not ModBookModsViewState[ArchiveId] then
    ModBookModsViewState[ArchiveId] = {}
  end
  local ViewState = ModBookModsViewState[ArchiveId][ModId]
  if CacheDetail.States[ModId] == true then
    return
  end
  if CacheDetail.States[ModId] == false or false == ViewState then
    return
  end
  CacheDetail.States[ModId] = true
  CacheDetail.NewNum = CacheDetail.NewNum + 1
  ReddotManager.IncreaseLeafNodeCount(ReddotNode, 1, CacheDetail)
  ModBookModsViewState[ArchiveId][ModId] = true
  EMCache:Set("ModBookModsViewState", ModBookModsViewState, true)
end

function M:TryAddNewWeaponReddot(Weapon, UuidStr)
  if self.IsPreviewMode then
    return
  end
  if not Weapon:BattleData() or not Weapon:Data() then
    print(_G.LogTag, "红点添加失败，Weapon的表数据无效，无效Id: " .. Weapon.WeaponId)
    return false
  end
  if Weapon:HasTag(CommonConst.WeaponType.UltraWeapon) then
    return false
  end
  if nil == UuidStr then
    UuidStr = CommonUtils.ObjId2Str(Weapon.Uuid)
  end
  
  local function _TryAddNewWeaponReddot(WeaponType)
    return M:_TryAddNewReddotCommon(UuidStr, WeaponType)
  end
  
  local IsNew = false
  IsNew = Weapon:HasTag(CommonConst.WeaponType.MeleeWeapon) and _TryAddNewWeaponReddot(CommonConst.WeaponType.MeleeWeapon) or IsNew
  IsNew = Weapon:HasTag(CommonConst.WeaponType.RangedWeapon) and _TryAddNewWeaponReddot(CommonConst.WeaponType.RangedWeapon) or IsNew
  local HasReward = M:TryAddWeaponRewardReddot(Weapon.WeaponId)
  return IsNew, false, HasReward
end

function M:TryAddWeaponAppearanceReddot(WeaponId)
  local WeaponData = DataMgr.Weapon[WeaponId]
  if not WeaponData or not WeaponData.SkinApplicationType then
    return
  end
  local NewMeleeAppearanceChildNodes = {}
  local NewRangedAppearanceChildNodes = {}
  for _, ApplicationType in ipairs(WeaponData.SkinApplicationType) do
    local ContrastData = DataMgr.WeaponTypeContrast[ApplicationType]
    local LeafNodeName = CommonConst.DataType.WeaponSkin .. ApplicationType
    if ContrastData and ContrastData.WeaponTagfilter == "MeleeType" then
      NewMeleeAppearanceChildNodes[LeafNodeName] = 1
      if not ReddotManager.GetTreeNode(LeafNodeName) then
        ReddotManager.AddNode(LeafNodeName, nil, 1)
      end
    elseif ContrastData and ContrastData.WeaponTagfilter == "RangedType" then
      NewRangedAppearanceChildNodes[LeafNodeName] = 1
      if not ReddotManager.GetTreeNode(LeafNodeName) then
        ReddotManager.AddNode(LeafNodeName, nil, 1)
      end
    end
  end
  if not IsEmptyTable(NewMeleeAppearanceChildNodes) then
    ReddotManager.AddNode("NewMeleeAppearance", NewMeleeAppearanceChildNodes)
  end
  if not IsEmptyTable(NewRangedAppearanceChildNodes) then
    ReddotManager.AddNode("NewRangedAppearance", NewRangedAppearanceChildNodes)
  end
end

function M:TryAddNewResourceReddot(Resource, Id)
  if self.IsPreviewMode then
    return
  end
  if not Resource:Data() then
    print(_G.LogTag, "红点添加失败，Resource的表格数据无效，无效Id: " .. Resource.ResourceId)
    return false
  end
  local ResData = Resource:Data()
  if not ResData then
    return
  end
  if nil == Id then
    Id = Resource.ResourceId
  end
  local bBattleItem = string.match(ResData.Type, "BattleItem")
  if not bBattleItem then
    return
  end
  return M:_TryAddNewReddotCommon(Id, DataMgr.ReddotNode.ArmoryBattleItem.Name)
end

function M:TryAddNewCharReddot(Char, UuidStr)
  if self.IsPreviewMode then
    return
  end
  if not Char:Data() or not Char:BattleData() then
    print(_G.LogTag, "红点添加失败，Char的表数据无效，无效CharId: " .. Char.CharId .. "无效RoleId: " .. Char.RoleId)
    return false
  end
  if nil == UuidStr then
    UuidStr = CommonUtils.ObjId2Str(Char.Uuid)
  end
  local CardUpgradeable = UpgradeUtils.CheckCharCanUpgradeCardLevel(Char)
  local UltraUpgradeable = UpgradeUtils.CheckCharCanUpgradeUltraCardLevel(Char)
  local Upgradeable = CardUpgradeable or UltraUpgradeable
  local PromoteRes = M:_TryAddNewReddotCommon(UuidStr, DataMgr.ReddotNode.PromoteChar.Name, true, not Upgradeable)
  if not Upgradeable then
    self:_SetReddotReadCommon(UuidStr, DataMgr.ReddotNode.PromoteChar.Name)
  end
  CreateOneCharAppearanceReddotInfos(Char.CharId)
  local HasReward = M:TryAddCharRewardReddot(Char.CharId)
  return M:_TryAddNewReddotCommon(UuidStr, DataMgr.ReddotNode.NewChar.Name), PromoteRes, HasReward
end

function M:TryAddCharRewardReddot(CharId)
  if self.IsPreviewMode then
    return
  end
  local Avatar = GWorld:GetAvatar()
  if Avatar:IsCharHasReward(CharId) then
    return M:_TryAddNewReddotCommon(CharId, DataMgr.ReddotNode.CharReward.Name)
  end
end

function M:TryAddWeaponRewardReddot(WeaponId)
  local Avatar = GWorld:GetAvatar()
  if Avatar:IsWeaponHasReward(WeaponId) then
    local WeaponType = CommonUtils.GetWeaponTypeById(WeaponId) or ""
    if WeaponType == CommonConst.WeaponType.MeleeWeapon then
      return M:_TryAddNewReddotCommon(WeaponId, DataMgr.ReddotNode.MeleeReward.Name)
    elseif WeaponType == CommonConst.WeaponType.RangedWeapon then
      return M:_TryAddNewReddotCommon(WeaponId, DataMgr.ReddotNode.RangedReward.Name)
    end
  end
end

function M:TryAddMeleeWeaponForgeRewardReddot()
  local Avatar = GWorld:GetAvatar()
  if Avatar:IsMeleeWeaponHasForgeReward() then
    local CacheKey = "WeaponForgeReward"
    local NodeName = DataMgr.ReddotNode.MeleeHyperWeaponForgeReward.Name
    ReddotManager.ClearLeafNodeCount(NodeName)
    local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(NodeName)
    CacheDetail[CacheKey] = nil
    return M:_TryAddNewReddotCommon(CacheKey, NodeName)
  else
    M:TryClearMeleeWeaponForgeRewardReddot()
  end
end

function M:TryClearMeleeWeaponForgeRewardReddot()
  local Avatar = GWorld:GetAvatar()
  if not Avatar:IsMeleeWeaponHasForgeReward() then
    local CacheKey = "WeaponForgeReward"
    local NodeName = DataMgr.ReddotNode.MeleeHyperWeaponForgeReward.Name
    M:_SetReddotReadCommon(CacheKey, NodeName, false)
    ReddotManager.ClearLeafNodeCount(NodeName)
    local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(NodeName)
    CacheDetail[CacheKey] = nil
  end
end

function M:TryAddRangedWeaponForgeRewardReddot()
  local Avatar = GWorld:GetAvatar()
  if Avatar:IsRangedWeaponHasForgeReward() then
    local CacheKey = "WeaponForgeReward"
    local NodeName = DataMgr.ReddotNode.RangedHyperWeaponForgeReward.Name
    ReddotManager.ClearLeafNodeCount(NodeName)
    local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(NodeName)
    CacheDetail[CacheKey] = nil
    return M:_TryAddNewReddotCommon(CacheKey, NodeName)
  else
    M:TryClearRangedWeaponForgeRewardReddot()
  end
end

function M:TryClearRangedWeaponForgeRewardReddot()
  local Avatar = GWorld:GetAvatar()
  if not Avatar:IsRangedWeaponHasForgeReward() then
    local CacheKey = "WeaponForgeReward"
    local NodeName = DataMgr.ReddotNode.RangedHyperWeaponForgeReward.Name
    M:_SetReddotReadCommon(CacheKey, NodeName, false)
    ReddotManager.ClearLeafNodeCount(NodeName)
    local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(NodeName)
    CacheDetail[CacheKey] = nil
  end
end

function M:TryAddUnlockableCharReddot(CharId)
  if self.IsPreviewMode then
    return
  end
  local Avatar = GWorld:GetAvatar()
  local Data = DataMgr.Char[CharId]
  if not Data or Data.IsNotOpen or Avatar:GetCharUuidByCharId(CharId) then
    return
  end
  local Rid = Data.CharPieceId
  local Resource = Avatar.Resources[Rid] or {Count = 0}
  if Resource.Count <= 0 then
    return
  end
  if Data.CharUnlockRequiredPiece and Data.CharUnlockRequiredPiece <= Resource.Count then
    return M:_TryAddNewReddotCommon(CharId, DataMgr.ReddotNode.UnlockableChar.Name)
  end
end

function M:TryAddNewReleasedCharReddot(CharId)
  if self.IsPreviewMode then
    return
  end
  local Data = DataMgr.Char[CharId]
  if not Data or Data.IsNotOpen or not CommonUtils.IsCurrentVersionNewRelease(CommonConst.DataType.Char, CharId) then
    return
  end
  if DataMgr.CharacterAttributeSwitch[CharId] then
    return
  end
  return M:_TryAddNewReddotCommon(CharId, DataMgr.ReddotNode.NewReleasedChar.Name)
end

function M:TryAddNewCharSkillReddot(CharSkill, Id, CharUuid, bCanLevelUp)
  if self.IsPreviewMode then
    return
  end
  if not CharSkill:Data() then
    DebugPrint("Error: 红点添加失败，CharSkill的表数据无效，无效Id: " .. CharSkill.SkillId)
    return false
  end
  if nil == Id then
    Id = CharSkill.SkillId
  end
  local UuidStr = CommonUtils.ObjId2Str(CharUuid)
  local NodeName = CommonConst.DataType.Char .. Const.Skill
  local SkillData = DataMgr.Skill[CharSkill.SkillId]
  if SkillData and SkillData[1] and SkillData[1][0] then
    if nil == bCanLevelUp then
      bCanLevelUp = true
    end
    return M:_TryAddNewReddotCommon(Id, NodeName .. UuidStr, true, not bCanLevelUp)
  end
  return false
end

function M:TryAddNewCharAccessoryReddot(AccessoryId, SkinId)
  if self.IsPreviewMode then
    return
  end
  local CharAccessoryData = DataMgr.CharAccessory[AccessoryId]
  if not CharAccessoryData then
    print(_G.LogTag, "红点添加失败，CharAccessory的表数据无效，无效Id: " .. AccessoryId)
    return false
  end
  local ReddotName = CommonConst.DataType.CharAccessory .. CharAccessoryData.AccessoryType
  SkinId = SkinId or ""
  return M:_TryAddNewReddotCommon(AccessoryId, ReddotName .. SkinId)
end

function M:TryAddNewCharSkinReddot(SkinId, CharId)
  if self.IsPreviewMode then
    return
  end
  local CharSkinData = DataMgr.Skin[SkinId]
  if not CharSkinData then
    return false
  end
  local ReddotName = CommonConst.DataType.Char .. CommonConst.DataType.Skin .. CharId
  for AccessoryType, value in pairs(CommonConst.NewCharAccessoryTypes) do
    local LeafNodeName = CommonConst.DataType.CharAccessory .. AccessoryType .. SkinId
    if not ReddotManager.GetTreeNode(LeafNodeName) then
      ReddotManager.AddNode(LeafNodeName, nil, 1)
    end
  end
  return M:_TryAddNewReddotCommon(SkinId, ReddotName)
end

function M:TryAddNewCharHairReddot(HairId, CharId)
  if self.IsPreviewMode then
    return
  end
  local CharHairData = DataMgr.Hair[HairId]
  if not CharHairData then
    return false
  end
  if CharHairData.IsCommon then
    local CommonHairNodeName = CommonConst.DataType.Char .. CommonConst.DataType.Hair
    local ReddotName = CommonHairNodeName
    return M:_TryAddNewReddotCommon(HairId, ReddotName)
  else
    local ReddotName = CommonConst.DataType.Char .. CommonConst.DataType.Hair .. (CharId or "")
    return M:_TryAddNewReddotCommon(HairId, ReddotName)
  end
end

function M:TryAddNewWeaponAccessoryReddot(AccessoryId)
  if self.IsPreviewMode then
    return
  end
  local AccessoryData = DataMgr.WeaponAccessory[AccessoryId]
  if not AccessoryData then
    return false
  end
  if AccessoryData.StanceFXType ~= CommonConst.WeaponAccessoryTypes.Accessory then
    return
  end
  local ReddotName = CommonConst.DataType.WeaponAccessory
  return M:_TryAddNewReddotCommon(AccessoryId, ReddotName)
end

function M:TryAddNewWeaponStanceFXReddot(AccessoryId)
  if self.IsPreviewMode then
    return
  end
  local AccessoryData = DataMgr.WeaponAccessory[AccessoryId]
  if not AccessoryData then
    return false
  end
  local ModApplicationType = DataMgr.WeaponAccessoryId2ModApplicationType[AccessoryId]
  if ModApplicationType then
    local ReddotName = "WeaponStanceFX" .. ModApplicationType
    return M:_TryAddNewReddotCommon(AccessoryId, ReddotName)
  end
end

function M:TryAddNewWeaponSkinReddot(SkinId)
  if self.IsPreviewMode then
    return
  end
  local WeaponSkinData = DataMgr.WeaponSkin[SkinId]
  if not WeaponSkinData then
    return false
  end
  local ReddotName = CommonConst.DataType.WeaponSkin .. (WeaponSkinData.ApplicationType or "")
  return M:_TryAddNewReddotCommon(SkinId, ReddotName)
end

function M:GetWeaponAppearanceReddotCount(WeaponId)
  local NewSkinCount = 0
  local Data = DataMgr.Weapon[WeaponId]
  if Data and Data.SkinApplicationType then
    for _, value in pairs(Data.SkinApplicationType) do
      local NodeName = CommonConst.DataType.WeaponSkin .. (value or "")
      local NewSkinNode = ReddotManager.GetTreeNode(NodeName)
      NewSkinCount = NewSkinCount + (NewSkinNode and NewSkinNode.Count or 0)
    end
  end
  local NewAccessoryNode = ReddotManager.GetTreeNode(CommonConst.DataType.WeaponAccessory)
  local NewAccessoryCount = NewAccessoryNode and NewAccessoryNode.Count or 0
  local BattleWeaponData = DataMgr.BattleWeapon[WeaponId]
  local NewWeaponStanceFXCount = 0
  if BattleWeaponData.ModApplicationType then
    for key, ApplicationType in pairs(BattleWeaponData.ModApplicationType) do
      local NewAccessoryNode = ReddotManager.GetTreeNode("WeaponStanceFX" .. ApplicationType)
      NewWeaponStanceFXCount = NewWeaponStanceFXCount + (NewAccessoryNode and NewAccessoryNode.Count or 0)
    end
  end
  return {
    TotalCount = NewAccessoryCount + NewAccessoryCount + NewWeaponStanceFXCount,
    NewSkinCount = NewSkinCount,
    NewAccessoryCount = NewAccessoryCount,
    NewWeaponStanceFXCount = NewWeaponStanceFXCount
  }
end

function M:TryAddNewCharVoiceReddot(VoiceData, CacheKey)
  if self.IsPreviewMode then
    return
  end
  CacheKey = CacheKey or table.concat({
    VoiceData.CharId,
    VoiceData.VoiceId
  }, "_")
  local ReddotName = table.concat({
    M.FilesTabType[1],
    VoiceData.CharId,
    VoiceData.VoiceType
  }, "_")
  return M:_TryAddNewReddotCommon(CacheKey, ReddotName)
end

function M:TryAddNewRecordReddot(RecordData, CacheKey)
  if self.IsPreviewMode then
    return
  end
  CacheKey = CacheKey or table.concat({
    RecordData.CharId,
    RecordData.CharDataTarget
  }, "_")
  local ReddotName = table.concat({
    M.FilesTabType[2],
    RecordData.CharId,
    RecordData.CharDataType
  }, "_")
  return M:_TryAddNewReddotCommon(CacheKey, ReddotName)
end

function M:TryAddNewPetReddot(Pet, UniqueId)
  if self.IsPreviewMode then
    return
  end
  if not Pet:Data() or not Pet:BattleData() then
    print(_G.LogTag, "红点添加失败，宠物的表数据无效，无效Id: " .. Pet.PetId)
    return false
  end
  if nil == UniqueId then
    UniqueId = Pet.UniqueId
  end
  local NodeName = CommonConst.DataType.Pet
  if Pet:IsResourcePet() then
    M:_TryAddNewReddotCommon(UniqueId, "Resource" .. NodeName)
  end
  local Res = M:_TryAddNewReddotCommon(UniqueId, NodeName, false, false, NodeName)
  return Res
end

function M:_TryAddNewReddotCommon(CacheKey, NodeName, Recyclable, bDontIncrease, ModelName)
  if not ReddotManager.GetTreeNode(NodeName) then
    ReddotManager.AddNode(NodeName, nil, 1, nil, ModelName)
  end
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(NodeName)
  if not CacheDetail then
    DebugPrint(Traceback(ErrorTag, "CacheDetail为空: " .. NodeName))
    return
  end
  if not CacheDetail[CacheKey] or Recyclable and 0 == CacheDetail[CacheKey] then
    if not bDontIncrease then
      CacheDetail[CacheKey] = 1
      ReddotManager.IncreaseLeafNodeCount(NodeName)
    else
      CacheDetail[CacheKey] = 0
    end
  end
  return 1 == CacheDetail[CacheKey]
end

function M:_SetReddotReadCommon(CacheKey, NodeName, bDeleteCache)
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(NodeName)
  if not CacheDetail then
    DebugPrint(WarningTag, LXYTag, "军械库红点没有这个缓存 " .. (NodeName or ""))
    return
  end
  if not CacheDetail[CacheKey] then
    DebugPrint(WarningTag, LXYTag, NodeName .. "军械库红点缓存没有这个key " .. (CacheKey or ""))
    return
  end
  if 1 == CacheDetail[CacheKey] then
    CacheDetail[CacheKey] = 0
    ReddotManager.DecreaseLeafNodeCount(NodeName)
  end
  if bDeleteCache then
    CacheDetail[CacheKey] = nil
  end
end

function M:SetIsPreviewMode(IsPreviewMode)
  self.IsPreviewMode = IsPreviewMode
end

function M:GetIsPreviewMode()
  return self.IsPreviewMode
end

function M:SwitchPreviewTargetState(PreviewTargetState)
  if not self:HasAvatar(PreviewTargetState) then
    return
  end
  self.CurPreviewTargetState = PreviewTargetState
  EventManager:FireEvent(EventID.OnArmoryPreviewModeStateChanged, self.CurPreviewTargetState)
end

function M:GetPreviewTargetState()
  return self.CurPreviewTargetState
end

function M:GetDummyAvatar(State)
  State = State or self.CurPreviewTargetState
  if State == self.PreviewTargetStates.Prime then
    return self.DummyAvatar_Prime
  elseif State == self.PreviewTargetStates.Max then
    return self.DummyAvatar_Max
  elseif State == self.PreviewTargetStates.Custom then
    return self.DummyAvatar_Custom
  end
end

function M:DestroyDummyAvatar(State)
  if State then
    if State == self.PreviewTargetStates.Prime then
      self.DummyAvatar_Prime = nil
    elseif State == self.PreviewTargetStates.Max then
      self.DummyAvatar_Max = nil
    elseif State == self.PreviewTargetStates.Custom then
      self.DummyAvatar_Custom = nil
    end
  else
    self.DummyAvatar_Max = nil
    self.DummyAvatar_Prime = nil
    self.DummyAvatar_Custom = nil
    self.CurPreviewTargetState = nil
  end
end

local _NeedResetUuid = true

function M:DontResetUuid(bDontReset)
  _NeedResetUuid = not bDontReset
end

local _Uuid = 1

local function _ResetUuid()
  if _NeedResetUuid then
    _Uuid = 1
  end
end

local function _NextUuid()
  local uuid = _Uuid
  _Uuid = _Uuid + 1
  return uuid
end

local function _CreateDummyAvatarBase(DummyAvatar, _Params)
  DummyAvatar.Chars = {}
  DummyAvatar.CommonChars = {}
  DummyAvatar.Weapons = {}
  DummyAvatar.UWeapons = {}
  DummyAvatar.Pets = {}
  DummyAvatar.Mods = {}
  DummyAvatar.CharAccessorys = {}
  DummyAvatar.WeaponId2UWeapon = {}
  DummyAvatar.CurrentPet = DummyAvatar.CurrentPet or 0
  
  function DummyAvatar.CheckUIUnlocked()
    return true
  end
  
  DummyAvatar.CheckHairEnough = GWorld:GetAvatar().CheckHairEnough
  DummyAvatar.CreateInfo2Uuids = {
    Chars = {},
    Weapons = {},
    Pets = {}
  }
  DummyAvatar.CommonCharHairs = {}
  DummyAvatar.Sex = _Params.Sex or GWorld:GetAvatar().Sex
end

local function _UnlockModSlot(Target, TargetInfo)
  if TargetInfo and TargetInfo.ModSlotUnlock then
    for i = 1, #TargetInfo.ModSlotUnlock do
      if TargetInfo.ModSlotUnlock[i] < Target.EnhanceLevel then
        Target.ModSuits[Target.ModSuitIndex][i]:UnLock()
        Target.ModSlotStatus[i] = CommonConst.CommonStatus.UnLock
      end
    end
  end
end

local function _DummyAvatarCreateMod(FakeUuid, ModId, Level, CardLevel)
  local Mod = ModCom.ModDict:NewMod(FakeUuid, ModId, Level)
  Mod.CurrentModCardLevel = CardLevel
  Mod.IsOriginal = Level > 0
  Mod.LockState = 1
  return Mod
end

local function _DummyAvatarCreateWeapon(Uuid, WeaponId, Level, NeedEnhance, ModSuitIndex)
  local weapon = WeaponCom.WeaponDict:NewWeapon(Uuid, WeaponId, Level)
  weapon:InitAppearance()
  NeedEnhance = NeedEnhance or true
  if DataMgr.WeaponBreak[WeaponId] ~= nil then
    local WeaponBreak = DataMgr.WeaponBreak[WeaponId]
    for i = 1, #WeaponBreak do
      if NeedEnhance then
        if Level >= WeaponBreak[i].WeaponBreakLevel then
          weapon.EnhanceLevel = WeaponBreak[i].WeaponBreakNum
        end
      elseif Level > WeaponBreak[i].WeaponBreakLevel then
        weapon.EnhanceLevel = WeaponBreak[i].WeaponBreakNum
      end
    end
  end
  if ModSuitIndex then
    weapon.ModSuitIndex = ModSuitIndex
  end
  local WeaponInfo = DataMgr.Weapon[weapon.WeaponId]
  _UnlockModSlot(weapon, WeaponInfo)
  return weapon
end

local function _AddWeaponToDummyAvatar(DummyAvatar, Weapon, WeaponInfo)
  DummyAvatar.Weapons[Weapon.Uuid] = Weapon
  DummyAvatar.CreateInfo2Uuids.Weapons[WeaponInfo] = Weapon.Uuid
end

local function _DummyAvatarCreateUWeapon(WeaponId, Level, EnhanceLevel, ModSuitIndex)
  local info = DataMgr.UWeapon[WeaponId]
  if not info or not DataMgr.WeaponLevelUp[Level] then
    return
  end
  local weapon = WeaponCom.UWeaponDict:NewWeapon(_NextUuid(), WeaponId, Level)
  weapon.EnhanceLevel = EnhanceLevel
  if ModSuitIndex then
    weapon.ModSuitIndex = ModSuitIndex
  end
  local WeaponInfo = DataMgr.UWeapon[weapon.WeaponId]
  _UnlockModSlot(weapon, WeaponInfo)
  return weapon
end

local function _CharInitUltraWeapon(DummyAvatar, Char, Level)
  if not Char or not Char.UWeapon then
    return
  end
  for i, v in ipairs(Char.UWeapon) do
    local NewUWeapon = _DummyAvatarCreateUWeapon(v, Level, Char.EnhanceLevel)
    if NewUWeapon then
      Char.UWeaponEids:Append(NewUWeapon.Uuid)
      DummyAvatar.UWeapons[NewUWeapon.Uuid] = NewUWeapon
      DummyAvatar.WeaponId2UWeapon[NewUWeapon.WeaponId] = NewUWeapon
    end
  end
end

local function _InitCharSetCharAppearanceAccessory(DummyAvatar, Char)
  if not Char then
    return
  end
  local DefaultAccessory = Char.DefaultAccessory
  if not DefaultAccessory then
    return
  end
  for AccessoryType, AccessoryId in pairs(DefaultAccessory) do
    table.insert(DummyAvatar.CharAccessorys, AccessoryId)
    local CharAccessoryTypeIndex = CommonConst.NewCharAccessoryTypes[AccessoryType]
    for AppearanceIndex, AppearanceSuit in pairs(Char.AppearanceSuits) do
      AppearanceSuit.Accessory[CharAccessoryTypeIndex] = AccessoryId
    end
  end
end

local function _DummyAvatarCreateChar(DummyAvatar, Uuid, CharId, Level, NeedEnhance, ModSuitIndex)
  local char = CharCom.CharDict:NewChar(Uuid, CharId, Level)
  NeedEnhance = NeedEnhance or true
  if DataMgr.CharBreak[CharId] ~= nil then
    local CharBreak = DataMgr.CharBreak[CharId]
    for i = 1, #CharBreak do
      if NeedEnhance then
        if Level >= CharBreak[i].CharBreakLevel then
          char.EnhanceLevel = CharBreak[i].CharBreakNum
        end
      elseif Level > CharBreak[i].CharBreakLevel then
        char.EnhanceLevel = CharBreak[i].CharBreakNum
      end
    end
  end
  if ModSuitIndex then
    char.ModSuitIndex = ModSuitIndex
  end
  local CharInfo = DataMgr.Char[char.CharId]
  _UnlockModSlot(char, CharInfo)
  char:UpdateSkill()
  _CharInitUltraWeapon(DummyAvatar, char, Level)
  _InitCharSetCharAppearanceAccessory(DummyAvatar, char)
  DummyAvatar.CommonChars[CharId] = CharacterCommon.CommonCharDict:NewCommonChar(CharId)
  return char
end

local function _AddCharToDummyAvatar(DummyAvatar, Char, CharInfo)
  DummyAvatar.Chars[Char.Uuid] = Char
  DummyAvatar.CreateInfo2Uuids.Chars[CharInfo] = Char.Uuid
end

local function _DummyAvatarCreatePet(PetId, UniqueId)
  local Pet = PetCom.Pet(PetId, UniqueId)
  local PetType = DataMgr.Pet[Pet.PetId] and DataMgr.Pet[Pet.PetId].PetType
  local PetBreak = DataMgr.PetBreak[Pet.PetId] and DataMgr.PetBreak[Pet.PetId][Pet.BreakNum]
  if PetType == CommonConst.PetType.Consumable then
  else
    for i = Pet.Entry:Length() + 1, PetBreak.EntryNum do
      Pet.Entry:Append(0)
    end
  end
  Pet.Entry = Pet.Entry
  return Pet
end

local function _AddPetToDummyAvatar(DummyAvatar, Pet, PetInfo)
  DummyAvatar.Pets[Pet.UniqueId] = Pet
  DummyAvatar.CreateInfo2Uuids.Pets[Pet.UniqueId] = PetInfo
end

local function _CreateDummyAvatarPrime(DummyAvatar, _Params)
  _CreateDummyAvatarBase(DummyAvatar, _Params)
  local Level = 1
  _ResetUuid()
  if _Params.CharIds then
    for i, CharId in ipairs(_Params.CharIds) do
      local Char = _DummyAvatarCreateChar(DummyAvatar, _NextUuid(), CharId, Level, 1)
      if _Params.CurrentChar == CharId then
        DummyAvatar.CurrentChar = Char.Uuid
      end
      for _, value in ipairs(Char.Skills) do
        value:Lock()
      end
      _AddCharToDummyAvatar(DummyAvatar, Char, CharId)
    end
  end
  DummyAvatar.WeaponForgeLevel = 0
  if _Params.WeaponIds then
    for i, WeaponId in ipairs(_Params.WeaponIds) do
      local Weapon = _DummyAvatarCreateWeapon(_NextUuid(), WeaponId, Level, 1)
      if _Params.MeleeWeapon == WeaponId then
        DummyAvatar.MeleeWeapon = Weapon.Uuid
      end
      if _Params.RangedWeapon == WeaponId then
        DummyAvatar.RangedWeapon = Weapon.Uuid
      end
      if HyperWeaponUtils.IsHyperWeapon(WeaponId) then
        Weapon.HyperCardLevel = 0
        Weapon.HyperTalent = {}
      end
      _AddWeaponToDummyAvatar(DummyAvatar, Weapon, WeaponId)
    end
  end
  if _Params.PetIds then
    for i, PetId in ipairs(_Params.PetIds) do
      local Pet = _DummyAvatarCreatePet(PetId, _NextUuid())
      if _Params.CurrentPet == PetId then
        DummyAvatar.CurrentPet = Pet.UniqueId or DummyAvatar.CurrentPet
      end
      _AddPetToDummyAvatar(DummyAvatar, Pet, PetId)
    end
  end
end

local function _CreateDummyAvatarMax(DummyAvatar, _Params)
  _CreateDummyAvatarBase(DummyAvatar, _Params)
  local Level = 1
  _ResetUuid()
  if _Params.CharIds then
    for i, CharId in ipairs(_Params.CharIds) do
      Level = DataMgr.Char[CharId].CharMaxLevel
      local Char = _DummyAvatarCreateChar(DummyAvatar, _NextUuid(), CharId, Level, 1)
      if _Params.CurrentChar == CharId then
        DummyAvatar.CurrentChar = Char.Uuid
      end
      Char:SetGradeLevel(DataMgr.GlobalConstant.CharCardLevelMax.ConstantValue)
      if DataMgr.UltraCharCardLevelUp[CharId] then
        Char.ExtraGradeLevel = 1
      end
      for _, Skill in pairs(Char.Skills) do
        Skill:UnLock()
        if DataMgr.SkillLevelUp[Skill.SkillId] then
          while Skill:LevelUp() do
          end
        end
      end
      for _, SkillNodes in ipairs(Char.SkillTree) do
        for _, SkillNode in ipairs(SkillNodes) do
          SkillNode:UnLock()
        end
      end
      _AddCharToDummyAvatar(DummyAvatar, Char, CharId)
    end
  end
  DummyAvatar.WeaponForgeLevel = 5
  if _Params.WeaponIds then
    for i, WeaponId in ipairs(_Params.WeaponIds) do
      Level = DataMgr.Weapon[WeaponId].WeaponMaxLevel
      local Weapon = _DummyAvatarCreateWeapon(_NextUuid(), WeaponId, Level, 1)
      if _Params.MeleeWeapon == WeaponId then
        DummyAvatar.MeleeWeapon = Weapon.Uuid
      end
      if _Params.RangedWeapon == WeaponId then
        DummyAvatar.RangedWeapon = Weapon.Uuid
      end
      if HyperWeaponUtils.IsHyperWeapon(WeaponId) then
        local CardLevelMax = HyperWeaponUtils.GetMaxForgeLevel(WeaponId)
        Weapon:SetHyperCardLevel(CardLevelMax)
        Weapon.HyperTalent = {}
        for Level = 1, CardLevelMax do
          Weapon.HyperTalent[i] = HyperWeaponUtils.GetTalents(WeaponId, Level)
        end
      else
        local WeaponCardLevelData = DataMgr.WeaponCardLevel[WeaponId]
        local CardLevelMax = WeaponCardLevelData and WeaponCardLevelData.CardLevelMax
        if CardLevelMax then
          Weapon:SetGradeLevel(false, CardLevelMax)
        end
      end
      _AddWeaponToDummyAvatar(DummyAvatar, Weapon, WeaponId)
    end
  end
  if _Params.PetIds then
    for i, PetId in ipairs(_Params.PetIds) do
      local Pet = _DummyAvatarCreatePet(PetId, _NextUuid())
      if _Params.CurrentPet == PetId then
        DummyAvatar.CurrentPet = Pet.UniqueId or DummyAvatar.CurrentPet
      end
      local BreakConf = Pet:BreakData()
      Pet.BreakNum = BreakConf and #BreakConf or 0
      Pet.Level = Pet:GetMaxLevel()
      _AddPetToDummyAvatar(DummyAvatar, Pet, PetId)
    end
  end
end

local function _SetUpModForTarget(DummyAvatar, Target, TargetInfo)
  if TargetInfo.SlotData and TargetInfo.ModSuitIndex and Target.ModSuits then
    for SlotId, Slot in pairs(Target.ModSuits[TargetInfo.ModSuitIndex]) do
      local SlotData = TargetInfo.SlotData[SlotId] or {
        SlotId = SlotId,
        Polarity = -1,
        ModEid = -1
      }
      local SlotStatus = Target.ModSlotStatus[SlotId]
      Slot:Init(SlotData.SlotId, SlotData.Polarity, SlotStatus, SlotData.ModEid)
      Target["ModSuit_" .. TargetInfo.ModSuitIndex][SlotId] = SlotData.ModEid or -1
      Target.ModSlotPolarity[SlotId] = SlotData.Polarity
    end
  end
  for _, ModData in ipairs(TargetInfo.ModData or {}) do
    local Mod = _DummyAvatarCreateMod(ModData.Uuid, ModData.ModId, ModData.Level, ModData.CurrentModCardLevel)
    if Target.SetExtralModVolume then
      Target:SetExtralModVolume(Mod:CalcExtralCharVolume(), TargetInfo.ModSuitIndex)
    end
    if Target:GetTypeName() == "Char" then
      table.insert(Mod.CharUuids, Target.Uuid)
    else
      table.insert(Mod.WeaponUuids, Target.Uuid)
    end
    DummyAvatar.Mods[Mod.Uuid] = Mod
  end
end

function M._CreateDummyAvatarCustom(DummyAvatar, _Params)
  _CreateDummyAvatarBase(DummyAvatar, _Params)
  _ResetUuid()
  for i, CharInfo in ipairs(_Params.CharInfos or {}) do
    local Char = _DummyAvatarCreateChar(DummyAvatar, _NextUuid(), CharInfo.RoleId, CharInfo.Level, 1, CharInfo.ModSuitIndex)
    if _Params.CurrentChar == CharInfo then
      DummyAvatar.CurrentChar = Char.Uuid
    end
    Char.Exp = CharInfo.Exp
    Char.GradeLevel = CharInfo.GradeLevel
    Char.ExtraGradeLevel = CharInfo.ExtraGradeLevel
    if CharInfo.EnhanceLevel then
      Char.EnhanceLevel = CharInfo.EnhanceLevel
    end
    local AppearanceSuit = Char.AppearanceSuits[Char.CurrentAppearanceIndex]
    AppearanceSuit.SkinId = CharInfo.SkinId or AppearanceSuit.SkinId
    AppearanceSuit.HairId = CharInfo.HairId or AppearanceSuit.HairId
    if CharInfo.AppearanceSuit then
      AppearanceSuit.SkinId = CharInfo.AppearanceSuit.SkinId or AppearanceSuit.SkinId
      AppearanceSuit.HairId = CharInfo.AppearanceSuit.HairId or AppearanceSuit.HairId
      local AccessorySuit = CharInfo.AppearanceSuit.AccessorySuit
      if AccessorySuit then
        for key, value in pairs(AccessorySuit) do
          AppearanceSuit.Accessory[key] = value
        end
      end
      AppearanceSuit.AccessoryCustomParams = CharInfo.AppearanceSuit.AccessoryCustomParams
    end
    local SkilMap = {}
    if CharInfo.SkillInfos then
      for _, value in ipairs(Char.Skills) do
        SkilMap[value.SkillId] = value
        for _, InfoValue in ipairs(CharInfo.SkillInfos) do
          if InfoValue.SkillId == value.SkillId then
            break
          end
        end
        value.LockState = 1
      end
      for _, value in ipairs(CharInfo.SkillInfos) do
        local Skill = SkilMap[value.SkillId]
        if Skill then
          local SkillData = DataMgr.SkillLevelUp[Skill.SkillId]
          local SkinInfo = SkillData and value.SkillInfo
          if SkinInfo and SkinInfo.Level then
            Skill.ExtraLevel = SkinInfo.ExtraLevel or 0
            while SkillData[Skill.Level] and Skill.Level < SkinInfo.Level do
              Skill:LevelUp()
            end
          end
        end
      end
    end
    if CharInfo.SkillTreeInfos then
      for BranchIdx, SkillNodes in ipairs(Char.SkillTree) do
        local BranchInfo = CharInfo.SkillTreeInfos[BranchIdx]
        if BranchInfo then
          for NodeIdx, SkillNode in ipairs(SkillNodes) do
            if BranchInfo[NodeIdx] then
              SkillNode.LockState = BranchInfo[NodeIdx].LockState
            end
          end
        end
      end
    end
    _SetUpModForTarget(DummyAvatar, Char, CharInfo)
    _AddCharToDummyAvatar(DummyAvatar, Char, CharInfo)
    local CommonChar = DummyAvatar.CommonChars[Char.CharId]
    local AppearanceSuit = CharInfo.AppearanceSuit
    if AppearanceSuit and CommonChar then
      if AppearanceSuit.SkinId then
        CommonChar:AddSkin(AppearanceSuit.SkinId)
        local Skin = CommonChar:GetSkin(AppearanceSuit.SkinId)
        if Skin then
          Skin.Level = AppearanceSuit.SkinLevel or Skin.Level or 1
          Skin.SelectedLevel = AppearanceSuit.SkinLevel or Skin.SelectedLevel or 1
          local CurrentPlanIndex = Skin.CurrentPlanIndex or 1
          for i, value in pairs(AppearanceSuit.Colors or {}) do
            if Skin.Colors[CurrentPlanIndex] then
              Skin.Colors[CurrentPlanIndex][i] = value
            end
          end
        end
      end
      local HairId = AppearanceSuit.HairId
      local Hair
      if HairId then
        local HairData = DataMgr.Hair[HairId]
        if HairData then
          if HairData.CharId and HairData.CharId == Char.CharId then
            CommonChar:AddHair(HairId)
            Hair = CommonChar:GetHair(HairId)
          elseif HairData.IsCommon then
            DummyAvatar.CommonCharHairs[HairId] = true
          end
        end
      end
      if Hair and type(AppearanceSuit.HairColors) == "table" then
        if type(AppearanceSuit.HairColors[1]) == "table" then
          for PlanIdx, PlanColors in pairs(AppearanceSuit.HairColors) do
            if Hair.Colors[PlanIdx] and type(PlanColors) == "table" then
              for PartIdx, ColorId in pairs(PlanColors) do
                Hair.Colors[PlanIdx][PartIdx] = ColorId
              end
            end
          end
        elseif Hair.Colors[1] then
          for Index, Color in pairs(AppearanceSuit.HairColors) do
            Hair.Colors[1][Index] = Color
          end
        end
      end
    end
  end
  DummyAvatar.WeaponForgeLevel = _Params.WeaponForgeLevel or 0
  for i, WeaponInfo in ipairs(_Params.WeaponInfos or {}) do
    local Weapon = _DummyAvatarCreateWeapon(_NextUuid(), WeaponInfo.WeaponId, WeaponInfo.Level, 1, WeaponInfo.ModSuitIndex)
    if _Params.MeleeWeapon == WeaponInfo then
      DummyAvatar.MeleeWeapon = Weapon.Uuid
    end
    if _Params.RangedWeapon == WeaponInfo then
      DummyAvatar.RangedWeapon = Weapon.Uuid
    end
    Weapon.Exp = WeaponInfo.Exp
    Weapon.GradeLevel = WeaponInfo.GradeLevel
    Weapon.HyperCardLevel = WeaponInfo.HyperCardLevel
    Weapon.EnhanceLevel = WeaponInfo.EnhanceLevel
    Weapon.HyperTalent = WeaponInfo.HyperTalent
    local AppearanceInfo = WeaponInfo.AppearanceInfo or {
      Colors = {},
      AccessoryId = -1
    }
    local Appearance = Weapon:GetAppearance()
    if Appearance then
      Appearance.Accessory = Appearance.Accessory or {}
      Appearance.Accessory[1] = AppearanceInfo.AccessoryId
      if AppearanceInfo.SkinId then
        Appearance.SkinId = AppearanceInfo.SkinId
        if Appearance.SkinId > 0 then
          Weapon:AddSkin(Appearance.SkinId)
        end
      end
    end
    local Skin = Weapon:GetCurrentSkin()
    if Skin then
      for key, value in pairs(Skin.SpecialColor) do
        Skin.SpecialColor[key] = AppearanceInfo.Colors.SpecialColor or Skin.SpecialColor[key]
      end
      local Colors = AppearanceInfo.Colors.Colors
      if Colors then
        for key, value in pairs(Colors) do
          for PlanIdx, _ in pairs(Skin.Colors) do
            Skin.Colors[PlanIdx][key] = value
          end
        end
      end
    end
    _SetUpModForTarget(DummyAvatar, Weapon, WeaponInfo)
    _AddWeaponToDummyAvatar(DummyAvatar, Weapon, WeaponInfo)
  end
  for i, UWeaponInfo in ipairs(_Params.UWeaponInfos or {}) do
    local UWeapon
    if DummyAvatar.WeaponId2UWeapon[UWeaponInfo.WeaponId] then
      UWeapon = DummyAvatar.WeaponId2UWeapon[UWeaponInfo.WeaponId]
      UWeapon.ModSuitIndex = UWeaponInfo.ModSuitIndex
      UWeapon.Level = UWeaponInfo.Level
    else
      UWeapon = _DummyAvatarCreateUWeapon(UWeaponInfo.WeaponId, UWeaponInfo.Level, UWeaponInfo.EnhanceLevel, UWeaponInfo.ModSuitIndex)
    end
    UWeapon.Exp = UWeaponInfo.Exp
    UWeapon.GradeLevel = UWeaponInfo.GradeLevel
    UWeapon.EnhanceLevel = UWeaponInfo.EnhanceLevel
    _SetUpModForTarget(DummyAvatar, UWeapon, UWeaponInfo)
    DummyAvatar.UWeapons[UWeapon.Uuid] = UWeapon
  end
  for i, PetInfo in ipairs(_Params.PetInfos or {}) do
    local Pet = _DummyAvatarCreatePet(PetInfo.PetId, _NextUuid())
    if _Params.CurrentPet == PetInfo then
      DummyAvatar.CurrentPet = Pet.UniqueId or DummyAvatar.CurrentPet
    end
    Pet.Level = PetInfo.Level or 1
    Pet.Exp = PetInfo.Exp or 0
    Pet.BreakNum = PetInfo.BreakNum or 0
    Pet.Name = PetInfo.Name or ""
    if PetInfo.EntryIds then
      for index, value in ipairs(PetInfo.EntryIds) do
        Pet.Entry[index] = value
      end
    end
    _AddPetToDummyAvatar(DummyAvatar, Pet, PetInfo)
  end
end

function M:CreateDummyAvatar(Params)
  if Params.CharIds or Params.WeaponIds or Params.PetIds then
    self.DummyAvatar_Prime = {}
    self.DummyAvatar_Max = {}
    _CreateDummyAvatarPrime(self.DummyAvatar_Prime, Params)
    _CreateDummyAvatarMax(self.DummyAvatar_Max, Params)
  end
  self:CreateDummyAvatarByDumpInfo(Params)
end

function M:CreateNewDummyAvatar(State, Params)
  local DummyAvatar = {}
  if State == self.PreviewTargetStates.Prime then
    _CreateDummyAvatarPrime(DummyAvatar, Params)
  elseif State == self.PreviewTargetStates.Max then
    _CreateDummyAvatarMax(DummyAvatar, Params)
  elseif State == self.PreviewTargetStates.Custom then
    self._CreateDummyAvatarCustom(DummyAvatar, Params)
  end
  return DummyAvatar
end

function M:CreateDummyAvatarByDumpInfo(Params)
  if Params.CharInfos or Params.WeaponInfos or Params.PetInfos then
    self.DummyAvatar_Custom = {}
    self._CreateDummyAvatarCustom(self.DummyAvatar_Custom, Params)
  end
end

function M:SetTemporaryAvatar(Avatar)
  self.TemporaryAvatar = Avatar
end

function M:GetAvatar()
  return self.TemporaryAvatar or self:GetDummyAvatar() or GWorld:GetAvatar()
end

function M:HasAvatar(PreviewTargetState)
  if PreviewTargetState == self.PreviewTargetStates.Prime then
    return not not self.DummyAvatar_Prime
  elseif PreviewTargetState == self.PreviewTargetStates.Max then
    return not not self.DummyAvatar_Max
  elseif PreviewTargetState == self.PreviewTargetStates.Custom then
    return not not self.DummyAvatar_Custom
  end
end

function M:GetPhantomWeaponUuid(PhantomResourceId)
  local Avatar = self:GetAvatar()
  local PhantomResource = Avatar.Resources[PhantomResourceId]
  return PhantomResource and PhantomResource.WeaponUuid
end

function M:GetCharByUuid(Uuid)
  local Avatar = self:GetAvatar()
  return Avatar.Chars[Uuid]
end

function M:GetWeaponByUuid(Uuid)
  local Avatar = self:GetAvatar()
  return Avatar.Weapons[Uuid] or Avatar.UWeapons[Uuid]
end

function M:GetCharNoneAccessoryIconPaths()
  local AccessoryIconPaths = {}
  for _, value in pairs(CommonConst.CharAccessoryTypes) do
    AccessoryIconPaths[value] = "/Game/UI/Texture/Dynamic/Atlas/Tab/T_Tab_Fashion_" .. value .. ".T_Tab_Fashion_" .. value
  end
  return AccessoryIconPaths
end

function M:GetWeaponNoneAccessoryIconPaths()
  local AccessoryIconPaths = {
    [CommonConst.WeaponAccessoryTypes.Accessory] = DataMgr.AppearanceTab[3].IconPath,
    [CommonConst.WeaponAccessoryTypes.RunAttack] = DataMgr.AppearanceTab[5].IconPath
  }
  return AccessoryIconPaths
end

function M:ExtraProcessCharAttrs(AttrTable, MeleeWeapon, RangedWeapon, Char)
  if MeleeWeapon and RangedWeapon and Char then
    local Avatar = GWorld:GetAvatar()
    local BaseHyperTriggerRate = AttrTable.HyperTriggerRate
    local MeleeAttrs = MeleeWeapon:DumpDefaultBattleAttr(Avatar, {Char = Char}).TotalValues
    local RangedAttrs = RangedWeapon:DumpDefaultBattleAttr(Avatar, {Char = Char}).TotalValues
    local HyperTriggerRateStartValue = DataMgr.AttrLimit.MaxTriggerProbability.CovertStartValue
    AttrTable.HyperTriggerRate = URuntimeCommonFunctionLibrary.CalcCharHyperTriggerRate(BaseHyperTriggerRate, HyperTriggerRateStartValue, MeleeAttrs.TriggerProbability, RangedAttrs.TriggerProbability, MeleeAttrs.HyperTriggerConvertRate, RangedAttrs.HyperTriggerConvertRate)
  end
  if Char then
    AttrTable.ExcelWeaponTag = UIUtils.GetExcelWeaponTagString(Char.CharId)
  end
end

function M:InsertWeaponTypeImpl(WeaponId, AttrTable)
  local WeaponTypeKey = "WeaponType"
  local AttrConfigData = DataMgr.AttrConfig[WeaponTypeKey]
  if not AttrConfigData or not AttrConfigData.ShowInInspector then
    return
  end
  local BattleWeaponData = DataMgr.BattleWeapon[WeaponId]
  if not BattleWeaponData or not BattleWeaponData.WeaponTag then
    return
  end
  for _, v in pairs(BattleWeaponData.WeaponTag) do
    local WeaponTagData = DataMgr.WeaponTag[v]
    if WeaponTagData and WeaponTagData.WeaponTagfilter and (WeaponTagData.WeaponTagfilter == "RangedType" or WeaponTagData.WeaponTagfilter == "MeleeType") then
      if "Bow" == v then
        local BowTag
        for _, tag in pairs(BattleWeaponData.WeaponTag) do
          if "Bow01" == tag then
            BowTag = tag
          end
        end
        WeaponTagData = DataMgr.WeaponTag[BowTag or "Bow02"] or {}
      end
      if WeaponTagData.WeaponTagTextmap then
        AttrTable[WeaponTypeKey] = GText(WeaponTagData.WeaponTagTextmap)
        break
      end
    end
  end
end

function M:InitAllCharRecordReddot()
  local EMCache = require("EMCache.EMCache")
  if not EMCache then
    return false
  end
  local Avatar = GWorld:GetAvatar()
  local IsInit = EMCache:Get("IsInitCharRecord", true)
  local CharModel = require("BluePrints.Common.MVC.Model.CharModel")
  for ID, Char in pairs(Avatar.Chars) do
    local CharId = Char.CharId
    if DataMgr.CharacterDataTarget[CharId] == nil then
    else
      local CharNodeName = table.concat({
        M.FilesTabType[2],
        CharId
      }, "_")
      local CharNode = ReddotManager.GetTreeNode(CharNodeName)
      local LeafNodes = {}
      local SubTabNodes = {}
      for RecordType, _ in pairs(DataMgr.CharRecordType) do
        local SubTabNodeName = table.concat({CharNodeName, RecordType}, "_")
        LeafNodes[RecordType] = {}
        SubTabNodes[SubTabNodeName] = {
          1,
          nil,
          nil
        }
      end
      for RecordId, Value in pairs(DataMgr.CharacterDataTarget[CharId]) do
        local RecordNodeName = table.concat({
          M.FilesTabType[2],
          CharId,
          Value.CharDataType,
          RecordId
        }, "_")
        local RecordNode = ReddotManager.AddNodeEx(RecordNodeName, nil, 1, nil)
        local RecordTpe = Value.CharDataType
        if LeafNodes[RecordTpe] then
          LeafNodes[RecordTpe][RecordNodeName] = {
            1,
            nil,
            nil
          }
        else
          ScreenPrint("CharacterDataTarget表里填的CharDataType没有在CharRecordType表里找到，请策划检查")
        end
        if not IsInit and M.CheckCharRecoedUnlock(self, CharId, RecordId, CharModel) then
          local RecordNodeCache = ReddotManager.GetLeafNodeCacheDetail(RecordNodeName)
          if RecordNodeCache then
            RecordNodeCache.IsRead = true
          end
        end
      end
      for RecordType, DataNodes in pairs(LeafNodes) do
        local SubTabNodeName = table.concat({CharNodeName, RecordType}, "_")
        ReddotManager.AddNodeEx(SubTabNodeName, DataNodes)
      end
      ReddotManager.AddNodeEx(CharNodeName, SubTabNodes)
    end
  end
  if not IsInit then
    EMCache:Set("IsInitCharRecord", true, true)
  end
end

function M:CreatCharRecordReddotNode(CharId)
  if DataMgr.CharacterDataTarget[CharId] == nil then
    return
  end
  local CharNodeName = table.concat({
    M.FilesTabType[2],
    CharId
  }, "_")
  local CharNode = ReddotManager.GetTreeNode(CharNodeName)
  local LeafNodes = {}
  local SubTabNodes = {}
  for RecordType, _ in pairs(DataMgr.CharRecordType) do
    local SubTabNodeName = table.concat({CharNodeName, RecordType}, "_")
    LeafNodes[RecordType] = {}
    SubTabNodes[SubTabNodeName] = {
      1,
      nil,
      nil
    }
  end
  for RecordId, Value in pairs(DataMgr.CharacterDataTarget[CharId]) do
    local RecordNodeName = table.concat({
      M.FilesTabType[2],
      CharId,
      Value.CharDataType,
      RecordId
    }, "_")
    local RecordNode = ReddotManager.AddNodeEx(RecordNodeName, nil, 1, nil)
    local RecordTpe = Value.CharDataType
    if LeafNodes[RecordTpe] then
      LeafNodes[RecordTpe][RecordNodeName] = {
        1,
        nil,
        nil
      }
    else
      ScreenPrint("CharacterDataTarget表里填的CharDataType没有在CharRecordType表里找到，请策划检查")
    end
  end
  for RecordType, DataNodes in pairs(LeafNodes) do
    local SubTabNodeName = table.concat({CharNodeName, RecordType}, "_")
    ReddotManager.AddNodeEx(SubTabNodeName, DataNodes)
  end
  ReddotManager.AddNodeEx(CharNodeName, SubTabNodes)
end

function M:InitCharRecoedReddotNode(CharId)
  local HeadNodeName = table.concat({
    M.FilesTabType[2],
    CharId
  }, "_")
  local HeadNode = ReddotManager.GetTreeNode(HeadNodeName)
  if not DataMgr.CharacterDataTarget[CharId] then
    return
  end
  DebugPrint("yklua ..InitCharRecoedReddotNode" .. CharId)
  if not HeadNode then
    DebugPrint("yklua..InitCharRecoedReddotNode" .. CharId .. "创建档案节点")
    self:CreatCharRecordReddotNode(CharId)
  end
  local bHavaTryCreateNode = false
  for RecordId, Value in pairs(DataMgr.CharacterDataTarget[CharId]) do
    local LeafNodeName = table.concat({
      M.FilesTabType[2],
      CharId,
      Value.CharDataType,
      RecordId
    }, "_")
    local LeafNode = ReddotManager.GetTreeNode(LeafNodeName)
    if not LeafNode and not bHavaTryCreateNode then
      DebugPrint("yklua..InitCharRecoedReddotNode" .. CharId .. "创建档案节点" .. LeafNodeName)
      self:CreatCharRecordReddotNode(CharId)
      bHavaTryCreateNode = true
    end
    LeafNode = ReddotManager.GetTreeNode(LeafNodeName)
    if not LeafNode then
      ScreenPrint("创建红点信息失败" .. CharId)
    else
      local LeftNodeCache = ReddotManager.GetLeafNodeCacheDetail(LeafNodeName)
      if LeftNodeCache and (LeftNodeCache.IsRead == true or LeftNodeCache.IsRead == false) then
      else
        local IsNotLock = self:CheckCharRecoedUnlock(CharId, RecordId)
        if IsNotLock then
          ReddotManager.ClearLeafNodeCount(LeafNodeName)
          LeftNodeCache.IsRead = false
          ReddotManager.IncreaseLeafNodeCount(LeafNodeName, 1)
        else
          ReddotManager.ClearLeafNodeCount(LeafNodeName)
          LeftNodeCache.IsRead = nil
        end
      end
    end
  end
end

function M:CheckCharRecoedUnlock(CharId, DataId, CharModel)
  local UnlockLevel = DataMgr.CharacterDataTarget[CharId][DataId].CharDataUnlockLevel
  local ConditionId = DataMgr.CharacterDataTarget[CharId][DataId].CharDataUnlockCondition
  local Avatar = GWorld:GetAvatar()
  local bIsLevelEnough
  if UnlockLevel then
    CharModel = CharModel or require("BluePrints.Common.MVC.Model.CharModel")
    local CharLevel
    local Uuid = CharModel:GetUuidByCharId(CharId)
    if Uuid then
      CharLevel = Avatar.Chars[Uuid].Level
    else
      CharLevel = 0
    end
    bIsLevelEnough = UnlockLevel <= CharLevel
  else
    bIsLevelEnough = true
  end
  if not bIsLevelEnough then
    return false
  end
  local bConditionEnough
  if ConditionId then
    bConditionEnough = ConditionUtils.CheckCondition(Avatar, ConditionId)
  else
    bConditionEnough = true
  end
  if bIsLevelEnough and bConditionEnough then
    return true
  end
  return false
end

function M:OnUnlockCharUsePiece(Ret, CharId, EscapeArmoryCharID, BeforeCheckErroCode, OnCheckErroCodeSuccess, OnPageClosed)
  if BeforeCheckErroCode then
    BeforeCheckErroCode(Ret)
  end
  if not ErrorCode:Check(Ret) then
    return
  end
  if OnCheckErroCodeSuccess then
    OnCheckErroCodeSuccess()
  end
  local ArmoryMain = UIManager(self):GetUIObj("ArmoryMain")
  local CallbackFunc
  
  function CallbackFunc()
    if OnPageClosed then
      OnPageClosed()
    end
    if EscapeArmoryCharID and ArmoryMain and CharId == EscapeArmoryCharID then
      ArmoryMain:OnBackBtnClicked()
    end
  end
  
  if ArmoryMain and ArmoryMain.ActorController then
    ArmoryMain.ActorController:StopPlayerSound()
  end
  UIUtils.ShowGetCharWeaponPage({
    Chars = {
      [CharId] = 1
    }
  }, CallbackFunc, self, nil)
end

function M:IsSkinSupportAccessory(SkinId, AccessoryId)
  local Data = DataMgr.CharAccessory[AccessoryId] or DataMgr.CharPartMesh[AccessoryId]
  if not Data or not Data.Skin then
    return true
  end
  for key, value in pairs(Data.Skin) do
    if value == SkinId then
      return true
    end
  end
  return false
end

function M:CreateSkinLevelUpReddot()
  if self.IsPreviewMode then
    return
  end
  local Avatar = GWorld:GetAvatar()
  local OwnedCharIds = {}
  for _, Char in pairs(Avatar.Chars) do
    OwnedCharIds[Char.CharId] = true
  end
  local CharSkinLevelUpChildNodes = {}
  for SkinId, _ in pairs(DataMgr.SkinUpgrade) do
    local CharId = DataMgr.Skin[SkinId] and DataMgr.Skin[SkinId].CharId
    if not CharId or not OwnedCharIds[CharId] then
    else
      local NodeName = CommonConst.DataType.Char .. CommonConst.DataType.Skin .. "LevelUp" .. CharId
      CharSkinLevelUpChildNodes[NodeName] = 1
      if ReddotManager.GetTreeNode(NodeName) then
      else
        ReddotManager.AddNodeEx(NodeName, nil, 1)
        local CacheDetail = ReddotManager.GetLeafNodeCacheDetail(NodeName)
        if not CacheDetail or next(CacheDetail) then
        else
          for SkinId, Data in pairs(DataMgr.Skin) do
            if Data.CharId == CharId then
              local SkinData = self:GetOwnedSkinData(SkinId)
              CacheDetail[SkinId] = SkinData and SkinData.Level or 1
            end
          end
        end
      end
    end
  end
  if not IsEmptyTable(CharSkinLevelUpChildNodes) then
    ReddotManager.AddNode("CharSkinLevelUp", CharSkinLevelUpChildNodes)
  end
end

function M:GetOwnedSkinData(SkinId)
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not Avatar.CommonChars then
    return
  end
  local CharId = DataMgr.Skin[SkinId] and DataMgr.Skin[SkinId].CharId
  if not CharId then
    return
  end
  local CommonChar = Avatar.CommonChars[CharId]
  local Skin = CommonChar and CommonChar.OwnedSkins[SkinId]
  return Skin
end

function M:CanSkinUpgrade(SkinId, TargetLevel)
  local SkinUpData = DataMgr.SkinUpgrade[SkinId]
  if not SkinUpData then
    return false
  end
  if self.IsPreviewMode then
    return false
  end
  local SkinData = self:GetOwnedSkinData(SkinId)
  if not SkinData then
    return false
  end
  local NextLevel = SkinData.Level + 1
  local NextSkinUp = SkinUpData[NextLevel]
  if not NextSkinUp then
    return false
  end
  local Condition1 = true
  if TargetLevel then
    Condition1 = NextLevel == TargetLevel
  end
  local Avatar = GWorld:GetAvatar()
  local OwnedAmount = Avatar:GetResourceNum(NextSkinUp.UnlockCurrency)
  local Condition2 = OwnedAmount >= NextSkinUp.UnlockAmount
  return Condition1 and Condition2
end

local function CreateWeaponStanceFXTag2ModId(self, WeaponId)
  rawset(self, "WeaponStanceFXTag2ModId", rawget(self, "WeaponStanceFXTag2ModId") or {})
  if self.WeaponStanceFXTag2ModId[WeaponId] then
    return
  end
  local BattleWeaponData = DataMgr.BattleWeapon[WeaponId]
  if not BattleWeaponData then
    return
  end
  rawset(self, "WeaponModApplicationType", rawget(self, "WeaponModApplicationType") or {})
  if BattleWeaponData.ModApplicationType then
    self.WeaponModApplicationType[WeaponId] = {}
    for _, value in pairs(BattleWeaponData.ModApplicationType) do
      if not DataMgr.ModTag[value] then
      else
        self.WeaponModApplicationType[WeaponId][value] = true
      end
    end
  end
  rawset(self, "WeaponStanceFXTag2ModId", rawget(self, "WeaponStanceFXTag2ModId") or {})
  if self.WeaponModApplicationType[WeaponId] then
    self.WeaponStanceFXTag2ModId[WeaponId] = {}
    for ModId, value in pairs(DataMgr.Mod) do
      if self.WeaponModApplicationType[WeaponId][value.ApplicationType] and value.ModActivateSkills then
        for SkillId, StanceFXTag in pairs(value.ModActivateSkills) do
          StanceFXTag = tonumber(StanceFXTag)
          self.WeaponStanceFXTag2ModId[WeaponId][StanceFXTag] = self.WeaponStanceFXTag2ModId[WeaponId][StanceFXTag] or {}
          self.WeaponStanceFXTag2ModId[WeaponId][StanceFXTag][ModId] = true
        end
      end
    end
  end
end

function M:GetWeaponStanceFXTag2ModId(WeaponId)
  if rawget(self, "WeaponStanceFXTag2ModId") and self.WeaponStanceFXTag2ModId[WeaponId] then
    return self.WeaponStanceFXTag2ModId[WeaponId]
  end
  CreateWeaponStanceFXTag2ModId(self, WeaponId)
  if rawget(self, "WeaponStanceFXTag2ModId") and self.WeaponStanceFXTag2ModId[WeaponId] then
    return self.WeaponStanceFXTag2ModId[WeaponId]
  end
end

function M:GetCharGroup(CharId)
  local Data = DataMgr.CharacterAttributeSwitch[CharId]
  local CharGroupId = Data and Data.CharGroupId
  if not CharGroupId then
    return
  end
  self.Attribute2CharId = self.Attribute2CharId or {}
  if self.Attribute2CharId[CharGroupId] then
    return self.Attribute2CharId[CharGroupId]
  end
  self.Attribute2CharId[CharGroupId] = self.Attribute2CharId[CharGroupId] or {}
  for key, value in pairs(DataMgr.CharacterAttributeSwitch) do
    if CharGroupId == value.CharGroupId and value.CharAttribute then
      self.Attribute2CharId[CharGroupId][value.CharAttribute] = value.CharId
    end
  end
  return self.Attribute2CharId[CharGroupId]
end

function M:IsHyperWeaponUnlocked()
  local UIUnlockRule = DataMgr.UIUnlockRule
  local UIUnlockRuleId = UIUnlockRule.HyperWeapon.UIUnlockRuleId
  local bUnlocked = false
  local Avatar = self:GetAvatar()
  if Avatar and Avatar.CheckUIUnlocked then
    bUnlocked = Avatar:CheckUIUnlocked(UIUnlockRuleId)
  end
  return bUnlocked
end

function M:IsShowHyperWeapon(WeaponTag)
  if WeaponTag ~= CommonConst.ArmoryTag.Melee and WeaponTag ~= CommonConst.ArmoryTag.Ranged then
    return false
  end
  local Avatar = GWorld:GetAvatar()
  for _, Weapon in pairs(Avatar.Weapons) do
    if HyperWeaponUtils.IsHyperWeapon(Weapon.WeaponId) then
      return true
    end
  end
  return self:IsHyperWeaponUnlocked()
end

local function ArmoryMainInAnimFromSecondaryUI_OnClose()
  local ArmoryMain = UIManager(GWorld.GameInstance):GetArmoryUIObj()
  if ArmoryMain then
    ArmoryMain:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
    ArmoryMain.Panel_SubUI:SetVisibility(UIConst.VisibilityOp.Hidden)
    ArmoryMain:PlayAnimation(ArmoryMain.RoleList_In)
    ArmoryMain:PlayAnimation(ArmoryMain.BG_BackFirst)
    ArmoryMain.Tab_Arm:PlayInAnim()
    ArmoryMain.ReceiveEnterStateNoAnim = true
    ArmoryMain:UpdateMontageAndCamera()
  end
end

local function ArmoryMainInAnimFromSecondaryUI_OnDestruct()
  local ArmoryMain = UIManager(GWorld.GameInstance):GetArmoryUIObj()
  if ArmoryMain then
    ArmoryMain:SetVisibility(UIConst.VisibilityOp.Collapsed)
    ArmoryMain.Panel_SubUI:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
end

function M:GetArmoryMainInAnimFromSecondaryPage()
  return ArmoryMainInAnimFromSecondaryUI_OnClose, ArmoryMainInAnimFromSecondaryUI_OnDestruct
end

local CachedExcelWeaponConsumeData = {}

function M:GetExcelWeaponConsumeData(WeaponTag)
  if CachedExcelWeaponConsumeData[WeaponTag] then
    return CachedExcelWeaponConsumeData[WeaponTag]
  end
  local Data = DataMgr.ExcelWeaponExpandItem[WeaponTag]
  if not Data then
    return {}
  end
  local Result = {}
  for index, value in ipairs(Data.ItemId or {}) do
    table.insert(Result, {
      ResourceId = value,
      NeedCount = Data.ItemNum and Data.ItemNum[index] or 0
    })
  end
  CachedExcelWeaponConsumeData[WeaponTag] = Result
  return Result
end

function M:IsExcelWeaponUnlockResourceEnough(WeaponTag)
  local ConsumeData = self:GetExcelWeaponConsumeData(WeaponTag)
  if not ConsumeData or 0 == #ConsumeData then
    return
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return false
  end
  for _, Data in ipairs(ConsumeData) do
    local ServerResource = Avatar.Resources[Data.ResourceId] or {Count = 0}
    if ServerResource.Count < Data.NeedCount then
      return false
    end
  end
  return true
end

local AUTO_ASSIST_REDDOT_READ_STATE_KEY = "Read"

function M:IsAutoAssistFeatureUnlocked()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return false
  end
  local Rule = DataMgr.UIUnlockRule.AutoAssist or DataMgr.UIUnlockRule.AutoAssit or DataMgr.UIUnlockRule.Squad
  if not Rule or not Rule.ConditionId then
    return false
  end
  return ConditionUtils.CheckCondition(Avatar, Rule.ConditionId)
end

function M:EnsureAutoAssistReddotNode(NodeName)
  local Node = ReddotManager.GetTreeNode(NodeName)
  Node = Node or ReddotManager.AddNodeEx(NodeName, nil, Const.ReddotCacheType.UserCache, EReddotType.New)
  if not Node then
    return nil
  end
  local Detail = ReddotManager.GetLeafNodeCacheDetail(NodeName)
  if not Detail then
    return Node
  end
  if nil == Detail[AUTO_ASSIST_REDDOT_READ_STATE_KEY] then
    Detail[AUTO_ASSIST_REDDOT_READ_STATE_KEY] = false
  end
  if false == Detail[AUTO_ASSIST_REDDOT_READ_STATE_KEY] and Node.Count <= 0 then
    ReddotManager.IncreaseLeafNodeCount(NodeName, 1)
  elseif true == Detail[AUTO_ASSIST_REDDOT_READ_STATE_KEY] and Node.Count > 0 then
    ReddotManager.ClearLeafNodeCount(NodeName)
  end
  return Node
end

function M:EnsureAutoAssistReddotNodes()
  if not self:IsAutoAssistFeatureUnlocked() then
    return false
  end
  self:EnsureAutoAssistReddotNode(self.AutoAssistReddotNodeName.SquadEntranceNew)
  self:EnsureAutoAssistReddotNode(self.AutoAssistReddotNodeName.AutoAssistEntryNew)
  return true
end

function M:MarkAutoAssistReddotRead(NodeName)
  if not self:EnsureAutoAssistReddotNodes() then
    return
  end
  local Detail = ReddotManager.GetLeafNodeCacheDetail(NodeName)
  if Detail then
    Detail[AUTO_ASSIST_REDDOT_READ_STATE_KEY] = true
  end
  local Node = ReddotManager.GetTreeNode(NodeName)
  if Node and Node.Count > 0 then
    ReddotManager.ClearLeafNodeCount(NodeName)
  end
end

return M
