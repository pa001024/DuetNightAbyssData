local Common = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelCommon")
local Model = require("BluePrints.UI.WBP.DNASeasonTopLevel.Model.DNASeasonTopLevelModel")
local Data = require("BluePrints.UI.WBP.DNASeasonTopLevel.Model.DNASeasonTopLevelData")
local M = Class("BluePrints.Common.MVC.Controller")

function M:Init()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    self:Destory()
    return false, Common.Reason.AvatarUnavailable
  end
  if self.bInited then
    if self:GetAvatar() == Avatar then
      return true
    end
    self:Destory()
  end
  M.Super.Init(self)
  self.SessionId = (self.SessionId or 0) + 1
  EventManager:AddEvent(EventID.OnLoginSuccess, self, self.ScheduleTalentReddotRefresh)
  EventManager:AddEvent(EventID.OnActivityTimeOpen, self, self.ScheduleTalentReddotRefresh)
  EventManager:AddEvent(EventID.OnActivityTimeOpenClose, self, self.ScheduleTalentReddotRefresh)
  EventManager:AddEvent(EventID.ConditionComplete, self, self.ScheduleTalentReddotRefresh)
  self:ScheduleTalentReddotRefresh()
  return true
end

function M:Destory()
  if not self.bInited then
    return
  end
  self.PendingRequest = nil
  EventManager:RemoveEvent(EventID.OnLoginSuccess, self)
  EventManager:RemoveEvent(EventID.OnActivityTimeOpen, self)
  EventManager:RemoveEvent(EventID.OnActivityTimeOpenClose, self)
  EventManager:RemoveEvent(EventID.ConditionComplete, self)
  self:ClearTalentReddot()
  M.Super.Destory(self)
end

function M:GetModel()
  return Model
end

function M:GetEventName()
  return EventID.DNASeasonTopLevelControllerEvent
end

function M:IsCurrentSession(SessionId, Avatar)
  return self.bInited == true and self.SessionId == SessionId and self:GetAvatar() == Avatar
end

function M:OnAvatarDataChanged(Avatar, Reason)
  if not self.bInited or self:GetAvatar() ~= Avatar then
    return
  end
  Model:OnAvatarDataChanged()
  self:TryFinishPendingRequest()
  self:ScheduleTalentReddotRefresh()
  self:NotifyEvent(Common.Event.OnDataChanged, Reason, Model.DataRevision)
end

function M:ScheduleTalentReddotRefresh()
  if not (self.bInited and DataMgr) or not DataMgr.ReddotNode then
    return
  end
  if self:IsExistTimer("SeasonTalentReddot") then
    return
  end
  local SessionId, Avatar = self.SessionId, self:GetAvatar()
  self:AddTimer(0.01, function()
    if self:IsCurrentSession(SessionId, Avatar) then
      self:RefreshEntryReddots()
    end
  end, false, 0, "SeasonTalentReddot", true)
end

function M:RefreshEntryReddots()
  if not DataMgr or not DataMgr.ReddotNode then
    return
  end
  if not self:Init() then
    return
  end
  self:StopTimer("SeasonTalentReddot")
  local ReddotManager = require("BluePrints.UI.Reddot.ReddotManager")
  if not ReddotManager.Root then
    return
  end
  ReddotManager.AddNodeEx("Acti_DNASeasonTab")
  local Node = ReddotManager.GetTreeNode(Common.ActivationReddotNode)
  if not Node or not Node.Cache then
    return
  end
  local Avatar = self:GetAvatar()
  local Seasons = DataMgr.DNASeasonQuestMain
  local Season = Seasons and Seasons[Avatar.DNASeasonSeasonId]
  local EventId = Season and Season.RelatedEventId
  local ActivityUtils = require("BluePrints.UI.WBP.Activity.ActivityUtils")
  local TimeUtils = require("Utils.TimeUtils")
  local bOpen = EventId and ActivityUtils.CheckEventIsOpenNoCache(EventId, nil, false, "GameEvent", TimeUtils.NowTime()) == true
  local Reminders = bOpen and self:GetModel():GetTalentReminders()
  local bShow = Reminders and Reminders.bReady and Reminders.Count > 0
  Node.Cache.Detail = bShow and Reminders.NodeIds or {}
  if bShow and 0 == Node.Count then
    ReddotManager.IncreaseLeafNodeCount(Common.ActivationReddotNode, 1)
  elseif not bShow and Node.Count > 0 then
    ReddotManager.ClearLeafNodeCount(Common.ActivationReddotNode, true)
  end
end

function M:ClearTalentReddot()
  if not DataMgr or not DataMgr.ReddotNode then
    return
  end
  local ReddotManager = require("BluePrints.UI.Reddot.ReddotManager")
  if not ReddotManager.Root then
    return
  end
  local Node = ReddotManager.GetTreeNode(Common.ActivationReddotNode)
  if Node then
    ReddotManager.ClearLeafNodeCount(Common.ActivationReddotNode, true)
  end
end

function M:GetRequestState()
  local Request = self.PendingRequest
  if not Request then
    return {
      State = Common.RequestState.Idle
    }
  end
  return {
    State = Request.State,
    SeasonId = Request.SeasonId,
    NodeId = Request.NodeId,
    Operation = Request.Operation,
    Reason = Request.Reason
  }
