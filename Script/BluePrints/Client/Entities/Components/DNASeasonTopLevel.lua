local Controller = require("BluePrints.UI.WBP.DNASeasonTopLevel.Controller.DNASeasonTopLevelController")
local Common = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelCommon")
local ErrorCode = require("BluePrints.Client.ErrorCode")
local Component = {}
local LevelData = require("BluePrints.UI.WBP.DNASeasonTopLevel.Model.DNASeasonTopLevelData")

function Component:CaptureDNASeasonTopLevel(Run, DungeonId)
  local Progress = LevelData.ReadLevelProgress(self)
  if not (Run and Run.RunId ~= nil and Progress) or Run.DNASeasonId ~= Progress.SeasonId then
    self.DNASeasonTopLevelBefore = nil
    return
  end
  local Before = self.DNASeasonTopLevelBefore
  if Before and Before.RunId == Run.RunId and Before.SeasonId == Run.DNASeasonId and Before.DungeonId == DungeonId then
    return
  end
  Progress.RunId, Progress.DungeonId = Run.RunId, DungeonId
  self.DNASeasonTopLevelBefore = Progress
end

function Component:EnterWorld()
  Controller:Init()
end

function Component:LeaveWorld()
  if Controller.bInited and Controller:GetAvatar() == self then
    Controller:Destory()
  end
end

function Component:_OnPropChangeDNASeason(Keys)
  Controller:OnAvatarDataChanged(self, Common.ChangeReason.Season)
end

function Component:_OnPropChangeDNASeasonSeasonId(Keys)
  Controller:OnAvatarDataChanged(self, Common.ChangeReason.Season)
end

function Component:_OnPropChangeResources(Keys)
  Controller:OnAvatarDataChanged(self, Common.ChangeReason.Resources)
end

function Component:GetDNASeasonActivatedTalents()
  if not Common.IsNonNegativeInteger(self.DNASeasonSeasonId) or 0 == self.DNASeasonSeasonId then
    return nil, Common.Reason.StateContractPending
  end
  local Levels = self.DNASeason and self.DNASeason.TalentLevels
  if type(Levels) ~= "table" then
    return nil, Common.Reason.TalentStateMissing
  end
  local Result = {}
  for Id, Level in pairs(Levels) do
    if not (Common.IsNonNegativeInteger(Id) and 0 ~= Id and Common.IsNonNegativeInteger(Level)) or 0 == Level then
      return nil, Common.Reason.InvalidTalentState
    end
    Result[Id] = Level
  end
  return Result
end

function Component:RequestDNASeasonTalentActivation(Callback, Request)
  if not (type(Request) == "table" and Common.IsNonNegativeInteger(Request.SeasonId)) or 0 == Request.SeasonId then
    return false, Common.Reason.StateContractPending
  end
  self:CallServer("DNASeasonTalentActivate", function(Ret)
    Callback({
      bSuccess = Ret == ErrorCode.RET_SUCCESS,
      ErrorCode = Ret
    })
  end, Request.SeasonId, Request.NodeId)
  return true
end

function Component:RequestDNASeasonTalentUpgrade(Callback, Request)
  if not (type(Request) == "table" and Common.IsNonNegativeInteger(Request.SeasonId)) or 0 == Request.SeasonId then
    return false, Common.Reason.StateContractPending
  end
  self:CallServer("DNASeasonTalentUpgrade", function(Ret)
    Callback({
      bSuccess = Ret == ErrorCode.RET_SUCCESS,
      ErrorCode = Ret
    })
  end, Request.SeasonId, Request.NodeId, Request.CurrentLevel)
  return true
end

function Component:GetDNASeasonTalentAttributeBonuses()
  return require("Utils.DNASeasonUtils").GetTalentAttributeBonuses(self)
end

return Component
