require("UnLua")
local EquipItem = require("BluePrints.UI.WBP.DNASeasonEquip.DNASeasonEquipItem")
local SeasonItemUniversal = require("BluePrints.UI.WBP.DNASeasonEquip.Widget.WBP_Com_Item_Season_Universal_C")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local RecycleInput = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagRecycleInput")
local M = Class({
  "BluePrints.UI.UI_PC.Common.Common_Item.WBP_Com_item_Universal_L_C"
})

local function BagPanel(Widget)
  local Content = Widget.Content
  return Content and Content.SeasonBagSlot ~= nil and SeasonItemUniversal.GetBagView() or nil
end

function M:OnPreviewKeyDown(Geometry, Event)
  local Reply = SeasonItemUniversal.HandleBagItemPreviewKey(self, Geometry, Event)
  if Reply then
    return Reply
  end
  if M.Super.OnPreviewKeyDown then
    return M.Super.OnPreviewKeyDown(self, Geometry, Event)
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnKeyUp(Geometry, Event)
  SeasonItemUniversal.ClearRecycleAcceptOnKeyUp(self, Event)
  if M.Super.OnKeyUp then
    return M.Super.OnKeyUp(self, Geometry, Event)
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

local SeasonCraftEmptyAsset = "/Game/UI/WBP/Common/Item/Widget/Season/WBP_Com_Item_Season_CraftEmpty.WBP_Com_Item_Season_CraftEmpty"
local SeasonEquipmentAsset = "/Game/UI/WBP/Common/Item/Widget/Season/WBP_Com_Item_Season_Equipment.WBP_Com_Item_Season_Equipment_C"
local SeasonEquipmentEmptyAsset = "/Game/UI/WBP/Common/Item/Widget/Season/WBP_Com_Item_Season_Equipment_Empty.WBP_Com_Item_Season_Equipment_Empty_C"
local EmptyPartIconRoot = "/Game/UI/Texture/Dynamic/Atlas/Season/T_Season_Equipment_"
local MainEmptyPartIcons = {
  "IconHead",
  "IconBody",
  "IconHand",
  "IconFoot",
  "IconEar",
  "IconNeck",
  "IconRing",
  "IconRing"
}
local AssistEmptyPartIcons = {
  "IconSeal",
  "IconPendant",
  "IconPattern",
  "IconBook"
}
local EmptyPartTextures = {}

local function EmptyPartTexture(SlotIndex)
  local Name
  if SlotIndex >= 1 and SlotIndex <= #MainEmptyPartIcons then
    Name = MainEmptyPartIcons[SlotIndex]
  elseif SlotIndex >= 9 and SlotIndex <= 16 then
    Name = AssistEmptyPartIcons[(SlotIndex - 9) % 4 + 1]
  end
  if not Name then
    return nil
  end
  if nil == EmptyPartTextures[Name] then
    local Path = EmptyPartIconRoot .. Name .. ".T_Season_Equipment_" .. Name
    EmptyPartTextures[Name] = LoadObject(Path) or false
  end
  if EmptyPartTextures[Name] then
    return EmptyPartTextures[Name]
  end
  return nil
end

function M:RefreshSeasonEquipment()
  local ViewModel = self.Content and self.Content.DNASeasonIconViewModel
  if not IsValid(self.Season_Equipment) then
    self.Season_Equipment = UIManager(self):CreateWidget(SeasonEquipmentAsset)
  end
  if IsValid(self.Season_Equipment) then
    self.Season_Equipment:Refresh(ViewModel)
    self:AddWidgetToNode(self.Season_Equipment)
  end
end

function M:RefreshEquipmentEmpty()
  if not IsValid(self.Season_EquipmentEmpty) then
    self.Season_EquipmentEmpty = UIManager(self):CreateWidget(SeasonEquipmentEmptyAsset)
  end
  if not IsValid(self.Season_EquipmentEmpty) then
    return
  end
  self:AddWidgetToNode(self.Season_EquipmentEmpty)
  local Slot = self.Content and self.Content.SeasonBagSlot
  local Texture = EmptyPartTexture(Slot and Slot.SlotIndex or 0)
  local Image = self.Season_EquipmentEmpty.Image_Part
  if Texture and IsValid(Image) then
    Image:SetBrushResourceObject(Texture)
  end
end

function M:RefreshCraftEmpty()
  if not IsValid(self.Season_CraftEmpty) then
    self.Season_CraftEmpty = UIManager(self):CreateWidget(SeasonCraftEmptyAsset)
  end
  if not IsValid(self.Season_CraftEmpty) then
    return
  end
  self:AddWidgetToNode(self.Season_CraftEmpty)