end

function M:IsCurrentRequest(Request)
  return self.PendingRequest == Request and self:IsCurrentSession(Request.SessionId, Request.Avatar)
end

function M:NotifyRequestState()
  self:NotifyEvent(Common.Event.OnRequestStateChanged, self:GetRequestState())
end

function M:FinishRequest(Request, bSuccess, Reason, Response)
  if not self:IsCurrentRequest(Request) then
    return
  end
  self:StopTimer(Request.TimerKey)
  self.PendingRequest = nil
  self:NotifyRequestState()
  self:NotifyEvent(Common.Event.OnOperationFinished, {
    bSuccess = bSuccess,
    Reason = Reason,
    Response = Response,
    SeasonId = Request.SeasonId,
    NodeId = Request.NodeId,
    Operation = Request.Operation,
    TargetLevel = Request.TargetLevel,
    SessionId = Request.SessionId
  })
end

function M:TryFinishPendingRequest()
  local Request = self.PendingRequest
  if not Request or not self:IsCurrentRequest(Request) then
    return
  end
  local State = Data.ReadState(Request.Avatar)
  if State and State.SeasonId ~= nil and State.SeasonId ~= Request.SeasonId then
    self:FinishRequest(Request, false, Common.Reason.SeasonChanged)
    return
  end
  if not Request.Response and Request.State ~= Common.RequestState.Uncertain then
    return
  end
  if Data.IsRequestApplied(Request.Avatar, Request, Request.Response) == true then
    self:FinishRequest(Request, true, nil, Request.Response)
  end
end

function M:OnRequestTimeout(Request)
  if not self:IsCurrentRequest(Request) then
    return
  end
  self:StopTimer(Request.TimerKey)
  Request.TimerKey = nil
  Request.State, Request.Reason = Common.RequestState.Uncertain, Common.Reason.RequestTimeout
  self:NotifyRequestState()
  self:TryFinishPendingRequest()
end

function M:OnOperationResponse(Request, Response)
  if not self:IsCurrentRequest(Request) or Request.bResponseReceived then
    return
  end
  local State = Data.ReadState(Request.Avatar)
  if State and State.SeasonId ~= nil and State.SeasonId ~= Request.SeasonId then
    self:FinishRequest(Request, false, Common.Reason.SeasonChanged)
    return
  end
  if type(Response) ~= "table" or type(Response.bSuccess) ~= "boolean" then
    self:StopTimer(Request.TimerKey)
    Request.TimerKey = nil
    Request.State, Request.Reason = Common.RequestState.Uncertain, Common.Reason.InvalidResponse
    self:NotifyRequestState()
    self:TryFinishPendingRequest()
    return
  end
  Request.bResponseReceived = true
  if not Response.bSuccess then
    self:FinishRequest(Request, false, Common.GetOperationErrorReason(Response.ErrorCode), Response)
    return
  end
  Request.Response = Response
  if Request.State ~= Common.RequestState.Uncertain then
    Request.State, Request.Reason = Common.RequestState.AwaitingSync, Common.Reason.SyncContractPending
    self:NotifyRequestState()
  end
  self:TryFinishPendingRequest()
end

function M:ActivateTalent(NodeId)
  return self:RequestTalentOperation(NodeId, Common.Operation.Activate)
end

function M:UpgradeTalent(NodeId)
  return self:RequestTalentOperation(NodeId, Common.Operation.Upgrade)
end

function M:RequestTalentOperation(NodeId, Operation)
  if not self.bInited then
    return false, Common.Reason.NotInitialized
  end
  if self.PendingRequest then
    return false, Common.Reason.RequestBusy
  end
  local Check = Model:CheckTalentOperation(NodeId, Operation)
  if not Check.bAllowed then
    return false, Check.Reason, Check
  end
  local Avatar = self:GetAvatar()
  local Request = {
    Avatar = Avatar,
    SessionId = self.SessionId,
    SeasonId = Check.SeasonId,
    NodeId = NodeId,
    Operation = Operation,
    CurrentLevel = Check.CurrentLevel,
    TargetLevel = Check.TargetLevel,
    State = Common.RequestState.Requesting
  }
  self.PendingRequest = Request
  self:NotifyRequestState()
  if not self:IsCurrentRequest(Request) then
    return false, Common.Reason.SessionEnded
  end
  
  local function Callback(Response)
    self:OnOperationResponse(Request, Response)
  end
  
  local bSent, Reason
  if Operation == Common.Operation.Activate then
    bSent, Reason = Avatar:RequestDNASeasonTalentActivation(Callback, Request)
  else
    bSent, Reason = Avatar:RequestDNASeasonTalentUpgrade(Callback, Request)
  end
  if true ~= bSent then
    self:FinishRequest(Request, false, Reason or Common.Reason.RpcContractPending)
    return false, Reason or Common.Reason.RpcContractPending
  end
  local Timeout = Common.RequestTimeoutSeconds
  if self:IsCurrentRequest(Request) and Request.State ~= Common.RequestState.Uncertain and type(Timeout) == "number" and Timeout > 0 and Timeout < math.huge then
    Request.TimerKey = self:AddTimer(Timeout, function()
      self:OnRequestTimeout(Request)
    end, false, Timeout, nil, true)
  end
  return true
end

return M
