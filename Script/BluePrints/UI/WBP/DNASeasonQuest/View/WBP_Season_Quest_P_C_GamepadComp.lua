local Component = {}
local FocusMode_QuestList = 1
local FocusMode_CoreReward = 2
local FocusMode_QuestReward = 3

function Component:InitListenEvent()
  if ModController:IsMobile() then
    return
  end
  self.FocusMode = FocusMode_QuestList
  self:BindQuestListGamepadFocus()
  self:BindShopFocusRestore()
end

function Component:OnUpdateUIStyleByInputTypeChange(CurInputType, CurGamepadName)
  if UIManager(self):GetLastestAndFocusableUIWidgetObj() ~= self then
    return
  end
  if ModController:IsMobile() then
    return
  end
  self.CurInputDeviceType = CurInputType
  self.CurGamepadName = CurGamepadName
  if CurInputType == ECommonInputType.Gamepad then
    self:SwitchMainUIToGamePad()
    self:SetGamepadDefaultFocus()
  else
    self:SwitchMainUIToPC()
  end
end

function Component:SetFocus_Lua()
  self:SetGamepadDefaultFocus()
end

function Component:BP_GetDesiredFocusTarget()
  if self.FocusMode ~= nil and self.FocusMode ~= FocusMode_QuestList then
    return self.List_Quest
  end
  local List = self.List_Quest
  if not (IsValid(List) and List.SetFocusWithIndex) or self.bApplyingQuestListFocus then
    return List
  end
  local Index = self:GetQuestListSelectedIndex()
  if nil == Index then
    Index = self:GetFirstQuestContentIndex()
  end
  if nil == Index then
    return List
  end
  self.bApplyingQuestListFocus = true
  List:SetFocusWithIndex(Index)
  self.bApplyingQuestListFocus = false
  local Entry = self:GetQuestEntryByIndex(Index)
  if IsValid(Entry) then
    return Entry
  end
  return List
end

function Component:SwitchMainUIToGamePad()
  if IsValid(self.WS_Key_L) then
    self.WS_Key_L:SetActiveWidgetIndex(1)
  end
  if IsValid(self.WS_Key_R) then
    self.WS_Key_R:SetActiveWidgetIndex(1)
  end
  self:ChangeFocusMode(FocusMode_QuestList)
end

function Component:SwitchMainUIToPC()
  if IsValid(self.WS_Key_L) then
    self.WS_Key_L:SetActiveWidgetIndex(0)
  end
  if IsValid(self.WS_Key_R) then
    self.WS_Key_R:SetActiveWidgetIndex(0)
  end
  self.ReturnFocusWidget = nil
  self:ChangeFocusMode(FocusMode_QuestList)
  self:ClearDisplayedQuestHover()
end

function Component:ClearDisplayedQuestHover()
  if not IsValid(self.List_Quest) or not self.List_Quest.GetDisplayedEntryWidgets then
    return
  end
  local ItemUIs = self.List_Quest:GetDisplayedEntryWidgets()
  if not ItemUIs or not ItemUIs.Length then
    return
  end
  for Index = 1, ItemUIs:Length() do
    local Widget = ItemUIs:GetRef(Index)
    if IsValid(Widget) and Widget.StopHover then
      Widget:StopHover(true)
    end
  end
end

function Component:IsRewardFocusMode()
  return self.FocusMode == FocusMode_CoreReward or self.FocusMode == FocusMode_QuestReward
end

function Component:ChangeFocusMode(FocusMode)
  self.FocusMode = FocusMode
  self:UpdateBottomKeyInfo(FocusMode)
  self:UpdateGamepadKeyInfo(FocusMode)
end

