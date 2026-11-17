require("UnLua")
local UIUtils = require("Utils.UIUtils")
local CommonConst = require("CommonConst")
local RewardUtils = require("Utils.RewardUtils")
local Widgets = require("BluePrints.UI.QuestReview.Widget.QuestReviewWidgets")
local QRLog = require("BluePrints.UI.QuestReview.Widget.QuestReviewLog")
local TextKey = {
  BtnReview = "UI_QuestReview_06",
  BtnStop = "UI_QuestReview_04",
  NodeLocked = "UI_QuestReview_08",
  Rewards = "UI_QUEST_REWARDS"
}
local BUTTON_STATE = {
  Normal = 1,
  Forbidden = 2,
  Locked = 3
}
local WS_BTN_INDEX_REVIEW = 0
local WS_BTN_INDEX_STOP = 1
local LOCKED_OPACITY = 0.45
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Construct()
  self.Image_Logo = Widgets.Find(self, "Image_Logo")
  self.Btn_Close = Widgets.Find(self, "Btn_Close")
  self.Btn_Review = Widgets.Find(self, "Btn_Review")
  self.Btn_Stop = Widgets.Find(self, "Btn_Stop")
  self.List_Reward = Widgets.Find(self, "List_Reward")
  self.WS_Btn = Widgets.Find(self, "WS_Btn")
  self.Panel_Reward = Widgets.Find(self, "Panel_Reward")
  self.Main = Widgets.Find(self, "Main")
  local RootCanvas = self.WidgetTree and self.WidgetTree.RootWidget
  if RootCanvas then
    RootCanvas:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  self:BindOwnButtons()
  self:SetVisibility(UIConst.VisibilityOp.Collapsed)
  if self.Out then
    self:BindToAnimationFinished(self.Out, {
      self,
      self.OnOutAnimationFinished
    })
  end
end

function M:Destruct()
  self:UnbindOwnButtons()
  if self.In then
    self:UnbindAllFromAnimationFinished(self.In)
  end
  if self.Out then
    self:UnbindAllFromAnimationFinished(self.Out)
  end
end

function M:OnOutAnimationFinished()
  if not self.bClosing then
    return
  end
  self.bClosing = false
  self:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self:NotifyClosedOnce()
end

function M:Init(Node, Chain)
  if self.bClosing then
    self.bClosing = false
    self:StopAnimation(self.Out)
  end
  self.bClosedNotified = false
  self.bLoggedBody = false
  self.Node = Node
  self.Chain = Chain
  QRLog("QRBacktrack", "侧栏 Init 实例=%s 节点表=%s 节点=%s 链表=%s 链=%s", tostring(self), tostring(Node), tostring(Node and Node.QuestId), tostring(Chain), tostring(Chain and Chain.QuestChainId))
  self:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self:RefreshPopupInfo()
  self:PlayIn()
end

function M:RefreshPopupInfo()
  local Node = self.Node
  if not Node then
    return
  end
  self.Text_Title:SetText(self:ResolvePopupTitle(Node))
  local DescText = Node.DetailText
  if self:IsEndingNode(Node) then
    DescText = Node.DescText
    if (GText(DescText) or "") == "" then
      DescText = Node.DetailText
    end
  end
  self.Text_Desc:SetText(GText(DescText) or "")
  self:RefreshPopupImage(Node)
  self:RefreshRewards(Node)
  self.Btn_Review:SetText(GText(TextKey.BtnReview))
  self.Btn_Stop:SetText(GText(TextKey.BtnStop))
  local bIsDoing = Node.State == CommonConst.QuestBacktrackNodeState.Doing
  self.bIsStopState = bIsDoing
  self.WS_Btn:SetActiveWidgetIndex(bIsDoing and WS_BTN_INDEX_STOP or WS_BTN_INDEX_REVIEW)
  self:SetButtonVisibility(self:IsNodeUnlocked(Node))
  self:RefreshButtonStates(Node)
