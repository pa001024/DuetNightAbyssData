require("UnLua")
local BattleUtils = require("Utils.BattleUtils")
local Handled = UE4.UWidgetBlueprintLibrary.Handled()
local POSITION_TOLERANCE_PX = 2
local FALLBACK_BOTTOM_MARGIN = 24
local POSITION_FIX_MAX_FRAMES = 30
local M = Class({
  "BluePrints.UI.BP_UIState_C"
})

function M:Construct()
  M.Super.Construct(self)
  self.Panel_Detail:SetRenderOpacity(0)
  self.bIsFocusable = true
  self:PlayAnimation(self.In)
  if CommonUtils.GetDeviceTypeByPlatformName(self) == "Mobile" then
    self:OverrideSizeX(self.PhoneSizeBoxWidth)
  else
    self:OverrideSizeX(self.PCSizeBoxWidth)
  end
  self.bShowLock = false
  self.Text_WeaponLevel01:SetText(GText("UI_LEVEL_NAME"))
  self.Text_Level01:SetText(GText("UI_LEVEL_NAME"))
  self.Text_Method:SetText(GText("UI_Tips_Obtining"))
  self.Line:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self:AddInputMethodChangedListen()
  local LevelFont = self.Line.Text_Level.Font
  LevelFont.FontMaterial = nil
  self.Line.Text_Level:SetFont(LevelFont)
  self.Panel_Describe:SetVisibility(ESlateVisibility.Collapsed)
  self.Btn02_Mod:SetVisibility(ESlateVisibility.Collapsed)
  self.Btn01_Mod:SetVisibility(ESlateVisibility.Collapsed)
  self.Img_Aura:SetVisibility(ESlateVisibility.Collapsed)
  self.List_ModStar:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.Btn_Locked:SetVisibility(ESlateVisibility.Collapsed)
  self.Btn02PadKey = UIConst.GamePadKey.FaceButtonTop
  self.Btn01PadKey = UIConst.GamePadKey.FaceButtonLeft
  self.LockPadKey = UIConst.GamePadKey.SpecialRight
  self._bFocusOnce = true
end

function M:ClearAccessFocus()
  self.bFocusItem = false
end

function M:Destruct()
  self:ClearAccessFocus()
  self.btn02_mod:UnBindEventOnClickedByObj(self)
  self.btn01_mod:UnBindEventOnClickedByObj(self)
  self.Btn_Locked:UnBindEventOnReleased(self, self._BtnLockedReleased)
  self.Btn_Locked:UnBindEventOnPressed(self, self._BtnLockedPressed)
  self._PositionFixRunning = false
  self._PositionFixToken = nil
  M.Super.Destruct(self)
end

function M:InitItemBaseInfo(ItemInfo)
  self.Text_Hold01:SetText(GText("UI_Bag_Sellconfirm_Hold"))
  self.Panel_Hold:SetVisibility(ESlateVisibility.Collapsed)
  local FontMaterial = self.Text_ItemName:GetDynamicFontMaterial()
  if 10 == ItemInfo.Rarity or 7 == ItemInfo.Rarity then
    FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_7)
  elseif 6 == ItemInfo.Rarity then
    FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_6)
  elseif 5 == ItemInfo.Rarity then
    FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_5)
  elseif 4 == ItemInfo.Rarity then
    FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_4)
  elseif 3 == ItemInfo.Rarity then
    FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_3)
  elseif 2 == ItemInfo.Rarity then
    FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_2)
  elseif 1 == ItemInfo.Rarity then
    FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_1)
  else
    FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_0)
  end
  self.Text_ItemName:SetText(GText(ItemInfo.Name or ItemInfo[self.Type .. "Name"]))
end

