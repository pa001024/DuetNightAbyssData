require("UnLua")
local EquipItem = require("BluePrints.UI.WBP.DNASeasonEquip.DNASeasonEquipItem")
local SeasonBagInput = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagInput")
local RecycleInput = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagRecycleInput")
local M = Class({
  "BluePrints.UI.UI_PC.Common.Common_Item.WBP_Com_Item_Base_C"
})
local ItemTipsPath = "/Game/UI/WBP/Common/Tips/WBP_Com_TipsMenuAnchor.WBP_Com_TipsMenuAnchor_C"
local Controller = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
M._components = {
  "BluePrints.UI.UI_PC.Common.Common_Item.Comp.WBP_Com_Item_TimeTag_Comp",
  "BluePrints.UI.UI_PC.Common.Common_Item.Comp.WBP_Com_Item_CustomTag_Comp",
  "BluePrints.UI.UI_PC.Common.Common_Item.Comp.WBP_Com_Item_Got2_Comp"
}

function M.ApplySpecial(Widget, ViewModel)
  if not IsValid(Widget.Special) then
    return
  end
  Widget.Special:SetVisibility(nil ~= ViewModel and ViewModel.IsHighestPower == true and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
end

function M.GetBagView()
  local BagView = Controller and Controller.BagView
  return IsValid(BagView) and BagView or nil
end

function M:InitData(Content)
  RecycleInput.Cancel(self)
  self.bIsDealWithVirtualAccept = Content and Content.BagTipsType ~= nil
  M.Super.InitData(self, Content)
  M.ApplySpecial(self, Content.DNASeasonIconViewModel)
  self:BindBagTipsHover(Content)
  self.ModLevel = Content.Level
  self.ProductType = Content.ProductType
end

function M:BindBagTipsHover(Content)
  if not Content then
    return
  end
  local MenuAnchor = self.Item and self.Item.ItemDetails_MenuAnchor
  if Content.BagTipsType and MenuAnchor then
    MenuAnchor:SetVisibility(UIConst.VisibilityOp.Visible)
  end
  Content.OnHoverChanged = not (not Content.BagTipsType or UIUtils.IsMobileInput()) and {
    Obj = self,
    Callback = M.OnBagTipsHoverChanged
  } or nil
end

function M:SetBagTipsOpenState(bOpen)
  if self.Content then
    self.Content.IsShowTips, self.Content.IsSelect = true == bOpen, true == bOpen
  end
  if bOpen then
    return
  end
  local Item = self.Item
  if not IsValid(Item) then
    return
  end
  if self:IsHovered() then
    if IsValid(Item.Hover) and Item:IsAnimationPlaying(Item.Normal) then
      Item:StopAllAnimations()
      Item:PlayAnimation(Item.Hover)
    end
    return
  end
  if IsValid(Item.Normal) then
    Item:StopAllAnimations()
    Item:PlayAnimation(Item.Normal)
  end
end

function M:OnAddedToFocusPath(InFocusEvent)
  self.IsInFocusPath = true
  self:SetSelected(true)
  if M.Super.OnAddedToFocusPath then
    M.Super.OnAddedToFocusPath(self, InFocusEvent)
  end
end

function M.ClearRecycleAcceptForItem(Widget)
  local Content = Widget.Content
  local Owner = Content and Content.ParentWidget
  local Bag = Owner and Owner.OwnerPanel
  local Accept = Bag and Bag.RecycleAcceptRepeat
  if Accept and Accept.Widget == Widget and Bag.ClearRecycleAcceptRepeat then
    Bag:ClearRecycleAcceptRepeat()
  end
end

function M.ClearRecycleAcceptOnKeyUp(Widget, Event)
  local KeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(Event))
  if KeyName == UIConst.GamePadKey.FaceButtonBottom then
    M.ClearRecycleAcceptForItem(Widget)
  end
end

function M:OnRemovedFromFocusPath(InFocusEvent)
  M.ClearRecycleAcceptForItem(self)
  self.IsInFocusPath = false
  self:SetSelected(false)
  if M.Super.OnRemovedFromFocusPath then
    M.Super.OnRemovedFromFocusPath(self, InFocusEvent)
  end
end

function M:OnFocusReceived(MyGeometry, InFocusEvent)
  local Reply = M.Super.OnFocusReceived and M.Super.OnFocusReceived(self, MyGeometry, InFocusEvent)
  if UIUtils.IsGamepadInput() and self.Content and self.Content.BagTipsType then
    local BagView = M.GetBagView()
    if BagView and BagView.OnBagTipsItemFocusReceived then
      BagView:OnBagTipsItemFocusReceived(self)
    end
  end
  return Reply or UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnFocusLost(InFocusEvent)
  M.ClearRecycleAcceptForItem(self)
  local BagView = M.GetBagView()
  if BagView and BagView.OnBagTipsItemFocusLost then
    BagView:OnBagTipsItemFocusLost(self)
  end
