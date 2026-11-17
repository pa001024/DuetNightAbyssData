require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagData = require("BluePrints.UI.WBP.DNASeasonBag.Model.DNASeasonBagData")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local AffixValueUtils = require("BluePrints.Combat.DNASeason.DNASeasonAffixValueUtils")
local UIConst = require("BluePrints.UI.UIConst")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:BindTypePanels()
  self.TypeSwitcher, self.TypePanels, self.PanelSelect, self.FrameSelect, self.OutLightSelect = SeasonBagUI.Get(self, "WS_Type"), {}, nil, nil, nil
  if IsValid(self.TypeSwitcher) and self.TypeSwitcher.GetChildAt then
    self.TypePanels.Place = self.TypeSwitcher:GetChildAt(0)
    self.TypePanels.Empty = self.TypeSwitcher:GetChildAt(1)
    if IsValid(self.TypePanels.Place) and self.TypePanels.Place.GetChildAt then
      self.PanelSelect = self.TypePanels.Place:GetChildAt(2)
      if IsValid(self.PanelSelect) and self.PanelSelect.GetChildAt then
        self.FrameSelect = self.PanelSelect:GetChildAt(0)
        self.OutLightSelect = self.PanelSelect:GetChildAt(1)
      end
    end
  end
end

function M:ConfigureInputHitTest()
  for _, Name in ipairs({
    "Text_Name",
    "Text_Effect"
  }) do
    local Widget = SeasonBagUI.Get(self, Name)
    if IsValid(Widget) then
      Widget:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    end
  end
  if IsValid(self.FrameSelect) then
    self.FrameSelect:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
  end
  if IsValid(self.OutLightSelect) then
    self.OutLightSelect:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
  end
end

function M:Initialize(Initializer)
  self.CraftItemUid = nil
  self.DropContent = nil
  self.OwnerPanel, self.Socket, self.bDetach, self.PreviewInlayItemUid, self.InlayEquipSlotType, self.bControlsBound, self.Bindings, self.AnimationStartTimes = nil, nil, false, nil, nil, false, {}, {}
  self:BindTypePanels()
  self:ConfigureInputHitTest()
  self.bIsDealWithVirtualAccept = true
end

function M:SetSelected(bSelected)
  self.bSelected = true == bSelected
  local bCanCancelPreview = self.bSelected and self.PreviewInlayItemUid ~= nil
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Panel_Cancel"), bCanCancelPreview)
  SeasonBagUI.Show(self.PanelSelect, self.bSelected)
  self:StopAllAnimations()
  self:PlayAnimation(self.bSelected and self.Press or self.Normal)
end

function M:Init(OwnerPanel, Socket, bDetach, bSelected, PreviewInlayItemUid, InlayEquipSlotType, BagTipsType)
  if not self.bControlsBound then
    SeasonBagUI.BindNamed(self, "Btn_Click", M.OnClick)
    SeasonBagUI.BindNamed(self, "Btn_Cancel", M.OnCancelClick)
    local Cancel = SeasonBagUI.Get(self, "Btn_Cancel")
    if IsValid(Cancel) and Cancel.TryOverrideSoundFunc then
      Cancel.AudioEventPath = "event:/ui/common/click_mid"
      Cancel.AudioPlayCase = EUIAudioPlayCase.OnMouseDown
    end
    self.bControlsBound = true
  end
  self.OwnerPanel, self.Socket, self.bDetach, self.PreviewInlayItemUid, self.InlayEquipSlotType, self.BagTipsType = OwnerPanel, Socket, bDetach, PreviewInlayItemUid, InlayEquipSlotType, BagTipsType
  if not (IsValid(self.TypeSwitcher) and self.TypePanels and IsValid(self.TypePanels.Place) and IsValid(self.TypePanels.Empty) and IsValid(self.PanelSelect) and IsValid(self.FrameSelect)) or not IsValid(self.OutLightSelect) then
    self:BindTypePanels()
  end
  self:ConfigureInputHitTest()
  self.CraftItemUid = SeasonBagController.CraftSelection and SeasonBagController.CraftSelection.ItemUid
  local bPreviewInlay = Socket and not bDetach and nil ~= PreviewInlayItemUid
  local bEmpty = not Socket or Socket.bEmpty and not bPreviewInlay
  SeasonBagUI.Switch(self.TypeSwitcher, self.TypePanels[bEmpty and "Empty" or "Place"])
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Empty"), SeasonBagUI.Text(Socket and "UI_EquipCraft_SocketInlayAvailable" or "UI_EquipCraft_SocketInlayUnavailable"))
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Icon_Add"), nil ~= Socket and Socket.bEmpty and not bDetach and not bPreviewInlay)
  self:SetSelected(bSelected)
  local Module = SeasonBagController:GetModel():GetItemModule()
  local DisplayItemUid = bPreviewInlay and PreviewInlayItemUid or Socket and Socket.ItemUid
  local Asset = DisplayItemUid and Module and Module:GetDNASeasonAsset(DisplayItemUid)
  local Info = SeasonBagData.GetAssetPresentation(Asset)
  Info.Count = DisplayItemUid and 1 or nil
  Info.ItemUid, Info.bReady, Info.bResolved, Info.bEmpty = DisplayItemUid, nil ~= Module, nil ~= Asset, nil == Asset
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Name"), SeasonBagUI.Text(Info.NameKey))
  local InlayAffix = AffixValueUtils.ResolveInlayAffix(Info.ItemId, self.InlayEquipSlotType)
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Effect"), AffixValueUtils.FormatInlayEffectText(InlayAffix))
  local Item = SeasonBagUI.Get(self, "Item")
  if IsValid(Item) and Item.Init then
    if self.DropContent then
      self.DropContent.OnDrop, self.DropContent.ParentWidget = nil, nil
    end
    local Content = SeasonBagUI.ItemContent(Info, self)
    Content.OnDrop = M.OnCraftItemDrop
    Content.bEnableDrag = false
    self.DropContent = Content
    Item:Init(Content)
    Item.bIsFocusable = false
  end