function M:RefreshItemInfo(Content, bNotFocus, bInitLockedEvent)
  self.Content = Content
  self:ApplyPositionFix()
  if not Content.IsArmoryMod and not bNotFocus and self._bFocusOnce then
    self:SetFocus()
    self._bFocusOnce = false
  end
  self.Btn02_Mod:SetVisibility(ESlateVisibility.Collapsed)
  self.Btn01_Mod:SetVisibility(ESlateVisibility.Collapsed)
  self.Panel_CardLevel:SetVisibility(ESlateVisibility.Collapsed)
  self.EMScrollBox_1:ScrollToStart()
  self.Type = Content.ItemType or Content.Type
  self.ItemId = Content.ItemId or Content.Id or Content.UnitId
  if Content.HandleKeyDown ~= nil then
    self.HandleKeyDown = Content.HandleKeyDown
  else
    self.HandleKeyDown = true
  end
  self.KeyDownEvent = Content.ItemDetailKeyDownEvent or Content.KeyDownEvent
  self.AccessFocusChangedEvent = Content.OnAccessFocusChanged
  self.OnAddedToFocusPathEvent = Content.OnItemDetailAddedToFocusPathEvent or Content.OnAddedToFocusPathEvent
  self.OnRemovedFromFocusPathEvent = Content.OnItemRemovedFromFocusPathEvent or Content.OnRemovedFromFocusPathEvent
  self.Content = Content
  self.JumpReturnCallBack = Content.JumpReturnCallBack
  if self.Type ~= "Tips" then
    local ItemInfo
    if self.ItemId then
      ItemInfo = DataMgr[self.Type][self.ItemId]
      assert(ItemInfo, "没有找到物品信息" .. self.Type .. "," .. self.ItemId)
      if self.Type == "Resource" then
        ItemInfo = BattleUtils.ResolveCharacterAttributeSwitchPhantomData(ItemInfo)
      end
    else
      ItemInfo = {
        Name = Content.Name
      }
    end
    self.Text_Hold01:SetText(GText("UI_Bag_Sellconfirm_Hold"))
    local Rarity = ItemInfo.Rarity or ItemInfo[self.Type .. "Rarity"]
    if not Rarity and ItemInfo and ItemInfo.TreasureRarity and DataMgr.ExtractionTreasureRarity[ItemInfo.TreasureRarity] and DataMgr.ExtractionTreasureRarity[ItemInfo.TreasureRarity].ShowRarity then
      Rarity = DataMgr.ExtractionTreasureRarity[ItemInfo.TreasureRarity].ShowRarity
    end
    if 10 == Rarity or 7 == Rarity then
      self.OutLine_Quality:SetBrushFromTexture(self.Img_Line_7)
    elseif 6 == Rarity then
      self.OutLine_Quality:SetBrushFromTexture(self.Img_Line_6)
    elseif 5 == Rarity then
      self.OutLine_Quality:SetBrushFromTexture(self.Img_Line_5)
    elseif 4 == Rarity then
      self.OutLine_Quality:SetBrushFromTexture(self.Img_Line_4)
    elseif 3 == Rarity then
      self.OutLine_Quality:SetBrushFromTexture(self.Img_Line_3)
    elseif 2 == Rarity then
      self.OutLine_Quality:SetBrushFromTexture(self.Img_Line_2)
    elseif 1 == Rarity then
      self.OutLine_Quality:SetBrushFromTexture(self.Img_Line_1)
    else
      self.OutLine_Quality:SetBrushFromTexture(self.Img_Line_0)
    end
    local FontMaterial = self.Text_ItemName:GetDynamicFontMaterial()
    if 10 == Rarity or 7 == Rarity then
      FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_7)
    elseif 6 == Rarity then
      FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_6)
    elseif 5 == Rarity then
      FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_5)
    elseif 4 == Rarity then
      FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_4)
    elseif 3 == Rarity then
      FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_3)
    elseif 2 == Rarity then
      FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_2)
    elseif 1 == Rarity then
      FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_1)
    else
      FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_0)
    end
    self.OutLine_Quality:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.Text_ItemName:SetText(GText(ItemInfo.Name or ItemInfo[self.Type .. "Name"]))
  end
  self:InitItemDetails(self.Type, self.ItemId, Content.Uuid)
  self.Panel_Controller:SetVisibility(ESlateVisibility.Collapsed)
  local GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(GWorld.GameInstance)
  self:OnUpdateUIStyleByInputTypeChange(GameInputModeSubsystem:GetCurrentInputType(), GameInputModeSubsystem:GetCurrentGamepadName())
  if bInitLockedEvent then
    self.Btn_Locked:ForbidBtn(false)
    if not Content.LockType then
      self.Panel_Controller_Lock:SetVisibility(ESlateVisibility.Collapsed)
      self.Btn_Locked:SetVisibility(ESlateVisibility.Collapsed)
    else
      if UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad then
        self.Panel_Controller_Lock:SetVisibility(ESlateVisibility.Visible)
      end
      self.Btn_Locked:SetVisibility(ESlateVisibility.Visible)
      self:InitLockedEvent(Content)
      self.bLocked = Content.IsLocked
      if Content.IsLocked then
        self.Switcher_Lock:SetActiveWidgetIndex(0)
      else
        self.Switcher_Lock:SetActiveWidgetIndex(1)
      end
    end
  end
  if Content.OverrideDetailsBackEvent then
    self.OverrideDetailsBackObj = Content.OverrideDetailsBackObj
    self.OverrideDetailsBackEvent = Content.OverrideDetailsBackEvent
  else
    self.OverrideDetailsBackObj = nil
    self.OverrideDetailsBackEvent = nil
  end