function Component:UpdateBottomKeyInfo(FocusMode)
  if not IsValid(self.Tab) or not self.Tab.UpdateBottomKeyInfo then
    return
  end
  local BottomKeyInfo
  if FocusMode == FocusMode_CoreReward or FocusMode == FocusMode_QuestReward then
    BottomKeyInfo = {
      {
        GamePadInfoList = {
          {
            Type = "Img",
            ImgShortPath = UIConst.GamePadImgKey.FaceButtonBottom
          }
        },
        Desc = GText("UI_Controller_CheckDetails")
      },
      {
        KeyInfoList = {
          {
            Type = "Text",
            Text = "Esc",
            ClickCallback = self.OnGamepadExitRewardFocus,
            Owner = self
          }
        },
        GamePadInfoList = {
          {
            Type = "Img",
            ImgShortPath = UIConst.GamePadImgKey.FaceButtonRight,
            ClickCallback = self.OnGamepadExitRewardFocus,
            Owner = self
          }
        },
        Desc = GText("UI_BACK")
      }
    }
  else
    BottomKeyInfo = {
      {
        KeyInfoList = {
          {
            Type = "Text",
            Text = "Esc",
            ClickCallback = self.OnClickClose,
            Owner = self
          }
        },
        GamePadInfoList = {
          {
            Type = "Img",
            ImgShortPath = UIConst.GamePadImgKey.FaceButtonRight,
            ClickCallback = self.OnClickClose,
            Owner = self
          }
        },
        Desc = GText("UI_BACK")
      }
    }
  end
  self.Tab:UpdateBottomKeyInfo(BottomKeyInfo)
end

function Component:SetButtonGamepadVisibility(Button, Visibility)
  if IsValid(Button) and Button.SetGamePadVisibility then
    Button:SetGamePadVisibility(Visibility)
  end
end

