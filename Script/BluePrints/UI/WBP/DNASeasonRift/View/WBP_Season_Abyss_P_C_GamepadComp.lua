local Component = {}
local GText = _ENV.GText
local FocusMode_LayerList = 1
local FocusMode_LevelInfo = 2
local FocusMode_Reward = 3
local FocusMode_Squad = 4
local FocusMode_Resource = 5
local BagLongPressInterval = 0.8
local BagLongPressTimerKey = "SeasonAbyssBagLongPress"
local FloorFocusTimerKey = "SeasonAbyssFloorFocus"

function Component:InitListenEvent()
  if ModController:IsMobile() then
    return
  end
  self.FocusMode = FocusMode_LayerList
  self.CurInputDeviceType = UIUtils.UtilsGetCurrentInputType()
  self.bTeamMenuPressed = false
  self.PressedKeys = {}
  self:BindDetailListGamepadFocus()
end

function Component:OnUpdateUIStyleByInputTypeChange(CurInputType, CurGamepadName)
  if UIManager(self):GetLastestAndFocusableUIWidgetObj() ~= self then
    return
  end
  if ModController:IsMobile() then
    return
  end
  self:StopJumpFloorLongPress()
  self.bGamepadYPressed = false
  self.PressedKeys = {}
  self.CurInputDeviceType = CurInputType
  self.CurGamepadName = CurGamepadName
  if CurInputType == ECommonInputType.Gamepad then
    self:SwitchMainUIToGamePad()
    self:SetGamepadDefaultFocus(CurInputType)
  else
    self:SwitchMainUIToPC()
  end
end

function Component:SwitchMainUIToGamePad()
  self:ChangeFocusMode(self:IsSquadGamepadOpen() and FocusMode_Squad or FocusMode_LayerList)
  self:RefreshControllerVisible()
  if self.RefreshEnterDungeonKeyVisible then
    self:RefreshEnterDungeonKeyVisible(ECommonInputType.Gamepad)
  end
end

function Component:SwitchMainUIToPC()
  self:ChangeFocusMode(self:IsSquadGamepadOpen() and FocusMode_Squad or FocusMode_LayerList)
  self:RefreshControllerVisible()
  if self.RefreshEnterDungeonKeyVisible then
    self:RefreshEnterDungeonKeyVisible(ECommonInputType.MouseAndKeyboard)
  end
end

function Component:RefreshControllerVisible()
  local bGamepad = self.CurInputDeviceType == ECommonInputType.Gamepad
  local bLayerList = bGamepad and self.FocusMode == FocusMode_LayerList
  local bMainTabs = bGamepad and (self.FocusMode == FocusMode_LayerList or self.FocusMode == FocusMode_Squad)
  local bRestricted = self:IsRestrictedGamepadFocus()
  local ShowVis = UIConst.VisibilityOp.SelfHitTestInvisible
  local HideVis = UIConst.VisibilityOp.Collapsed
  DebugPrint("[SeasonAbyss][KeyImg] RefreshControllerVisible 设备:", tostring(self.CurInputDeviceType), "FocusMode:", tostring(self.FocusMode), "bGamepad:", bGamepad, "bLayerList:", bLayerList)
  if IsValid(self.Controller_SwitchTab_L) then
    self.Controller_SwitchTab_L:SetVisibility(bMainTabs and ShowVis or HideVis)
  end
  if IsValid(self.Controller_SwitchTab_R) then
    self.Controller_SwitchTab_R:SetVisibility(bMainTabs and ShowVis or HideVis)
  end
  if IsValid(self.Panel_Controller_Ranking) then
    self.Panel_Controller_Ranking:SetVisibility(bLayerList and ShowVis or HideVis)
  end
  if IsValid(self.Controller_Monster) then
    self.Controller_Monster:SetVisibility(HideVis)
  end
  if IsValid(self.Controller_Prop) then
    self.Controller_Prop:SetVisibility(bLayerList and 3 == self.CurSubTabId and ShowVis or HideVis)
  end
  if IsValid(self.Controller_Trial) then
    self.Controller_Trial:SetVisibility(bLayerList and 1 == self.CurSubTabId and ShowVis or HideVis)
  end
  if IsValid(self.SwitchTab) and self.SwitchTab.SetGamepadKeyVisible then
    self.SwitchTab:SetGamepadKeyVisible(false)
  end
  if bMainTabs then
    self:RefreshSwitchTabKeys()
  end
  if self.RefreshSeasonBagEntranceKey then
    self:RefreshSeasonBagEntranceKey(bGamepad and not bRestricted)
  end
  self:RefreshSquadPresetKeys(self.CurInputDeviceType)
  if IsValid(self.Btn_JumpFloor) and self.Btn_JumpFloor.SetControllerJumpVisible then
    self.Btn_JumpFloor:SetControllerJumpVisible(bGamepad and not bRestricted)
  end
  self:RefreshGlobalGamepadKeys()
  DebugPrint("[SeasonAbyss][KeyImg] 显隐结果 SwitchTab_L:", IsValid(self.Controller_SwitchTab_L) and self.Controller_SwitchTab_L:GetVisibility() or "nil", "SwitchTab_R:", IsValid(self.Controller_SwitchTab_R) and self.Controller_SwitchTab_R:GetVisibility() or "nil", "PanelRanking:", IsValid(self.Panel_Controller_Ranking) and self.Panel_Controller_Ranking:GetVisibility() or "nil", "RankingKey:", IsValid(self.Controller_Ranking) and self.Controller_Ranking:GetVisibility() or "nil", "Prop:", IsValid(self.Controller_Prop) and self.Controller_Prop:GetVisibility() or "nil")
