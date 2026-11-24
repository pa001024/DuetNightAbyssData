require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local CraftIdToHintTextId = {
  [0] = "UI_EquipCraft_RecycleSellHolder",
  [CommonConst.DNASeasonEquipCraftType.Masterwork] = "UI_EquipCraft_RefinePlaceHolder",
  [CommonConst.DNASeasonEquipCraftType.FinalMasterwork] = "UI_EquipCraft_RefinePlaceHolder",
  [CommonConst.DNASeasonEquipCraftType.Tempering] = "UI_EquipCraft_TemperPlaceHolder",
  [CommonConst.DNASeasonEquipCraftType.Enchant] = "UI_EquipCraft_EnchantPlaceHolder",
  [CommonConst.DNASeasonEquipCraftType.CreateSocket] = "UI_EquipCraft_SocketPlaceHolder",
  [CommonConst.DNASeasonEquipCraftType.EquipInlay] = "UI_EquipCraft_SocketPlaceHolder",
  [CommonConst.DNASeasonEquipCraftType.UnEquipInlay] = "UI_EquipCraft_SocketPlaceHolder"
}

local function SetButtonText(Widget, Text)
  if not IsValid(Widget) then
    return
  end
  if Widget.SetText then
    Widget:SetText(Text)
  else
    SeasonBagUI.SetText(SeasonBagUI.Get(Widget, "Text_Button"), Text)
  end
end

function M:Initialize(Initializer)
  self.OwnerPanel, self.BagTipsType, self.Bindings, self.ItemContent, self.CurrentView, self.CurrentState = nil, nil, {}, nil, nil, nil
  self.FocusSlotSelectedWidget = nil
  self.bBusyConfirmRequested = false
end

function M:Init(OwnerPanel, BagTipsType)
  self:DetachCraftPanel()
  self.OwnerPanel, self.BagTipsType = OwnerPanel, BagTipsType
  SeasonBagUI.BindNamed(self, "Btn_Confirm", self.OnConfirm, nil, true)
  local Confirm = SeasonBagUI.Get(self, "Btn_Confirm")
  if IsValid(Confirm) then
    Confirm.AudioEventPath = "event:/ui/common/click_btn_confirm"
    Confirm.AudioPlayCase = EUIAudioPlayCase.OnMouseDown
  end
  SeasonBagUI.BindNamed(self, "Btn_Qa", self.OnCraftHelp)
  self:BindControls()
  self:InitGamepadView()
end

function M:GetCraftHelpPopupId(State)
  local PopupId = State and (SeasonBagCommon.CraftHelpPopupIds or {})[State.CraftType]
  local Context = PopupId and (DataMgr.CommonPopupUIContext or {})[PopupId]
  local Style = Context and (DataMgr.CommonPopupUIStyle or {})[Context.Style]
  if Style and type(Context.PopoverText) == "string" and Context.PopoverText ~= "" then
    return PopupId
  end
end

function M:RefreshCraftHelp(State, CurInputType)
  local bHasHelp = self:GetCraftHelpPopupId(State) ~= nil
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Btn_Qa"), bHasHelp, true)
  local Key = SeasonBagUI.Get(self, "Controller_Qa")
  local bGamepad = (CurInputType or UIUtils.UtilsGetCurrentInputType()) == ECommonInputType.Gamepad
  if bHasHelp and bGamepad and IsValid(Key) and Key.CreateCommonKey then
    Key:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.SpecialLeft
        }
      }
    })
  end
  SeasonBagUI.Show(Key, bHasHelp and bGamepad)
end

function M:ShowCommonPopupUI(PopupId, Params, Owner)
  local OwnerPanel = self.OwnerPanel
  if IsValid(OwnerPanel) and OwnerPanel.CloseBagTips then
    OwnerPanel:CloseBagTips()
  end
  return UIManager(self):ShowCommonPopupUI(PopupId, Params, Owner)
end

function M:OnCraftHelp()
  local PopupId = self:GetCraftHelpPopupId(self.CurrentState)
  if not PopupId then
    return false
  end
  local Manager = UIManager(self)
  if Manager:GetUIObj("CommonDialog") then
    return false
  end
  return self:ShowCommonPopupUI(PopupId) ~= nil
end

function M:BindControls()
end

