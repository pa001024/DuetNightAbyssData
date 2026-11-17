require("UnLua")
local Menu_Portrait_List_PC_C = Class({
  "BluePrints.UI.UI_PC.Common.Common_Dialog.Common_Dialog_ContentBase"
})

function Menu_Portrait_List_PC_C:Initialize(Initializer)
  self.Super.Initialize(self)
  self.CurPortraitPath = nil
  self.OwnedHeadFrameIds = {}
  self.DueTimeFrameId = nil
end

function Menu_Portrait_List_PC_C:InitContent(Params, PopupData, Owner)
  self:BindDialogEvent(DialogEvent.OnTitleTabSelected, self.OnTabSelected)
  self.BtnText.AudioEventPath = "event:/ui/common/click_btn_confirm"
  self.BtnText.Button_Area.OnClicked:Add(self, self.ConfirmChange)
  self.IsHeadFrame = false
  self.BtnText:SetText(GText("UI_HeadFrame_Change"))
  self.Text_Btn:SetText(GText("UI_HeadFrame_Wearing"))
  self.Com_Hint.WidgetSwitcher_State:SetActiveWidgetIndex(2)
  self:SetCurPortrait()
  self.SelectId = self.HeadIconId
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    self.Text_Tips:SetText(string.format(GText("UI_HeadFrame_Own"), self:GetCount(Avatar.HeadIconList)))
  end
  self.Text_Empty:SetText(GText("UI_HeadFrame_None"))
  self:PlayAnimation(self.In)
  self:InitPortrait()
  EventManager:AddEvent(EventID.OnHeadFrameDataChanged, self, self.OnHeadFrameDataChanged)
  self.List_Item:SetFocus()
  local PlayerController = UE4.UGameplayStatics.GetPlayerController(self, 0)
  self.GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(PlayerController)
  if Params.TabConfigData.FreshCallback ~= nil then
    self._FreshCallback = Params.TabConfigData.FreshCallback
  end
  local GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
  if IsValid(GameInputModeSubsystem) then
    GameInputModeSubsystem.OnInputMethodChanged:Add(self, self.RefreshOpInfoByInputDevice)
    if GameInputModeSubsystem:GetCurrentInputType() == ECommonInputType.Gamepad then
      self:RefreshScrollBoxGamepadView()
    else
      self:RefreshScrollBoxKeyboardView()
    end
  end
end

function Menu_Portrait_List_PC_C:RefreshScrollBoxGamepadView()
  if self.Scroll_Box then
    self.Scroll_Box:SetControlScrollbarInside(false)
    self.Scroll_Box:SetScrollBarVisibility(ESlateVisibility.Visible)
    self:AddTimer(0.1, function()
      local ScrollBoxOffsetEnd = self.Scroll_Box:GetScrollOffsetOfEnd()
      if ScrollBoxOffsetEnd > 0 then
        self:ShowGamepadScrollBtn(true)
      else
        self:ShowGamepadScrollBtn(false)
      end
    end)
  end
end

function Menu_Portrait_List_PC_C:RefreshScrollBoxKeyboardView()
  if self.Scroll_Box then
    self.Scroll_Box:SetScrollBarVisibility(ESlateVisibility.Collapsed)
    self.Scroll_Box:SetControlScrollbarInside(true)
  end
end

function Menu_Portrait_List_PC_C:GetCount(Table)
  local Count = 0
  if not Table then
    return Count
  end
  for index, value in pairs(Table) do
    Count = Count + 1
  end
  return Count
end

function Menu_Portrait_List_PC_C:OnTabSelected(TabWidget)
  self.IsHeadFrame = 2 == TabWidget.Idx
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    if self.IsHeadFrame then
      self.SelectId = Avatar:GetWornHeadFrameId()
    else
      self.SelectId = Avatar.HeadIconId
    end
  end
  self:Refresh()
  self:SetCurPortrait()
end