end

function Component:RefreshSwitchTabKeys()
  if self.bSwitchTabKeysBuilt then
    return
  end
  self.bSwitchTabKeysBuilt = true
  DebugPrint("[SeasonAbyss][KeyImg] RefreshSwitchTabKeys 首次强制重建")
  
  local function Rebuild(Tag, Widget, ImgShortPath)
    if not IsValid(Widget) or not Widget.CreateCommonKey then
      DebugPrint("[SeasonAbyss][KeyImg] RefreshSwitchTabKeys", Tag, "不可用 Widget:", IsValid(Widget))
      return
    end
    DebugPrint("[SeasonAbyss][KeyImg] RefreshSwitchTabKeys", Tag, "清空前 KeyInfoList:", Widget.KeyInfoList and Widget.KeyInfoList[1] and tostring(Widget.KeyInfoList[1].ImgShortPath) or "nil", "ImgPath:", tostring(Widget.ImgPath))
    rawset(Widget, "KeyInfoList", nil)
    Widget:CreateCommonKey({
      KeyInfoList = {
        {Type = "Img", ImgShortPath = ImgShortPath}
      }
    })
    DebugPrint("[SeasonAbyss][KeyImg] RefreshSwitchTabKeys", Tag, "重建后 ShortPath:", tostring(Widget.KeyInfoList and Widget.KeyInfoList[1] and Widget.KeyInfoList[1].ImgShortPath), "ImgPath:", tostring(Widget.ImgPath), "Visibility:", Widget:GetVisibility())
  end
  
  Rebuild("L", self.Controller_SwitchTab_L, UIConst.GamePadImgKey.LeftShoulder)
  Rebuild("R", self.Controller_SwitchTab_R, UIConst.GamePadImgKey.RightShoulder)
end

function Component:UpdateBottomKeyInfo(FocusMode)
  if FocusMode == FocusMode_Resource then
    return
  end
  
  local function BuildOnlyBackKeyInfo()
    return {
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
  
  local bSummonTipsOpen = self:IsSquadSummonTipsOpen() == true
  self.bSummonTipsKeysShown = bSummonTipsOpen
  local BottomKeyInfo
  if bSummonTipsOpen then
    BottomKeyInfo = BuildOnlyBackKeyInfo()
  elseif FocusMode == FocusMode_Squad then
    BottomKeyInfo = BuildOnlyBackKeyInfo()
  elseif FocusMode == FocusMode_LevelInfo or FocusMode == FocusMode_Resource then
    BottomKeyInfo = BuildOnlyBackKeyInfo()
  elseif FocusMode == FocusMode_Reward then
    BottomKeyInfo = BuildOnlyBackKeyInfo()
    table.insert(BottomKeyInfo, 1, {
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonBottom
        }
      },
      Desc = GText("UI_Controller_CheckDetails")
    })
  else
    BottomKeyInfo = self:BuildBottomKeyInfo()
  end
  if IsValid(self.Tab) and self.Tab.UpdateBottomKeyInfo then
    self.Tab:UpdateBottomKeyInfo(BottomKeyInfo)
  end
end

function Component:IsDetailGamepadFocus()
  return self.FocusMode == FocusMode_LevelInfo or self.FocusMode == FocusMode_Reward
end

function Component:IsRestrictedGamepadFocus()
  return self:IsDetailGamepadFocus() or self.FocusMode == FocusMode_Resource
end

function Component:HandleDetailGamepadKey(InKeyName)
  if InKeyName == UIConst.GamePadKey.FaceButtonRight then
    self:BackToLayerList()
  elseif InKeyName == UIConst.GamePadKey.FaceButtonBottom and self.FocusMode == FocusMode_Reward then
    self:OpenRewardTips()
  elseif InKeyName == UIConst.GamePadKey.DPadLeft or InKeyName == UIConst.GamePadKey.DPadRight or InKeyName == UIConst.GamePadKey.DPadUp or InKeyName == UIConst.GamePadKey.DPadDown then
    return false
  end
  return true
end

function Component:RefreshGlobalGamepadKeys()
  local bGamepad = self.CurInputDeviceType == ECommonInputType.Gamepad
  local bShow = bGamepad and not self:IsRestrictedGamepadFocus()
  local Vis = bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed
  if IsValid(self.Tab) then
    self.Tab:UpdateUIStyleInPlatform(bShow)
    local Chat = self.Tab.Group_Chat:GetChildAt(0)
    if IsValid(Chat) then
      Chat:HideWSKey(not bGamepad or bShow)
    end
  end
  if IsValid(self.Tab_Info) then
    self.Tab_Info:UpdateUIStyleInPlatform(bShow, true)
    if #(self.Tab_Info.Tabs or {}) <= 1 then
      if IsValid(self.Tab_Info.Key_Left) then
        self.Tab_Info.Key_Left:SetVisibility(UIConst.VisibilityOp.Collapsed)
      end
      if IsValid(self.Tab_Info.Key_Right) then
        self.Tab_Info.Key_Right:SetVisibility(UIConst.VisibilityOp.Collapsed)
      end
    end
  end
  if IsValid(self.TeamHeadUI) and IsValid(self.TeamHeadUI.Key_GamePad) then
    self.TeamHeadUI.Key_GamePad:SetVisibility(Vis)
  end
  if IsValid(self.DefaultList) then
    local List = self.DefaultList
    if IsValid(List.Key_Default) then
      List.Key_Default:SetVisibility(Vis)
    end
    if IsValid(List.Preview) then
      local Preview = List.Preview
      Preview.Panel_Controller:SetVisibility(bShow and not List.IsShow and Vis or UIConst.VisibilityOp.Collapsed)
      Preview.Key_Controller_Summon:SetVisibility(Vis)
      Preview.Key_Controller_Summon_Switch:SetVisibility(Vis)
    end
  end
  self:SetEnterDungeonKeyVisible(bShow)
