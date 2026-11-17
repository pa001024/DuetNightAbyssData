require("UnLua")
require("BluePrints.UI.WBP.DNASeasonQuest.Controller.DNASeasonQuestController")
local DNASeasonQuestCommon = require("BluePrints.UI.WBP.DNASeasonQuest.Common.DNASeasonQuestCommon")
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C",
  "BluePrints.Common.TimerMgr"
})

function M:Initialize(Initializer)
  self.Content = nil
  self.BG_Forbbiden = nil
  self.UsedList = nil
  self.bHoverPlaying = false
  self.bWaitQuestEntryIn = false
end

function M:Construct()
  self.bIsFocusable = false
  self:BindButtonAreaClick(self.Btn_Reward, self.OnClickReward)
  self:BindButtonAreaClick(self.Btn_Goto, self.OnClickGoto)
  self:InitGamepadKeyHint()
end

function M:Destruct()
  self:RemoveTimer("QuestItemEntryIn")
  self:UnbindQuestEntryInFinished(self)
  self:UnbindQuestEntryInFinished(self.Normal)
  self:UnbindQuestEntryInFinished(self.Recommend)
  self.bWaitQuestEntryIn = false
  self:StopHover(true)
  self:UnbindButtonAreaClick(self.Btn_Reward, self.OnClickReward)
  self:UnbindButtonAreaClick(self.Btn_Goto, self.OnClickGoto)
  self:EMShowReddot(false, EReddotType.Normal)
  self.Content = nil
end

function M:BindButtonAreaClick(Btn, Handler)
  if IsValid(Btn) and IsValid(Btn.Button_Area) then
    Btn.Button_Area.OnClicked:Add(self, Handler)
  end
end

function M:UnbindButtonAreaClick(Btn, Handler)
  if IsValid(Btn) and IsValid(Btn.Button_Area) then
    Btn.Button_Area.OnClicked:Remove(self, Handler)
  end
end

function M:OnListItemObjectSet(Content)
  self:StopHover(true)
  self:RemoveTimer("QuestItemEntryIn")
  self.Content = Content
  self.bHoverPlaying = false
  if self:IsQuestTypeShell() then
    self:ApplyShellQuest(Content)
    return
  end
  self:ApplyQuestBody(Content)
end

function M:IsQuestTypeShell()
  return IsValid(self.Normal) and IsValid(self.Recommend)
end

function M:GetActiveQuestView()
  if not self:IsQuestTypeShell() then
    return self
  end
  local Content = self.Content
  local bRecommend = false
  if Content and Content.IsEmpty ~= true and Content.Config and true == Content.Config.IsRecommendQuest then
    bRecommend = true
  end
  if bRecommend and IsValid(self.Recommend) then
    return self.Recommend
  end
  if IsValid(self.Normal) then
    return self.Normal
  end
  return self
end

function M:ApplyShellQuest(Content)
  if not Content then
    self.bIsFocusable = false
    self.UsedList = nil
    self:SetRenderOpacity(1)
    return
  end
  Content.SelfWidget = self
  self.bIsFocusable = Content.IsEmpty ~= true
  self:ApplyQuestItemNavigation(Content)
  local View = self:GetActiveQuestView()
  local TypeIndex = 0
  if View == self.Recommend then
    TypeIndex = 1
  end
  if IsValid(self.WS_Type) then
    self.WS_Type:SetActiveWidgetIndex(TypeIndex)
  end
  if IsValid(View) and View ~= self and View.ApplyQuestBody then
    View:ApplyQuestBody(Content)
    self.UsedList = View.UsedList
  end
  self:ScheduleQuestEntryIn(Content)
end

function M:ApplyQuestBody(Content)
  self.Content = Content
  self.bIsFocusable = false
  self.bHoverPlaying = false
  if not Content then
    self.UsedList = nil
    return
  end
  if Content.IsEmpty then
    self.UsedList = nil
    if IsValid(self.WS_Type) then
      self.WS_Type:SetActiveWidgetIndex(1)
    end
    self:EMShowReddot(false, EReddotType.Normal)
    self:RefreshGamepadKeyHint()
    return
  end
  if IsValid(self.WS_Type) then
    self.WS_Type:SetActiveWidgetIndex(0)
  end
  self:Refresh()