function Menu_Portrait_List_PC_C:Refresh()
  if self.IsHeadFrame then
    if not self.FilledHeadFrame then
      local NumCount = self.List_Item_Frame:GetNumItems()
      self:FillEmpty(self.List_Item_Frame, NumCount)
      self.FilledHeadFrame = true
    end
    self.WidgetSwitcher_List:SetActiveWidgetIndex(1)
    self.List_Item_Frame:SetFocus()
    local AllItemCount = self.List_Item_Frame:GetNumItems()
    if 1 == AllItemCount then
      self.List_Item_Frame:SetIsShowNavigateGuide(false)
    else
      self.List_Item_Frame:SetIsShowNavigateGuide(true)
    end
    self.List_Item_Frame:SetFocus()
    self.GameInputModeSubsystem:UpdateCurrentFocusWidgetPos()
    for i = 0, AllItemCount - 1 do
      local Item = self.List_Item_Frame:GetItemAt(i)
      if Item.PortraitId == self.SelectId then
        self.List_Item_Frame:ScrollIndexIntoView(i)
        self:AddTimer(0.1, function()
          if IsValid(Item) and IsValid(Item.SelfWidget) then
            Item.SelfWidget:SetGamePadFocus()
          end
        end, false, 0, "HeadFrameRefreshFocus", true)
        self:RefreshItemClick(Item)
      end
    end
  else
    self.WidgetSwitcher_List:SetActiveWidgetIndex(0)
    self.List_Item:SetFocus()
    local AllItemCount = self.List_Item:GetNumItems()
    for i = 0, AllItemCount - 1 do
      local Item = self.List_Item:GetItemAt(i)
      if Item.PortraitId == self.SelectId then
        self:RefreshItemClick(Item)
      end
    end
  end
  self.Switcher_Btn:SetActiveWidgetIndex(1)
  local Avatar = GWorld:GetAvatar()
  if self.IsHeadFrame then
    if Avatar and Avatar.HeadFrameList then
      local Find = false
      for _, value in pairs(Avatar.HeadFrameList) do
        Find = true
      end
      self.Text_Tips:SetText(string.format(GText("UI_HeadFrame_Own"), self:GetCount(Avatar.HeadFrameList)))
    end
  else
    self.Switcher_Dialog:SetActiveWidgetIndex(0)
    if Avatar then
      self.Text_Tips:SetText(string.format(GText("UI_HeadFrame_Own"), self:GetCount(Avatar.HeadIconList)))
    end
  end
end

function Menu_Portrait_List_PC_C:SetCurPortrait()
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    self.HeadFrameId = Avatar:GetWornHeadFrameId()
    if self.HeadFrameId then
      self:SetHeadFrameInfo(self.HeadFrameId)
    end
    self.HeadIconId = Avatar.HeadIconId
    if self.HeadIconId then
      self:SetPortraitInfo(self.HeadIconId)
    end
  end
end

function Menu_Portrait_List_PC_C:RefreshHeadFrameImage(FrameId)
  FrameId = FrameId or -1
  local Data = DataMgr.HeadFrame[FrameId]
  local IsDynamic = Data and Data.DynamicPath
  if IsDynamic then
    self.DynamicFrame:SetVisibility(UIConst.VisibilityOp.Visible)
    self.Head_Frame:SetVisibility(UIConst.VisibilityOp.Collapsed)
    local DynamicWidget = UIManager(self):CreateWidget(Data.DynamicPath, true)
    if DynamicWidget then
      self.DynamicFrame:SetContent(DynamicWidget)
    end
  else
    self.DynamicFrame:SetVisibility(UIConst.VisibilityOp.Collapsed)
    if -1 == FrameId then
      self.Head_Frame:SetVisibility(UIConst.VisibilityOp.Collapsed)
    else
      local ImageResource = LoadObject(Data.SmallIcon)
      if nil ~= ImageResource then
        self.Head_Frame:SetBrushResourceObject(ImageResource)
      end
      self.Head_Frame:SetVisibility(UIConst.VisibilityOp.Visible)
    end
  end
end