end

function Component:EnterResourceFocus()
  local Tab = self.Tab
  local ResourceBar = IsValid(Tab) and Tab.WBP_Com_Tab_ResourceBar or nil
  if not (IsValid(ResourceBar) and ResourceBar:IsVisible()) or not ResourceBar.Panel_ResourceBar:HasAnyChildren() then
    return
  end
  self:UnlockDetailListNavigation()
  self:ClearFloorListNavigationLimit()
  ResourceBar:SetGetReplyOnBack(function()
    if self:IsSquadGamepadOpen() then
      self:ChangeFocusMode(FocusMode_Squad)
      self.DefaultList.Team_Armory:SetFocus()
    else
      self:BackToLayerList()
    end
    return UE4.UWidgetBlueprintLibrary.Handled()
  end)
  self:ChangeFocusMode(FocusMode_Resource)
  Tab:Handle_KeyEventOnGamePad(UIConst.GamePadKey.RightThumb)
end

function Component:ClearResourceGamepadFocus()
  local ResourceBar = IsValid(self.Tab) and self.Tab.WBP_Com_Tab_ResourceBar or nil
  if IsValid(ResourceBar) then
    ResourceBar:SetGetReplyOnBack(nil)
  end
end

function Component:ChangeFocusMode(FocusMode)
  if self.FocusMode ~= FocusMode then
    self:StopJumpFloorLongPress()
    self:StopBagLongPress()
    self.bGamepadUpPressed = false
    self.bGamepadYPressed = false
    if self.bTeamMenuPressed then
      self.bTeamMenuPressed = false
      if IsValid(self.TeamHeadUI) then
        self.TeamHeadUI:DoGamepadBtnRelease()
      end
    end
    if self.PressedKeys then
      self.PressedKeys[UIConst.GamePadKey.DPadLeft] = nil
    end
  end
  self.FocusMode = FocusMode
  self:UpdateBottomKeyInfo(FocusMode)
  self:RefreshControllerVisible()
end

function Component:BP_GetDesiredFocusTarget()
  return self:GetDefaultFocusWidget()
end

function Component:GetDefaultFocusWidget()
  local Entry = self:GetFloorEntryByContent(self.SelectedContent)
  if IsValid(Entry) then
    return Entry
  end
  return nil
end

function Component:FocusSelectedFloor()
  local Content = self.SelectedContent
  local FloorList = self.List_Level
  if Content and IsValid(FloorList) and FloorList.SetSelectedIndex then
    FloorList:SetSelectedIndex(Content.Index)
  end
  local Entry = self:GetFloorEntryByContent(Content)
  if IsValid(Entry) then
    self:RemoveTimer(FloorFocusTimerKey)
    Entry:SetFocus()
    return
  end
  if not IsValid(FloorList) or not Content then
    return
  end
  if FloorList.SetFocusWithIndex then
    FloorList:SetFocusWithIndex(Content.Index)
  end
  FloorList:ScrollIndexIntoView(Content.Index)
  self:RemoveTimer(FloorFocusTimerKey)
  self:AddTimer(self.FloorScrollDelay or 0.05, function()
    if not IsValid(self) or self.SelectedContent ~= Content then
      return
    end
    if IsValid(self.List_Level) and self.List_Level.SetSelectedIndex then
      self.List_Level:SetSelectedIndex(Content.Index)
    end
    local NewEntry = self:GetFloorEntryByContent(Content)
    if IsValid(NewEntry) then
      NewEntry:SetFocus()
    end
  end, false, 0, FloorFocusTimerKey)
end

function Component:SetGamepadDefaultFocus(CurInputType)
  local bGamepad = CurInputType == ECommonInputType.Gamepad or nil == CurInputType and UIUtils.IsGamepadInput()
  if not bGamepad then
    return
  end
  if self:IsSquadGamepadOpen() then
    self:ChangeFocusMode(FocusMode_Squad)
    return
  end
  self:UnlockDetailListNavigation()
  self:ChangeFocusMode(FocusMode_LayerList)
  self:FocusSelectedFloor()
  if self.ApplyFloorListNavigationLimit then
    self:ApplyFloorListNavigationLimit()
  end
end

function Component:BindDetailListGamepadFocus()
  if self.bDetailListGamepadBound then
    return
  end
  if IsValid(self.List_Trial) and self.List_Trial.BP_OnEntryInitialized then
    self.List_Trial.BP_OnEntryInitialized:Add(self, self.OnTrialEntryInitialized)
  end
  if IsValid(self.List_Prop) and self.List_Prop.BP_OnEntryInitialized then
    self.List_Prop.BP_OnEntryInitialized:Add(self, self.OnPropEntryInitialized)
  end
  self.bDetailListGamepadBound = true
end

function Component:UnbindDetailListGamepadFocus()
  if not self.bDetailListGamepadBound then
    return
  end
  if IsValid(self.List_Trial) and self.List_Trial.BP_OnEntryInitialized then
    self.List_Trial.BP_OnEntryInitialized:Remove(self, self.OnTrialEntryInitialized)
  end
  if IsValid(self.List_Prop) and self.List_Prop.BP_OnEntryInitialized then
    self.List_Prop.BP_OnEntryInitialized:Remove(self, self.OnPropEntryInitialized)
  end
  self.bDetailListGamepadBound = false
end

