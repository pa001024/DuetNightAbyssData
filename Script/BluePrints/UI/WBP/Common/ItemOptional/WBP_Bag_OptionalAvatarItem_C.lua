require("UnLua")
local BagCommon = require("BluePrints.UI.WBP.Bag.BagCommon")
local M = Class({
  "BluePrints.UI.BP_UIState_C"
})

function M:Construct()
  self.Item.ItemDetails_MenuAnchor:SetLastFocusWidget(self)
  self.Item.ItemDetails_MenuAnchor.ItemDetailsMenuAnchor.OnMenuOpenChanged:Add(self, self.OnMenuOpenChanged)
  if self.Btn_Check then
    self._BtnCheckDefaultVisibility = self.Btn_Check:GetVisibility()
  end
end

function M:Destruct()
  self.Item.ItemDetails_MenuAnchor.ItemDetailsMenuAnchor.OnMenuOpenChanged:Remove(self, self.OnMenuOpenChanged)
end

function M:OnListItemObjectSet(Content)
  if not Content then
    return
  end
  local ItemType = Content.ItemType or Content.StuffType
  if not ItemType then
    return
  end
  if self.Button_Area then
    self.Button_Area.OnClicked:Remove(self, self.OnBtnChooseClicked)
  end
  if self.Btn_Check and self.Btn_Check.UnBindEventOnClickedByObj then
    self.Btn_Check:UnBindEventOnClickedByObj(self)
  end
  self:Init(ItemType, Content.ItemData or Content, Content.ChooseCallback, Content.ParentWidget)
end

function M:Init(ItemType, ItemData, ChooseCallback, ParentWidget, ...)
  if not ItemType then
    return
  end
  if not self._components then
    if ItemType == BagCommon.OptionalItemType.Weapon then
      self._components = {
        "BluePrints.UI.WBP.Common.ItemOptional.Components.WBP_Weapon_Item_Comp_C"
      }
    elseif ItemType == BagCommon.OptionalItemType.Avatar then
      self._components = {
        "BluePrints.UI.WBP.Common.ItemOptional.Components.WBP_Char_Item_Comp_C"
      }
    elseif ItemType == BagCommon.OptionalItemType.Pet then
      self._components = {
        "BluePrints.UI.WBP.Common.ItemOptional.Components.WBP_Pet_Item_Comp_C"
      }
    elseif ItemType == BagCommon.OptionalItemType.LimitedPrizePool then
      self._components = {
        "BluePrints.UI.WBP.Common.ItemOptional.Components.WBP_LimitedPool_Item_Comp_C"
      }
    end
    AssembleComponents(self)
  end
  self.ChooseCallback = ChooseCallback
  self.ParentWidget = ParentWidget
  self.ItemType = ItemType
  self.ChooseDataInfo = {
    ResourceId = ItemData.ResourceId,
    OptionalId = ItemData.OptionalId,
    ChooseId = ItemData.StuffId,
    ChooseIndex = ItemData.Index,
    ChooseName = ItemData.StuffName,
    CharPieceId = ItemData.CharPieceId,
    CharUnlockRequiredPiece = ItemData.CharUnlockRequiredPiece,
    ChooseWidget = self
  }
  self.Content = ItemData
  self:InitCommonView(ItemData)
  if ItemData.bCanSelect == false then
    self.IsSelected = false
    if self.Item_Select then
      self.Item_Select:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
  end
  if ItemType == BagCommon.OptionalItemType.Weapon then
    self:InitSpecialView(ItemData, ...)
  elseif ItemType == BagCommon.OptionalItemType.Avatar then
    self:InitSpecialView(ItemData, ...)
  elseif ItemType == BagCommon.OptionalItemType.Pet then
    self:InitSpecialView(ItemData, ...)
  elseif ItemType == BagCommon.OptionalItemType.LimitedPrizePool then
    self:InitSpecialView(ItemData, ...)
  elseif "IronSurvival" == ItemType then
    self.Icon_RootStar:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.WB_Star:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.WidgetSwitcher_Level:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.Text_Hold:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    self.Text_Hold:SetText(GText("UI_Consumable_HasGot"))
    self.Num_Hold:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    local Avatar = GWorld:GetAvatar()
    local holdCount = Avatar and Avatar.Resources[ItemData.StuffId] and Avatar.Resources[ItemData.StuffId].Count or 0
    self.Num_Hold:SetText(holdCount)
  end
end

