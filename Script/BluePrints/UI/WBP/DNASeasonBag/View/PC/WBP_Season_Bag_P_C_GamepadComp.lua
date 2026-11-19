local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local KeyInputComponent = require("BluePrints.UI.KeyInputComponent")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local Component = {}
local Keys = UIConst.GamePadKey
local MenuKey = Keys.SpecialRight

local function SameSlot(Left, Right)
  return Left and Right and Left.ContainerType == Right.ContainerType and Left.PageIndex == Right.PageIndex and Left.SlotIndex == Right.SlotIndex
end

local function SelectIfChanged(Slot)
  if Slot and not SameSlot(SeasonBagController.Selection, Slot) then
    SeasonBagController:SelectSlot(Slot.ContainerType, Slot.PageIndex, Slot.SlotIndex, false)
  end
end

function Component:SyncGamepadSelection()
  if not UIUtils.IsGamepadInput() or SeasonBagController.LeftPanel == SeasonBagCommon.LeftPanel.Craft then
    return
  end
  local Widget = self:FindFocusedTipItem()
  local Slot = Widget and Widget.Content and Widget.Content.SeasonBagSlot
  if Slot then
    SeasonBagController:SelectSlot(Slot.ContainerType, Slot.PageIndex, Slot.SlotIndex, false)
  end
end

function Component:SyncFocusedListItem(Widget)
  if not Widget.GetOwningListView then
    return
  end
  local List = Widget:GetOwningListView()
  local Item = Widget.Content
  if not (IsValid(List) and Item) or not List.BP_SetSelectedItem then
    return
  end
  if List.BP_GetSelectedItem and List:BP_GetSelectedItem() == Item then
    return
  end
  List:BP_SetSelectedItem(Item)
end

function Component:OnCellFocused(Widget)
  if not IsValid(Widget) then
    return
  end
  local Accept = self.RecycleAcceptRepeat
  if Accept and Accept.Widget ~= Widget then
    self:ClearRecycleAcceptRepeat()
  end
  if UIUtils.IsGamepadInput() then
    self:SyncFocusedListItem(Widget)
    self:SelectFocusedSlot(Widget)
  end
  self:UpdateBagBottomKeys()
end

function Component:SelectFocusedSlot(Widget)
  if not UIUtils.IsGamepadInput() or SeasonBagController.LeftPanel == SeasonBagCommon.LeftPanel.Craft then
    return
  end
  SelectIfChanged(Widget and Widget.Content and Widget.Content.SeasonBagSlot)
end

local function WidgetCenter(Widget)
  local Geo = Widget:GetCachedGeometry()
  local Size = UE4.USlateBlueprintLibrary.GetAbsoluteSize(Geo)
  local TopLeft = UE4.USlateBlueprintLibrary.LocalToAbsolute(Geo, UE4.FVector2D(0, 0))
  return TopLeft.X + Size.X * 0.5, TopLeft.Y + Size.Y * 0.5
end

function Component:InitBagGamepad()
  self:AddKeyClickEvent(Keys.FaceButtonTop, self.OnGamepadOpenStash)
  self:AddKeyClickEvent(MenuKey, self.OnGamepadOpenTemporary)
  self:AddLongPressEvent(MenuKey, Const.LongPressThreshold, self.OnSortLongPressStart, self.OnSortLongPressCancel, self.OnSortLongPressEnd)
  self:AddLongPressEvent(Keys.DPadUp, Const.LongPressThreshold, self.OnSwitchDetailsLongPressStart, self.OnSwitchDetailsLongPressCancel, self.OnSwitchDetailsLongPressEnd)
  self:BindFaceButtonLeftDefault()
  self:BindButtonGamepadKey("Btn_CraftStash", UIConst.GamePadImgKey.FaceButtonTop)
  self:BindButtonGamepadKey("Btn_Material", UIConst.GamePadImgKey.FaceButtonLeft, true)
  self:BindButtonGamepadKey("Btn_Temporary", UIConst.GamePadImgKey.SpecialRight)
  local SideTabKey = SeasonBagUI.Get(self, "Controller_SideTab")
  if IsValid(SideTabKey) and SideTabKey.CreateGamepadKey then
    SideTabKey:CreateGamepadKey(UIConst.GamePadImgKey.SpecialRight)
  end
  self:RefreshSideTabKey(UIUtils.UtilsGetCurrentInputType())
  self:SetupBagNavigation()
  for _, Panel in pairs(self:GetFocusPanels()) do
    if IsValid(Panel) and Panel.OnVisibilityChanged then
      Panel.OnVisibilityChanged:Add(self, self.OnFocusPanelVisibilityChanged)
    end
  end
  self.GameInputModeSubsystem = UIManager(self):GetGameInputModeSubsystem()
  if IsValid(self.GameInputModeSubsystem) and not self.IsInit and not self.bEmbeddedInputListen then
    self.GameInputModeSubsystem.OnInputMethodChanged:Add(self, self.RefreshOpInfoByInputDevice)
    self.bEmbeddedInputListen = true
  end
  local Tab = self.TopTab or SeasonBagUI.Get(self, "Tab")
  if IsValid(Tab) then
    Tab.OnResourceBarAddedToFocusPathCallback = self.ClearBottomKeysForResourceBar
    Tab.OnResourceBarRemovedFromFocusPathCallback = self.UpdateBagBottomKeys
  end
  self.LastNavState = self:CaptureNavState()
end

function Component:IsResourceBarFocused()
  local Tab = self.TopTab or SeasonBagUI.Get(self, "Tab")
  local ResourceBar = IsValid(Tab) and Tab.WBP_Com_Tab_ResourceBar or nil
  if not IsValid(ResourceBar) or not ResourceBar.IsHasFocusedDescendants then
    return false
  end
  return ResourceBar:IsHasFocusedDescendants() == true
end

function Component:BindButtonGamepadKey(Name, ImgShortPath, bLongPress)
  local Button = SeasonBagUI.Get(self, Name)
  local KeyWidget = IsValid(Button) and Button.Key_GamePad or nil
  if not IsValid(KeyWidget) or not KeyWidget.CreateCommonKey then
    return
  end
  KeyWidget:CreateCommonKey({
    KeyInfoList = {
      {Type = "Img", ImgShortPath = ImgShortPath}
    },
    bLongPress = true == bLongPress
  })
end