function M:GetEquipHintTextId(View, State)
  return nil
end

function M:Refresh(State)
  self.bBusyConfirmRequested = State.bBusy
  self.CurrentState, self.CurrentView = State, SeasonBagController:GetModel():GetCraftView(State)
  self:RefreshContent(self.CurrentView, State)
  self:RefreshGamepadView()
end

function M:GetGamepadFocusTargetAfterSlotSelected(Slot)
  return self.FocusSlotSelectedWidget
end

function M:OnCraftSlotSelected(Slot)
  if not UIUtils.IsGamepadInput() then
    return
  end
  if not Slot then
    local Item = SeasonBagUI.Get(self, "Item")
    if not self.bIsGamepadClear and IsValid(Item) and UIUtils.HasAnyFocus(Item) then
      self:InitGamepadFocusWidget()
    end
  else
    local Target = self:GetGamepadFocusTargetAfterSlotSelected(Slot)
    if type(Target) ~= "boolean" and IsValid(Target) then
      Target:SetFocus()
      if self.OwnerPanel and self.OwnerPanel.NotifyActivePanelGamepadFocusTarget then
        self.OwnerPanel:NotifyActivePanelGamepadFocusTarget(Target)
      end
    end
  end
end

function M:RefreshContent(View, State)
  self:RefreshCraftHelp(State)
  local CraftId = View.CraftId
  local Info = not View.Equip and View.Items and View.Items[1]
  local bRecycle = State.CraftType == SeasonBagCommon.CraftType.Sell
  SeasonBagUI.Show(SeasonBagUI.Get(self, "SubContent"), bRecycle or nil ~= Info)
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Text_Empty"), not bRecycle and nil == Info)
  local Item = SeasonBagUI.Get(self, "Item")
  self.FocusSlotSelectedWidget = not bRecycle and Item or nil
  if self.ItemContent then
    self.ItemContent.OnMouseButtonUpEvents, self.ItemContent.OnRightMouseButtonDownEvent, self.ItemContent.ParentWidget, self.ItemContent.OnDrop = nil, nil, nil, nil
  end
  local DisplayInfo = not bRecycle and Info or nil
  self.ItemContent = SeasonBagUI.ItemContent(DisplayInfo or {bEmpty = true, bCraftEmpty = true}, self)
  self.ItemContent.OnDrop = M.OnCraftItemDrop
  self.ItemContent.bCraftDragSource = nil ~= DisplayInfo and true == DisplayInfo.bEquip
  self.ItemContent.bEnableDrag = self.ItemContent.bCraftDragSource and not State.bBusy
  self.ItemWidget = not self.ItemContent.bEmpty and Item
  if DisplayInfo and DisplayInfo.bEquip and not DisplayInfo.bEmpty then
    self.ItemContent.OnRightMouseButtonDownEvent = {
      Obj = self,
      Callback = self.OnClear
    }
    self.ItemContent.OnMouseButtonUpEvents = {
      Obj = self,
      Callback = self.OnMobileItemClicked
    }
  end
  if IsValid(Item) and Item.Init then
    Item:Init(self.ItemContent)
  end
  SeasonBagUI.FillCosts(SeasonBagUI.Get(self, "List_Item"), View.Costs, self)
  SeasonBagUI.FillCurrency(SeasonBagUI.Get(self, "Text_Num"), View.Costs)
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Tip"), View.Reason)
  local Confirm = SeasonBagUI.Get(self, "Btn_Confirm")
  local CanSubmit = View.bCanSubmit
  if IsValid(Confirm) and Confirm.ForbidBtn then
    Confirm:ForbidBtn(not CanSubmit)
  end
  local ConfirmTextId = CraftId and "UI_EquipCraft_ConfirmCraft" .. tostring(CraftId)
  ConfirmTextId = ConfirmTextId or State.RecycleMode == SeasonBagCommon.RecycleMode.Breakdown and "UI_EquipCraft_RecycleConfirm" or "UI_EquipCraft_RecycleConfirm2"
  SetButtonText(Confirm, GText(ConfirmTextId))
  local Hint = SeasonBagUI.Get(self, "Hint")
  local HintTextId = CraftIdToHintTextId[CraftId or 0]
  local EquipHintTextId = self:GetEquipHintTextId(View, State)
  local bShowConfirm = nil ~= Info and nil == EquipHintTextId
  SeasonBagUI.SetText(Hint, GText(EquipHintTextId or HintTextId))
  SeasonBagUI.Switch(SeasonBagUI.Get(self, "WS_Button"), bShowConfirm and Confirm or Hint)
