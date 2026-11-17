require("UnLua")
local CommonConst = require("CommonConst")
local RiftHudUtils = require("BluePrints.UI.WBP.DNASeasonRift.RiftHudUtils")
local ChallengeType = CommonConst.DNARiftChallengeType
local ChallengeState = CommonConst.DNARiftChallengeState
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C"
})
M._components = {
  "BluePrints.UI.BP_EMUserWidgetUtils_C"
}
M.FoldSwitchSeconds = 0.35
local ChallengeExpandSoundEvent = "event:/ui/common/association_boss_challenge_info_expand"
local ChallengeShrinkSoundEvent = "event:/ui/common/association_boss_challenge_info_shrink"
local FoldSwitchLockTimerKey = "RiftHudFoldSwitch"
local ListRefreshTimerKey = "RiftHudListRefresh"

function M:Initialize(Initializer)
  self.FloorConf = nil
  self.TrialList = nil
  self.ItemData = {}
  self.ItemOrder = {}
  self.bFolded = false
  self.bFoldSwitching = false
  self.bTickerRunning = false
end

function M:Construct()
  self:AddDispatcher(EventID.OnRepRiftChallenges, self, self.OnRepRiftChallenges)
  self:SetBubbleVisible(false)
  self:SetTeleportPanelVisible(false)
  self:InitInputTypeListen()
  self:ApplyFoldState()
end

function M:Destruct()
  self:StopTicker()
  self:RemoveTimer(FoldSwitchLockTimerKey)
  self:RemoveTimer(ListRefreshTimerKey)
  self.bFoldSwitching = false
  self:RemoveAllDispatcher()
  self.ItemData = {}
  self.ItemOrder = {}
  self.TrialList = nil
end

function M:InitPanel(FloorConf)
  if not FloorConf then
    DebugPrint("Error RiftMaterialPanel:InitPanel 层配置为空")
    return
  end
  self.FloorConf = FloorConf
  self:RefreshList()
  self:ApplyFoldState()
  self:BindFoldKey()
  DebugPrint("RiftMaterialPanel:InitPanel FloorId", FloorConf.FloorID)
end

function M:BindFoldKey()
  if self.Btn_Fold and self.Btn_Fold.BindSingleEventOnClicked then
    self.Btn_Fold:BindSingleEventOnClicked(self, self.OnFoldKey)
  end
  self:BindOneFoldKey(RiftHudUtils.FoldActionName)
  self:BindOneFoldKey(RiftHudUtils.FoldGamepadActionName)
end

function M:BindOneFoldKey(ActionName)
  if not ActionName or "" == ActionName then
    return
  end
  local Event = UE4.EInputEvent.IE_Pressed
  if self:IsListeningForInputAction(ActionName, Event) then
    return
  end
  local bBound = self:ListenForInputAction(ActionName, Event, false, {
    self,
    self.OnFoldKey
  })
  DebugPrint("RiftMaterialPanel:BindOneFoldKey 折叠按键", ActionName, "绑定结果", bBound)
end