function Component:UpdateGamepadKeyInfo(FocusMode)
  local bQuestList = FocusMode == FocusMode_QuestList
  local VisFlag = bQuestList and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed
  if IsValid(self.PhaseCoreQuest) then
    self:SetButtonGamepadVisibility(self.PhaseCoreQuest.Btn_Recive, VisFlag)
    self:SetButtonGamepadVisibility(self.PhaseCoreQuest.Btn_Goto, VisFlag)
  end
  if IsValid(self.SeasonBuff) then
    self:SetButtonGamepadVisibility(self.SeasonBuff.Btn_UpGrade, VisFlag)
    self:SetButtonGamepadVisibility(self.SeasonBuff.Btn_Check, VisFlag)
  end
  local bGamepad = UIUtils.IsGamepadInput()
  local bShowOverlay = bGamepad and bQuestList
  if IsValid(self.PhaseCoreQuest) and IsValid(self.PhaseCoreQuest.Controller_Reward) then
    local bShowLs = bShowOverlay and self:HasRewardItems(self.PhaseCoreQuest.List_Reward)
    self.PhaseCoreQuest.Controller_Reward:SetVisibility(bShowLs and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
  if IsValid(self.Controller_Shop) then
    local bShopVisible = IsValid(self.Btn_Shop) and self.Btn_Shop:GetVisibility() ~= UIConst.VisibilityOp.Collapsed
    local bShowMenu = bShowOverlay and bShopVisible
    self.Controller_Shop:SetVisibility(bShowMenu and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
  self:ForEachQuestEntry(function(Entry)
    if Entry.RefreshGamepadKeyHint then
      Entry:RefreshGamepadKeyHint()
    end
  end)
end

function Component:CanApplyGamepadFocus()
  if not IsValid(self) then
    return false
  end
  if not UIUtils.IsGamepadInput() then
    return false
  end
  return UIManager(self):GetLastestAndFocusableUIWidgetObj() == self
end

function Component:BindQuestListGamepadFocus()
  if self.bQuestListGamepadFocusBound then
    return
  end
  if not IsValid(self.List_Quest) or not self.List_Quest.BP_OnEntryInitialized then
    return
  end
  self.List_Quest.BP_OnEntryInitialized:Add(self, self.OnQuestEntryInitializedForGamepad)
  self.bQuestListGamepadFocusBound = true
end

function Component:UnbindQuestListGamepadFocus()
  self:UnbindShopFocusRestore()
  if not self.bQuestListGamepadFocusBound then
    return
  end
  if IsValid(self.List_Quest) and self.List_Quest.BP_OnEntryInitialized then
    self.List_Quest.BP_OnEntryInitialized:Remove(self, self.OnQuestEntryInitializedForGamepad)
  end
  self.bQuestListGamepadFocusBound = false
end

function Component:BindShopFocusRestore()
  if self.bShopFocusRestoreBound then
    return
  end
  if not self.BP_OnAddedToFocusPath then
    return
  end
  self.BP_OnAddedToFocusPath:Add(self, self.OnShopFocusPathRestored)
  self.bShopFocusRestoreBound = true
end

function Component:UnbindShopFocusRestore()
  if not self.bShopFocusRestoreBound then
    return
  end
  if self.BP_OnAddedToFocusPath then
    self.BP_OnAddedToFocusPath:Remove(self, self.OnShopFocusPathRestored)
  end
  self.bShopFocusRestoreBound = false
  self.bRestoreFocusAfterShop = false
  self.ShopRestoreQuestId = nil
  self.bRestoreFocusAfterPreview = false
  self.PreviewRestoreRewardIndex = nil
  self.PreviewRestoreFocusMode = nil
end

function Component:OnShopFocusPathRestored(Widget, FocusEvent)
  if self.bRestoreFocusAfterPreview then
    self.bRestoreFocusAfterPreview = false
    self:RestoreRewardFocusAfterPreview()
    return
  end
  if not self.bRestoreFocusAfterShop then
    return
  end
  local QuestId = self.ShopRestoreQuestId
  self.bRestoreFocusAfterShop = false
  self.ShopRestoreQuestId = nil
  if not IsValid(self) then
    return
  end
  if self.RestoreQuestListFocusAfterDialog then
    self:RestoreQuestListFocusAfterDialog(QuestId)
  end
end

function Component:OnQuestEntryInitializedForGamepad(Content, Entry)
  if IsValid(Entry) and Entry.ApplyQuestItemNavigation then
    Entry:ApplyQuestItemNavigation(Content or Entry.Content)
  end
end

function Component:SetGamepadDefaultFocus()
  if not UIUtils.IsGamepadInput() then
    return
  end
  self:ChangeFocusMode(FocusMode_QuestList)
  self:BindQuestListGamepadFocus()
  if not self:CanApplyGamepadFocus() then
    return
  end
  if not IsValid(self.List_Quest) then
    return
  end
  if self.List_Quest.BP_ClearSelection then
    self.List_Quest:BP_ClearSelection()
  end
  self.List_Quest:SetFocusWithIndex()
  local FocusedItem = self:GetFocusedQuestItem()
  if IsValid(FocusedItem) and FocusedItem.PlayFocusHover then
    FocusedItem:PlayFocusHover()
  end
end

function Component:RestoreQuestListFocusAfterDialog(QuestId)
  if not UIUtils.IsGamepadInput() then
    return
  end
  self.ReturnFocusWidget = nil
  self:ChangeFocusMode(FocusMode_QuestList)
  self:FocusQuestListByQuestId(QuestId)
end

function Component:FocusQuestListByQuestId(QuestId)
  if not IsValid(self.List_Quest) then
    return
  end
  local Index = self:GetQuestContentIndexByQuestId(QuestId)
  if Index then
    self.List_Quest:SetFocusWithIndex(Index)
    return
  end
  self.List_Quest:SetFocusWithIndex()
end

function Component:CaptureGamepadFocusRestore()
  if not UIUtils.IsGamepadInput() then
    return nil
  end
  local Entry = self:GetFocusedQuestItem()
  if not IsValid(Entry) then
    Entry = self.ReturnFocusWidget
  end
  if IsValid(Entry) and Entry.Content and not Entry.Content.IsEmpty then
    return Entry.Content.QuestId
  end
  return nil
end

function Component:RestoreGamepadFocusAfterRefresh(QuestId)
  if not UIUtils.IsGamepadInput() then
    return
  end
  self.ReturnFocusWidget = nil
  self:ChangeFocusMode(FocusMode_QuestList)
  self:BindQuestListGamepadFocus()
  if not self:CanApplyGamepadFocus() then
    return
  end
  self:FocusQuestListByQuestId(QuestId)
end

function Component:HandleRewardFocusKey(InKeyName, bFromPreview)
  if InKeyName == UIConst.GamePadKey.FaceButtonTop and self:TriggerOpenRewardTipsPreview() then
    return true
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonBottom then
    self:OpenFocusedRewardDetails()
    return true
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonRight then
    if self:IsRewardTipsOpen() then
      return false
    end
    self:OnGamepadExitRewardFocus()
    return true
  end
  if bFromPreview then
    if InKeyName == UIConst.GamePadKey.LeftShoulder or InKeyName == UIConst.GamePadKey.RightShoulder or InKeyName == UIConst.GamePadKey.FaceButtonLeft or InKeyName == UIConst.GamePadKey.FaceButtonTop or InKeyName == UIConst.GamePadKey.SpecialRight or InKeyName == UIConst.GamePadKey.LeftThumb or InKeyName == UIConst.GamePadKey.RightThumb then
      return true
    end
    return false
  end
  if InKeyName == UIConst.GamePadKey.DPadLeft or InKeyName == UIConst.GamePadKey.DPadRight or InKeyName == UIConst.GamePadKey.LeftStickLeft or InKeyName == UIConst.GamePadKey.LeftStickRight then
    return false
  end
  return true
end

function Component:Handle_OnGamePadPreview(InKeyName)
  if self.FocusMode == FocusMode_CoreReward or self.FocusMode == FocusMode_QuestReward then
    return self:HandleRewardFocusKey(InKeyName, true)
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonBottom then
    local Entry = self:GetFocusedQuestItem() or self:GetFirstQuestEntry()
    if IsValid(Entry) and Entry.OnGamepadConfirm then
      Entry:OnGamepadConfirm()
      return true
    end
    return true
  end
  return false
end

function Component:Handle_OnGamePadDown(InKeyName)
  if self.FocusMode == FocusMode_CoreReward or self.FocusMode == FocusMode_QuestReward then
    return self:HandleRewardFocusKey(InKeyName, false)
  end
  if InKeyName == UIConst.GamePadKey.LeftShoulder then
    if self:SelectAdjacentPhase(-1) then
      self:SetGamepadDefaultFocus()
    end
    return true
  end
  if InKeyName == UIConst.GamePadKey.RightShoulder then
    if self:SelectAdjacentPhase(1) then
      self:SetGamepadDefaultFocus()
    end
    return true
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonTop then
    if IsValid(self.PhaseCoreQuest) and self.PhaseCoreQuest.OnClickReceive then
      self.PhaseCoreQuest:OnClickReceive()
    end
    return true
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonLeft then
    self:OpenBuffDialog()
    return true
  end
  if InKeyName == UIConst.GamePadKey.SpecialRight then
    return self:OnClickShop() == true
  end
  if InKeyName == UIConst.GamePadKey.LeftThumb then
    self:EnterCoreRewardFocus()
    return true
  end
  if InKeyName == UIConst.GamePadKey.RightThumb then
    self:EnterQuestRewardFocus()
    return true
  end
  return false
end

function Component:EnterCoreRewardFocus()
  if not IsValid(self.PhaseCoreQuest) or not IsValid(self.PhaseCoreQuest.List_Reward) then
    return
  end
  if not self:HasRewardItems(self.PhaseCoreQuest.List_Reward) then
    return
  end
  self.ReturnFocusWidget = self:GetFocusedQuestItem() or self:GetFirstQuestEntry()
  self:ChangeFocusMode(FocusMode_CoreReward)
  self:FocusRewardList(self.PhaseCoreQuest.List_Reward)
end

function Component:EnterQuestRewardFocus(QuestItem)
  local Entry = QuestItem or self:GetFocusedQuestItem() or self:GetFirstQuestEntry()
  if not IsValid(Entry) then
    return
  end
  local RewardList = Entry.UsedList
  if not self:HasRewardItems(RewardList) then
    return
  end
  self.ReturnFocusWidget = Entry
  self:ChangeFocusMode(FocusMode_QuestReward)
  self:FocusRewardList(RewardList)
end

function Component:OnGamepadExitRewardFocus()
  self:UnlockRewardListNavigation()
  local ReturnWidget = self.ReturnFocusWidget
  self.ReturnFocusWidget = nil
  self:ChangeFocusMode(FocusMode_QuestList)
  local QuestId
  if IsValid(ReturnWidget) and ReturnWidget.Content and not ReturnWidget.Content.IsEmpty then
    QuestId = ReturnWidget.Content.QuestId
  end
  self:FocusQuestListByQuestId(QuestId)
end

function Component:FocusRewardList(List)
  if not IsValid(List) then
    return
  end
  self:LockRewardListNavigation(List)
  List:SetFocusWithIndex()
end

function Component:LockRewardListNavigation(List)
  if not IsValid(List) then
    return
  end
  self:UnlockRewardListNavigation()
  self.LockedRewardList = List
  if List.SetIsLimitNavigationInside then
    List:SetIsLimitNavigationInside(true)
  end
  if List.SetNavigationRuleBase then
    List:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Stop)
    List:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Stop)
  end
  if not List.GetDisplayedEntryWidgets then
    return
  end
  local ItemUIs = List:GetDisplayedEntryWidgets()
  if not (ItemUIs and ItemUIs.Length) or ItemUIs:Length() <= 0 then
    return
  end
  local Count = ItemUIs:Length()
  for Index = 1, Count do
    self:LockRewardEntryNavigation(ItemUIs:GetRef(Index), 1 == Index, Index == Count)
  end