function Component:BindEntryFocus(Entry, FocusMode)
  if not IsValid(Entry) then
    return
  end
  Entry.AbyssFocusMode = FocusMode
  Entry.BP_OnAddedToFocusPath:Add(self, self.OnDetailEntryFocusAdded)
end

function Component:OnTrialEntryInitialized(Content, Entry)
  self:BindEntryFocus(Entry, FocusMode_LevelInfo)
end

function Component:OnPropEntryInitialized(Content, Entry)
  self:BindEntryFocus(Entry, FocusMode_Reward)
end

function Component:OnDetailEntryFocusAdded(Widget)
  if not UIUtils.IsGamepadInput() then
    return
  end
  local FocusMode = Widget and Widget.AbyssFocusMode
  if FocusMode then
    self:ChangeFocusMode(FocusMode)
  end
end

function Component:EnterDetailFocus()
  local TabId = self.CurSubTabId
  local List, FocusMode
  if 1 == TabId then
    List, FocusMode = self.List_Trial, FocusMode_LevelInfo
  elseif 3 == TabId then
    List, FocusMode = self.List_Prop, FocusMode_Reward
  end
  if not IsValid(List) or not List.SetFocusWithIndex then
    return
  end
  if List.GetNumItems and (List:GetNumItems() or 0) <= 0 then
    return
  end
  self:ClearFloorListNavigationLimit()
  self:ChangeFocusMode(FocusMode)
  self:LockDetailListNavigation(List)
  List:SetFocusWithIndex(0)
  self:AddTimer(0.05, function()
    if not (IsValid(self) and IsValid(List)) or self.LockedDetailList ~= List or self.FocusMode ~= FocusMode or not UIUtils.IsGamepadInput() then
      return
    end
    if List.HasFocusedDescendants and not List:HasFocusedDescendants() then
      if List.SetFocus then
        List:SetFocus()
      end
      DebugPrint("[SeasonAbyss] EnterDetailFocus: 详情条目不可聚焦，已退化为聚焦列表；" .. "请给该列表 Entry 蓝图根控件勾上 Is Focusable。TabId:", TabId)
    end
  end, false, 0, "SeasonAbyssDetailFocusCheck")
end

function Component:LockDetailListNavigation(List)
  if not IsValid(List) then
    return
  end
  self:UnlockDetailListNavigation()
  self.LockedDetailList = List
  for _, Direction in ipairs({
    EUINavigation.Left,
    EUINavigation.Right,
    EUINavigation.Up,
    EUINavigation.Down
  }) do
    List:SetNavigationRuleBase(Direction, EUINavigationRule.Stop)
  end
end

function Component:UnlockDetailListNavigation()
  self:RemoveTimer("SeasonAbyssDetailFocusCheck")
  local List = self.LockedDetailList
  self.LockedDetailList = nil
  if not IsValid(List) then
    return
  end
  for _, Direction in ipairs({
    EUINavigation.Left,
    EUINavigation.Right,
    EUINavigation.Up,
    EUINavigation.Down
  }) do
    List:SetNavigationRuleBase(Direction, EUINavigationRule.Escape)
  end
end

function Component:BackToLayerList()
  self:UnlockDetailListNavigation()
  self:ChangeFocusMode(FocusMode_LayerList)
  self:FocusSelectedFloor()
  if self.ApplyFloorListNavigationLimit then
    self:ApplyFloorListNavigationLimit()
  end
end

function Component:OnTabTypeSwitchedForGamepad()
  if self.CurInputDeviceType ~= ECommonInputType.Gamepad then
    return
  end
  if self:IsSquadGamepadOpen() then
    return
  end
  self:BackToLayerList()
end

function Component:ReturnToLayerListAfterFloorChange()
  if self.FocusMode and self.FocusMode ~= FocusMode_LayerList then
    self:BackToLayerList()
  end
end

function Component:IsSquadGamepadOpen()
  local List = self.DefaultList
  if not IsValid(List) then
    return false
  end
  if List:GetVisibility() == UIConst.VisibilityOp.Collapsed then
    return false
  end
  return List.IsShow == true
end

function Component:IsSquadGamepadAvailable()
  local List = self.DefaultList
  if not IsValid(List) then
    return false
  end
  return List:GetVisibility() ~= UIConst.VisibilityOp.Collapsed
end

function Component:OpenSquadGamepad()
  local List = self.DefaultList
  if not self:IsSquadGamepadAvailable() or not List.OnOpenSquadGamepad then
    return
  end
  if self:IsSquadGamepadOpen() then
    return
  end
  self:UnlockDetailListNavigation()
  self:ClearFloorListNavigationLimit()
  self:ChangeFocusMode(FocusMode_Squad)
  List:OnOpenSquadGamepad()
  if not self:IsSquadGamepadOpen() then
    self:BackToLayerList()
  end
end

function Component:CloseSquadGamepad()
  local List = self.DefaultList
  if IsValid(List) and List.IsShow and List.OnCloseSquadGamepad then
    List:OnCloseSquadGamepad()
  end
  if self:IsSquadGamepadOpen() then
    return
  end
  self:BackToLayerList()
end

function Component:RestoreGamepadFocusOnShow()
  if self.CurInputDeviceType ~= ECommonInputType.Gamepad then
    return
  end
  if self:IsSquadGamepadOpen() then
    self:ChangeFocusMode(FocusMode_Squad)
  end
end

