require("UnLua")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.Craft.WBP_Season_Bag_Craft_Base_C")

local function SetAutoSelectLongPress(Button, bLongPress)
  if not IsValid(Button) or not Button.SetButtonIsLongPress then
    return false
  end
  local bCurrent = Button.GetIsLongPressButton and Button:GetIsLongPressButton()
  if bCurrent == bLongPress then
    return false
  end
  Button:SetButtonIsLongPress(bLongPress)
  return true
end

function M:BindControls()
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Title"), GText("UI_EquipCraft_RecycleTitle"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Select"), GText("UI_EquipCraft_RecycleSelectedCount"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Type"), GText("UI_EquipCraft_RecycleSelectMethod"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Btn_AutoSelect"), GText("UI_EquipCraft_RecycleSellAutoSelect"))
  SeasonBagUI.BindNamed(self, "Btn_Clear", self.OnClear)
  SeasonBagUI.BindNamed(self, "Btn_AutoSelect", self.OnAutoSelect)
  for Index, Mode in ipairs({
    SeasonBagCommon.RecycleMode.Breakdown,
    SeasonBagCommon.RecycleMode.Sell
  }) do
    local Widget = SeasonBagUI.Get(self, "Type_" .. Index)
    if IsValid(Widget) and Widget.Init then
      Widget:Init(self, Mode)
    end
  end
end

function M:RefreshContent(View, State, bQuantityOnly)
  if bQuantityOnly then
    local Confirm = SeasonBagUI.Get(self, "Btn_Confirm")
    if IsValid(Confirm) and Confirm.ForbidBtn and self.bQuantityCanSubmit ~= View.bCanSubmit then
      Confirm:ForbidBtn(not View.bCanSubmit)
    end
    SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Tip"), View.Reason)
    SeasonBagUI.Switch(SeasonBagUI.Get(self, "WS_Button"), #View.Items > 0 and Confirm or SeasonBagUI.Get(self, "Hint"))
  else
    M.Super.RefreshContent(self, View, State)
  end
  self.bQuantityCanSubmit = View.bCanSubmit
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Num"), View.Count)
  local Type_1 = SeasonBagUI.Get(self, "Type_1")
  local Type_2 = SeasonBagUI.Get(self, "Type_2")
  if Type_1 and Type_1.Refresh then
    Type_1:Refresh(View, State)
  end
  if Type_2 and Type_2.Refresh then
    Type_2:Refresh(View, State)
  end
  local bHasSelectedItems = (View.Count or 0) > 0
  SeasonBagUI.Show(SeasonBagUI.Get(self, "SubContent"), bHasSelectedItems)
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Btn_AutoSelect"), not bHasSelectedItems)
end

function M:RefreshQuantity(State)
  local bWasSelected = self.CurrentView and (self.CurrentView.Count or 0) > 0
  self.CurrentState, self.CurrentView = State, SeasonBagController:GetModel():GetCraftView(State)
  self:RefreshContent(self.CurrentView, State, true)
  if bWasSelected ~= ((self.CurrentView.Count or 0) > 0) then
    self:RefreshGamepadView()
  end
end

function M:GetMaterialList()
  local Breakdown = SeasonBagUI.Get(self, "Type_1")
  local List = IsValid(Breakdown) and SeasonBagUI.Get(Breakdown, "List_Reward") or nil
  return IsValid(List) and List or nil
end

function M:GetMaterialGamepadPrompt()
  local Breakdown = SeasonBagUI.Get(self, "Type_1")
  return IsValid(Breakdown) and SeasonBagUI.Get(Breakdown, "Controller_Check") or nil
end

function M:SetRecycleMode(Mode)
  local PreviousMode = SeasonBagController.RecycleMode
  local Ok, Reason = SeasonBagController:SetCraftMode("RecycleMode", Mode)
  if Ok and PreviousMode ~= Mode then
    AudioManager(self):PlayUISound(self, "event:/ui/common/click_mid", nil, nil)
  end
  return Ok, Reason
end

function M:OnAutoSelect()
  local State = self.CurrentState or SeasonBagController:GetState()
  local RecycleMode = State and State.RecycleMode
  local Params = {
    AutoFocus = true,
    ShortText = "UI_EquipCraft_RecycleSellAutoSelectTip",
    RightCallbackObj = self,
    RightCallbackFunction = function()
      self:ConfirmAutoSelect(RecycleMode)
    end
  }
  return self:ShowCommonPopupUI(100456, Params, self) ~= nil
end

function M:ConfirmAutoSelect(RecycleMode)
  local Ok, Reason = SeasonBagController:AutoSelectRecycleItems(RecycleMode)
  if self.OwnerPanel then
    return self.OwnerPanel:ReportRequestResult(Ok, Reason)
  end
  return Ok, Reason
end

function M:Handle_KeyEventOnGamePad(InKeyName)
  if M.Super.Handle_KeyEventOnGamePad(self, InKeyName) then
    return true
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonLeft then
    return true
  end
  if InKeyName == UIConst.GamePadKey.SpecialRight then
    local State = self.CurrentState or SeasonBagController:GetState()
    local Target = State.RecycleMode == SeasonBagCommon.RecycleMode.Sell and SeasonBagCommon.RecycleMode.Breakdown or SeasonBagCommon.RecycleMode.Sell
    return self.OwnerPanel:ReportRequestResult(self:SetRecycleMode(Target))
  end
  return false
end

function M:DetachGamepadView()
  self:OnRecycleLongPressCancel()
  if self.OwnerPanel and self.OwnerPanel.RemoveKeyClickEvent then
    self.OwnerPanel:RemoveKeyClickEvent(UIConst.GamePadKey.FaceButtonLeft)
  end
  if self.OwnerPanel and self.OwnerPanel.UnregisterRoutedLongPressEvent then
    self.OwnerPanel:UnregisterRoutedLongPressEvent(UIConst.GamePadKey.FaceButtonLeft, self)
  end
  M.Super.DetachGamepadView(self)
end

function M:OnInitGamepadView()
  local TypeKey = SeasonBagUI.Get(self, "Controller_Type")
  if IsValid(TypeKey) and TypeKey.CreateCommonKey then
    TypeKey:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.SpecialRight
        }
      }
    })
  end
  local ClearKey = SeasonBagUI.Get(self, "Controller_Clear")
  if IsValid(ClearKey) and ClearKey.CreateCommonKey then
    ClearKey:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonLeft
        }
      },
      bLongPress = true
    })
  end
  local Btn_AutoSelect = SeasonBagUI.Get(self, "Btn_AutoSelect")
  if IsValid(Btn_AutoSelect) then
    SetAutoSelectLongPress(Btn_AutoSelect, UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad)
    if Btn_AutoSelect.SetGamePadImg then
      Btn_AutoSelect:SetGamePadImg(UIConst.GamePadImgKey.FaceButtonLeft)
    end
  end
  if self.OwnerPanel and self.OwnerPanel.AddKeyClickEvent then
    self.OwnerPanel:AddKeyClickEvent(UIConst.GamePadKey.FaceButtonLeft, function()
      return self:OnClearShortPress()
    end)
  end
  if self.OwnerPanel and self.OwnerPanel.RegisterRoutedLongPressEvent then
    self.OwnerPanel:RegisterRoutedLongPressEvent(UIConst.GamePadKey.FaceButtonLeft, self, self.OnRecycleLongPressStart, self.OnRecycleLongPressCancel, self.OnRecycleLongPressEnd)
  end