end

function M:HideCraftEmpty()
  if IsValid(self.Season_CraftEmpty) then
    self:RemoveWidgetFromNode(self.Season_CraftEmpty)
  end
end

function M:HideEquipmentEmpty()
  if IsValid(self.Season_EquipmentEmpty) then
    self:RemoveWidgetFromNode(self.Season_EquipmentEmpty)
  end
end

function M:HideSeasonEquipment()
  if IsValid(self.Season_Equipment) then
    self:RemoveWidgetFromNode(self.Season_Equipment)
  end
end

local DragTag = "WBP_Com_Item_Season_L"

local function IsBagOrStashSlot(Widget)
  local Slot = Widget.Content and Widget.Content.SeasonBagSlot
  local Types = SeasonBagCommon.ContainerType
  return nil ~= Slot and (Slot.ContainerType == Types.Bag or Slot.ContainerType == Types.Stash)
end

local function IsOwnerListScrollDisabled(Widget)
  local List = UE4.UUserListEntryLibrary.GetOwningListView(Widget)
  return IsValid(List) and List.IsDisableScroll and List:IsDisableScroll()
end

local function ShouldDeferListDrag(Widget)
  return UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Touch and IsBagOrStashSlot(Widget) and IsValid(UE4.UUserListEntryLibrary.GetOwningListView(Widget)) and not IsOwnerListScrollDisabled(Widget)
end

local function ScrollOwnerListByDelta(Widget, DeltaY)
  local List = UE4.UUserListEntryLibrary.GetOwningListView(Widget)
  if not (IsValid(List) and List.GetScrollOffset and List.SetScrollOffset and List.GetEntryWidth and List.GetEntryHeight) or 0 == DeltaY then
    return
  end
  local EntryWidth = List:GetEntryWidth()
  local EntryHeight = List:GetEntryHeight()
  local Geo = List:GetCachedGeometry()
  local LocalSize = UE4.USlateBlueprintLibrary.GetLocalSize(Geo)
  if not (EntryWidth and not (EntryWidth <= 0) and EntryHeight and not (EntryHeight <= 0) and LocalSize) or LocalSize.X <= 0 then
    return
  end
  local Origin = UE4.USlateBlueprintLibrary.AbsoluteToLocal(Geo, UE4.FVector2D(0, 0))
  local Shifted = UE4.USlateBlueprintLibrary.AbsoluteToLocal(Geo, UE4.FVector2D(0, DeltaY))
  local LocalDeltaY = Shifted.Y - Origin.Y
  local Width = LocalSize.X - (List.ScrollBarDesireSize or 0)
  local Columns = math.max(1, math.floor(Width / EntryWidth))
  local Current = List:GetScrollOffset()
  local MaxOffset = List.GetScrollOffsetOfEnd and List:GetScrollOffsetOfEnd() or Current
  local Offset = Current - LocalDeltaY * Columns / EntryHeight
  if Offset < 0 then
    Offset = 0
  end
  if MaxOffset < Offset then
    Offset = MaxOffset
  end
  List:SetScrollOffset(Offset)
end

local function AngleFromHorizontal(From, To)
  local Degrees = math.abs(math.deg(math.atan(To.Y - From.Y, To.X - From.X)))
  if Degrees > 90 then
    Degrees = 180 - Degrees
  end
  return Degrees
end

local function ShouldStartItemDrag(From, To, Elapsed, bAlreadyScrolling, RecentFrom, PointerEvent)
  local bHorizontal = AngleFromHorizontal(From, To) < SeasonBagCommon.DragHorizontalAngle
  if bAlreadyScrolling and RecentFrom and PointerEvent and UE4.UUIFunctionLibrary.HasTraveledFarEnoughToTriggerDrag(PointerEvent, RecentFrom) then
    bHorizontal = bHorizontal or AngleFromHorizontal(RecentFrom, To) < SeasonBagCommon.DragHorizontalAngle
  end
  local bLongPress = not bAlreadyScrolling and Elapsed >= SeasonBagCommon.DragLongPressTime
  return bHorizontal or bLongPress
end