function Menu_Portrait_List_PC_C:SetHeadFrameInfo(Id)
  self:RefreshHeadFrameImage(Id)
  local bIsShowScrollBox = false
  if -1 == Id then
    self.Text_RoleName:SetText(GText("UI_HeadFrame_Empty"))
  elseif self.IsHeadFrame then
    local PortraitConfigData = DataMgr.HeadFrame[Id]
    local Name = GText(PortraitConfigData.Name)
    self.Text_RoleName:SetText(Name)
    local DesText = PortraitConfigData.Des
    if DesText then
      bIsShowScrollBox = true
      self.Text_Unlock:SetText(GText(DesText))
    end
  end
  if bIsShowScrollBox then
    self.Scroll_Box:SetScrollOffset(0)
    self.Scroll_Box:SetVisibility(UIConst.VisibilityOp.Visible)
    local GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
    if IsValid(GameInputModeSubsystem) then
      if GameInputModeSubsystem:GetCurrentInputType() == ECommonInputType.Gamepad then
        self:RefreshScrollBoxGamepadView()
      else
        self:RefreshScrollBoxKeyboardView()
      end
    end
  else
    self.Scroll_Box:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  self:RefreshDueTime(Id)
end

function Menu_Portrait_List_PC_C:RefreshDueTime(FrameId)
  if not IsValid(self) then
    return
  end
  if not IsValid(self.Panel_DueTime) then
    self:StopHeadFrameDueTime()
    return
  end
  local Avatar = GWorld:GetAvatar()
  local ExpireTime
  if self.IsHeadFrame and Avatar then
    ExpireTime = Avatar:GetHeadFrameExpireTime(FrameId)
  end
  if not ExpireTime then
    self:StopHeadFrameDueTime()
    self.Panel_DueTime:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  local RemainTimeDict, TimeCount = UIUtils.GetLeftTimeStrStyle2(ExpireTime, TimeUtils.NowTime())
  if not TimeCount or TimeCount <= 0 then
    self:StopHeadFrameDueTime()
    self.Panel_DueTime:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  self.DueTimeFrameId = FrameId
  self.Panel_DueTime:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self:StartHeadFrameDueTime()
  if not IsValid(self.Time_Due) then
    return
  end
  local TimeTitle = self.Time_Due.Text_TimeTitle
  local TimeDesc = self.Time_Due.Text_TimeDesc
  if IsValid(TimeTitle) then
    TimeTitle:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if IsValid(TimeDesc) then
    TimeDesc:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  self.Time_Due:SetTimeText(nil, RemainTimeDict)
end

function Menu_Portrait_List_PC_C:StartHeadFrameDueTime()
  if self:IsExistTimer("HeadFrameDueTime") then
    return
  end
  self:AddTimer(1, self.OnHeadFrameDueTimeTick, true, 0, "HeadFrameDueTime", true)
end

function Menu_Portrait_List_PC_C:StopHeadFrameDueTime()
  self.DueTimeFrameId = nil
  self:RemoveTimer("HeadFrameDueTime")
end

function Menu_Portrait_List_PC_C:OnHeadFrameDueTimeTick()
  if not IsValid(self) then
    return
  end
  local FrameId = self.DueTimeFrameId
  if not FrameId then
    self:StopHeadFrameDueTime()
    return
  end
  self:RefreshDueTime(FrameId)
end

function Menu_Portrait_List_PC_C:SetPortraitInfo(Id, IsDynamic)
  local IsDynamic = false
  local Data = DataMgr.HeadSculpture[Id]
  if Data and Data.DynamicPath then
    IsDynamic = true
  end
  local Name = GText(DataMgr.HeadSculpture[Id].Name)
  if IsDynamic then
    self.DynamicHead:SetVisibility(UIConst.VisibilityOp.Visible)
    self.Icon_Head:SetVisibility(UIConst.VisibilityOp.Collapsed)
    local Data = DataMgr.HeadSculpture[Id]
    if Data and Data.DynamicPath then
      local Widget = UIManager(self):CreateWidget(Data.DynamicPath)
      if Widget then
        self.DynamicHead:SetContent(Widget)
      end
    end
  else
    self.Icon_Head:SetVisibility(UIConst.VisibilityOp.Visible)
    self.DynamicHead:SetVisibility(UIConst.VisibilityOp.Collapsed)
    local Path = DataMgr.HeadSculpture[Id].HeadPath
    local ImageResource = LoadObject(Path)
    if nil ~= ImageResource then
      local NpcMaterial = self.Icon_Head:GetDynamicMaterial()
      NpcMaterial:SetTextureParameterValue("IconMap", ImageResource)
    end
  end
  if not self.IsHeadFrame then
    self.Text_RoleName:SetText(Name)
  end
