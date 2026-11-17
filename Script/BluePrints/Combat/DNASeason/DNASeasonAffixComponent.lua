local Component = Class()
Component._components = {
  "BluePrints.Combat.DNASeason.Columns.PassiveColumnComponent",
  "BluePrints.Combat.DNASeason.Columns.SkillColumnComponent",
  "BluePrints.Combat.DNASeason.Columns.AttrColumnComponent",
  "BluePrints.Combat.DNASeason.Columns.SkillLevelColumnComponent",
  "BluePrints.Combat.DNASeason.DNASeasonAffixEditorComponent"
}
local Library = require("BluePrints.Combat.DNASeason.DNASeasonAffixLibrary")
local ClientColumns = {}
for _, Name in ipairs(Component._components) do
  local Column = require(Name)
  if type(Column.ClientColumn) == "table" then
    ClientColumns[#ClientColumns + 1] = Column.ClientColumn.IsConfigured
  end
end
local UniqueAffixIds

local function IsUniqueAffix(AffixId)
  if not UniqueAffixIds then
    UniqueAffixIds = {}
    for _, Row in pairs(DataMgr.DNASeasonUniqueEquip) do
      if Row.UniqueAffixId then
        UniqueAffixIds[Row.UniqueAffixId] = true
      end
    end
  end
  return true == UniqueAffixIds[AffixId]
end

local function IsClientSyncAffix(AffixId)
  local Extra = Library.ExtraRows[AffixId]
  if Extra then
    return Extra.SyncToClient == true
  end
  if true == Library.ClientSync[AffixId] then
    return true
  end
  if IsUniqueAffix(AffixId) then
    return true
  end
  local Row = Library.GetRow(AffixId)
  for _, IsConfigured in ipairs(ClientColumns) do
    if Row and IsConfigured(Row) then
      return true
    end
  end
  return false
end

function Component:LuaIsClientSyncAffix(AffixId)
  return IsClientSyncAffix(AffixId)
end

function Component:LuaApplyAffix(Uid, AffixId, Source, RollLevel, bAncient, MasterworkLevel, bFinalMasterwork)
  local Row = Library.GetRow(AffixId)
  if not Row then
    return
  end
  self:OnApplyAffix({
    Character = self.OwnerCharacter,
    Uid = Uid,
    AffixId = AffixId,
    Source = Source,
    RollLevel = RollLevel,
    bAncient = bAncient,
    MasterworkLevel = MasterworkLevel or 0,
    bFinalMasterwork = true == bFinalMasterwork,
    Row = Row
  })
end

function Component:LuaRemoveAffix(Uid, AffixId, Source)
  self:OnRemoveAffix(Uid)
end

local function ClientApplied(Comp)
  local Applied = rawget(Comp, "DNASeasonAffixClientApplied")
  if not Applied then
    Applied = {}
    rawset(Comp, "DNASeasonAffixClientApplied", Applied)
  end
  return Applied
end

local function ApplyClientColumns(Comp, Uid, AffixId)
  local Row = Library.GetRow(AffixId)
  if not Row then
    return
  end
  local Ctx = {
    Character = Comp.OwnerCharacter,
    Uid = Uid,
    AffixId = AffixId,
    RollLevel = 0,
    bAncient = false,
    MasterworkLevel = 0,
    bFinalMasterwork = false,
    Row = Row,
    bClient = true
  }
  Comp:OnApplyAffixOnClient(Ctx)
end

function Component:LuaApplyAffixOnClient(Uid, AffixId)
  ClientApplied(self)[Uid] = AffixId
  ApplyClientColumns(self, Uid, AffixId)
end

function Component:LuaRemoveAffixOnClient(Uid, AffixId)
  ClientApplied(self)[Uid] = nil
  self:OnRemoveAffixOnClient(Uid)
end

function Component:LuaClientBegin()
  EventManager:AddEvent(EventID.OnSkillInfosRep, self, self.OnClientSkillInfosRep)
end

function Component:LuaClientEnd()
  EventManager:RemoveEvent(EventID.OnSkillInfosRep, self)
end

function Component:OnClientSkillInfosRep(Character)
  if Character ~= self.OwnerCharacter then
    return
  end
  for Uid, AffixId in pairs(ClientApplied(self)) do
    ApplyClientColumns(self, Uid, AffixId)
  end
end

AssembleComponents(Component)
return Component