local function HandleDeferredListDrag(Widget, PointerEvent, DragKey)
  if not (Widget.bDeferListDrag and Widget.bEnableDrag and Widget:HasMouseCapture()) or not Widget.MouseDownPos then
    return nil
  end
  local Pos = UE4.UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(PointerEvent)
  local bTraveled = UE4.UUIFunctionLibrary.HasTraveledFarEnoughToTriggerDrag(PointerEvent, Widget.MouseDownPos)
  if not bTraveled and not Widget.bListScrollGesture then
    return nil
  end
  local Elapsed = UE4.UGameplayStatics.GetRealTimeSeconds(Widget) - (Widget.MouseDownTime or 0)
  local Last = Widget.LastScrollPos or Widget.MouseDownPos
  if bTraveled and ShouldStartItemDrag(Widget.MouseDownPos, Pos, Elapsed, Widget.bListScrollGesture, Last, PointerEvent) then
    Widget.bDeferListDrag = false
    Widget.bListScrollGesture = false
    Widget.bListDragGesture = false
    Widget.bTouchGesture = true
    Widget.LastScrollPos = nil
    return UE4.UWidgetBlueprintLibrary.DetectDragIfPressed(PointerEvent, Widget, DragKey)
  end
  if not bTraveled then
    return nil
  end
  if not Widget.bListScrollGesture then
    Widget.bListScrollGesture = true
    Widget.bTouchGesture = true
  end
  ScrollOwnerListByDelta(Widget, Pos.Y - Last.Y)
  Widget.LastScrollPos = Pos
  return UE4.UWidgetBlueprintLibrary.Handled()
end

local function BindDrag(Widget, Content)
  Widget.bEnableDrag = Content.bEnableDrag == true
  Widget._CreateDragWidget = Content.CreateDragWidget
  Widget._OnDrop = Content.OnDrop
  Widget._OnDragStart = Content.OnDragStart
  Widget._OnDragEnd = Content.OnDragEnd
  Widget.DragPivot = Content.DragPivot
  Widget.DragOffset = Content.DragOffset
end

local function ConsumePendingFocus(Widget, Content)
  if Content and Content.bPendingFocus then
    Content.bPendingFocus = false
    Widget:SetFocus()
  end
end

local function ApplySlotSwitch(Widget, bEmpty)
  local Switcher = Widget.WS_Type
  if IsValid(Switcher) and Switcher.SetActiveWidgetIndex then
    Switcher:SetActiveWidgetIndex(bEmpty and 1 or 0)
  end
end

local function ClearItemIcon(Widget)
  local Item = Widget.Item
  local Icon = Item and Item.Item_BG
  local Material = Icon and Icon.GetDynamicMaterial and Icon:GetDynamicMaterial()
  if Material then
    Material:SetScalarParameterValue("IconOpacity", 0)
  end
end

function M:Construct()
  local Content = self.PendingDragContent
  if not Content then
    return
  end
  self.PendingDragContent = nil
  self:Init(Content)
  self.bEnableDrag = false
  self:ShowDragIconOnly()
end

function M:ShowDragIconOnly()
  local Collapsed = UIConst.VisibilityOp.Collapsed
  if IsValid(self.Node_Widget) then
    self.Node_Widget:SetVisibility(Collapsed)
  end
  if IsValid(self.Flash) then
    self.Flash:SetVisibility(Collapsed)
  end
  if IsValid(self.Item_VX) then
    self.Item_VX:SetVisibility(Collapsed)
  end
  SeasonItemUniversal.ApplySpecial(self, nil)
  local Item = self.Item
  if IsValid(Item) and IsValid(Item.Item_BGPanel) then
    Item.Item_BGPanel:SetVisibility(Collapsed)
  end
  self:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
  self:SetRenderScale(FVector2D(0.8, 0.8))
end