end

function Menu_Portrait_List_PC_C:SetItemSelect(PreId)
  local UsedList = self.List_Item
  if self.IsHeadFrame then
    UsedList = self.List_Item_Frame
  end
  local AllItemCount = UsedList:GetNumItems()
  for i = 0, AllItemCount - 1 do
    local Item = UsedList:GetItemAt(i)
    if Item.PortraitId == self.SelectId then
      if Item.SelfWidget and not Item.SelfWidget.Content.IsLocked then
        Item.SelfWidget:PlayAnimation(Item.SelfWidget.Select)
      end
    elseif Item.PortraitId == PreId then
      Item.SelfWidget:PlayAnimation(Item.SelfWidget.UnSelect)
      Item.SelfWidget:PlayAnimation(Item.SelfWidget.Normal)
      if Item.SelfWidget and not Item.SelfWidget.Content.IsLocked then
        Item.SelfWidget:PlayAnimation(Item.SelfWidget.UnSelect_Normal)
      end
    end
  end
end

function Menu_Portrait_List_PC_C:TrySetHeadFrame(...)
  if self.SelectId then
    self:SetHeadFrameInfo(self.SelectId)
    UIUtils.TrySubReddotCacheDetailNumber(self.SelectId, "PortraitFrame")
  end
end

function Menu_Portrait_List_PC_C:TrySetPortrait()
  if self.SelectId then
    self:SetPortraitInfo(self.SelectId)
    UIUtils.TrySubReddotCacheDetailNumber(self.SelectId, "Portrait")
  end
end

function Menu_Portrait_List_PC_C:OnListItemClicked(Content)
  self.PortraitPath = Content.PortraitPath
  self.SelectId = Content.PortraitId
  if not Content.IsHeadFrame then
    self:TrySetPortrait()
    AudioManager(self):PlayUISound(nil, "event:/ui/common/click_btn_confirm", nil, nil)
  else
    self:TrySetHeadFrame()
    AudioManager(self):PlayUISound(nil, "event:/ui/common/click_level_03", nil, nil)
  end
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    if not (self.SelectId ~= Avatar.HeadIconId or Content.IsHeadFrame) or self.SelectId == Avatar.HeadFrameId and Content.IsHeadFrame then
      self.Switcher_Btn:SetActiveWidgetIndex(1)
    elseif Content.IsLocked then
      self.Switcher_Btn:SetActiveWidgetIndex(2)
      self.Com_Hint.Text_Hint_Locked:SetText(Content.AccessText)
    else
      self.Switcher_Btn:SetActiveWidgetIndex(0)
    end
  end
  self:RefreshItemClick(Content)
  Content.SelfWidget:StopAllAnimations()
  if not Content.IsLocked then
    Content.SelfWidget:PlayAnimation(Content.SelfWidget.Click)
  else
    Content.SelfWidget:PlayAnimation(Content.SelfWidget.HaveNot_Click)
  end
  self:RefreshListSelectMarks()
end

function Menu_Portrait_List_PC_C:RefreshListSelectMarks()
  local UsedList = self.List_Item
  if self.IsHeadFrame then
    UsedList = self.List_Item_Frame
  end
  if not UsedList then
    return
  end
  local Count = UsedList:GetNumItems()
  for Index = 0, Count - 1 do
    local Item = UsedList:GetItemAt(Index)
    if Item and Item.SelfWidget and IsValid(Item.SelfWidget) then
      Item.SelfWidget:RefreshWornAndPreviewMark(Item.PortraitId)
    end
  end