end

function Component:UnlockRewardListNavigation()
  local List = self.LockedRewardList
  self.LockedRewardList = nil
  if not IsValid(List) then
    return
  end
  if List.SetIsLimitNavigationInside then
    List:SetIsLimitNavigationInside(false)
  end
  if List.SetNavigationRuleBase then
    List:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Escape)
    List:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Escape)
  end
  if List.GetNumItems and List.GetItemAt then
    local ItemCount = List:GetNumItems()
    if ItemCount and ItemCount > 0 then
      for ItemIndex = 0, ItemCount - 1 do
        local Content = List:GetItemAt(ItemIndex)
        if Content then
          if IsValid(Content.SelfWidget) then
            self:UnlockRewardEntryNavigation(Content.SelfWidget)
          end
          if IsValid(Content.Entry) then
            self:UnlockRewardEntryNavigation(Content.Entry)
          end
        end
      end
    end
  end
  if not List.GetDisplayedEntryWidgets then
    return
  end
  local ItemUIs = List:GetDisplayedEntryWidgets()
  if not (ItemUIs and ItemUIs.Length) or ItemUIs:Length() <= 0 then
    return
  end
  for Index = 1, ItemUIs:Length() do
    self:UnlockRewardEntryNavigation(ItemUIs:GetRef(Index))
  end