function M:InitData(Content)
  RecycleInput.Cancel(self)
  self.bIsDealWithVirtualAccept = Content and Content.SeasonBagSlot ~= nil
  self:SetDragHighlight(false)
  self:SetDragHover(false)
  self.bListDragGesture = false
  self.bDeferListDrag = false
  self.bListScrollGesture = false
  self.bTouchGesture = false
  self.LastScrollPos = nil
  SeasonItemUniversal.ApplySpecial(self, Content.DNASeasonIconViewModel)
  if Content.bEmpty then
    ApplySlotSwitch(self, true)
    Content.Type = nil
    Content.ItemType = nil
    Content.IsShowDetails = false
    Content.OnHoverChanged = nil
    M.Super.InitData(self, Content)
    BindDrag(self, Content)
    ConsumePendingFocus(self, Content)
    return
  end
  local MenuAnchor = self.Item and self.Item.ItemDetails_MenuAnchor
  ClearItemIcon(self)
  self:HideSeasonEquipment()
  SeasonItemUniversal.BindBagTipsHover(self, Content)
  if Content.Type == "Resource" or Content.ItemType == "Resource" then
    M.Super.InitData(self, Content)
    ApplySlotSwitch(self, false)
    BindDrag(self, Content)
    if MenuAnchor then
      MenuAnchor.OverrideShowTipClass = nil
      MenuAnchor:InitializeSetUp(self, Content, true)
    end
    ConsumePendingFocus(self, Content)
    return
  end
  Content.Type = "DNASeasonEquip"
  Content.ItemType = "DNASeasonEquip"
  if nil == Content.IsShowDetails then
    Content.IsShowDetails = true
  end
  Content.bNotShowAccess = true
  Content.bIgnoreHoverReopenWhenOpen = true
  M.Super.InitData(self, Content)
  ApplySlotSwitch(self, false)
  BindDrag(self, Content)
  if MenuAnchor and Content.IsShowDetails then
    MenuAnchor.OverrideShowTipClass = LoadClass(EquipItem.AssetPaths.Tips)
    MenuAnchor:InitializeSetUp(self, Content, true)
  end
  ConsumePendingFocus(self, Content)
end

function M:SetRarity(Rarity)
  if self.ItemType ~= "DNASeasonEquip" then
    return M.Super.SetRarity(self, Rarity)
  end
  local FrameRarity = EquipItem.GetItemFrameRarity(Rarity)
  if not FrameRarity then
    return M.Super.SetRarity(self, Rarity)
  end
  local ItemBg = not self.Item or self.Item.Item_BGPanel or self.Item.Item_BG
  local DynamicMaterial = ItemBg and ItemBg:GetDynamicMaterial()
  if not IsValid(DynamicMaterial) then
    return
  end
  DynamicMaterial:SetScalarParameterValue("Index", FrameRarity)
  DynamicMaterial:SetScalarParameterValue("Colorful_Alpha", 0.35)
  DynamicMaterial:SetScalarParameterValue("AddOpacity", 0)
  DynamicMaterial:SetScalarParameterValue("IconAddOpacity", 0)
  if self._MostRarityFX and self.WidgetMap and self.WidgetMap[self._MostRarityFX] then
    self:RemoveWidgetFromNode(self._MostRarityFX)
  end
end

function M:InitCompView()
  M.Super.InitCompView(self)
  if self.Content and self.Content.bEquipPartEmpty == true then
    self:HideCraftEmpty()
    self:HideSeasonEquipment()
    self:RefreshEquipmentEmpty()
    return
  end
  if self.Content and self.Content.bCraftEmpty then
    self:HideSeasonEquipment()
    self:RefreshCraftEmpty()
    return
  end
  self:HideCraftEmpty()
  self:HideEquipmentEmpty()
  if self.ItemType == "DNASeasonEquip" then
    self:RefreshSeasonEquipment()
    return
  end
  self:HideSeasonEquipment()
end

function M:InitEmpty()
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  Content.Id = 0
  Content.bEmpty = true
  self:Init(Content)
end

function M:OpenBagTips(bIsHoverState)
  return SeasonItemUniversal.OpenBagTips(self, bIsHoverState)
end

function M:SetBagTipsOpenState(bOpen)
  if self.Content then
    self.Content.IsShowTips = true == bOpen
  end
  if bOpen then
    return
  end
  if self.Content then
    self.Content.IsSelect = true == self.bBagSelected
  end
end

local function IsPCPointer(Widget)
  return CommonUtils.GetDeviceTypeByPlatformName(Widget) == "PC"
end

local function IsVisualHovered(Widget)
  if UIUtils.IsGamepadInput() then
    return Widget.IsInFocusPath == true
  end
  return IsPCPointer(Widget) and Widget:IsHovered()
end

local function ResolveVisualState(Widget)
  if Widget.NotInteractive then
    return "Normal"
  end
  if Widget.bVisualPressed then
    return "Pressed"
  end
  if Widget.bBagSelected then
    return "Selected"
  end
  if Widget.bVisualHovered then
    return "Hovered"
  end
  return "Normal"
end

local function VisualAnimation(Item, State, PreviousState)
  if "Selected" == State then
    return Item.Click
  end
  if "Pressed" == State then
    return Item.Press
  end
  if "Hovered" == State then
    return Item.Hover
  end
  if "Hovered" == PreviousState or "Pressed" == PreviousState then
    return Item.UnHover
  end
  return Item.Normal