end

function M:Close()
  if self.bClosing then
    return
  end
  self.bClosing = true
  self.bClosedNotified = false
  if self:PlayOut() then
    return
  end
  self:HideNow(false)
end

function M:SetRequesting(bRequesting)
  self.bRequesting = true == bRequesting
  self:RefreshButtonStates(self.Node)
end

function M:GetGamepadActionText()
  if self:IsStopBlocked() or not self:IsNodeUnlocked(self.Node) then
    return ""
  end
  return GText(self.bIsStopState and TextKey.BtnStop or TextKey.BtnReview)
end

function M:ActivateGamepadAction()
  if self.bRequesting or self:IsStopBlocked() then
    return
  end
  local Node = self.Node
  if not self:IsNodeUnlocked(Node) then
    self:OnButtonForbidClicked()
    return
  end
  if self.WS_Btn:GetActiveWidgetIndex() == WS_BTN_INDEX_STOP then
    if self:ResolveStopState(Node) == BUTTON_STATE.Locked then
      self:OnButtonForbidClicked()
      return
    end
    self:OnStopClicked()
    return
  end
  if self:ResolveReviewState(Node) == BUTTON_STATE.Locked then
    self:OnButtonForbidClicked()
    return
  end
  self:OnReviewClicked()
end

function M:BindEventOnReview(Obj, Func)
  self.ReviewClickedObj = Obj
  self.ReviewClickedFunc = Func
end

function M:BindEventOnStop(Obj, Func)
  self.StopClickedObj = Obj
  self.StopClickedFunc = Func
end

function M:BindEventOnClosed(Obj, Func)
  self.ClosedObj = Obj
  self.ClosedFunc = Func
end

function M:HideNow(bSilent)
  if self.In then
    self:StopAnimation(self.In)
  end
  if self.Out then
    self:StopAnimation(self.Out)
  end
  self.bClosing = false
  self:SetVisibility(UIConst.VisibilityOp.Collapsed)
  if bSilent then
    self.bClosedNotified = true
  else
    self:NotifyClosedOnce()
  end
end

function M:IsShown()
  if not self.GetVisibility then
    return true
  end
  return self:GetVisibility() ~= UIConst.VisibilityOp.Collapsed
end

function M:IsPointInBody(Pos)
  if not Pos or not self:IsShown() then
    return false
  end
  local Body = self.Main
  if not IsValid(Body) then
    return false
  end
  local Geo = Body:GetCachedGeometry()
  if not Geo then
    return false
  end
  local Size = UE4.USlateBlueprintLibrary.GetLocalSize(Geo)
  if (Size.X or 0) <= 0 or (Size.Y or 0) <= 0 then
    return false
  end
  if not self.bLoggedBody then
    self.bLoggedBody = true
    local Origin = UE4.USlateBlueprintLibrary.LocalToAbsolute(Geo, UE4.FVector2D(0, 0))
    QRLog("QR", "侧栏身体 左上 %.0f,%.0f 尺寸 %.0fx%.0f", Origin and Origin.X or -1, Origin and Origin.Y or -1, Size.X, Size.Y)
  end
  local Local = UE4.USlateBlueprintLibrary.AbsoluteToLocal(Geo, Pos)
  return Local.X >= 0 and Local.Y >= 0 and Local.X <= Size.X and Local.Y <= Size.Y
end

function M:PlayIn()
  if not self.In then
    return false
  end
  self:StopAnimation(self.In)
  self:PlayAnimation(self.In)
  return true
end

function M:PlayOut()
  if not self.Out then
    return false
  end
  self:StopAnimation(self.Out)
  self:PlayAnimation(self.Out)
  return true
end

function M:IsEndingNode(Node)
  return nil ~= Node and nil ~= Node.EndingId
end

function M:IsNodeUnlocked(Node)
  return nil ~= Node and nil ~= Node.Progress and Node.Progress ~= CommonConst.QuestBacktrackNodeProgress.Locked