end

function M:ScheduleQuestEntryIn(Content)
  self:RemoveTimer("QuestItemEntryIn")
  if not Content or Content.bPlayEntryIn ~= true then
    self:SetRenderOpacity(1)
    if self.bWaitQuestEntryIn then
      self:FinishQuestEntryIn(self.Normal)
      self:FinishQuestEntryIn(self.Recommend)
    end
    self:ClearQuestEntryInBlock()
    return
  end
  Content.bPlayEntryIn = false
  self.bWaitQuestEntryIn = true
  self:RefreshGamepadKeyHint()
  local OwnerWidget = Content.OwnerWidget
  local Token = OwnerWidget and OwnerWidget.QuestEntryInToken
  local Index = Content.EntryInIndex or 0
  self:PrepareEntryIn()
  local Interval = DNASeasonQuestCommon.QuestEntryInInterval or 0.015
  self:AddTimer(Index * Interval, function()
    if not IsValid(self) then
      return
    end
    if not IsValid(OwnerWidget) or OwnerWidget.QuestEntryInToken ~= Token then
      self:SetRenderOpacity(1)
      if self.bWaitQuestEntryIn then
        self:FinishQuestEntryIn(self.Normal)
        self:FinishQuestEntryIn(self.Recommend)
      end
      self:ClearQuestEntryInBlock()
      return
    end
    self:PlayEntryIn()
  end, false, 0, "QuestItemEntryIn", true)
end

function M:PrepareEntryIn()
  self:SetRenderOpacity(0)
  self:UnbindQuestEntryInFinished(self.Normal)
  if IsValid(self.Normal) and IsValid(self.Normal.In) and self.Normal:IsAnimationPlaying(self.Normal.In) then
    self.Normal:StopAnimation(self.Normal.In)
  end
  self:UnbindQuestEntryInFinished(self.Recommend)
  if IsValid(self.Recommend) and IsValid(self.Recommend.In) and self.Recommend:IsAnimationPlaying(self.Recommend.In) then
    self.Recommend:StopAnimation(self.Recommend.In)
  end
end

function M:PlayEntryIn()
  self:SetRenderOpacity(1)
  local View = self:GetActiveQuestView()
  if not IsValid(View) or View == self or not IsValid(View.In) then
    self:ClearQuestEntryInBlock()
    return
  end
  self:UnbindQuestEntryInFinished(View)
  View:BindToAnimationFinished(View.In, {
    View,
    View.OnQuestEntryInFinished
  })
  View:PlayAnimation(View.In)
end

function M:OnQuestEntryInFinished()
  if not IsValid(self) then
    return
  end
  self:UnbindQuestEntryInFinished(self)
  local Shell = self.Content and self.Content.SelfWidget
  if IsValid(Shell) and Shell ~= self and Shell.ClearQuestEntryInBlock then
    Shell:ClearQuestEntryInBlock()
    return
  end
  self:ClearQuestEntryInBlock()
end

function M:UnbindQuestEntryInFinished(View)
  if not (IsValid(View) and IsValid(View.In)) or not View.UnbindFromAnimationFinished then
    return
  end
  View:UnbindFromAnimationFinished(View.In, {
    View,
    View.OnQuestEntryInFinished
  })
end

function M:FinishQuestEntryIn(View)
  if not IsValid(View) or View == self then
    return
  end
  self:UnbindQuestEntryInFinished(View)
  if not IsValid(View.In) then
    return
  end
  local EndTime = View.In.GetEndTime and View.In:GetEndTime()
  if View.SetAnimationCurrentTime and EndTime and EndTime > 0 then
    View:PlayAnimation(View.In)
    View:SetAnimationCurrentTime(View.In, math.max(EndTime - 0.01, 0))
  end
end

