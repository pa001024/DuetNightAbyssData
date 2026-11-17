require("UnLua")
local ActivityCommon = require("BluePrints.UI.WBP.Activity.ActivityCommon")
local ActivityReddotHelper = require("BluePrints.UI.WBP.Activity.ActivityReddotHelper")
local ActivityUtils = require("Blueprints.UI.WBP.Activity.ActivityUtils")
local TaskUtils = require("BluePrints.UI.TaskPanel.TaskUtils")
local CommonVideoBgBPPath = "/Game/UI/WBP/Activity/Widget/WBP_Activity_CommonVideoBG.WBP_Activity_CommonVideoBG_C"
local RefreshActivityEntryVideoTimerName = "RefreshActivityEntryVideoTimer"
local M = {}

function M:PlayInAnim()
  AudioManager(self):PlayUISound(self, "event:/ui/armory/open", "Activity", nil)
  self:BindToAnimationFinished(self.In, {
    self,
    function()
      self.IsNotFirstOpenSystem = true
    end
  })
  self:PlayAnimationForward(self.In)
end

function M:PlayOutAnim()
  AudioManager(self):SetEventSoundParam(self, "Activity", {ToEnd = 1})
  local ActiveBg = self.CurrentActiveBg
  if IsValid(ActiveBg) and type(ActiveBg.PrepareForActivityEntryOut) == "function" then
    self:RemoveTimer(RefreshActivityEntryVideoTimerName)
    ActiveBg:PrepareForActivityEntryOut()
    if self.WidgetBGAnchor then
      self.WidgetBGAnchor:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    self:BindToAnimationFinished(self.Out, {
      self,
      self.FinishOutAnimAndClose
    })
    self:PlayAnimationForward(self.Out)
    return
  end
  self.CurrentActiveBg = nil
  self.WidgetBGAnchor:ClearChildren()
  self:BindToAnimationFinished(self.Out, {
    self,
    self.Close
  })
  self:PlayAnimationForward(self.Out)
end

function M:FinishOutAnimAndClose()
  if self.Out then
    self:UnbindFromAnimationFinished(self.Out, {
      self,
      self.FinishOutAnimAndClose
    })
  end
  self.CurrentActiveBg = nil
  self.CurrentVideoBgWidget = nil
  if self.WidgetBGAnchor then
    self.WidgetBGAnchor:ClearChildren()
  end
  self:Close()
end

function M:CheckIsCanCloseSelf()
  if self:IsAnimationPlaying(self.In) then
    return false
  end
  return true
end

function M:CheckIsInCloseSelfState()
  if self:IsAnimationPlaying(self.Out) then
    return true
  end
  return false
end

function M:CreateEmptyContent()
  local Obj = NewObject(UIUtils.GetCommonItemContentClass())
  Obj.IsEmpty = true
  return Obj
end