end

function Component:UnlockRewardEntryNavigation(Widget)
  if not IsValid(Widget) or not Widget.SetNavigationRuleBase then
    return
  end
  Widget:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Escape)
  Widget:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Escape)
  Widget:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Escape)
  Widget:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Escape)
end

function Component:LockRewardEntryNavigation(Widget, bFirst, bLast)
  if not IsValid(Widget) then
    return
  end
  if Widget.SetNavigationRuleCustom then
    Widget:SetNavigationRuleCustom(EUINavigation.Up, {
      self,
      self.OnRewardEntryNavigateStop
    })
    Widget:SetNavigationRuleCustom(EUINavigation.Down, {
      self,
      self.OnRewardEntryNavigateStop
    })
  end
  self:ApplyRewardEntryHorizontalNav(Widget, EUINavigation.Left, bFirst)
  self:ApplyRewardEntryHorizontalNav(Widget, EUINavigation.Right, bLast)
end

function Component:ApplyRewardEntryHorizontalNav(Widget, Navigation, bStop)
  if not IsValid(Widget) then
    return
  end
  if bStop then
    if Widget.SetNavigationRuleCustom then
      Widget:SetNavigationRuleCustom(Navigation, {
        self,
        self.OnRewardEntryNavigateStop
      })
      return
    end
    if Widget.SetNavigationRuleBase then
      Widget:SetNavigationRuleBase(Navigation, EUINavigationRule.Stop)
    end
    return
  end
  if Widget.SetNavigationRuleBase then
    Widget:SetNavigationRuleBase(Navigation, EUINavigationRule.Escape)
  end
