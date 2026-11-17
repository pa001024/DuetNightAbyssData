local DNASeasonQuestController = require("BluePrints.UI.WBP.DNASeasonQuest.Controller.DNASeasonQuestController")
local DNASeasonTopLevelController = require("BluePrints.UI.WBP.DNASeasonTopLevel.Controller.DNASeasonTopLevelController")
local M = Class("BluePrints.UI.Reddot.Child.Activity.ActivityBase")

function M:OnRefreshNodeData(EventId)
  M.Super.OnRefreshNodeData(self, EventId)
  DNASeasonQuestController:RefreshEntryReddots()
  DNASeasonTopLevelController:RefreshEntryReddots()
end

return M
