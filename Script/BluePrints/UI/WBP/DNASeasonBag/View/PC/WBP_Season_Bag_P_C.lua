require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local SeasonBagInput = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagInput")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.UI.WBP.DNASeasonBag.View.WBP_Season_Bag_Base_C")
M._components = {
  "BluePrints.UI.KeyInputComponent",
  "BluePrints.UI.WBP.DNASeasonBag.View.PC.WBP_Season_Bag_P_C_GamepadComp"
}
local AttributeKey = UIConst.GamePadKey.FaceButtonTop

local function AttributeKeyWidget(View)
  local Button = SeasonBagUI.Get(View.Parts.EquipmentPanel, "Btn_Detail")
  return IsValid(Button) and Button.Key_GamePad or nil
end

function M:Init(OwnerPanel, Options)
  local bReady, Reason = M.Super.Init(self, OwnerPanel, Options)
  if bReady then
    self:InitListenEvent()
    self:BindRightPanelLeftNavigation()
    self.bSellBackpackLocked = SeasonBagController:GetState().bSellBackpackLocked
  end
  self:AddLongPressEvent(AttributeKey, Const.LongPressThreshold, self.OnAttributeLongPressStart, self.OnAttributeLongPressCancel, self.OnAttributeLongPressEnd)
  self:InitBagGamepad()
  local KeyWidget = AttributeKeyWidget(self)
  if KeyWidget then
    KeyWidget:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonTop
        }
      },
      bLongPress = true
    })
  end
  return bReady, Reason
end

function M:OnAttributeLongPressStart()
  if SeasonBagController.LeftPanel ~= SeasonBagCommon.LeftPanel.None then
    return
  end
  self.bAttributeLongPressing = true
  local KeyWidget = AttributeKeyWidget(self)
  if KeyWidget then
    KeyWidget:OnButtonPressed(false, true, 0, self:GetLongPressAnimationTime(AttributeKey))
  end
end

function M:OnAttributeLongPressCancel()
  if not self.bAttributeLongPressing then
    return
  end
  self.bAttributeLongPressing = nil
  local KeyWidget = AttributeKeyWidget(self)
  if KeyWidget then
    KeyWidget:OnButtonReleased()
    KeyWidget:StopAllAnimations()
    KeyWidget:PlayAnimation(KeyWidget.Normal)
  end
end

function M:OnAttributeLongPressEnd()
  self:OnAttributeLongPressCancel()
  if SeasonBagController.LeftPanel == SeasonBagCommon.LeftPanel.None then
    self:OnClickAttribute()
  end
end

function M:OnPreviewKeyDown(Geometry, Event)
  if self.IsResourceBarFocused and self:IsResourceBarFocused() then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  local Key = UE4.UKismetInputLibrary.GetKey(Event)
  local KeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(Key)
  if self.IsItemTipsAccessFocused and self:IsItemTipsAccessFocused() then
    if self:HandleGamepadTipsBackKey(KeyName) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  if not SeasonBagInput.IsInputBlocked(self) then
    local CraftStash = self.Parts and self.Parts.CraftStash
    if IsValid(CraftStash) and CraftStash.HandleInlayMaskBackKey and CraftStash:HandleInlayMaskBackKey(KeyName) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
    if self:HandleGamepadTipsBackKey(KeyName) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
  end
  if (self.bFixedTipsComparisonDPadUpTracking or not SeasonBagInput.IsInputBlocked(self)) and self:HandleFixedTipsPreviewKey(Geometry, Event) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  if "SpaceBar" == KeyName and not SeasonBagInput.IsInputBlocked(self) then
    self:ToggleTargetFavorite()
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  local Panel = self:GetActiveLeftPanel()
  if IsValid(Panel) and Panel.Handle_OnPreviewKeyDown and Panel:Handle_OnPreviewKeyDown(KeyName) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return SeasonBagInput.PreviewKeyDown(self, Geometry, Event) or UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:RefreshOpInfoByInputDevice(CurInputDevice, CurGamepadName)
  self:OnUpdateUIStyleByInputTypeChange(CurInputDevice, CurGamepadName)
end

function M:RefreshEmptyGamepadHover()
  if not self.GetCellGroups then
    return
  end
  for _, Widgets in ipairs(self:GetCellGroups()) do
    for _, Widget in pairs(Widgets) do
      if IsValid(Widget) and Widget.ApplyEmptyGamepadHover then
        Widget:ApplyEmptyGamepadHover()
      end
    end
  end