end

function Component:OnRewardEntryNavigateStop()
  local Widget = self:GetFocusedRewardEntry()
  if IsValid(Widget) then
    return Widget
  end
  return self:GetFirstDisplayedEntry(self:GetActiveRewardList())
end

function Component:OpenFocusedRewardDetails()
  local Widget = self:GetFocusedRewardEntry()
  if not IsValid(Widget) then
    return
  end
  if Widget.OpenItemMenu then
    Widget:OpenItemMenu()
  end
end

function Component:TriggerOpenRewardTipsPreview()
  local Widget = self:GetFocusedRewardEntry()
  if not IsValid(Widget) or not IsValid(Widget.Item) then
    return false
  end
  local MenuAnchor = Widget.Item.ItemDetails_MenuAnchor
  if not (MenuAnchor and MenuAnchor.ItemDetailsMenuAnchor) or MenuAnchor.ItemDetailsMenuAnchor:IsOpen() ~= true then
    return false
  end
  local Tips = MenuAnchor.CommonItemDetails
  if not IsValid(Tips) or not Tips.OnGamePadDown then
    return false
  end
  local PreviewButton = Tips.Btn02_Mod
  if IsValid(PreviewButton) and PreviewButton.IsVisible and PreviewButton:IsVisible() then
    local RewardIndex = self:GetFocusedRewardListIndex()
    if nil ~= RewardIndex then
      self.bRestoreFocusAfterPreview = true
      self.PreviewRestoreRewardIndex = RewardIndex
      self.PreviewRestoreFocusMode = self.FocusMode
    end
  end
  Tips:OnGamePadDown(UIConst.GamePadKey.FaceButtonTop)
  return true
end

function Component:GetFocusedRewardListIndex()
  local List = self:GetActiveRewardList()
  local Entry = self:GetFocusedRewardEntry()
  if not (IsValid(List) and IsValid(Entry) and List.GetNumItems) or not List.GetItemAt then
    return nil
  end
  local Count = List:GetNumItems()
  if not Count or Count <= 0 then
    return nil
  end
  for Index = 0, Count - 1 do
    local Content = List:GetItemAt(Index)
    if Content and (Content == Entry.Content or Content.SelfWidget == Entry or Content.Entry == Entry) then
      return Index
    end
  end
  return nil
end

function Component:RestoreRewardFocusAfterPreview()
  local Index = self.PreviewRestoreRewardIndex
  local FocusMode = self.PreviewRestoreFocusMode
  self.PreviewRestoreRewardIndex = nil
  self.PreviewRestoreFocusMode = nil
  if not (UIUtils.IsGamepadInput() and IsValid(self)) or nil == Index then
    return
  end
  if FocusMode then
    self:ChangeFocusMode(FocusMode)
  end
  local List = self:GetActiveRewardList()
  if not IsValid(List) then
    return
  end
  self:LockRewardListNavigation(List)
  List:SetFocusWithIndex(Index)
end