end

function M:OverrideSizeX(SizeX)
  self.SizeBox:SetWidthOverride(SizeX)
end

function M:GetCanvasSize()
  local Scale = UWidgetLayoutLibrary.GetViewportScale(self)
  if not Scale or Scale <= 0 then
    return nil, nil
  end
  local Size = UWidgetLayoutLibrary.GetViewportSize(self)
  if not Size or Size.X <= 1 or Size.Y <= 1 then
    return nil, nil
  end
  return Size / Scale, Scale
end

function M:ResetPositionShift()
  self._TipsPositionShiftY = 0
  self._TipsAdjustResidual = nil
  self:SetRenderTranslation(FVector2D(0, 0))
end

function M:ClampPositionToViewport()
  if not self.SizeBox then
    return
  end
  local Canvas, Scale = self:GetCanvasSize()
  if not Canvas then
    return
  end
  local Geo = self:GetCachedGeometry()
  if not Geo then
    return
  end
  local AbsSize = UE4.USlateBlueprintLibrary.GetAbsoluteSize(Geo)
  local LocalSize = UE4.USlateBlueprintLibrary.GetLocalSize(Geo)
  local AbsPos = UE4.USlateBlueprintLibrary.LocalToAbsolute(Geo, UE4.USlateBlueprintLibrary.GetLocalTopLeft(Geo))
  if not (AbsSize and LocalSize and AbsPos) or LocalSize.Y <= 1 then
    return
  end
  local UnitScale = AbsSize.Y / LocalSize.Y
  local Margin = FALLBACK_BOTTOM_MARGIN
  local Anchor = self.Content and self.Content.Parent
  Anchor = Anchor or self.Parent
  local AnchorPadding = Anchor and Anchor.ViewportPadding and Anchor.ViewportPadding.Bottom
  if AnchorPadding and AnchorPadding > 0 then
    Margin = AnchorPadding
  end
  local Bottom = AbsPos.Y + AbsSize.Y
  local Limit = (Canvas.Y - Margin) * Scale
  local Residual = Bottom - Limit
  if not self._TipsFirstMeasure then
    self._TipsFirstMeasure = true
    DebugPrint(string.format("CommonItemDetails: 首次测量 高度=%.0f(画布%.0f) unitScale=%.2f viewScale=%.2f 残留=%.0fpx", AbsSize.Y / Scale, Canvas.Y, UnitScale, Scale, Residual))
  end
  if Residual <= POSITION_TOLERANCE_PX then
    return
  end
  if self._TipsAdjustResidual and math.abs(Residual - self._TipsAdjustResidual) < 2 then
    return
  end
  local Shift = self._TipsPositionShiftY or 0
  local NewShift = math.min(0, Shift - Residual / UnitScale)
  NewShift = math.max(NewShift, -Canvas.Y)
  if math.abs(NewShift - Shift) < 1 then
    return
  end
  self._TipsPositionShiftY = NewShift
  self._TipsAdjustResidual = Residual
  self:SetRenderTranslation(FVector2D(0, NewShift))
  DebugPrint(string.format("CommonItemDetails: 上移 %.1f 单位 (残留 %.0fpx 高度=%.0f unitScale=%.2f)", -NewShift, Residual, AbsSize.Y, UnitScale))
end

function M:TickPositionFix(Token)
  if Token ~= self._PositionFixToken then
    return
  end
  local Frame = (self._PositionFixFrame or 0) + 1
  self._PositionFixFrame = Frame
  if Frame > POSITION_FIX_MAX_FRAMES then
    self._PositionFixToken = nil
    self._PositionFixRunning = false
    return
  end
  if self.SizeBox then
    self:ClampPositionToViewport()
  end
  self:AddDelayFrameFunc(function()
    self:TickPositionFix(Token)
  end, 1)
end

