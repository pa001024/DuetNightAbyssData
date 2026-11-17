local MiscUtils = require("Utils.MiscUtils")
require("UnLua")
local CoroutineUtils = require("CoroutineUtils")
local TimeUtils = require("Utils.TimeUtils")
local StrLib = require("BluePrints.Common.DataStructure")
local Deque = StrLib.Deque
local ComItemLayerConfig = UIConst.ComItemLayerManagement
local ComItemLayer = ComItemLayerConfig.Layer
local ComItemOrder = ComItemLayerConfig.Order
local table_sort = table.sort
local xpcall = _ENV.xpcall
local debug_traceback = debug.traceback
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C",
  "BluePrints.UI.BP_EMUserWidgetUtils_C",
  "BluePrints.Common.DelayFrameComponent"
})

function M:Init(Content)
  self:OnListItemObjectSet(Content)
end

function M:OnListItemObjectSet(Content)
  Content.SelfWidget = self
  self.WidgetMap = self.WidgetMap or {}
  self:SyncItemLayerManagementMode()
  self:RemoveAllEvent()
  self:InitData(Content)
  self:InitCompView()
  self:InitNavigationRule()
  if self.AfterInitCallback then
    self.AfterInitCallback(self)
  end
end

function M:InitData(Content)
  self.Content = Content
  self.ParentWidget = Content.ParentWidget
  self.Id = Content.Id or Content.UnitId
  self.ItemType = Content.ItemType
  self.Rarity = Content.Rarity
  self.Icon = Content.Icon
  self.Uuid = Content.Uuid
  self.Count = Content.Count
  self.NeedCount = Content.NeedCount
  self.MaxCount = Content.MaxCount
  self.NotCountFormat = Content.NotCountFormat
  self.SelectNeedCount = Content.SelectNeedCount
  self.SelectTotalCount = Content.SelectTotalCount
  self.bShowNotHaveStyle = Content.bShowNotHaveStyle
  self.PetEntryId = Content.PetEntryId
  self.CountTextRed = Content.CountTextRed
  self.CountTextWhite = Content.CountTextWhite
  self.ItemName = Content.ItemName
  self.Level = Content.Level
  self.NotInteractive = Content.NotInteractive
  self.bPlayInAnim = Content.bPlayInAnim
  self.bSpecial = Content.bSpecial
  self.bCanGet = Content.bCanGet
  self.CanGetStyle = Content.CanGetStyle
  self.bHideGamePad = Content.bHideGamePad
  self.IsShowDetails = Content.IsShowDetails
  self.MenuPlacement = Content.MenuPlacement
  self.UIName = Content.UIName
  self.bNotShowAccess = Content.bNotShowAccess
  self.bCustomStype = Content.bCustomStype
  self.ItemDetailsButton01EventInfo = Content.ItemDetailsButton01EventInfo
  self.ItemDetailsButton02EventInfo = Content.ItemDetailsButton02EventInfo
  self.ItemDetailsLockEventInfo = Content.ItemDetailsLockEventInfo
  self.Item.ItemDetails_MenuAnchor.ParentWidget = self
  self.ItemDetailKeyDownEvent = Content.ItemDetailKeyDownEvent
  self.ItemDetailHandleKeyDown = Content.ItemDetailHandleKeyDown
  self.bNoJumpPreview = Content.bNoJumpPreview
  self.Content.IsShowTips = false
  self.RedDotType = Content.RedDotType
  self.bHasGot = Content.bHasGot
  self.BonusType = Content.BonusType or 0
  self.ExtraBonusText = Content.ExtraBonusText
  self.bSold = Content.bSold
  self.LockType = Content.LockType
  self.bShadow = Content.bShadow
  self.bOutline = Content.bOutline
  self.bAsyncLoadIcon = Content.bAsyncLoadIcon
  self.bUnrevealed = Content.bUnrevealed
  self.bRare = Content.bRare
  self.bInGear = Content.bInGear
  self.WeaponMiniPhantomIconCharId = Content.WeaponMiniPhantomIconCharId
  self.TryOutText = Content.TryOutText
  self.SquadBuildTryOutText = Content.SquadBuildTryOutText
  self.TimeLimitData = Content.TimeLimitData
  self.bAdd = Content.bAdd
  self.HandleMouseDown = Content.HandleMouseDown
  self.bDisableCommonClick = Content.bDisableCommonClick
  self.AfterInitCallback = Content.AfterInitCallback
  self.OnFocusReceivedEvent = Content.OnFocusReceivedEvent
  self.OnAddedToFocusPathEvent = Content.OnAddedToFocusPathEvent
  self.OnRemovedFromFocusPathEvent = Content.OnRemovedFromFocusPathEvent
  self.OnMouseEnterEvent = Content.OnMouseEnterEvent
  self.OnMouseLeaveEvent = Content.OnMouseLeaveEvent
  self.OnMouseButtonDownEvent = Content.OnMouseButtonDownEvent
  self.JumpReturnCallBack = Content.JumpReturnCallBack
  self.OnMouseButtonUpEvents = Content.OnMouseButtonUpEvents
  self.OnMenuOpenChangedEvents = Content.OnMenuOpenChangedEvents
  if self.OnMenuOpenChangedEvents then
    self:BindEventOnMenuOpenChanged(self.OnMenuOpenChangedEvents.Obj, self.OnMenuOpenChangedEvents.Callback)
  end
  if self.OnMouseButtonUpEvents then
    self:BindEventOnMouseButtonUp(self.OnMouseButtonUpEvents.Obj, self.OnMouseButtonUpEvents.Callback, self.OnMouseButtonUpEvents.Params)
  end
  self.bDontRemoveSubWidget = true
  if Content.bAllUseAsyncLoadWidget ~= nil then
    self.bAllUseAsyncLoadWidget = Content.bAllUseAsyncLoadWidget
  else
    self.bAllUseAsyncLoadWidget = true
  end
end

function M:InitNavigationRule()
  if self.NavigationRule then
    self.NavigationRule.UINavigationRuleFunc(self.Content.SelfWidget, self.NavigationRule.UINavigation, self.NavigationRule.FocusWidget)
  end
end

function M:InitCommonView()
  self:ClearBackGroundHeight()
  if self.Item.ItemDetails_MenuAnchor then
    self.Item.ItemDetails_MenuAnchor:CloseItemDetailsWidget()
  end
  self:SetOutline(false)
  if self.bAdd then
    self:SetAdd(self.bAdd)
    return
  end
  if not self.Id or 0 == self.Id then
    self.Item.WidgetSwitcher_State:SetActiveWidgetIndex(1)
    return
  else
    self.Item.WidgetSwitcher_State:SetActiveWidgetIndex(0)
  end
  self:SetIcon(self.Icon)
  self:SetRarity(self.Rarity)
  self:SetSelected(self.Content.IsSelect)
  self:SetDraftType(self.ItemType == "Draft")
  if self.bPlayInAnim then
    self:PlayInAnimation()
  end
end

function M:SetHeadDynamicPath(WidgetPath)
  self:AsyncLoadWidgetCommon(nil, "SetHeadDynamicPathTask", function(CoroutineObj)
    if not IsValid(self.HeadDynamicWidget) then
      if self.WidgetMap[self.HeadDynamicWidget] then
        self:RemoveWidgetFromNode(self.HeadDynamicWidget)
      end
      self.HeadDynamicWidget = self:CreateWidgetAsync(nil, CoroutineObj, WidgetPath)
    end
    self:AddWidgetToNode(self.HeadDynamicWidget, nil, ComItemLayer.Base, ComItemOrder.HeadDynamic)
  end)
end

function M:SetIcon(IconPath)
  if self.ItemType == "HeadFrame" or self.ItemType == "HeadSculpture" then
    local CheckIconPath = DataMgr[self.ItemType][self.Id].Icon
    if not CheckIconPath then
      local DynamicMaterial = self.Item.Item_BG:GetDynamicMaterial()
      DynamicMaterial:SetScalarParameterValue("IconOpacity", 0)
      self:SetHeadDynamicPath(IconPath)
      return
    end
  end
  if self.ItemType == "Walnut" then
    IconPath = DataMgr.Walnut[self.Id].Icon
    self:SetWalnutNum(self.Id)
  end
  if self.Item.SetBgMaterialByItemType then
    if self.ItemType == "Hair" and 0 == self.Rarity then
      local Material = self.Item.HairMatIns
      if Material then
        self.Item.Item_BG:SetBrushFromMaterial(Material)
      end
    else
      self.Item:SetBgMaterialByItemType(self.ItemType, "HeadSculpture")
    end
  end
  if self.bAsyncLoadIcon then
    self:LoadTextureAsync(IconPath, function(Texture)
      if not Texture then
        Texture = LoadObject("Texture2D'/Game/UI/Texture/Dynamic/Image/Head/Monster/T_Head_Empty.T_Head_Empty'")
        DebugPrint(ErrorTag, string.format("用错图标路径了！！！这里用默认的图标顶一下\n 错误的路径是：%s", IconPath))
      end
      if Texture then
        local __IconDynaMaterial = self.Item.Item_BG:GetDynamicMaterial()
        if __IconDynaMaterial then
          __IconDynaMaterial:SetTextureParameterValue("IconMap", Texture)
          __IconDynaMaterial:SetScalarParameterValue("IconOpacity", 1)
        end
      end
    end, "LoadIcon")
  else
    local Type = self.ItemType and tostring(self.ItemType) or "nil"
    local Id = self.ItemType and tostring(self.Id) or "nil"
    if nil == IconPath then
      IconPath = "Texture2D'/Game/UI/Texture/Dynamic/Image/Head/Monster/T_Head_Empty.T_Head_Empty'"
      ScreenPrint(string.format("ItemType为：%s ，Id为：%s 的通用道具框没配IconPath！！！，辛苦对应策划配一下", Type, Id))
    end
    local Icon = LoadObject(IconPath)
    if not Icon then
      Icon = LoadObject("Texture2D'/Game/UI/Texture/Dynamic/Image/Head/Monster/T_Head_Empty.T_Head_Empty'")
      DebugPrint(ErrorTag, string.format("用错图标路径了！！！这里用默认的图标顶一下\n 错误的路径是：%s", IconPath))
    end
    local DynamicMaterial = self.Item.Item_BG:GetDynamicMaterial()
    if not IsValid(DynamicMaterial) then
      DebugPrint("ZDX_DynamicMaterial不合法")
    end
    DynamicMaterial:SetTextureParameterValue("IconMap", Icon)
    DynamicMaterial:SetScalarParameterValue("IconOpacity", 1)
  end
end

