local Component = {}
local PersonInfoModel = require("BluePrints.UI.WBP.PersonInfo.PersonInfoModel")

function Component:OnRaidSeasonEnd()
  self.logger.debug("ZJT_ OnRaidSeasonEnd 赛季结束 ")
end

function Component:OnRaidSeasonStart(CurrentRaidSeasonId)
  self.logger.debug("ZJT_ OnRaidSeasonEnd 赛季开始 ", CurrentRaidSeasonId)
end

function Component:OnRaidRankStart(CurrentRaidSeasonId, PreRaidGroupId)
  EventManager:FireEvent(EventID.OnRaidRankStart, CurrentRaidSeasonId, PreRaidGroupId)
  self.logger.debug("OnRaidRankStart 正式赛开始", CurrentRaidSeasonId, PreRaidGroupId)
end

function Component:RaidSeasonGetPreRaidRankInfo(InCallBack)
  self.logger.info("RaidSeasonGetPreRaidRankInfo")
  
  local function Cb(ErrCode)
    DebugPrint("RaidSeasonGetPreRaidRankInfo", ErrorCode:Name(ErrCode))
    if InCallBack then
      InCallBack(ErrCode)
    end
  end
  
  self:CallServer("RaidSeasonGetPreRaidRankInfo", Cb)
end

function Component:OnGetPreRaidRankInfo(RankInfo)
  self.logger.debug("OnGetPreRaidRankInfo", RankInfo)
  EventManager:FireEvent(EventID.OnPreRaidRankInfo, RankInfo)
end

function Component:RaidSeasonGetRaidRankInfo(InCallBack)
  self.logger.info("RaidSeasonGetRaidRankInfo")
  
  local function Cb(ErrCode)
    DebugPrint("RaidSeasonGetRaidRankInfo", ErrorCode:Name(ErrCode))
    if InCallBack then
      InCallBack(ErrCode)
    end
  end
  
  self:CallServer("RaidSeasonGetRaidRankInfo", Cb)
end

function Component:OnGetRaidRankInfo(RankInfo)
  self.logger.debug("OnGetRaidRankInfo", RankInfo)
  EventManager:FireEvent(EventID.OnRaidRankInfo, RankInfo)
end

function Component:RaidSeasonGetRaidRankTopN(InCallBack)
  self.logger.info("RaidSeasonGetRaidRankTopN")
  
  local function Cb(ErrCode)
    DebugPrint("RaidSeasonGetRaidRankTopN", ErrorCode:Name(ErrCode))
    if InCallBack then
      InCallBack(ErrCode)
    end
  end
  
  self:CallServer("RaidSeasonGetRaidRankTopN", Cb)
end

function Component:RaidSeasonSetSquadView(bSquadView, InCallBack)
  local function Cb(ErrCode)
    DebugPrint("RaidSeasonSetSquadView", ErrorCode:Name(ErrCode))
    
    if InCallBack then
      InCallBack(ErrCode)
    end
  end
  
  self:CallServer("RaidSeasonSetSquadView", Cb, bSquadView)
end

function Component:OnGetRaidRankTopN(ErrCode, TopNInfo)
  self.logger.debug("OnGetRaidRankTopN", ErrCode, TopNInfo)
  EventManager:FireEvent(EventID.OnRaidRankInfoTopN, TopNInfo)
end

function Component:RaidSeasonGetPreRankReward(InCallBack)
  self.logger.info("RaidSeasonGetPreRankReward")
  
  local function Cb(ErrCode, Ret)
    DebugPrint("RaidSeasonGetPreRankReward", ErrorCode:Name(ErrCode))
    if InCallBack then
      InCallBack(ErrCode, Ret)
    end
  end
  
  self:CallServer("RaidSeasonGetPreRankReward", Cb)
end

function Component:RaidSeasonGetFloorReward(InCallBack)
  self.logger.info("RaidSeasonGetFloorReward")
  
  local function Cb(ErrCode, Rewards)
    DebugPrint("RaidSeasonGetFloorReward", ErrorCode:Name(ErrCode))
    if InCallBack then
      InCallBack(ErrCode, Rewards)
    end
  end
  
  self:CallServer("RaidSeasonGetFloorReward", Cb)
end

function Component:RaidSeasonGetRaidRankReward(InCallBack)
  self.logger.info("RaidSeasonGetRaidRankReward")
  
  local function Cb(ErrCode, Ret)
    DebugPrint("RaidSeasonGetRaidRankReward", ErrorCode:Name(ErrCode))
    if InCallBack then
      InCallBack(ErrCode, Ret)
    end
  end
  
  self:CallServer("RaidSeasonGetRaidRankReward", Cb)
end

function Component:OnPlayerRaidRankRecord(RankInfo, PlayerUid)
  DebugPrintTable(RankInfo)
  self.logger.debug("OnPlayerRaidRankRecord", RankInfo, PlayerUid)
  if nil ~= PlayerUid then
    PersonInfoModel:CacheOtherRaidRankRecord(PlayerUid, RankInfo)
    DebugPrint("OnPlayerRaidRankRecord cached by uid:", PlayerUid)
    return
  end
  PersonInfoModel.OtherRaidSeasonRankRecord = RankInfo
  DebugPrint("PersonInfoModel.OtherRaidSeasonRankRecord updated:", RankInfo)
end

function Component:GetRaidSeasonRankRecord(InCallBack)
  self.logger.info("GetRaidSeasonRankRecord")
  
  local function Cb(ErrCode, Ret)
    DebugPrint("GetRaidSeasonRankRecord", ErrorCode:Name(ErrCode))
    if InCallBack then
      InCallBack(ErrCode, Ret)
    end
  end
  
  self:CallServer("GetRaidSeasonRankRecord", Cb)
end

return Component