function Component:ReleaseBagGamepad()
  if self.bEmbeddedInputListen and IsValid(self.GameInputModeSubsystem) then
    self.GameInputModeSubsystem.OnInputMethodChanged:Remove(self, self.RefreshOpInfoByInputDevice)
  end
  self.bEmbeddedInputListen = false
  for _, Panel in pairs(self:GetFocusPanels()) do
    if IsValid(Panel) and Panel.OnVisibilityChanged then
      Panel.OnVisibilityChanged:Remove(self, self.OnFocusPanelVisibilityChanged)
    end
  end
  local Tab = self.TopTab or SeasonBagUI.Get(self, "Tab")
  if IsValid(Tab) then
    if Tab.OnResourceBarAddedToFocusPathCallback == self.ClearBottomKeysForResourceBar then
      Tab.OnResourceBarAddedToFocusPathCallback = nil
    end
    if Tab.OnResourceBarRemovedFromFocusPathCallback == self.UpdateBagBottomKeys then
      Tab.OnResourceBarRemovedFromFocusPathCallback = nil
    end
  end
  self.PendingPanelFocus, self.LastNavState = nil, nil
end

function Component:GetFocusPanels()
  local Parts = self.Parts or {}
  return {
    Parts.CraftStash,
    Parts.Backpack,
    Parts.Equipping
  }
end

function Component:FocusGamepadOnInputSwitch()
  if self.bClosing then
    return
  end
  local LeftPanel = SeasonBagController.LeftPanel
  if LeftPanel == SeasonBagCommon.LeftPanel.Stash then
    local Page = SeasonBagController:GetModel():GetPage(SeasonBagCommon.ContainerType.Stash, SeasonBagController.StashPageIndex)
    if Page and Page.bUnlocked then
      self:FocusStashFirstSlot()
    else
      self:FocusRightPanelFirst()
    end
  elseif LeftPanel == SeasonBagCommon.LeftPanel.Craft then
    self:SetGamepadDefaultFocus()
  else
    self:FocusBagGamepadSlot()
  end
  self:UpdateBagBottomKeys()
end

function Component:RefreshSideTabKey(CurInputDevice)
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Controller_SideTab"), CurInputDevice == ECommonInputType.Gamepad)
end

function Component:OnGamepadOpenStash()
  if self.bClosing or IsValid(SeasonBagController.DetailView) then
    return
  end
  if SeasonBagController.LeftPanel == SeasonBagCommon.LeftPanel.None then
    self:OnClickCraftStash()
    return
  end
  if SeasonBagController.LeftPanel ~= SeasonBagCommon.LeftPanel.Stash then
    return
  end
  local Page = SeasonBagController:GetModel():GetPage(SeasonBagCommon.ContainerType.Stash, SeasonBagController.StashPageIndex)
  local Stash = self.Parts and self.Parts.CraftStash
  if Page and Page.bCanUnlock and Stash and Stash.OnUnlock then
    Stash:OnUnlock()
  end
end

function Component:OnGamepadOpenTemporary()
  if self.bClosing or IsValid(SeasonBagController.DetailView) then
    return
  end
  if SeasonBagController.LeftPanel ~= SeasonBagCommon.LeftPanel.None then
    if SeasonBagController.LeftPanel == SeasonBagCommon.LeftPanel.Craft and SeasonBagController.CraftType == SeasonBagCommon.CraftType.Sell then
      return
    end
    if SeasonBagController.RightPanel == SeasonBagCommon.RightPanel.Backpack then
      self:OnClickEquipping()
    else
      self:OnClickBackpack()
    end
    return
  end
  self:OnClickTemporary()
end

function Component:GetGamepadSortTarget()
  local Player = UE4.UGameplayStatics.GetPlayerController(self, 0)
  if SeasonBagController.LeftPanel == SeasonBagCommon.LeftPanel.Stash and self:PanelHasFocus(self.Parts and self.Parts.CraftStash, Player) then
    local PageIndex = SeasonBagController.StashPageIndex
    local Page = SeasonBagController:GetModel():GetPage(SeasonBagCommon.ContainerType.Stash, PageIndex)
    if Page and Page.bUnlocked then
      return SeasonBagCommon.ContainerType.Stash, PageIndex
    end
    return nil, nil
  end
  if SeasonBagController.RightPanel == SeasonBagCommon.RightPanel.Backpack then
    return SeasonBagCommon.ContainerType.Bag, SeasonBagController.BagPageIndex
  end
  return nil, nil
end

function Component:OnGamepadSort()
  if self.bClosing then
    return
  end
  local ContainerType, PageIndex = self:GetGamepadSortTarget()
  if ContainerType then
    self:ReportRequestResult(SeasonBagController:RequestSort(ContainerType, PageIndex))
  end
end

function Component:GetSortBottomKey()
  local Tab = self.TopTab or SeasonBagUI.Get(self, "Tab")
  local Index = self.SortBottomKeyIndex
  local Key = Index and IsValid(Tab) and Tab.BottomKeyWidget and Tab.BottomKeyWidget[Index] or nil
  return IsValid(Key) and Key or nil
end

function Component:OnSortLongPressStart()
  local Key = self:GetSortBottomKey()
  if not Key or not Key.OnButtonPressed then
    return
  end
  self.bSortLongPressing = true
  Key:OnButtonPressed(false, true, 0, self:GetLongPressAnimationTime(MenuKey))
end

function Component:OnSortLongPressCancel()
  if not self.bSortLongPressing then
    return
  end
  self.bSortLongPressing = nil
  local Key = self:GetSortBottomKey()
  if not Key then
    return
  end
  Key:OnButtonReleased()
  Key:StopAllAnimations()
  if Key.Normal then
    Key:PlayAnimation(Key.Normal)
  end
end

function Component:OnSortLongPressEnd()
  self:OnSortLongPressCancel()
  self:OnGamepadSort()
end

function Component:GetSwitchDetailsBottomKey()
  local Tab = self.TopTab or SeasonBagUI.Get(self, "Tab")
  if not IsValid(Tab) then
    return nil
  end
  local BottomKeyInfo = Tab.ConfigData and Tab.ConfigData.BottomKeyInfo
  local Index
  if type(BottomKeyInfo) == "table" then
    for CandidateIndex, Info in ipairs(BottomKeyInfo) do
      if Info and Info.BottomKeyId == "SwitchDetails" then
        Index = CandidateIndex
        break
      end
    end
  else
    Index = self.SwitchDetailsBottomKeyIndex
  end
  local Key = Index and Tab.BottomKeyWidget and Tab.BottomKeyWidget[Index] or nil
  return IsValid(Key) and Key or nil
end

function Component:OnSwitchDetailsLongPressStart()
  local MainTips = self:GetActiveFixedTips()
  local Key = self:GetSwitchDetailsBottomKey()
  if not (MainTips and MainTips.EnableComparisonSwitcher and Key) or not Key.OnButtonPressed then
    return
  end
  self.bSwitchDetailsLongPressing = true
  self.SwitchDetailsLongPressKey = Key
  Key:OnButtonPressed(false, true, 0, self:GetLongPressAnimationTime(Keys.DPadUp))