function Component:RestoreFocusAfterChat()
  if self.CurInputDeviceType ~= ECommonInputType.Gamepad then
    return
  end
  
  local function TryFocus()
    if not IsValid(self) or self:IsHide() or self.IsBeginToClose or self.IsMarkToRemove then
      return
    end
    if self:HasAnyUserFocus() or self:HasFocusedDescendants() then
      return
    end
    self.PressedKeys = nil
    self.bGamepadUpPressed = false
    self.bGamepadYPressed = false
    if self:IsSquadGamepadOpen() then
      self:RestoreGamepadFocusOnShow()
      return
    end
    self:BackToLayerList()
  end
  
  self:AddTimer(0.1, TryFocus, false, 0, "SeasonAbyssRestoreFocus")
  self:AddTimer(0.35, TryFocus, false, 0, "SeasonAbyssRestoreFocusRetry")
end

function Component:RefreshSquadPresetKeys(InputType)
  local List = self.DefaultList
  if not IsValid(List) or not List.RefreshOpInfoByInputDevice then
    return
  end
  InputType = InputType or self.CurInputDeviceType
  if nil == InputType then
    return
  end
  if self:IsRestrictedGamepadFocus() then
    self:RemoveTimer("SeasonAbyssSquadKeyRefresh")
    return
  end
  List:RefreshOpInfoByInputDevice(InputType, self.CurGamepadName)
  if InputType == ECommonInputType.Gamepad then
    self:AddTimer(0.1, function()
      if not IsValid(self) or not IsValid(self.DefaultList) then
        return
      end
      if self.CurInputDeviceType ~= ECommonInputType.Gamepad or self:IsRestrictedGamepadFocus() then
        return
      end
      if self.DefaultList.RefreshOpInfoByInputDevice then
        self.DefaultList:RefreshOpInfoByInputDevice(ECommonInputType.Gamepad, self.CurGamepadName)
        self:RefreshGlobalGamepadKeys()
      end
    end, false, 0, "SeasonAbyssSquadKeyRefresh")
  end
end

function Component:IsSquadSummonOperable()
  local List = self.DefaultList
  if not IsValid(List) then
    return false
  end
  if List:GetVisibility() == UIConst.VisibilityOp.Collapsed then
    return false
  end
  if self:IsSquadGamepadOpen() then
    return false
  end
  local Preview = List.Preview
  if not IsValid(Preview) then
    return false
  end
  local Panel = Preview.Panel_Summon
  if IsValid(Panel) and Panel:GetVisibility() == UIConst.VisibilityOp.Collapsed then
    return false
  end
  local FloorList = self.List_Level
  if IsValid(FloorList) and FloorList.HasFocusedDescendants and not FloorList:HasFocusedDescendants() then
    return false
  end
  return true
end

function Component:IsSquadSummonTipsOpen()
  local List = self.DefaultList
  if not IsValid(List) then
    return false
  end
  local Preview = List.Preview
  if not IsValid(Preview) then
    return false
  end
  local Btn = Preview.Btn_Qa_Summon
  if not IsValid(Btn) or not Btn.IsMenuAnchorOpen then
    return false
  end
  return Btn:IsMenuAnchorOpen() == true
end

function Component:OpenSquadSummonTips()
  local List = self.DefaultList
  if not IsValid(List) then
    return false
  end
  local Preview = List.Preview
  if not IsValid(Preview) or not Preview.OpenDefaultMenuAnchor then
    return false
  end
  Preview:OpenDefaultMenuAnchor()
  self:UpdateBottomKeyInfo(self.FocusMode)
  return true
end

function Component:CloseSquadSummonTips()
  local List = self.DefaultList
  if IsValid(List) then
    local Preview = List.Preview
    if IsValid(Preview) and Preview.CloseMenuAnchor then
      Preview:CloseMenuAnchor()
    end
  end
  self:UpdateBottomKeyInfo(self.FocusMode)
  self:FocusSelectedFloor()
end

function Component:ToggleSquadSummonSwitch()
  local List = self.DefaultList
  if not IsValid(List) then
    return false
  end
  local Preview = List.Preview
  local Switch = IsValid(Preview) and Preview.Switch_Summon
  if not IsValid(Switch) then
    return false
  end
  local IsChecked = not Switch:GetChecked()
  Switch:SetChecked(IsChecked)
  local Avatar = GWorld:GetAvatar()
  if Avatar and Avatar.SwitchSquadAutoPhantom then
    Avatar:SwitchSquadAutoPhantom(IsChecked)
  end
  return true
end

function Component:SyncBottomKeysAfterSummonTips()
  if not self.bSummonTipsKeysShown then
    return
  end
  if self:IsSquadSummonTipsOpen() then
    return
  end
  self:UpdateBottomKeyInfo(self.FocusMode)
end

function Component:MoveFloorSelection(Step)
  local CfgList = self.FloorCfgList
  local Contents = self.FloorItemContents
  if not CfgList or 0 == #CfgList or not Contents then
    return
  end
  local CurIndex = (self.SelectedIndex or -1) + 1
  if CurIndex < 1 then
    CurIndex = (self:GetFloorIndexById(self:GetDefaultFloorId()) or 0) + 1
  end
  if CurIndex < 1 then
    return
  end
  local NextIndex = CurIndex + Step
  if NextIndex < 1 or NextIndex > #CfgList then
    return
  end
  local Content = Contents[NextIndex]
  if not Content then
    return
  end
  if not self:SelectFloorItem(Content.FloorId, false) then
    return
  end
  if IsValid(self.List_Level) then
    self.List_Level:ScrollIndexIntoView(Content.Index)
  end
  self:FocusSelectedFloor()
end