end

function M:HandleBagItemPreviewKey(MyGeometry, InKeyEvent)
  local Owner = self.Content and self.Content.ParentWidget
  local Reply = SeasonBagInput.PreviewKeyDown(Owner, MyGeometry, InKeyEvent)
  if Reply then
    return Reply
  end
  if not UIUtils.IsGamepadInput() then
    return nil
  end
  local KeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(InKeyEvent))
  if KeyName ~= UIConst.GamePadKey.FaceButtonBottom then
    return nil
  end
  local Bag = Owner and Owner.OwnerPanel
  if Bag and Bag.HandleBagGamepadKey then
    if SeasonBagInput.IsInputBlocked(Bag) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
    local InputEvent = UE4.UWidgetBlueprintLibrary.GetInputEventFromKeyEvent(InKeyEvent)
    if self.Content.bRecycleInlay and UE4.UKismetInputLibrary.InputEvent_IsRepeat(InputEvent) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
  end
  local RightMouseEvent = self.Content and self.Content.OnRightMouseButtonDownEvent
  if RightMouseEvent and RightMouseEvent.Callback and not self.NotInteractive then
    RightMouseEvent.Callback(RightMouseEvent.Obj, table.unpack(RightMouseEvent.Params or {}))
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  local BagView = M.GetBagView()
  if BagView and BagView.ConfirmFocusedItem then
    BagView:ConfirmFocusedItem()
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return nil
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  local Reply = M.HandleBagItemPreviewKey(self, MyGeometry, InKeyEvent)
  if Reply then
    return Reply
  end
  if M.Super.OnPreviewKeyDown then
    return M.Super.OnPreviewKeyDown(self, MyGeometry, InKeyEvent)
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnKeyUp(MyGeometry, InKeyEvent)
  M.ClearRecycleAcceptOnKeyUp(self, InKeyEvent)
  if M.Super.OnKeyUp then
    return M.Super.OnKeyUp(self, MyGeometry, InKeyEvent)
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnBagTipsHoverChanged(bHover)
  if UIUtils.IsGamepadInput() then
    return true
  end
  local BagView = M.GetBagView()
  return BagView and BagView.SetBagTipsHover and BagView:SetBagTipsHover(self, bHover) or false
end

function M:OpenBagTips(bIsHoverState)
  local Content = self.Content or {}
  local BagTipsType = Content.BagTipsType
  if not BagTipsType then
    return false
  end
  local BagView = M.GetBagView()
  if BagView and BagView.IsBagTipsShowing and BagView:IsBagTipsShowing(self, BagTipsType) then
    return true
  end
  local Request = BagView and M.BuildBagTipsRequest(self, BagView, BagTipsType, bIsHoverState)
  return Request and BagView.OpenBagTips and BagView:OpenBagTips(Request) or false
end

function M:BuildBagTipsRequest(BagView, BagTipsType, bIsHoverState)
  local Content = self.Content
  if not Content then
    return nil
  end
  if self.ItemType ~= "DNASeasonEquip" then
    Content.bIsHoverState = true == bIsHoverState
    return {
      BagTipsType = BagTipsType,
      SourceItem = self,
      TipsPath = ItemTipsPath,
      Content = Content,
      bEquipTips = false
    }
  end
  local ItemUid = self.Uuid or Content.ItemUid or Content.Uuid
  if not ItemUid then
    return nil
  end
  return {
    BagTipsType = BagTipsType,
    SourceItem = self,
    TipsPath = EquipItem.AssetPaths.Tips,
    Content = {
      Uuid = ItemUid,
      DNASeasonItemUid = ItemUid,
      Avatar = Content.Avatar,
      SeasonBagSlot = Content.SeasonBagSlot,
      ParentWidget = Content.ParentWidget,
      bNotShowAccess = true,
      bFixedBagTips = true,
      bIsHoverState = true == bIsHoverState,
      BagView = BagView,
      BagTipsType = BagTipsType,
      SourceItemWidget = self
    },
    bEquipTips = true
  }
end

function M:ClickBagTips()
  if not self.Content or not self.Content.BagTipsType then
    return false
  end
  local BagView = M.GetBagView()
  if BagView and BagView.PinBagTipsByClick and BagView:PinBagTipsByClick(self) then
    return true
  end
  return self:OpenBagTips(false)
end

function M:OpenItemMenu()
  if M.ClickBagTips(self) then
    return
  end
  local MenuAnchor = self.Item and self.Item.ItemDetails_MenuAnchor
  if not MenuAnchor or not MenuAnchor.ItemDetailsMenuAnchor then
    return
  end
  if self.ItemType ~= "DNASeasonEquip" then
    M.OpenClickItemDetails(self, MenuAnchor)
    return
  end
  local ItemContent = self.Content or {}
  M.OpenClickItemDetails(self, MenuAnchor, {
    Uuid = self.Uuid,
    DNASeasonItemUid = self.Uuid,
    Avatar = ItemContent.Avatar,
    SeasonBagSlot = ItemContent.SeasonBagSlot,
    ParentWidget = ItemContent.ParentWidget,
    bNotShowAccess = true,
    MenuPlacement = self.MenuPlacement
  })
