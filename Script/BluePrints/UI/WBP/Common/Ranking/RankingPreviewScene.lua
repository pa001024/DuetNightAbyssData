require("UnLua")
local DisplayController = require("BluePrints.UI.WBP.PersonInfo.Showcase.PersonInfo_DisplayController")
local DisplayDraft = require("BluePrints.UI.WBP.PersonInfo.Showcase.PersonInfo_DisplayDraft")
local PreviewLevelHandoffMask = require("BluePrints.UI.Common.Preview.PreviewLevelHandoffMask")
local PreviewScenePreloader = require("BluePrints.UI.Common.Preview.PreviewScenePreloader")
local M = {}
local TAG = "[RankingPreviewScene]"
local PreviewReadyTimerKey = "RankingPreviewReady"
local PreviewReadyCheckInterval = 0.05
local PreviewReadyMaxChecks = 100

function M:New(ViewUI, Config)
  local Obj = {}
  self.__index = self
  setmetatable(Obj, self)
  Obj.ViewUI = ViewUI
  Obj.Config = Config or {}
  Obj.Controller = nil
  Obj._bInited = false
  Obj.bStackCovered = nil
  return Obj
end

function M:Init()
  if self._bInited then
    return true
  end
  self.Controller = DisplayController:New({
    ViewUI = self.ViewUI,
    SceneId = self.Config.SceneId,
    EPreviewSceneType = self.Config.EPreviewSceneType or CommonConst.EPreviewSceneType.PreviewCommon,
    PreviewInstanceKey = self.Config.PreviewInstanceKey or "RankingPreview",
    SkyBoxIndex = self.Config.SkyBoxIndex,
    SkipInitialDraftLoad = true,
    DeferredEntityRebuild = true
  })
  self.Controller.UIName = self.Config.UIName or self.ViewUI and self.ViewUI.GetUIConfigName and self.ViewUI:GetUIConfigName() or "RankingPreview"
  EventManager:FireEvent(EventID.OnExternalPreviewAcquired)
  self.Controller:OnOpened()
  self._bInited = true
  return true
end

function M:Show(Draft)
  if self.bStackCovered then
    self.LastDraft = Draft
    return true
  end
  if not self._bInited then
    self:Init()
  end
  if not self.Controller then
    DebugPrint(TAG .. " Show aborted: no controller")
    PreviewLevelHandoffMask.Hide(self.ViewUI)
    return false
  end
  if not Draft then
    DebugPrint(TAG .. " Show aborted: nil draft")
    PreviewLevelHandoffMask.Hide(self.ViewUI)
    return false
  end
  if not self.Controller:ApplyPreviewDraft(Draft) then
    DebugPrint(TAG .. " Show failed: ApplyPreviewDraft returned false")
    PreviewLevelHandoffMask.Hide(self.ViewUI)
    return false
  end
  if self.Controller.IsPreviewSuspended then
    self.Controller:ResumePreviewControl()
  end
  local Runtime = self.Controller.PreviewCameraRuntime
  if Runtime and Runtime.OriginalFOV then
    Runtime:SetFOV(Runtime.OriginalFOV)
  end
  if not self.Controller.IsControlled then
    self.Controller:ViewTarget()
  end
  if Draft.Camera then
    self.Controller:ApplyDraftCamera(Draft.Camera)
  end
  self.LastDraft = Draft
  return true
end

function M:AwaitPreviewReady(Draft, OnComplete)
  local ViewUI = self.ViewUI
  local Controller = self.Controller
  local Checks = 0
  ViewUI:RemoveTimer(PreviewReadyTimerKey)
  
  local function Check()
    if not IsValid(ViewUI) or self.bStackCovered or self.Controller ~= Controller or self.LastDraft ~= Draft then
      return
    end
    Checks = Checks + 1
    local SceneService = Controller.SceneService
    local bEntitiesReady, bHasValidEntity = Controller:GetDeferredEntityBuildResult()
    if not SceneService:IsSceneLoaded() or false == bEntitiesReady and not bHasValidEntity then
      OnComplete(false)
    elseif nil ~= bEntitiesReady and SceneService:IsSceneReady() then
      OnComplete(bEntitiesReady, not bEntitiesReady and bHasValidEntity)
    elseif Checks >= PreviewReadyMaxChecks then
      OnComplete(false)
    else
      ViewUI:AddTimer(PreviewReadyCheckInterval, Check, false, 0, PreviewReadyTimerKey, true)
    end
  end
  
  Check()
end

function M:BuildBackgroundDraft(Draft)
  local BackgroundDraft = DisplayDraft:CreateEmpty(Draft.Scene and Draft.Scene.SceneId)
  BackgroundDraft.Scene = Draft.Scene or BackgroundDraft.Scene
  BackgroundDraft.Camera = Draft.Camera or BackgroundDraft.Camera
  return BackgroundDraft
end

function M:ClearPreviewForEmptyBoard()
  self.Controller:CancelDeferredEntityRebuild()
  if self.LastDraft then
    self.LastDraft = self:BuildBackgroundDraft(self.LastDraft)
  end
end

function M:SuspendView()
  self.LastDraft = nil
  if self.Controller and self.Controller.SuspendPreviewControl then
    self.Controller:CancelDeferredEntityRebuild()
    self.Controller:SuspendPreviewControl()
  end
end

function M:ReleaseLevelForStack()
  self.bStackCovered = true
  PreviewScenePreloader:Release(self.Config.PreviewInstanceKey or "RankingPreview", true)
  local Controller = self.Controller
  if not Controller then
    return
  end
  Controller:CancelDeferredEntityRebuild()
  Controller:SuspendPreviewControl()
  Controller.SceneService:UnloadScene(true)
end

function M:RestoreLevelForStack()
  self.bStackCovered = nil
  if not self.LastDraft then
    return
  end
  self:Show(self.LastDraft)
  local ViewUI = self.ViewUI
  if ViewUI and ViewUI.ApplyRankingStickerPreview then
    local Sticker = self.LastDraft.Other and self.LastDraft.Other.Sticker
    ViewUI:ApplyRankingStickerPreview(Sticker)
  end
end

function M:Destroy()
  self.bStackCovered = nil
  if IsValid(self.ViewUI) then
    self.ViewUI:RemoveTimer(PreviewReadyTimerKey)
  end
  if not self.Controller then
    return
  end
  self.Controller:OnClosed()
  self.Controller:OnDestruct()
  self.Controller = nil
  self._bInited = false
  EventManager:FireEvent(EventID.OnExternalPreviewReleased)
end

return M