function M:ApplyPositionFix()
  if CommonUtils.GetDeviceTypeByPlatformName(self) ~= "Mobile" then
    return
  end
  local Anchor = self.Content and self.Content.Parent or self.Parent
  if not Anchor or not Anchor.ViewportPadding then
    if not self._TipsSkipLogged then
      self._TipsSkipLogged = true
      DebugPrint("CommonItemDetails: 非菜单锚场景，跳过位置兜底")
    end
    return
  end
  if not self._PositionFixRunning then
    self:ResetPositionShift()
  end
  self._PositionFixRunning = true
  self._PositionFixFrame = 0
  self._TipsFirstMeasure = nil
  local Token = (self._PositionFixTokenSeq or 0) + 1
  self._PositionFixTokenSeq = Token
  self._PositionFixToken = Token
  self:AddDelayFrameFunc(function()
    self:TickPositionFix(Token)
  end, 1)
end

function M:InitItemDetails(ItemType, ItemId, Uuid)
  self.VerticalBox_Info:ClearChildren()
  self.Switch_Show:SetActiveWidgetIndex(0)
  local Avatar = GWorld:GetAvatar()
  self.Panel_Extra:SetVisibility(UIConst.VisibilityOp.Collapsed)
  if self.Content and self.Content.DetailsButtonClickCallback then
    self.Panel_Extra:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    self.Line:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.Btn02_Mod:SetVisibility(ESlateVisibility.Visible)
    self.btn02_mod:SetText(self.Content.DetailsButtonText)
    self.btn02_mod:BindEventOnClicked(self.Content.Parent, self.Content.DetailsButtonClickCallback, self.Content)
  end
  local ItemInfoWidget
  if "Mod" == ItemType then
    if self.Content.IsArmoryMod then
      ItemInfoWidget = self:CreateWidgetNew("ArmoryModItemDetails")
    else
      ItemInfoWidget = self:CreateWidgetNew("ModItemDetails")
    end
    local HaloMod = DataMgr.Mod[self.ItemId]
    if HaloMod and HaloMod.ApplySlot and 1 == #HaloMod.ApplySlot and 9 == HaloMod.ApplySlot[1] then
      self.Img_Aura:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self.Img_Aura:SetVisibility(ESlateVisibility.Collapsed)
    end
  elseif "CustomItem" == ItemType or "CustomScene" == ItemType then
    self.Panel_Extra:SetVisibility(UIConst.VisibilityOp.Collapsed)
    ItemInfoWidget = self:CreateWidgetNew("ResourceItemDetails")
  elseif "Tips" == ItemType or "Resource" == ItemType or "IronTicket" == ItemType or "CharAccessory" == ItemType or "WeaponAccessory" == ItemType or "CharPartMesh" == ItemType or "RougeLikeBlessing" == ItemType or "RougeLikeTreasure" == ItemType or "HeadSculpture" == ItemType or "HeadFrame" == ItemType or "Skin" == ItemType or "WeaponSkin" == ItemType or "Title" == ItemType or "TitleFrame" == ItemType or "Mount" == ItemType or "Background" == ItemType then
    if Avatar.Resources[ItemId] and Avatar.Resources[ItemId]:IsInfiniteBattleItem() and self:IsHasChar(ItemId) then
      self.Switch_Show:SetActiveWidgetIndex(1)
      ItemInfoWidget = self:CreateWidgetNew("PhantomItemDetails")
    else
      self.Panel_Extra:SetVisibility(UIConst.VisibilityOp.Collapsed)
      ItemInfoWidget = self:CreateWidgetNew("ResourceItemDetails")
    end
  elseif "Draft" == ItemType then
    ItemInfoWidget = self:CreateWidgetNew("DraftItemDetails")
  elseif "Weapon" == ItemType then
    self.Switch_Show:SetActiveWidgetIndex(2)
    ItemInfoWidget = self:CreateWidgetNew("WeaponItemDetails")
  elseif "Reward" == ItemType then
    ItemInfoWidget = self:CreateWidgetNew("RewardItemDetails")
  elseif "Pet" == ItemType then
    self.Switch_Show:SetActiveWidgetIndex(2)
    ItemInfoWidget = self:CreateWidgetNew("PetItemDetails")
  elseif "TreasureGroup" == ItemType then
    self.Text_Describe:SetVisibility(ESlateVisibility.Collapsed)
    if not self.Content.bGuide then
      self.Text_Describe:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self.Panel_Hold:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self.Switch_Show:SetActiveWidgetIndex(4)
      if self.Content.bActive then
        self.Text_Describe:SetText(GText("RLGroup_Active"))
      else
        self.Text_Describe:SetText(GText("RLGroup_InActive"))
      end
    else
      self.Panel_Hold:SetVisibility(ESlateVisibility.Collapsed)
    end
    ItemInfoWidget = self:CreateWidgetNew("DescribeDetails")
    ItemInfoWidget.Text_Describe:SetText(GText(DataMgr.TreasureGroup[ItemId].GroupEffectDesc))
    self.VerticalBox_Info:AddChild(ItemInfoWidget)
    return
  elseif "ExtractionTreasure" == ItemType then
    self.Panel_Hold:SetVisibility(ESlateVisibility.Collapsed)
    ItemInfoWidget = self:CreateWidgetNew("ExtractionTreasureDetails")
  elseif self.Parent then
    self.Parent:Close()
    return
  end
  if (not ("Resource" ~= ItemType and "CustomItem" ~= ItemType and "CustomScene" ~= ItemType and "IronTicket" ~= ItemType and ("Mod" ~= ItemType or self.Content.IsArmoryMod)) or "CharPartMesh" == ItemType or "Draft" == ItemType) and not self.Content.bNotShowAccess then
    self:SetAccessItem(ItemType, ItemId)
  else
    self.Panel_Method:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if ItemInfoWidget then
    self.ItemInfoWidget = ItemInfoWidget
    ItemInfoWidget.ParentWidget = self
    ItemInfoWidget:InitItemInfo(ItemType, ItemId, Uuid, self.Content)
    self.VerticalBox_Info:AddChild(ItemInfoWidget)
  end
