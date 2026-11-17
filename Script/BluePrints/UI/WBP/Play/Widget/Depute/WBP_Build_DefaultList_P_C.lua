require("UnLua")
local M = Class({
  "BluePrints.UI.BP_UIState_C"
})
M.SquadRefreshPollInterval = 0.5
M.SquadRefreshPollMaxTick = 40
M.SquadRefreshTimerKey = "BuildDefaultListSquadRefresh"

function M:Initialize(Initializer)
  M.Super.Initialize(self, Initializer)
  self.bSquadButtonsBound = false
  self.bSquadEventsBound = false
  self.bSquadDataInitialized = false
  self.bWaitingSquadRefresh = false
  self.bCreatingSquad = false
  self.SquadRefreshTick = 0
  self.SquadPresetCountBeforeEdit = nil
  self.LastSquadDataSignature = nil
  self.bJumpingToSquadMain = false
  self.bOpenEditorDirectly = false
end

function M:Construct()
  M.Super.Construct(self)
  self:AddDispatcher(EventID.EntryReceiveEnterState, self, self.OnEntryReceiveEnterState)
  self:AddDispatcher(EventID.GuilfWarLevelSelectReceiveEnterState, self, self.OnEntryReceiveEnterState)
  self.List_Default:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Stop)
  self.List_Default:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Stop)
  self.List_Default:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Stop)
  self.List_Default:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Stop)
  self:AddInputMethodChangedListen()
  self:AddDispatcher(EventID.NightBookSpecialRightUp, self, self.OnSpecialRightUp)
  self.IsShow = false
  self.Btn_Build:SetVisibility(UE4.ESlateVisibility.Collapsed)
  local ArmoryConfigData = {
    OwnerWidget = self,
    TextContent = GText("UI_ArmourySquad_Tips"),
    OnMenuOpenChangedCallBack = self.OnMenuOpenChangedCallBack
  }
  local DefaultConfigData = {
    OwnerWidget = self,
    TextContent = GText("UI_CustomSquad_Tips"),
    OnMenuOpenChangedCallBack = self.OnMenuOpenChangedCallBack
  }
  self.Btn_Qa_Default:Init(DefaultConfigData)
  self.Team_Armory:SetNavigationRuleCustom(EUINavigation.Down, {
    self,
    function()
      self.List_Default:NavigateToIndex(0)
    end
  })
  self.Team_Armory:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Stop)
  self.Team_Armory:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Stop)
  self.Team_Armory:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Stop)
  self.Text_Title_Armory:SetText(GText("UI_ArmourySquad_Title"))
  self.Text_Title_Default:SetText(GText("UI_CustomSquad_Title"))
end

function M:OnSpecialRightUp()
  local Parent = self.Parent
  if not Parent then
    return
  end
  if Parent.GetName then
    DebugPrint("OnSpecialRightUp Parent", Parent:GetName())
  end
  local hasFocusListFn = type(Parent.IsFocusList) == "function"
  local isFocusList = hasFocusListFn and Parent:IsFocusList() or false
  local hasAutoNextFn = "function" == type(Parent.IsFocusAutoNextRound)
  local isAutoNext = hasAutoNextFn and Parent:IsFocusAutoNextRound() or false
  local allowToggle = not isFocusList and not isAutoNext
  local doOpen = not self.IsShow and allowToggle
  local doClose = self.IsShow and allowToggle
  if doOpen then
    self:OnOpenSquadGamepad()
    Parent.CurrentFocusType = "DefaultList"
  elseif doClose then
    self:OnCloseSquadGamepad()
  end
end