end

local function CallWithVisualRestore(Widget, Handler, ...)
  local Revision = Widget.VisualRevision
  local Reply = Handler(Widget, ...)
  if Widget.VisualRevision == Revision then
    Widget:ApplyVisualState(true, true)
  end
  return Reply
end

function M:ApplyVisualState(bAnimate, bRestore)
  local State = ResolveVisualState(self)
  local PreviousState = self.VisualState
  if State == PreviousState and not bRestore then
    return
  end
  local Item = self.Item
  if not IsValid(Item) then
    return
  end
  self.VisualState = State
  local Animation = VisualAnimation(Item, State, PreviousState)
  if not IsValid(Animation) then
    return
  end
  Item:StopAllAnimations()
  if bAnimate and State ~= PreviousState then
    Item:PlayAnimation(Animation)
  else
    Item:PlayAnimation(Animation, Animation:GetEndTime())
  end
end

function M:ApplyEmptyGamepadHover()
  local bShow = UIUtils.IsGamepadInput() and self.IsInFocusPath == true and UIUtils.HasAnyFocus(self) and self.Content ~= nil and true == self.Content.bEmpty
  if true == self.bEmptyFocusHover == bShow then
    return
  end
  self.bEmptyFocusHover = bShow
  local Animation = self.Hover
  if not IsValid(Animation) then
    return
  end
  if bShow then
    self:PlayAnimation(Animation)
    return
  end
  self:PlayAnimation(Animation)
  if self.SetAnimationCurrentTime then
    self:SetAnimationCurrentTime(Animation, 0)
  end
  self:StopAnimation(Animation)
end

function M:OnListItemObjectSet(Content)
  M.Super.OnListItemObjectSet(self, Content)
  self.bBagSelected = nil ~= Content and Content.IsSelect == true and not self.NotInteractive
  if Content then
    Content.IsSelect = self.bBagSelected
  end
  self.bVisualPressed = false
  self.bVisualHovered = IsVisualHovered(self)
  self.VisualState = nil
  self:ApplyVisualState(false)
  self:ApplyEmptyGamepadHover()
end

function M:SetBagSelected(bSelected, bAnimate)
  local bTarget = true == bSelected and not self.NotInteractive
  if self.bBagSelected == bTarget then
    return
  end
  self.bBagSelected = bTarget
  self.VisualRevision = (self.VisualRevision or 0) + 1
  if self.Content then
    self.Content.IsSelect = bTarget
  end
  self:ApplyVisualState(bAnimate)
end

function M:SetSelected(IsSelected, bAnim)
  self:SetBagSelected(IsSelected, false ~= bAnim)
end

function M:OnAddedToFocusPath(InFocusEvent)
  self.IsInFocusPath = true
  self.bVisualHovered = IsVisualHovered(self)
  if not UIUtils.IsGamepadInput() then
    self:ApplyVisualState(true)
  end
  if M.Super.OnAddedToFocusPath then
    M.Super.OnAddedToFocusPath(self, InFocusEvent)
  end
end

function M:OnRemovedFromFocusPath(InFocusEvent)
  SeasonItemUniversal.ClearRecycleAcceptForItem(self)
  self.IsInFocusPath = false
  self.bVisualHovered = IsVisualHovered(self)
  self:ApplyVisualState(true)
  self:ApplyEmptyGamepadHover()
  if M.Super.OnRemovedFromFocusPath then
    M.Super.OnRemovedFromFocusPath(self, InFocusEvent)
  end
end

function M:OnMouseEnter(MyGeometry, MouseEvent)
  local Bag = BagPanel(self)
  if Bag and Bag.SetHoveredCell then
    Bag:SetHoveredCell(self)
  end
  if UIUtils.IsGamepadInput() then
    return nil
  end
  self.bVisualHovered = IsPCPointer(self)
  return CallWithVisualRestore(self, M.Super.OnMouseEnter, MyGeometry, MouseEvent)
end

function M:OnMouseLeave(MouseEvent)
  RecycleInput.Cancel(self)
  local Bag = BagPanel(self)
  if Bag and Bag.ClearHoveredCell then
    Bag:ClearHoveredCell(self)
  end
  if UIUtils.IsGamepadInput() then
    return nil
  end
  self.bVisualHovered = false
  self.bVisualPressed = false
  return CallWithVisualRestore(self, M.Super.OnMouseLeave, MouseEvent)
end