end

function M:OnCraftItemDrop(Payload)
  if self.bDetach or not self.Socket then
    return SeasonBagUI.OnCraftItemDrop(self.OwnerPanel, Payload, 0, self.CraftItemUid)
  end
  return SeasonBagUI.OnCraftItemDrop(self.OwnerPanel, Payload, self.Socket.SocketIndex, self.CraftItemUid)
end

function M:OnDrop(Geometry, PointerEvent, Operation)
  if not Operation or Operation.Tag ~= "WBP_Com_Item_Season_L" then
    return false
  end
  local Payload = Operation.Payload
  if Payload and Payload.bCraftDragSource then
    local SourceWidget = Payload.DragSourceWidget
    if IsValid(SourceWidget) then
      SourceWidget:OnDragCancelled(PointerEvent, Operation)
    end
    return true
  end
  self:OnCraftItemDrop(Operation.Payload)
  return true
end

function M:BP_GetDesiredFocusTarget()
  local Btn_Click = SeasonBagUI.Get(self, "Btn_Click")
  return Btn_Click
end

function M:OnAddedToFocusPath(InFocusEvent)
  if self.OwnerPanel then
    local Old = self.OwnerPanel.FocusItem
    local CanSelect = self.Socket and self.Socket.bEmpty and not self.bDetach
    self.OwnerPanel.FocusItem = self
    self.OwnerPanel.FaceButtonLeftKeyText = self.PreviewInlayItemUid and self.bSelected and GText("UI_Armory_Quick_Unequip")
    self.OwnerPanel.FaceButtonBottomKeyText = CanSelect and GText("UI_CTL_Select")
  end
  local Item = SeasonBagUI.Get(self, "Item")
  Item:OnFocusReceived(nil, InFocusEvent)
end

function M:OnRemovedFromFocusPath(InFocusEvent)
  if self.OwnerPanel and self.OwnerPanel.FocusItem == self then
    self.OwnerPanel.FocusItem = nil
    self.OwnerPanel.FaceButtonLeftKeyText = nil
    self.OwnerPanel.FaceButtonBottomKeyText = nil
  end
  local Item = SeasonBagUI.Get(self, "Item")
  Item:OnFocusLost(InFocusEvent)
end

function M:OnClick()
  if self.Socket and not self.Socket.bEmpty and UIUtils.IsGamepadInput() then
    local BagView = SeasonBagController and SeasonBagController.BagView
    if IsValid(BagView) and BagView.ToggleFocusedItemTips and not BagView:IsGamepadBagTipsEnabled() then
      BagView:ToggleFocusedItemTips()
    end
    return
  end
  if self.Socket and self.Socket.bEmpty and not self.bDetach then
    local Ok = SeasonBagController:SetCraftParameter("SocketIndex", self.Socket.SocketIndex)
    if not Ok then
      return
    end
    local bSelected = self.bSelected
    if self.OwnerPanel and self.OwnerPanel.SetSelectedInlayItem then
      self.OwnerPanel:SetSelectedInlayItem(self)
    end
    if bSelected and UIUtils.IsGamepadInput() then
      local bOpenedInlayBag = SeasonBagController:ShowPunchInlayBag()
      SeasonBagController:NotifyStateChanged()
      if self.OwnerPanel.InitGamepadFocusWidget then
        self.OwnerPanel:InitGamepadFocusWidget()
      end
      if bOpenedInlayBag and self.OwnerPanel.ShowInlayMask then
        self.OwnerPanel:ShowInlayMask()
      end
    end
  end
end

function M:OnMouseButtonUp(Geometry, Event)
  if UIUtils.IsGamepadInput() then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  local Button = UE4.UKismetInputLibrary.PointerEvent_GetEffectingButton(Event)
  if self.Socket and not self.bDetach and (Button.KeyName == "LeftMouseButton" or UE4.UKismetInputLibrary.PointerEvent_IsTouchEvent(Event)) then
    self:OnClick()
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnCancelClick()
  if self.bSelected and self.PreviewInlayItemUid ~= nil and self.Socket then
    local Ok = SeasonBagController:SetCraftParameter("InlayItemUid", nil)
    local Cancel = SeasonBagUI.Get(self, "Btn_Cancel")
    if Ok and (not IsValid(Cancel) or not Cancel.TryOverrideSoundFunc) then
      AudioManager(self):PlayUISound(self, "event:/ui/common/click_mid", nil, nil)
    end
  end
end

function M:Destruct()
  self.CraftItemUid = nil
  if self.DropContent then
    self.DropContent.OnDrop, self.DropContent.ParentWidget = nil, nil
  end
  self.DropContent = nil
  SeasonBagUI.UnbindAll(self)
  self.OwnerPanel, self.Socket, self.bDetach, self.bSelected, self.PreviewInlayItemUid, self.InlayEquipSlotType, self.bControlsBound, self.Bindings, self.AnimationStartTimes, self.TypeSwitcher, self.TypePanels, self.PanelSelect, self.FrameSelect, self.OutLightSelect = nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil
end

return M