end

function M:OnUpdateUIStyleByInputTypeChange(CurInputType, CurGamepadName)
  if CurInputType ~= ECommonInputType.Gamepad then
    self:ClearRecycleAcceptRepeat()
  end
  if M.Super and M.Super.OnUpdateUIStyleByInputTypeChange then
    M.Super.OnUpdateUIStyleByInputTypeChange(self, CurInputType, CurGamepadName)
  end
  self.CurInputDeviceType, self.CurGamepadName = CurInputType, CurGamepadName
  local CraftStash = self:GetActiveLeftPanel()
  if IsValid(CraftStash) and CraftStash.OnInputDeviceChanged then
    CraftStash:OnInputDeviceChanged(CurInputType)
  end
  local Craft = self:GetCraftWidget()
  if IsValid(Craft) and Craft.OnUpdateUIStyleByInputTypeChange then
    Craft:OnUpdateUIStyleByInputTypeChange(CurInputType, CurGamepadName)
  end
  self:RefreshSideTabKey(CurInputType)
  local bCovered = IsValid(SeasonBagController.DetailView) or self.IsInit and UIManager(self):GetLastestAndFocusableUIWidgetObj() ~= self
  if ModController:IsMobile() or bCovered then
    self:RefreshEmptyGamepadHover()
    return
  end
  self.bGamepadBagTipsEnabled = false
  self:CloseBagTips()
  if CurInputType == ECommonInputType.Gamepad then
    self:FocusGamepadOnInputSwitch()
  else
    self:ResolveBagTips(SeasonBagController:GetState())
    self:UpdateBottomKeyInfo()
  end
  self:RefreshEmptyGamepadHover()
end

function M:OnKeyDown(Geometry, Event)
  if self.IsResourceBarFocused and self:IsResourceBarFocused() then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  if self.IsItemTipsAccessFocused and self:IsItemTipsAccessFocused() then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  local Key = UE4.UKismetInputLibrary.GetKey(Event)
  local Name = UE4.UFormulaFunctionLibrary.Key_GetFName(Key)
  if self:HandleItemTipsViewKey(Name) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  if self:HandleFixedTipsKeyDown(Name) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return SeasonBagInput.KeyDown(self, Geometry, Event)
end

function M:OnKeyUp(Geometry, Event)
  local Key = UE4.UKismetInputLibrary.GetKey(Event)
  local Name = UE4.UFormulaFunctionLibrary.Key_GetFName(Key)
  local bLockAfterMaterialPress = Name == UIConst.GamePadKey.FaceButtonLeft and self.bMaterialLongPressing == true
  if self:HandleFixedTipsKeyUp(Name) then
    SeasonBagInput.KeyUp(self, Geometry, Event)
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  local Reply = SeasonBagInput.KeyUp(self, Geometry, Event)
  if bLockAfterMaterialPress then
    self:OnGamepadFaceButtonLeftClick()
  end
  return Reply
end