end

function M:SetAccessItem(ItemType, ItemId)
  self.Method:ClearChildren(ItemType, ItemId)
  local ItemInfo = DataMgr[ItemType][ItemId]
  assert(ItemInfo, "不存在该物品：", ItemType, ItemId)
  self.Key_Controller_Method:SetVisibility(ESlateVisibility.Collapsed)
  self.Panel_Method:SetVisibility(ESlateVisibility.Collapsed)
  if ItemInfo.AccessKey then
    for _, Access in pairs(ItemInfo.AccessKey) do
      PageJumpUtils:GetItemAccess(self, ItemId, ItemType, Access, self.Content.UIName, self.JumpReturnCallBack)
    end
    PageJumpUtils:SortAccessItem(self.Method)
    if self.Method:GetChildrenCount() > 0 then
      self.Panel_Method:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      local CurMode = UIUtils.UtilsGetCurrentInputType()
      if CurMode == ECommonInputType.Gamepad and self:GetFirstJumpItem() then
        self.Key_Controller_Method:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      end
    end
  end
end

function M:IsHasChar(ItemId)
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    for _, v in pairs(Avatar.Chars) do
      if v.CharId == DataMgr.Resource[ItemId].UseParam then
        return true
      end
    end
  end
  return false
end

function M:InitButtonStyle()
  self.Panel_Extra:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.Panel_Button:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.Line:SetVisibility(UIConst.VisibilityOp.Collapsed)
end

function M:RealInitButtonEvent(Widget, ButtonClickCallBack, ButtonClickText, bNotCloseTips)
  local function CallBack()
    if not bNotCloseTips and self.ParentWidget then
      self.ParentWidget:CloseItemDetailsWidget(true)
    end
    ButtonClickCallBack()
  end
  
  self:InitButtonStyle()
  Widget:SetText(GText(ButtonClickText))
  Widget:UnBindEventOnClickedByObj(self)
  Widget:BindEventOnClicked(self, CallBack)
end

function M:InitButtonEvent(Content)
  if not Content or not Content.ButtonClickCallBack then
    return
  end
  self.Btn02_Mod:SetVisibility(ESlateVisibility.Visible)
  if Content.ButtonClickPadKey then
    self.Btn02PadKey = Content.ButtonClickPadKey
  end
  self.WS_Icon_R:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  if 1 == Content.ButtonIcon then
    self.WS_Icon_R:SetActiveWidgetIndex(0)
  elseif 2 == Content.ButtonIcon then
    self.WS_Icon_R:SetActiveWidgetIndex(1)
  elseif 3 == Content.ButtonIcon then
    self.WS_Icon_R:SetActiveWidgetIndex(2)
  else
    self.WS_Icon_R:SetVisibility(ESlateVisibility.Collapsed)
  end
  self.Btn02_Mod:SetGamePadImg(DataMgr.KeyboardText[self.Btn02PadKey].KeyText)
  self:RealInitButtonEvent(self.Btn02_Mod, Content.ButtonClickCallBack, Content.ButtonClickText, Content.bNotCloseTips)