function M:InitTabView(TopTabInfo, SubTabInfo, BtnClickFunction, VirtualClickCallback, SelectTabIndex)
  self.Activity_Tab:Init(TopTabInfo)
  self.List_Tab:ClearListItems()
  local LimitStartIndex, NormalStartIndex = 1, 1
  local LimitCount, UnLimitCount = 0, 0
  for _, TabInfo in ipairs(SubTabInfo.Tabs) do
    local ItemObject = NewObject(UIUtils.GetCommonItemContentClass())
    ItemObject.TabId = TabInfo.TabId
    ItemObject.EventId = TabInfo.EventId
    ItemObject.Name = TabInfo.Text
    ItemObject.IconPath = TabInfo.IconPath
    ItemObject.BgPath = TabInfo.EventBgPath
    ItemObject.TabIconPath = TabInfo.EventTabIconPath
    ItemObject.ClickCallback = BtnClickFunction
    ItemObject.VirtualClickCallback = VirtualClickCallback
    ItemObject.ParentWidget = self
    ItemObject.bLimit = TabInfo.bLimit
    if TabInfo.bLimit then
      ItemObject.Index = LimitStartIndex
      LimitStartIndex = LimitStartIndex + 1
      LimitCount = LimitCount + 1
    else
      ItemObject.Index = NormalStartIndex
      NormalStartIndex = NormalStartIndex + 1
      UnLimitCount = UnLimitCount + 1
    end
    ItemObject.IsSelected = ItemObject.Index == SelectTabIndex
    self.List_Tab:AddItem(ItemObject)
    if ItemObject.IsSelected then
      self:AddTimer(0.1, function()
        self.List_Tab:BP_ScrollItemIntoView(ItemObject)
        self.LastIndex = self.List_Tab:GetNumItems()
        local DisplayedWidgets = self.List_Tab:GetDisplayedEntryWidgets():ToTable()
        self.DisplayedWidgetsCount = #DisplayedWidgets
      end)
    end
  end
  local IsEmpty = 0 == self.List_Tab:GetNumItems()
  if IsEmpty then
    self.List_Tab:AddItem(self:CreateEmptyContent())
  end
  if self:IsExistTimer(self.NextFrameListEmpty) then
    self:RemoveTimer(self.NextFrameListEmpty)
  end
  self.NextFrameListEmpty = self:AddTimer(0.01, function()
    if self.ListTabMaxCount == nil then
      self.ListTabMaxCount = UIUtils.GetListViewContentMaxCount(self.List_Tab)
    end
    local RestCount = 0
    if self.EventTypeTab.bLimitTime or nil == self.EventTypeTab.bLimitTime then
      RestCount = self.ListTabMaxCount - LimitCount
    else
      RestCount = self.ListTabMaxCount - UnLimitCount
    end
    DebugPrint("jly@ RestCount: " .. RestCount)
    for i = 1, RestCount do
      self.List_Tab:AddItem(self:CreateEmptyContent())
      DebugPrint("jly@ Add: " .. i)
    end
  end)
  if nil ~= SelectTabIndex then
    self.List_Tab:SetSelectedIndex(SelectTabIndex - 1)
  end
  if #SubTabInfo.Tabs > 0 then
    self.List_Tab:SetRenderOpacity(1.0)
    self.List_Tab:SetVisibility(UIConst.VisibilityOp.Visible)
  else
    self.List_Tab:SetRenderOpacity(0.0)
    self.List_Tab:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
  end
  self.List_Tab.OnListViewScrolled:Add(self, self.OnList_TabScrolled)
  self:AddTimer(0.2, function()
    if not self then
      return
    end
    self:OnList_TabScrolled()
  end)
  if nil == self.InitEventTypeTabReddot then
    self.InitEventTypeTabReddot = true
    self.EventTypeTab:UpdateEventTypeTabReddot(true)
  else
    self.EventTypeTab:UpdateEventTypeTabReddot()
  end
  for _, Content in pairs(self.List_Tab:GetListItems()) do
    if Content.bLimit ~= nil then
      local CanShowInList = Content.bLimit and self.EventTypeTab:IsLimitTime() or not Content.bLimit and not self.EventTypeTab:IsLimitTime()
      if not CanShowInList then
        self.List_Tab:RemoveItem(Content)
      end
    end
  end
  self.List_Tab:RequestFillEmptyContent()
  UIUtils.BindListViewReddotAndNewClickEvent(self.List_Tab, self.List_RedDotTop, self.List_RedDotBottom, nil, nil, function(...)
    local Content = (...)
    if not Content then
      return false
    end
    if Content.ShowRedDot then
      return true
    end
    if Content.TabId == nil then
      return false
    end
    local NodeName = ActivityReddotHelper.GetEventTabNodeName(Content.TabId)
    local ReddotNode = ReddotManager.GetTreeNode(NodeName)
    if nil == ReddotNode or nil == ReddotNode.Count then
      return false
    else
      return ReddotNode.Count > 0 and ReddotNode.ReddotType == EReddotType.Normal
    end
  end)
end

