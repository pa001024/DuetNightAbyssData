local DNASeasonTierCommon = require("BluePrints.UI.WBP.DNASeasonTier.Common.DNASeasonTierCommon")
local M = {}

function M:OpenView(WorldContext, ViewNameOrMainUIId, ...)
  local ViewName = ViewNameOrMainUIId or DNASeasonTierCommon.UIName
  WorldContext = WorldContext or GWorld.GameInstance
  return UIManager(WorldContext):LoadUINew(ViewName, ...)
end

_G.DNASeasonTierController = M
return M
