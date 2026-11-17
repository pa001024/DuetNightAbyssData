local TimeUtils = require("Utils.TimeUtils")
local ActivityUtils = require("BluePrints.UI.WBP.Activity.ActivityUtils")
local M = Class("BluePrints.Common.MVC.Model")
M._components = {
  "BluePrints.UI.WBP.DNASeasonQuest.Model.DNASeasonQuestModel_QuestComp",
  "BluePrints.UI.WBP.DNASeasonQuest.Model.DNASeasonQuestModel_BuffComp",
  "BluePrints.UI.WBP.DNASeasonQuest.Model.DNASeasonQuestModel_ReddotComp"
}

function M:OnInit()
end

function M:OnDestory()
end

function M:Init()
  M.Super.Init(self)
  self.SeasonId = nil
  self.EventId = nil
  self:RefreshCurrentSeason()
  self:OnInit()
end

function M:Destory()
  self:OnDestory()
  self.SeasonId = nil
  self.EventId = nil
  M.Super.Destory(self)
end

function M:RefreshCurrentSeason()
  self.SeasonId = nil
  self.EventId = nil
  local FallbackSeasonId, FallbackEventId
  for SeasonId, QuestMain in pairs(DataMgr.DNASeasonQuestMain or {}) do
    if self:IsValidSeasonConfig(SeasonId, QuestMain) then
      local EventId = QuestMain.RelatedEventId
      if ActivityUtils.CheckEventIsOpen(EventId, nil, false) then
        self.SeasonId = SeasonId
        self.EventId = EventId
        return
      end
      if nil == FallbackSeasonId then
        FallbackSeasonId = SeasonId
        FallbackEventId = EventId
      end
    end
  end
  self.SeasonId = FallbackSeasonId
  self.EventId = FallbackEventId
end

function M:IsValidSeasonConfig(SeasonId, QuestMain)
  if not QuestMain or QuestMain.DNASeasonID ~= SeasonId then
    return false
  end
  if not QuestMain.RelatedEventId then
    return false
  end
  if not DataMgr.DNASeasonMain or not DataMgr.DNASeasonMain[SeasonId] then
    return false
  end
  return true
end

function M:GetSeasonId()
  return self.SeasonId
end

function M:GetEventId()
  return self.EventId
end

function M:GetQuestMain()
  if not self.SeasonId then
    return nil
  end
  return DataMgr.DNASeasonQuestMain and DataMgr.DNASeasonQuestMain[self.SeasonId]
end

function M:GetEventConfig()
  if not self.EventId then
    return nil
  end
  return DataMgr.EventMain and DataMgr.EventMain[self.EventId]
end

function M:IsEventOpen()
  if not self.EventId then
    return false
  end
  return ActivityUtils.CheckEventIsOpen(self.EventId, nil, false) == true
end

function M:GetEventEndTime()
  local EventConfig = self:GetEventConfig()
  local EventEndTime = EventConfig and EventConfig.EventEndTime
  if not EventEndTime then
    return nil
  end
  return EventEndTime:GetTime()
end

function M:GetRemainSeconds()
  local EndTime = self:GetEventEndTime()
  if not EndTime then
    return 0
  end
  local RemainSeconds = EndTime - TimeUtils.NowTime()
  if RemainSeconds < 0 then
    return 0
  end
  return RemainSeconds
end

function M:GetShopJumpId()
  local QuestMain = self:GetQuestMain()
  local ShopJumpId = QuestMain and QuestMain.ShopJumpId
  if type(ShopJumpId) ~= "number" or ShopJumpId <= 0 then
    return nil
  end
  return ShopJumpId
end

function M:GetPhotoImagePath()
  local QuestMain = self:GetQuestMain()
  local ImagePath = QuestMain and QuestMain.ImagePath
  if not ImagePath or "" == ImagePath then
    return nil
  end
  return ImagePath
end

AssembleComponents(M)
return M