function M:Destruct()
  self:StopWaitSquadRefresh()
  self:RemoveTimer("BuildDefaultListJumpGuard")
  self:RemoveDispatcher(EventID.UnLoadUI)
  if self.bSquadButtonsBound then
    if IsValid(self.Btn_Close) and IsValid(self.Preview) then
      self.Btn_Close.OnClicked:Remove(self.Preview, self.Preview.OnClicked)
    end
    if IsValid(self.List_Default) then
      self.List_Default.BP_OnItemClicked:Remove(self, self.OnListItemSelected)
      self.List_Default.BP_OnItemIsHoveredChanged:Remove(self, self.OnItemIsHoverChanged)
    end
    if IsValid(self.Btn_Build) and IsValid(self.Btn_Build.Button_Area) then
      self.Btn_Build.Button_Area.OnClicked:Remove(self, self.OnGoToSystem)
    end
  end
  self.bSquadButtonsBound = false
  self.bSquadEventsBound = false
  self.bSquadDataInitialized = false
  self.bJumpingToSquadMain = false
  self.bOpenEditorDirectly = false
  self.LastSquadDataSignature = nil
  self.Parent = nil
  self.Avatar = nil
  self.SquadList = nil
  self.SquadInfoList = nil
  self.CurSelectContent = nil
  M.Super.Destruct(self)
end

function M:OpeArmorynMenuAnchor()
  AudioManager(self):PlayUISound(self, "event:/ui/common/click_level_01", nil, nil)
end

function M:OpenDefaultMenuAnchor()
  AudioManager(self):PlayUISound(self, "event:/ui/common/click_level_01", nil, nil)
  self.Btn_Qa_Default:PlayAnimation(self.Btn_Qa_Default.Click)
  self.Btn_Qa_Default.Btn_Click:SetChecked(true)
  self.Btn_Qa_Default:OpenMenuAnchor()
end

function M:IsMenuAnchorOpen()
  return self.Btn_Qa_Default:IsMenuAnchorOpen()
end

function M:CloseMenuAnchor()
  self.Btn_Qa_Default:CloseMenuAnchor()
end

function M:OnMenuOpenChangedCallBack(bIsOpen)
  if UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad then
    if bIsOpen then
      self.Key_Default:SetVisibility(UE4.ESlateVisibility.Collapsed)
      self.Btn_Build:SetGamePadVisibility(UIConst.VisibilityOp.Collapsed)
      self.Btn_Close:SetVisibility(UE4.ESlateVisibility.Visible)
      self:UpdatKeyDisplay("")
    else
      self.Key_Default:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
      self.Btn_Build:SetGamePadVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
      self.Btn_Close:SetVisibility(UE4.ESlateVisibility.HitTestInvisible)
      self:UpdatKeyDisplay("Selected")
    end
  elseif bIsOpen then
    self.Btn_Close:SetVisibility(UE4.ESlateVisibility.Collapsed)
  else
    self.Btn_Close:SetVisibility(UE4.ESlateVisibility.Visible)
  end
end

function M:Init(Parent, bDisablePhantom, Index, CurSelectedDungeonId, bGuildWar, Options)
  self.Avatar = GWorld:GetAvatar()
  if not self.Avatar then
    return
  end
  Options = Options or {}
  self.bOpenEditorDirectly = Options.OpenEditorDirectly == true
  self.bGuildWar = bGuildWar
  self.CurSelectedDungeonId = CurSelectedDungeonId
  self.CurrentSquad = Index
  self.bDisablePhantom = bDisablePhantom
  self.Parent = Parent
  self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self.Panel_List:SetRenderOpacity(0)
  self.BackgroundBlur_59:SetRenderOpacity(0)
  self.Btn_Close:SetVisibility(ESlateVisibility.Collapsed)
  if not self.bSquadButtonsBound then
    self.Btn_Close.OnClicked:Add(self.Preview, self.Preview.OnClicked)
    self.List_Default.BP_OnItemClicked:Add(self, self.OnListItemSelected)
    self.List_Default.BP_OnItemIsHoveredChanged:Add(self, self.OnItemIsHoverChanged)
    self.Btn_Build.Button_Area.OnClicked:Add(self, self.OnGoToSystem)
    self.bSquadButtonsBound = true
  end
  if not self.bSquadEventsBound then
    self:AddDispatcher(EventID.UnLoadUI, self, self.OnSquadEditorUnloaded)
    self.bSquadEventsBound = true
  end
  self.Btn_Build:SetText(GText("UI_Squad_Edit"))
  self:InitWidgetInfoInGamePad()
  self:RefreshData()
  self.bSquadDataInitialized = true
  if 0 == self.Avatar.Squad:Length() then
    self:StartWaitSquadRefresh()
  end
  if CommonUtils.GetDeviceTypeByPlatformName() == "Mobile" then
    self.List_Default:SetControlScrollbarInside(false)
  else
    self.List_Default:SetControlScrollbarInside(true)
  end
  if 0 == self.CurrentSquad then
    self.Team_Armory:UpSelected()
  end