function M:InitCommonView(ItemData)
  self.Text_Name:SetText(ItemData.StuffName)
  if ItemData.AttrIcon then
    if type(ItemData.AttrIcon) == "string" then
      self.Image_Element:SetBrushResourceObject(LoadObject(ItemData.AttrIcon))
    else
      self.Image_Element:SetBrushResourceObject(ItemData.AttrIcon)
    end
    self.Image_Element:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  else
    self.Image_Element:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  local StarNum = ItemData.Rarity
  for i = 1, BagCommon.RarityColorInfo.Yellow do
    local StarWidget = self["Star_" .. i]
    if i <= StarNum then
      StarWidget:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    else
      StarWidget:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
  end
  self:SetIcon(ItemData.StuffIcon)
  self:SetRarity(ItemData.Rarity)
  self:InitCheckState()
  if ItemData.bCanSelect ~= false then
    self.Button_Area.OnClicked:Add(self, self.OnBtnChooseClicked)
  end
  self.Btn_Check.AudioEventPath = "event:/ui/common/click_btn_small"
end

function M:SetIcon(IconPath, bAsyncLoadIcon)
  if bAsyncLoadIcon then
    self:LoadTextureAsync(IconPath, function(Texture)
      if not Texture then
        Texture = LoadObject("Texture2D'/Game/UI/Texture/Dynamic/Image/Head/Monster/T_Head_Empty.T_Head_Empty'")
        DebugPrint(ErrorTag, string.format("用错图标路径了！！！这里用默认的图标顶一下\n 错误的路径是：%s", IconPath))
      end
      if Texture then
        local __IconDynaMaterial = self.Item.Item_BG:GetDynamicMaterial()
        if __IconDynaMaterial then
          __IconDynaMaterial:SetTextureParameterValue("IconMap", Texture)
        end
      end
    end, "LoadIcon")
  else
    assert(IconPath, "道具框传入Icon路径为空")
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
  end
end

function M:SetSelected(IsSelected)
  self.IsSelected = IsSelected
  self.Item:StopAllAnimations()
  if IsSelected then
    self.Item:PlayAnimation(self.Item.Click)
    self:PlayAnimation(self.Click)
    self.Item_Select:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  else
    self.Item:PlayAnimation(self.Item.Normal)
    self.Item_Select:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function M:SetRarity(Rarity)
  self.Item:SetRarity(Rarity)
end

function M:SwitchToEmptyState(IsEmpty)
  if IsEmpty then
    self.Item.WidgetSwitcher_State:SetActiveWidgetIndex(1)
    self.Panel_Content:SetVisibility(UIConst.VisibilityOp.Collapsed)
  else
    self.Item.WidgetSwitcher_State:SetActiveWidgetIndex(0)
    self.Panel_Content:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
end

function M:OnAddedToFocusPath(InFocusEvent)
  if UIUtils.IsGamepadInput() then
    self:OnBtnChooseHovered()
    if self.ParentWidget then
      self.ParentWidget:ScrollToTargetItem(self)
      self.ParentWidget:RefreshGamepadShortcutVisible(self)
    end
  end
end

function M:OnRemovedFromFocusPath(InFocusEvent)
  if UIUtils.IsGamepadInput() then
    self:OnBtnChooseUnHovered()
  end
end

function M:CheckIsInHovered()
  return self.IsInHovered
end

function M:OnMenuOpenChanged(bIsOpen)
  self.IsShowTips = bIsOpen
  if self.Event_OnMenuOpenChanged then
    self.Event_OnMenuOpenChanged(self.ParentWidget, bIsOpen)
  end
end

function M:InitSpecialView(ItemData, ...)
end

function M:CanCheckDetails()
  if self.ItemType == BagCommon.OptionalItemType.Pet then
    local PetData = DataMgr.Pet[self.Content.StuffId]
    return not PetData or 2 ~= PetData.PetType
  end
  return true
end

function M:InitCheckState()
  if self.Content and self.Content.bHideCheckBtn == true then
    self.Btn_Check:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  local DefaultVisibility = self._BtnCheckDefaultVisibility
  if nil == DefaultVisibility then
    DefaultVisibility = UIConst.VisibilityOp.Visible
  end
  self.Btn_Check:SetVisibility(DefaultVisibility)
  if not self:CanCheckDetails() then
    self.Btn_Check:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  self.Btn_Check:BindEventOnClicked(self, self.OnBtnCheckClicked)
end