function M:OnFocusLost(InFocusEvent)
  SeasonItemUniversal.OnFocusLost(self, InFocusEvent)
end

function M:OnFocusReceived(MyGeometry, InFocusEvent)
  local Reply = SeasonItemUniversal.OnFocusReceived(self, MyGeometry, InFocusEvent)
  local Bag = BagPanel(self)
  if Bag and Bag.OnCellFocused then
    Bag:OnCellFocused(self)
  end
  self:ApplyVisualState(true)
  self:ApplyEmptyGamepadHover()
  return Reply or UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OpenItemMenu()
  if SeasonItemUniversal.ClickBagTips(self) then
    return
  end
  local ItemContent = self.Content or {}
  local MenuAnchor = self:GetTipsMenuAnchor()
  if not MenuAnchor or not MenuAnchor.ItemDetailsMenuAnchor then
    return
  end
  if self.ItemType ~= "DNASeasonEquip" then
    SeasonItemUniversal.OpenClickItemDetails(self, MenuAnchor)
    return
  end
  if MenuAnchor.ItemDetailsMenuAnchor:IsOpen() then
    return
  end
  local bCenterAnchor = ItemContent.ParentWidget and MenuAnchor == ItemContent.ParentWidget.MenuAnchor_Tips
  if bCenterAnchor and self.Content then
    self.Content.MenuPlacement = EMenuPlacement.MenuPlacement_Center
  end
  MenuAnchor.OverrideShowTipClass = LoadClass(EquipItem.AssetPaths.Tips)
  MenuAnchor:InitializeSetUp(self, self.Content, false)
  if bCenterAnchor and MenuAnchor.ItemDetailsMenuAnchor then
    MenuAnchor.ItemDetailsMenuAnchor:SetPlacement(EMenuPlacement.MenuPlacement_Center)
  end
  SeasonItemUniversal.OpenClickItemDetails(self, MenuAnchor, {
    Uuid = self.Uuid,
    DNASeasonItemUid = self.Uuid,
    Avatar = ItemContent.Avatar,
    SeasonBagSlot = ItemContent.SeasonBagSlot,
    ParentWidget = ItemContent.ParentWidget,
    bNotShowAccess = true,
    MenuPlacement = bCenterAnchor and EMenuPlacement.MenuPlacement_Center or self.MenuPlacement
  })
end

function M:GetTipsMenuAnchor()
  local Content = self.Content
  local Slot = Content and Content.SeasonBagSlot
  local Panel = Content and Content.ParentWidget
  if Slot and Slot.bEquip == true and IsValid(Panel) and IsValid(Panel.MenuAnchor_Tips) then
    return Panel.MenuAnchor_Tips
  end
  return self.Item and self.Item.ItemDetails_MenuAnchor
end

function M:OnPreviewMouseButtonDown(MyGeometry, MouseEvent)
  local Reply = M.Super.OnPreviewMouseButtonDown(self, MyGeometry, MouseEvent)
  RecycleInput.Start(self, MouseEvent)
  return Reply
end

local function OnRecycleTouchHeld(Widget)
  Widget.bTouchGesture = true
end

function M:OnMouseButtonDown(MyGeometry, MouseEvent)
  local Bag = BagPanel(self)
  if Bag and Bag.ClearSelectionByPress then
    Bag:ClearSelectionByPress(self.bBagSelected == true, MouseEvent)
  end
  self.bDeferListDrag = false
  self.bListScrollGesture = false
  self.LastScrollPos = nil
  self.bTouchGesture = false
  if self.bEnableDrag then
    self.bDragStarted = false
    self.MouseDownPos = UE4.UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(MouseEvent)
    self.bListDragGesture = IsBagOrStashSlot(self) and IsValid(UE4.UUserListEntryLibrary.GetOwningListView(self))
    self.MouseDownTime = UE4.UGameplayStatics.GetRealTimeSeconds(self)
  end
  local bLeftButton = UE4.UKismetInputLibrary.PointerEvent_IsMouseButtonDown(MouseEvent, UE4.EKeys.LeftMouseButton)
  local bTouch = UE4.UKismetInputLibrary.PointerEvent_IsTouchEvent(MouseEvent)
  self.bVisualPressed = bLeftButton and IsPCPointer(self) or bTouch
  local Reply = CallWithVisualRestore(self, M.Super.OnMouseButtonDown, MyGeometry, MouseEvent)
  local bCapture = self.bEnableDrag and (bLeftButton or bTouch) and not UIUtils.IsGamepadInput()
  if bCapture and bTouch and UIUtils.IsMobileInput() and self.Content and self.Content.bRecycleInlay then
    RecycleInput.StartTouch(self, MouseEvent, OnRecycleTouchHeld)
  end
  if UIUtils.IsGamepadInput() then
    return UE4.UWidgetBlueprintLibrary.SetUserFocus(UE4.UWidgetBlueprintLibrary.Handled(), self)
  end
  if bCapture and ShouldDeferListDrag(self) then
    self.bDeferListDrag = true
    self.LastScrollPos = self.MouseDownPos
    return UE4.UWidgetBlueprintLibrary.CaptureMouse(UE4.UWidgetBlueprintLibrary.Handled(), self)
  end
  if bCapture then
    local DetectReply = UE4.UWidgetBlueprintLibrary.DetectDragIfPressed(MouseEvent, self, UE4.EKeys.LeftMouseButton)
    return UE4.UWidgetBlueprintLibrary.CaptureMouse(DetectReply, self)
  end
  return Reply