end

function M:RefreshData()
  self.SquadList = self.Avatar.Squad
  self:UpdateSquadListInfo()
  self:InitSquadList()
  self:UpdateCurrentDungeonSquad(self.CurrentSquad)
  self.Preview:InitSquadData(self, self.bDisablePhantom, self.CurrentSquad)
  self.LastSquadDataSignature = self:BuildSquadDataSignature()
end

function M:RefreshSquadData(Index, CurSelectedDungeonId)
  self.Avatar = GWorld:GetAvatar()
  if not self.Avatar then
    return
  end
  if CurSelectedDungeonId then
    self.CurSelectedDungeonId = CurSelectedDungeonId
  end
  self.CurSelectContent = nil
  self.CurrentSquad = Index or self.CurrentSquad or 0
  self.SquadList = self.Avatar.Squad
  self:UpdateSquadListInfo()
  self:InitSquadList()
  self:UpdateCurrentDungeonSquad(self.CurrentSquad)
  self.LastSquadDataSignature = self:BuildSquadDataSignature()
end

function M:BuildSquadDataSignature()
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not Avatar.Squad then
    return nil
  end
  local Parts = {}
  for Index, Squad in pairs(Avatar.Squad) do
    local Slots = {
      "name=" .. tostring(Squad.Name)
    }
    for SlotName, SlotId in pairs(Squad.Props or {}) do
      Slots[#Slots + 1] = tostring(SlotName) .. "=" .. tostring(SlotId)
    end
    table.sort(Slots)
    Parts[#Parts + 1] = tostring(Index) .. "#" .. table.concat(Slots, ",")
  end
  table.sort(Parts)
  return table.concat(Parts, "|")
end

function M:TryRefreshSquadData()
  if not self.bSquadDataInitialized then
    return false, false
  end
  local Avatar = GWorld:GetAvatar()
  local Squads = Avatar and Avatar.Squad
  local Signature = self:BuildSquadDataSignature()
  if not Squads or nil == Signature then
    return false, false
  end
  local Count = Squads:Length()
  local bCreated = nil ~= self.SquadPresetCountBeforeEdit and Count > self.SquadPresetCountBeforeEdit
  if Signature == self.LastSquadDataSignature and not bCreated then
    return false, false
  end
  local SelectedIndex = self.CurrentSquad or 0
  if bCreated then
    SelectedIndex = Count
  end
  self:RefreshSquadData(SelectedIndex, self.CurSelectedDungeonId)
  return true, bCreated
end

function M:StartWaitSquadRefresh()
  if self.bWaitingSquadRefresh then
    return
  end
  self.bWaitingSquadRefresh = true
  self.SquadRefreshTick = 0
  self:AddTimer(M.SquadRefreshPollInterval, function()
    if IsValid(self) then
      self:CheckSquadRefresh()
    end
  end, true, 0, M.SquadRefreshTimerKey, true)
end

function M:StopWaitSquadRefresh()
  self.bWaitingSquadRefresh = false
  self.bCreatingSquad = false
  self.SquadRefreshTick = 0
  self.SquadPresetCountBeforeEdit = nil
  self:RemoveTimer(M.SquadRefreshTimerKey)
end

function M:CheckSquadRefresh()
  if not self.bWaitingSquadRefresh then
    return
  end
  if not (self.bSquadDataInitialized and not self.IsBeginToClose and not self.IsMarkToRemove and IsValid(self.Parent)) or self.Parent.IsBeginToClose or self.Parent.IsMarkToRemove then
    self:StopWaitSquadRefresh()
    return
  end
  if IsValid(UIManager(self):GetUIObj("SquadMainUINew")) then
    self.SquadRefreshTick = 0
    return
  end
  self.SquadRefreshTick = self.SquadRefreshTick + 1
  local bRefreshed, bCreated = self:TryRefreshSquadData()
  if bRefreshed and (not self.bCreatingSquad or bCreated) or self.SquadRefreshTick >= M.SquadRefreshPollMaxTick then
    self:StopWaitSquadRefresh()
  end
end

function M:OnSquadEditorUnloaded(UIName)
  if "SquadMainUINew" == UIName and self.bWaitingSquadRefresh then
    self.SquadRefreshTick = 0
    self:CheckSquadRefresh()
  end
end

function M:OpenSquadEditor(bCreate)
  if not (self.bSquadDataInitialized and not self.IsBeginToClose and not self.IsMarkToRemove and IsValid(self.Parent)) or self.Parent.IsBeginToClose or self.Parent.IsMarkToRemove then
    return
  end
  if self.bJumpingToSquadMain or not bCreate and (not self.CurrentSquad or 0 == self.CurrentSquad) then
    return
  end
  self.bJumpingToSquadMain = true
  self:AddTimer(0.3, function()
    self.bJumpingToSquadMain = false
  end, false, 0, "BuildDefaultListJumpGuard", true)
  local Avatar = GWorld:GetAvatar()
  local Squads = Avatar and Avatar.Squad
  self.SquadPresetCountBeforeEdit = Squads and Squads:Length() or nil
  self.bCreatingSquad = true == bCreate
  self:StartWaitSquadRefresh()
  if IsValid(self.Preview) and self.Preview.IsExpand then
    AudioManager(self.Preview):StopSound(self.Preview, "Play_Build_Select")
  end
  local SquadMainUI = UIManager(self):GetUIObj("SquadMainUINew")
  if SquadMainUI then
    SquadMainUI.IsFromDungeonPage = true
    PageJumpUtils:JumpToTargetPage("SquadMainUINew")
    if bCreate then
      SquadMainUI:JumpToAddSquad()
    else
      SquadMainUI:JumpToEditSquadByIndex(self.CurrentSquad, self.bOpenEditorDirectly)
    end
  elseif bCreate then
    PageJumpUtils:JumpToTargetPage("SquadMainUINew", nil, true)
  else
    PageJumpUtils:JumpToTargetPage("SquadMainUINew", self.CurrentSquad, false, self.bOpenEditorDirectly)
  end
end

function M:OnGoToSystem()
  AudioManager(self):PlayUISound(self, "event:/ui/common/click_btn_confirm", nil, nil)
  self:OpenSquadEditor(false)
end

function M:UpdateCurrentDungeonSquad(Index)
  local DungeonType = DataMgr.Dungeon[self.CurSelectedDungeonId] and DataMgr.Dungeon[self.CurSelectedDungeonId].DungeonType or ""
  local bDisablePhantom = "Rouge" == DungeonType or not self.CurSelectedDungeonId
  self.bDisablePhantom = bDisablePhantom
  self.Preview.bDisablePhantom = bDisablePhantom
  
  local function HandleEmptySquadView()
    self.CurrentSquad = 0
    self.Preview:UpdateView(self.SquadNewInfo, Index)
    self.CurrentCharId = self.SquadNewInfo.CharId
    self.CurrentCharLevel = self.SquadNewInfo.CharLevel
    if self.CurSelectContent then
      self.CurSelectContent.IsSelected = false
      if self.CurSelectContent.UI then
        self.CurSelectContent.UI:SetIsSelected(false)
      end
      self.CurSelectContent = nil
    end
    self.Preview.WS_Type:SetActiveWidgetIndex(1)
    self.Btn_Build:ForbidBtn(true)
    self.Btn_Build:UnBindEventOnClickedByObj(self)
    self.Btn_Build:BindForbidStateExecuteEvent(self, self.OnForbiddenBtnClicked)
    EventManager:FireEvent(EventID.CurrentSquadChange, 0, false, self.CurSelectedDungeonId)
  end
  
  if 0 == Index then
    HandleEmptySquadView()
    return
  end
  self.Btn_Build:ForbidBtn(false)
  self.Preview.WS_Type:SetActiveWidgetIndex(0)
  for _, value in pairs(self.SquadInfoList) do
    if value.Index == Index then
      self.CurrentSquad = Index
      self.Preview:UpdateView(value, Index)
      self.CurrentCharId = value.CharId
      self.CurrentCharLevel = value.CharLevel
      local IsComMissing = value.CharId == nil or nil == value.MeleeWeaponId or nil == value.RangedWeaponId
      EventManager:FireEvent(EventID.CurrentSquadChange, value.Index, IsComMissing, self.CurSelectedDungeonId)
      return
    end
  end
  HandleEmptySquadView()
end

function M:UpdateSquadListInfo()
  self.SquadInfoList = {}
  local AvatarChars = self.Avatar.Chars or {}
  local AvatarWeapons = self.Avatar.Weapons or {}
  local AvatarPets = self.Avatar.Pets or {}
  local Index = 0
  for key, value in pairs(self.SquadList) do
    local SquadInfo = {}
    Index = Index + 1
    if not key then
      SquadInfo.SquadName = GText("Squad_DefaultName1")
    else
      SquadInfo.SquadName = key
    end
    SquadInfo.Index = Index
    for Name, Id in pairs(value.Props) do
      if "Char" == Name or "Phantom1" == Name or "Phantom2" == Name then
        if "" ~= Id and AvatarChars[Id] then
          SquadInfo[Name .. "Id"] = AvatarChars[Id].CharId
          SquadInfo[Name .. "Level"] = AvatarChars[Id].Level
        end
        SquadInfo[Name] = Id
      elseif "MeleeWeapon" == Name or "RangedWeapon" == Name or "PhantomWeapon1" == Name or "PhantomWeapon2" == Name then
        if "" ~= Id and AvatarWeapons[Id] and 0 ~= AvatarWeapons[Id].WeaponId then
          SquadInfo[Name .. "Id"] = AvatarWeapons[Id].WeaponId
          SquadInfo[Name .. "Level"] = AvatarWeapons[Id].Level
        end
        SquadInfo[Name] = Id
      elseif "Pet" == Name and AvatarPets[Id] then
        SquadInfo[Name .. "Id"] = AvatarPets[Id].Props.PetId
        SquadInfo[Name .. "Level"] = AvatarPets[Id].Level
        SquadInfo[Name] = Id
      else
        SquadInfo[Name] = Id
      end
    end
    table.insert(self.SquadInfoList, SquadInfo)
  end
  local TempSquad = self.Avatar:CreateTempSquad()
  self.SquadNewInfo = {}
  for Name, Id in pairs(TempSquad.Props) do
    if "Char" == Name or "Phantom1" == Name or "Phantom2" == Name then
      if "" ~= Id and AvatarChars[Id] then
        self.SquadNewInfo[Name .. "Id"] = AvatarChars[Id].CharId
        self.SquadNewInfo[Name .. "Level"] = AvatarChars[Id].Level
      end
      self.SquadNewInfo[Name] = Id
    elseif "MeleeWeapon" == Name or "RangedWeapon" == Name or "PhantomWeapon1" == Name or "PhantomWeapon2" == Name then
      if "" ~= Id and AvatarWeapons[Id] and 0 ~= AvatarWeapons[Id].WeaponId then
        self.SquadNewInfo[Name .. "Id"] = AvatarWeapons[Id].WeaponId
        self.SquadNewInfo[Name .. "Level"] = AvatarWeapons[Id].Level
      end
      self.SquadNewInfo[Name] = Id
    elseif "Pet" == Name and AvatarPets[Id] then
      self.SquadNewInfo[Name .. "Id"] = AvatarPets[Id].Props.PetId
      self.SquadNewInfo[Name .. "Level"] = AvatarPets[Id].Level
      self.SquadNewInfo[Name] = Id
    else
      self.SquadNewInfo[Name] = Id
    end
  end
  self.SquadNewInfo.Name = GText("UI_ArmourySquad_Title")
end

function M:InitSquadList()
  self.List_Default:ClearListItems()
  for _, value in pairs(self.SquadInfoList) do
    local Content = NewObject(UIUtils.GetCommonItemContentClass())
    Content.SquadInfo = value
    Content.Parent = self
    self.List_Default:AddItem(Content)
  end
  local SquadMaxCfg = DataMgr.GlobalConstant.SquadMax
  local SquadMax = SquadMaxCfg and SquadMaxCfg.ConstantValue
  if not SquadMax then
    GWorld.logger.error("GlobalConstant.SquadMax 缺失")
    SquadMax = 20
  end
  if SquadMax > #self.SquadInfoList then
    local Content = NewObject(UIUtils.GetCommonItemContentClass())
    Content.SquadInfo = nil
    Content.Parent = self
    self.List_Default:AddItem(Content)
  end
  self.List_Default:SetNavigationRuleCustom(EUINavigation.Up, {
    self,
    function()
      return self.Team_Armory
    end
  })
  self.Team_Armory:InitItemContent(self.SquadNewInfo, self)
end

function M:OnItemIsHoverChanged(Item, bIsHovered)
  if UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad then
    local Entry = Item.UI
    if not Entry then
      return
    end
    if not Entry.IsSelected then
      self:UpdatKeyDisplay("NotSelected")
    else
      self:UpdatKeyDisplay("Selected")
    end
  end
end

function M:OnListItemSelected(Content)
  if not Content or self.CurSelectContent == Content then
    return
  end
  local IsComMissing = false
  if Content.SquadInfo then
    IsComMissing = Content.SquadInfo.CharId == nil or nil == Content.SquadInfo.MeleeWeaponId or nil == Content.SquadInfo.RangedWeaponId
  end
  if IsComMissing or not Content.SquadInfo then
    if Content.UI then
      Content.UI:ShowMissingComponentHint()
    end
    return
  end
  if self.Team_Armory then
    self.Team_Armory.IsSelected = false
    self.Team_Armory:PlayAnimation(self.Team_Armory.Normal)
  end
  if self.CurSelectContent then
    self.CurSelectContent.IsSelected = false
    if self.CurSelectContent.UI then
      self.CurSelectContent.UI:SetIsSelected(false)
    end
  end
  self.CurSelectContent = Content
  Content.IsSelected = true
  if Content.UI then
    Content.UI:SetIsSelected(true)
  end
end

function M:OnAnimationFinished(InAnimation)
  if InAnimation == self.In then
    self.Btn_Close:SetVisibility(ESlateVisibility.Visible)
  elseif InAnimation == self.Out then
    self.Btn_Close:SetVisibility(ESlateVisibility.Collapsed)
  end
end

function M:OnEntryReceiveEnterState(StackAction)
  if 1 == StackAction and self.IsShow then
    self:UpdatKeyDisplay("NotSelected")
    if self.bWaitingSquadRefresh then
      self:CheckSquadRefresh()
    else
      self:TryRefreshSquadData()
    end
    self.Team_Armory:SetFocus()
  end
end

function M:OnOpenSquadGamepad()
  self.Preview.Parent = self
  self.Preview:OnClicked()
  if 0 == self.CurrentSquad then
    self:BlockAllUIInput(true, "SP_DisplayOnly")
    self:AddTimer(0.1, function()
      self:BlockAllUIInput(false)
      self.Team_Armory:SetFocus()
    end, false, 0, "OnOpenSquadGamepad")
    self.Team_Armory:OnMouseButtonDown()
  else
    self.List_Default:NavigateToIndex(0)
    self:UpdatKeyDisplay("")
  end
end

function M:OnCloseSquadGamepad()
  self.Preview.Parent = self
  self.Preview:OnClicked()
  if self.Parent.bAsyncCombat and type(self.Parent.SelectCellFocus) == "function" then
    self.Parent:SelectCellFocus()
  end
  if self.Parent.SelectCell then
    local LevelButton
    if not self.bGuildWar then
      LevelButton = self.Parent.SelectCell.Bg_List.Button_Area
    else
      LevelButton = self.Parent.SelectCell.Btn_Click
    end
    if not LevelButton then
      return
    end
    if not LevelButton:HasAnyUserFocus() and type(self.Parent.SelectCellFocus) == "function" then
      self.Parent:SelectCellFocus()
    end
  end
end

function M:InitWidgetInfoInGamePad()
  self.Mobile = "Mobile" == CommonUtils.GetDeviceTypeByPlatformName(self)
  if self.Mobile then
    return
  end
  if UIUtils.UtilsGetCurrentInputType() ~= ECommonInputType.Gamepad then
    return
  end
  if not self.IsShow then
    self.Preview.WS_Controller:SetActiveWidgetIndex(1)
    self.Preview.Key_Controller_Fold:CreateCommonKey({
      KeyInfoList = {
        {Type = "Img", ImgShortPath = "Menu"}
      }
    })
  end
  local KeySummon = self.Preview and self.Preview.Key_Controller_Summon
  if KeySummon then
    KeySummon:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    KeySummon:CreateCommonKey({
      KeyInfoList = {
        {Type = "Img", ImgShortPath = "Left"}
      }
    })
  end
  local KeySummonSwitch = self.Preview and self.Preview.Key_Controller_Summon_Switch
  if KeySummonSwitch then
    KeySummonSwitch:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    KeySummonSwitch:CreateCommonKey({
      KeyInfoList = {
        {Type = "Img", ImgShortPath = "Right"}
      }
    })
  end
  self.Key_Default:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
  self.Key_Default:CreateCommonKey({
    KeyInfoList = {
      {Type = "Img", ImgShortPath = "LS"}
    },
    bLongPress = false
  })
  self.Btn_Build:SetGamePadImg("X")
  self.Btn_Build:SetGamePadVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
end

function M:RefreshOpInfoByInputDevice(CurInputDevice, CurGamepadName)
  if CurInputDevice == ECommonInputType.Touch then
    return
  end
  local IsUseKeyAndMouse = CurInputDevice == ECommonInputType.MouseAndKeyboard
  if not IsUseKeyAndMouse then
    if self.IsShow then
      self.Team_Armory:SetFocus()
    end
    self:InitWidgetInfoInGamePad()
  else
    self:ApplyPcUiLayout()
  end
  self.Super.RefreshOpInfoByInputDevice(self, CurInputDevice, CurGamepadName)
end

function M:ApplyPcUiLayout()
  if CommonUtils.GetDeviceTypeByPlatformName() == "Mobile" then
    return
  end
  self.Key_Default:SetVisibility(UE4.ESlateVisibility.Collapsed)
  self.Preview.WS_Controller:SetActiveWidgetIndex(0)
  self.Preview.Key_Controller_Summon:SetVisibility(UE4.ESlateVisibility.Collapsed)
  self.Preview.Key_Controller_Summon_Switch:SetVisibility(UE4.ESlateVisibility.Collapsed)
  self.Btn_Build:SetGamePadVisibility(UIConst.VisibilityOp.Collapsed)
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  if not self.IsShow then
    return UWidgetBlueprintLibrary.UnHandled()
  end
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  local IsEventHandled = false
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    if "Gamepad_LeftThumbstick" == InKeyName then
      if self.IsShow then
        self:OpenDefaultMenuAnchor()
        IsEventHandled = true
      end
    elseif "Gamepad_DPad_Left" == InKeyName and self.IsShow then
      self:OpeArmorynMenuAnchor()
      IsEventHandled = true
    end
  end
  if IsEventHandled then
    return UWidgetBlueprintLibrary.Handled()
  else
    return UWidgetBlueprintLibrary.UnHandled()
  end
end

function M:UpdatKeyDisplay(FocusTypeName)
  local StyleOfPlay = UIManager(self):GetUIObj("StyleOfPlay")
  if not StyleOfPlay then
    return
  end
  if not self.IsShow then
    return
  end
  if "Armory" == FocusTypeName then
    if self:IsMenuAnchorOpen() then
      return
    end
    local BottomKeyInfo = {
      {
        KeyInfoList = {
          {
            Type = "Text",
            Text = "Esc",
            Owner = self
          }
        },
        GamePadInfoList = {
          {
            Type = "Img",
            ImgShortPath = "B",
            Owner = self
          }
        },
        Desc = GText("UI_BACK")
      }
    }
    StyleOfPlay:UpdateOtherPageTab(BottomKeyInfo)
    if UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad then
      self.Btn_More:SetVisibility(ESlateVisibility.Collapsed)
    end
  elseif "NotSelected" == FocusTypeName then
    if self:IsMenuAnchorOpen() then
      return
    end
    local BottomKeyInfo = {
      {
        GamePadInfoList = {
          {
            Type = "Img",
            ImgShortPath = "A",
            Owner = self
          }
        },
        Desc = GText("ModFilter_Confirm"),
        bLongPress = false
      },
      {
        KeyInfoList = {
          {
            Type = "Text",
            Text = "Esc",
            Owner = self
          }
        },
        GamePadInfoList = {
          {
            Type = "Img",
            ImgShortPath = "B",
            Owner = self
          }
        },
        Desc = GText("UI_BACK")
      }
    }
    StyleOfPlay:UpdateOtherPageTab(BottomKeyInfo)
  elseif "Selected" == FocusTypeName then
    if self:IsMenuAnchorOpen() then
      return
    end
    local BottomKeyInfo = {
      {
        KeyInfoList = {
          {
            Type = "Text",
            Text = "Esc",
            Owner = self
          }
        },
        GamePadInfoList = {
          {
            Type = "Img",
            ImgShortPath = "B",
            Owner = self
          }
        },
        Desc = GText("UI_BACK")
      }
    }
    StyleOfPlay:UpdateOtherPageTab(BottomKeyInfo)
  else
    local BottomKeyInfo = {
      {
        KeyInfoList = {
          {
            Type = "Text",
            Text = "Esc",
            Owner = self
          }
        },
        GamePadInfoList = {
          {
            Type = "Img",
            ImgShortPath = "B",
            Owner = self
          }
        },
        Desc = GText("UI_CTL_CloseTips")
      }
    }
    StyleOfPlay:UpdateOtherPageTab(BottomKeyInfo)
  end
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  local IsEventHandled = false
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    IsEventHandled = self:OnGamePadDown(InKeyName)
  end
  if IsEventHandled then
    return UWidgetBlueprintLibrary.Handled()
  else
    return UWidgetBlueprintLibrary.UnHandled()
  end
end

function M:OnGamePadDown(InKeyName)
  local IsEventHandled = false
  if InKeyName == Const.GamepadFaceButtonRight and self.Parent.FocusTypeName ~= "RewardWidget" then
    if self:IsMenuAnchorOpen() then
      self:CloseMenuAnchor()
      if self.Team_Armory.IsSelected then
        self.Team_Armory:SetFocus()
      else
        local Widgets = self.List_Default:GetDisplayedEntryWidgets()
        for _, Widget in pairs(Widgets) do
          if Widget.IsSelected then
            Widget:SetFocus()
            break
          end
        end
      end
      IsEventHandled = true
    else
      IsEventHandled = false
    end
  elseif InKeyName == Const.GamepadFaceButtonLeft and self.Parent.FocusTypeName ~= "RewardWidget" then
    if 0 == self.CurrentSquad then
      self:OnForbiddenBtnClicked()
    end
    IsEventHandled = true
  elseif "Gamepad_Special_Right" == InKeyName and self.bGuildWar then
    self:OnSpecialRightUp()
    IsEventHandled = true
  end
  return IsEventHandled
end

function M:OnForbiddenBtnClicked()
  UIManager(self):ShowUITip(UIConst.Tip_CommonToast, "UI_ArmourySquad_Edit_Toast")
end

return M