function M:OnMouseWheel(Geometry, MouseEvent)
  local MainTips = self:GetActiveFixedTips()
  if MainTips and MainTips.HandleScrollMouseWheel and MainTips:HandleScrollMouseWheel(MouseEvent) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnAnalogValueChanged(Geometry, InAnalogInputEvent)
  local MainTips = self:GetActiveFixedTips()
  if MainTips and MainTips.HandleScrollAnalog and MainTips:HandleScrollAnalog(InAnalogInputEvent) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return SeasonBagInput.AnalogValueChanged(self, Geometry, InAnalogInputEvent) or UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:CycleBagPage(Direction)
  local Pages = SeasonBagController:GetModel():GetPages(SeasonBagCommon.ContainerType.Bag)
  if 0 == #Pages then
    return
  end
  local Current = 1
  for Index, Page in ipairs(Pages) do
    if Page.PageIndex == SeasonBagController.BagPageIndex then
      Current = Index
      break
    end
  end
  local Target = Pages[(Current - 1 + Direction) % #Pages + 1]
  SeasonBagController:SelectPage(SeasonBagCommon.ContainerType.Bag, Target.PageIndex)
end

function M:ToggleTargetFavorite()
  local Cell = self:GetHoveredCell()
  local Slot
  if Cell and not Cell.NotInteractive then
    Slot = Cell.Content and Cell.Content.SeasonBagSlot
  else
    Slot = SeasonBagController.Selection
  end
  local Model = SeasonBagController:GetModel()
  if not Model:IsSelectionValid(Slot) then
    return
  end
  local Info = Model:GetSlot(Slot.ContainerType, Slot.PageIndex, Slot.SlotIndex)
  if Info and Info.bEquip then
    self:ReportRequestResult(SeasonBagController:RequestSetFavorite(Info, not Info.bLocked))
  end
end

function M:SetHoveredCell(Cell)
  self.HoveredCell = Cell
end

function M:ClearHoveredCell(Cell)
  if self.HoveredCell == Cell then
    self.HoveredCell = nil
  end
end

function M:GetHoveredCell()
  local Cell = self.HoveredCell
  if IsValid(Cell) and Cell:IsHovered() then
    return Cell
  end
  return nil
end

function M:DetachController()
  M.Super.DetachController(self)
  self.HoveredCell = nil
end

function M:Destruct()
  self:ReleaseBagGamepad()
  M.Super.Destruct(self)
end

function M:InitListenEvent()
  if ModController:IsMobile() then
    return
  end
  self.RoutedLongPressEvents = {}
end

function M:RegisterRoutedLongPressEvent(KeyName, Owner, StartCallback, CancelCallback, EndCallback)
  if not KeyName or not IsValid(Owner) then
    return false
  end
  self.RoutedLongPressEvents = self.RoutedLongPressEvents or {}
  self.RoutedLongPressEvents[KeyName] = {
    Owner = Owner,
    StartCallback = StartCallback,
    CancelCallback = CancelCallback,
    EndCallback = EndCallback
  }
  self:AddLongPressEvent(KeyName, Const.LongPressThreshold, function()
    self:DispatchRoutedLongPressEvent(KeyName, "StartCallback")
  end, function()
    self:DispatchRoutedLongPressEvent(KeyName, "CancelCallback")
  end, function()
    self:DispatchRoutedLongPressEvent(KeyName, "EndCallback")
  end)
  return true
end

function M:UnregisterRoutedLongPressEvent(KeyName, Owner)
  local Event = self.RoutedLongPressEvents and self.RoutedLongPressEvents[KeyName]
  if not Event or Event.Owner ~= Owner then
    return false
  end
  self.RoutedLongPressEvents[KeyName] = nil
  self:RemoveLongPressEvent(KeyName)
  if KeyName == UIConst.GamePadKey.FaceButtonLeft and self.BindFaceButtonLeftDefault then
    self:BindFaceButtonLeftDefault()
  end
  return true
end

function M:DispatchRoutedLongPressEvent(KeyName, CallbackName)
  local Event = self.RoutedLongPressEvents and self.RoutedLongPressEvents[KeyName]
  local Callback = Event and Event[CallbackName]
  if IsValid(Event and Event.Owner) and Callback then
    Callback(Event.Owner)
  end
end

function M:CanApplyGamepadFocus()
  return IsValid(self) and UIUtils.IsGamepadInput() and UIManager(self):GetLastestAndFocusableUIWidgetObj() == self
end

function M:SetFocus_Lua()
  if UIUtils.IsGamepadInput() then
    self:SetGamepadDefaultFocus()
  end
end

function M:GetActiveLeftPanel()
  local State = SeasonBagController:GetState()
  if State.LeftPanel == SeasonBagCommon.LeftPanel.None then
    return nil
  end
  local Panel = self.Parts and self.Parts.CraftStash
  return IsValid(Panel) and Panel or nil
end

function M:GetRightPanelFocusWidget()
  local State = SeasonBagController:GetState()
  local Parts = self.Parts or {}
  local Panel = not State.bSellBackpackLocked and State.RightPanel == SeasonBagCommon.RightPanel.Equipping and Parts.Equipping or Parts.Backpack
  if not IsValid(Panel) then
    return nil
  end
  local Target = Panel.BP_GetDesiredFocusTarget and Panel:BP_GetDesiredFocusTarget() or nil
  return IsValid(Target) and Target or Panel
end

function M:NavigateToCraftFocusWidget()
  local Craft = self:GetCraftWidget()
  local Target = IsValid(Craft) and Craft:GetGamepadFocusTarget()
  if IsValid(Target) then
    self:NotifyActivePanelGamepadFocusTarget(Target)
  end
  return Target
end

function M:NavigateFromBagLeftEdge()
  local LeftPanel = SeasonBagController.LeftPanel
  if LeftPanel == SeasonBagCommon.LeftPanel.Stash then
    return self:GetStashTopRightTarget()
  end
  if LeftPanel == SeasonBagCommon.LeftPanel.Craft then
    return self:NavigateToCraftFocusWidget()
  end
  return self:GetNearestEquipmentTarget()
end

function M:NavigateToRightPanelFocusWidget()
  local Target = self:GetRightPanelFocusWidget()
  if IsValid(Target) then
    self:NotifyActivePanelGamepadFocusTarget(Target)
  end
  return Target
end

function M:BindRightPanelLeftNavigation()
  local Parts = self.Parts or {}
  local Backpack = Parts.Backpack
  if IsValid(Backpack) and Backpack.BindLeftNavigationRuleCustom then
    Backpack:BindLeftNavigationRuleCustom(self, self.NavigateFromBagLeftEdge)
  end
  local Equipping = Parts.Equipping
  if IsValid(Equipping) and Equipping.BindLeftNavigationRuleCustom then
    Equipping:BindLeftNavigationRuleCustom(self, self.NavigateFromBagLeftEdge)
  end
end

function M:BP_GetDesiredFocusTarget()
  if not UIUtils.IsGamepadInput() then
    return self
  end
  return self:GetRightPanelFocusWidget() or self
end

function M:OnMouseButtonDown(MyGeometry, MouseEvent)
  local Reply = M.Super.OnMouseButtonDown(self, MyGeometry, MouseEvent)
  if not self:GetHoveredCell() then
    self:ClearSelectionByPress(false, MouseEvent)
  end
  return Reply
end

function M:FocusList(List)
  if not self:CanApplyGamepadFocus() or not IsValid(List) then
    return false
  end
  if List.SetFocusWithIndex then
    List:SetFocusWithIndex()
  else
    List:SetFocus()
  end
  return true
end

function M:NotifyActivePanelGamepadFocusTarget(Target)
  local Panel = self:GetActiveLeftPanel()
  if IsValid(Panel) and Panel.OnGamepadFocusTargetChanged then
    Panel:OnGamepadFocusTargetChanged(Target)
  end
  self:UpdateBottomKeyInfo()
end

function M:FocusRightPanelGamepad()
  local Target = self:GetRightPanelFocusWidget()
  if not self:FocusList(Target) then
    return false
  end
  self:NotifyActivePanelGamepadFocusTarget(Target)
  return true
end

function M:SetGamepadDefaultFocus()
  self:FocusRightPanelGamepad()
end

function M:OnSeasonBagStateRefreshed(State)
  local Craft = self:GetCraftWidget()
  if IsValid(Craft) and Craft.OnSeasonBagStateRefreshed then
    Craft:OnSeasonBagStateRefreshed(State)
  end
end

function M:ApplyPanelMotion(State)
  local None = SeasonBagCommon.LeftPanel.None
  local bLeftOpenChanged = self.ShownLeftPanel ~= nil and self.ShownLeftPanel ~= None ~= (State.LeftPanel ~= None)
  M.Super.ApplyPanelMotion(self, State)
  if bLeftOpenChanged then
    self:DisableGamepadBagTips(false)
  end
end

function M:NotifyOnDetailRequested(Panel)
  if Panel ~= SeasonBagCommon.DetailPanel.Material and Panel ~= SeasonBagCommon.DetailPanel.Temporary then
    return
  end
  self:DisableGamepadBagTips(true)
end

function M:ResolveBagTips(State)
  M.Super.ResolveBagTips(self, State)
  if UIUtils.IsGamepadInput() and self:IsGamepadBagTipsEnabled() and not IsValid(SeasonBagController.DetailView) then
    self:SyncGamepadBagTips()
  end
end

function M:NotifyOnDataChanged()
  self:SyncGamepadSelection()
  M.Super.NotifyOnDataChanged(self)
end

function M:NotifyOnStateChanged()
  M.Super.NotifyOnStateChanged(self)
  self:OnBagGamepadStateChanged()
  local State = SeasonBagController:GetState()
  self:OnSeasonBagStateRefreshed(State)
  local bEnteredSellBackpackLock = State.bSellBackpackLocked and not self.bSellBackpackLocked
  self.bSellBackpackLocked = State.bSellBackpackLocked
  if bEnteredSellBackpackLock and UIUtils.IsGamepadInput() then
    self:SetGamepadDefaultFocus()
  end
  self:UpdateBottomKeyInfo()
end

function M:SetDetailBottomKeyInfo(Owner, Items)
  self.DetailBottomKeyInfoOwner = Owner
  self.DetailBottomKeyInfo = Items
  self:UpdateBottomKeyInfo()
end

function M:BindFixedTipsOperation(Tips)
  local Button = Tips and Tips.Btn01_Mod
  if not IsValid(Button) or not Button.BindEventOnClicked then
    return
  end
  if Button.UnBindEventOnClickedByObj then
    Button:UnBindEventOnClickedByObj(self)
  end
  Button:BindEventOnClicked(self, self.OnFixedTipsOperationRequested)
end

function M:UnbindFixedTipsOperation(Tips)
  local Button = Tips and Tips.Btn01_Mod
  if IsValid(Button) and Button.UnBindEventOnClickedByObj then
    Button:UnBindEventOnClickedByObj(self)
  end
end

function M:OpenBagTips(Request)
  local bOpened = M.Super.OpenBagTips(self, Request)
  if not bOpened then
    return false
  end
  local Active = self.ActiveBagTips
  if Active and Active.bEquipTips then
    self:BindFixedTipsOperation(Active.MainTips)
    self:UpdateBottomKeyInfo()
  else
    self:UpdateBagBottomKeys()
  end
  return true
end

function M:CloseBagTips(Requester)
  local Active = self.ActiveBagTips
  if Active and Active.bEquipTips then
    self:UnbindFixedTipsOperation(Active.MainTips)
  end
  if not M.Super.CloseBagTips(self, Requester) then
    return false
  end
  self:ClearDetailBottomKeyInfo(Active.MainTips)
  self:UpdateBottomKeyInfo()
  return true
end

function M:ClearDetailBottomKeyInfo(Owner)
  if self.DetailBottomKeyInfoOwner ~= Owner then
    return
  end
  self.DetailBottomKeyInfoOwner = nil
  self.DetailBottomKeyInfo = nil
  self:UpdateBottomKeyInfo()
end

function M:GetDefaultGamepadBottomKeyInfo()
  return {
    {
      Id = "LeftThumb",
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.LeftThumb
        }
      },
      Desc = GText("UI_Controller_CheckDetails")
    },
    {
      Id = "MenuLong",
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.SpecialRight
        }
      },
      Desc = GText("UI_SeasonBag_Sort"),
      bLongPress = true
    },
    {
      Id = "Favorite",
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonLeft
        }
      },
      Desc = GText("UI_CustomLayout_WidgetName29")
    },
    {
      Id = "Accept",
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonBottom
        }
      },
      Desc = GText("UI_EquipCraft_EquipPanelTitle")
    },
    {
      Id = "Back",
      KeyInfoList = {
        {
          Type = "Text",
          Text = "Esc",
          ClickCallback = self.NavigateBack,
          Owner = self
        }
      },
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonRight,
          ClickCallback = self.NavigateBack,
          Owner = self
        }
      },
      Desc = GText("UI_BACK")
    }
  }
end

function M:UpdateBottomKeyInfo()
  local Tab = self.TopTab or self.ComTab
  if not IsValid(Tab) or not Tab.UpdateBottomKeyInfo then
    return
  end
  if self.IsResourceBarFocused and self:IsResourceBarFocused() then
    self:ClearBottomKeysForResourceBar()
    return
  end
  self.SortBottomKeyIndex = nil
  local bGamepad = UIUtils.IsGamepadInput()
  if bGamepad and self.DetailBottomKeyInfo then
    Tab:UpdateBottomKeyInfo(self.DetailBottomKeyInfo)
    return
  end
  local Panel = self:GetActiveLeftPanel()
  if IsValid(Panel) and Panel.GetGamepadBottomKeyInfo then
    local State = SeasonBagController:GetState()
    local PanelItems = Panel:GetGamepadBottomKeyInfo(State)
    if PanelItems then
      Tab:UpdateBottomKeyInfo(PanelItems)
      return
    end
  end
  if bGamepad then
    self:WriteFocusBottomKeyInfo(Tab)
    return
  end
  Tab:UpdateBottomKeyInfo(self:GetDefaultGamepadBottomKeyInfo())
end

AssembleComponents(M)
return M