function Component:Handle_OnGamePadPreview(InKeyName)
  self:SyncBottomKeysAfterSummonTips()
  if self:IsKeyBlockingPopupOpen() then
    DebugPrint("[SeasonAbyss][Bag] 按键被本界面弹层拦截:", InKeyName, "全局MenuAnchor标志(仅参考，不再参与拦截):", tostring(self:IsAnyMenuAnchorOpen()))
    return false
  end
  if self:IsDetailGamepadFocus() then
    return self:HandleDetailGamepadKey(InKeyName)
  end
  if self.FocusMode == FocusMode_Resource then
    return false
  end
  if self:HandleGamepadTabKey(InKeyName) then
    return true
  end
  if InKeyName == UIConst.GamePadKey.SpecialLeft then
    if self:IsDuplicatePreviewKey(InKeyName) then
      return true
    end
    local SystemUIConfig = DataMgr.SystemUI[self.ConfigName or self.WidgetName] or {}
    if SystemUIConfig.IsChat then
      if not TeamController or not TeamController:IsTeamPopupBarOpenInGamepad() then
        EventManager:FireEvent(EventID.OpenChatView, InKeyName)
      end
      return true
    end
  end
  if InKeyName == UIConst.GamePadKey.DPadUp and (self.FocusMode == FocusMode_LayerList or self:IsSquadGamepadOpen()) then
    self.bGamepadUpPressed = true
    self:StartBagLongPress()
    return self.FocusMode == FocusMode_LayerList
  end
  if InKeyName == UIConst.GamePadKey.RightThumb then
    if not self:IsDuplicatePreviewKey(InKeyName) then
      self:EnterResourceFocus()
    end
    return true
  end
  if self.FocusMode == FocusMode_Squad and self:IsSquadGamepadOpen() then
    return false
  end
  local bAlreadyDown = self.PressedKeys and true == self.PressedKeys[InKeyName]
  self.PressedKeys = self.PressedKeys or {}
  self.PressedKeys[InKeyName] = true
  if InKeyName == UIConst.GamePadKey.DPadLeft and self.FocusMode == FocusMode_LayerList then
    if not bAlreadyDown then
      self.bGamepadJumpFloorFired = false
      self:StartJumpFloorLongPress(false)
    end
    return true
  end
  if InKeyName == UIConst.GamePadKey.DPadRight then
    if not self:IsSquadSummonOperable() then
      return false
    end
    if bAlreadyDown then
      return true
    end
    return self:ToggleSquadSummonSwitch()
  end
  local bDedupKey = InKeyName == UIConst.GamePadKey.DPadUp or InKeyName == UIConst.GamePadKey.DPadDown or InKeyName == UIConst.GamePadKey.LeftThumb and self.FocusMode == FocusMode_LayerList or InKeyName == UIConst.GamePadKey.FaceButtonBottom and self.FocusMode == FocusMode_Reward
  if bDedupKey and self:IsDuplicatePreviewKey(InKeyName) then
    return true
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonBottom and self.FocusMode == FocusMode_Reward then
    self:OpenRewardTips()
    return true
  end
  if self.FocusMode == FocusMode_LayerList and InKeyName == UIConst.GamePadKey.LeftThumb then
    self:EnterDetailFocus()
    return true
  end
  if self.FocusMode == FocusMode_LayerList and InKeyName == UIConst.GamePadKey.DPadDown then
    self:MoveFloorSelection(1)
    return true
  end
  return false
end

function Component:IsDuplicatePreviewKey(InKeyName)
  local Now = UE4.UKismetSystemLibrary.GetFrameCount()
  if nil ~= Now and Now == self.LastPreviewKeyTime and InKeyName == self.LastPreviewKeyName then
    return true
  end
  self.LastPreviewKeyTime = Now
  self.LastPreviewKeyName = InKeyName
  return false
end

function Component:StartBagLongPress()
  if self.bBagLongPressActive or self.bBagLongPressFired then
    DebugPrint("[SeasonAbyss][Bag] 长按上未启动：Active/Fired 残留 Active:", tostring(self.bBagLongPressActive), "Fired:", tostring(self.bBagLongPressFired))
    return
  end
  self.bBagLongPressActive = true
  self.bBagLongPressFired = false
  DebugPrint("[SeasonAbyss][Bag] 长按上启动，阈值:", BagLongPressInterval)
  self:AddTimer(BagLongPressInterval, function()
    if not IsValid(self) then
      return
    end
    self.bBagLongPressActive = false
    self.bBagLongPressFired = true
    DebugPrint("[SeasonAbyss][Bag] 长按上到达阈值，打开赛季背包")
    self:OpenSeasonBag()
  end, false, 0, BagLongPressTimerKey, true)
end

function Component:StopBagLongPress()
  self:RemoveTimer(BagLongPressTimerKey)
  self.bBagLongPressActive = false
  self.bBagLongPressFired = false
end

