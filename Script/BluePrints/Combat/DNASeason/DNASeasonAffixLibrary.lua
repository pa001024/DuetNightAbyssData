local DNASeasonUtils = require("BluePrints.Combat.DNASeason.DNASeasonUtils")
local DNASeasonAffixDumpUtils = require("BluePrints.Client.DNASeasonAffixDumpUtils")
local CommonConst = require("CommonConst")
local Library = Class()
local EquipSourceOwner = setmetatable({}, {__mode = "v"})

local function RememberEquipSource(Character, Entries)
  for _, Affix in ipairs(Entries or {}) do
    local Source = Affix.Source and DNASeasonAffixDumpUtils.ToSource(Affix.Source) or nil
    if Source then
      EquipSourceOwner[Source] = Character
    end
  end
end

function Library.GetEquipSourceOwner(Source)
  return Source and EquipSourceOwner[DNASeasonAffixDumpUtils.ToSource(Source)] or nil
end

function Library:LuaCanAttach(Character)
  local Const = require("EMLuaConst")
  if Const.bDNASeasonAffixForceAttach == true and not UE4.URuntimeCommonFunctionLibrary.IsDistribution() then
    return true
  end
  return DNASeasonUtils.IsDNASeasonCombat(Character)
end

Library.ClientSync = {}
Library.State = {
  NotIntegrated = 0,
  Applied = 1,
  MissingRef = 2
}

function Library.IsEditor()
  return UE4.URuntimeCommonFunctionLibrary.IsInUEEditor()
end

Library.ExtraRows = {}

function Library.GetRow(AffixId)
  return DataMgr.DNASeasonEquipAffix[AffixId] or Library.ExtraRows[AffixId]
end

function Library.Guard(Comp, Uid, ColumnName, Func, ...)
  local Ok, Err = pcall(Func, ...)
  if not Ok then
    print(string.format("[DNASeasonAffix] 列 %s 出错：%s", ColumnName, tostring(Err)))
    if Uid then
      Comp:EditorReportColumn(Uid, ColumnName, ColumnName, Library.State.MissingRef, "执行出错，详见日志：" .. tostring(Err), "")
    end
  end
end

function Library.InitFromDump(Character, Affixes)
  if type(Affixes) ~= "table" then
    return
  end
  local CppLibrary = UE4.UDNASeasonAffixLibrary
  local Skills = Character.SkillsComponent
  if Skills then
    Skills:ServerBeginSkillLevelBatch()
  end
  local Ok, Err = pcall(function()
    CppLibrary.RemoveAllAffixes(Character)
    for _, Affix in ipairs(Affixes) do
      CppLibrary.AddAffix(Character, Affix.AffixId, Affix.RollLevel or 0, Affix.IsAncient == true, Affix.MasterworkLevel or 0, true == Affix.IsFinalMasterwork, Affix.Source or "Dump")
    end
    RememberEquipSource(Character, Affixes)
  end)
  if Skills then
    Skills:ServerEndSkillLevelBatch()
  end
  if not Ok then
    error(Err, 0)
  end
end