end

function M:HideButtons()
  self.Panel_Extra:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.Panel_Button:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.Btn02_Mod:SetVisibility(ESlateVisibility.Collapsed)
  self.Btn01_Mod:SetVisibility(ESlateVisibility.Collapsed)
end

function M:InitButton01Event(Content)
  if not Content or not Content.ButtonClickCallBack then
    return
  end
  self.Btn01_Mod:SetVisibility(ESlateVisibility.Visible)
  if Content.ButtonClickPadKey then
    self.Btn01PadKey = Content.ButtonClickPadKey
  end
  self.WS_Icon_L:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  if 1 == Content.ButtonIcon then
    self.WS_Icon_L:SetActiveWidgetIndex(0)
  elseif 2 == Content.ButtonIcon then
    self.WS_Icon_L:SetActiveWidgetIndex(1)
  elseif 3 == Content.ButtonIcon then
    self.WS_Icon_L:SetActiveWidgetIndex(2)
  else
    self.WS_Icon_L:SetVisibility(ESlateVisibility.Collapsed)
  end
  self.Btn01_Mod:SetGamePadImg(DataMgr.KeyboardText[self.Btn01PadKey].KeyText)
  self:RealInitButtonEvent(self.Btn01_Mod, Content.ButtonClickCallBack, Content.ButtonClickText, Content.bNotCloseTips)
end

function M:InitLockedEvent(Content)
  if not Content or not Content.LockedButtonClickCallBack then
    return
  end
  if Content.LockPadKey then
    self.LockPadKey = Content.LockPadKey
  end
  self.bShowLock = true
  self.Btn_Locked:SetVisibility(ESlateVisibility.Visible)
  self.Switcher_Lock:SetActiveWidgetIndex(1)
  self.bLocked = false
  self.Btn_Locked:UnBindEventOnReleased(self, self._BtnLockedReleased)
  self.Btn_Locked:UnBindEventOnPressed(self, self._BtnLockedPressed)
  self.Btn_Locked:BindEventOnPressed(self, self._BtnLockedPressed)
  self.Btn_Locked:BindEventOnReleased(self, self._BtnLockedReleased, Content)
end

function M:_BtnLockedPressed()
  self:OnMouseButtonDown()
end

function M:_BtnLockedReleased(Content)
  local function SetLock(bLock)
    self.bLocked = bLock
    
    if self.bLocked then
      self.Switcher_Lock:SetActiveWidgetIndex(0)
    else
      self.Switcher_Lock:SetActiveWidgetIndex(1)
    end
  end
  
  local bWaitRPCRet = Content.bWaitRPCRet
  if Content and Content.LockedButtonClickCallBack then
    Content.LockedButtonClickCallBack(SetLock)
  end
  if bWaitRPCRet then
    return
  end
  SetLock(not self.bLocked)
end

function M:SetConflictLine(bShow, Text, ColorNumber)
  if bShow then
    self.Line:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.Line.Text_Level:SetText(GText(Text))
    self.Line.Text_Max:SetText(GText(Text))
    self.Line.Switch_Text:SetActiveWidgetIndex(0)
    if 1 == ColorNumber then
      self.Line.Text_Level:SetColorAndOpacity(self.Line.Text_Warn)
    elseif 2 == ColorNumber then
      self.Line.Text_Level:SetColorAndOpacity(self.Line.Text_Normal)
    else
      self.Line.Switch_Text:SetActiveWidgetIndex(2)
    end
  else
    self.Line:SetVisibility(ESlateVisibility.Collapsed)
  end
end

function M:GetFirstJumpItem()
  local Items = self.Method:GetAllChildren():ToTable()
  local Item
  for k, v in pairs(Items) do
    if not v.IsText then
      Item = v
      break
    end
  end
  return Item
end

function M:FocusJumpItem()
  local Item = self:GetFirstJumpItem()
  if Item then
    self:LimitJumpItemNavigation()
    local GameInputSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
    GameInputSubsystem:SetShowFocusedWidget(nil)
    Item.Btn_Click:SetFocus()
  end
end