function M:IsQuestEntryInBlockingReward()
  if self.bWaitQuestEntryIn then
    return true
  end
  local Shell = self.Content and self.Content.SelfWidget
  if IsValid(Shell) and Shell ~= self and Shell.bWaitQuestEntryIn then
    return true
  end
  return false
end

function M:ClearQuestEntryInBlock()
  self.bWaitQuestEntryIn = false
  self:UnbindQuestEntryInFinished(self.Normal)
  self:UnbindQuestEntryInFinished(self.Recommend)
  self:RefreshGamepadKeyHint()
end

function M:ApplyQuestItemNavigation(Content)
  if not self.SetNavigationRuleBase then
    return
  end
  self:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Stop)
  self:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Stop)
  if not Content or Content.IsEmpty then
    if self.SetNavigationRuleCustom then
      self:SetNavigationRuleCustom(EUINavigation.Up, {
        self,
        self.OnQuestItemNavigateToFirst
      })
      self:SetNavigationRuleCustom(EUINavigation.Down, {
        self,
        self.OnQuestItemNavigateToFirst
      })
    else
      self:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Stop)
      self:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Stop)
    end
    return
  end
  local bFirst = false
  local bLast = false
  local OwnerWidget = Content.OwnerWidget
  if IsValid(OwnerWidget) and OwnerWidget.GetQuestItemEdgeFlags then
    bFirst, bLast = OwnerWidget:GetQuestItemEdgeFlags(Content)
  end
  self:ApplyQuestItemVerticalNav(EUINavigation.Up, bFirst)
  self:ApplyQuestItemVerticalNav(EUINavigation.Down, bLast)
end

function M:ApplyQuestItemVerticalNav(Navigation, bStop)
  if bStop then
    if self.SetNavigationRuleCustom then
      self:SetNavigationRuleCustom(Navigation, {
        self,
        self.OnQuestItemNavigateStop
      })
      return
    end
    self:SetNavigationRuleBase(Navigation, EUINavigationRule.Stop)
    return
  end
  self:SetNavigationRuleBase(Navigation, EUINavigationRule.Escape)
end

function M:OnQuestItemNavigateStop()
  return self
end

function M:OnQuestItemNavigateToFirst()
  if not IsValid(self) then
    return nil
  end
  local OwnerWidget = self.Content and self.Content.OwnerWidget
  if IsValid(OwnerWidget) and OwnerWidget.GetFirstQuestEntry then
    local Entry = OwnerWidget:GetFirstQuestEntry()
    if IsValid(Entry) then
      return Entry
    end
  end
  return self
end

function M:RefreshQuestContent()
  if not self.Content or self.Content.IsEmpty then
    return
  end
  if self:IsQuestTypeShell() then
    local View = self:GetActiveQuestView()
    if IsValid(View) and View ~= self and View.RefreshQuestProgressView then
      View.Content = self.Content
      View:RefreshQuestProgressView()
    end
    return
  end
  self:RefreshQuestProgressView()
end

function M:RefreshQuestProgressView()
  if not self.Content or self.Content.IsEmpty then
    return
  end
  local Config = self.Content.Config
  local Runtime = self.Content.Runtime
  local Target = Runtime and Runtime.Target or Config and Config.Target or 0
  local Progress = Runtime and Runtime.Progress or 0
  if IsValid(self.Text_Progress) then
    self.Text_Progress:SetText(tostring(Progress) .. "/" .. tostring(Target))
  end
  if IsValid(self.Text_Ing) then
    self.Text_Ing:SetText(GText("UI_GameEvent_ToBeFinished"))
  end
  if IsValid(self.Btn_Reward) and self.Btn_Reward.SetText then
    self.Btn_Reward:SetText(GText("UI_GameEvent_ClaimReward"))
  end
  if IsValid(self.Btn_Goto) then
    if IsValid(self.Btn_Goto.Text_Button) then
      self.Btn_Goto.Text_Button:SetText(GText("UI_GameEvent_Goto"))
    elseif self.Btn_Goto.SetText then
      self.Btn_Goto:SetText(GText("UI_GameEvent_Goto"))
    end
  end
  if IsValid(self.WS_State) then
    self.WS_State:SetActiveWidgetIndex(self:GetStateIndex())
  end
  local bRewardsGot = Runtime and Runtime.RewardsGot == true
  if IsValid(self.Btn_Reward) and self.Btn_Reward.ForbidBtn then
    self.Btn_Reward:ForbidBtn(bRewardsGot or not self.Content.CanGetReward)
  end
  self:RefreshGamepadKeyHint()
  if bRewardsGot then
    DNASeasonQuestCommon.ApplyRewardGotMark(self.UsedList)
  end