end

function M:OnCraftItemDrop(Payload)
  return SeasonBagUI.OnCraftItemDrop(self, Payload)
end

function M:OnConfirm()
  if self.OwnerPanel then
    local bBusy = SeasonBagController:GetState().bBusy
    if bBusy and self.bBusyConfirmRequested then
      return false, SeasonBagCommon.Reason.Busy
    end
    self.bBusyConfirmRequested = bBusy
    return self.OwnerPanel:ReportRequestResult(SeasonBagController:RequestCraftWithConfirmation())
  end
end

function M:OnClear()
  return SeasonBagController:ClearCraftSelection()
end

function M:OnMobileItemClicked()
  if UIUtils.IsMobileInput() then
    return self:OnClear()
  end
end

function M:OnCraftDragReleased(Payload, PointerEvent)
  local Parent = self.OwnerPanel
  local SourceWidget = Payload and Payload.DragSourceWidget
  if not (IsValid(Parent) and not Parent.bClosing and IsValid(SourceWidget)) or not PointerEvent then
    return
  end
  local Input = UE4.UKismetInputLibrary
  local Button = Input.PointerEvent_GetEffectingButton(PointerEvent)
  if not Input.PointerEvent_IsTouchEvent(PointerEvent) and Button.KeyName ~= "LeftMouseButton" then
    return
  end
  local Position = UE4.UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(PointerEvent)
  if UE4.USlateBlueprintLibrary.IsUnderLocation(SourceWidget:GetCachedGeometry(), Position) then
    return
  end
  return Parent:RequestCraftItemReturn(Payload.SeasonBagSlot)
end

function M:DetachCraftPanel()
  self.bBusyConfirmRequested = false
  self:DetachGamepadView()
  SeasonBagUI.UnbindAll(self)
  local Item = SeasonBagUI.Get(self, "Item")
  if IsValid(Item) and Item.ClearEventOnMouseButtonUp then
    Item:ClearEventOnMouseButtonUp(self)
  end
  if self.ItemContent then
    self.ItemContent.OnMouseButtonUpEvents, self.ItemContent.OnRightMouseButtonDownEvent, self.ItemContent.ParentWidget, self.ItemContent.OnDrop = nil, nil, nil, nil
  end
  self.OwnerPanel, self.BagTipsType, self.ItemContent, self.CurrentView, self.CurrentState = nil, nil, nil, nil, nil
  self.FaceButtonLeftKeyText, self.FaceButtonBottomKeyText = nil, nil
end

function M:Destruct()
  self:DetachCraftPanel()
  self.Bindings = nil
end

function M:GetGamepadFocusTarget()
  local Item = SeasonBagUI.Get(self, "Item")
  return IsValid(Item) and Item or nil
end

function M:ShowInlayMask()
  local Parts = self.OwnerPanel and self.OwnerPanel.Parts
  local CraftStash = Parts and Parts.CraftStash
  if IsValid(CraftStash) and CraftStash.ShowInlayMask then
    return CraftStash:ShowInlayMask()
  end
  return false
end

function M:FocusInlayGrooveOnBack()
  return false
end

function M:GetMaterialList()
  local List = SeasonBagUI.Get(self, "List_Item") or SeasonBagUI.Get(self, "List_AddMaterial")
  return IsValid(List) and List or nil
end

function M:GetMaterialGamepadPrompt()
  return SeasonBagUI.Get(self, "Controller_Cost")
end

function M:StopWidgetNavigation(Widget)
  if not IsValid(Widget) or not Widget.SetNavigationRuleBase then
    return
  end
  Widget.bIsFocusable = true
  Widget:SetNavigationRuleBase(UE4.EUINavigation.Left, UE4.EUINavigationRule.Stop)
  Widget:SetNavigationRuleBase(UE4.EUINavigation.Up, UE4.EUINavigationRule.Stop)
  Widget:SetNavigationRuleBase(UE4.EUINavigation.Down, UE4.EUINavigationRule.Stop)
  Widget:SetNavigationRuleBase(UE4.EUINavigation.Right, UE4.EUINavigationRule.Stop)