function M:LimitJumpItemNavigation()
  local Buttons = {}
  local Children = self.Method and self.Method.GetAllChildren and self.Method:GetAllChildren()
  if not Children or not Children.ToTable then
    return
  end
  for _, Item in pairs(Children:ToTable()) do
    if Item and not Item.IsText and IsValid(Item.Btn_Click) then
      Buttons[#Buttons + 1] = Item.Btn_Click
    end
  end
  local Index = 1
  while Buttons[Index] do
    local Button = Buttons[Index]
    Button:SetNavigationRuleBase(UE4.EUINavigation.Left, UE4.EUINavigationRule.Stop)
    Button:SetNavigationRuleBase(UE4.EUINavigation.Right, UE4.EUINavigationRule.Stop)
    if Buttons[Index - 1] then
      Button:SetNavigationRuleExplicit(UE4.EUINavigation.Up, Buttons[Index - 1])
    else
      Button:SetNavigationRuleBase(UE4.EUINavigation.Up, UE4.EUINavigationRule.Stop)
    end
    if Buttons[Index + 1] then
      Button:SetNavigationRuleExplicit(UE4.EUINavigation.Down, Buttons[Index + 1])
    else
      Button:SetNavigationRuleBase(UE4.EUINavigation.Down, UE4.EUINavigationRule.Stop)
    end
    Index = Index + 1
  end
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  local IsEventHandled = false
  if self.KeyDownEvent then
    local Reply
    Reply, IsEventHandled = self.KeyDownEvent.Callback(self.KeyDownEvent.Obj, MyGeometry, InKeyEvent, self.KeyDownEvent.Params)
    if IsEventHandled then
      return Reply
    end
  end
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    IsEventHandled = self:OnGamePadDown(InKeyName)
  else
  end
  if IsEventHandled then
    return UE4.UWidgetBlueprintLibrary.Handled()
  else
    return UE4.UWidgetBlueprintLibrary.UnHandled()
  end
end

function M:NotifyAccessFocusChanged(bFocused)
  local Handler = self.AccessFocusChangedEvent
  if not Handler or not Handler.Callback then
    return
  end
  if Handler.Obj and not IsValid(Handler.Obj) then
    self.AccessFocusChangedEvent = nil
    return
  end
  Handler.Callback(Handler.Obj, true == bFocused)
end

function M:TryGoToFirstItem()
  local Item = self:GetFirstJumpItem()
  if Item then
    self.bFocusItem = true
    self:FocusJumpItem()
    self:NotifyAccessFocusChanged(true)
    return true
  end
  return false
end

function M:OnGamePadDown(InKeyName)
  local IsEventHandled = self.HandleKeyDown
  if self.bFocusItem and InKeyName ~= UIConst.GamePadKey.FaceButtonRight then
    return true
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonRight then
    if self.OverrideDetailsBackEvent then
      self.OverrideDetailsBackEvent(self.OverrideDetailsBackObj)
    elseif self.bFocusItem then
      self.bFocusItem = false
      self:NotifyAccessFocusChanged(false)
      self:SetFocus()
    elseif self.ParentWidget then
      self.ParentWidget:CloseItemDetailsWidget(true)
      local RootWidget = self.ParentWidget.ParentWidget
      if RootWidget and RootWidget.bIsFocusable then
        RootWidget:SetFocus()
      end
    end
  elseif InKeyName == UIConst.GamePadKey.SpecialLeft then
    self:TryGoToFirstItem()
  elseif InKeyName == self.LockPadKey then
    self:_BtnLockedPressed()
    self:_BtnLockedReleased(self.Content)
  elseif InKeyName == self.Btn02PadKey then
    self.Btn02_Mod:OnBtnClicked()
  elseif InKeyName == self.Btn01PadKey then
    self.Btn01_Mod:OnBtnClicked()
  end
  return IsEventHandled
end

function M:OnAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InAnalogInputEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if InKeyName == UIConst.GamePadKey.RightAnalogY then
    local DeltaOffset = -1 * UKismetInputLibrary.GetAnalogValue(InAnalogInputEvent) * 5
    local CurrentOffset = self.EMScrollBox_1:GetScrollOffset()
    local NextOffset = math.clamp(CurrentOffset + DeltaOffset, 0, self.EMScrollBox_1:GetScrollOffsetOfEnd())
    self.EMScrollBox_1:SetScrollOffset(NextOffset)
  end
  if self.HandleKeyDown then
    return UE4.UWidgetBlueprintLibrary.Handled()
  else
    return UE4.UWidgetBlueprintLibrary.UnHandled()
  end
end

function M:SetCallbacks(Callbacks)
  self.CallObj = Callbacks.CallObj
  self.OnMouseButtonDownCallback = Callbacks.OnMouseButtonDownCallback
end

function M:OnMouseButtonDown(MyGeometry, MouseEvent)
  if self.OnMouseButtonDownCallback then
    self.OnMouseButtonDownCallback(self.CallObj, MyGeometry, MouseEvent)
  end
  return Handled
end

function M:OnMouseButtonUp(MyGeometry, MouseEvent)
  return Handled
end

function M:OnMouseMove(MyGeometry, MouseEvent)
  return Handled
end

function M:OnMouseWheel(MyGeometry, MouseEvent)
  return Handled
end

function M:OnMouseButtonDoubleClick(MyGeometry, MouseEvent)
  return Handled
end

function M:OnMouseEnter(MyGeometry, MouseEvent)
  if self.Content.bIsHoverState and self.Parent and UIUtils.UtilsGetCurrentInputType() ~= ECommonInputType.Gamepad then
    self.Parent:Close()
  end
end

function M:OnUpdateUIStyleByInputTypeChange(CurInputDevice, CurGamepadName)
  local bHoverState = self.Content and not self.Content.bIsHoverState
  if CurInputDevice == UE4.ECommonInputType.Gamepad and bHoverState then
    if self.bShowLock then
      self.Panel_Controller_Lock:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
    if self.Content and not self.Content.bHideGamePad then
      self.Panel_Controller:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
    if self:GetFirstJumpItem() then
      self.Key_Controller_Method:SetVisibility(ESlateVisibility.Visible)
    end
    self:InitGamepadView(CurGamepadName)
    self.Key_Confirm:SetVisibility(ESlateVisibility.Collapsed)
  elseif CurInputDevice == UE4.ECommonInputType.MouseAndKeyboard then
    self.Panel_Controller_Lock:SetVisibility(ESlateVisibility.Collapsed)
    self.Panel_Controller:SetVisibility(ESlateVisibility.Collapsed)
    self.Key_Controller_Method:SetVisibility(ESlateVisibility.Collapsed)
  elseif CurInputDevice == UE4.ECommonInputType.Gamepad and self.Content and self.Content.ConfirmDesc then
    self.Key_Confirm:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgLongPath = UIUtils.UtilsGetKeyIconPathInGamepad("A", CurGamepadName)
        }
      },
      Desc = GText(self.Content.ConfirmDesc)
    })
    if self.Content and not self.Content.bHideGamePad then
      self.Panel_Controller:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
    self.Key_Back:SetVisibility(ESlateVisibility.Collapsed)
    self.Key_Confirm:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