end

function Component:ResetSwitchDetailsLongPressKey()
  local Key = self.SwitchDetailsLongPressKey
  self.bSwitchDetailsLongPressing = nil
  self.SwitchDetailsLongPressKey = nil
  if not IsValid(Key) then
    return
  end
  if Key.OnButtonReleased then
    Key:OnButtonReleased()
  end
  if Key.StopAllAnimations then
    Key:StopAllAnimations()
  end
  if Key.Normal and Key.PlayAnimation then
    Key:PlayAnimation(Key.Normal)
  end
end

function Component:OnSwitchDetailsLongPressCancel()
  self.bFixedTipsComparisonDPadUpTracking = nil
  self:ResetSwitchDetailsLongPressKey()
end

function Component:OnSwitchDetailsLongPressEnd()
  local bWasLongPressing = self.bSwitchDetailsLongPressing == true
  local MainTips = self:GetActiveFixedTips()
  self:ResetSwitchDetailsLongPressKey()
  if bWasLongPressing and MainTips and MainTips.EnableComparisonSwitcher then
    MainTips:SwitchComparison()
  end
end

function Component:OnRemovedFromFocusPath(InFocusEvent)
  KeyInputComponent.OnRemovedFromFocusPath(self, InFocusEvent)
  if self.bFixedTipsComparisonDPadUpTracking then
    self.bFixedTipsComparisonDPadUpTracking = nil
    self:ResetSwitchDetailsLongPressKey()
  end
end

local function MaterialKeyWidget(View)
  local Button = SeasonBagUI.Get(View, "Btn_Material")
  return IsValid(Button) and Button.Key_GamePad or nil
end

local function IsMaterialLongPressBlocked(View)
  return SeasonBagController.LeftPanel == SeasonBagCommon.LeftPanel.Craft or View.bClosing or IsValid(SeasonBagController.DetailView) or IsValid(UIManager(View):GetUIObj("CommonDialog"))
end

function Component:BindFaceButtonLeftDefault()
  self:AddKeyClickEvent(Keys.FaceButtonLeft, self.OnGamepadFaceButtonLeftClick)
  self:AddLongPressEvent(Keys.FaceButtonLeft, Const.LongPressThreshold, self.OnMaterialLongPressStart, self.OnMaterialLongPressCancel, self.OnMaterialLongPressEnd)
end

function Component:OnGamepadFaceButtonLeftClick()
  if self.bSuppressFaceButtonLeftClick then
    self.bSuppressFaceButtonLeftClick = nil
    return
  end
  local MainTips = self:GetActiveFixedTips()
  if IsValid(MainTips) then
    local Avatar, ItemUid = MainTips:GetFavoriteTarget()
    if Avatar and nil ~= ItemUid then
      MainTips:OnToggleFavorite()
      return
    end
  end
  self:ToggleFocusedFavorite()
end

function Component:OnMaterialLongPressStart()
  if IsMaterialLongPressBlocked(self) then
    return
  end
  self.bMaterialLongPressing = true
  local KeyWidget = MaterialKeyWidget(self)
  if KeyWidget then
    KeyWidget:OnButtonPressed(false, true, 0, self:GetLongPressAnimationTime(Keys.FaceButtonLeft))
  end
end

function Component:OnMaterialLongPressCancel()
  if not self.bMaterialLongPressing then
    return
  end
  self.bMaterialLongPressing = nil
  local KeyWidget = MaterialKeyWidget(self)
  if not KeyWidget then
    return
  end
  KeyWidget:OnButtonReleased()
  KeyWidget:StopAllAnimations()
  if KeyWidget.Normal then
    KeyWidget:PlayAnimation(KeyWidget.Normal)
  end
end

function Component:OnMaterialLongPressEnd()
  self:OnMaterialLongPressCancel()
  if IsMaterialLongPressBlocked(self) then
    return
  end
  self:OnClickMaterial()
end

function Component:HandleBagGamepadKey(KeyName)
  if KeyName == Keys.FaceButtonRight then
    if UIManager(self):GetUIObj("CommonDialog") then
      return nil
    end
    self:NavigateBack()
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  if KeyName == Keys.LeftTriggerThreshold then
    self:CycleBagPage(-1)
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  if KeyName == Keys.RightTriggerThreshold then
    self:CycleBagPage(1)
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  if KeyName == Keys.FaceButtonLeft or KeyName == Keys.FaceButtonTop or KeyName == MenuKey then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  if KeyName == Keys.RightThumb then
    local Tab = self.TopTab or SeasonBagUI.Get(self, "Tab")
    local Focused = self:FindFocusedTipItem()
    local ResourceBar = IsValid(Tab) and Tab.WBP_Com_Tab_ResourceBar or nil
    if IsValid(Focused) and IsValid(ResourceBar) and ResourceBar.SetLastFocusWidget then
      ResourceBar:SetLastFocusWidget(Focused)
    end
    if IsValid(Tab) and Tab.Handle_KeyEventOnGamePad and Tab:Handle_KeyEventOnGamePad(KeyName) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
  end
  return nil
end

local function CanOpenItemTips(Widget)
  if not Widget or not Widget.Content then
    return false
  end
  local Slot = Widget.Content.SeasonBagSlot
  if Slot then
    if Slot.bEmpty or not Slot.bResolved then
      return false
    end
    return Slot.bEquip == true or Slot.ItemId ~= nil
  end
  return Widget.Content.BagTipsType
end

function Component:IsGamepadBagTipsEnabled()
  return self.bGamepadBagTipsEnabled == true
end

function Component:OnBagTipsItemFocusReceived(ItemIcon)
  local LastBagTipsFocusItem = self.BagTipsFocusItem
  self.BagTipsFocusItem = ItemIcon
  if not self:IsGamepadBagTipsEnabled() then
    if nil == LastBagTipsFocusItem and ItemIcon then
      self:UpdateBagBottomKeys()
    end
    return false
  end
  return self:SyncGamepadBagTips()
end

function Component:SyncGamepadBagTips()
  local ItemIcon = self.BagTipsFocusItem
  if not (IsValid(ItemIcon) and CanOpenItemTips(ItemIcon)) or ItemIcon.OpenItemMenu == nil then
    self:CloseBagTips()
    return false
  end
  if self:IsBagTipsShowing(ItemIcon) then
    return true
  end
  if self.bReturningBagTipsFocus and self:RetainReturningBagTips(ItemIcon) then
    return true
  end
  self:CloseBagTips()
  ItemIcon:OpenItemMenu()
  return self:IsBagTipsShowing(ItemIcon)