function M:SetBubbleVisible(bShow)
  if not self.Bubble then
    return
  end
  self.Bubble:SetVisibility(bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
end

function M:GetChildWidgetByName(WidgetName)
  if not self.GetWidgetFromName or not WidgetName then
    return nil
  end
  local Widget = self:GetWidgetFromName(WidgetName)
  if IsValid(Widget) then
    return Widget
  end
  return nil
end

function M:SetTeleportPanelVisible(bShow)
  local Vis = bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed
  local Handled = {}
  
  local function Collapse(Widget)
    if not (Widget and IsValid(Widget)) or Handled[Widget] then
      return
    end
    Handled[Widget] = true
    Widget:SetVisibility(Vis)
  end
  
  Collapse(self.Panel_Tp)
  Collapse(self.WS_Tp)
  Collapse(self.Key_Tp)
  Collapse(self.Controller_Tp)
  Collapse(self.Btn_Tp)
  Collapse(self.Bubble)
  for _, WidgetName in ipairs({
    "Panel_Tp",
    "WS_Tp",
    "Key_Tp",
    "Controller_Tp",
    "Btn_Tp",
    "Bubble"
  }) do
    Collapse(self:GetChildWidgetByName(WidgetName))
  end
  if self.Btn_Tp then
    Collapse(self.Btn_Tp:GetParent())
  end
  if self.Bubble then
    Collapse(self.Bubble:GetParent())
  end
end

function M:IsFoldIconSwitcher()
  if self.Btn_Fold then
    return true
  end
  return not self.Key_Fold and not self.Controller_Fold
end

function M:RefreshFoldHint()
  if not self:IsFoldIconSwitcher() then
    local Desc = RiftHudUtils.BuildFoldHintText(self.bFolded)
    if self.Key_Fold and self.Key_Fold.CreateCommonKey then
      self.Key_Fold:CreateCommonKey({
        KeyInfoList = {
          {
            Type = "Text",
            Text = RiftHudUtils.GetFoldKeyText()
          }
        },
        Desc = Desc
      })
    end
    if self.Controller_Fold and self.Controller_Fold.CreateCommonKey then
      self.Controller_Fold:CreateCommonKey({
        KeyInfoList = {
          {
            Type = "Img",
            ImgShortPath = RiftHudUtils.FoldGamepadImg
          }
        },
        Desc = Desc
      })
    end
    return
  end
  if self.WS_Fold then
    self.WS_Fold:SetActiveWidgetIndex(self.bFolded and RiftHudUtils.FoldIconPage.Folded or RiftHudUtils.FoldIconPage.Expanded)
  end
end

function M:InitInputTypeListen()
  self:AddInputMethodChangedListen()
  self:OnUpdateUIStyleByInputTypeChange(UIUtils.UtilsGetCurrentInputType())
end

function M:OnUpdateUIStyleByInputTypeChange(CurInputType)
  local Index = CurInputType == ECommonInputType.Gamepad and RiftHudUtils.InputPage.Gamepad or RiftHudUtils.InputPage.Keyboard
  if self.WS_Tp then
    self.WS_Tp:SetActiveWidgetIndex(Index)
  end
  if self.WS_Fold and not self:IsFoldIconSwitcher() then
    self.WS_Fold:SetActiveWidgetIndex(Index)
  end
end

function M:OnRepRiftChallenges(List)
  self:RefreshList()
end

function M:RefreshList()
  if not self.FloorConf then
    return
  end
  local List = RiftHudUtils.BuildTrialList(self.FloorConf, RiftHudUtils.GetGameState(self))
  self.TrialList = List
  if self:NeedRebuild(List) then
    self:RebuildList(List)
  else
    self:UpdateItemContents(List)
  end
  self:RefreshHeader()
  self:RefreshTicker()
end

function M:NeedRebuild(List)
  if not self.List_Trial then
    return false
  end
  if #List ~= #self.ItemOrder then
    return true
  end
  for i, Item in ipairs(List) do
    if self.ItemOrder[i] ~= Item.ChallengeId then
      return true
    end
  end
  return false
end

function M:RebuildList(List)
  self.ItemData = {}
  self.ItemOrder = {}
  if not self.List_Trial then
    DebugPrint("Error RiftMaterialPanel:RebuildList 蓝图缺少 List_Trial")
    return
  end
  self.List_Trial:ClearListItems()
  for _, Item in ipairs(List) do
    local Data = RiftHudUtils.BuildTrialItemData(Item)
    if Data then
      local Content = NewObject(UIUtils.GetCommonItemContentClass())
      for Key, Value in pairs(Data) do
        Content[Key] = Value
      end
      Content.bFolded = self.bFolded
      self.ItemData[Item.ChallengeId] = Content
      self.ItemOrder[#self.ItemOrder + 1] = Item.ChallengeId
      self.List_Trial:AddItem(Content)
    end
  end
end

function M:UpdateItemContents(List)
  for _, Item in ipairs(List) do
    local Content = self.ItemData[Item.ChallengeId]
    local Data = RiftHudUtils.BuildTrialItemData(Item)
    if Content and Data then
      for Key, Value in pairs(Data) do
        Content[Key] = Value
      end
      Content.bFolded = self.bFolded
      self:PushItemData(Content)
    end
  end
end

function M:PushItemData(Content)
  if not Content or not self.List_Trial then
    return
  end
  local Displayed = self.List_Trial:GetDisplayedEntryWidgets()
  local Num = Displayed and Displayed:Length() or 0
  for i = 1, Num do
    local Entry = Displayed[i]
    if Entry and Entry.SetData then
      local EntryContent = Entry.Content or UE4.UUserObjectListEntryLibrary.GetListItemObject(Entry)
      if EntryContent and EntryContent.ChallengeId == Content.ChallengeId then
        Entry:SetData(Content)
      end
    end
  end
end

function M:RefreshHeader()
  if not self.Text_Trial then
    return
  end
  self.Text_Trial:SetText(RiftHudUtils.BuildHeaderText())
end

function M:RefreshTicker()
  local bNeedTick = RiftHudUtils.HasPendingSpeedTrial(self.TrialList) and RiftHudUtils.GetRemainTime(RiftHudUtils.MainTimerKey) ~= nil
  if bNeedTick then
    if not self.bTickerRunning then
      self.bTickerRunning = true
      self:AddTimer(RiftHudUtils.TrialTickInterval, self.OnTrialTick, true, 0, RiftHudUtils.TrialTickKey)
    end
  else
    self:StopTicker()
  end
end

function M:StopTicker()
  if not self.bTickerRunning then
    return
  end
  self.bTickerRunning = false
  self:RemoveTimer(RiftHudUtils.TrialTickKey)
end

function M:OnTrialTick()
  local bAnyPending = false
  for _, Item in ipairs(self.TrialList or {}) do
    if Item.ChallengeType == ChallengeType.Speed and Item.State == ChallengeState.Pending then
      bAnyPending = true
      local Content = self.ItemData[Item.ChallengeId]
      if Content then
        Content.Text_Progress = RiftHudUtils.BuildProgressText(Item)
        self:PushItemData(Content)
      end
    end
  end
  if not bAnyPending or RiftHudUtils.GetRemainTime(RiftHudUtils.MainTimerKey) == nil then
    self:StopTicker()
  end
end

function M:OnFoldKey()
  if self.bFoldSwitching then
    DebugPrint("RiftMaterialPanel:OnFoldKey 切换中，忽略本次操作")
    return
  end
  self.bFoldSwitching = true
  self.bFolded = not self.bFolded
  self:ApplyFoldState()
  AudioManager(self):PlayUISound(self, self.bFolded and ChallengeShrinkSoundEvent or ChallengeExpandSoundEvent, nil, nil)
  self:AddTimer(M.FoldSwitchSeconds, function()
    if IsValid(self) then
      self.bFoldSwitching = false
    end
  end, false, 0, FoldSwitchLockTimerKey)
  DebugPrint("RiftMaterialPanel:OnFoldKey 折叠态", self.bFolded)
end

function M:ApplyFoldState()
  for _, Content in pairs(self.ItemData) do
    Content.bFolded = self.bFolded
    self:PushItemData(Content)
  end
  self:RefreshFoldHint()
  self:AddTimer(M.FoldSwitchSeconds, function()
    if IsValid(self) and self.List_Trial and self.List_Trial.RequestRefresh then
      self.List_Trial:RequestRefresh()
    end
  end, false, 0, ListRefreshTimerKey)
end

AssembleComponents(M)
return M