function M:InitGamepadView(CurGamepadName)
  self.Key_Back:CreateCommonKey({
    KeyInfoList = {
      {
        Type = "Img",
        ImgLongPath = UIUtils.UtilsGetKeyIconPathInGamepad("B", CurGamepadName)
      }
    },
    Desc = GText("UI_Tips_Close")
  })
  self.Key_Lock:CreateCommonKey({
    KeyInfoList = {
      {
        Type = "Img",
        ImgShortPath = DataMgr.KeyboardText[self.LockPadKey or UIConst.GamePadKey.SpecialRight].KeyText
      }
    }
  })
  self.Key_Controller_Method:CreateCommonKey({
    KeyInfoList = {
      {
        Type = "Img",
        ImgShortPath = DataMgr.KeyboardText[UIConst.GamePadKey.SpecialLeft].KeyText
      }
    }
  })
end

function M:OnAddedToFocusPath(InFocusEvent)
  if self.OnAddedToFocusPathEvent and type(self.OnAddedToFocusPathEvent) == "table" then
    self.OnAddedToFocusPathEvent.Callback(self.OnAddedToFocusPathEvent.Obj, self.OnAddedToFocusPathEvent.Params)
  end
end

function M:OnRemovedFromFocusPath(InFocusEvent)
  if self.OnRemovedFromFocusPathEvent and type(self.OnRemovedFromFocusPathEvent) == "table" then
    self.OnRemovedFromFocusPathEvent.Callback(self.OnRemovedFromFocusPathEvent.Obj, self.OnRemovedFromFocusPathEvent.Params)
  end
end

function M:PlayInAnim()
  self:StopAnimation(self.Out)
  self:PlayAnimation(self.In)
end

function M:PlayOutAnim()
  self:StopAnimation(self.In)
  self:PlayAnimation(self.Out)
end

return M