function M:OnList_TabScrolled()
  self:AddTimer(0.033, function()
    if not self then
      return
    end
    UIUtils.UpdateListArrowAndReddot(self.List_Tab, self.List_RedDotTop, self.List_RedDotBottom, self.List_ArrowTop, self.List_ArrowBottom, function(...)
      local Content = (...)
      if not Content then
        return false
      end
      if Content.ShowRedDot then
        return true
      end
      if Content.TabId == nil then
        return false
      end
      local NodeName = ActivityReddotHelper.GetEventTabNodeName(Content.TabId)
      local ReddotNode = ReddotManager.GetTreeNode(NodeName)
      if nil == ReddotNode or nil == ReddotNode.Count then
        return false
      else
        return ReddotNode.Count > 0 and ReddotNode.ReddotType == EReddotType.Normal
      end
    end)
  end)
end

function M:JumpToTargetTab(SelectTabIndex)
  if nil == SelectTabIndex then
    return
  end
  local AllItemCount = self.List_Tab:GetNumItems()
  for i = 0, AllItemCount - 1 do
    local ItemObj = self.List_Tab:GetItemAt(i)
    if ItemObj then
      if ItemObj.UI then
        ItemObj.UI:SetIsSelected(i == SelectTabIndex - 1)
      else
        ItemObj.IsSelected = i == SelectTabIndex - 1
      end
    end
  end
end

function M:JumpToTargetTabByEventTabId(EventTabId)
  if nil == EventTabId then
    return
  end
  local AllItemCount = self.List_Tab:GetNumItems()
  local TargetIndex0, TargetContent
  for i = 0, AllItemCount - 1 do
    local ItemObj = self.List_Tab:GetItemAt(i)
    if ItemObj then
      local Sel = ItemObj.TabId == EventTabId
      ItemObj.IsSelected = Sel
      if ItemObj.UI then
        ItemObj.UI:SetIsSelected(Sel)
      end
      if Sel and nil ~= ItemObj.TabId then
        TargetIndex0 = i
        TargetContent = ItemObj
      end
    end
  end
  if nil ~= TargetContent then
    self.List_Tab:BP_ScrollItemIntoView(TargetContent)
    self.List_Tab:SetSelectedIndex(TargetIndex0)
    self:AddTimer(0.05, function()
      if not self or not self.List_Tab then
        return
      end
      local Cnt = self.List_Tab:GetNumItems()
      for j = 0, Cnt - 1 do
        local Obj = self.List_Tab:GetItemAt(j)
        if Obj and Obj.UI then
          Obj.UI:SetIsSelected(Obj.TabId == EventTabId)
        end
      end
    end)
  end
end

function M:ShowContentView(IsEmpty, IsInMobileMode)
  if IsInMobileMode then
    if IsEmpty then
      self.Text_Activity_Empry:SetText(GText("Text_Activity_Empty"))
      self.Group_Empty:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
      self.Group_Normal:SetVisibility(UIConst.VisibilityOp.Collapsed)
      self.Panel_Component:SetVisibility(UIConst.VisibilityOp.Collapsed)
    else
      self.Group_Empty:SetVisibility(UIConst.VisibilityOp.Collapsed)
      self.Group_Normal:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
      self.Panel_Component:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    end
  elseif IsEmpty then
    self.Text_Activity_Empry:SetText(GText("Text_Activity_Empty"))
    self.Group_Empty:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    self.Group_Normal:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self:UpdateActivityKeyTips()
  else
    self.Group_Empty:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.Group_Normal:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
end