end

function Component:RetainReturningBagTips(ItemIcon)
  local Active = self.ActiveBagTips
  if not Active or Active.bEquipTips or Active.SourceItem ~= ItemIcon then
    return false
  end
  local MainTips = Active.MainTips
  local ItemAnchor = IsValid(MainTips) and MainTips.ItemDetailsMenuAnchor or nil
  if not IsValid(ItemAnchor) then
    return false
  end
  if not ItemAnchor:IsOpen() then
    ItemAnchor:Open(false)
  end
  return true
end

function Component:OnBagTipsItemFocusLost(ItemIcon)
  if self.BagTipsFocusItem == ItemIcon then
    self.BagTipsFocusItem = nil
    self:UpdateBagBottomKeys()
  end
end

function Component:IsFocusInStashOrNone()
  local Widget = self:FindFocusedTipItem()
  local Slot = Widget and Widget.Content and Widget.Content.SeasonBagSlot
  return not Slot or Slot.ContainerType == SeasonBagCommon.ContainerType.Stash
end

function Component:IsFocusInBagOrNone()
  local Widget = self:FindFocusedTipItem()
  local Slot = Widget and Widget.Content and Widget.Content.SeasonBagSlot
  return not Slot or Slot.ContainerType == SeasonBagCommon.ContainerType.Bag
end

function Component:FindFocusedTipItem()
  local Player = UE4.UGameplayStatics.GetPlayerController(self, 0)
  if not Player then
    return nil
  end
  for _, Widgets in ipairs(self:GetCellGroups()) do
    for _, Widget in pairs(Widgets) do
      if IsValid(Widget) and Widget:HasUserFocus(Player) then
        return Widget
      end
    end
  end
  return nil
end

function Component:GetCellGroups()
  local Groups = {
    self:GetEquipmentSlotWidgets(),
    self:GetEquippingSlotWidgets()
  }
  local BagList, StashList = self:GetBagList(), self:GetStashList()
  if IsValid(BagList) then
    Groups[#Groups + 1] = BagList:GetDisplayedEntryWidgets()
  end
  if IsValid(StashList) then
    Groups[#Groups + 1] = StashList:GetDisplayedEntryWidgets()
  end
  return Groups
end

function Component:UpdateBagBottomKeys()
  if not UIUtils.IsGamepadInput() then
    return
  end
  self:UpdateBottomKeyInfo()
end

local FocusBottomKeyIds = {
  "UnlockStash",
  "Tips",
  "SwitchDetails",
  "Favorite",
  "Accept",
  "Sort",
  "Close"
}
local FocusBottomKeyBuilders = {}

function FocusBottomKeyBuilders.UnlockStash(Owner)
  local Page = SeasonBagController:GetModel():GetPage(SeasonBagCommon.ContainerType.Stash, SeasonBagController.StashPageIndex)
  if not (SeasonBagController.LeftPanel == SeasonBagCommon.LeftPanel.Stash and Page) or not Page.bCanUnlock then
    return nil
  end
  return {
    GamePadInfoList = {
      {
        Type = "Img",
        ImgShortPath = UIConst.GamePadImgKey.FaceButtonTop
      }
    },
    Desc = GText("UI_SeasonBag_UnlockStash")
  }
end

function FocusBottomKeyBuilders.Tips(Owner)
  if Owner:IsGamepadBagTipsEnabled() then
    return {
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.LeftThumb
        }
      },
      Desc = GText("UI_Controller_HideDetails")
    }
  end
  if CanOpenItemTips(Owner.BagTipsFocusItem) then
    return {
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.LeftThumb
        }
      },
      Desc = GText("UI_Controller_CheckDetails")
    }
  end
  return nil
end

function FocusBottomKeyBuilders.SwitchDetails(Owner)
  local MainTips = Owner:IsGamepadBagTipsEnabled() and Owner:GetActiveFixedTips() or nil
  if not MainTips or not MainTips.EnableComparisonSwitcher then
    return nil
  end
  return {
    BottomKeyId = "SwitchDetails",
    GamePadInfoList = {
      {
        Type = "Img",
        ImgShortPath = UIConst.GamePadImgKey.DPadUp,
        bSpecialLongPress = true
      }
    },
    bLongPress = true,
    Desc = GText("UI_DNASeasonEquip_SwitchTip")
  }
end

function FocusBottomKeyBuilders.Favorite(Owner)
  local Widget = Owner.BagTipsFocusItem
  local Slot = Widget and Widget.Content and Widget.Content.SeasonBagSlot
  if not (Slot and Slot.bEquip) or not CanOpenItemTips(Widget) then
    return nil
  end
  return {
    GamePadInfoList = {
      {
        Type = "Img",
        ImgShortPath = UIConst.GamePadImgKey.FaceButtonLeft
      }
    },
    Desc = GText("UI_DNASeasonEquip_Lock"),
    KeyId = UIConst.GamePadImgKey.FaceButtonLeft
  }
end

function FocusBottomKeyBuilders.ClearRecycleInlay(Owner)
  if not Owner:GetFocusedRecycleInlay(true) then
    return nil
  end
  return {
    GamePadInfoList = {
      {
        Type = "Img",
        ImgShortPath = UIConst.GamePadImgKey.FaceButtonLeft
      }
    },
    Desc = GText("UI_WeaponStrength_Clear"),
    KeyId = UIConst.GamePadImgKey.FaceButtonLeft
  }
end

function FocusBottomKeyBuilders.Accept(Owner)
  local Widget = Owner.BagTipsFocusItem
  local Slot = Widget and Widget.Content and Widget.Content.SeasonBagSlot
  local Action = Slot and Owner:GetFocusedAction(Slot, Widget.Content.BagTipsType, Widget.Content.bShadow, Widget.Content.bSelectTag)
  if not Action then
    return nil
  end
  return {
    GamePadInfoList = {
      {
        Type = "Img",
        ImgShortPath = UIConst.GamePadImgKey.FaceButtonBottom
      }
    },
    Desc = GText(Action.TextId),
    KeyId = UIConst.GamePadImgKey.FaceButtonBottom
  }
end

function FocusBottomKeyBuilders.Sort(Owner)
  if not Owner:GetGamepadSortTarget() then
    return nil
  end
  return {
    GamePadInfoList = {
      {
        Type = "Img",
        ImgShortPath = UIConst.GamePadImgKey.SpecialRight,
        bSpecialLongPress = true
      }
    },
    bLongPress = true,
    Desc = GText("UI_SeasonBag_Sort")
  }