end

function M:InitGamepadView()
  self.IsMobile = CommonUtils.GetRuntimePlatform(self) == "Mobile"
  if self.IsMobile then
    return
  end
  self.bIsDealWithVirtualAccept = true
  local Item = SeasonBagUI.Get(self, "Item")
  local Confirm = SeasonBagUI.Get(self, "Btn_Confirm")
  if IsValid(Confirm) and Confirm.SetIsFocusable then
    Confirm:SetIsFocusable(false)
  end
  if IsValid(Confirm) and Confirm.SetGamePadImg then
    Confirm:SetGamePadImg(UIConst.GamePadImgKey.FaceButtonTop)
  end
  local Prompt = self:GetMaterialGamepadPrompt()
  if IsValid(Prompt) and Prompt.CreateCommonKey then
    Prompt:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.DPadDown
        }
      }
    })
  end
  self:StopWidgetNavigation(self:GetMaterialList())
  self:StopWidgetNavigation(Item)
  self:InitGamepadFocusWidget()
  self:OnInitGamepadView()
end

function M:RefreshGamepadView(CurInputType)
  if self.IsMobile then
    return
  end
  CurInputType = CurInputType or UIUtils.UtilsGetCurrentInputType()
  self:RefreshCommonGamepadView(CurInputType)
  if CurInputType ~= ECommonInputType.Gamepad then
    self:OnRefreshPCView()
  else
    self:OnRefreshGamepadView(CurInputType)
  end
end

function M:OnInitGamepadView()
end

function M:OnRefreshGamepadView(CurInputType)
end

function M:OnRefreshPCView()
end

function M:ConfigureGamepadItemRightNavigation(ItemDownWidget)
  local Item = SeasonBagUI.Get(self, "Item")
  if not IsValid(Item) or not Item.SetNavigationRuleBase then
    return
  end
  local OwnerPanel = self.OwnerPanel
  if IsValid(self:GetGamepadFocusTarget()) and OwnerPanel and OwnerPanel.NavigateToRightPanelFocusWidget then
    Item:SetNavigationRuleCustom(UE4.EUINavigation.Right, {
      OwnerPanel,
      OwnerPanel.NavigateToRightPanelFocusWidget
    })
    if ItemDownWidget then
      Item:SetNavigationRuleExplicit(UE4.EUINavigation.Down, ItemDownWidget)
      ItemDownWidget:SetNavigationRuleExplicit(UE4.EUINavigation.Up, Item)
    else
      Item:SetNavigationRuleBase(UE4.EUINavigation.Down, UE4.EUINavigationRule.Stop)
    end
  else
    Item:SetNavigationRuleBase(UE4.EUINavigation.Right, UE4.EUINavigationRule.Stop)
  end
end

function M:RefreshCommonGamepadView(CurInputType)
  local List = self:GetMaterialList()
  local bHasEntries = IsValid(List) and List.GetNumItems and List:GetNumItems() > 0
  local bGamepad = (CurInputType or UIUtils.UtilsGetCurrentInputType()) == ECommonInputType.Gamepad
  SeasonBagUI.Show(self:GetMaterialGamepadPrompt(), bGamepad and bHasEntries and not self:IsGamepadFocusMaterial())
  self:RequestUpdateBottomKeyInfo()
  local Parts = self.OwnerPanel and self.OwnerPanel.Parts
  local CraftStash = Parts and Parts.CraftStash
  if IsValid(CraftStash) and CraftStash.SetCraftTabGamepadSwitchEnabled then
    CraftStash:SetCraftTabGamepadSwitchEnabled(not self:IsGamepadFocusMaterial())
  end
  local bHasHelp = self:GetCraftHelpPopupId(self.CurrentState) ~= nil
  local Controller_Qa = SeasonBagUI.Get(self, "Controller_Qa")
  SeasonBagUI.Show(Controller_Qa, bHasHelp and bGamepad)
end

function M:OnUpdateUIStyleByInputTypeChange(CurInputType, CurGamepadName)
  self.CurInputDeviceType, self.CurGamepadName = CurInputType, CurGamepadName
  self:RefreshCraftHelp(self.CurrentState, CurInputType)
  self:RefreshGamepadView(CurInputType)
  if UIUtils.IsGamepadInput() then
    self:InitGamepadFocusWidget()
  end