end

function M:OnMouseButtonUp(MyGeometry, MouseEvent)
  local Input = UE4.UKismetInputLibrary
  if Input.PointerEvent_IsTouchEvent(MouseEvent) or Input.PointerEvent_GetEffectingButton(MouseEvent).KeyName == "RightMouseButton" then
    RecycleInput.Cancel(self)
  end
  local bGesture = self.bTouchGesture == true
  local bTap = not bGesture and self.bDeferListDrag and not self.bDragStarted and not self.bListScrollGesture and IsValid(UE4.UUserListEntryLibrary.GetOwningListView(self))
  self.bTouchGesture = false
  self.bVisualPressed = false
  self.bDeferListDrag = false
  self.bListScrollGesture = false
  self.LastScrollPos = nil
  if bGesture then
    self.bMouseButtonDown = false
    self.bListDragGesture = false
    self:ApplyVisualState(true)
    local Reply = UE4.UWidgetBlueprintLibrary.Handled()
    if self:HasMouseCapture() then
      Reply = UE4.UWidgetBlueprintLibrary.ReleaseMouseCapture(Reply)
    end
    return Reply
  end
  local bReplaySelectedClick = UIUtils.IsMobileInput() and self.Content and self.Content.BagTipsType and "Selected" == ResolveVisualState(self)
  local Reply = CallWithVisualRestore(self, M.Super.OnMouseButtonUp, MyGeometry, MouseEvent)
  if bReplaySelectedClick then
    local Item = self.Item
    if IsValid(Item) and IsValid(Item.Click) then
      if Item.UnbindAllFromAnimationFinished then
        Item:UnbindAllFromAnimationFinished(Item.Click)
      end
      Item:StopAllAnimations()
      Item:PlayAnimation(Item.Click)
    end
  end
  self.bListDragGesture = false
  if self.bEnableDrag and not self.bDragStarted then
    Reply = UE4.UWidgetBlueprintLibrary.ReleaseMouseCapture(Reply)
  end
  if bTap then
    self:OnOwningListItemClicked(self.Content)
  end
  return Reply
end

function M:OnMouseCaptureLost()
  RecycleInput.Cancel(self)
  self.bDeferListDrag = false
  self.bListScrollGesture = false
  self.LastScrollPos = nil
  local Bag = BagPanel(self)
  if Bag and Bag.OnBagTipsPressReleased then
    Bag:OnBagTipsPressReleased()
  end
end

function M:OnTouchMoved(MyGeometry, TouchEvent)
  return self:OnMouseMove(MyGeometry, TouchEvent)
end