function M:SetDraftType(IsDraftType)
  local function Callback(CoroutineObj)
    if self.DraftItemWidget and not IsValid(self.DraftItemWidget) then
      self.WidgetMap[self.DraftItemWidget] = nil
    end
    if IsDraftType then
      if not self.WidgetMap[self.DraftItemWidget] and not IsValid(self.DraftItemWidget) then
        self.DraftItemWidget = self:CreateWidgetAsync("DraftCompendiumItem", CoroutineObj)
      end
      self:AddWidgetToNode(self.DraftItemWidget, nil, ComItemLayer.Base, ComItemOrder.Draft)
    elseif self.DraftItemWidget and self.WidgetMap[self.DraftItemWidget] then
      self:RemoveWidgetFromNode(self.DraftItemWidget)
    end
  end
  
  self:AsyncLoadWidgetCommon("DraftItemWidget", "SetDraftTypeTask", Callback)
end

function M:LoadTextureAsync(TexturePath, cb, TaskName)
  rawset(self, TaskName, nil)
  local Handle = UE.UResourceLibrary.LoadObjectAsyncWithId(self, TexturePath, {
    self,
    function(self, Texture, ResourceID)
      if not IsValid(self) or nil ~= ResourceID and rawget(self, TaskName) ~= ResourceID then
        return
      end
      cb(Texture)
    end
  })
  if Handle then
    rawset(self, TaskName, Handle.ResourceID)
  end
end

function M:SetRarity(Rarity)
  local Item_BG = self.Item.Item_BGPanel or self.Item.Item_BG
  local DynamicMaterial = Item_BG:GetDynamicMaterial()
  if not IsValid(DynamicMaterial) then
    DebugPrint("ZDX_DynamicMaterial不合法")
  end
  if 10 == Rarity then
    Rarity = 7
  end
  if not Rarity or Rarity < 1 or Rarity > 7 then
    DynamicMaterial:SetScalarParameterValue("Index", 0)
    return
  end
  DynamicMaterial:SetScalarParameterValue("Index", Rarity)
  self:_SetMostRarityFX(Rarity, DynamicMaterial)
end

function M:_SetMostRarityFX(Rarity, DynamicMaterial)
  if not DynamicMaterial then
    local Item_BG = self.Item.Item_BGPanel or self.Item.Item_BG
    DynamicMaterial = Item_BG:GetDynamicMaterial()
  end
  if 6 ~= Rarity then
    if self.WidgetMap[self._MostRarityFX] then
      self:RemoveWidgetFromNode(self._MostRarityFX)
    end
    DynamicMaterial:SetScalarParameterValue("Colorful_Alpha", 0.35)
    DynamicMaterial:SetScalarParameterValue("AddOpacity", 0)
    DynamicMaterial:SetScalarParameterValue("IconAddOpacity", 0)
    return
  end
  if not self._MostRarityFX then
    self:CreateWidgetAsync(nil, function(MostRarityFX)
      if not MostRarityFX then
        return
      end
      self._MostRarityFX = MostRarityFX
      if 6 ~= self.Rarity then
        return
      end
      self:AddWidgetToNode(self._MostRarityFX, nil, ComItemLayer.Top, ComItemOrder.MostRarityFX)
      self:CheckWidgetIsTop(self._MostRarityFX)
    end, "/Game/UI/WBP/Common/Item/Widget/WBP_Com_Item_RedVX.WBP_Com_Item_RedVX")
  else
    self:AddWidgetToNode(self._MostRarityFX, nil, ComItemLayer.Top, ComItemOrder.MostRarityFX)
    self:CheckWidgetIsTop(self._MostRarityFX)
  end
  DynamicMaterial:SetScalarParameterValue("Colorful_Alpha", 0.8)
  DynamicMaterial:SetScalarParameterValue("AddOpacity", 1)
  DynamicMaterial:SetScalarParameterValue("IconAddOpacity", 1)
end

function M:SetWalnutNum(ItemId)
end

function M:BP_OnEntryReleased()
  if self.Content then
    self.Content.SelfWidget = nil
  end
end

function M:OnMouseEnter(MyGeometry, MouseEvent)
  if CommonUtils.GetDeviceTypeByPlatformName(self) == "Mobile" then
    return
  end
  if not self.Content or self.NotInteractive or self.Content.IsSelect or self.Content.IsShowTips or self:IsInAnimationPlaying() then
    return
  end
  if self.OnMouseEnterEvent and self.OnMouseEnterEvent.Callback then
    self.OnMouseEnterEvent.Callback(self.OnMouseEnterEvent.Params)
  end
  self.Item:StopAllAnimations()
  self.Item:PlayAnimation(self.Item.Hover)
end

function M:OnMouseLeave(MyGeometry, MouseEvent)
  if CommonUtils.GetDeviceTypeByPlatformName(self) == "Mobile" then
    return
  end
  if not self.Content or self.NotInteractive or self.Content.IsSelect or self.Content.IsShowTips or self:IsInAnimationPlaying() then
    return
  end
  if self.OnMouseLeaveEvent and self.OnMouseLeaveEvent.Callback then
    self.OnMouseLeaveEvent.Callback(self.OnMouseLeaveEvent.Obj, self.OnMouseLeaveEvent.Params)
  end
  self.bMouseButtonDown = false
  self.Item:StopAllAnimations()
  self.Item:PlayAnimation(self.Item.UnHover)
end

function M:OnPreviewMouseButtonDown(MyGeometry, MouseEvent)
  local Event = self.Content and self.Content.OnRightMouseButtonDownEvent
  local Button = UE4.UKismetInputLibrary.PointerEvent_GetEffectingButton(MouseEvent)
  if Event and Event.Callback and not self.NotInteractive and Button.KeyName == "RightMouseButton" then
    Event.Callback(Event.Obj, table.unpack(Event.Params or {}))
    return UWidgetBlueprintLibrary.Handled()
  end
  return UWidgetBlueprintLibrary.Unhandled()
end

function M:OnMouseButtonDown(MyGeometry, MouseEvent)
  local HandleResult = UWidgetBlueprintLibrary.Unhandled()
  if self.HandleMouseDown then
    HandleResult = UWidgetBlueprintLibrary.Handled()
  end
  local bTipsOpened = self.IsShowDetails and self.Item.ItemDetails_MenuAnchor.ItemDetailsMenuAnchor:IsOpen()
  if self.ItemType == CommonConst.ArmoryType.Mod then
    bTipsOpened = false
  end
  if self.NotInteractive or bTipsOpened or self:IsInAnimationPlaying() then
    return HandleResult
  end
  self:StopAllAnimations()
  if CommonUtils.GetDeviceTypeByPlatformName(self) == "PC" then
    self.Item:PlayAnimation(self.Item.Press)
  end
  local CanCallBack = true
  if self.OnMouseButtonDownEvent and self.OnMouseButtonDownEvent.Params and self.OnMouseButtonDownEvent.Params.bIgnoreRightMouseDown and UE4.UKismetInputLibrary.PointerEvent_GetEffectingButton(MouseEvent) == UE4.EKeys.RightMouseButton then
    CanCallBack = false
  end
  if self.OnMouseButtonDownEvent and self.OnMouseButtonDownEvent.Callback and CanCallBack then
    self.OnMouseButtonDownEvent.Callback(self.OnMouseButtonDownEvent.Obj, self.OnMouseButtonDownEvent.Params)
  end
  self.bMouseButtonDown = true
  return HandleResult
end

function M:OnMouseButtonUp(MyGeometry, MouseEvent)
  if self.NotInteractive or self:IsInAnimationPlaying() or not self.bMouseButtonDown then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  self.bMouseButtonDown = false
  if self.ItemType ~= "DNASeasonEquip" then
    if self.ItemType == CommonConst.ArmoryType.Mod then
      AudioManager(self):PlayItemSound(self, self.Content.UnitId or self.Id, "Click", self.ItemType)
    else
      AudioManager(self):PlayItemSound(self, self.Id, "Click", self.ItemType)
    end
  end
  if not self.bDisableCommonClick and not self.OwningList then
    if self.ItemType == "Walnut" then
      self:OpenWalnutRewardDialog()
      return UWidgetBlueprintLibrary.Handled()
    end
    if (self.ItemType == "Skin" or self.ItemType == "WeaponSkin" or self.ItemType == "Mount") and not self.bNoJumpPreview then
      if DataMgr.SystemUI[self.UIName] and DataMgr.SystemUI[self.UIName].IsBanAccess then
        UIManager(self):ShowUITip("CommonToastMain", GText("UI_COMMONPOP_TITLE_100059"))
        return UWidgetBlueprintLibrary.Handled()
      end
      if not self.Id or not self.ItemType then
        return UWidgetBlueprintLibrary.Handled()
      end
      PageJumpUtils:CloseFrontDialog()
      local Content = {}
      Content.TypeId = self.Id
      Content.ItemType = self.ItemType
      Content.SinglePreview = true
      Content.HidePurchase = true
      PageJumpUtils:JumpToSkinPreview(Content, self.ParentWidget)
      return UWidgetBlueprintLibrary.Handled()
    end
  end
  if self.IsShowDetails and not self.OwningList then
    if self.Item.ItemDetails_MenuAnchor.ItemDetailsMenuAnchor:IsOpen() then
      return UWidgetBlueprintLibrary.Unhandled()
    end
    self:OpenItemMenu()
  end
  if not self.IsShowDetails then
    self.Item:PlayAnimation(self.Item.Click)
  end
  self.Item:PlayAnimation(self.Item.Click)
  if self.OnMouseButtonUpEvent then
    for Obj, Callback in pairs(self.OnMouseButtonUpEvent) do
      if self.OnMouseButtonUpEventParam[Obj] then
        Callback(Obj, table.unpack(self.OnMouseButtonUpEventParam[Obj]))
      else
        Callback(Obj)
      end
    end
  end
  if UIUtils:IsMobileInput() and not self.Content.IsSelect then
    local Delegate = {
      self,
      function()
        self.Item:UnbindAllFromAnimationFinished(self.Item.Click)
        self.Item:PlayAnimation(self.Item.Normal)
      end
    }
    self.Item:UnbindAllFromAnimationFinished(self.Item.Click)
    self.Item:BindToAnimationFinished(self.Item.Click, Delegate)
  end
  return UWidgetBlueprintLibrary.Unhandled()
end

function M:OnTouchEnded(MyGeometry, TouchEvent)
  return self:OnMouseButtonUp(MyGeometry, TouchEvent)
end

function M:OnTouchStarted(MyGeometry, TouchEvent)
  return self:OnMouseButtonDown(MyGeometry, TouchEvent)
end