end

function Menu_Portrait_List_PC_C:ConfirmChange()
  local Avatar = GWorld:GetAvatar()
  local PreId
  if Avatar then
    local MenuWorld = UIManager(self):GetUIObj(UIConst.MenuWorld)
    if self.IsHeadFrame then
      PreId = Avatar.HeadFrameId
      Avatar:SetAvatarHeadFrame(self.SelectId, function(Ret)
        if Ret then
          UIManager(self):ShowUITip("CommonToastMain", GText("UI_Change_Success"))
          self:SetCurPortrait()
          self:SetItemSelect(PreId)
          MenuWorld:SetPlayerInfo()
        end
      end)
    else
      PreId = Avatar.HeadIconId
      local MenuWorld = UIManager(self):GetUIObj(UIConst.MenuWorld)
      Avatar:SetAvatarHeadIcon(self.SelectId, function(Ret)
        if Ret then
          UIManager(self):ShowUITip("CommonToastMain", GText("UI_Change_Success"))
          self:SetCurPortrait()
          self:SetItemSelect(PreId)
          MenuWorld:SetPlayerInfo()
        end
      end)
    end
    MenuWorld:SetPlayerInfo()
  end
  if self._FreshCallback then
    if self.IsHeadFrame then
      self._FreshCallback(true, self.SelectId)
    else
      self._FreshCallback(false, self.SelectId)
    end
  end
  self.Switcher_Btn:SetActiveWidgetIndex(1)
end

function Menu_Portrait_List_PC_C:ClickConfirmChangePortrait()
end

function Menu_Portrait_List_PC_C:RefreshItemClick(Content)
  local UsedList = self.List_Item
  if self.IsHeadFrame then
    UsedList = self.List_Item_Frame
  end
  local AllItemCount = UsedList:GetNumItems()
  for i = 0, AllItemCount - 1 do
    local Item = UsedList:GetItemAt(i)
    if Item.SelfWidget and Item.SelfWidget.IsSelect and Item.SelfWidget ~= Content.SelfWidget and Item.SelfWidget then
      if Item.SelfWidget.Content.IsLocked then
        Item.SelfWidget:PlayAnimation(Item.SelfWidget.HaveNot_Normal)
      else
        Item.SelfWidget:PlayAnimation(Item.SelfWidget.Normal)
      end
      Item.SelfWidget.IsSelect = false
    end
  end
end

function Menu_Portrait_List_PC_C:InitPortrait()
  local Avatar = GWorld:GetAvatar()
  self.IsHeadFrame = true
  if Avatar then
    self.SelectId = Avatar:GetWornHeadFrameId()
  end
  self:InitHeadFrameList()
  self.IsHeadFrame = false
  if Avatar then
    self.SelectId = Avatar.HeadIconId
  end
  self:InitHeadIconList()
end

function Menu_Portrait_List_PC_C:InitHeadFrameList()
  self.List_Item_Frame:ClearListItems()
  local OwnedHeadFrameIds = {}
  self.OwnedHeadFrameIds = OwnedHeadFrameIds
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local ClassPath = UIUtils.GetCommonItemContentClass()
  local MenuContent = NewObject(ClassPath)
  MenuContent.Owner = self
  MenuContent.PortraitId = -1
  MenuContent.IsHeadFrame = true
  self.List_Item_Frame:AddItem(MenuContent)
  local UnlockedHeadFrameIcon = {}
  for _, Value in pairs(Avatar.HeadFrameList) do
    UnlockedHeadFrameIcon[Value] = true
    OwnedHeadFrameIds[Value] = true
  end
  local SortedItemList = {}
  for _, Value in pairs(DataMgr.HeadFrame) do
    MenuContent = NewObject(ClassPath)
    MenuContent.Owner = self
    MenuContent.PortraitPath = Value.Icon
    MenuContent.PortraitId = Value.FrameID
    MenuContent.IsHeadFrame = true
    if Value.DynamicPath then
      MenuContent.PortraitPath = Value.DynamicPath
      MenuContent.IsDynamic = true
    end
    MenuContent.AccessText = GText(Value.AccessText)
    if not UnlockedHeadFrameIcon[Value.FrameID] then
      MenuContent.IsLocked = true
    end
    local NeedAdd = true
    if MenuContent.IsLocked and not Value.CanPreView then
      NeedAdd = false
    end
    if NeedAdd then
      table.insert(SortedItemList, MenuContent)
    end
  end
  table.sort(SortedItemList, function(a, b)
    if a.IsLocked == b.IsLocked then
      return a.PortraitId < b.PortraitId
    else
      return not a.IsLocked and b.IsLocked
    end
  end)
  for _, MenuContent in pairs(SortedItemList) do
    self.List_Item_Frame:AddItem(MenuContent)
  end