function Component:Handle_OnGamePadUp(InKeyName)
  if InKeyName == self.LastPreviewKeyName then
    self.LastPreviewKeyName = nil
    self.LastPreviewKeyTime = nil
  end
  if self:IsDetailGamepadFocus() then
    return true
  end
  if self.FocusMode == FocusMode_Resource then
    return false
  end
  local bLeftPressed = self.PressedKeys and self.PressedKeys[UIConst.GamePadKey.DPadLeft] == true
  if self.PressedKeys then
    self.PressedKeys[InKeyName] = false
  end
  if InKeyName == UIConst.GamePadKey.DPadLeft then
    local bPressed = bLeftPressed
    local bFired = self.bGamepadJumpFloorFired
    self:StopJumpFloorLongPress()
    self.bGamepadJumpFloorFired = false
    if bPressed and not bFired and not self:IsKeyBlockingPopupOpen() and self:IsSquadSummonOperable() then
      self:OpenSquadSummonTips()
    end
    return
  end
  if InKeyName == UIConst.GamePadKey.SpecialRight then
    local TeamHeadUI = self.TeamHeadUI
    if self.bTeamMenuPressed then
      self.bTeamMenuPressed = false
      if IsValid(TeamHeadUI) and TeamHeadUI.DoGamepadBtnRelease then
        TeamHeadUI:DoGamepadBtnRelease()
      end
    end
    if IsValid(TeamHeadUI) and TeamHeadUI.bIsFocusable then
      return
    end
    if self:IsSquadGamepadOpen() then
      self:CloseSquadGamepad()
    else
      self:OpenSquadGamepad()
    end
    return
  end
  if InKeyName == UIConst.GamePadKey.DPadUp then
    local bPressed = self.bGamepadUpPressed
    local bFired = self.bBagLongPressFired
    self.bGamepadUpPressed = false
    self:StopBagLongPress()
    if bPressed and not bFired and self.FocusMode == FocusMode_LayerList then
      self:MoveFloorSelection(-1)
    end
    return
  end
  if self.FocusMode == FocusMode_Squad and self:IsSquadGamepadOpen() then
    return
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonTop then
    local bPressed = self.bGamepadYPressed
    self.bGamepadYPressed = false
    if bPressed and not self:IsKeyBlockingPopupOpen() then
      if self.FocusMode == FocusMode_LayerList then
        self:OnClickSolo()
      elseif self.FocusMode == FocusMode_Reward then
        self:OpenRewardTips()
      end
    end
    return
  end
end

function Component:Handle_OnGamePadDown(InKeyName)
  if InKeyName == UIConst.GamePadKey.FaceButtonRight and self:IsSquadSummonTipsOpen() then
    self:CloseSquadSummonTips()
    return true
  end
  self:SyncBottomKeysAfterSummonTips()
  if self:IsKeyBlockingPopupOpen() then
    return false
  end
  if self:IsDetailGamepadFocus() then
    return self:HandleDetailGamepadKey(InKeyName)
  end
  if self.FocusMode == FocusMode_Resource then
    return false
  end
  if InKeyName == UIConst.GamePadKey.RightThumb then
    if not self:IsDuplicatePreviewKey(InKeyName) then
      self:EnterResourceFocus()
    end
    return true
  end
  if InKeyName == UIConst.GamePadKey.DPadUp and (self.FocusMode == FocusMode_LayerList or self:IsSquadGamepadOpen()) and not self.bGamepadUpPressed then
    DebugPrint("[SeasonAbyss][Bag] 上键经由 KeyDown 到达（Preview 未收到），兜底启动长按")
    self.bGamepadUpPressed = true
    self:StartBagLongPress()
    return true
  end
  if InKeyName == UIConst.GamePadKey.SpecialRight then
    if not self.bTeamMenuPressed then
      self.bTeamMenuPressed = true
      local TeamHeadUI = self.TeamHeadUI
      if IsValid(TeamHeadUI) and TeamHeadUI.DoGamepadBtnPress then
        TeamHeadUI:DoGamepadBtnPress()
      end
    end
    return true
  end
  if self:HandleGamepadTabKey(InKeyName) then
    return true
  end
  if self.FocusMode == FocusMode_Squad and self:IsSquadGamepadOpen() then
    if InKeyName == UIConst.GamePadKey.FaceButtonRight and IsValid(self.TeamHeadUI) and self.TeamHeadUI.bIsFocusable then
      self.TeamHeadUI.bIsFocusable = false
      self.DefaultList.Team_Armory:SetFocus()
      return true
    end
    if InKeyName == UIConst.GamePadKey.FaceButtonRight then
      self:CloseSquadGamepad()
      return true
    end
    return false
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonTop then
    self.bGamepadYPressed = true
    return true
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonRight then
    local TeamHeadUI = self.TeamHeadUI
    if IsValid(TeamHeadUI) and TeamHeadUI.bIsFocusable then
      self:BackToLayerList()
      return true
    end
    if self.FocusMode == FocusMode_LayerList then
      self:OnReturnKeyDown()
    else
      self:BackToLayerList()
    end
    return true
  end
  if self.FocusMode == FocusMode_LayerList then
    if InKeyName == UIConst.GamePadKey.FaceButtonLeft then
      self:OpenRanking()
      return true
    end
    return false
  end
  return false
end

function Component:HandleGamepadTabKey(InKeyName)
  local bShoulder = InKeyName == UIConst.GamePadKey.LeftShoulder or InKeyName == UIConst.GamePadKey.RightShoulder
  local bTrigger = InKeyName == UIConst.GamePadKey.LeftTriggerThreshold or InKeyName == UIConst.GamePadKey.RightTriggerThreshold
  if not bTrigger and (not bShoulder or self.FocusMode ~= FocusMode_LayerList and not self:IsSquadGamepadOpen()) then
    return false
  end
  if self:IsDuplicatePreviewKey(InKeyName) then
    return true
  end
  if bShoulder then
    self:OnClickSwitchTab(self.CurTabType)
  else
    self:SwitchDetailTab(InKeyName == UIConst.GamePadKey.RightTriggerThreshold)
  end
  return true
end

function Component:SwitchDetailTab(bToRight)
  if not IsValid(self.Tab_Info) then
    return
  end
  if bToRight then
    self.Tab_Info:TabToRight()
  else
    self.Tab_Info:TabToLeft()
  end
end

function Component:OnDetailTabChangedForGamepad()
  if self.CurInputDeviceType ~= ECommonInputType.Gamepad then
    return
  end
  self:RefreshControllerVisible()
  if self.FocusMode ~= FocusMode_LevelInfo and self.FocusMode ~= FocusMode_Reward then
    return
  end
  self:UnlockDetailListNavigation()
  if 1 == self.CurSubTabId or 3 == self.CurSubTabId then
    self:EnterDetailFocus()
    if not self.LockedDetailList then
      self:BackToLayerList()
    end
  else
    self:BackToLayerList()
  end