function Component:IsRewardTipsOpen()
  local Widget = self:GetFocusedRewardEntry()
  if not IsValid(Widget) then
    return false
  end
  if not IsValid(Widget.Item) then
    return false
  end
  local MenuAnchor = Widget.Item.ItemDetails_MenuAnchor
  if MenuAnchor and MenuAnchor.ItemDetailsMenuAnchor then
    return MenuAnchor.ItemDetailsMenuAnchor:IsOpen() == true
  end
  return false
end

function Component:GetFocusedRewardEntry()
  local List = self:GetActiveRewardList()
  return self:GetFocusedEntryInList(List)
end

function Component:GetActiveRewardList()
  if self.FocusMode == FocusMode_CoreReward then
    if IsValid(self.PhaseCoreQuest) then
      return self.PhaseCoreQuest.List_Reward
    end
    return nil
  end
  if self.FocusMode == FocusMode_QuestReward then
    local Entry = self.ReturnFocusWidget
    if IsValid(Entry) then
      return Entry.UsedList
    end
  end
  return nil
end

function Component:HasRewardItems(List)
  if not IsValid(List) or not List.GetNumItems then
    return false
  end
  local Count = List:GetNumItems()
  return nil ~= Count and Count > 0
end

function Component:GetQuestListSelectedIndex()
  local List = self.List_Quest
  if not (IsValid(List) and List.BP_GetSelectedItem) or not List.GetListItems then
    return nil
  end
  local Selected = List:BP_GetSelectedItem()
  if not Selected or Selected.IsEmpty then
    return nil
  end
  local ListItems = List:GetListItems()
  if not ListItems or not ListItems.ToTable then
    return nil
  end
  for Index, Content in ipairs(ListItems:ToTable()) do
    if Content == Selected then
      return Index - 1
    end
  end
  return nil
end

function Component:GetQuestEntryByIndex(Index)
  local List = self.List_Quest
  if not (nil ~= Index and IsValid(List)) or not List.GetItemAt then
    return nil
  end
  local Content = List:GetItemAt(Index)
  if not Content or Content.IsEmpty then
    return nil
  end
  if IsValid(Content.SelfWidget) then
    return Content.SelfWidget
  end
  if IsValid(Content.Entry) then
    return Content.Entry
  end
  return nil
end

function Component:GetFirstQuestContentIndex()
  if not IsValid(self.List_Quest) or not self.List_Quest.GetListItems then
    return nil
  end
  local ListItems = self.List_Quest:GetListItems()
  if not ListItems or not ListItems.ToTable then
    return nil
  end
  for Index, Content in ipairs(ListItems:ToTable()) do
    if Content and not Content.IsEmpty then
      return Index - 1
    end
  end
  return nil
end

function Component:GetQuestContentIndexByQuestId(QuestId)
  if not QuestId then
    return nil
  end
  if not IsValid(self.List_Quest) or not self.List_Quest.GetListItems then
    return nil
  end
  local ListItems = self.List_Quest:GetListItems()
  if not ListItems or not ListItems.ToTable then
    return nil
  end
  for Index, Content in ipairs(ListItems:ToTable()) do
    if Content and not Content.IsEmpty and Content.QuestId == QuestId then
      return Index - 1
    end
  end
  return nil
end

function Component:GetQuestItemEdgeFlags(Content)
  if not Content or Content.IsEmpty then
    return false, false
  end
  if not IsValid(self.List_Quest) or not self.List_Quest.GetListItems then
    return false, false
  end
  local ListItems = self.List_Quest:GetListItems()
  if not ListItems or not ListItems.ToTable then
    return false, false
  end
  local FirstContent, LastContent
  for _, Item in ipairs(ListItems:ToTable()) do
    if Item and not Item.IsEmpty then
      FirstContent = FirstContent or Item
      LastContent = Item
    end
  end
  return Content == FirstContent, Content == LastContent
end

function Component:RefreshQuestItemNavigation()
  if not IsValid(self.List_Quest) or not self.List_Quest.GetListItems then
    return
  end
  local ListItems = self.List_Quest:GetListItems()
  if not ListItems or not ListItems.ToTable then
    return
  end
  for _, Item in ipairs(ListItems:ToTable()) do
    if Item and IsValid(Item.SelfWidget) and Item.SelfWidget.ApplyQuestItemNavigation then
      Item.SelfWidget:ApplyQuestItemNavigation(Item)
    end
  end