function M:RefreshViewAfterPageDataSet(ActivityConfigData, PageConfigData)
  if not ActivityConfigData then
    return
  end
  self.CurrentActivityConfigData = ActivityConfigData
  self.CurrentPageConfigData = PageConfigData
  self.CurrentVideoBgWidget = nil
  local EventBgBPPath
  if CommonUtils.GetDeviceTypeByPlatformName(self) == CommonConst.CLIENT_DEVICE_TYPE.MOBILE then
    EventBgBPPath = ActivityConfigData.EventBgBPPathMobile or ActivityConfigData.EventBgBPPathPC
  else
    EventBgBPPath = ActivityConfigData.EventBgBPPathPC
  end
  if nil ~= EventBgBPPath then
    self.Image_MainBG:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.CurrentActiveBg = nil
    self.WidgetBGAnchor:ClearChildren()
    local NewBgWidget = UIManager(self):CreateWidget(EventBgBPPath)
    if NewBgWidget.InitUI then
      NewBgWidget:InitUI(ActivityConfigData, PageConfigData, self.CurTabId, self)
    end
    if nil ~= NewBgWidget then
      local NeedHideNodeList = PageConfigData.HideBPNode
      if NeedHideNodeList then
        for _, value in ipairs(NeedHideNodeList) do
          if NewBgWidget[value] then
            NewBgWidget[value]:SetVisibility(UIConst.VisibilityOp.Collapsed)
          end
        end
      end
      self.CurrentActiveBg = NewBgWidget
      local OverSlot = self.WidgetBGAnchor:AddChildToOverlay(NewBgWidget)
      OverSlot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
      OverSlot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
      local IsLock = ActivityUtils.CheckIsActivityLock(PageConfigData)
      if TaskUtils:IsQuestChainAdvanceUnlock(ActivityConfigData.QuestChainIdToUnlock) then
        IsLock = false
      end
      if IsLock and nil ~= NewBgWidget.Lock_In then
        NewBgWidget:PlayAnimationForward(NewBgWidget.Lock_In)
      elseif nil ~= NewBgWidget.In then
        NewBgWidget:PlayAnimationForward(NewBgWidget.In)
      end
      if nil ~= NewBgWidget.Spine_Char and NewBgWidget.Spine_Char and IsValid(NewBgWidget.Spine_Char) then
        local bIsActivityInActiveTime = ActivityUtils.CheckEventIsInActiveTime(ActivityConfigData.EventId, ActivityConfigData)
        if bIsActivityInActiveTime then
          NewBgWidget.Spine_Char:SetAnimation(0, "In", false)
          NewBgWidget.Spine_Char:AddAnimation(0, "Loop", true, 0)
        end
      end
      if nil ~= NewBgWidget.PlaySplineAnimation then
        NewBgWidget:PlaySplineAnimation()
      end
      if nil ~= ActivityConfigData.VideoPath and ActivityConfigData.VideoPath ~= "" then
        local VideoBgWidget = UIManager(self):CreateWidget(CommonVideoBgBPPath)
        if nil ~= VideoBgWidget and self:AttachVideoBgToNewBgWidget(NewBgWidget, VideoBgWidget) then
          VideoBgWidget:SetVisibility(UIConst.VisibilityOp.Collapsed)
          self.CurrentVideoBgWidget = VideoBgWidget
          if VideoBgWidget.BeforePlayBGVideo then
            VideoBgWidget:BeforePlayBGVideo()
          end
          if VideoBgWidget.PlayBGVideo then
            self:AddTimer(0.01, function()
              if IsValid(VideoBgWidget) then
                VideoBgWidget:PlayBGVideo(ActivityConfigData, PageConfigData)
              end
            end)
          end
        end
      end
    end
    self.WidgetBGAnchor:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  elseif PageConfigData and PageConfigData.EventBg then
    self.WidgetBGAnchor:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.Image_MainBG:SetBrushResourceObject(LoadObject(PageConfigData.EventBg))
    self.Image_MainBG:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  else
    self.WidgetBGAnchor:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.Image_MainBG:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if ActivityConfigData.EventBgSound then
    local FinalEventBgSound = "event:" .. ActivityConfigData.EventBgSound
    AudioManager(self):PlayUISound(self, FinalEventBgSound, ActivityCommon.MainUIName, nil)
  end
end