end

function Menu_Portrait_List_PC_C:InitHeadIconList()
  self.List_Item:ClearListItems()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local NumCount = 0
  local SortedItemList = {}
  local UnlockedHeadIcon = {}
  for _, Value in pairs(Avatar.HeadIconList) do
    UnlockedHeadIcon[Value] = true
  end
  local ClassPath = UIUtils.GetCommonItemContentClass()
  for _, Value in pairs(DataMgr.HeadSculpture) do
    local MenuContent = NewObject(ClassPath)
    MenuContent.Owner = self
    MenuContent.PortraitPath = Value.HeadPath
    MenuContent.PortraitId = Value.HeadId
    MenuContent.IsHeadFrame = false
    MenuContent.AccessText = GText(Value.AccessText)
    if not UnlockedHeadIcon[Value.HeadId] then
      MenuContent.IsLocked = true
    end
    if Value.DynamicPath then
      MenuContent.PortraitPath = Value.DynamicPath
      MenuContent.IsDynamic = true
    end
    local NeedAdd = true
    if MenuContent.IsLocked and not Value.CanPreView then
      NeedAdd = false
    end
    if NeedAdd then
      table.insert(SortedItemList, MenuContent)
      NumCount = NumCount + 1
    end
  end
  table.sort(SortedItemList, function(a, b)
    if a.IsLocked == b.IsLocked then
      return a.PortraitId < b.PortraitId
    else
      return not a.IsLocked and b.IsLocked
    end
  end)
  for _, MenuContent in pairs(SortedItemList) do
    self.List_Item:AddItem(MenuContent)
  end
  self:FillEmpty(self.List_Item, NumCount)
end

function Menu_Portrait_List_PC_C:OnHeadFrameDataChanged()
  if not IsValid(self) then
    return
  end
  self:AddTimer(0.01, function()
    if not IsValid(self) then
      return
    end
    self:ApplyHeadFrameDataChanged()
  end, false, 0, "HeadFrameDataChanged", true)
end

function Menu_Portrait_List_PC_C:ApplyHeadFrameDataChanged()
  if not IsValid(self) then
    return
  end
  local PreviousOwned = self.OwnedHeadFrameIds or {}
  local PreviousWorn = self.HeadFrameId
  local PreviousSelect = self.SelectId
  local Avatar = GWorld:GetAvatar()
  local NewWorn = -1
  local NewOwned = {}
  if Avatar then
    NewWorn = Avatar:GetWornHeadFrameId()
    if Avatar.HeadFrameList then
      for _, FrameId in pairs(Avatar.HeadFrameList) do
        NewOwned[FrameId] = true
      end
    end
  end
  local WornExpired = nil ~= PreviousWorn and -1 ~= PreviousWorn and (NewWorn ~= PreviousWorn or not NewOwned[PreviousWorn])
  local SelectExpired = self.IsHeadFrame and nil ~= PreviousSelect and -1 ~= PreviousSelect and PreviousOwned[PreviousSelect] and not NewOwned[PreviousSelect]
  self.HeadFrameId = NewWorn
  if self.IsHeadFrame and (WornExpired or SelectExpired) then
    self.SelectId = NewWorn
  end
  self:InitHeadFrameList()
  self.FilledHeadFrame = false
  if self.IsHeadFrame and (WornExpired or SelectExpired) then
    self:SetHeadFrameInfo(NewWorn)
    self:Refresh()
  elseif WornExpired then
    self:RefreshHeadFrameImage(NewWorn)
  elseif self.IsHeadFrame and (-1 == self.SelectId or self.OwnedHeadFrameIds[self.SelectId]) then
    self:RefreshDueTime(self.SelectId)
    if self.SelectId == self.HeadFrameId then
      self.Switcher_Btn:SetActiveWidgetIndex(1)
    else
      self.Switcher_Btn:SetActiveWidgetIndex(0)
    end
  end
  if nil ~= PreviousWorn and PreviousWorn ~= NewWorn and self._FreshCallback then
    self._FreshCallback(true, NewWorn)
  end
