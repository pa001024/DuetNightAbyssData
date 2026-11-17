local Component = {}
local ActivityUtils = require("Blueprints.UI.WBP.Activity.ActivityUtils")

function Component:GetTempleEventId(IsUseRewardTime)
  local EventIds = {}
  for EventId in pairs(DataMgr.EventId2TempleLevelType) do
    local EventConfig = DataMgr.EventMain[EventId]
    if EventConfig and EventConfig.ServerEventType == "Temple" and ActivityUtils.CheckEventIsOpen(EventId, EventConfig, IsUseRewardTime) then
      table.insert(EventIds, EventId)
    end
  end
  table.sort(EventIds)
  return EventIds[#EventIds]
end

function Component:EnterWorld()
  EventManager:AddEvent(EventID.OnLoginSuccess, self, self.OnLoginSuccess)
end

function Component:LeaveWorld()
  EventManager:RemoveEvent(EventID.OnLoginSuccess, self)
end

function Component:OnLoginSuccess()
  local EventId = self:GetTempleEventId()
  if not EventId then
    return
  end
  self:RefreshTempleSoloNewLevelReddot(EventId)
  self:RefreshTempleSoloEventRewardReddot(EventId)
end

function Component:TempleGetReward(TempleRewardId, CallBack)
  self.logger.info("TempleGetReward", TempleRewardId)
  
  local function Cb(ErrCode, Ret)
    if CallBack then
      CallBack(ErrCode, Ret)
    end
    DebugPrint("TempleGetReward", ErrorCode:Name(ErrCode))
  end
  
  self:CallServer("TempleGetReward", Cb, TempleRewardId)
end

function Component:TempleGetAllModeReward(EventId, IsHardMode, CallBack)
  self.logger.info("TempleGetAllModeReward", EventId, IsHardMode)
  
  local function Cb(ErrCode, Ret)
    if CallBack then
      CallBack(ErrCode, Ret)
    end
    DebugPrint("TempleGetAllModeReward", ErrorCode:Name(ErrCode))
  end
  
  self:CallServer("TempleGetAllModeReward", Cb, EventId, IsHardMode)
end

function Component:RefreshTempleSoloNewLevelReddot(EventId)
  EventId = EventId or self:GetTempleEventId()
  if not EventId then
    return
  end
  if not ReddotManager.GetTreeNode("TempleSoloNewLevel") then
    ReddotManager.AddNodeEx("TempleSoloNewLevel")
  end
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail("TempleSoloNewLevel")
  for DungeonId, _ in pairs(DataMgr.TempleEventLevel) do
    if 1 == CacheDetail[DungeonId] then
      CacheDetail[DungeonId] = nil
    end
  end
  ReddotManager.ClearLeafNodeCount("TempleSoloNewLevel")
  self:_TryAddTempleSoloNewLevelReddot(EventId)
end

function Component:_TryAddTempleSoloNewLevelReddot(EventId)
  local ReddotNode = ReddotManager.GetTreeNode("TempleSoloNewLevel")
  ReddotNode = ReddotNode or ReddotManager.AddNodeEx("TempleSoloNewLevel")
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail("TempleSoloNewLevel")
  if CacheDetail.EventId ~= EventId then
    ReddotManager.ClearLeafNodeCount("TempleSoloNewLevel", true)
  end
  CacheDetail = ReddotManager.GetLeafNodeCacheDetail("TempleSoloNewLevel")
  CacheDetail.EventId = EventId
  local TempleSoloLevel = DataMgr.TempleEventLevel
  local CurrentTime = TimeUtils.NowTime()
  local IncreaseNum = 0
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  for DungeonId, Info in pairs(TempleSoloLevel) do
    local TempleTypeInfo = DataMgr.TempleEventType[Info.TempleTypeId]
    local IsCurrentEventLevel = TempleTypeInfo and TempleTypeInfo.EventId == EventId
    if IsCurrentEventLevel and not CacheDetail[DungeonId] and (not Info.UnlockDate or CurrentTime >= Info.UnlockDate) then
      local IsPass = false
      if Avatar.Temple then
        local CurStar = Avatar.Temple[EventId] and Avatar.Temple[EventId].FinishStars[DungeonId] or 0
        if CurStar >= CommonConst.TemplePassNeedStar then
          IsPass = true
        end
      end
      if not IsPass then
        if not Info.PreDungeon then
          CacheDetail[DungeonId] = 1
          IncreaseNum = IncreaseNum + 1
        else
          local MaxStar = 0
          local TargetStar = CommonConst.TemplePassNeedStar
          local PreInfo = TempleSoloLevel[Info.PreDungeon]
          if PreInfo then
            MaxStar = Avatar.Temple[EventId] and Avatar.Temple[EventId].FinishStars[PreInfo.DungeonId] or 0
          end
          if TargetStar <= MaxStar then
            CacheDetail[DungeonId] = 1
            IncreaseNum = IncreaseNum + 1
          end
        end
      end
    end
  end
  if IncreaseNum > 0 then
    ReddotManager.IncreaseLeafNodeCount("TempleSoloNewLevel", IncreaseNum)
  end
end

function Component:RefreshTempleSoloEventRewardReddot(EventId)
  EventId = EventId or self:GetTempleEventId(true)
  if not EventId then
    return
  end
  if not ReddotManager.GetTreeNode("TempleSoloEventReward") then
    ReddotManager.AddNodeEx("TempleSoloEventReward")
  end
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail("TempleSoloEventReward")
  CacheDetail[1] = nil
  CacheDetail[2] = nil
  ReddotManager.ClearLeafNodeCount("TempleSoloEventReward")
  self:_TryAddTempleSoloEventRewardReddot(EventId)
end

function Component:_TryAddTempleSoloEventRewardReddot(EventId)
  local ReddotNode = ReddotManager.GetTreeNode("TempleSoloEventReward")
  ReddotNode = ReddotNode or ReddotManager.AddNodeEx("TempleSoloEventReward")
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail("TempleSoloEventReward")
  if CacheDetail.EventId ~= EventId then
    ReddotManager.ClearLeafNodeCount("TempleSoloEventReward", true)
  end
  CacheDetail = ReddotManager.GetLeafNodeCacheDetail("TempleSoloEventReward")
  CacheDetail.EventId = EventId
  local TempleEventReward = DataMgr.TempleEventReward
  local IncreaseNum = 0
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  for TempleRewardId, Info in pairs(TempleEventReward) do
    if Info.EventId == EventId and not CacheDetail[TempleRewardId] then
      local CanGot = false
      if Avatar.Temple then
        local TempleEventData = Avatar.Temple[EventId]
        local Item = {}
        local RewardState = 0
        if TempleEventData and TempleEventData.ProgressRewardsGot and TempleEventData.ProgressRewardsGot[TempleRewardId] then
          if 1 == TempleEventData.ProgressRewardsGot[TempleRewardId] then
            RewardState = 1
          elseif 2 == TempleEventData.ProgressRewardsGot[TempleRewardId] then
            RewardState = 2
          end
        end
        CanGot = 1 == RewardState
      end
      if CanGot then
        IncreaseNum = IncreaseNum + 1
        if not Info.IsHardMode then
          if not CacheDetail[1] then
            CacheDetail[1] = {}
          end
          CacheDetail[1][TempleRewardId] = 1
        else
          if not CacheDetail[2] then
            CacheDetail[2] = {}
          end
          CacheDetail[2][TempleRewardId] = 1
        end
      end
    end
  end
  if IncreaseNum > 0 then
    ReddotManager.IncreaseLeafNodeCount("TempleSoloEventReward", IncreaseNum)
  end
end

return Component