end

function FocusBottomKeyBuilders.Close(Owner)
  return {
    GamePadInfoList = {
      {
        Type = "Img",
        ImgShortPath = UIConst.GamePadImgKey.FaceButtonRight
      }
    },
    Desc = GText("UI_Controller_Close")
  }
end

function Component:ClearBottomKeysForResourceBar()
  local Tab = self.TopTab or SeasonBagUI.Get(self, "Tab")
  if IsValid(Tab) and Tab.UpdateBottomKeyInfo then
    Tab:UpdateBottomKeyInfo({
      FocusBottomKeyBuilders.Close(self)
    })
  end
end

function Component:GetSortBottomKeyInfo(KeysInfo)
  local SortIndex
  local Info = FocusBottomKeyBuilders.Sort(self)
  if Info then
    KeysInfo[#KeysInfo + 1] = Info
    SortIndex = #KeysInfo
  end
  self.SortBottomKeyIndex = SortIndex
  return KeysInfo
end

function Component:WriteFocusBottomKeyInfo(Tab)
  if self:IsItemTipsAccessFocused() then
    self.FocusBottomKeyInfo = nil
    self.SortBottomKeyIndex = nil
    Tab:UpdateBottomKeyInfo({
      FocusBottomKeyBuilders.Close(self)
    })
    return
  end
  local Current = self.FocusBottomKeyInfo
  local bSameLayout = nil ~= Current and nil ~= Tab.ConfigData and Tab.ConfigData.BottomKeyInfo == Current and nil ~= Tab.UpdateSingleBottomKeyInfo
  local KeysInfo, ChangedIndexes, SortIndex = {}, {}
  local bWriteAll = not bSameLayout
  for Index, Id in ipairs(FocusBottomKeyIds) do
    local Info = FocusBottomKeyBuilders[Id](self) or {}
    KeysInfo[Index] = Info
    if "Sort" == Id then
      SortIndex = Info.GamePadInfoList and Index or nil
    end
    if bSameLayout and not SeasonBagUI.DeepEqual(Info, Current[Index]) then
      if "Sort" == Id then
        bWriteAll = true
      else
        ChangedIndexes[#ChangedIndexes + 1] = Index
      end
    end
  end
  self.SortBottomKeyIndex = SortIndex
  if bWriteAll then
    self.FocusBottomKeyInfo = KeysInfo
    Tab:UpdateBottomKeyInfo(KeysInfo)
    return
  end
  for _, Index in ipairs(ChangedIndexes) do
    Tab:UpdateSingleBottomKeyInfo(Index, KeysInfo[Index])
  end
end

function Component:DisableGamepadBagTips(bRefreshKeys)
  if not self:IsGamepadBagTipsEnabled() then
    return false
  end
  self.bGamepadBagTipsEnabled = false
  if not self:CloseBagTips() and bRefreshKeys then
    self:UpdateBagBottomKeys()
  end
  return true
end

function Component:GetActiveItemDetails()
  local Active = self.ActiveBagTips
  if not Active or Active.bEquipTips then
    return nil
  end
  local Anchor = Active.MainTips
  local Details = IsValid(Anchor) and Anchor.CommonItemDetails or nil
  if not IsValid(Details) then
    return nil
  end
  return Details
end

function Component:IsItemTipsAccessFocused()
  local Details = self:GetActiveItemDetails()
  return nil ~= Details and Details.bFocusItem == true
end

function Component:FocusClosedBagTipsSource(Active)
  local Source = Active and Active.SourceItem
  if not IsValid(Source) then
    Source = self.BagTipsFocusItem
  end
  if IsValid(Source) and Source.SetFocus then
    Source:SetFocus()
  end
end

function Component:HandleItemTipsViewKey(KeyName)
  if KeyName ~= Keys.SpecialLeft or not UIUtils.IsGamepadInput() then
    return false
  end
  local Details = self:GetActiveItemDetails()
  if not (Details and Details.TryGoToFirstItem and Details.GetFirstJumpItem) or not Details:GetFirstJumpItem() then
    return false
  end
  return Details:TryGoToFirstItem() == true
end

function Component:HandleGamepadTipsBackKey(KeyName)
  if KeyName ~= Keys.FaceButtonRight or not UIUtils.IsGamepadInput() then
    return false
  end
  local Active = self.ActiveBagTips
  local Details = self:GetActiveItemDetails()
  if Details and Details.bFocusItem then
    Details.bFocusItem = false
    local GameInputSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
    if IsValid(GameInputSubsystem) then
      GameInputSubsystem:SetShowFocusedWidget(nil)
    end
    self.bReturningBagTipsFocus = true
    self:FocusClosedBagTipsSource(Active)
    local Source = Active and Active.SourceItem
    if not IsValid(Source) then
      Source = self.BagTipsFocusItem
    end
    self:RetainReturningBagTips(Source)
    self.bReturningBagTipsFocus = nil
    return true
  end
  if not Active then
    return false
  end
  local bClosed = self:DisableGamepadBagTips(true)
  if bClosed then
    self:FocusClosedBagTipsSource(Active)
  end
  return bClosed
end

function Component:ToggleFocusedItemTips()
  if self:DisableGamepadBagTips(true) then
    return true
  end
  self.bGamepadBagTipsEnabled = true
  if not self:OnBagTipsItemFocusReceived(self.BagTipsFocusItem) then
    self:UpdateBagBottomKeys()
  end
  return true
end

function Component:GetActiveFixedTips(Tips)
  local Active = self.ActiveBagTips
  local MainTips = Active and Active.bEquipTips and Active.MainTips or nil
  if not IsValid(MainTips) or Tips and MainTips ~= Tips then
    return nil
  end
  return MainTips
end

function Component:GetFixedTipsPresentation(Tips)
  if not self:GetActiveFixedTips(Tips) then
    return nil
  end
  local SourceItemWidget = Tips.Content.SourceItemWidget
  local SourceItemContent = SourceItemWidget and SourceItemWidget.Content or {}
  local Action = self:GetFocusedAction(Tips.Content.SeasonBagSlot, Tips.Content.BagTipsType, SourceItemContent.bShadow, SourceItemContent.bSelectTag)
  return {
    OperationText = GText(Action and Action.TextId or ""),
    bGamepad = UIUtils.IsGamepadInput()
  }
end

function Component:GetFixedTipsBottomKeyInfo(KeysInfo)
  for _, Id in ipairs({
    "Tips",
    "SwitchDetails",
    "Favorite",
    "ClearRecycleInlay",
    "Accept"
  }) do
    local Info = FocusBottomKeyBuilders[Id](self)
    if Info then
      KeysInfo[#KeysInfo + 1] = Info
    end
  end
  return KeysInfo
end

function Component:HandleFixedTipsPreviewKey(Geometry, InKeyEvent)
  if not UIUtils.IsGamepadInput() then
    return false
  end
  local Key = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local KeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(Key)
  if KeyName ~= Keys.DPadUp then
    return false
  end
  if self.bFixedTipsComparisonDPadUpTracking then
    return true
  end
  local MainTips = self:GetActiveFixedTips()
  if not MainTips or not MainTips.EnableComparisonSwitcher then
    return false
  end
  local InputEvent = UE4.UWidgetBlueprintLibrary.GetInputEventFromKeyEvent(InKeyEvent)
  if UE4.UKismetInputLibrary.InputEvent_IsRepeat(InputEvent) then
    return false
  end
  self.bFixedTipsComparisonDPadUpTracking = true
  if self.ProcessOnKeyDown then
    self:ProcessOnKeyDown(Geometry, InKeyEvent)
  end
  return true
end

function Component:HandleFixedTipsKeyDown(KeyName)
  local MainTips = self:GetActiveFixedTips()
  if not IsValid(MainTips) then
    return false
  end
  if not UIUtils.IsGamepadInput() and "LeftAlt" == KeyName and MainTips.EnableComparisonSwitcher then
    MainTips:SwitchComparison()
    return true
  end
  return false
end

function Component:HandleFixedTipsKeyUp(KeyName)
  if KeyName ~= Keys.DPadUp or not self.bFixedTipsComparisonDPadUpTracking then
    return false
  end
  self.bFixedTipsComparisonDPadUpTracking = nil
  return true
end

function Component:GetFocusedAction(Slot, BagTipsType, bShadow, bSelectTag)
  if not (not bShadow and Slot) or Slot.bEmpty or not Slot.bResolved then
    return nil
  end
  local Action = SeasonBagController:GetSlotAction(Slot.ContainerType, BagTipsType, bSelectTag, Slot.bEquip == true)
  local Page = SeasonBagController:GetModel():GetPage(SeasonBagCommon.ContainerType.Stash, SeasonBagController.StashPageIndex)
  if "Deposit" == Action and Page and not Page.bUnlocked then
    return nil
  end
  if "Equip" == Action then
    return {
      TextId = "UI_Armory_Weapon_Equipe"
    }
  end
  if "Unequip" == Action then
    return {
      TextId = "UI_Armory_Quick_Unequip"
    }
  end
  if "Withdraw" == Action then
    return {
      TextId = "UI_SeasonBag_Withdraw"
    }
  end
  if "Deposit" == Action then
    return {
      TextId = "UI_SeasonBag_Deposit"
    }
  end
  if "Select" == Action then
    return {
      TextId = "UI_SeasonBag_Select"
    }
  end
  if "Unselect" == Action then
    return {
      TextId = "UI_SeasonBag_Unselect"
    }
  end
  return nil
end

function Component:ConfirmFocusedItem()
  local Widget = self:FindFocusedTipItem()
  local Slot = Widget and Widget.Content and Widget.Content.SeasonBagSlot
  if not Slot then
    return false
  end
  local Action = self:GetFocusedAction(Slot, Widget.Content.BagTipsType, Widget.Content.bShadow, Widget.Content.bSelectTag)
  if Action then
    self:OnItemSecondaryAction(Slot)
  elseif SeasonBagController.LeftPanel == SeasonBagCommon.LeftPanel.Craft and not Slot.bEmpty and Slot.bResolved then
    self:OnItemSecondaryAction(Slot)
  end
  return true
end

function Component:ToggleFocusedFavorite()
  local Widget = self:FindFocusedTipItem()
  local Slot = Widget and Widget.Content and Widget.Content.SeasonBagSlot
  local Model = SeasonBagController:GetModel()
  if not Slot or not Model:IsSelectionValid(Slot) then
    return
  end
  local Info = Model:GetSlot(Slot.ContainerType, Slot.PageIndex, Slot.SlotIndex)
  if Info and Info.bEquip and not Info.bEmpty then
    self:ReportRequestResult(SeasonBagController:RequestSetFavorite(Slot, not Info.bLocked))
  end
end

function Component:GetFocusedRecycleInlay(bSelectedOnly)
  local State = SeasonBagController:GetState()
  if State.LeftPanel ~= SeasonBagCommon.LeftPanel.Craft or State.CraftType ~= SeasonBagCommon.CraftType.Sell or State.bBusy then
    return nil
  end
  local Widget = self:FindFocusedTipItem()
  local Content = Widget and Widget.Content
  local Slot = Content and Content.SeasonBagSlot
  if not (Content and Content.bRecycleInlay) or Widget.NotInteractive or not Slot then
    return nil
  end
  if bSelectedOnly and ((State.RecycleCounts or {})[Slot.ItemUid] or 0) <= 0 then
    return nil
  end
  return Widget
end

function Component:ClearRecycleAcceptRepeat()
  self.RecycleAcceptRepeat = nil
end

function Component:ClearFocusedRecycleInlay()
  local Widget = self:GetFocusedRecycleInlay(true)
  if not Widget then
    return false
  end
  self:ClearRecycleAcceptRepeat()
  SeasonBagUI.OnRecycleMinus(Widget)
  return true
end

function Component:HandleBagPreviewKey(Event)
  local Name = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(Event))
  if Name == Keys.FaceButtonBottom then
    local Inlay = self:GetFocusedRecycleInlay()
    if SeasonBagUI.IsRepeatKey(Event) then
      local Accept = self.RecycleAcceptRepeat
      local Content = Inlay and Inlay.Content
      if Accept and Accept.Widget == Inlay and Accept.Content == Content and Content.SeasonBagSlot.ItemUid == Accept.ItemUid then
        return self:ConfirmFocusedItem()
      end
      self:ClearRecycleAcceptRepeat()
      return self:FindFocusedTipItem() ~= nil
    end
    self:ClearRecycleAcceptRepeat()
    if Inlay then
      self.RecycleAcceptRepeat = {
        Widget = Inlay,
        Content = Inlay.Content,
        ItemUid = Inlay.Content.SeasonBagSlot.ItemUid
      }
    end
    return self:ConfirmFocusedItem()
  end
  if SeasonBagController.LeftPanel ~= SeasonBagCommon.LeftPanel.Stash then
    return false
  end
  if Name == Keys.DPadUp then
    self:CycleStashPage(-1)
    return true
  end
  if Name == Keys.DPadDown then
    self:CycleStashPage(1)
    return true
  end
  return false
end

function Component:CycleStashPage(Direction)
  local Pages = SeasonBagController:GetModel():GetPages(SeasonBagCommon.ContainerType.Stash)
  local Count = #Pages
  if 0 == Count then
    return
  end
  local Current = 1
  for Index, Page in ipairs(Pages) do
    if Page.PageIndex == SeasonBagController.StashPageIndex then
      Current = Index
      break
    end
  end
  local Target
  for Step = 1, Count do
    local Index = (Current - 1 + Direction * Step) % Count + 1
    local Page = Pages[Index]
    if Page and (Page.bUnlocked or Page.bCanUnlock) then
      Target = Page
      break
    end
  end
  if not Target or Target.PageIndex == SeasonBagController.StashPageIndex then
    return
  end
  self:ReportRequestResult(SeasonBagController:SelectPage(SeasonBagCommon.ContainerType.Stash, Target.PageIndex))
end

function Component:CaptureNavState()
  return {
    LeftPanel = SeasonBagController.LeftPanel,
    RightPanel = SeasonBagController.RightPanel,
    BagPageIndex = SeasonBagController.BagPageIndex,
    StashPageIndex = SeasonBagController.StashPageIndex
  }
end

function Component:OnBagGamepadStateChanged()
  local Previous = self.LastNavState or self:CaptureNavState()
  local Current = self:CaptureNavState()
  self.LastNavState = Current
  local LeftPanel = Current.LeftPanel
  local PreviousLeftPanel = Previous.LeftPanel
  local PreviousRightPanel = Previous.RightPanel
  local bRightPanelChanged = PreviousRightPanel ~= Current.RightPanel
  local bCloseLeft = (PreviousLeftPanel == SeasonBagCommon.LeftPanel.Stash or PreviousLeftPanel == SeasonBagCommon.LeftPanel.Craft) and LeftPanel == SeasonBagCommon.LeftPanel.None
  local bOpenedStash = LeftPanel == SeasonBagCommon.LeftPanel.Stash and PreviousLeftPanel ~= SeasonBagCommon.LeftPanel.Stash
  local bStashPageChanged = LeftPanel == SeasonBagCommon.LeftPanel.Stash and PreviousLeftPanel == SeasonBagCommon.LeftPanel.Stash and Previous.StashPageIndex ~= Current.StashPageIndex
  local bBagPageChanged = Previous.BagPageIndex ~= Current.BagPageIndex
  local Page = SeasonBagController:GetModel():GetPage(SeasonBagCommon.ContainerType.Stash, SeasonBagController.StashPageIndex)
  if bOpenedStash and Page and Page.bUnlocked then
    self:FocusStashFirstSlot()
  elseif (bOpenedStash or bStashPageChanged) and Page and Page.bCanUnlock and UIUtils.IsGamepadInput() and self:IsFocusInStashOrNone() then
    self:FocusRightPanelFirst()
  elseif bStashPageChanged and Page and Page.bUnlocked and UIUtils.IsGamepadInput() and self:IsFocusInStashOrNone() then
    self:RefreshFocusedCellIn(SeasonBagCommon.ContainerType.Stash, self:GetStashList())
  elseif bCloseLeft and UIUtils.IsGamepadInput() and SeasonBagController.RightPanel == SeasonBagCommon.RightPanel.Backpack and not self:IsFocusInBagSide() then
    self:FocusBagListIndex(0)
  elseif bRightPanelChanged and UIUtils.IsGamepadInput() and self:IsFocusInRightPanel(PreviousRightPanel) then
    self:FocusRightPanelFirst()
  end
  if bBagPageChanged and UIUtils.IsGamepadInput() and SeasonBagController.RightPanel == SeasonBagCommon.RightPanel.Backpack and self:IsFocusInBagOrNone() then
    self:RefreshFocusedCellIn(SeasonBagCommon.ContainerType.Bag, self:GetBagList())
  end
  self:UpdateBagBottomKeys()
end

function Component:RefreshFocusedCellIn(ContainerType, List)
  local Widget = self:FindFocusedTipItem()
  local Slot = Widget and Widget.Content and Widget.Content.SeasonBagSlot
  if Slot and Slot.ContainerType == ContainerType then
    self:FocusCell(Widget)
  elseif not Slot and not self:HasFocusedDescendants() then
    self:FocusListIndex(List, 0)
  end
end

function Component:FocusStashFirstSlot()
  self:FocusWhenPanelShown(self.Parts and self.Parts.CraftStash, function()
    return SeasonBagController.LeftPanel == SeasonBagCommon.LeftPanel.Stash
  end, function()
    self:FocusListIndex(self:GetStashList(), 0)
  end)
end

function Component:FocusWhenPanelShown(Panel, Condition, FocusFunc)
  if IsValid(Panel) and not Panel:IsVisible() then
    self.PendingPanelFocus = {
      Panel = Panel,
      Condition = Condition,
      FocusFunc = FocusFunc
    }
    return
  end
  self.PendingPanelFocus = nil
  FocusFunc()
end

function Component:OnFocusPanelVisibilityChanged(InVisibility)
  if not self.PendingPanelFocus then
    return
  end
  self:AddDelayFrameFunc(function()
    if IsValid(self) then
      self:ApplyPendingPanelFocus()
    end
  end, 1, "SeasonBagPanelFocus")
end

function Component:ApplyPendingPanelFocus()
  local Pending = self.PendingPanelFocus
  if not (Pending and IsValid(Pending.Panel)) or not Pending.Panel:IsVisible() then
    return
  end
  self.PendingPanelFocus = nil
  if not (not self.bClosing and UIUtils.IsGamepadInput()) or not Pending.Condition() then
    return
  end
  Pending.FocusFunc()
end

function Component:IsFocusInRightPanel(RightPanel)
  local Parts = self.Parts or {}
  local Panel = RightPanel == SeasonBagCommon.RightPanel.Equipping and Parts.Equipping or Parts.Backpack
  return self:PanelHasFocus(Panel, UE4.UGameplayStatics.GetPlayerController(self, 0))
end

function Component:IsFocusInBagSide()
  local Player = UE4.UGameplayStatics.GetPlayerController(self, 0)
  return self:PanelHasFocus(self.Parts and self.Parts.Backpack, Player) or self:PanelHasFocus(self.Parts and self.Parts.EquipmentPanel, Player)
end

function Component:OnStashNavigateRight()
  if not IsValid(self) or SeasonBagController.LeftPanel ~= SeasonBagCommon.LeftPanel.Stash then
    return nil
  end
  return self:GetRightPanelFirstTarget()
end

function Component:GetRightPanelFirstTarget()
  if SeasonBagController.RightPanel == SeasonBagCommon.RightPanel.Equipping then
    return self:GetEquippingSlotWidgets()[1]
  end
  return self:ResolveListIndexTarget(self:GetBagList(), 0)
end

function Component:FocusRightPanelFirst()
  if SeasonBagController.RightPanel ~= SeasonBagCommon.RightPanel.Equipping then
    self:FocusBagListIndex(0)
    return
  end
  self:FocusWhenPanelShown(self.Parts and self.Parts.Equipping, function()
    return SeasonBagController.RightPanel == SeasonBagCommon.RightPanel.Equipping
  end, function()
    local Widget = self:GetRightPanelFirstTarget()
    if IsValid(Widget) then
      Widget:SetFocus()
    end
  end)
end

function Component:GetStashTopRightTarget()
  local List = self:GetStashList()
  if not IsValid(List) or List:GetNumItems() <= 0 then
    return nil
  end
  return self:ResolveListIndexTarget(List, math.min(self:GetListColumns(List), List:GetNumItems()) - 1)
end

function Component:FocusCell(Entry)
  local Player = UE4.UGameplayStatics.GetPlayerController(self, 0)
  if Player and Entry:HasUserFocus(Player) then
    self:OnCellFocused(Entry)
    return
  end
  Entry:SetFocus()
end

function Component:ResolveListIndexTarget(List, Index)
  if not IsValid(List) or List:GetNumItems() <= 0 then
    return nil
  end
  if Index < 0 or Index >= List:GetNumItems() then
    Index = 0
  end
  local Item = List:GetItemAt(Index)
  List:BP_SetSelectedItem(Item)
  local Entry = UE4.URuntimeCommonFunctionLibrary.GetEntryWidgetFromItem(List, Index)
  if IsValid(Entry) and SeasonBagUI.EntryFullyInList(List, Entry) then
    return Entry
  end
  List:BP_ScrollItemIntoView(Item)
  Entry = UE4.URuntimeCommonFunctionLibrary.GetEntryWidgetFromItem(List, Index)
  if IsValid(Entry) then
    return Entry
  end
  Item.bPendingFocus = true
  return List
end

function Component:FocusListIndex(List, Index)
  local Target = self:ResolveListIndexTarget(List, Index)
  if IsValid(Target) and Target ~= List then
    self:FocusCell(Target)
  end
end

function Component:GetListColumns(List)
  local EntryWidth = List:GetEntryWidth()
  local Width = UE4.USlateBlueprintLibrary.GetLocalSize(List:GetCachedGeometry()).X - (List.ScrollBarDesireSize or 0)
  if not EntryWidth or EntryWidth <= 0 or Width <= 0 then
    return 1
  end
  return math.max(1, math.floor(Width / EntryWidth))
end

function Component:GetEquipmentSlotWidgets()
  local Panel = self.Parts and self.Parts.EquipmentPanel
  return IsValid(Panel) and Panel:GetSlotWidgets() or {}
end

function Component:GetEquippingSlotWidgets()
  local Panel = self.Parts and self.Parts.Equipping
  return IsValid(Panel) and Panel:GetSlotWidgets() or {}
end

function Component:GetStashList()
  local Cache = self.Parts and self.Parts.CraftStash and self.Parts.CraftStash.Cache
  return Cache and Cache.List or nil
end

function Component:GetBagList()
  local Cache = self.Parts and self.Parts.Backpack and self.Parts.Backpack.Cache
  return Cache and Cache.List or nil
end

function Component:FocusBagGamepadSlot()
  if self:FindFocusedTipItem() then
    return
  end
  local Selection = SeasonBagController.Selection
  if Selection and Selection.ContainerType == SeasonBagCommon.ContainerType.Equip then
    self:FocusEquipmentSlot(Selection)
    return
  end
  self:FocusBagListIndex(self:FindBagListIndex(Selection))
end

function Component:FocusEquipmentSlot(Slot)
  local Widgets = self:GetEquipmentSlotWidgets()
  local Target = Widgets[1]
  for _, Widget in ipairs(Widgets) do
    if SameSlot(Widget.Content and Widget.Content.SeasonBagSlot, Slot) then
      Target = Widget
      break
    end
  end
  if IsValid(Target) then
    Target:SetFocus()
  end
end

function Component:FindBagListIndex(Selection)
  local List = self:GetBagList()
  if not (IsValid(List) and Selection) or Selection.ContainerType ~= SeasonBagCommon.ContainerType.Bag then
    return 0
  end
  for Index = 0, List:GetNumItems() - 1 do
    local Item = List:GetItemAt(Index)
    if SameSlot(Item and Item.SeasonBagSlot, Selection) then
      return Index
    end
  end
  return 0
end

function Component:PanelHasFocus(Panel, Player)
  if not (IsValid(Panel) and Player) or not Panel.HasUserFocusedDescendants then
    return false
  end
  return Panel:HasUserFocusedDescendants(Player)
end

function Component:FocusBagListIndex(Index)
  self:FocusWhenPanelShown(self.Parts and self.Parts.Backpack, function()
    return SeasonBagController.RightPanel == SeasonBagCommon.RightPanel.Backpack
  end, function()
    self:FocusListIndex(self:GetBagList(), Index)
  end)
end

function Component:SetupBagNavigation()
  local BagList = self:GetBagList()
  if IsValid(BagList) then
    BagList:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Stop)
  end
  local StashList = self:GetStashList()
  if IsValid(StashList) then
    StashList:SetNavigationRuleCustom(EUINavigation.Right, {
      self,
      self.OnStashNavigateRight
    })
  end
  local Panel = self.Parts and self.Parts.EquipmentPanel
  if IsValid(Panel) then
    Panel:BindRightNavigationRuleCustom(self, self.GetBagLeftColumnTarget)
  end
end

function Component:GetBagLeftColumnTarget(Row)
  local List = self:GetBagList()
  if not IsValid(List) then
    return nil
  end
  return self:ResolveListIndexTarget(List, (Row - 1) * self:GetListColumns(List))
end

function Component:GetNearestEquipmentTarget()
  local Widgets = self:GetEquipmentSlotWidgets()
  local From = self:FindFocusedTipItem()
  if not IsValid(From) then
    return Widgets[1]
  end
  local FromX, FromY = WidgetCenter(From)
  local Best, BestDistance = Widgets[1]
  for _, Widget in ipairs(Widgets) do
    local X, Y = WidgetCenter(Widget)
    local Distance = (X - FromX) * (X - FromX) + (Y - FromY) * (Y - FromY)
    if not BestDistance or BestDistance > Distance then
      Best, BestDistance = Widget, Distance
    end
  end
  return Best
end

return Component
