local Class = _G.TypeClass
local CustomTypes = require("BluePrints.Client.CustomTypes.CustomTypes")
local prop = require("NetworkEngine.Common.Prop")
local CommonConst = require("CommonConst")
local FormatProperties = require("NetworkEngine.Common.Assemble").FormatProperties
local DNASeason = Class("DNASeason", CustomTypes.CustomAttr)
DNASeason.__Props__ = {
  CurrentTierId = prop.prop("Int", "client", CommonConst.DNASeasonDefaultTierId),
  TierUnlockReported = prop.prop("Int2BoolDict", "save"),
  TopStage = prop.prop("Int", "client", CommonConst.DNASeasonDefaultTopStage),
  TopLevel = prop.prop("Int", "client", CommonConst.DNASeasonDefaultTopLevel),
  TopLevelExp = prop.prop("Int", "client", 0),
  TalentLevels = prop.prop("Int2IntDict", "client"),
  DNASeasonBuffLevels = prop.prop("Str2IntDict", "client"),
  Bag = prop.prop("DNASeasonBag.DNASeasonBag", "client"),
  DNASeasonItemModule = prop.prop("DNASeasonItemModule.DNASeasonItemModule", "client"),
  Dungeon = prop.prop("DNASeasonDungeon.SeasonDungeonData", "client")
}
FormatProperties(DNASeason)

function DNASeason:UsePathBubbleReplicated()
  return true
end

return {DNASeason = DNASeason}