end

function M:OnRefreshGamepadView(CurInputType)
  local bGamepad = CurInputType == ECommonInputType.Gamepad
  local Btn_AutoSelect = SeasonBagUI.Get(self, "Btn_AutoSelect")
  if SetAutoSelectLongPress(Btn_AutoSelect, bGamepad) and Btn_AutoSelect.SetGamePadImg then
    Btn_AutoSelect:SetGamePadImg(UIConst.GamePadImgKey.FaceButtonLeft)
  end
  local bMaterialFocus = self:IsGamepadFocusMaterial()
  local State = self.CurrentState or SeasonBagController:GetState()
  local bCanClear = next(State and State.RecycleCounts or {}) ~= nil
  local Action = self.bRecycleLongPressAction
  if not (bGamepad and ("Clear" ~= Action or bCanClear)) or "AutoSelect" == Action and bCanClear then
    self:OnRecycleLongPressCancel()
  end
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Controller_Type"), bGamepad and not bMaterialFocus)
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Panel_Controller_Clear"), bGamepad and bCanClear)
end

function M:OnRefreshPCView(CurInputType)
  self:OnRefreshGamepadView()
end

function M:OnClearShortPress()
  if self.OwnerPanel and self.OwnerPanel.ClearFocusedRecycleInlay and self.OwnerPanel:ClearFocusedRecycleInlay() then
    return UE4.UWidgetBlueprintLibrary.Handled(), true
  end
  if self.OwnerPanel and self.OwnerPanel.ToggleFocusedFavorite then
    self.OwnerPanel:ToggleFocusedFavorite()
  end
  return UE4.UWidgetBlueprintLibrary.Handled(), true
end

function M:OnRecycleLongPressStart()
  local State = SeasonBagController:GetState()
  local bCanClear = next(State and State.RecycleCounts or {}) ~= nil
  local Action = bCanClear and "Clear" or "AutoSelect"
  local Button = SeasonBagUI.Get(self, bCanClear and "Controller_Clear" or "Btn_AutoSelect")
  if not (Button and Button.IsVisible) or not Button:IsVisible() then
    return
  end
  local KeyWidget = "Clear" == Action and Button or SeasonBagUI.Get(Button, "Key_GamePad")
  if not KeyWidget or not KeyWidget.OnButtonPressed then
    return
  end
  self.bRecycleLongPressAction, self.RecycleLongPressTarget = Action, KeyWidget
  local OwnerPanel = self.OwnerPanel
  if OwnerPanel and OwnerPanel.GetLongPressAnimationTime then
    KeyWidget:OnButtonPressed(false, true, 0, OwnerPanel:GetLongPressAnimationTime(UIConst.GamePadKey.FaceButtonLeft))
  end
end

function M:OnRecycleLongPressCancel()
  local Action, KeyWidget = self.bRecycleLongPressAction, self.RecycleLongPressTarget
  self.bRecycleLongPressAction, self.RecycleLongPressTarget = nil, nil
  if not Action then
    return
  end
  if KeyWidget and KeyWidget.OnButtonReleased then
    KeyWidget:OnButtonReleased()
  end
  if KeyWidget then
    if KeyWidget.StopAllAnimations then
      KeyWidget:StopAllAnimations()
    end
    if KeyWidget.PlayAnimation and KeyWidget.Normal then
      KeyWidget:PlayAnimation(KeyWidget.Normal)
    end
  end
end

function M:OnRecycleLongPressEnd()
  local Action = self.bRecycleLongPressAction
  local State = SeasonBagController:GetState()
  local bHasSelectedItems = next(State and State.RecycleCounts or {}) ~= nil
  self:OnRecycleLongPressCancel()
  if "Clear" == Action and bHasSelectedItems then
    self:OnClear()
  elseif "AutoSelect" == Action and not bHasSelectedItems then
    self:OnAutoSelect()
  else
    return
  end
  self:InitGamepadFocusWidget()
  self:RefreshGamepadView()
end

function M:GetGamepadFocusTarget()
  return nil
end

return M