end

local function IsIdleBagRightButton(Widget, MouseEvent)
  local Content = Widget.Content
  if not (Content and Content.BagTipsType) or Content.OnRightMouseButtonDownEvent then
    return false
  end
  local Button = UE4.UKismetInputLibrary.PointerEvent_GetEffectingButton(MouseEvent)
  return Button.KeyName == "RightMouseButton"
end

function M:OnPreviewMouseButtonDown(MyGeometry, MouseEvent)
  local Reply = M.Super.OnPreviewMouseButtonDown(self, MyGeometry, MouseEvent)
  RecycleInput.Start(self, MouseEvent)
  return Reply
end

function M:OnMouseLeave(...)
  RecycleInput.Cancel(self)
  return M.Super.OnMouseLeave(self, ...)
end

function M:OnMouseButtonDown(MyGeometry, MouseEvent)
  if IsIdleBagRightButton(self, MouseEvent) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  local BagView = self.Content and self.Content.BagTipsType and M.GetBagView()
  if BagView and BagView.ClearSelectionByPress then
    local bPressPinnedCell = BagView.GetBagTipsClickSource ~= nil and BagView:GetBagTipsClickSource() == self
    BagView:ClearSelectionByPress(bPressPinnedCell, MouseEvent)
  end
  return M.Super.OnMouseButtonDown(self, MyGeometry, MouseEvent)
end

function M:OnMouseButtonUp(MyGeometry, MouseEvent)
  if UE4.UKismetInputLibrary.PointerEvent_GetEffectingButton(MouseEvent).KeyName == "RightMouseButton" then
    RecycleInput.Cancel(self)
  end
  if IsIdleBagRightButton(self, MouseEvent) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return M.Super.OnMouseButtonUp(self, MyGeometry, MouseEvent)
end

function M:OnMouseCaptureLost()
  RecycleInput.Cancel(self)
  local BagView = self.Content and self.Content.BagTipsType and M.GetBagView()
  if BagView and BagView.OnBagTipsPressReleased then
    BagView:OnBagTipsPressReleased()
  end
end

function M:BP_OnEntryReleased()
  RecycleInput.Cancel(self)
  M.Super.BP_OnEntryReleased(self)
end

function M:Destruct()
  RecycleInput.Cancel(self)
  M.Super.Destruct(self)
end

function M:OpenClickItemDetails(MenuAnchor, Extra)
  if not MenuAnchor.ItemDetailsMenuAnchor:IsOpen() then
    MenuAnchor:OpenItemDetailsWidget(false, Extra)
  end
  MenuAnchor:SetAllowRetain(true)
end

function M:InitCommonView()
  if self.bDontRemoveSubWidget then
    for _, Widget in pairs(self.Node_Widget:GetAllChildren()) do
      Widget:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
  else
    self.Node_Widget:ClearChildren()
    self.WidgetMap = {}
    self.WidgetLayerMap = {}
  end
  M.Super.InitCommonView(self)
end

function M:InitCompView()
  M.Super.InitCompView(self)
  self:SetItemSelect(self.Content and self.Content.bSelectTag == true)
  self:SetCount(self.Count, self.NeedCount, self.MaxCount, self.NotCountFormat, self.bShowNotHaveStyle)
  self:SetBonus(self.BonusType, self.ExtraBonusText)
  if self.ProductType == CommonConst.ArmoryType.Mod then
    if self.ModLevel and self.ModLevel > 0 then
      self:SetItemStartLevel(self.ModLevel)
    end
  else
    self:SetName(self.ItemName)
    self:SetLevel(self.Level)
    self:SetItemStartLevel(self.StartLevelNum)
  end
  self:SetIsCanGet(self.bCanGet, self.CanGetStyle)
  self:SetOutline(self.bOutline)
  self:SetSelectNum(self.SelectNeedCount, self.SelectTotalCount)
  if self.ItemType == CommonConst.DataType.Weapon then
    self:SetWeaponPhantomIcon(self.Uuid)
  end
  self:SetItemSold(self.bSold)
  self:SetCustomTag(self.Content.bAllowCustom)
  self:SetLock(self.LockType)
  self:SetShadow(self.bShadow)
  self:SetIsGot(self.bHasGot)
  self:SetIsGot2(self.Content.bHasGot2)
  self:SetRareTag(self.bRare)
  self:SetTimeLimitData(self.TimeLimitData)
  self:SetTimeTag(self.Content.TimeTagList)
  self:SetRedDot(self.RedDotType)
end

AssembleComponents(M)
return M