function M:RefreshCurrentBGVideo()
  if self.bSkipBackgroundRefreshOnSeasonReturn and UIManager(self):GetCurrentState() == self then
    self.bSkipBackgroundRefreshOnSeasonReturn = nil
    if self:IsExistTimer(RefreshActivityEntryVideoTimerName) then
      self:RemoveTimer(RefreshActivityEntryVideoTimerName)
      local VideoBgWidget = self.CurrentVideoBgWidget
      if IsValid(VideoBgWidget) then
        VideoBgWidget:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
      end
    end
    return
  end
  local VideoBgWidget = self.CurrentVideoBgWidget
  if not IsValid(VideoBgWidget) then
    return
  end
  self:PlayCurrentActiveBgInAnimation()
  local CurrentActiveBg = self.CurrentActiveBg
  if IsValid(CurrentActiveBg) and nil ~= CurrentActiveBg.In and CurrentActiveBg:IsAnimationPlaying(CurrentActiveBg.In) then
    return
  end
  VideoBgWidget:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self:RemoveTimer(RefreshActivityEntryVideoTimerName)
  self:AddTimer(0.01, function()
    if not IsValid(VideoBgWidget) or VideoBgWidget ~= self.CurrentVideoBgWidget then
      return
    end
    self:ReplayCurrentBGVideo()
  end, false, 0, RefreshActivityEntryVideoTimerName)
end

function M:PlayCurrentActiveBgInAnimation()
  local CurrentActiveBg = self.CurrentActiveBg
  if not IsValid(CurrentActiveBg) or CurrentActiveBg.In == nil then
    return
  end
  if CurrentActiveBg:IsAnimationPlaying(CurrentActiveBg.In) then
    return
  end
  CurrentActiveBg:StopAnimation(CurrentActiveBg.In)
  CurrentActiveBg:PlayAnimation(CurrentActiveBg.In, 0, 1, UE4.EUMGSequencePlayMode.Forward, 1.0)
end

function M:ReplayCurrentBGVideo()
  local VideoBgWidget = self.CurrentVideoBgWidget
  if not IsValid(VideoBgWidget) then
    return
  end
  VideoBgWidget:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  if VideoBgWidget.ReplayBGVideo then
    VideoBgWidget:ReplayBGVideo()
    return
  end
  if VideoBgWidget.PlayBGVideo then
    VideoBgWidget:PlayBGVideo(self.CurrentActivityConfigData, self.CurrentPageConfigData, true)
  end
end

function M:AttachVideoBgToNewBgWidget(NewBgWidget, VideoBgWidget)
  local BgOverlay = NewBgWidget and NewBgWidget.Bg
  if not (BgOverlay and IsValid(BgOverlay)) or not BgOverlay.AddChildToOverlay then
    DebugPrint("ActivityEntryBaseView: NewBgWidget.Bg is not a valid Overlay")
    return false
  end
  local VideoSlot
  if BgOverlay.InsertChildAt then
    VideoSlot = BgOverlay:InsertChildAt(0, VideoBgWidget)
  else
    VideoSlot = BgOverlay:AddChildToOverlay(VideoBgWidget)
  end
  VideoSlot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
  VideoSlot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
  return true
end

function M:CreateActivityPage(EventConfigData)
  local PageMain
  if CommonUtils.GetDeviceTypeByPlatformName(self) == CommonConst.CLIENT_DEVICE_TYPE.PC then
    PageMain = UIManager(self):CreateWidget(EventConfigData.PCBluePrint)
  else
    PageMain = UIManager(self):CreateWidget(EventConfigData.MobileBluePrint or EventConfigData.PCBluePrint)
  end
  if nil == PageMain then
    return
  end
  self.Group_Anchor:AddChildToOverlay(PageMain)
  local ContentOverlaySlot = UE4.UWidgetLayoutLibrary.SlotAsOverlaySlot(PageMain)
  ContentOverlaySlot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
  ContentOverlaySlot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
  return PageMain
end

function M:AddActivityPageToNewNode(PageMain)
  if nil ~= PageMain then
    self.Group_Anchor:AddChildToOverlay(PageMain)
    local ContentOverlaySlot = UE4.UWidgetLayoutLibrary.SlotAsOverlaySlot(PageMain)
    ContentOverlaySlot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
    ContentOverlaySlot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
  end
end

return M
