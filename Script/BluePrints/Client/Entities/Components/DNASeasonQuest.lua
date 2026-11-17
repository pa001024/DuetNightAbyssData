local DNASeasonQuestController = require("BluePrints.UI.WBP.DNASeasonQuest.Controller.DNASeasonQuestController")

local function IsDNASeasonCoreRewardJustGot(Controller, Avatar, SeasonEventId, OldValue)
  local Model = Controller:GetModel()
  local QuestMain = Model:GetQuestMain()
  local PhaseCoreQuest = QuestMain and QuestMain.PhaseCoreQuest
  if not PhaseCoreQuest then
    return false
  end
  local NewQuests = Avatar.CommonQuestActivity and Avatar.CommonQuestActivity[SeasonEventId]
  if not NewQuests then
    return false
  end
  for _, CoreQuestId in pairs(PhaseCoreQuest) do
    local NewRuntime = NewQuests[CoreQuestId]
    local NewGot = NewRuntime and NewRuntime.RewardsGot == true
    if NewGot then
      local OldRuntime
      if type(OldValue) == "table" then
        OldRuntime = OldValue[CoreQuestId]
        if not OldRuntime and OldValue.UniqueID == CoreQuestId then
          OldRuntime = OldValue
        end
      end
      local OldGot = OldRuntime and OldRuntime.RewardsGot == true
      if not OldGot then
        return true
      end
    end
  end
  return false
end

local function IsDNASeasonQuestOldValueTouched(Avatar, SeasonEventId, OldValue)
  if not OldValue or not SeasonEventId then
    return false
  end
  if type(OldValue) ~= "table" then
    return false
  end
  local SeasonQuests = Avatar.CommonQuestActivity and Avatar.CommonQuestActivity[SeasonEventId]
  if not SeasonQuests then
    return false
  end
  if OldValue.UniqueID and SeasonQuests[OldValue.UniqueID] ~= nil then
    return true
  end
  for Key, _ in pairs(OldValue) do
    if type(Key) == "number" and nil ~= SeasonQuests[Key] then
      return true
    end
  end
  return false
end

local Component = {}

function Component:EnterWorld()
  EventManager:AddEvent(EventID.OnLoginSuccess, self, self.OnDNASeasonQuestLoginSuccess)
  EventManager:AddEvent(EventID.OnCommonQuestActivityChanged, self, self.OnCommonQuestActivityChanged)
  DNASeasonQuestController:Init()
end

function Component:LeaveWorld()
  EventManager:RemoveEvent(EventID.OnLoginSuccess, self)
  EventManager:RemoveEvent(EventID.OnCommonQuestActivityChanged, self)
  if DNASeasonQuestController.bInited then
    DNASeasonQuestController:Destory()
  end
end

function Component:OnDNASeasonQuestLoginSuccess()
  DNASeasonQuestController:RefreshEntryReddots()
end

function Component:OnCommonQuestActivityChanged(EventIDs, OldValue)
  if not DNASeasonQuestController or not DNASeasonQuestController.bInited then
    return
  end
  local SeasonEventId = DNASeasonQuestController:GetModel():GetEventId()
  if not SeasonEventId then
    return
  end
  local bSeasonTouched = false
  if EventIDs then
    for _, EventId in pairs(EventIDs) do
      if EventId == SeasonEventId then
        bSeasonTouched = true
        break
      end
    end
  end
  if not bSeasonTouched and (not EventIDs or next(EventIDs) == nil) then
    bSeasonTouched = IsDNASeasonQuestOldValueTouched(self, SeasonEventId, OldValue)
  end
  if not bSeasonTouched then
    return
  end
  DNASeasonQuestController:OnQuestChanged(EventIDs)
  if IsDNASeasonCoreRewardJustGot(DNASeasonQuestController, self, SeasonEventId, OldValue) then
    DNASeasonQuestController:OnPhaseUnlockChanged()
  end
end

function Component:DNASeasonBuffUpgrade(Callback, DNASeasonId, DNASeasonBuffType)
  self.logger.info("DNASeasonBuffUpgrade", DNASeasonId, DNASeasonBuffType)
  Callback = Callback or function()
  end
  self:CallServer("DNASeasonBuffUpgrade", Callback, DNASeasonId, DNASeasonBuffType)
end

function Component:_OnPropChangeDNASeason(Keys)
  if not DNASeasonQuestController or not DNASeasonQuestController.bInited then
    return
  end
  DNASeasonQuestController:OnBuffChanged(Keys)
end

return Component