end

function Component:GetFirstQuestEntry()
  if not IsValid(self.List_Quest) or not self.List_Quest.GetListItems then
    return nil
  end
  local ListItems = self.List_Quest:GetListItems()
  if not ListItems or not ListItems.ToTable then
    return nil
  end
  for _, Content in ipairs(ListItems:ToTable()) do
    if Content and not Content.IsEmpty then
      if IsValid(Content.SelfWidget) then
        return Content.SelfWidget
      end
      if IsValid(Content.Entry) then
        return Content.Entry
      end
    end
  end
  if not self.List_Quest.GetDisplayedEntryWidgets then
    return nil
  end
  local ItemUIs = self.List_Quest:GetDisplayedEntryWidgets()
  if not (ItemUIs and ItemUIs.Length) or ItemUIs:Length() <= 0 then
    return nil
  end
  for Index = 1, ItemUIs:Length() do
    local Widget = ItemUIs:GetRef(Index)
    if self:IsNonEmptyQuestEntry(Widget) then
      return Widget
    end
  end
  return nil
end

function Component:IsNonEmptyQuestEntry(Entry)
  if not IsValid(Entry) then
    return false
  end
  local Content = Entry.Content
  return nil ~= Content and Content.IsEmpty ~= true
end

function Component:GetFocusedQuestItem()
  return self:GetFocusedEntryInList(self.List_Quest)
end

function Component:GetFocusedEntryInList(List)
  if not IsValid(List) or not List.GetDisplayedEntryWidgets then
    return nil
  end
  local ItemUIs = List:GetDisplayedEntryWidgets()
  if not (ItemUIs and ItemUIs.Length) or ItemUIs:Length() <= 0 then
    return nil
  end
  for Index = 1, ItemUIs:Length() do
    local Widget = ItemUIs:GetRef(Index)
    if IsValid(Widget) then
      if Widget.HasAnyUserFocus and Widget:HasAnyUserFocus() then
        return Widget
      end
      if Widget.HasFocusedDescendants and Widget:HasFocusedDescendants() then
        return Widget
      end
    end
  end
  return nil
end

function Component:GetFirstDisplayedEntry(List)
  if not IsValid(List) then
    return nil
  end
  if List.GetDisplayedEntryWidgets then
    local ItemUIs = List:GetDisplayedEntryWidgets()
    if ItemUIs and ItemUIs.Length and ItemUIs:Length() > 0 then
      for Index = 1, ItemUIs:Length() do
        local Widget = ItemUIs:GetRef(Index)
        if IsValid(Widget) and (not Widget.Content or not Widget.Content.IsEmpty) then
          return Widget
        end
      end
    end
  end
  if List.GetItemAt and List.GetNumItems then
    local Count = List:GetNumItems()
    if Count and Count > 0 then
      for ItemIndex = 0, Count - 1 do
        local Content = List:GetItemAt(ItemIndex)
        if Content and not Content.IsEmpty then
          if IsValid(Content.SelfWidget) then
            return Content.SelfWidget
          end
          if IsValid(Content.Entry) then
            return Content.Entry
          end
        end
      end
    end
  end
  return nil
end

function Component:ForEachQuestEntry(Callback)
  if type(Callback) ~= "function" then
    return
  end
  if not IsValid(self.List_Quest) or not self.List_Quest.GetDisplayedEntryWidgets then
    return
  end
  local ItemUIs = self.List_Quest:GetDisplayedEntryWidgets()
  if not (ItemUIs and ItemUIs.Length) or ItemUIs:Length() <= 0 then
    return
  end
  for Index = 1, ItemUIs:Length() do
    local Widget = ItemUIs:GetRef(Index)
    if IsValid(Widget) then
      Callback(Widget)
    end
  end
end

return Component