function Library.ApplyEquipChanges(Character, Changes, CurrentSeasonId)
  if type(Changes) ~= "table" or not IsValid(Character) then
    return false
  end
  local OldSources = {}
  local OldSourceSet = {}
  local NewEquips = {}
  local NewSourceSet = {}
  for _, Change in ipairs(Changes) do
    if type(Change) == "table" then
      local OldEquip = Change.OldEquip
      local OldSource = OldEquip and DNASeasonAffixDumpUtils.ToSource(OldEquip.ItemUid) or nil
      if OldSource and not OldSourceSet[OldSource] then
        OldSourceSet[OldSource] = true
        OldSources[#OldSources + 1] = OldSource
      end
      local NewEquip = Change.NewEquip
      if type(NewEquip) == "table" then
        local NewSource = DNASeasonAffixDumpUtils.ToSource(NewEquip.ItemUid)
        if not NewSource or not NewSourceSet[NewSource] then
          if NewSource then
            NewSourceSet[NewSource] = true
          end
          NewEquips[#NewEquips + 1] = NewEquip
        end
      end
    end
  end
  local RemoveSources = {}
  for _, OldSource in ipairs(OldSources) do
    if not NewSourceSet[OldSource] then
      RemoveSources[#RemoveSources + 1] = OldSource
    end
  end
  local AddEquips = {}
  for _, NewEquip in ipairs(NewEquips) do
    local NewSource = DNASeasonAffixDumpUtils.ToSource(NewEquip.ItemUid)
    if not NewSource or not OldSourceSet[NewSource] then
      AddEquips[#AddEquips + 1] = NewEquip
    end
  end
  if 0 == #RemoveSources and 0 == #AddEquips then
    return true
  end
  local CppLibrary = UE4.UDNASeasonAffixLibrary
  local Skills = Character.SkillsComponent
  if Skills then
    Skills:ServerBeginSkillLevelBatch()
  end
  local Ok, Err = pcall(function()
    for _, OldSource in ipairs(RemoveSources) do
      CppLibrary.RemoveAffixesBySource(Character, OldSource)
    end
    for _, NewEquip in ipairs(AddEquips) do
      local Affixes = DNASeasonAffixDumpUtils.EquipToAffixEntries(NewEquip, nil, nil)
      for _, Affix in ipairs(Affixes) do
        CppLibrary.AddAffix(Character, Affix.AffixId, Affix.RollLevel or 0, Affix.IsAncient == true, Affix.MasterworkLevel or 0, true == Affix.IsFinalMasterwork, Affix.Source or "Equip")
      end
      RememberEquipSource(Character, Affixes)
    end
  end)
  if Skills then
    Skills:ServerEndSkillLevelBatch()
  end
  if not Ok then
    error(Err, 0)
  end
  return true
end

function Library.ApplyEquipChange(Character, EquipChangeInfo, CurrentSeasonId)
  if type(EquipChangeInfo) ~= "table" then
    return false
  end
  return Library.ApplyEquipChanges(Character, {EquipChangeInfo}, CurrentSeasonId)
end

function Library.ResolveEquipTarget(Player, EquipChangeInfo)
  if not IsValid(Player) or type(EquipChangeInfo) ~= "table" then
    return nil
  end
  local Slot = EquipChangeInfo.SlotIndex
  local SlotIndex = CommonConst.DNASeasonEquipSlotIndex
  if type(Slot) == "number" and Slot >= SlotIndex.MainHead and Slot <= SlotIndex.Max then
    if Slot <= SlotIndex.MainRing2 then
      return Player
    end
    local Group = Slot <= SlotIndex.Assist1Shield and 1 or 2
    local Phantoms = Player:GetPhantomTeammates(false, true)
    for Index = 1, Phantoms and Phantoms:Length() or 0 do
      if Phantoms[Index].DNASeasonAssistSlotIndex == Group then
        return Phantoms[Index]
      end
    end
    return nil
  end
  local OldEquip = EquipChangeInfo.OldEquip
  local OldSource = OldEquip and DNASeasonAffixDumpUtils.ToSource(OldEquip.ItemUid) or nil
  local Owner = OldSource and Library.GetEquipSourceOwner(OldSource)
  if Owner then
    return Owner
  end
  local NewEquip = EquipChangeInfo.NewEquip
  local EquipSlotType = type(NewEquip) == "table" and NewEquip.EquipSlotType or nil
  if type(EquipSlotType) == "number" and EquipSlotType > 0 then
    if EquipSlotType <= CommonConst.DNASeasonEquipSlotType.Ring then
      return Player
    end
    local Phantoms = Player:GetPhantomTeammates(false, true)
    if Phantoms and 1 == Phantoms:Length() then
      return Phantoms[1]
    end
  end
  return nil
end

return Library