end

function M:IsStopBlocked(Node)
  local Target = Node or self.Node
  return nil ~= Target and Target.State == CommonConst.QuestBacktrackNodeState.Doing and (not self.Chain or not self.Chain.bFinishedTrueEnd)
end

function M:HasFinishedEver(Node)
  if not Node then
    return false
  end
  if Node.bEverFinished ~= nil then
    return Node.bEverFinished == true
  end
  return Node.Progress == CommonConst.QuestBacktrackNodeProgress.Finished
end

function M:HasRewardClaimed(Node)
  if not Node then
    return false
  end
  if Node.bRewardClaimed ~= nil then
    return Node.bRewardClaimed == true
  end
  return self:HasFinishedEver(Node)
end

function M:ResolvePopupTitle(Node)
  local Name = GText(Node.NameText) or ""
  if "" ~= Name then
    return Name
  end
  local EndName = Node.EndTitle and GText(Node.EndTitle) or ""
  if "" ~= EndName then
    return EndName
  end
  return tostring(Node.QuestId)
end

function M:RefreshPopupImage(Node)
  local Image = self.Image_Logo
  local Icon = Node.IconPath and LoadObject(Node.IconPath)
  if Icon then
    Image:SetBrushResourceObject(Icon)
    Image:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  else
    Image:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function M:ResolveRewardItems(RewardIds)
  local Items = {}
  local RewardTable = DataMgr.Reward or {}
  for _, RewardId in ipairs(RewardIds or {}) do
    local Row = RewardTable[RewardId]
    if Row then
      for Index, ItemType in pairs(Row.Type or {}) do
        local ItemId = (Row.Id or {})[Index]
        local Count = RewardUtils:GetCount((Row.Count or {})[Index])
        if ItemId and DataMgr[ItemType] and DataMgr[ItemType][ItemId] then
          table.insert(Items, {
            ItemType = ItemType,
            ItemId = ItemId,
            Count = Count
          })
        end
      end
    end
  end
  return Items
end

function M:SetRewardPanelVisible(bShow)
  local Op = bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed
  if IsValid(self.Panel_Reward) then
    self.Panel_Reward:SetVisibility(Op)
  end
  if IsValid(self.Text_RewardTitle) then
    self.Text_RewardTitle:SetVisibility(Op)
  end
  if not bShow and IsValid(self.List_Reward) then
    self.List_Reward:ClearListItems()
  end
end

