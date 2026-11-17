require("UnLua")
local Tips = require("BluePrints.UI.WBP.DNASeasonEquip.DNASeasonEquipTips")
local EquipItem = require("BluePrints.UI.WBP.DNASeasonEquip.DNASeasonEquipItem")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local ErrorCode = require("BluePrints.Client.ErrorCode")
local CommonConst = require("CommonConst")
local M = Class({
  "BluePrints.UI.BP_UIState_C"
})
local MOUSE_WHEEL_SCROLL_STEP = 32

local function Show(Widget, bShow)
  if IsValid(Widget) then
    Widget:SetVisibility(bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
end

local function ListContent(Info)
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  Content.Info = Info
  return Content
end

local function SetText(Widget, Text)
  if IsValid(Widget) then
    Widget:SetText(Text or "")
  end
end

function M:SetFavoriteVisual(bFavorite)
  if IsValid(self.Switcher_Lock) then
    self.Switcher_Lock:SetActiveWidgetIndex(bFavorite and 0 or 1)
  end
  if self.ViewModel then
    self.ViewModel.IsFavorite = true == bFavorite
  end
end

function M:SyncFavoriteState()
  local ViewModel = self.ViewModel
  if not ViewModel then
    return
  end
  local Avatar = self.Content and self.Content.Avatar or GWorld:GetAvatar()
  local bFavorite = Tips.IsFavorite(Avatar, ViewModel.ItemUid)
  if nil ~= bFavorite and bFavorite ~= (ViewModel.IsFavorite == true) then
    self:SetFavoriteVisual(bFavorite)
  end
end

function M:SetFavoriteRequestPending(bPending)
  self.bFavoriteRequestPending = true == bPending
  if IsValid(self.Btn_Locked) and self.Btn_Locked.ForbidBtn then
    self.Btn_Locked:ForbidBtn(self.bFavoriteRequestPending)
  end
end

function M:GetFavoriteTarget()
  local Content = self.Content
  local Avatar = Content and Content.Avatar or GWorld:GetAvatar()
  local ItemUid = self.ViewModel and self.ViewModel.ItemUid
  if Avatar and nil ~= ItemUid and type(Avatar.DNASeasonEquipSetFavorite) == "function" then
    return Avatar, ItemUid
  end
  return nil, nil
end

function M:IsHoverTips()
  return self.Content and self.Content.bIsHoverState
end

function M:IsLockHidden()
  return self.Content ~= nil and self.Content.bHideLock == true
end

function M:IsFixedBagTips()
  local Content = self.Content
  return Content and Content.bFixedBagTips == true and IsValid(Content.BagView)
end

function M:RefreshFixedBagPresentation()
  local BagView = self:IsFixedBagTips() and self.Content.BagView or nil
  local Presentation = IsValid(BagView) and BagView.GetFixedTipsPresentation and BagView:GetFixedTipsPresentation(self) or nil
  self:SetFixedBagOperationPresentation(Presentation)
end

function M:RefreshFixedBagKeyPrompts(Presentation)
  local bKeyboardHover = not self.bComparisonHost and self:IsHoverTips() and UIUtils.UtilsGetCurrentInputType() == ECommonInputType.MouseAndKeyboard
  local OperationText = Presentation and Presentation.OperationText or nil
  local bShowOperation = bKeyboardHover and nil ~= OperationText and "" ~= OperationText
  local Avatar, ItemUid = self:GetFavoriteTarget()
  local bShowLock = not self:IsLockHidden() and bKeyboardHover and nil ~= Avatar and nil ~= ItemUid and not self.bFavoriteRequestPending
  local bShowSwitch = bKeyboardHover and self.EnableComparisonSwitcher == true
  Show(self.Panel_Key, bShowOperation or bShowLock or bShowSwitch)
  local Prompts = {
    {
      Widget = self.WBP_Com_KeyTextDesc_1,
      bShow = bShowOperation,
      Key = "RightMouseButton",
      Desc = OperationText
    },
    {
      Widget = self.WBP_Com_KeyTextDesc_2,
      bShow = bShowLock,
      Key = "SpaceBar",
      Desc = GText("UI_DNASeasonEquip_Lock")
    },
    {
      Widget = self.WBP_Com_KeyTextDesc_3,
      bShow = bShowSwitch,
      Key = "LeftAlt",
      Desc = GText("UI_DNASeasonEquip_SwitchTip")
    }
  }
  for _, Prompt in ipairs(Prompts) do
    Show(Prompt.Widget, Prompt.bShow)
    if Prompt.bShow and Prompt.Widget and Prompt.Widget.CreateCommonKey then
      Prompt.Widget:CreateCommonKey({
        KeyInfoList = {
          {
            Type = "Text",
            ImgShortPath = Prompt.Key
          }
        },
        Desc = Prompt.Desc
      })
    end
  end
end

function M:SetFixedBagOperationPresentation(Presentation)
  local OperationText = Presentation and Presentation.OperationText or nil
  local bShowOperation = nil ~= OperationText and "" ~= OperationText
  self.bShowOperationText = bShowOperation
  if IsValid(self.Btn01_Mod) then
    if bShowOperation then
      self.Btn01_Mod:SetText(OperationText)
    end
    self.Btn01_Mod:SetGamepadIconVisibility(bShowOperation)
  end
  Show(self.Panel_Extra, Presentation and Presentation.bGamepad == true and bShowOperation)
  self:RefreshFixedBagKeyPrompts(Presentation)
end

function M:RefreshNameRarity(RarityId)
  local FrameRarity = EquipItem.GetItemFrameRarity(RarityId) or 1
  local LineTexture = self["Img_Line_" .. FrameRarity] or self.Img_Line_0
  if IsValid(self.OutLine_Quality) and LineTexture then
    self.OutLine_Quality:SetBrushFromTexture(LineTexture)
    self.OutLine_Quality:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
  local FontMaterial = self.Text_ItemName and self.Text_ItemName:GetDynamicFontMaterial()
  local Texture = self["Img_Text_" .. FrameRarity] or self.Img_Text_0
  if FontMaterial and Texture then
    FontMaterial:SetTextureParameterValue("IconTex", Texture)
  end
end

function M:RefreshNeedPanel(ViewModel)
  local NeedText = ViewModel.NeedText or ""
  local CostText = ViewModel.CostText or ""
  local CostIcon = ViewModel.CostIcon or ""
  SetText(self.Text_Need, NeedText)
  Show(self.Text_Need, "" ~= NeedText)
  SetText(self.Text_Cost, CostText)
  if IsValid(self.ItemIcon) then
    Show(self.ItemIcon, "" ~= CostIcon)
    if "" ~= CostIcon then
      self.ItemIcon.Icon = CostIcon
      if self.ItemIcon.SetIcon then
        self.ItemIcon:SetIcon()
      end
    end
  end
  Show(self.Panel_Need, "" ~= NeedText or "" ~= CostText or "" ~= CostIcon)
end

function M:Initialize(Initializer)
  M.Super.Initialize(self, Initializer)
  self.ViewModel = nil
  self.bFavoriteRequestPending = false
  self.EnableComparisonSwitcher = false
  self.ComparisonIndex = 1
  self.bComparisonDPadUpTriggered = false
end

function M:Construct()
  M.Super.Construct(self)
  self.bIsFocusable = true
  self.SizeBox.Slot:SetVerticalAlignment(EVerticalAlignment.VAlign_Top)
  self:SetVisibility(UIConst.VisibilityOp.Visible)
  self.Panel_Detail:SetVisibility(UIConst.VisibilityOp.Visible)
  self.EMScrollBox_1:SetVisibility(UIConst.VisibilityOp.Visible)
  self.EMScrollBox_1:SetAllowOverscroll(false)
  self.EMScrollBox_1:SetControlScrollbarInside(false)
  self.EMScrollBox_1:SetScrollBarVisibility(UIConst.VisibilityOp.Visible)
  self.EMScrollBox_1:SetScrollbarThickness(FVector2D(9, 9))
  self.EMScrollBox_1:SetScrollbarPadding(FMargin(2))
  self:PlayInAnim()
  if IsValid(self.Btn_Locked) and self.Btn_Locked.BindEventOnClicked then
    if self.Btn_Locked.UnBindEventOnClickedByObj then
      self.Btn_Locked:UnBindEventOnClickedByObj(self)
    end
    self.Btn_Locked:BindEventOnClicked(self, self.OnToggleFavorite)
  end
  if IsValid(self.Btn01_Mod) and self.Btn01_Mod.BindEventOnClicked then
    Show(self.Btn01_Mod, true)
    self.Btn01_Mod:SetDefaultGamePadImg(UIConst.GamePadImgKey.FaceButtonBottom)
  end
  Show(self.Panel_Controller, false)
end

function M:Destruct()
  self:ClearComparison()
  if IsValid(self.Btn_Locked) and self.Btn_Locked.UnBindEventOnClickedByObj then
    self.Btn_Locked:UnBindEventOnClickedByObj(self)
  end
  M.Super.Destruct(self)
end

function M:RefreshScrollLayout()
  if not IsValid(self.EMScrollBox_1) then
    return
  end
  self:ForceLayoutPrepass()
  local bCanScroll = UIUtils.CheckScrollBoxCanScroll(self.EMScrollBox_1)
  self.EMScrollBox_1:SetScrollBarVisibility(bCanScroll and UIConst.VisibilityOp.Visible or UIConst.VisibilityOp.Collapsed)
end

function M:Refresh(ItemUid, Avatar)
  Avatar = Avatar or GWorld:GetAvatar()
  local ViewModel, Reason = Tips.Build(Avatar, ItemUid)
  if not ViewModel then
    DebugPrint(WarningTag, "DNASeasonEquipTips refresh failed", tostring(Reason), tostring(ItemUid))
    return false
  end
  self.ViewModel = ViewModel
  self.Text_ItemName:SetText(ViewModel.Name)
  self:RefreshNameRarity(ViewModel.RarityId)
  self.Text_ItemDescribe:SetText(ViewModel.SeasonText)
  self.Text_Strength:SetText(ViewModel.PowerText)
  Show(self.Panel_Describe, ViewModel.SeasonText ~= "")
  local Avatar, FavoriteItemUid = self:GetFavoriteTarget()
  Show(self.VBox_Lock, not self:IsLockHidden() and nil ~= Avatar and nil ~= FavoriteItemUid)
  self:SetFavoriteVisual(ViewModel.IsFavorite)
  if not self.bFavoriteRequestPending then
    self:SetFavoriteRequestPending(false)
  end
  Show(self.Panel_Primordial, #ViewModel.AncientRows > 0)
  Show(self.Panel_SeasonForge, ViewModel.MasterworkLevel > 0)
  if ViewModel.MasterworkLevel > 0 then
    self.Text_SeasonForge:SetText(ViewModel.MasterworkText)
  end
  Show(self.Line, "" ~= ViewModel.LocationText)
  if "" ~= ViewModel.LocationText and self.Line then
    SetText(self.Line.Text, ViewModel.LocationText)
  else
    SetText(self.Line and self.Line.Text, "")
  end
  self.List_Primordial:ClearListItems()
  for _, Row in ipairs(ViewModel.AncientRows) do
    self.List_Primordial:AddItem(ListContent(Row))
  end
  self.WBP_Com_Tips_Equipment:Init(ViewModel)
  self:RefreshNeedPanel(ViewModel)
  self:RefreshFixedBagPresentation()
  self.EMScrollBox_1:SetScrollOffset(0)
  self:AddTimer(0.01, self.RefreshScrollLayout, false, 0, "RefreshSeasonTipsScrollLayout")
  return true
end

local function GetComparisonUid(Content, Avatar, ComparisonIndex, PreferredSlotIndex)
  local Info = Content and Content.SeasonBagSlot
  local ContainerType = Info and Info.ContainerType
  if ContainerType ~= CommonConst.DNASeasonItemContainerType.Bag and ContainerType ~= CommonConst.DNASeasonItemContainerType.Stash or not Info.EquipSlotType then
    return nil
  end
  local Module = Avatar and Avatar.DNASeason and Avatar.DNASeason.DNASeasonItemModule
  local Container = Module and Module:GetContainer(CommonConst.DNASeasonItemContainerType.Equip, 0)
  local ComparisonItems = {}
  for _, Slot in ipairs(CommonConst.DNASeasonEquipRule[Info.EquipSlotType] or {}) do
    local Uid = Container and Container:GetItemSlot(Slot)
    if Uid and "" ~= Uid and Uid ~= Info.ItemUid and Module:GetDNASeasonEquip(Uid) then
      ComparisonItems[#ComparisonItems + 1] = {ItemUid = Uid, SlotIndex = Slot}
    end
  end
  local Count = #ComparisonItems
  if 0 == Count then
    return nil, false
  end
  if nil ~= PreferredSlotIndex then
    local bFoundPreferredSlot = false
    for Index, Comparison in ipairs(ComparisonItems) do
      if Comparison.SlotIndex == PreferredSlotIndex then
        ComparisonIndex = Index
        bFoundPreferredSlot = true
        break
      end
    end
    if not bFoundPreferredSlot then
      ComparisonIndex = 1
    end
  end
  ComparisonIndex = ((ComparisonIndex or 1) - 1) % Count + 1
  local Comparison = ComparisonItems[ComparisonIndex]
  return Comparison.ItemUid, Count > 1, ComparisonIndex, Comparison.SlotIndex
end

function M:ClearComparison()
  if self:IsFixedBagTips() then
    local BagView = self.Content.BagView
    if not self.bComparisonHost and BagView.ClearBagTipsComparison then
      BagView:ClearBagTipsComparison(self)
    end
    self.ComparisonBox, self.ComparisonTips = nil, nil
    return
  end
  if IsValid(self.ComparisonBox) then
    self.ComparisonBox:RemoveFromParent()
  end
  self.ComparisonBox, self.ComparisonTips = nil, nil
  self.bComparisonHost = false
end

function M:BuildFixedComparisonContent(ComparisonUid)
  local Content = self.Content
  if not Content or not ComparisonUid then
    return nil
  end
  return {
    Uuid = ComparisonUid,
    DNASeasonItemUid = ComparisonUid,
    Avatar = Content.Avatar,
    SeasonBagSlot = Content.SeasonBagSlot,
    ParentWidget = Content.ParentWidget,
    bNotShowAccess = true,
    bFixedBagTips = true,
    bIsHoverState = Content.bIsHoverState,
    BagView = Content.BagView,
    BagTipsType = Content.BagTipsType,
    SourceItemWidget = Content.SourceItemWidget,
    bComparisonHost = true,
    bSkipComparison = true,
    EnableComparisonSwitcher = self.EnableComparisonSwitcher
  }
end

function M:RefreshFixedComparison(ComparisonUid)
  local Content = self.Content
  local BagView = Content and Content.BagView
  local ComparisonContent = self:BuildFixedComparisonContent(ComparisonUid)
  if not IsValid(BagView) or not ComparisonContent then
    return false
  end
  local ComparisonTips = BagView:CreateBagTipsComparison(Content.BagTipsType, self)
  if not IsValid(ComparisonTips) then
    return false
  end
  if ComparisonTips:RefreshItemInfo(ComparisonContent) then
    return true
  end
  BagView:ClearBagTipsComparison(self)
  return false
end

function M:RefreshItemInfo(Content)
  self:ClearComparison()
  self.Content = Content
  self.bComparisonHost = Content and Content.bComparisonHost == true
  local ItemUid = Content and (Content.DNASeasonItemUid or Content.ItemUid or Content.Uuid)
  local Avatar = Content and Content.Avatar or GWorld:GetAvatar()
  self.ComparisonHost = Content and Content.ComparisonHost
  local ComparisonUid, bEnableComparisonSwitcher, ComparisonIndex, ComparisonSlotIndex
  if Content and Content.bSkipComparison then
    self.EnableComparisonSwitcher = true == Content.EnableComparisonSwitcher
  else
    if self.ComparisonSourceItemUid ~= ItemUid then
      self.ComparisonIndex = 1
    end
    self.ComparisonSourceItemUid = ItemUid
    self.ComparisonSourceContent = Content
    local BagView = Content and Content.BagView
    local PreferredSlotIndex = BagView and BagView.GetComparisonSlotIndex and BagView:GetComparisonSlotIndex() or nil
    ComparisonUid, bEnableComparisonSwitcher, ComparisonIndex, ComparisonSlotIndex = GetComparisonUid(Content, Avatar, self.ComparisonIndex, PreferredSlotIndex)
    self.EnableComparisonSwitcher = true == bEnableComparisonSwitcher
    self.ComparisonIndex = ComparisonIndex or 1
  end
  if not self:Refresh(ItemUid, Avatar) then
    return false
  end
  if self:IsFixedBagTips() then
    local BagView = Content.BagView
    if not ComparisonUid then
      BagView:SetComparisonSlotIndex(nil)
      BagView:ClearBagTipsComparison(self)
      return true
    end
    if self:RefreshFixedComparison(ComparisonUid) then
      BagView:SetComparisonSlotIndex(ComparisonSlotIndex)
    else
      BagView:SetComparisonSlotIndex(nil)
    end
    return true
  end
  local Row = IsValid(self.SizeBox) and self.SizeBox:GetParent()
  if ComparisonUid and IsValid(Row) then
    local Comparison = UIManager(self):CreateWidget(EquipItem.AssetPaths.Tips)
    if IsValid(Comparison) then
      local Box = NewObject(UE4.USizeBox, self)
      Box:SetWidthOverride(380)
      local Slot = Row:AddChildToHorizontalBox(Box)
      Slot:SetVerticalAlignment(EVerticalAlignment.VAlign_Top)
      Box:AddChild(Comparison)
      self.ComparisonBox, self.ComparisonTips = Box, Comparison
      self.Content = {Avatar = Avatar}
      self.bComparisonHost = true
      if not self:Refresh(ComparisonUid, Avatar) or not Comparison:RefreshItemInfo({
        Avatar = Avatar,
        DNASeasonItemUid = ItemUid,
        SeasonBagSlot = Content.SeasonBagSlot,
        ParentWidget = Content.ParentWidget,
        bIsHoverState = Content.bIsHoverState,
        bSkipComparison = true,
        EnableComparisonSwitcher = self.EnableComparisonSwitcher,
        ComparisonHost = self
      }) then
        self:ClearComparison()
        self.Content = Content
        self:Refresh(ItemUid, Avatar)
      elseif Comparison.SetKeyboardFocus then
        Comparison:SetKeyboardFocus()
      end
    end
  end
  return true
end

function M:SwitchComparison()
  if self:IsFixedBagTips() then
    if self.bComparisonHost or not self.ComparisonSourceContent then
      return false
    end
    local Content = self.ComparisonSourceContent
    local Avatar = Content and Content.Avatar or GWorld:GetAvatar()
    local BagView = Content and Content.BagView
    local PreferredSlotIndex = BagView and BagView.GetComparisonSlotIndex and BagView:GetComparisonSlotIndex() or nil
    local _, bEnableComparisonSwitcher, ComparisonIndex = GetComparisonUid(Content, Avatar, self.ComparisonIndex, PreferredSlotIndex)
    if not bEnableComparisonSwitcher then
      return false
    end
    local ComparisonUid, _, NextComparisonIndex, ComparisonSlotIndex = GetComparisonUid(Content, Avatar, ComparisonIndex + 1)
    if not ComparisonUid then
      return false
    end
    if not self:RefreshFixedComparison(ComparisonUid) then
      return false
    end
    self.ComparisonIndex = NextComparisonIndex
    if BagView and BagView.SetComparisonSlotIndex then
      BagView:SetComparisonSlotIndex(ComparisonSlotIndex)
    end
    return true
  end
  local ComparisonHost = self.ComparisonHost or self.bComparisonHost and self or nil
  if not IsValid(ComparisonHost) or not ComparisonHost.ComparisonSourceContent then
    return false
  end
  local Content = ComparisonHost.ComparisonSourceContent
  local Avatar = Content and Content.Avatar or GWorld:GetAvatar()
  local BagView = Content and Content.BagView
  local PreferredSlotIndex = BagView and BagView:GetComparisonSlotIndex() or nil
  local _, bEnableComparisonSwitcher, ComparisonIndex = GetComparisonUid(Content, Avatar, ComparisonHost.ComparisonIndex, PreferredSlotIndex)
  if not bEnableComparisonSwitcher then
    return false
  end
  local ComparisonUid, _, NextComparisonIndex, ComparisonSlotIndex = GetComparisonUid(Content, Avatar, ComparisonIndex + 1)
  if not ComparisonUid or not ComparisonHost:Refresh(ComparisonUid, Avatar) then
    return false
  end
  ComparisonHost.ComparisonIndex = NextComparisonIndex
  if BagView then
    BagView:SetComparisonSlotIndex(ComparisonSlotIndex)
  end
  return true
end

function M:OnToggleFavorite()
  if self:IsLockHidden() then
    return
  end
  if self.bFavoriteRequestPending or not self.ViewModel then
    return
  end
  local Avatar, ItemUid = self:GetFavoriteTarget()
  if not Avatar or nil == ItemUid then
    return
  end
  local bTargetFavorite = self.ViewModel.IsFavorite ~= true
  self:SetFavoriteRequestPending(true)
  Avatar:DNASeasonEquipSetFavorite(function(Ret)
    if not IsValid(self) then
      return
    end
    self:SetFavoriteRequestPending(false)
    if not self.ViewModel or self.ViewModel.ItemUid ~= ItemUid then
      return
    end
    if Ret == ErrorCode.RET_SUCCESS then
      self:SetFavoriteVisual(bTargetFavorite)
    end
  end, ItemUid, bTargetFavorite)
end

function M:OnMouseButtonDown(MyGeometry, MouseEvent)
  return UWidgetBlueprintLibrary.Handled()
end

function M:OnMouseButtonUp(MyGeometry, MouseEvent)
  return UWidgetBlueprintLibrary.Handled()
end

function M:OnMouseButtonDoubleClick(MyGeometry, MouseEvent)
  return UWidgetBlueprintLibrary.Handled()
end

function M:OnMouseWheel(MyGeometry, MouseEvent)
  return UWidgetBlueprintLibrary.Handled()
end

function M:HandleScrollMouseWheel(MouseEvent)
  if not UIUtils.CheckScrollBoxCanScroll(self.EMScrollBox_1) then
    return false
  end
  local WheelDelta = UE4.UKismetInputLibrary.PointerEvent_GetWheelDelta(MouseEvent)
  if not WheelDelta or 0 == WheelDelta then
    return false
  end
  local CurrentOffset = self.EMScrollBox_1:GetScrollOffset()
  self.EMScrollBox_1:SetScrollOffset(math.clamp(CurrentOffset - WheelDelta * MOUSE_WHEEL_SCROLL_STEP, 0, self.EMScrollBox_1:GetScrollOffsetOfEnd()))
  return true
end

function M:HandleScrollAnalog(InAnalogInputEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InAnalogInputEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if InKeyName ~= UIConst.GamePadKey.RightAnalogY or not UIUtils.CheckScrollBoxCanScroll(self.EMScrollBox_1) then
    return false
  end
  UIUtils.ScrollBoxByGamepad(self.EMScrollBox_1, InAnalogInputEvent)
  return true
end

function M:PlayInAnim()
  if IsValid(self.In) then
    self:PlayAnimation(self.In)
  end
end

function M:PlayOutAnim()
  if IsValid(self.Out) then
    self:PlayAnimation(self.Out)
  end
end

function M:InitButtonEvent()
end

function M:InitButton01Event()
end

function M:InitLockedEvent()
end

function M:HideButtons()
end

return M
