local Class = _G.TypeClass
local CustomTypes = require("BluePrints.Client.CustomTypes.CustomTypes")
local prop = require("NetworkEngine.Common.Prop")
local FormatProperties = require("NetworkEngine.Common.Assemble").FormatProperties
local DNASeasonBag = Class("DNASeasonBag", CustomTypes.CustomAttr)
DNASeasonBag.__Props__ = {
  Capacity = prop.prop("Int", "client", 100),
  Slots = prop.prop("DNAResource.DNAResourceSlotDict", "client")
}
FormatProperties(DNASeasonBag)
return {DNASeasonBag = DNASeasonBag}