end

function Menu_Portrait_List_PC_C:FillEmpty(InListView, NumCount)
  self:AddTimer(0.01, function()
    if not IsValid(self) or not IsValid(InListView) then
      return
    end
    local XCount, YCount = UIUtils.GetTileViewContentMaxCount(InListView, "XY")
    local EmptyItemNum
    if NumCount - XCount * YCount <= 0 then
      EmptyItemNum = XCount * YCount - NumCount
    else
      EmptyItemNum = XCount - NumCount % XCount
    end
    for i = 1, EmptyItemNum do
      local Obj = NewObject(UIUtils.GetCommonItemContentClass())
      Obj.IsEmpty = true
      InListView:AddItem(Obj)
    end
  end, false, 0, "HeadFrameFillEmpty", true)
end

function Menu_Portrait_List_PC_C:CloseSelf()
  local Parent = UIManager(self):GetUI(UIConst.MenuWorld)
  if nil ~= Parent then
    Parent.IsEditOpen = false
    Parent:PlayAnimation(self.Edit_List_Out)
    Parent:SetFocus()
  end
  local AnimObj = self:GetAnimationByName("Out")
  self:PlayAnimation(AnimObj)
  self:BindToAnimationFinished(AnimObj, {
    self,
    self.Close
  })
end

function Menu_Portrait_List_PC_C:RefreshOpInfoByInputDevice(CurInputDevice, CurGamepadName)
  local IsUseKeyAndMouse = CurInputDevice == ECommonInputType.MouseAndKeyboard
  if IsUseKeyAndMouse then
    self:RefreshScrollBoxKeyboardView()
  else
    local UsedList = self.List_Item
    if self.IsHeadFrame then
      UsedList = self.List_Item_Frame
    end
    local AllItemCount = UsedList:GetNumItems()
    for i = 0, AllItemCount - 1 do
      local Item = UsedList:GetItemAt(i)
      if Item.SelfWidget and Item.SelfWidget.IsSelect then
        Item.SelfWidget:SetGamePadFocus()
      end
    end
    self:RefreshScrollBoxGamepadView()
  end
end

function Menu_Portrait_List_PC_C:OnAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InAnalogInputEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  local AddOffset = UKismetInputLibrary.GetAnalogValue(InAnalogInputEvent) * 5
  if "Gamepad_RightY" == InKeyName then
    local CurScrollOffset = self.Scroll_Box:GetScrollOffset()
    local ScrollOffset = math.clamp(CurScrollOffset - AddOffset, 0, self.Scroll_Box:GetScrollOffsetOfEnd())
    self.Scroll_Box:SetScrollOffset(ScrollOffset)
    return UIUtils.Handled
  end
  return UIUtils.UnHandled
end

function Menu_Portrait_List_PC_C:Destruct()
  self:StopHeadFrameDueTime()
  self.DueTimeFrameId = nil
  EventManager:RemoveEvent(EventID.OnHeadFrameDataChanged, self)
  self:UnbindDialogEvent(DialogEvent.OnTitleTabSelected)
  self.Super.Destruct(self)
end

return Menu_Portrait_List_PC_C