end

function M:InitGamepadFocusWidget()
  local OwnerPanel = self.OwnerPanel
  if OwnerPanel and OwnerPanel.FocusRightPanelFirst and UIUtils.HasAnyFocus(self.OwnerPanel) then
    OwnerPanel:FocusRightPanelFirst()
  end
end

function M:GetFaceButtonLeftKeyText()
  local FaceButtonLeftKeyText = self.FaceButtonLeftKeyText
  if not FaceButtonLeftKeyText and self.ItemWidget and UIUtils.HasAnyFocus(self.ItemWidget) then
    FaceButtonLeftKeyText = GText("UI_Armory_Quick_Unequip")
  end
  return FaceButtonLeftKeyText
end

function M:GetGamepadBottomKeyInfo(State)
  local OwnerPanel = self.OwnerPanel
  local KeysInfo = {}
  local FaceButtonLeftKeyText = self:GetFaceButtonLeftKeyText()
  local FaceButtonBottomKeyText = self.FaceButtonBottomKeyText
  if OwnerPanel and OwnerPanel.GetFixedTipsBottomKeyInfo then
    KeysInfo = OwnerPanel:GetFixedTipsBottomKeyInfo(KeysInfo)
  end
  local FaceButtonLeftIndex, FaceButtonBottomIndex
  for Index, KeyInfo in ipairs(KeysInfo) do
    local KeyId = KeyInfo.KeyId
    if KeyId and KeyId == UIConst.GamePadImgKey.FaceButtonLeft then
      if FaceButtonLeftKeyText then
        KeyInfo.Desc = FaceButtonLeftKeyText
      end
      FaceButtonLeftIndex = Index
    elseif KeyId and KeyId == UIConst.GamePadImgKey.FaceButtonBottom then
      if FaceButtonBottomKeyText then
        KeyInfo.Desc = FaceButtonBottomKeyText
      end
      FaceButtonBottomIndex = Index
    end
  end
  if FaceButtonLeftKeyText and not FaceButtonLeftIndex then
    KeysInfo[#KeysInfo + 1] = {
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonLeft
        }
      },
      Desc = FaceButtonLeftKeyText
    }
  end
  if FaceButtonBottomKeyText and not FaceButtonBottomIndex then
    KeysInfo[#KeysInfo + 1] = {
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonBottom
        }
      },
      Desc = FaceButtonBottomKeyText
    }
  end
  if false == FaceButtonBottomKeyText and FaceButtonBottomIndex then
    table.remove(KeysInfo, FaceButtonBottomIndex)
  end
  if OwnerPanel and OwnerPanel.GetSortBottomKeyInfo then
    KeysInfo = OwnerPanel:GetSortBottomKeyInfo(KeysInfo)
  end
  KeysInfo[#KeysInfo + 1] = {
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
  return KeysInfo
end

function M:RequestUpdateBottomKeyInfo()
  if self.OwnerPanel and self.OwnerPanel.UpdateBottomKeyInfo then
    self.OwnerPanel:UpdateBottomKeyInfo()
  end
end

function M:BP_GetDesiredFocusTarget()
  return self.OwnerPanel and self.OwnerPanel:GetRightPanelFocusWidget() or nil
end

function M:Handle_OnPreviewKeyDown(InKeyName)
  if self:IsGamepadFocusMaterial() then
    if InKeyName == UIConst.GamePadKey.FaceButtonRight then
      self:InitGamepadFocusWidget()
      self:RefreshCommonGamepadView()
      return true
    elseif InKeyName == UIConst.GamePadKey.LeftThumb then
      if self.OwnerPanel and self.OwnerPanel.ToggleFocusedItemTips then
        self.OwnerPanel:ToggleFocusedItemTips()
      end
      return true
    end
    return false
  end
  if InKeyName == UIConst.GamePadKey.DPadDown then
    local Prompt = self:GetMaterialGamepadPrompt()
    if Prompt and Prompt:IsVisible() then
      local List = self:GetMaterialList()
      if List and List.SetFocus then
        List:NavigateToIndex(0)
        List:SetFocus()
      end
      self:RefreshCommonGamepadView()
      return true
    end
  end
  return false
end

function M:Handle_KeyEventOnGamePad(InKeyName)
  if InKeyName == UIConst.GamePadKey.FaceButtonRight then
    SeasonBagController:SetLeftPanel(SeasonBagCommon.LeftPanel.None)
    return true
  elseif InKeyName == UIConst.GamePadKey.FaceButtonLeft then
    if self.ItemWidget and UIUtils.HasAnyFocus(self.ItemWidget) then
      self.bIsGamepadClear = true
      self:OnClear()
      self.bIsGamepadClear = false
    end
  elseif InKeyName == UIConst.GamePadKey.FaceButtonTop then
    local Confirm = SeasonBagUI.Get(self, "Btn_Confirm")
    if IsValid(Confirm) and not Confirm:IsBtnForbidden() then
      AudioManager(self):PlayUISound(self, "event:/ui/common/click_btn_confirm", nil, nil)
    end
    self:OnConfirm()
    return true
  end
  return false
end

function M:DetachGamepadView()
  local Item = SeasonBagUI.Get(self, "Item")
  if IsValid(Item) and Item.SetNavigationRuleBase then
    Item:SetNavigationRuleBase(UE4.EUINavigation.Right, UE4.EUINavigationRule.Stop)
  end
end

function M:IsGamepadFocusMaterial()
  local List = self:GetMaterialList()
  return List and UIUtils.HasAnyFocus(List)
end

local function ConfigureGamepadLinearNavigation(IsFocusable_Callback, bUseVerticalNavigation, Widgets, OutPrevWidgets, OutNextWidgets, OutPrevReturnWidget)
  if type(IsFocusable_Callback) ~= "function" then
    return {}
  end
  local PreviousDirection = bUseVerticalNavigation and UE4.EUINavigation.Up or UE4.EUINavigation.Left
  local NextDirection = bUseVerticalNavigation and UE4.EUINavigation.Down or UE4.EUINavigation.Right
  local PreviousWidgets = OutPrevWidgets
  local WidgetNum = #Widgets
  local FocusWidgets = {}
  for Index, Widget in ipairs(Widgets) do
    if IsValid(Widget) then
      local bIsFocusable = IsFocusable_Callback(Index, Widget)
      Widget:SetNavigationRuleBase(PreviousDirection, UE4.EUINavigationRule.Stop)
      Widget:SetNavigationRuleBase(NextDirection, UE4.EUINavigationRule.Stop)
      if bIsFocusable then
        PreviousWidgets = PreviousWidgets or {}
        for _, PreviousWidget in ipairs(PreviousWidgets) do
          PreviousWidget:SetNavigationRuleExplicit(NextDirection, Widget)
          if not OutPrevReturnWidget or OutPrevReturnWidget == PreviousWidget then
            Widget:SetNavigationRuleExplicit(PreviousDirection, PreviousWidget)
          end
        end
        PreviousWidgets = {Widget}
        OutPrevReturnWidget = nil
        table.insert(FocusWidgets, Widget)
      end
    end
  end
  if PreviousWidgets and OutNextWidgets then
    for _, PreviousWidget in ipairs(PreviousWidgets) do
      for _, OutNextWidget in ipairs(OutNextWidgets) do
        PreviousWidget:SetNavigationRuleExplicit(NextDirection, OutNextWidget)
        OutNextWidget:SetNavigationRuleExplicit(PreviousDirection, PreviousWidget)
      end
    end
  end
  return FocusWidgets
end

function M:ConfigureGamepadVerticalNavigation(IsFocusable_Callback, Widgets, OutPrevWidgets, OutNextWidgets, OutPrevReturnWidget)
  return ConfigureGamepadLinearNavigation(IsFocusable_Callback, true, Widgets, OutPrevWidgets, OutNextWidgets, OutPrevReturnWidget)
end

function M:ConfigureGamepadHorizontalNavigation(IsFocusable_Callback, Widgets, OutPrevWidgets, OutNextWidgets, OutPrevReturnWidget)
  return ConfigureGamepadLinearNavigation(IsFocusable_Callback, false, Widgets, OutPrevWidgets, OutNextWidgets, OutPrevReturnWidget)
end

return M