function M:BindEventOnMouseButtonUp(Obj, Callback, Params)
  if not self.OnMouseButtonUpEvent then
    self.OnMouseButtonUpEvent = {}
    self.OnMouseButtonUpEventParam = {}
  end
  self.OnMouseButtonUpEvent[Obj] = Callback
  self.OnMouseButtonUpEventParam[Obj] = Params
end

function M:ClearEventOnMouseButtonUp(Obj)
  if not self.OnMouseButtonUpEvent then
    return
  end
  self.OnMouseButtonUpEvent[Obj] = nil
  self.OnMouseButtonUpEventParam[Obj] = nil
end

function M:RemoveAllEvent()
  self.OnMouseButtonUpEvent = {}
  self.OnMouseButtonUpEventParam = {}
end

function M:OnFocusReceived(MyGeometry, InFocusEvent)
  if self.OnFocusReceivedEvent then
    local Obj = self.OnFocusReceivedEvent.Obj
    local Callback = self.OnFocusReceivedEvent.Callback
    if Callback then
      Callback(Obj)
    end
  end
  return UIUtils.Handled
end

function M:OnAddedToFocusPath(InFocusEvent)
  if self.OnAddedToFocusPathEvent then
    local Obj = self.OnAddedToFocusPathEvent.Obj
    local Callback = self.OnAddedToFocusPathEvent.Callback
    local Params = self.OnAddedToFocusPathEvent.Params
    if Callback then
      Callback(Obj, Params)
    end
  end
end

function M:OnRemovedFromFocusPath(InFocusEvent)
  if self.OnRemovedFromFocusPathEvent then
    local Obj = self.OnRemovedFromFocusPathEvent.Obj
    local Callback = self.OnRemovedFromFocusPathEvent.Callback
    local Params = self.OnRemovedFromFocusPathEvent.Params
    if Callback then
      Callback(Obj, Params)
    end
  end
end

function M:Construct()
  if self.Node_Widget then
    self.Node_Widget:ClearChildren()
  end
  self.WidgetMap = {}
  self.WidgetLayerMap = {}
  self.ItemLayerMissingWarningMap = {}
  self.bItemLayerManagementFailed = false
  self.bItemLayerManagementEnabled = self:IsItemLayerManagementEnabled()
  self.Item.ItemDetails_MenuAnchor.ItemDetailsMenuAnchor.OnMenuOpenChanged:Add(self, self.OnMenuOpenChanged)
end

function M:Destruct()
  self.Item.ItemDetails_MenuAnchor.ItemDetailsMenuAnchor.OnMenuOpenChanged:Remove(self, self.OnMenuOpenChanged)
  for TaskName, _ in pairs(self.ComItemAsyncTasks or {}) do
    CoroutineUtils.ForceStopAsyncTask(self, TaskName)
  end
  self.ComItemAsyncTasks = nil
  self.bMaxHeight = nil
  self.WidgetLayerMap = nil
  self.ItemLayerMissingWarningMap = nil
  self.bItemLayerManagementFailed = nil
  self.bItemLayerManagementEnabled = nil
end

function M:OnMenuOpenChanged(bIsOpen)
  self.Content.IsShowTips = bIsOpen
  self.Content.IsSelect = bIsOpen
  if self.Event_OnMenuOpenChanged then
    self.Event_OnMenuOpenChanged(self.Obj, bIsOpen, self.Content)
  end
end

function M:BindEventOnMenuOpenChanged(Obj, Callback)
  if not Obj or not Callback then
    return
  end
  local Event = {}
  Event.OnMenuOpenChanged = Callback
  self:BindEvents(Obj, Event)
end

function M:BindEvents(Obj, Events)
  Events = Events or {}
  self.Obj = Obj
  self.Event_OnMenuOpenChanged = Events.OnMenuOpenChanged
end

function M:IsItemLayerManagementEnabled()
  local Config = UIConst.ComItemLayerManagement
  return Config and Config.Enable == true
end

function M:IsItemLayerManagementActive()
  return self.bItemLayerManagementEnabled == true
end

function M:SyncItemLayerManagementMode()
  local bConfiguredEnabled = self:IsItemLayerManagementEnabled()
  if not bConfiguredEnabled then
    self.bItemLayerManagementFailed = false
  end
  local bEnabled = bConfiguredEnabled and not self.bItemLayerManagementFailed
  if self.bItemLayerManagementEnabled ~= nil and self.bItemLayerManagementEnabled ~= bEnabled then
    self.WidgetLayerMap = {}
    self.ItemLayerMissingWarningMap = {}
  end
  self.bItemLayerManagementEnabled = bEnabled
end

function M:_SetItemOverlaySlotAlignment(Slot)
  if not Slot then
    return
  end
  Slot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
  Slot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
end

function M:_AddWidgetToNodeLegacy(Widget, WidgetPtr)
  if not self.Node_Widget or not Widget and not WidgetPtr then
    return
  end
  if not self.WidgetMap then
    self.WidgetMap = {}
  end
  if Widget then
    local bAdded = false
    if self.WidgetMap[Widget] == nil then
      local Slot = self.Node_Widget:AddChild(Widget)
      if nil ~= Slot then
        Slot:SetVerticalAlignment(EVerticalAlignment.HAlign_Fill)
        Slot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
      end
      bAdded = true
    end
    Widget:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    self.WidgetMap[Widget] = true
    return Widget, bAdded
  end
  if WidgetPtr then
    local ChildWidget
    local bAdded = false
    if WidgetPtr:IsValid() then
      ChildWidget = WidgetPtr:Get()
      if self.WidgetMap[WidgetPtr] == nil then
        local Slot = self.Node_Widget:AddChild(ChildWidget)
        Slot:SetVerticalAlignment(EVerticalAlignment.HAlign_Fill)
        Slot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
        bAdded = true
      end
      ChildWidget:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    end
    self.WidgetMap[WidgetPtr] = true
    return ChildWidget, bAdded
  end
end