function M:RefreshRewards(Node)
  local Items = self:ResolveRewardItems(Node.RewardIds)
  self:SetRewardPanelVisible(#Items > 0)
  if 0 == #Items then
    return
  end
  if not self.bRewardTitleSet then
    self.bRewardTitleSet = true
    self.Text_RewardTitle:SetText(GText(TextKey.Rewards))
  end
  if not IsValid(self.List_Reward) then
    return
  end
  self.List_Reward:ClearListItems()
  local bGot = self:HasRewardClaimed(Node)
  for _, Item in ipairs(Items) do
    local Content = NewObject(UIUtils.GetCommonItemContentClass())
    Content.ItemType = Item.ItemType
    Content.Id = Item.ItemId
    Content.Count = Item.Count
    Content.IsShowDetails = true
    Content.bHasGot = bGot
    self.List_Reward:AddItem(Content)
  end
end

function M:SetButtonVisibility(bShow)
  local bIsStopState = self.bIsStopState == true
  local Hidden = UIConst.VisibilityOp.Collapsed
  local Shown = UIConst.VisibilityOp.SelfHitTestInvisible
  local bVisible = bShow and not self:IsStopBlocked()
  self.Btn_Review:SetVisibility(bVisible and not bIsStopState and Shown or Hidden)
  self.Btn_Stop:SetVisibility(bVisible and bIsStopState and Shown or Hidden)
end

function M:ResolveReviewState(Node)
  if self.bRequesting then
    return BUTTON_STATE.Forbidden
  end
  if not self:IsNodeUnlocked(Node) then
    return BUTTON_STATE.Locked
  end
  return BUTTON_STATE.Normal
end

function M:ResolveStopState(Node)
  if self.bRequesting then
    return BUTTON_STATE.Forbidden
  end
  if self:IsStopBlocked(Node) then
    return BUTTON_STATE.Locked
  end
  local Chain = self.Chain
  local Avatar = GWorld and GWorld:GetAvatar()
  if Avatar and Avatar.GiveUpQuestBacktrack and (not Chain or not Chain.QuestChainId) then
    return BUTTON_STATE.Locked
  end
  return BUTTON_STATE.Normal
end

function M:ApplyButtonState(Btn, State)
  if not IsValid(Btn) then
    return
  end
  local bLocked = State == BUTTON_STATE.Locked
  local bForbidden = bLocked or State == BUTTON_STATE.Forbidden
  if Btn.IsLocked == bLocked and Btn.IsForbidden == bForbidden then
    return
  end
  Btn.IsLocked = bLocked
  Btn.IsForbidden = bForbidden
  if bForbidden then
    Btn:PlayButtonForbidAnim()
  else
    Btn:PlayButtonUnForbidAnim()
  end
  Btn:SetRenderOpacity(bLocked and LOCKED_OPACITY or 1)
end

function M:RefreshButtonStates(Node)
  local Target = Node or self.Node
  if not Target then
    return
  end
  self:ApplyButtonState(self.Btn_Review, self:ResolveReviewState(Target))
  self:ApplyButtonState(self.Btn_Stop, self:ResolveStopState(Target))
end

function M:BindOwnButtons()
  self.Btn_Review:BindEventOnClicked(self, self.OnReviewClicked)
  self.Btn_Stop:BindEventOnClicked(self, self.OnStopClicked)
  self.Btn_Close:BindEventOnClicked(self, self.OnCloseClicked)
  self.Btn_Review:BindForbidStateExecuteEvent(self, self.OnButtonForbidClicked)
  self.Btn_Stop:BindForbidStateExecuteEvent(self, self.OnButtonForbidClicked)
end

function M:UnbindOwnButtons()
  self.Btn_Review:UnBindEventOnClickedByObj(self)
  self.Btn_Stop:UnBindEventOnClickedByObj(self)
  self.Btn_Close:UnBindEventOnClickedByObj(self)
end

function M:NotifyClosedOnce()
  if self.bClosedNotified then
    return
  end
  self.bClosedNotified = true
  if self.ClosedFunc then
    self.ClosedFunc(self.ClosedObj)
  end
end

function M:OnReviewClicked()
  if self.bRequesting then
    return true
  end
  if self.ReviewClickedFunc then
    QRLog("QRBacktrack", "侧栏点按钮 实例=%s 节点表=%s 节点=%s 链表=%s 链=%s", tostring(self), tostring(self.Node), tostring(self.Node and self.Node.QuestId), tostring(self.Chain), tostring(self.Chain and self.Chain.QuestChainId))
    self.ReviewClickedFunc(self.ReviewClickedObj, self.Node, self.Chain)
  end
  return false
end

function M:OnStopClicked()
  if self.bRequesting then
    return true
  end
  if self:ResolveStopState(self.Node) == BUTTON_STATE.Locked then
    self:OnButtonForbidClicked()
    return true
  end
  if self.StopClickedFunc then
    self.StopClickedFunc(self.StopClickedObj, self.Node, self.Chain)
  end
  return false
end

function M:OnButtonForbidClicked()
  local UIManager = UIManager(self)
  if UIManager and UIManager.ShowUITip then
    UIManager:ShowUITip(UIConst.Tip_CommonToast, GText(TextKey.NodeLocked), 2)
  end
end

function M:OnCloseClicked()
  self:Close()
end

return M
