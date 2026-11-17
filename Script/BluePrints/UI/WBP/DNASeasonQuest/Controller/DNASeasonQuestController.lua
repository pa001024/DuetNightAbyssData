local DNASeasonQuestCommon = require("BluePrints.UI.WBP.DNASeasonQuest.Common.DNASeasonQuestCommon")
local DNASeasonQuestModel = require("BluePrints.UI.WBP.DNASeasonQuest.Model.DNASeasonQuestModel")
local M = Class("BluePrints.Common.MVC.Controller")
M._components = {
  "BluePrints.UI.WBP.DNASeasonQuest.Controller.DNASeasonQuestController_QuestComp",
  "BluePrints.UI.WBP.DNASeasonQuest.Controller.DNASeasonQuestController_BuffComp"
}

function M:OnInit()
end

function M:OnDestory()
end

function M:OnOpenView(ViewObj)
end

function M:Init()
  if self.bInited then
    return
  end
  M.Super.Init(self)
  self.RemainTimeTimerKey = nil
  self.bRemainTimeViewActive = false
  EventManager:AddEvent(EventID.OnActivityTimeOpen, self, self.OnActivityTimeChanged)
  EventManager:AddEvent(EventID.OnActivityTimeOpenClose, self, self.OnActivityTimeChanged)
  EventManager:AddEvent(EventID.OnResourcesChanged, self, self.OnResourcesChanged)
  self:OnInit()
end

function M:Destory()
  self:OnDestory()
  self.bRemainTimeViewActive = false
  self:StopRemainTimeTimer()
  EventManager:RemoveEvent(EventID.OnActivityTimeOpen, self)
  EventManager:RemoveEvent(EventID.OnActivityTimeOpenClose, self)
  EventManager:RemoveEvent(EventID.OnResourcesChanged, self)
  M.Super.Destory(self)
end

function M:RefreshEntryReddots()
  self:Init()
  self:GetModel():RefreshEntryReddots()
end

function M:SetRemainTimeViewActive(bActive)
  self.bRemainTimeViewActive = true == bActive
  if self.bRemainTimeViewActive then
    self:StartRemainTimeTimer()
    return
  end
  self:StopRemainTimeTimer()
end

function M:GetModel()
  return DNASeasonQuestModel
end

function M:GetEventName()
  return EventID.DNASeasonQuestControllerEvent
end

function M:OpenView(WorldContext, ViewNameOrMainUIId, ...)
  local ViewObj = M.Super.OpenView(self, WorldContext, ViewNameOrMainUIId, ...)
  self:OnOpenView(ViewObj)
  return ViewObj
end

function M:OnActivityTimeChanged(ActivityId)
  local OldEventId = self:GetModel():GetEventId()
  self:GetModel():RefreshCurrentSeason()
  local NewEventId = self:GetModel():GetEventId()
  local bSeasonIdentChanged = OldEventId ~= NewEventId
  local bCurrentSeasonEventChanged = nil ~= ActivityId and (ActivityId == OldEventId or ActivityId == NewEventId)
  if not bSeasonIdentChanged and not bCurrentSeasonEventChanged then
    return
  end
  self:GetModel():RefreshEntryReddots()
  if self.bRemainTimeViewActive then
    self:StartRemainTimeTimer()
  end
  self:NotifyEvent(DNASeasonQuestCommon.Event.OnSeasonReady)
end

function M:OnResourcesChanged(ResourceId)
  if not self:GetModel():IsBuffUpgradeResourceId(ResourceId) then
    return
  end
  self:GetModel():RefreshUpgradeReddot()
  self:NotifyEvent(DNASeasonQuestCommon.Event.OnBuffCostChanged, ResourceId)
end

function M:OnQuestChanged(QuestIds)
  self:GetModel():RefreshQuestRewardReddot()
  self:NotifyEvent(DNASeasonQuestCommon.Event.OnQuestChanged, QuestIds)
end

function M:OnPhaseUnlockChanged()
  self:GetModel():RefreshQuestRewardReddot()
  self:NotifyEvent(DNASeasonQuestCommon.Event.OnPhaseUnlockChanged)
end

function M:OnBuffChanged(BuffTypes)
  self:GetModel():RefreshUpgradeReddot()
  self:NotifyEvent(DNASeasonQuestCommon.Event.OnBuffChanged, BuffTypes)
end

function M:StartRemainTimeTimer()
  self:StopRemainTimeTimer()
  if self:GetModel():GetRemainSeconds() <= 0 then
    return
  end
  self.RemainTimeTimerKey = self:AddTimer(DNASeasonQuestCommon.RemainTimeTickInterval, function()
    self:OnRemainTimeTick()
  end, true, DNASeasonQuestCommon.RemainTimeTickInterval, DNASeasonQuestCommon.RemainTimeTimerKey, true)
end

function M:StopRemainTimeTimer()
  if not self.RemainTimeTimerKey then
    return
  end
  self:StopTimer(self.RemainTimeTimerKey)
  self.RemainTimeTimerKey = nil
end

function M:OnRemainTimeTick()
  local RemainSeconds = self:GetModel():GetRemainSeconds()
  if RemainSeconds <= 0 then
    self:StopRemainTimeTimer()
    self:GetModel():RefreshEntryReddots()
    self:NotifyEvent(DNASeasonQuestCommon.Event.OnSeasonReady)
    return
  end
  self:NotifyEvent(DNASeasonQuestCommon.Event.OnRemainTimeTick, RemainSeconds)
end

AssembleComponents(M)
_G.DNASeasonQuestController = M
return M