function M:_RefreshItemWidgetLayer()
  if not self.Node_Widget then
    return true
  end
  local OriginalWidgets = {}
  local SortedWidgets = {}
  local WidgetIndex = {}
  for _, ChildWidget in pairs(self.Node_Widget:GetAllChildren()) do
    OriginalWidgets[#OriginalWidgets + 1] = ChildWidget
    SortedWidgets[#SortedWidgets + 1] = ChildWidget
    WidgetIndex[ChildWidget] = #OriginalWidgets
  end
  if #SortedWidgets <= 1 then
    return true
  end
  local bNodeOrderChanged = false
  local bSuccess, ErrorMessage = xpcall(function()
    table_sort(SortedWidgets, function(WidgetA, WidgetB)
      local InfoA = self.WidgetLayerMap[WidgetA]
      local InfoB = self.WidgetLayerMap[WidgetB]
      local LayerA = InfoA and InfoA.Layer or 0
      local LayerB = InfoB and InfoB.Layer or 0
      if LayerA ~= LayerB then
        return LayerA < LayerB
      end
      local OrderA = InfoA and InfoA.StableOrder or 0
      local OrderB = InfoB and InfoB.StableOrder or 0
      if OrderA ~= OrderB then
        return OrderA < OrderB
      end
      return WidgetIndex[WidgetA] < WidgetIndex[WidgetB]
    end)
    bNodeOrderChanged = true
    self.Node_Widget:ClearChildren()
    for _, ChildWidget in ipairs(SortedWidgets) do
      local Slot = self.Node_Widget:AddChild(ChildWidget)
      self:_SetItemOverlaySlotAlignment(Slot)
    end
  end, debug_traceback)
  if bSuccess then
    return true
  end
  self.bItemLayerManagementEnabled = false
  self.bItemLayerManagementFailed = true
  self.WidgetLayerMap = {}
  if bNodeOrderChanged then
    local bRestoreSuccess, RestoreErrorMessage = xpcall(function()
      self.Node_Widget:ClearChildren()
      for _, ChildWidget in ipairs(OriginalWidgets) do
        local Slot = self.Node_Widget:AddChild(ChildWidget)
        self:_SetItemOverlaySlotAlignment(Slot)
      end
    end, debug_traceback)
    if not bRestoreSuccess then
      DebugPrint(ErrorTag, "ComItem层级排序异常，恢复原顺序失败", RestoreErrorMessage)
    end
  end
  DebugPrint(ErrorTag, "ComItem层级排序异常，当前道具框已回退旧逻辑", ErrorMessage)
  return false
end

function M:AddWidgetToNode(Widget, WidgetPtr, Layer, StableOrder)
  local ChildWidget, bAdded = self:_AddWidgetToNodeLegacy(Widget, WidgetPtr)
  if not ChildWidget or not self:IsItemLayerManagementActive() then
    return
  end
  if nil == Layer then
    self.ItemLayerMissingWarningMap = self.ItemLayerMissingWarningMap or {}
    if not self.ItemLayerMissingWarningMap[ChildWidget] then
      self.ItemLayerMissingWarningMap[ChildWidget] = true
      DebugPrint(WarningTag, "ComItem新层级模式下存在未配置层级的子控件", tostring(ChildWidget))
    end
  end
  Layer = Layer or ComItemLayer.Base
  StableOrder = StableOrder or 0
  self.WidgetLayerMap = self.WidgetLayerMap or {}
  local OldInfo = self.WidgetLayerMap[ChildWidget]
  if not bAdded and OldInfo and OldInfo.Layer == Layer and OldInfo.StableOrder == StableOrder then
    return
  end
  self.WidgetLayerMap[ChildWidget] = {Layer = Layer, StableOrder = StableOrder}
  self:_RefreshItemWidgetLayer()
end

function M:RemoveWidgetFromNode(Widget, bForce, WidgetPtr)
  if not self.Node_Widget or not Widget and not WidgetPtr then
    return
  end
  if self.bDontRemoveSubWidget and not bForce then
    if Widget then
      if IsValid(Widget) then
        Widget:SetVisibility(UIConst.VisibilityOp.Collapsed)
      end
      self.WidgetMap[Widget] = true
    end
    if WidgetPtr then
      if WidgetPtr:IsValid() then
        WidgetPtr:Get():SetVisibility(UIConst.VisibilityOp.Collapsed)
      end
      self.WidgetMap[WidgetPtr] = true
    end
  else
    if Widget then
      if self.WidgetMap[Widget] then
        Widget:RemoveFromParent()
      end
      self.WidgetMap[Widget] = nil
      if self.WidgetLayerMap then
        self.WidgetLayerMap[Widget] = nil
      end
    end
    if WidgetPtr then
      local ChildWidget = WidgetPtr:IsValid() and WidgetPtr:Get() or nil
      if self.WidgetMap[WidgetPtr] and WidgetPtr:IsValid() then
        WidgetPtr:Get():RemoveFromParent()
      end
      self.WidgetMap[WidgetPtr] = nil
      if ChildWidget and self.WidgetLayerMap then
        self.WidgetLayerMap[ChildWidget] = nil
      end
    end
  end
end

function M:InitCompView()
  self:InitCommonView()
  self.OwningList = UE4.UUserListEntryLibrary.GetOwningListView(self)
  if self.OwningList then
    self.OwningList.BP_OnItemClicked:Remove(self, self.OnOwningListItemClicked)
    self.OwningList.BP_OnItemClicked:Add(self, self.OnOwningListItemClicked)
  end
end

function M:OnOwningListItemClicked(Content)
  if Content ~= self.Content or self.NotInteractive then
    return
  end
  if not self.bDisableCommonClick then
    if self.ItemType == "Walnut" then
      self:OpenWalnutRewardDialog()
      return
    end
    if (self.ItemType == "Skin" or self.ItemType == "WeaponSkin" or self.ItemType == "Mount") and not self.bNoJumpPreview then
      if DataMgr.SystemUI[self.UIName] and DataMgr.SystemUI[self.UIName].IsBanAccess then
        UIManager(self):ShowUITip("CommonToastMain", GText("UI_COMMONPOP_TITLE_100059"))
        return UWidgetBlueprintLibrary.Handled()
      end
      if not self.Id or not self.ItemType then
        return
      end
      PageJumpUtils:CloseFrontDialog()
      local Content = {}
      Content.TypeId = self.Id
      Content.ItemType = self.ItemType
      Content.SinglePreview = true
      Content.HidePurchase = true
      PageJumpUtils:JumpToSkinPreview(Content, self.ParentWidget)
      return
    end
  end
  if self.IsShowDetails then
    self:OpenItemMenu()
  end
end

function M:OpenItemMenu()
  if self.Item.ItemDetails_MenuAnchor.ItemDetailsMenuAnchor:IsOpen() then
    return
  end
  local Content = {
    Type = self.Content.Type,
    ItemType = self.ItemType,
    ItemId = self.Id,
    Uuid = self.Uuid,
    MenuPlacement = self.MenuPlacement,
    UIName = self.UIName,
    bNotShowAccess = self.bNotShowAccess,
    bCustomStype = self.bCustomStype,
    KeyDownEvent = self.ItemDetailKeyDownEvent,
    HandleKeyDown = self.ItemDetailHandleKeyDown,
    bHideGamePad = self.bHideGamePad,
    JumpReturnCallBack = self.JumpReturnCallBack
  }
  self.Item.ItemDetails_MenuAnchor:OpenItemDetailsWidget(false, Content)
  if self.Item.ItemDetails_MenuAnchor.CommonItemDetails then
    self.Item.ItemDetails_MenuAnchor.CommonItemDetails:InitButtonEvent(self.ItemDetailsButton02EventInfo)
    self.Item.ItemDetails_MenuAnchor.CommonItemDetails:InitButton01Event(self.ItemDetailsButton01EventInfo)
    self.Item.ItemDetails_MenuAnchor.CommonItemDetails:InitLockedEvent(self.ItemDetailsLockEventInfo)
  end
end

function M:OpenWalnutRewardDialog()
  UIManager(self):LoadUINew("WalnutRewardDialog", self.Id, self.UIName)
end

function M:PlayInAnimation()
end

function M:IsInAnimationPlaying()
end

function M:OnAnimationFinished(InAnimation)
  if InAnimation ~= self.Click or not self.NotInteractive then
  end
end

function M:SetSelected(IsSelected, bAnim)
  if nil == bAnim then
    bAnim = true
  end
  if self.NotInteractive then
    return
  end
  if self.Content then
    self.Content.IsSelect = IsSelected
  end
  if bAnim then
    self.Item:StopAllAnimations()
    if IsSelected then
      self.Item:PlayAnimation(self.Item.Click)
    else
      self.Item:PlayAnimation(self.Item.Normal)
    end
  end
end

function M:SetIsGot(IsGot)
  local function Callback(CoroutineObj)
    self.Content.bHasGot = IsGot
    
    if IsGot then
      if not self.WidgetMap[self.IsGotWidget] and not IsValid(self.IsGotWidget) then
        self.IsGotWidget = self:CreateWidgetAsync("ComItemHasGot", CoroutineObj)
      end
      self.IsGotWidget:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
      self:AddWidgetToNode(self.IsGotWidget, nil, ComItemLayer.State, ComItemOrder.IsGot)
      self:CheckWidgetIsTop(self.IsGotWidget)
    elseif self.WidgetMap[self.IsGotWidget] then
      self:RemoveWidgetFromNode(self.IsGotWidget)
    end
  end
  
  if IsGot then
    self:AsyncLoadWidgetCommon("IsGotWidget", "SetIsGotTask", Callback)
  else
    Callback()
  end
end

function M:SetIsCanGet(IsCanGet, StyleStr)
  local function Callback(CoroutineObj)
    self.Content.bCanGet = IsCanGet
    
    self.Content.CanGetStyle = StyleStr
    if IsCanGet then
      if not self.WidgetMap[self.CanGetWidget] and not IsValid(self.CanGetWidget) then
        self.CanGetWidget = self:CreateWidgetAsync("ComItemCanGet", CoroutineObj)
      end
      self:AddWidgetToNode(self.CanGetWidget, nil, ComItemLayer.Base, ComItemOrder.CanGet)
      self.CanGetWidget:SetStyle(StyleStr)
    elseif self.WidgetMap[self.CanGetWidget] then
      self:RemoveWidgetFromNode(self.CanGetWidget)
    end
  end
  
  if IsCanGet then
    self:AsyncLoadWidgetCommon("CanGetWidget", "SetIsCanGetTack", Callback)
  else
    Callback()
  end
end

function M:SetLock(LockType)
  self:AsyncLoadWidgetCommon(nil, "SetLockTack", function(CoroutineObj)
    if 1 ~= LockType then
      self:RemoveGroupWidget("ComItemLock")
    end
    if self.WidgetMap[self.LockedCenterWidget] and 2 ~= LockType then
      self:RemoveWidgetFromNode(self.LockedCenterWidget)
    end
    if 1 == LockType then
      self.LockedRightWidget = self:GetOrCreateGroupWidget("ComItemLock", CoroutineObj)
    elseif 2 == LockType then
      if not self.LockedCenterWidget or not IsValid(self.LockedCenterWidget) then
        self.LockedCenterWidget = self:CreateWidgetAsync("ComItemLockCenter", CoroutineObj)
      end
      self:AddWidgetToNode(self.LockedCenterWidget, nil, ComItemLayer.State, ComItemOrder.Lock)
    end
  end)
end

function M:SetCount(Count, NeedCount, MaxCount, bNotCountFormat, bShowNotHaveStyle)
  local function Callback(CoroutineObj)
    if self.WidgetMap[self.CountWidget] then
      self:RemoveWidgetFromNode(self.CountWidget, true)
      
      self:ClearBackGroundHeight(true)
    end
    if DataMgr.RewardType[self.ItemType] and DataMgr.RewardType[self.ItemType].UniqueType then
      return
    end
    if not Count then
      self:ClearBackGroundHeight(true)
      return
    end
    local bCountFormat = not bNotCountFormat
    if NeedCount then
      self.CountWidget = self:CreateWidgetAsync("ComItemNeedCount", CoroutineObj)
      self.CountWidget.Text_Hold:SetText(MiscUtils.FormatNumber(Count, bCountFormat))
      self.CountWidget.Text_Total:SetText("/" .. tostring(MiscUtils.FormatNumber(NeedCount, bCountFormat)))
      if Count >= NeedCount or self.CountTextWhite then
        self.CountWidget.Text_Hold:SetColorAndOpacity(UE4.UUIFunctionLibrary.StringToSlateColor("FFFFFFFF"))
      else
        self.CountWidget.Text_Hold:SetColorAndOpacity(UE4.UUIFunctionLibrary.StringToSlateColor("D82E30FF"))
      end
    elseif MaxCount then
      self.CountWidget = self:CreateWidgetAsync("ComItemNumber", CoroutineObj)
      local NumStr = MiscUtils.FormatNumber(Count, bCountFormat)
      NumStr = NumStr .. "~" .. MiscUtils.FormatNumber(MaxCount, bCountFormat)
      self.CountWidget.Text_Num:SetText(NumStr)
    elseif Count then
      self.CountWidget = self:CreateWidgetAsync("ComItemNumber", CoroutineObj)
      local NumStr = MiscUtils.FormatNumber(Count, bCountFormat)
      self.CountWidget.Text_Num:SetText(NumStr)
      if self.CountTextRed then
        self.CountWidget.Text_Num:SetColorAndOpacity(UE4.UUIFunctionLibrary.StringToSlateColor("D82E30FF"))
      end
    end
    if bShowNotHaveStyle and Count <= 0 then
      self:SetItemGreyStyle(self.CountWidget, true)
    else
      self:SetItemGreyStyle(self.CountWidget, false)
    end
    if not (self.ItemType == "Walnut" and self.Count) or self.Count > 0 then
      self:AddWidgetToNode(self.CountWidget, nil, ComItemLayer.Base, ComItemOrder.Count)
    else
      self:SetItemGreyStyle(self.CountWidget, true)
    end
    self:AdjustBackGroundHeight(self.CountWidget, "SetCount  " .. Count)
  end
  
  if self.bAllUseAsyncLoadWidget then
    self:AsyncLoadWidgetCommon(nil, "SetCountTask", Callback)
  else
    Callback()
  end
end

function M:SetBonus(BonusType, ExtraText)
  self:AsyncLoadWidgetCommon(nil, "SetBonusTask", function(CoroutineObj)
    if self.WidgetMap[self.BonusWidget] then
      self:RemoveWidgetFromNode(self.BonusWidget)
    end
    if not BonusType or 0 == BonusType then
      return
    end
    if 1 == BonusType then
      self.BonusWidget = self:CreateWidgetAsync("ComItemBonus", CoroutineObj)
      if not ExtraText then
        ExtraText = GText("UI_Reward_Bonus")
      end
      self.BonusWidget.Text_Bonus:SetText(ExtraText)
    elseif 2 == BonusType then
      self.BonusWidget = self:CreateWidgetAsync("ComItemBonus", CoroutineObj)
      if not ExtraText then
        ExtraText = GText("UI_Dungeon_First_Reward_Tag")
      end
      self.BonusWidget.Text_Bonus:SetText(ExtraText)
    elseif 3 == BonusType then
      self.BonusWidget = self:CreateWidgetAsync("ComItemWalnutTag", CoroutineObj)
    end
    self:AddWidgetToNode(self.BonusWidget, nil, ComItemLayer.Base, ComItemOrder.Bonus)
  end)
end

function M:SetName(Name)
  self:AsyncLoadWidgetCommon("NameWidget", "SetNameTask", function(CoroutineObj)
    if Name then
      if not self.WidgetMap[self.NameWidget] and not IsValid(self.NameWidget) then
        self.NameWidget = self:CreateWidgetAsync("ComItemName", CoroutineObj)
      end
      if type(Name) == "number" then
        self.NameWidget.Text_Name:SetText(Name)
      else
        self.NameWidget.Text_Name:SetText(GText(Name))
      end
      self:AddWidgetToNode(self.NameWidget, nil, ComItemLayer.Base, ComItemOrder.Name)
      self:AdjustBackGroundHeight(self.NameWidget, "SetName   " .. Name)
    elseif self.WidgetMap[self.NameWidget] then
      self:RemoveWidgetFromNode(self.NameWidget)
      self:ClearBackGroundHeight(true)
    end
  end)
end

function M:SetLevel(Level)
  local function Callback(CoroutineObj)
    if not self.WidgetMap[self.LevelWidget] and not IsValid(self.LevelWidget) then
      self.LevelWidget = self:CreateWidgetAsync("ComItemLevel", CoroutineObj)
    end
    if Level then
      self.LevelWidget.Text_Lv_1:SetText(GText("UI_LEVEL_NAME"))
      self.LevelWidget.Text_Lv:SetText(Level)
      self.LevelWidget:SetVisibility(UIConst.VisibilityOp.Visible)
      self:AdjustBackGroundHeight(self.LevelWidget, "SetLevel  " .. Level)
      self:AddWidgetToNode(self.LevelWidget, nil, ComItemLayer.Base, ComItemOrder.Level)
    elseif self.WidgetMap[self.LevelWidget] then
      self:RemoveWidgetFromNode(self.LevelWidget)
      self:ClearBackGroundHeight(true)
    end
  end
  
  if self.bAllUseAsyncLoadWidget then
    self:AsyncLoadWidgetCommon("LevelWidget", "SetLevelTask", Callback)
  else
    Callback()
  end
end

function M:SetRedDot(RedDotType)
  self:AsyncLoadWidgetCommon(nil, "SetRedDotTask", function(CoroutineObj)
    if self.WidgetMap[self.ComItemReddot] then
      self:RemoveWidgetFromNode(self.ComItemReddot)
    end
    if self.WidgetMap[self.ComItemNewReddot] then
      self:RemoveWidgetFromNode(self.ComItemNewReddot)
    end
    if RedDotType == UIConst.RedDotType.CommonRedDot then
      if not self.ComItemReddot then
        self.ComItemReddot = self:CreateWidgetAsync("ComItemReddot", CoroutineObj)
      end
      self:AddWidgetToNode(self.ComItemReddot, nil, ComItemLayer.Top, ComItemOrder.RedDot)
      self:CheckWidgetIsTop(self.ComItemReddot)
    elseif RedDotType == UIConst.RedDotType.NewRedDot then
      if not self.ComItemNewReddot then
        self.ComItemNewReddot = self:CreateWidgetAsync("ComItemNewReddot", CoroutineObj)
      end
      self:AddWidgetToNode(self.ComItemNewReddot, nil, ComItemLayer.Top, ComItemOrder.NewRedDot)
      self:CheckWidgetIsTop(self.ComItemNewReddot)
    elseif RedDotType == UIConst.RedDotType.GreyRedDot then
      if not self.ComItemReddot then
        self.ComItemReddot = self:CreateWidgetAsync("ComItemReddot", CoroutineObj)
      end
      self.ComItemReddot:EMShowReddot(true, EReddotType.Gray)
      self:AddWidgetToNode(self.ComItemReddot, nil, ComItemLayer.Top, ComItemOrder.RedDot)
      self:CheckWidgetIsTop(self.ComItemReddot)
    end
  end)
end

function M:SetShadow(bShadow)
  self:AsyncLoadWidgetCommon(nil, "SetShadowTask", function(CoroutineObj)
    if self.WidgetMap[self.ShadowWidget] then
      self:RemoveWidgetFromNode(self.ShadowWidget, true)
    end
    if bShadow then
      if not self.WidgetMap[self.ShadowWidget] and not IsValid(self.ShadowWidget) then
        self.ShadowWidget = self:CreateWidgetAsync("ComItemShadow", CoroutineObj)
      end
      self:AddWidgetToNode(self.ShadowWidget, nil, ComItemLayer.State, ComItemOrder.Shadow)
    end
  end)
end

function M:SetOutline(bOutline)
  self.Item:SetIconShadow(bOutline)
end

function M:SetAdd(bAdd)
  if bAdd then
    local function Callback(CoroutineObj)
      local DynamicMaterial = self.Item.Item_BG:GetDynamicMaterial()
      
      self:SetRarity(0)
      DynamicMaterial:SetScalarParameterValue("IconOpacity", 0)
      self.Item.WidgetSwitcher_State:SetActiveWidgetIndex(0)
      if not self.AddWidget or not IsValid(self.AddWidget) then
        self.AddWidget = self:CreateWidgetAsync("ComItemAdd", CoroutineObj)
      end
      self:AddWidgetToNode(self.AddWidget, nil, ComItemLayer.Base, ComItemOrder.Add)
      self:ClearBackGroundHeight(true)
    end
    
    if self.bAllUseAsyncLoadWidget then
      self:AsyncLoadWidgetCommon(nil, "SetAddTask", Callback)
    else
      Callback()
    end
  end
end

function M:SetSelectNum(SelectNeedCount, SelectTotalCount)
  local function Callback(CoroutineObj)
    if SelectNeedCount or SelectTotalCount then
      if not self.WidgetMap[self.SelectCountWidget] and not IsValid(self.SelectCountWidget) then
        self.SelectCountWidget = self:CreateWidgetAsync("ComItemSelectCount", CoroutineObj)
      end
      self.SelectCountWidget.Text_Hold:SetText(SelectNeedCount)
      self.SelectCountWidget.Text_Total:SetText(SelectTotalCount)
      self:AddWidgetToNode(self.SelectCountWidget, nil, ComItemLayer.State, ComItemOrder.SelectCount)
      if not SelectNeedCount or not SelectTotalCount then
        self.SelectCountWidget.Split_1:SetVisibility(ESlateVisibility.Collapsed)
      else
        self.SelectCountWidget.Split_1:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      end
    elseif self.WidgetMap[self.SelectCountWidget] then
      self:RemoveWidgetFromNode(self.SelectCountWidget)
    end
  end
  
  if self.bAllUseAsyncLoadWidget then
    self:AsyncLoadWidgetCommon("SelectCountWidget", "SetSelectNumTask", Callback)
  else
    Callback()
  end
end

function M:SetWeaponPhantomIcon(Uuid)
  self:AsyncLoadWidgetCommon(nil, "SetWeaponPhantomIconTask", function(CoroutineObj)
    if self.WidgetMap[self.PhantomTagWidget] then
      self:RemoveWidgetFromNode(self.PhantomTagWidget)
    end
    if not Uuid then
      return
    end
    local Avatar = GWorld:GetAvatar()
    if Uuid and type(Uuid) == "string" and not CommonUtils.IsObjId(Uuid) then
      Uuid = CommonUtils.Str2ObjId(Uuid)
    end
    local Weapon = Uuid and Avatar.Weapons[Uuid]
    local AssisterId = Weapon and Weapon.AssisterId
    if AssisterId and DataMgr.Resource[AssisterId] then
      self.PhantomTagWidget = self:CreateWidgetAsync("ComItemPhantomTag", CoroutineObj)
      self.PhantomTagWidget.Switch_Type:SetActiveWidgetIndex(1)
      local CharId = DataMgr.Resource[AssisterId].UseParam
      self:LoadTextureAsync(UIUtils.GetCharMiniIconPath(CharId), function(Texture)
        self.PhantomTagWidget.Img_Role:SetBrushFromTexture(Texture)
      end, "SetWeaponPhantomIcon_LoadIcon")
      self:AddWidgetToNode(self.PhantomTagWidget, nil, ComItemLayer.Top, ComItemOrder.PhantomTag)
    end
  end)
end

function M:SetWeaponMiniPhantomIcon(CharId)
  self:AsyncLoadWidgetCommon(nil, "SetWeaponMiniPhantomIconTask", function(CoroutineObj)
    if self.WidgetMap[self.PhantomTagWidget] then
      self:RemoveWidgetFromNode(self.PhantomTagWidget)
    end
    if CharId then
      self.PhantomTagWidget = self:CreateWidgetAsync("ComItemPhantomTag", CoroutineObj)
      self.PhantomTagWidget.Switch_Type:SetActiveWidgetIndex(1)
      self:LoadTextureAsync(UIUtils.GetCharMiniIconPath(CharId), function(Texture)
        self.PhantomTagWidget.Img_Role:SetBrushFromTexture(Texture)
      end, "SetWeaponMiniPhantomIcon_LoadIcon")
      self:AddWidgetToNode(self.PhantomTagWidget, nil, ComItemLayer.Top, ComItemOrder.PhantomTag)
    end
  end)
end

function M:SetItemGreyStyle(NumWidget, bShowGrey)
  if bShowGrey then
    NumWidget:SetVisibility(UE4.ESlateVisibility.Collapsed)
    self:SetRenderOpacity(0.6)
  else
    NumWidget:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    self:SetRenderOpacity(1.0)
  end
end

function M:SetItemConflict(bConflict)
  self:_SetItemConflictImpl(bConflict, GText("UI_Armory_Conflict"))
end

function M:_SetItemConflictImpl(bConflict, Text)
  local function Callback(CoroutineObj)
    if bConflict then
      if not self.WidgetMap[self.ConflictWidget] and not IsValid(self.ConflictWidget) then
        self.ConflictWidget = self:CreateWidgetAsync("ComItemConflict", CoroutineObj)
      end
      self.ConflictWidget.Text_SoldOut:SetText(Text)
      self:AddWidgetToNode(self.ConflictWidget, nil, ComItemLayer.State, ComItemOrder.Conflict)
    elseif self.WidgetMap[self.ConflictWidget] then
      self:RemoveWidgetFromNode(self.ConflictWidget)
    end
    self:CheckWidgetIsTop(self.ComItemReddot)
  end
  
  if self.bAllUseAsyncLoadWidget then
    self:AsyncLoadWidgetCommon("ConflictWidget", "SetItemConflictTask", Callback)
  else
    Callback()
  end
end

function M:SetItemSold(bSold)
  self:AsyncLoadWidgetCommon("SoldWidget", "SetItemSoldTask", function(CoroutineObj)
    if bSold then
      if not self.WidgetMap[self.SoldWidget] and not IsValid(self.SoldWidget) then
        self.SoldWidget = self:CreateWidgetAsync("ComItemConflict", CoroutineObj)
      end
      self.SoldWidget.Text_SoldOut:SetText(GText("UI_Fishing_BuyFishingLure"))
      self:AddWidgetToNode(self.SoldWidget, nil, ComItemLayer.State, ComItemOrder.Sold)
    elseif self.WidgetMap[self.SoldWidget] then
      self:RemoveWidgetFromNode(self.SoldWidget)
    end
  end)
end

function M:SetItemMinus(bMinus)
  local function Callback(CoroutineObj)
    if bMinus then
      if not self.WidgetMap[self.MinusWidget] and not IsValid(self.MinusWidget) then
        self.MinusWidget = self:CreateWidgetAsync("ComItemMinus", CoroutineObj)
      end
      self:AddWidgetToNode(self.MinusWidget, nil, ComItemLayer.State, ComItemOrder.Minus)
    elseif self.WidgetMap[self.MinusWidget] then
      self:RemoveWidgetFromNode(self.MinusWidget, true)
    end
  end
  
  if self.bAllUseAsyncLoadWidget then
    self:AsyncLoadWidgetCommon("MinusWidget", "SetItemMinusTask", Callback)
  else
    Callback()
  end
end

function M:SetItemMoney(CurrencyId, CurrencyNum, bShowAfterLoadComplete, CurrencyIcon)
  local function Callback(CoroutineObj)
    if (CurrencyId or CurrencyIcon) and CurrencyNum then
      self.MoneyWidget = self:GetOrCreateGroupWidget("ComItemMoney", CoroutineObj)
      
      if bShowAfterLoadComplete then
        self.MoneyWidget.Img_Coin:SetVisibility(ESlateVisibility.Collapsed)
        self.MoneyWidget.Text_Cost:SetVisibility(ESlateVisibility.Collapsed)
      end
      local IconPath
      if CurrencyIcon then
        IconPath = CurrencyIcon
      else
        IconPath = DataMgr.Resource[CurrencyId].Icon
      end
      self:LoadTextureAsync(IconPath, function(Texture)
        self.MoneyWidget.Img_Coin:SetBrushResourceObject(Texture)
        self.MoneyWidget.Text_Cost:SetText(CurrencyNum)
        if bShowAfterLoadComplete then
          self.MoneyWidget.Img_Coin:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
          self.MoneyWidget.Text_Cost:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
        end
      end, "SetItemMoney_LoadIcon")
    else
      self:RemoveGroupWidget("ComItemMoney")
    end
  end
  
  if self.bAllUseAsyncLoadWidget then
    self:AsyncLoadWidgetCommon("MoneyWidget", "SetItemMoneyTask", Callback)
  else
    Callback()
  end
end

function M:SetItemSelect(bSelect)
  local function Callback(CoroutineObj)
    if bSelect then
      if not self.WidgetMap[self.SelectWidget] and not IsValid(self.SelectWidget) then
        self.SelectWidget = self:CreateWidgetAsync("ComItemSelect", CoroutineObj)
      end
      self:AddWidgetToNode(self.SelectWidget, nil, ComItemLayer.State, ComItemOrder.Select)
    elseif self.WidgetMap[self.SelectWidget] then
      self:RemoveWidgetFromNode(self.SelectWidget)
    end
  end
  
  if self.bAllUseAsyncLoadWidget then
    self:AsyncLoadWidgetCommon("SelectWidget", "SetItemSelectTask", Callback)
  else
    Callback()
  end
end

function M:SetItemSet(bSet, TipText)
  self:AsyncLoadWidgetCommon("SetWidget", "SetItemSetTask", function(CoroutineObj)
    if bSet then
      if not self.WidgetMap[self.SetWidget] and not IsValid(self.SetWidget) then
        self.SetWidget = self:CreateWidgetAsync("ComItemSet", CoroutineObj)
      end
      self:AddWidgetToNode(self.SetWidget, nil, ComItemLayer.State, ComItemOrder.Set)
      self.SetWidget.TipText:SetText(TipText or GText("UI_SHOWNPC_SETTLED"))
    elseif self.WidgetMap[self.SetWidget] then
      self:RemoveWidgetFromNode(self.SetWidget)
    end
  end)
end

function M:SetItemUnrevealed(bUnrevealed)
  self:AsyncLoadWidgetCommon("UnrevealedWidget", "SetItemUnrevealedTask", function(CoroutineObj)
    if bUnrevealed then
      if not self.WidgetMap[self.UnrevealedWidget] and not IsValid(self.UnrevealedWidget) then
        self.UnrevealedWidget = self:CreateWidgetAsync("ComItemUnreveal", CoroutineObj)
      end
      self:AddWidgetToNode(self.UnrevealedWidget, nil, ComItemLayer.State, ComItemOrder.Unrevealed)
    elseif self.WidgetMap[self.UnrevealedWidget] then
      self:RemoveWidgetFromNode(self.UnrevealedWidget)
    end
  end)
end

function M:SetItemLevelCard(LevelCardNum)
  self:AsyncLoadWidgetCommon("LevelCardWidget", "SetItemLevelCardTask", function(CoroutineObj)
    if LevelCardNum then
      self.LevelCardWidget = self:GetOrCreateGroupWidget("ComItemCardLevel", CoroutineObj)
      self.LevelCardWidget.Text_Level:SetText(LevelCardNum)
      local CardLevelMax = 0
      local CardLevelData = DataMgr.WeaponCardLevel[self.Id]
      if CardLevelData then
        CardLevelMax = CardLevelData.CardLevelMax
      else
        local HyperWeaponCardLevelData = DataMgr.HyperWeaponCardLevel[self.Id]
        if HyperWeaponCardLevelData then
          CardLevelMax = #HyperWeaponCardLevelData
        end
      end
      if CardLevelMax <= LevelCardNum then
        self.LevelCardWidget:SetMaxGradeLevelColor()
      else
        self.LevelCardWidget:SetNormalGradeLevelColor()
      end
    else
      self:RemoveGroupWidget("ComItemCardLevel")
    end
  end)
end

function M:SetItemStartLevel(StartLevelNum)
  self:AsyncLoadWidgetCommon("StartLevelWidget", "SetItemStartLevelTask", function(CoroutineObj)
    if StartLevelNum then
      self.StartLevelWidget = self:GetOrCreateGroupWidget("ComItemStartLevel", CoroutineObj)
      self.StartLevelWidget.Text_StarLevel:SetText(StartLevelNum)
    else
      self:RemoveGroupWidget("ComItemStartLevel")
    end
  end)
end

function M:SetPhantomWeaponIcon(UnitId, IsPhantom)
  local function Callback(CoroutineObj)
    if IsPhantom then
      if not self.WidgetMap[self.PhantomWidget] and not IsValid(self.PhantomWidget) then
        self.PhantomWidget = self:CreateWidgetAsync("ComItemPhantomTag", CoroutineObj)
      end
      local Avatar = GWorld:GetAvatar()
      local resource = Avatar.Resources[UnitId]
      local WeaponUuid = resource and resource.WeaponUuid
      local IconPath = "/Game/UI/Texture/Static/Atlas/Armory/T_Armory_ArmedPhantom.T_Armory_ArmedPhantom"
      if WeaponUuid then
        local Weapon = Avatar.Weapons[WeaponUuid]
        if Weapon then
          IconPath = DataMgr.Weapon[Weapon.WeaponId].Icon
        end
      end
      self:LoadTextureAsync(IconPath, function(IconImage)
        self.PhantomWidget.Img_Phantom_On:SetBrushResourceObject(IconImage)
      end, "SetPhantomWeaponIcon_LoadIcon")
      self:AddWidgetToNode(self.PhantomWidget, nil, ComItemLayer.State, ComItemOrder.Phantom)
    elseif self.WidgetMap[self.PhantomWidget] then
      self:RemoveWidgetFromNode(self.PhantomWidget)
    end
  end
  
  if self.bAllUseAsyncLoadWidget then
    self:AsyncLoadWidgetCommon("PhantomWidget", "SetPhantomWeaponIconTask", Callback)
  else
    Callback()
  end
end

function M:SetAttrIcon(AttrIcon)
  self:AsyncLoadWidgetCommon("AttrIconWidget", "SetAttrIconTask", function(CoroutineObj)
    if AttrIcon then
      if not self.WidgetMap[self.AttrIconWidget] and not IsValid(self.AttrIconWidget) then
        self.AttrIconWidget = self:CreateWidgetAsync("ComItemAttributeTag", CoroutineObj)
      end
      if type(AttrIcon) == "string" then
        self:LoadTextureAsync(AttrIcon, function(Texture)
          self.AttrIconWidget.Attribute:SetBrushResourceObject(Texture)
        end, "SetAttrIcon_LoadIcon")
      else
        self.AttrIconWidget.Attribute:SetBrushResourceObject(AttrIcon)
      end
      self:AddWidgetToNode(self.AttrIconWidget, nil, ComItemLayer.Base, ComItemOrder.AttrIcon)
    elseif self.WidgetMap[self.AttrIconWidget] then
      self:RemoveWidgetFromNode(self.AttrIconWidget)
    end
  end)
end

function M:SetTeamIcon(TeamIdx, CharId)
  self:AsyncLoadWidgetCommon(nil, "SetTeamIconTask", function(CoroutineObj)
    if not TeamIdx then
      if self.WidgetMap[self.TeamWidget] then
        self:RemoveWidgetFromNode(self.TeamWidget)
      end
      if self.WidgetMap[self.TeamCharWidget] then
        self:RemoveWidgetFromNode(self.TeamCharWidget)
      end
      self.Content.TeamIdx = nil
      self.Content.TeamCharId = nil
      return
    end
    if not CharId then
      if self.WidgetMap[self.TeamCharWidget] then
        self:RemoveWidgetFromNode(self.TeamCharWidget)
      end
    else
      if not self.WidgetMap[self.TeamCharWidget] and not IsValid(self.TeamCharWidget) then
        self.TeamCharWidget = self:CreateWidgetAsync("ComItemPhantomTag", CoroutineObj)
      end
      self.TeamCharWidget.Switch_Type:SetActiveWidgetIndex(1)
      local MiniIconPath = "Texture2D'/Game/UI/Texture/Dynamic/Image/Head/Mini/"
      local PhantomGuideIconImg = "T_Normal_" .. DataMgr.BattleChar[CharId].GuideIconImg
      local IconPath = MiniIconPath .. PhantomGuideIconImg .. "." .. PhantomGuideIconImg .. "'"
      self:LoadTextureAsync(IconPath, function(Texture)
        self.TeamCharWidget.Img_Role:SetBrushResourceObject(Texture)
      end, "SetTeamIcon_LoadIcon")
      self:AddWidgetToNode(self.TeamCharWidget, nil, ComItemLayer.Top, ComItemOrder.TeamChar)
    end
    if not self.WidgetMap[self.TeamWidget] and not IsValid(self.TeamWidget) then
      self.TeamWidget = self:CreateWidgetAsync("ComItemAbyssTeam", CoroutineObj)
    end
    local Color = self.TeamWidget["Color_BG_" .. TeamIdx]
    if Color then
      self.TeamWidget.BG:SetColorAndOpacity(Color)
    end
    self:AddWidgetToNode(self.TeamWidget, nil, ComItemLayer.Top, ComItemOrder.Team)
  end)
end

function M:SetRareTag(bRare)
  self:AsyncLoadWidgetCommon("RareWidget", "SetRareTagTask", function(CoroutineObj)
    if bRare then
      if not self.WidgetMap[self.RareWidget] and not IsValid(self.RareWidget) then
        self.RareWidget = self:CreateWidgetAsync("ComItemRareTag", CoroutineObj)
      end
      self:AddWidgetToNode(self.RareWidget, nil, ComItemLayer.State, ComItemOrder.RareTag)
    elseif self.WidgetMap[self.RareWidget] then
      self:RemoveWidgetFromNode(self.RareWidget)
    end
  end)
end

function M:SetInGear(bInGear)
  self:AsyncLoadWidgetCommon("InGearWidget", "SetInGearTask", function(CoroutineObj)
    if bInGear then
      if self.ColStarUI then
        self:SetCollectionStar(false)
      end
      if not self.WidgetMap[self.InGearWidget] and not IsValid(self.InGearWidget) then
        self.InGearWidget = self:CreateWidgetAsync("ComItemInGear", CoroutineObj)
      end
      self:AddWidgetToNode(self.InGearWidget, nil, ComItemLayer.Top, ComItemOrder.InGear)
    elseif self.WidgetMap[self.InGearWidget] then
      self:RemoveWidgetFromNode(self.InGearWidget)
    end
  end)
end

function M:SetTryOutText(TryOutText)
  self:AsyncLoadWidgetCommon("TryOutWidget", "SetTryOutTextTask", function(CoroutineObj)
    if TryOutText then
      if not self.WidgetMap[self.TryOutWidget] and not IsValid(self.TryOutWidget) then
        self.TryOutWidget = self:CreateWidgetAsync("ComItemTryOut", CoroutineObj)
      end
      self.TryOutWidget.TipText:SetTexT(GText(TryOutText))
      self:AddWidgetToNode(self.TryOutWidget, nil, ComItemLayer.State, ComItemOrder.TryOut)
    else
      self:RemoveWidgetFromNode(self.TryOutWidget)
    end
  end)
end

function M:SetSquadBuildTryOutText(SquadBuildTryOutText)
  self:AsyncLoadWidgetCommon("SquadBuildTryOutWidget", "SetSquadBuildTryOutTextTask", function(CoroutineObj)
    if SquadBuildTryOutText then
      if not self.WidgetMap[self.SquadBuildTryOutWidget] and not IsValid(self.SquadBuildTryOutWidget) then
        self.SquadBuildTryOutWidget = self:CreateWidgetAsync("ComItemSquadBuildTryOut", CoroutineObj)
      end
      self.SquadBuildTryOutWidget.Text_TryOut:SetText(GText(SquadBuildTryOutText))
      self.SquadBuildTryOutWidget.SizeBox_TryOut:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
      self:AddWidgetToNode(self.SquadBuildTryOutWidget, nil, ComItemLayer.State, ComItemOrder.SquadBuildTryOut)
    else
      self:RemoveWidgetFromNode(self.SquadBuildTryOutWidget)
    end
  end)
end

function M:SetPetPremium(bPremium)
  local function Callback(CoroutineObj)
    if not self.Item then
      DebugPrint(ErrorTag, "SetPetPremium::没有Item控件不符合通用道具框结构")
      
      return
    end
    local Item_BG = self.Item.Item_BGPanel or self.Item.Item_BG
    local DynamicMat = Item_BG:GetDynamicMaterial()
    if bPremium then
      DynamicMat:SetScalarParameterValue("Colorful_Alpha", self.Item.Colorful_Pet)
      if not self.WidgetMap[self.PetRareWidget] and not IsValid(self.PetRareWidget) then
        self.PetRareWidget = self:CreateWidgetAsync("ComItemPetRare", CoroutineObj)
      end
      self:AddWidgetToNode(self.PetRareWidget, nil, ComItemLayer.Base, ComItemOrder.PetRare)
    else
      DynamicMat:SetScalarParameterValue("Colorful_Alpha", self.Item.Colorful_Normal)
    end
  end
  
  self:AsyncLoadWidgetCommon("PetRareWidget", "SetPetPremiumTask", Callback)
end

local USE_ASYNC = false

function M:AsyncLoadWidgetCommon(WidgetName, TaskName, Callback)
  if not self.ComItemAsyncTasks then
    self.ComItemAsyncTasks = {}
  end
  if USE_ASYNC and (not (WidgetName and self.WidgetMap[self[WidgetName]]) or not IsValid(self[WidgetName])) then
    self.ComItemAsyncTasks[TaskName] = 1
    CoroutineUtils.ForceStopAsyncTask(self, TaskName)
    
    local function CallbackWrapper(CoroutineObj)
      Callback(CoroutineObj)
      self.ComItemAsyncTasks[TaskName] = nil
    end
    
    CoroutineUtils.RunAsyncTask(self, TaskName, CallbackWrapper)
  else
    Callback()
  end
end

function M:SetPetEntryId(PetEntries)
  local function Callback(CoroutineObj)
    if PetEntries then
      if not self.WidgetMap[self.PetEntryIdWidget] and not IsValid(self.PetEntryIdWidget) then
        self.PetEntryIdWidget = self:CreateWidgetAsync("ComItemPetEntry", CoroutineObj)
      end
      self:AddWidgetToNode(self.PetEntryIdWidget, nil, ComItemLayer.Base, ComItemOrder.PetEntry)
      if self.PetEntryIdWidget then
        if type(PetEntries) == "number" then
          self.PetEntryIdWidget.WBP_Armory_Pet_EntryTag:InitByPetEntryId(PetEntries)
          for _, OtherWidget in pairs(self.PetEntryIdWidget.Panel_PetEntryTag:GetAllChildren()) do
            if OtherWidget ~= self.PetEntryIdWidget.WBP_Armory_Pet_EntryTag then
              OtherWidget:SetVisibility(UIConst.VisibilityOp.Collapsed)
            end
          end
        else
          local Len = #PetEntries
          for i, PetEntryId in pairs(PetEntries) do
            if i > self.PetEntryIdWidget.Panel_PetEntryTag:GetChildrenCount() then
              local NewEntryTag = self:CreateWidgetAsync(nil, CoroutineObj, "/Game/UI/WBP/Armory/Widget/Pet/WBP_Armory_Pet_EntryTag.WBP_Armory_Pet_EntryTag")
              self.PetEntryIdWidget.Panel_PetEntryTag:AddChild(NewEntryTag)
            end
            local EntryTag = self.PetEntryIdWidget.Panel_PetEntryTag:GetChildAt(i - 1)
            EntryTag:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
            EntryTag:InitByPetEntryId(PetEntryId, Len > 1)
          end
          for i = Len, self.PetEntryIdWidget.Panel_PetEntryTag:GetChildrenCount() - 1 do
            local OtherWidget = self.PetEntryIdWidget.Panel_PetEntryTag:GetChildAt(i)
            OtherWidget:SetVisibility(UIConst.VisibilityOp.Collapsed)
          end
        end
      end
      if self:IsExistTimer(self.AdjustBGTimer) then
        self:RemoveTimer(self.AdjustBGTimer)
      end
      self:DefaultBackGroundHeight()
    else
      self:RemoveWidgetFromNode(self.PetEntryIdWidget)
      self:ClearBackGroundHeight(true)
    end
  end
  
  self:AsyncLoadWidgetCommon("PetEntryIdWidget", "SetPetEntryIdTask", Callback)
end

function M:SetPetStarLevel(PetStarLevel)
  local function Callback(CoroutineObj)
    if not self.Item then
      DebugPrint(ErrorTag, "SetPetStarLevel::没有Item控件不符合通用道具框结构")
      
      return
    end
    if PetStarLevel > 0 then
      if not self.WidgetMap[self.PetStarLevelWidget] and not IsValid(self.PetStarLevelWidget) then
        self.PetStarLevelWidget = self:CreateWidgetAsync("ComItemPetStarLevel", CoroutineObj)
      end
      self:AddWidgetToNode(self.PetStarLevelWidget, nil, ComItemLayer.Base, ComItemOrder.PetStar)
      for i = 1, self.PetStarLevelWidget.Panel_PetStar:GetChildrenCount() do
        local PetStar = self.PetStarLevelWidget["PetStar_" .. i]
        if i <= PetStarLevel then
          PetStar.PetStar:SetActiveWidgetIndex(1)
        else
          PetStar.PetStar:SetActiveWidgetIndex(0)
        end
      end
    else
      self:RemoveWidgetFromNode(self.PetStarLevelWidget)
    end
  end
  
  self:AsyncLoadWidgetCommon("PetStarLevelWidget", "SetPetStarLevelTask", Callback)
end

function M:SetItemPolarity(Polarity, PolarityNum)
  local function Callback(CoroutineObj)
    if Polarity and (Polarity ~= CommonConst.NonePolarity or PolarityNum) then
      if not self.WidgetMap[self.PolarityWidget] and not IsValid(self.PolarityWidget) then
        self.PolarityWidget = self:CreateWidgetAsync("ComItemPolarity", CoroutineObj)
      end
      self.PolarityWidget:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
      local PolarityChar = DataMgr.ModPolarity[Polarity].Char
      if PolarityChar and Polarity ~= CommonConst.NonePolarity then
        self.PolarityWidget.Icon_Polarity:SetText(PolarityChar)
        self.PolarityWidget.Icon_Polarity:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      else
        self.PolarityWidget.Icon_Polarity:SetVisibility(ESlateVisibility.Collapsed)
      end
      self.PolarityWidget.Text_Polarity:SetText(PolarityNum)
      self:AddWidgetToNode(self.PolarityWidget, nil, ComItemLayer.Base, ComItemOrder.Polarity)
    elseif self.WidgetMap[self.PolarityWidget] then
      self:RemoveWidgetFromNode(self.PolarityWidget)
    end
  end
  
  if self.bAllUseAsyncLoadWidget then
    self:AsyncLoadWidgetCommon("PolarityWidget", "SetItemPolarityTask", Callback)
  else
    Callback()
  end
end

function M:SetAura(bAura)
  local function Callback(CoroutineObj)
    if self.ItemType == "Mod" and nil == bAura then
      local HaloMod = DataMgr.Mod[self.Id]
      
      if HaloMod and HaloMod.ApplySlot and 1 == #HaloMod.ApplySlot and 9 == HaloMod.ApplySlot[1] then
        bAura = true
      end
    end
    if bAura then
      if not self.WidgetMap[self.AuraWidget] and not IsValid(self.AuraWidget) then
        self.AuraWidget = self:CreateWidgetAsync("ComItemAura", CoroutineObj)
      end
      self:AddWidgetToNode(self.AuraWidget, nil, ComItemLayer.Base, ComItemOrder.Aura)
    else
      self:RemoveWidgetFromNode(self.AuraWidget)
    end
  end
  
  self:AsyncLoadWidgetCommon("AuraWidget", "SetAuraTask", Callback)
end

function M:GetOrCreateGroupWidget(WidgetName, CoroutineObj)
  if not self.ItemGroup or not IsValid(self.ItemGroup) then
    self.ItemGroup = self:CreateWidgetNew("ComItemGroup")
  end
  self:AddWidgetToNode(self.ItemGroup, nil, ComItemLayer.Base, ComItemOrder.ItemGroup)
  return self.ItemGroup:CreateAndAddWidgetAsyc(WidgetName, CoroutineObj)
end

function M:RemoveGroupWidget(WidgetName)
  if not self.ItemGroup or not IsValid(self.ItemGroup) then
    return
  end
  self.ItemGroup:RemoveWidget(WidgetName)
  self[WidgetName] = nil
  if self.ItemGroup:GetWidgetCount() < 1 then
    self:RemoveWidgetFromNode(self.ItemGroup)
  end
end

function M:SetTimeLimitData(TimeLimitData)
  local function Callback(CoroutineObj)
    if self.ItemType == "Resource" then
      local LimitedData = ItemUtils.GetItemLimitedInfo(self.Id)
      
      if not LimitedData then
        self:RemoveWidgetFromNode(self.TimeLimitWidget)
        return
      end
      local EndTime = LimitedData.EndTime
      if type(EndTime) == "table" and EndTime.GetTime then
        EndTime = EndTime.GetTime()
      end
      local NowTime = TimeUtils.NowTime()
      if not self.WidgetMap[self.TimeLimitWidget] and not IsValid(self.TimeLimitWidget) then
        self.TimeLimitWidget = self:CreateWidgetAsync("ComItemTimeLimit", CoroutineObj)
      end
      self:AddWidgetToNode(self.TimeLimitWidget, nil, ComItemLayer.State, ComItemOrder.TimeLimit)
      if self.bSmall then
        self.TimeLimitWidget.Text_Time:SetVisibility(ESlateVisibility.Collapsed)
      else
        self.TimeLimitWidget.Text_Time:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      end
      local diff = os.difftime(EndTime, NowTime)
      if diff < 86400 then
        self.TimeLimitWidget.BG:SetColorAndOpacity(self.TimeLimitWidget.Color_Red)
      else
        self.TimeLimitWidget.BG:SetColorAndOpacity(self.TimeLimitWidget.Color_Orange)
      end
      local TimeText
      if diff >= 604800 then
        self.TimeLimitWidget.Text_Time:SetVisibility(ESlateVisibility.Collapsed)
      elseif diff > 86400 then
        TimeText = math.floor(diff / 86400)
        self.TimeLimitWidget.Text_Time:SetText(TimeText .. GText("UI_GameEvent_TimeRemain_Day"))
      elseif diff > 3600 then
        TimeText = math.floor(diff / 3600)
        self.TimeLimitWidget.Text_Time:SetText(TimeText .. GText("UI_GameEvent_TimeRemain_Hour"))
      else
        TimeText = math.floor(diff / 60)
        self.TimeLimitWidget.Text_Time:SetText(TimeText .. GText("UI_GameEvent_TimeRemain_Min"))
      end
    else
      self:RemoveWidgetFromNode(self.TimeLimitWidget)
    end
  end
  
  if self.bAllUseAsyncLoadWidget then
    self:AsyncLoadWidgetCommon("TimeLimitWidget", "SetTimeLimitDataTask", Callback)
  else
    Callback()
  end
end

function M:AdjustBackGroundHeight(TextWidget, Reason)
  if not IsValid(TextWidget) then
    return
  end
  DebugPrint(WarningTag, "AdjustBackGroundHeight::看看原因", Reason)
  if 1 == TextWidget:GetVisibility() or 2 == TextWidget:GetVisibility() then
    return
  end
  if not TextWidget.GetTextWidget and not TextWidget.GetDesireWidget then
    DebugPrint(ErrorTag, "AdjustBackGroundHeight::传入的TextWidget必须要有GetTextWidget和GetDesireWidget接口")
    return
  end
  if not self.Item then
    DebugPrint(ErrorTag, "AdjustBackGroundHeight::没有Item控件不符合通用道具框结构")
    return
  end
  if self:IsExistTimer(self.AdjustBGTimer) then
    self:RemoveTimer(self.AdjustBGTimer)
  end
  self:DefaultBackGroundHeight()
  local Layout = TextWidget:GetDesireWidget()
  Layout:ForceLayoutPrePass()
  local Interval = 0.05
  local _, TimerKey = self:AddTimer(Interval, function()
    if not IsValid(TextWidget) then
      return
    end
    local Text = TextWidget:GetTextWidget()
    local Layout = TextWidget:GetDesireWidget()
    if not Text or not Layout then
      DebugPrint(ErrorTag, "AdjustBackGroundHeight::GetTextWidget和GetDesireWidget接口不能返回空的值")
      return
    end
    local DynamicMat = self.Item.Item_BG:GetDynamicMaterial()
    local OnelineDesireHeight = UIUtils.CalcOnelineTextDesireHeight(Text)
    local DesireHeight = Layout:GetDesiredSize().Y
    if 0 == DesireHeight then
      Layout:ForceLayoutPrepass()
      DesireHeight = Layout:GetDesiredSize().Y
    end
    if 0 == DesireHeight then
      DebugPrint(ErrorTag, "AdjustBackGroundHeight::文本显示区域的高度为0,不应该再调整背景了")
      self:ClearBackGroundHeight()
      return
    end
    if DesireHeight <= OnelineDesireHeight * 1.5 then
      self:DefaultBackGroundHeight()
    elseif 3 == self.Item.ComItemType then
      self:_RealSetBottomBlackHeight(DynamicMat, self.Item.BottomBlack_Max)
      self.bMaxHeight = true
    end
  end)
  self.AdjustBGTimer = TimerKey
end

function M:DefaultBackGroundHeight()
  if not self.Item then
    DebugPrint(ErrorTag, "DefaultBackGroundHeight::没有Item控件不符合通用道具框结构")
    return
  end
  if not self.Item.ComItemType then
    DebugPrint(ErrorTag, Traceback(ErrorTag, "DefaultBackGroundHeight::Item控件没有ComItemType变量枚举来描述道具框类型，需要找蓝图加一个", true))
    return
  end
  local DynamicMat = self.Item.Item_BG:GetDynamicMaterial()
  if 1 == self.Item.ComItemType then
    self:_RealSetBottomBlackHeight(DynamicMat, self.Item.BottomBlack_S)
  elseif 2 == self.Item.ComItemType then
    self:_RealSetBottomBlackHeight(DynamicMat, self.Item.BottomBlack_M)
  elseif 3 == self.Item.ComItemType then
    self:_RealSetBottomBlackHeight(DynamicMat, self.Item.BottomBlack_L)
  end
end

function M:ClearBackGroundHeight(bForce)
  if not self.Item then
    DebugPrint(ErrorTag, "ClearBackGroundHeight::没有Item控件不符合通用道具框结构")
    return
  end
  if not self.bMaxHeight and not bForce then
    return
  end
  if self:IsExistTimer(self.AdjustBGTimer) then
    return
  end
  self.bMaxHeight = false
  local DynamicMat = self.Item.Item_BG:GetDynamicMaterial()
  self:_RealSetBottomBlackHeight(DynamicMat, self.Item.BottomBlack_None)
end

function M:_RealSetBottomBlackHeight(DynamicMat, Height)
  DynamicMat:SetScalarParameterValue("BottomBlackHeight", Height)
  if self.OnSetBottomBlackHeight then
    self:OnSetBottomBlackHeight(Height)
  end
end

function M:CheckWidgetIsTop(Widget)
  if self:IsItemLayerManagementActive() then
    return
  end
  if not IsValid(Widget) then
    return
  end
  local ChildrenCount = self.Node_Widget:GetChildrenCount()
  if ChildrenCount <= 1 then
    return
  end
  local CurrentIndex = self.Node_Widget:GetChildIndex(Widget)
  if -1 == CurrentIndex then
    return
  end
  if CurrentIndex == ChildrenCount - 1 then
    return
  end
  self.Node_Widget:RemoveChild(Widget)
  local Slot = self.Node_Widget:AddChild(Widget)
  Slot:SetVerticalAlignment(EVerticalAlignment.HAlign_Fill)
  Slot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
end

function M:SetItemComItemOccupied(bOccupied)
  self:_SetItemOccupiedImpl(bOccupied, GText("UI_RegionOnline_Occupied"))
end

function M:_SetItemOccupiedImpl(bOccupied, Text)
  local function Callback(CoroutineObj)
    if bOccupied then
      if not self.WidgetMap[self.OccupiedWidget] and not IsValid(self.OccupiedWidget) then
        self.OccupiedWidget = self:CreateWidgetAsync("ComItemOccupancy", CoroutineObj)
      end
      self.OccupiedWidget.TextTips:SetText(Text)
      self:AddWidgetToNode(self.OccupiedWidget, nil, ComItemLayer.State, ComItemOrder.Occupied)
    elseif self.WidgetMap[self.OccupiedWidget] then
      self:RemoveWidgetFromNode(self.OccupiedWidget)
    end
  end
  
  if self.bAllUseAsyncLoadWidget then
    self:AsyncLoadWidgetCommon("ComItemOccupancy", "SetItemOccupiedTask", Callback)
  else
    Callback()
  end
end

return M