function M:OnBtnCheckClicked()
  if not self:CanCheckDetails() then
    return
  end
  local OnDetailClick = self.Content and self.Content.OnDetailClick
  if type(OnDetailClick) == "function" then
    OnDetailClick(self)
    return
  end
  local BagMainPage = UIManager(self):GetUIObj("BagMain")
  if self.ItemType == BagCommon.OptionalItemType.Weapon then
    if BagMainPage and self.ParentWidget then
      self.ParentWidget:CloseDialog()
    end
    UIManager(self):LoadUINew("ArmoryDetail", {
      OnCloseDelegate = BagMainPage and {
        BagMainPage,
        BagMainPage.ReClickGoToUseConsume
      } or nil,
      PreviewWeaponIds = {
        self.Content.StuffId
      },
      bFromOptRewardPreview = true,
      bHideSquadBuildBtn = true,
      EPreviewSceneType = CommonConst.EPreviewSceneType.PreviewCommon,
      bHideBoxBtn = true,
      bNoEndCamera = true,
      bHideCharAppearance = true,
      bHideWeaponAppearance = true
    })
  elseif self.ItemType == BagCommon.OptionalItemType.Avatar then
    if BagMainPage and self.ParentWidget then
      self.ParentWidget:CloseDialog()
    end
    UIManager(self):LoadUINew("ArmoryDetail", {
      OnCloseDelegate = BagMainPage and {
        BagMainPage,
        BagMainPage.ReClickGoToUseConsume
      } or nil,
      PreviewCharIds = {
        self.Content.StuffId
      },
      bFromOptRewardPreview = true,
      bHideSquadBuildBtn = true,
      EPreviewSceneType = CommonConst.EPreviewSceneType.PreviewCommon,
      bHideBoxBtn = true,
      bNoEndCamera = true,
      bHideCharAppearance = true,
      bHideWeaponAppearance = true
    })
  elseif self.ItemType == BagCommon.OptionalItemType.Pet then
    if BagMainPage and self.ParentWidget then
      self.ParentWidget:CloseDialog()
    end
    UIManager(self):LoadUINew("ArmoryDetail", {
      OnCloseDelegate = BagMainPage and {
        BagMainPage,
        BagMainPage.ReClickGoToUseConsume
      } or nil,
      PreviewPetIds = {
        self.Content.StuffId
      },
      bFromOptRewardPreview = true,
      bHideSquadBuildBtn = true,
      EPreviewSceneType = CommonConst.EPreviewSceneType.PreviewCommon,
      bHideBoxBtn = true,
      bNoEndCamera = true,
      bHideCharAppearance = true,
      bHideWeaponAppearance = true
    })
  elseif self.ItemType == "IronSurvival" and not self.Item.ItemDetails_MenuAnchor.ItemDetailsMenuAnchor:IsOpen() then
    local Content = {
      ItemType = "Resource",
      ItemId = self.Content.StuffId,
      MenuPlacement = EMenuPlacement.MenuPlacement_MenuRight,
      UIName = self.Content.UIName
    }
    self.Item.ItemDetails_MenuAnchor:OpenItemDetailsWidget(false, Content)
  end
end

function M:OnMouseEnter(MyGeometry, MouseEvent)
  self:OnBtnChooseHovered()
end

function M:OnMouseLeave(MyGeometry, MouseEvent)
  self:OnBtnChooseUnHovered()
end

function M:OnBtnChooseClicked()
  if UIUtils.IsGamepadInput() and self.IsSelected then
    return true
  end
  local bNewSelectState = not self.IsSelected
  self:SetSelected(bNewSelectState)
  local CallbackData
  if bNewSelectState then
    CallbackData = self.ChooseDataInfo
  end
  if type(self.ChooseCallback) == "function" then
    self.ChooseCallback(self.ParentWidget, bNewSelectState, CallbackData)
  end
  local ItemType = self.ItemType
  if self.ItemType == BagCommon.OptionalItemType.Avatar then
    ItemType = "Char"
  elseif self.ItemType == "IronSurvival" then
    ItemType = "Resource"
  end
  AudioManager(self):PlayItemSound(self, self.ChooseDataInfo.ChooseId, "Click", ItemType)
  return true
end

function M:OnBtnChooseHovered()
  if CommonUtils.GetDeviceTypeByPlatformName(self) == CommonConst.CLIENT_DEVICE_TYPE.MOBILE then
    return
  end
  if self.IsSelected then
    return
  end
  if not self.IsInHovered then
    self.Item:StopAllAnimations()
    self.Item:PlayAnimation(self.Item.Hover)
  end
  self.IsInHovered = true
end

function M:OnBtnChooseUnHovered()
  if CommonUtils.GetDeviceTypeByPlatformName(self) == CommonConst.CLIENT_DEVICE_TYPE.MOBILE then
    return
  end
  if self.IsSelected then
    return
  end
  if self.IsInHovered then
    self.Item:StopAllAnimations()
    self.Item:PlayAnimation(self.Item.UnHover)
  end
  self.IsInHovered = false
end

function M:OnFocusReceived(MyGeometry, InFocusEvent)
  if self.Content and self.Content.bCanSelect == false then
    return true
  end
  self:AddTimer(0, function()
    if UIUtils.IsGamepadInput() then
      self:OnBtnChooseClicked()
    end
  end)
  return true
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  local IsEventHandled = false
  if "Gamepad_FaceButton_Bottom" == InKeyName then
  end
  return IsEventHandled
end

return M