end

function Component:IsAnyMenuAnchorOpen()
  local UIMgr = UIManager(self)
  if UIMgr and UIMgr.IsHaveMenuAnchorOpen then
    return UIMgr:IsHaveMenuAnchorOpen() == true
  end
  return false
end

function Component:IsKeyBlockingPopupOpen()
  if self:IsSquadSummonTipsOpen() then
    return true
  end
  local Anchor = self.TipsProvider and self:GetEntryMenuAnchor(self.TipsProvider)
  if IsValid(Anchor) and Anchor.IsOpen then
    return Anchor:IsOpen() == true
  end
  return false
end

function Component:OpenRewardTips()
  local Entry = self:ResolveRewardEntry()
  local Provider = self:ResolveItemMenuProvider(Entry)
  if not Provider then
    DebugPrint("[SeasonAbyss] OpenRewardTips: 没有可打开详情的奖励条目", "Entry:", IsValid(Entry), "NumItems:", self:GetRewardItemCount())
    if IsValid(Entry) then
      Entry:SetFocus()
    end
    return
  end
  self.TipsOwnerEntry = Entry
  self.TipsProvider = Provider
  Provider:OpenItemMenu()
  local MenuAnchor = self:GetEntryMenuAnchor(Provider)
  if MenuAnchor and MenuAnchor.OnMenuOpenChanged then
    MenuAnchor.OnMenuOpenChanged:Remove(self, self.OnRewardTipsMenuChanged)
    MenuAnchor.OnMenuOpenChanged:Add(self, self.OnRewardTipsMenuChanged)
  end
  self:AddTimer(0.05, function()
    if not IsValid(self) then
      return
    end
    local Anchor = self:GetEntryMenuAnchor(self.TipsProvider) or self:GetEntryMenuAnchor(self.TipsOwnerEntry)
    local Tips = Anchor and Anchor.CommonItemDetails or nil
    if IsValid(Tips) and Tips.SetFocus then
      Tips:SetFocus()
    end
  end, false, 0, "SeasonAbyssRewardTipsFocus")
end

function Component:ResolveRewardEntry()
  local Entry = self:GetFocusedRewardEntry()
  if IsValid(Entry) then
    return Entry
  end
  local List = self.List_Prop
  if not IsValid(List) or self:GetRewardItemCount() <= 0 then
    return nil
  end
  local GetEntry = UE4.URuntimeCommonFunctionLibrary and UE4.URuntimeCommonFunctionLibrary.GetEntryWidgetFromItem
  if not GetEntry then
    return nil
  end
  local FirstEntry = GetEntry(List, 0)
  if IsValid(FirstEntry) then
    return FirstEntry
  end
  return nil
end

function Component:GetRewardItemCount()
  local List = self.List_Prop
  if IsValid(List) and List.GetNumItems then
    return List:GetNumItems() or 0
  end
  return 0
end

function Component:ResolveItemMenuProvider(Widget, Depth)
  if not (Widget and IsValid(Widget)) or (Depth or 0) > 2 then
    return nil
  end
  if Widget.OpenItemMenu then
    return Widget
  end
  local Children = {}
  if Widget.WidgetTree and Widget.WidgetTree.RootWidget then
    table.insert(Children, Widget.WidgetTree.RootWidget)
  end
  if Widget.GetChildrenCount and Widget.GetChildAt then
    for Index = 0, Widget:GetChildrenCount() - 1 do
      table.insert(Children, Widget:GetChildAt(Index))
    end
  end
  for _, Child in ipairs(Children) do
    local Found = self:ResolveItemMenuProvider(Child, (Depth or 0) + 1)
    if Found then
      return Found
    end
  end
  return nil
end

function Component:GetFocusedRewardEntry()
  local List = self.List_Prop
  if not IsValid(List) or not List.GetDisplayedEntryWidgets then
    return nil
  end
  local FirstEntry
  for _, Entry in pairs(List:GetDisplayedEntryWidgets() or {}) do
    if IsValid(Entry) then
      FirstEntry = FirstEntry or Entry
      if Entry.HasAnyUserFocus and Entry:HasAnyUserFocus() or Entry.HasFocusedDescendants and Entry:HasFocusedDescendants() then
        return Entry
      end
    end
  end
  return FirstEntry
end

function Component:GetEntryMenuAnchor(Entry)
  if not Entry or not IsValid(Entry) then
    return nil
  end
  local Item = Entry.Item
  local MenuAnchor = Item and Item.ItemDetails_MenuAnchor or nil
  return MenuAnchor and MenuAnchor.ItemDetailsMenuAnchor or nil
end

function Component:OnRewardTipsMenuChanged()
  local Entry = self.TipsOwnerEntry
  local MenuAnchor = self:GetEntryMenuAnchor(self.TipsProvider) or self:GetEntryMenuAnchor(Entry)
  if MenuAnchor and MenuAnchor.IsOpen and MenuAnchor:IsOpen() then
    return
  end
  if MenuAnchor and MenuAnchor.OnMenuOpenChanged then
    MenuAnchor.OnMenuOpenChanged:Remove(self, self.OnRewardTipsMenuChanged)
  end
  self.TipsOwnerEntry = nil
  self.TipsProvider = nil
  if self.RestoreMouseCursor then
    self:RestoreMouseCursor()
  end
  if IsValid(Entry) then
    Entry:SetFocus()
  end
end

return Component
