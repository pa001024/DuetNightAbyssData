require("UnLua")
local PreviewSceneService = require("BluePrints.UI.Common.Preview.PreviewSceneService")
local M = {}
local POLL_INTERVAL = 0.05
local DEFAULT_TIMEOUT = 3
local TIMER_KEY = "PreviewScenePreloadPoll"
local Active

local function InvokeCallbacks(Session, bSuccess)
  if not Session then
    return
  end
  Session.bDone = bSuccess
  local Callbacks = Session.Callbacks or {}
  Session.Callbacks = {}
  for _, Callback in ipairs(Callbacks) do
    if type(Callback) == "function" then
      Callback(bSuccess)
    end
  end
end

function M:Preload(ViewUI, InstanceKey, OnDone, Timeout)
  if not IsValid(ViewUI) or type(InstanceKey) ~= "string" or "" == InstanceKey then
    if OnDone then
      OnDone(false)
    end
    return false
  end
  if Active then
    if Active.InstanceKey == InstanceKey then
      if Active.bDone then
        if OnDone then
          OnDone(true)
        end
        return true
      end
      if OnDone then
        table.insert(Active.Callbacks, OnDone)
      end
      return true
    end
    self:Release()
  end
  local Service = PreviewSceneService:New({ViewUI = ViewUI, PreviewInstanceKey = InstanceKey})
  Service:LoadScene(CommonConst.EPreviewSceneType.PreviewCommon)
  Active = {
    Service = Service,
    ViewUI = ViewUI,
    InstanceKey = InstanceKey,
    bDone = false,
    Callbacks = OnDone and {OnDone} or {}
  }
  local Elapsed = 0
  local TimeoutSeconds = Timeout or DEFAULT_TIMEOUT
  ViewUI:AddTimer(POLL_INTERVAL, function()
    local Session = Active
    if not Session or Session.Service ~= Service then
      return
    end
    Elapsed = Elapsed + POLL_INTERVAL
    if Service:IsSceneReady() then
      ViewUI:RemoveTimer(TIMER_KEY)
      DebugPrint(string.format("[PreviewScenePreload] ready key=%s cost=%.2fs", InstanceKey, Elapsed))
      InvokeCallbacks(Session, true)
    elseif Elapsed >= TimeoutSeconds then
      ViewUI:RemoveTimer(TIMER_KEY)
      DebugPrint(string.format("[PreviewScenePreload] timeout key=%s cost=%.2fs", InstanceKey, Elapsed))
      Active = nil
      Service:UnloadScene()
      InvokeCallbacks(Session, false)
    end
  end, true, 0, TIMER_KEY, true)
  return true
end

function M:Release(InstanceKey, bKeepWorldLoaded)
  local Session = Active
  if not Session or InstanceKey and Session.InstanceKey ~= InstanceKey then
    return
  end
  Active = nil
  if IsValid(Session.ViewUI) then
    Session.ViewUI:RemoveTimer(TIMER_KEY)
  end
  if Session.Service then
    Session.Service:UnloadScene(bKeepWorldLoaded)
  end
  Session.Callbacks = nil
end

function M:IsReady(InstanceKey)
  return nil ~= Active and Active.bDone == true and (nil == InstanceKey or Active.InstanceKey == InstanceKey)
end

return M