function M:OnMouseMove(MyGeometry, MouseEvent)
  RecycleInput.CancelTouchOnMove(self, MouseEvent)
  if self.bDeferListDrag then
    return HandleDeferredListDrag(self, MouseEvent, UE4.EKeys.LeftMouseButton) or UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  if not (self.bEnableDrag and self:HasMouseCapture()) or not self.MouseDownPos then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  local bTraveled = UE4.UUIFunctionLibrary.HasTraveledFarEnoughToTriggerDrag(MouseEvent, self.MouseDownPos)
  if not self.bListDragGesture then
    if bTraveled then
      self.MouseDownPos = nil
      return UE4.UWidgetBlueprintLibrary.DetectDragIfPressed(MouseEvent, self, UE4.EKeys.LeftMouseButton)
    end
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnDragDetected(MyGeometry, PointerEvent)
  if not self.bEnableDrag then
    return nil
  end
  if self.bListDragGesture and self.MouseDownPos and not IsOwnerListScrollDisabled(self) then
    local Pos = UE4.UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(PointerEvent)
    local Elapsed = UE4.UGameplayStatics.GetRealTimeSeconds(self) - (self.MouseDownTime or 0)
    if not ShouldStartItemDrag(self.MouseDownPos, Pos, Elapsed) then
      return nil
    end
  end
  local DragDropOperation = NewObject(UIUtils.GetCommonDragDropOperationClass())
  DragDropOperation.Payload = self.Content
  if self._CreateDragWidget then
    local DragVisual, DragPayload = self._CreateDragWidget(self.ParentWidget, self.Content)
    DragDropOperation.DefaultDragVisual = DragVisual
    if DragPayload then
      DragDropOperation.Payload = DragPayload
    end
  end
  if not IsValid(DragDropOperation.DefaultDragVisual) then
    return nil
  end
  DragDropOperation.Tag = DragTag
  DragDropOperation.Pivot = self.DragPivot or UE4.EDragPivot.CenterCenter
  DragDropOperation.Offset = self.DragOffset or DragDropOperation.Offset
  local BagView = SeasonItemUniversal.GetBagView()
  if BagView and BagView.CloseBagTips then
    BagView:CloseBagTips(self)
  end
  local MenuAnchor = self:GetTipsMenuAnchor()
  if self.IsShowDetails and MenuAnchor then
    MenuAnchor:SetAllowRetain(false)
    MenuAnchor:CloseItemDetailsWidget()
  end
  if self._OnDragStart then
    self._OnDragStart(self, self.Content)
  end
  self.bDragStarted = true
  self.bVisualPressed = false
  self:ApplyVisualState(false)
  if DragDropOperation.Payload then
    DragDropOperation.Payload.DragSourceWidget = self
  end
  return DragDropOperation
end

function M:RestoreDragSource()
  if not self.bDragSourceHidden then
    return
  end
  self.bDragSourceHidden = false
  if self.Content then
    self:Init(self.Content)
  end
end

function M:SetDragHighlight(bShow)
  self.bDragHighlight = true == bShow
  self:RefreshDragFlash()
end

function M:SetDragHover(bShow)
  self.bDragHover = true == bShow
  self:RefreshDragFlash()
end

function M:RefreshDragFlash()
  if IsValid(self.Flash) then
    local bShow = self.bDragHighlight or self.bDragHover
    self.Flash:SetVisibility(bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
end

function M:OnDragEnter(MyGeometry, PointerEvent, Operation)
  if not Operation or Operation.Tag ~= DragTag then
    return
  end
  local Payload = Operation.Payload
  if Payload and Payload.bCraftDragSource then
    return
  end
  self:SetDragHover(true)
end

function M:OnDragLeave(PointerEvent, Operation)
  if not Operation or Operation.Tag ~= DragTag then
    return
  end
  self:SetDragHover(false)
end

function M:OnDragCancelled(PointerEvent, Operation)
  if not Operation or Operation.Tag ~= DragTag then
    return
  end
  self:SetDragHover(false)
  self.bDragStarted = false
  self:RestoreDragSource()
  if self._OnDragEnd then
    self._OnDragEnd(self, Operation.Payload, PointerEvent)
  end
end

function M:OnDrop(MyGeometry, PointerEvent, Operation)
  if not Operation or Operation.Tag ~= DragTag then
    return false
  end
  local Payload = Operation.Payload
  if Payload and Payload.bCraftDragSource then
    local SourceWidget = Payload.DragSourceWidget
    if IsValid(SourceWidget) then
      SourceWidget:OnDragCancelled(PointerEvent, Operation)
    end
    self:SetDragHover(false)
    return true
  end
  if self._OnDrop then
    self._OnDrop(self.ParentWidget, Operation.Payload, self.Content)
  end
  self:SetDragHover(false)
  self.bDragStarted = false
  return true
end

function M:BP_OnEntryReleased()
  RecycleInput.Cancel(self)
  M.Super.BP_OnEntryReleased(self)
end

function M:Destruct()
  RecycleInput.Cancel(self)
  M.Super.Destruct(self)
end

function M:InitDNASeasonEquip(Avatar, ItemUid, Extra)
  local Content, Reason = EquipItem.CreateItemContent(Avatar, ItemUid, Extra)
  if not Content then
    return false, Reason
  end
  self:Init(Content)
  return true
end

return M