end

function M:Refresh()
  if not self.Content or self.Content.IsEmpty then
    return
  end
  local Config = self.Content.Config
  local Runtime = self.Content.Runtime
  local Target = Runtime and Runtime.Target or Config and Config.Target or 0
  local Progress = Runtime and Runtime.Progress or 0
  if IsValid(self.Text_Content) and Config and Config.StarterQuestDes then
    self.Text_Content:SetText(GText(Config.StarterQuestDes))
  end
  if IsValid(self.Text_Num) then
    self.Text_Num:SetText(tostring(Target))
  end
  if IsValid(self.Text_Progress) then
    self.Text_Progress:SetText(tostring(Progress) .. "/" .. tostring(Target))
  end
  if IsValid(self.Text_Ing) then
    self.Text_Ing:SetText(GText("UI_GameEvent_ToBeFinished"))
  end
  if IsValid(self.Btn_Reward) and self.Btn_Reward.SetText then
    self.Btn_Reward:SetText(GText("UI_GameEvent_ClaimReward"))
  end
  if IsValid(self.Btn_Goto) then
    if IsValid(self.Btn_Goto.Text_Button) then
      self.Btn_Goto.Text_Button:SetText(GText("UI_GameEvent_Goto"))
    elseif self.Btn_Goto.SetText then
      self.Btn_Goto:SetText(GText("UI_GameEvent_Goto"))
    end
  end
  if IsValid(self.Icon) then
    self.Icon:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if IsValid(self.BG_Forbbiden) then
    self.BG_Forbbiden:SetVisibility(self.Content.IsUnlocked and UIConst.VisibilityOp.Collapsed or UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  if IsValid(self.WS_State) then
    self.WS_State:SetActiveWidgetIndex(self:GetStateIndex())
  end
  self:RefreshRewardList()
  self:RefreshEntryAnimation()
  self:RefreshQuestReddot()
  self:RefreshGamepadKeyHint()
end

function M:StopHover(bForce)
  if self:IsQuestTypeShell() then
    if IsValid(self.Normal) and self.Normal.StopHover then
      self.Normal:StopHover(bForce)
    end
    if IsValid(self.Recommend) and self.Recommend.StopHover then
      self.Recommend:StopHover(bForce)
    end
    return
  end
  self:ClearFocusHoverWait()
  if not bForce and UIUtils.UtilsGetCurrentInputType() ~= ECommonInputType.Gamepad then
    return
  end
  if IsValid(self.Hover) and self.bHoverPlaying then
    if self:IsAnimationPlaying(self.Hover) then
      self:StopAnimation(self.Hover)
    end
    self:PlayAnimationReverse(self.Hover)
    self.bHoverPlaying = false
  end
end

function M:ClearFocusHoverWait()
  if IsValid(self.In) and self.UnbindFromAnimationFinished then
    self:UnbindFromAnimationFinished(self.In, {
      self,
      self.OnFocusHoverAfterIn
    })
  end
end

function M:PlayFocusHover()
  if self:IsQuestTypeShell() then
    local View = self:GetActiveQuestView()
    if IsValid(View) and View ~= self and View.PlayFocusHover then
      View:PlayFocusHover()
    end
    return
  end
  if UIUtils.UtilsGetCurrentInputType() ~= ECommonInputType.Gamepad then
    return
  end
  if not self.Content or self.Content.IsEmpty then
    return
  end
  if IsValid(self.In) and self:IsAnimationPlaying(self.In) then
    self:ClearFocusHoverWait()
    self:BindToAnimationFinished(self.In, {
      self,
      self.OnFocusHoverAfterIn
    })
    return
  end
  if IsValid(self.Hover) then
    self:PlayAnimation(self.Hover)
    self.bHoverPlaying = true
  end
end

function M:OnFocusHoverAfterIn()
  if not IsValid(self) then
    return
  end
  if IsValid(self.In) and self.UnbindFromAnimationFinished then
    self:UnbindFromAnimationFinished(self.In, {
      self,
      self.OnFocusHoverAfterIn
    })
  end
  self:PlayFocusHover()
end

function M:OnFocusReceived(MyGeometry, InFocusEvent)
  if UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad then
    if not self.Content or self.Content.IsEmpty then
      return UE4.UWidgetBlueprintLibrary.Unhandled()
    end
    self:PlayFocusHover()
  end
  self:RefreshGamepadKeyHint()
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnFocusLost(InFocusEvent)
  self:StopHover(true)
  self:RefreshGamepadKeyHint()
end

function M:RefreshQuestReddot()
  self:EMShowReddot(false, EReddotType.Normal)
end

function M:RefreshEntryAnimation()
  if not self.Content or self.Content.IsEmpty then
    return
  end
  self:StopHover(true)
  local Runtime = self.Content.Runtime
  local bRewardsGot = Runtime and Runtime.RewardsGot == true
  if bRewardsGot then
    if self.Forbidden then
      self:PlayAnimation(self.Forbidden)
    end
  elseif self.Normal then
    self:PlayAnimation(self.Normal)
  end
  if IsValid(self.Btn_Reward) and self.Btn_Reward.ForbidBtn then
    self.Btn_Reward:ForbidBtn(bRewardsGot or not self.Content.CanGetReward)
  end
end

function M:GetStateIndex()
  local State = DNASeasonQuestCommon.QuestItemState
  if not self.Content.IsUnlocked then
    return State.Lock
  end
  local Runtime = self.Content.Runtime
  if Runtime and Runtime.RewardsGot then
    return State.AlreadyReceived
  end
  if self.Content.CanGetReward then
    return State.Complete
  end
  local Config = self.Content.Config
  if Config and Config.JumpUIId then
    return State.Goto
  end
  return State.Ing
end

function M:RefreshRewardList()
  if IsValid(self.List_Item_L) then
    self.List_Item_L:ClearListItems()
  end
  if IsValid(self.List_Item_R) then
    self.List_Item_R:ClearListItems()
  end
  local Config = self.Content.Config
  local QuestReward = Config and Config.QuestReward
  local RewardId
  if type(QuestReward) == "table" then
    RewardId = QuestReward[1]
  elseif type(QuestReward) == "number" then
    RewardId = QuestReward
  end
  local RewardData = RewardId and DataMgr.Reward and DataMgr.Reward[RewardId]
  if not RewardData or not RewardData.Id then
    if IsValid(self.Group_ListLeft) then
      self.Group_ListLeft:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    if IsValid(self.Group_ListRight) then
      self.Group_ListRight:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    return
  end
  local RewardCount = #RewardData.Id
  local bUseLeft = RewardCount > 2
  if IsValid(self.Group_ListLeft) then
    self.Group_ListLeft:SetVisibility(bUseLeft and UIConst.VisibilityOp.Visible or UIConst.VisibilityOp.Collapsed)
  end
  if IsValid(self.Group_ListRight) then
    self.Group_ListRight:SetVisibility(bUseLeft and UIConst.VisibilityOp.Collapsed or UIConst.VisibilityOp.Visible)
  end
  local UsedList = bUseLeft and self.List_Item_L or self.List_Item_R
  self.UsedList = UsedList
  if not IsValid(UsedList) then
    return
  end
  local Runtime = self.Content.Runtime
  local bHasGot = Runtime and Runtime.RewardsGot == true
  for Index = 1, RewardCount do
    local TableName = RewardData.Type and RewardData.Type[Index]
    local ItemId = RewardData.Id[Index]
    local ItemTable = TableName and DataMgr[TableName]
    local ItemData = ItemTable and ItemTable[ItemId]
    if ItemId and ItemData then
      local ItemContent = NewObject(UIUtils.GetCommonItemContentClass())
      ItemContent.Id = ItemId
      ItemContent.ItemType = TableName
      ItemContent.Rarity = ItemUtils.GetItemRarity(ItemId, TableName)
      ItemContent.Icon = ItemData.Icon
      ItemContent.Count = RewardUtils:GetCount(RewardData.Count and RewardData.Count[Index])
      ItemContent.bHasGot = bHasGot
      ItemContent.IsShowDetails = true
      ItemContent.ParentWidget = self
      UsedList:AddItem(ItemContent)
    end
  end
end

function M:InitGamepadKeyHint()
  if IsValid(self.Btn_Reward) and self.Btn_Reward.SetGamePadImg then
    self.Btn_Reward:SetGamePadImg(UIConst.GamePadImgKey.FaceButtonBottom)
    if self.Btn_Reward.SetGamePadVisibility then
      self.Btn_Reward:SetGamePadVisibility(UIConst.VisibilityOp.Collapsed)
    end
  end
  if IsValid(self.Btn_Goto) and self.Btn_Goto.SetGamePadImg then
    self.Btn_Goto:SetGamePadImg(UIConst.GamePadImgKey.FaceButtonBottom)
    if self.Btn_Goto.SetGamePadVisibility then
      self.Btn_Goto:SetGamePadVisibility(UIConst.VisibilityOp.Collapsed)
    end
  end
  if IsValid(self.Key_Item) and self.Key_Item.CreateCommonKey then
    self.Key_Item:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.RightThumb
        }
      }
    })
    self.Key_Item:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function M:RefreshGamepadKeyHint()
  if self:IsQuestTypeShell() then
    local View = self:GetActiveQuestView()
    if IsValid(View) and View ~= self and View.RefreshGamepadKeyHint then
      View:RefreshGamepadKeyHint()
    end
    return
  end
  if not self.Content or self.Content.IsEmpty then
    if IsValid(self.Btn_Reward) and self.Btn_Reward.SetGamePadVisibility then
      self.Btn_Reward:SetGamePadVisibility(UIConst.VisibilityOp.Collapsed)
    end
    if IsValid(self.Btn_Goto) and self.Btn_Goto.SetGamePadVisibility then
      self.Btn_Goto:SetGamePadVisibility(UIConst.VisibilityOp.Collapsed)
    end
    if IsValid(self.Key_Item) then
      self.Key_Item:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    return
  end
  local bGamepad = UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad
  local OwnerWidget = self.Content and self.Content.OwnerWidget
  local bQuestList = true
  if IsValid(OwnerWidget) and OwnerWidget.IsRewardFocusMode then
    bQuestList = not OwnerWidget:IsRewardFocusMode()
  end
  local FocusWidget = self
  local Shell = self.Content and self.Content.SelfWidget
  if IsValid(Shell) then
    FocusWidget = Shell
  end
  local bFocused = FocusWidget:HasAnyUserFocus() == true
  if FocusWidget.HasFocusedDescendants then
    bFocused = bFocused or false
  end
  local bShowA = bGamepad and bQuestList and bFocused and self:CanGamepadConfirm()
  local State = DNASeasonQuestCommon.QuestItemState
  local StateIndex = self:GetStateIndex()
  local bShowRewardA = bShowA and StateIndex == State.Complete
  local bShowGotoA = bShowA and StateIndex == State.Goto
  if IsValid(self.Btn_Reward) and self.Btn_Reward.SetGamePadVisibility then
    self.Btn_Reward:SetGamePadVisibility(bShowRewardA and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
  if IsValid(self.Btn_Goto) and self.Btn_Goto.SetGamePadVisibility then
    self.Btn_Goto:SetGamePadVisibility(bShowGotoA and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
  local bShowRs = bGamepad and bQuestList and bFocused and self:HasRewardItems()
  if IsValid(self.Key_Item) then
    self.Key_Item:SetVisibility(bShowRs and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
end

function M:CanGamepadConfirm()
  if not self.Content or self.Content.IsEmpty then
    return false
  end
  if self.Content.CanGetReward then
    if self:IsQuestEntryInBlockingReward() then
      return false
    end
    return true
  end
  local Config = self.Content.Config
  return self.Content.IsUnlocked == true and nil ~= Config and nil ~= Config.JumpUIId
end

function M:HasRewardItems()
  if not IsValid(self.UsedList) or not self.UsedList.GetNumItems then
    return false
  end
  local Count = self.UsedList:GetNumItems()
  return nil ~= Count and Count > 0
end

function M:OnGamepadConfirm()
  if not self:CanGamepadConfirm() then
    return
  end
  if self.Content.CanGetReward then
    self:OnClickReward()
    return
  end
  self:OnClickGoto()
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    local OwnerWidget = self.Content and self.Content.OwnerWidget
    if InKeyName == UIConst.GamePadKey.FaceButtonBottom then
      if IsValid(OwnerWidget) and OwnerWidget.IsRewardFocusMode and OwnerWidget:IsRewardFocusMode() then
        if OwnerWidget.Handle_OnGamePadPreview and OwnerWidget:Handle_OnGamePadPreview(InKeyName) then
          return UE4.UWidgetBlueprintLibrary.Handled()
        end
      else
        self:OnGamepadConfirm()
        return UE4.UWidgetBlueprintLibrary.Handled()
      end
    elseif IsValid(OwnerWidget) and OwnerWidget.Handle_OnGamePadPreview and OwnerWidget:Handle_OnGamePadPreview(InKeyName) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
  end
  if M.Super and M.Super.OnPreviewKeyDown then
    return M.Super.OnPreviewKeyDown(self, MyGeometry, InKeyEvent)
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    local OwnerWidget = self.Content and self.Content.OwnerWidget
    if IsValid(OwnerWidget) then
      if InKeyName == UIConst.GamePadKey.RightThumb and OwnerWidget.EnterQuestRewardFocus then
        OwnerWidget:EnterQuestRewardFocus(self)
        return UE4.UWidgetBlueprintLibrary.Handled()
      end
      if OwnerWidget.Handle_OnGamePadDown and OwnerWidget:Handle_OnGamePadDown(InKeyName) then
        return UE4.UWidgetBlueprintLibrary.Handled()
      end
    end
  end
  if M.Super and M.Super.OnKeyDown then
    return M.Super.OnKeyDown(self, MyGeometry, InKeyEvent)
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnClickReward()
  if not self.Content or self.Content.IsEmpty then
    return
  end
  if self:IsQuestEntryInBlockingReward() then
    return
  end
  if not self.Content.CanGetReward then
    return
  end
  local QuestId = self.Content.QuestId
  local OwnerWidget = self.Content.OwnerWidget
  DNASeasonQuestController:SendGetQuestReward(QuestId, function()
    if not IsValid(self) then
      return
    end
    if not IsValid(OwnerWidget) then
      return
    end
    OwnerWidget:RefreshQuestProgress()
  end, function()
    if not IsValid(OwnerWidget) then
      return
    end
    if OwnerWidget.FocusSelfForKeyboard then
      OwnerWidget:FocusSelfForKeyboard()
    end
    if OwnerWidget.RestoreGamepadFocusAfterRefresh then
      OwnerWidget:RestoreGamepadFocusAfterRefresh(QuestId)
    end
  end)
end

function M:OnClickGoto()
  if not self.Content or self.Content.IsEmpty then
    return
  end
  if not self.Content.IsUnlocked then
    return
  end
  local Config = self.Content.Config
  if not Config or not Config.JumpUIId then
    return
  end
  DNASeasonQuestController:JumpToQuestTarget(self.Content.QuestId)
end

return M
