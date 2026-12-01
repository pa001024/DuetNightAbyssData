require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local CraftFeedback = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCraftFeedback")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local SeasonBagListUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagListUI")
local RecycleInput = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagRecycleInput")
local EquipItem = require("BluePrints.UI.WBP.DNASeasonEquip.DNASeasonEquipItem")
local DNASeasonActivityBackdrop = require("BluePrints.UI.WBP.Season.Common.DNASeasonActivityBackdrop")
local DNASeasonUtils = require("Utils.DNASeasonUtils")
local pairs, ipairs = pairs, _ENV.ipairs
local M = Class("BluePrints.UI.BP_UIState_C")
local PageOpenSoundEvent = "event:/ui/armory/open"
local PageOpenSoundKey = "SeasonBagOpen"
local BackpackTabClickSoundEvent = "event:/ui/common/click_btn_sort_tab"
local CraftStashClickSoundEvent = "event:/ui/activity/confirm_click"
local WeaponReplaceSoundEvent = "event:/ui/common/weapon_replace"
local LeftPanelSoundEvent = "event:/ui/activity/1_8_sub_panel_show"
local LeftPanelSoundKey = "SeasonBagLeftPanel"
local BagTipsConfigs = {
  [SeasonBagCommon.BagTipsType.Backpack] = {PartName = "Backpack"},
  [SeasonBagCommon.BagTipsType.Equipping] = {PartName = "Equipping"},
  [SeasonBagCommon.BagTipsType.EquipmentPanel] = {
    PartName = "EquipmentPanel"
  },
  [SeasonBagCommon.BagTipsType.CraftStash] = {
    ItemTipsPlacement = EMenuPlacement.MenuPlacement_MenuRight
  }
}

function M:ShowOperationSuccessToast(Text)
  local Manager = UIManager(self)
  if Text and Manager and Manager.ShowUITip then
    Manager:ShowUITip("CommonToastMain", Text, 1.5)
  end
end

function M:ShowCraftOperationSuccess(Operation)
  self:ShowOperationSuccessToast(CraftFeedback.GetSuccessText(Operation))
end

function M:ShowSortOperationSuccess(SortRule)
  self:ShowOperationSuccessToast(CraftFeedback.GetSortSuccessText(SortRule))
end

function M:Initialize(Initializer)
  self.OwnerPanel, self.Options, self.Parts, self.Bindings = nil, {}, {}, {}
  self.TopTab, self.OnCloseCallback, self.bClosing, self.bAttached = nil, nil, false, false
  self.ShownLeftPanel, self.ShownRightPanel = nil, nil
  self.ActiveBagTips, self.BagTipsCache = nil, {}
  self.ComparisonSlotIndex = nil
  self.bGamepadBagTipsEnabled, self.BagTipsFocusItem = false, nil
  self.bPageOpenSoundPlaying = false
  self.bLeftPanelSoundPlaying = false
end

function M:SetComparisonSlotIndex(SlotIndex)
  self.ComparisonSlotIndex = SlotIndex
end

function M:GetComparisonSlotIndex()
  return self.ComparisonSlotIndex
end

function M:Init(OwnerPanel, Options)
  self:DetachController()
  self.OwnerPanel, self.Options = OwnerPanel, Options or {}
  self.InitFailureReason = nil
  self.OnCloseCallback, self.bClosing = self.Options.OnClose, false
  local Ready, Reason = SeasonBagController:Init()
  if not Ready then
    return false, Reason
  end
  SeasonBagController:ConfigureView(self.Options)
  for _, Name in pairs({
    "EquipmentPanel",
    "CraftStash",
    "Backpack",
    "Equipping"
  }) do
    local Part = SeasonBagUI.Get(self, Name)
    if not (IsValid(Part) and Part.Init) or not Part.Refresh then
      DebugPrint("@Hy=SeasonBag Error，Not find valid function", Name)
      return false, SeasonBagCommon.Reason.ViewBindingMissing
    end
    self.Parts[Name] = Part
    Part:Init(self)
  end
  self:InitNavigation()
  local CraftStashText = SeasonBagController:IsRecycleOnly() and SeasonBagCommon.TextMap.DungeonRecycle or SeasonBagCommon.TextMap.CraftStash
  SeasonBagUI.BindNamed(self, "Btn_CraftStash", self.OnClickCraftStash, GText(CraftStashText))
  SeasonBagUI.BindNamed(self, "Btn_Material", self.OnClickMaterial, GText(SeasonBagCommon.TextMap.Material))
  SeasonBagUI.BindNamed(self, "Btn_Temporary", self.OnClickTemporary, GText(SeasonBagCommon.TextMap.Temporary))
  SeasonBagUI.BindClick(SeasonBagUI.Get(self, "Tab_Stash"), self, self.OnClickBackpack)
  SeasonBagUI.BindClick(SeasonBagUI.Get(self, "Tab_Equip"), self, self.OnClickEquipping)
  SeasonBagController:RegisterEvent(self)
  self.bAttached = true
  self.ShownLeftPanel, self.ShownRightPanel, self.ShownSideTab = nil, nil, nil
  self:RefreshPage()
  if self.Out then
    self:UnbindAllFromAnimationFinished(self.Out)
    self:StopAnimation(self.Out)
  end
  self:PlayPageOpenSound()
  if self.In then
    self:PlayAnimation(self.In)
  end
  self:SetFocus()
  SeasonBagController.BagView = self
  return true
end

function M:OnLoaded(OwnerPanel, Options)
  local Ready, Reason = self:Init(OwnerPanel, Options)
  if not Ready then
    self.InitFailureReason = Reason or SeasonBagCommon.Reason.DataUnavailable
    self:Close()
  end
end

function M:GetCraftWidget()
  local CraftStash = self.Parts and self.Parts.CraftStash
  return IsValid(CraftStash) and CraftStash.CraftWidget or nil
end

function M:GetBagTipsSlots(BagTipsType)
  local Config = BagTipsConfigs[BagTipsType]
  local Part = self
  if Config and Config.PartName then
    Part = self.Parts and self.Parts[Config.PartName]
  end
  if not Config or not IsValid(Part) then
    return nil, nil
  end
  return SeasonBagUI.Get(Part, "Pos_Tips"), SeasonBagUI.Get(Part, "Pos_TipsEquipping")
end

function M:GetBagItemTipsPlacement(BagTipsType)
  local Config = BagTipsConfigs[BagTipsType]
  return Config and Config.ItemTipsPlacement
end

local function RemoveBagTipsWidget(Widget)
  if not IsValid(Widget) then
    return
  end
  if Widget.CloseItemDetailsWidget then
    Widget:CloseItemDetailsWidget(true)
  end
  Widget:RemoveFromParent()
end

local function HideBagTipsWidget(Widget)
  if not IsValid(Widget) then
    return
  end
  if Widget.CloseItemDetailsWidget then
    Widget:CloseItemDetailsWidget(true)
  end
  Widget:SetVisibility(UIConst.VisibilityOp.Collapsed)
end

local function ResetBagTipsAccessFocus(Tips)
  local Details = IsValid(Tips) and Tips.CommonItemDetails or nil
  if IsValid(Details) then
    Details.bFocusItem = false
  end
end

function M:AcquireBagTipsWidget(CacheKey, TipsSlot, TipsPath)
  local Entry = self.BagTipsCache[CacheKey]
  local Cached = Entry and Entry.Widget
  if IsValid(Cached) and Cached:GetParent() == TipsSlot then
    ResetBagTipsAccessFocus(Cached)
    Cached:SetVisibility(Entry.Visibility)
    if Cached.PlayInAnim then
      Cached:PlayInAnim()
    end
    return Cached
  end
  RemoveBagTipsWidget(Cached)
  self.BagTipsCache[CacheKey] = nil
  local Tips = UIManager(self):CreateWidget(TipsPath)
  if not IsValid(Tips) or not IsValid(TipsSlot:AddChild(Tips)) then
    if IsValid(Tips) then
      Tips:RemoveFromParent()
    end
    return nil
  end
  self.BagTipsCache[CacheKey] = {
    Widget = Tips,
    Visibility = Tips:GetVisibility()
  }
  ResetBagTipsAccessFocus(Tips)
  return Tips
end

function M:ReleaseBagTipsCache()
  for _, Entry in pairs(self.BagTipsCache or {}) do
    RemoveBagTipsWidget(Entry.Widget)
  end
  self.BagTipsCache = {}
end

function M:CloseBagTips(Requester)
  local Active = self.ActiveBagTips
  if not Active then
    return false
  end
  if Requester and Requester ~= Active.SourceItem and Requester ~= Active.MainTips and Requester ~= Active.EquippingTips then
    return false
  end
  self.ActiveBagTips = nil
  local ItemAnchor = Active.MainTips and Active.MainTips.ItemDetailsMenuAnchor
  if not Active.bEquipTips and IsValid(ItemAnchor) and ItemAnchor.OnMenuOpenChanged then
    ItemAnchor.OnMenuOpenChanged:Remove(self, self.OnBagItemTipsMenuOpenChanged)
  end
  HideBagTipsWidget(Active.EquippingTips)
  HideBagTipsWidget(Active.MainTips)
  local Source = Active.SourceItem
  if IsValid(Source) and Source.SetBagTipsOpenState then
    Source:SetBagTipsOpenState(false)
  end
  return true
end

function M:OnBagItemTipsMenuOpenChanged(bIsOpen)
  if bIsOpen or self.bReturningBagTipsFocus then
    return
  end
  local Active = self.ActiveBagTips
  if Active and not Active.bEquipTips then
    self:CloseBagTips(Active.MainTips)
  end
end

function M:ClearBagTipsComparison(SourceTips)
  local Active = self.ActiveBagTips
  if not Active or SourceTips and Active.MainTips ~= SourceTips then
    return
  end
  HideBagTipsWidget(Active.EquippingTips)
  Active.EquippingTips = nil
end

function M:CreateBagTipsComparison(BagTipsType, SourceTips)
  local Active = self.ActiveBagTips
  if not Active or Active.BagTipsType ~= BagTipsType or Active.MainTips ~= SourceTips then
    return nil
  end
  local _, EquippingSlot = self:GetBagTipsSlots(BagTipsType)
  if not IsValid(EquippingSlot) then
    self:ClearBagTipsComparison(SourceTips)
    return nil
  end
  self:ClearBagTipsComparison(SourceTips)
  local Tips = self:AcquireBagTipsWidget(BagTipsType .. "|Comparison", EquippingSlot, EquipItem.AssetPaths.Tips)
  if not IsValid(Tips) then
    return nil
  end
  Active.EquippingTips = Tips
  return Tips
end

local function GetBagTipsItemKey(SourceItem)
  local Content = SourceItem and SourceItem.Content
  local Slot = Content and Content.SeasonBagSlot
  if not Slot then
    return nil
  end
  return Slot.ItemUid or Slot.ItemId
end

function M:IsBagTipsShowing(SourceItem, BagTipsType)
  local Active = self.ActiveBagTips
  if not (Active and SourceItem) or Active.SourceItem ~= SourceItem then
    return false
  end
  if BagTipsType and Active.BagTipsType ~= BagTipsType then
    return false
  end
  if not Active.bEquipTips then
    local MainTips = Active.MainTips
    if not IsValid(MainTips) then
      return false
    end
    local ItemAnchor = MainTips.ItemDetailsMenuAnchor
    if not IsValid(ItemAnchor) or not ItemAnchor:IsOpen() then
      return false
    end
  end
  return Active.ItemKey == GetBagTipsItemKey(SourceItem)
end

function M:OpenBagTips(Request)
  local BagTipsType = Request and Request.BagTipsType
  local SourceItem = Request and Request.SourceItem
  local Content = Request and Request.Content
  local TipsPath = Request and Request.TipsPath
  local bEquipTips = Request and Request.bEquipTips == true
  if not (not self.bClosing and self.bAttached and not IsValid(SeasonBagController.DetailView) and IsValid(SourceItem) and Content) or not TipsPath then
    return false
  end
  Content.bNotFocus = true
  local TipsSlot = self:GetBagTipsSlots(BagTipsType)
  if not IsValid(TipsSlot) then
    return false
  end
  self:CloseBagTips()
  local Tips = self:AcquireBagTipsWidget(BagTipsType .. "|" .. TipsPath, TipsSlot, TipsPath)
  if not IsValid(Tips) then
    return false
  end
  self.ActiveBagTips = {
    BagTipsType = BagTipsType,
    SourceItem = SourceItem,
    ItemKey = GetBagTipsItemKey(SourceItem),
    MainTips = Tips,
    bEquipTips = bEquipTips,
    bHoverState = true == Content.bIsHoverState
  }
  if SourceItem.SetBagTipsOpenState then
    SourceItem:SetBagTipsOpenState(true)
  end
  if bEquipTips then
    Tips:RefreshItemInfo(Content)
  else
    Tips:InitializeSetUp(nil, Content, false)
    local ItemAnchor = Tips.ItemDetailsMenuAnchor
    local TipsPlacement = self:GetBagItemTipsPlacement(BagTipsType)
    if TipsPlacement and IsValid(ItemAnchor) then
      ItemAnchor:SetPlacement(TipsPlacement)
    end
    if IsValid(ItemAnchor) and ItemAnchor.OnMenuOpenChanged then
      ItemAnchor.OnMenuOpenChanged:Remove(self, self.OnBagItemTipsMenuOpenChanged)
      ItemAnchor.OnMenuOpenChanged:Add(self, self.OnBagItemTipsMenuOpenChanged)
    end
    Tips:OpenItemDetailsWidget(false)
  end
  return true
end

function M:GetMainTitleName()
  local TitleName = self.Options and self.Options.TitleName
  if TitleName and "" ~= TitleName then
    return TitleName
  end
  return GText("UI_DNASeasonEquip_Location_Bag")
end

function M:InitNavigation()
  self.TopTab = SeasonBagUI.Get(self, "Tab")
  if IsValid(self.TopTab) and self.TopTab.Init then
    local SystemUIConfig = DataMgr.SystemUI[SeasonBagCommon.MainUIName] or {}
    self.TopTab:Init({
      TitleName = self:GetMainTitleName(),
      DynamicNode = {
        "Back",
        "ResourceBar",
        "BottomKey"
      },
      ForceHideTabs = true,
      LeftKey = "NotShow",
      RightKey = "NotShow",
      GamePadLeftKey = "NotShow",
      GamePadRightKey = "NotShow",
      BottomKeyInfo = {
        {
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
              ImgShortPath = "B",
              ClickCallback = self.NavigateBack,
              Owner = self
            }
          },
          Desc = GText("UI_BACK")
        }
      },
      OverridenTopResouces = SystemUIConfig.TabCoin,
      OwnerPanel = self,
      BackCallback = self.NavigateBackLayer
    })
  end
end

function M:RefreshPage()
  if not self.bAttached or self.bClosing then
    return
  end
  local State, Model = SeasonBagController:GetState(), SeasonBagController:GetModel()
  local Types = SeasonBagCommon.ContainerType
  local SeasonState = Model:GetSeasonState()
  local bAssist = SeasonBagCommon.IsAssistPage(State.BagPageIndex)
  self.Parts.EquipmentPanel:Refresh(Model:GetEquipmentView(bAssist), State, SeasonState)
  self.Parts.Backpack:Refresh(Model:GetContainerView(Types.Bag, State.BagPageIndex), State)
  self.Parts.Equipping:Refresh(Model:GetEquipmentView(bAssist), State)
  self.Parts.CraftStash:Refresh(State)
  self:ApplyPanelMotion(State)
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Btn_CraftStash"), true, true)
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Btn_Material"), true, true)
  local TemporaryButton = SeasonBagUI.Get(self, "Btn_Temporary")
  if IsValid(TemporaryButton) and TemporaryButton.SetReddot then
    local bShow = DNASeasonUtils.IsTempBackpackHasItem()
    local Reddot = TemporaryButton.Reddot
    if bShow and IsValid(Reddot) then
      Reddot:SetReddotStyle(0)
    end
    TemporaryButton:SetReddot(false, bShow, false)
  end
  self.BagTipsClickSource, self.BagTipsClickContent = nil, nil
  self:ApplySelectionVisual(State)
  self:SyncBagTipsFavorite()
end

function M:ForEachSelectionContent(State, Visitor)
  for _, Part in ipairs({
    self.Parts.EquipmentPanel,
    self.Parts.Backpack,
    self.Parts.Equipping,
    self.Parts.CraftStash
  }) do
    if Part.ForEachSelectionContent then
      Part:ForEachSelectionContent(State, Visitor)
    end
  end
end

function M:ApplySelectionVisual(State)
  self:ForEachSelectionContent(State, SeasonBagListUI.ApplyContentSelection)
  self:ResolveBagTips(State)
end

function M:FindSelectedCell(State)
  local SelectedCell
  self:ForEachSelectionContent(State, function(Content, bSelected)
    local Widget = Content and Content.SelfWidget
    if bSelected and not SelectedCell and IsValid(Widget) and Widget.Content == Content then
      SelectedCell = Widget
    end
  end)
  return SelectedCell
end

function M:IsSelectionCell(State, Source)
  local bFound = false
  self:ForEachSelectionContent(State, function(Content)
    if Content == Source.Content then
      bFound = true
    end
  end)
  return bFound
end

function M:GetBagTipsClickSource()
  local Source = self.BagTipsClickSource
  if Source and IsValid(Source) and Source.Content == self.BagTipsClickContent then
    return Source
  end
  self.BagTipsClickSource, self.BagTipsClickContent = nil, nil
  return nil
end

local function IsBagTipsResolved()
  local InputType = UIUtils.UtilsGetCurrentInputType()
  return InputType == ECommonInputType.MouseAndKeyboard or InputType == ECommonInputType.Touch
end

function M:PinBagTipsByClick(Source)
  local State = SeasonBagController:GetState()
  if not (IsBagTipsResolved() and IsValid(Source)) or not Source.Content then
    return false
  end
  if self:IsSelectionCell(State, Source) then
    return true
  end
  self.BagTipsClickSource, self.BagTipsClickContent = Source, Source.Content
  local bCleared = SeasonBagController:ClearSelection()
  if not bCleared then
    self:ResolveBagTips(State)
  end
  return true
end

function M:ClearBagTipsSelection()
  local bHadClickSource = self.BagTipsClickSource ~= nil
  self.BagTipsClickSource, self.BagTipsClickContent = nil, nil
  if SeasonBagController:ClearSelection() then
    return true
  end
  if bHadClickSource then
    self:ResolveBagTips(SeasonBagController:GetState())
  end
  return bHadClickSource
end

function M:ClearSelectionByPress(bPressSelectedCell, MouseEvent)
  if UIUtils.IsGamepadInput() then
    return
  end
  local Button = UE4.UKismetInputLibrary.PointerEvent_GetEffectingButton(MouseEvent)
  local bPrimary = Button.KeyName == "LeftMouseButton" or UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Touch
  if bPressSelectedCell and bPrimary then
    return
  end
  self:ClearBagTipsSelection()
end

function M:OnBagTipsPressReleased()
  self:ResolveBagTips(SeasonBagController:GetState())
end

function M:SetBagTipsHover(Source, bHover)
  if bHover then
    self.BagTipsHoverSource = Source
  elseif self.BagTipsHoverSource == Source then
    self.BagTipsHoverSource = nil
  end
  if not bHover and IsValid(Source) and Source:HasMouseCapture() then
    return true
  end
  local State = SeasonBagController:GetState()
  if IsBagTipsResolved() then
    self:ResolveBagTips(State)
    return true
  end
  if bHover then
    return nil ~= Source.OpenBagTips and Source:OpenBagTips(true) == true
  end
  return self:CloseBagTips(Source)
end

function M:ResolveBagTips(State)
  if IsValid(SeasonBagController.DetailView) then
    self:CloseBagTips()
    return
  end
  if not IsBagTipsResolved() then
    return
  end
  local HoverSource = self.BagTipsHoverSource
  if not IsValid(HoverSource) then
    HoverSource = nil
    self.BagTipsHoverSource = nil
  end
  local SelectedCell = self:FindSelectedCell(State)
  if SelectedCell then
    self.BagTipsClickSource, self.BagTipsClickContent = nil, nil
  else
    SelectedCell = self:GetBagTipsClickSource()
  end
  if self:IsBagTipsShowing(HoverSource or SelectedCell) then
    return
  end
  if HoverSource and HoverSource ~= SelectedCell and HoverSource.OpenBagTips and HoverSource:OpenBagTips(true) then
    return
  end
  if SelectedCell and SelectedCell.OpenBagTips and SelectedCell:OpenBagTips(false) then
    return
  end
  self:CloseBagTips()
end

function M:SyncBagTipsFavorite()
  local Active = self.ActiveBagTips
  if not Active then
    return
  end
  for _, Tips in ipairs({
    Active.MainTips,
    Active.EquippingTips
  }) do
    if IsValid(Tips) and Tips.SyncFavoriteState then
      Tips:SyncFavoriteState()
    end
  end
end

local function ResetPanelVisual(Widget, bShow, Opacity)
  if not IsValid(Widget) then
    return
  end
  Widget:SetVisibility(bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  Widget:SetRenderOpacity(Opacity)
  Widget:SetRenderTranslation(UE4.FVector2D(0, 0))
  Widget:SetRenderScale(UE4.FVector2D(1, 1))
end

function M:ApplyPanelMotion(State)
  local bLeftOpen = State.LeftPanel ~= SeasonBagCommon.LeftPanel.None
  local bEquipping = State.RightPanel == SeasonBagCommon.RightPanel.Equipping
  if self.ActiveBagTips and (State.LeftPanel ~= self.ShownLeftPanel or self.ShownRightPanel ~= nil and self.ShownRightPanel ~= State.RightPanel) then
    self:CloseBagTips()
  end
  local bFirstApply = self.ShownLeftPanel == nil
  local bShownLeftOpen = self.ShownLeftPanel ~= nil and self.ShownLeftPanel ~= SeasonBagCommon.LeftPanel.None
  self.ShownLeftPanel = State.LeftPanel
  if bLeftOpen ~= bShownLeftOpen then
    if bLeftOpen then
      self:PlayLeftPanelSound()
      self:StopPanelAnimation(self.Craftstash_Out)
      if IsValid(self.Craftstash_In) then
        self:PlayAnimation(self.Craftstash_In)
      else
        SeasonBagUI.Show(self.Parts.CraftStash, true)
      end
    else
      self:StopLeftPanelSound()
      self:StopPanelAnimation(self.Craftstash_In)
      if IsValid(self.Craftstash_Out) then
        self:PlayAnimation(self.Craftstash_Out)
      else
        SeasonBagUI.Show(self.Parts.CraftStash, false)
      end
    end
    if IsValid(self.TopTab) and self.TopTab.UpdateTopTitle then
      local TitleName = bLeftOpen and GText("UI_EquipCraft_Title") or self:GetMainTitleName()
      self.TopTab:UpdateTopTitle(TitleName)
    end
  elseif bFirstApply then
    self:StopPanelAnimation(self.Craftstash_In)
    self:StopPanelAnimation(self.Craftstash_Out)
    ResetPanelVisual(self.Parts.CraftStash, false, 1)
  end
  if self.ShownRightPanel == nil then
    self:StopPanelAnimation(self.Equipping_In)
    self:StopPanelAnimation(self.Backpack_In)
    ResetPanelVisual(self.Parts.Backpack, not bEquipping, 1)
    ResetPanelVisual(self.Parts.Equipping, bEquipping, 1)
    self:ApplySideTabSelection(bEquipping, false)
    self.ShownRightPanel = State.RightPanel
  elseif self.ShownRightPanel ~= State.RightPanel then
    self:StopPanelAnimation(self.Equipping_In)
    self:StopPanelAnimation(self.Backpack_In)
    self:StopPanelAnimation(self.Equipping_Normal)
    self:StopPanelAnimation(self.Backpack_Normal)
    local Enter = bEquipping and self.Equipping_In or self.Backpack_In
    if IsValid(Enter) then
      self:PlayAnimation(Enter)
    else
      SeasonBagUI.Show(self.Parts.Backpack, not bEquipping)
      SeasonBagUI.Show(self.Parts.Equipping, bEquipping)
    end
    self:ApplySideTabSelection(bEquipping, true)
    self.ShownRightPanel = State.RightPanel
  end
  self:ApplySideTabMotion(State)
end

function M:ApplySideTabSelection(bEquipping, bAnimate)
  local BackpackTab, EquippingTab = SeasonBagUI.Get(self, "Tab_Stash"), SeasonBagUI.Get(self, "Tab_Equip")
  if IsValid(BackpackTab) and BackpackTab.SetSelected then
    BackpackTab:SetSelected(not bEquipping, bAnimate)
  end
  if IsValid(EquippingTab) and EquippingTab.SetSelected then
    EquippingTab:SetSelected(bEquipping, bAnimate)
  end
end

function M:ApplySideTabMotion(State)
  local bShow = State.LeftPanel ~= SeasonBagCommon.LeftPanel.None and not State.bSellBackpackLocked
  if bShow == self.ShownSideTab then
    return
  end
  local bFirstApply = self.ShownSideTab == nil
  self.ShownSideTab = bShow
  local SideTab = SeasonBagUI.Get(self, "Panel_SideTab")
  if bShow then
    self:StopPanelAnimation(self.SideTab_Out)
    if IsValid(self.SideTab_In) then
      self:PlayAnimation(self.SideTab_In)
    else
      SeasonBagUI.Show(SideTab, true, true)
    end
  else
    self:StopPanelAnimation(self.SideTab_In)
    if bFirstApply then
      ResetPanelVisual(SideTab, false, 1)
    elseif not IsValid(self.SideTab_Out) then
      SeasonBagUI.Show(SideTab, false)
    else
      self:PlayAnimation(self.SideTab_Out)
    end
  end
end

function M:StopPanelAnimation(Animation)
  if IsValid(Animation) and self:IsAnimationPlaying(Animation) then
    self:StopAnimation(Animation)
  end
end

function M:ReportRequestResult(Ok, Reason, TextArg)
  local bShowTip = Reason and not Ok
  if bShowTip then
    if self.Options.OnRejected then
      self.Options.OnRejected(Reason)
    else
      local Manager = UIManager(self)
      if Reason == SeasonBagCommon.Reason.BagPageFull then
        local Ids = type(TextArg) == "table" and TextArg or {TextArg}
        if 0 == #Ids then
          Ids = {
            SeasonBagCommon.ReasonText.BagFull
          }
        end
        local bShown = false
        for _, ToastId in ipairs(Ids) do
          local Text = type(ToastId) == "string" and "" ~= ToastId and GText(ToastId) or nil
          if Text and Manager and Manager.ShowUITip then
            Manager:ShowUITip("CommonToastMain", Text, 1.5)
            bShown = true
          end
        end
        if not bShown then
          DebugPrint("[SeasonBag] rejected: " .. tostring(Reason))
        end
        return Ok, Reason
      end
      local Text = CraftFeedback.GetRejectText(Reason, SeasonBagController:GetState(), SeasonBagController.DetailPanel)
      if not Text then
        local TextId = SeasonBagCommon.ReasonText[Reason]
        Text = TextId and GText(TextId)
      end
      if Text and Manager and Manager.ShowUITip then
        if nil ~= TextArg then
          Text = string.gsub(Text, "{0}", tostring(TextArg), 1)
        end
        Manager:ShowUITip("CommonToastMain", Text, 1.5)
      else
        DebugPrint("[SeasonBag] rejected: " .. tostring(Reason))
      end
    end
  end
  return Ok, Reason
end

function M:PlayLeftPanelSound()
  AudioManager(self):PlayUISound(self, LeftPanelSoundEvent, LeftPanelSoundKey, nil)
  self.bLeftPanelSoundPlaying = true
end

function M:StopLeftPanelSound()
  if not self.bLeftPanelSoundPlaying then
    return
  end
  self.bLeftPanelSoundPlaying = false
  AudioManager(self):SetEventSoundParam(self, LeftPanelSoundKey, {ToEnd = 1})
end

function M:PlayPageOpenSound()
  AudioManager(self):PlayUISound(self, PageOpenSoundEvent, PageOpenSoundKey, nil)
  self.bPageOpenSoundPlaying = true
end

function M:StopPageOpenSound()
  if not self.bPageOpenSoundPlaying then
    return
  end
  self.bPageOpenSoundPlaying = false
  AudioManager(self):SetEventSoundParam(self, PageOpenSoundKey, {ToEnd = 1})
end

function M:PlayWidgetClickSound(Widget, EventPath)
  local SoundObject = Widget
  if not IsValid(SoundObject) then
    SoundObject = self
  end
  AudioManager(self):PlayUISound(SoundObject, EventPath, nil, nil)
end

function M:PlayMoveResultSound()
  local Move = SeasonBagController.PendingMoveSound
  SeasonBagController.PendingMoveSound = nil
  if not Move then
    return
  end
  local Types = SeasonBagCommon.ContainerType
  local EventPath
  if Move.SourceType == Types.Equip and Move.TargetType ~= Types.Equip or Move.TargetType == Types.Equip or Move.SourceType == Types.Bag and Move.TargetType == Types.Stash or Move.SourceType == Types.Stash and Move.TargetType == Types.Bag then
    EventPath = WeaponReplaceSoundEvent
  end
  if not EventPath then
    return
  end
  AudioManager(self):PlayUISound(self, EventPath, nil, nil)
end

function M:OnItemClicked(Info)
  if self.bClosing then
    return false
  end
  local IconId = Info and Info.IconId
  local UniqueEquipId = Info and Info.UniqueEquipId
  if Info and Info.bEquip and not Info.bEmpty and UniqueEquipId and UniqueEquipId > 0 then
    AudioManager(self):PlayItemSound(self, UniqueEquipId, "Click", "DNASeasonUniqueEquip")
  elseif Info and Info.bEquip and not Info.bEmpty and IconId and IconId > 0 then
    AudioManager(self):PlayItemSound(self, IconId, "Click", "DNASeasonEquipIcon")
  end
  local Ok, Reason = SeasonBagController:SelectSlot(Info.ContainerType, Info.PageIndex, Info.SlotIndex)
  self:ReportRequestResult(Ok, Reason)
  if Ok and UIUtils.IsMobileInput() and SeasonBagController.LeftPanel == SeasonBagCommon.LeftPanel.Craft and Info and not Info.bEmpty then
    return self:OnItemSecondaryAction(Info)
  end
  return Ok, Reason
end

function M:OnItemSecondaryAction(Info)
  if self.bClosing then
    return false
  end
  return self:ReportRequestResult(SeasonBagController:RequestSecondaryAction(Info))
end

function M:OnRecycleItemClear(Info)
  if self.bClosing then
    return false
  end
  return self:ReportRequestResult(SeasonBagController:ClearRecycleItem(Info))
end

function M:RequestCraftItemDrop(Source, SocketIndex, TargetItemUid)
  if self.bClosing then
    return false
  end
  return self:ReportRequestResult(SeasonBagController:RequestPlaceCraftItem(Source, SocketIndex, TargetItemUid))
end

function M:RequestCraftItemReturn(Source)
  if self.bClosing then
    return false
  end
  return self:ReportRequestResult(SeasonBagController:RequestReturnCraftItem(Source))
end

function M:RequestItemDrop(Source, Target)
  if self.bClosing then
    return false
  end
  if Source and Target and Source.ContainerType == Target.ContainerType and Source.PageIndex == Target.PageIndex and Source.SlotIndex == Target.SlotIndex then
    return false
  end
  return self:ReportRequestResult(SeasonBagController:RequestMoveItem(Source, Target))
end

function M:GetDragList(ContainerType)
  local Types = SeasonBagCommon.ContainerType
  local Part
  if ContainerType == Types.Bag then
    Part = self.Parts and self.Parts.Backpack
  elseif ContainerType == Types.Stash then
    Part = self.Parts and self.Parts.CraftStash
  end
  local Cache = Part and Part.Cache
  return Cache and Cache.List or nil
end

function M:GetDragAutoScrollDirection(List, Mouse)
  if not IsValid(List) or not Mouse then
    return 0
  end
  local Geo = List:GetCachedGeometry()
  local TopLeft = UE4.USlateBlueprintLibrary.LocalToAbsolute(Geo, UE4.FVector2D(0, 0))
  local Size = UE4.USlateBlueprintLibrary.GetAbsoluteSize(Geo)
  if Size.X <= 0 or Size.Y <= 0 then
    return 0
  end
  if Mouse.X < TopLeft.X or Mouse.X > TopLeft.X + Size.X then
    return 0
  end
  local Edge = SeasonBagCommon.DragAutoScrollEdge
  if Mouse.Y <= TopLeft.Y + Edge then
    return -1
  end
  if Mouse.Y >= TopLeft.Y + Size.Y - Edge then
    return 1
  end
  return 0
end

function M:ScrollDragList(List, Direction)
  if not IsValid(List) or 0 == Direction then
    return
  end
  local Current = List:GetScrollOffset()
  local MaxOffset = List.GetScrollOffsetOfEnd and List:GetScrollOffsetOfEnd() or Current
  if Direction < 0 and Current <= 0 then
    return
  end
  if Direction > 0 and Current >= MaxOffset then
    return
  end
  local Offset = Current + Direction * SeasonBagCommon.DragAutoScrollSpeed * 0.03
  List:SetScrollOffset(math.max(0, math.min(Offset, MaxOffset)))
end

function M:UpdateDragAutoScroll()
  if not IsValid(self) then
    return
  end
  if self.bClosing then
    self:StopDragAutoScroll()
    return
  end
  local Mouse = UE4.UWidgetLayoutLibrary.GetMousePositionOnPlatform()
  local Types = SeasonBagCommon.ContainerType
  local Lists = {
    self:GetDragList(Types.Bag),
    self:GetDragList(Types.Stash)
  }
  for _, List in ipairs(Lists) do
    self:ScrollDragList(List, self:GetDragAutoScrollDirection(List, Mouse))
  end
end

function M:StartDragAutoScroll()
  self:StopDragAutoScroll()
  self:AddTimer(0.03, self.UpdateDragAutoScroll, true, 0, "SeasonBagDragAutoScroll")
end

function M:StopDragAutoScroll()
  self:RemoveTimer("SeasonBagDragAutoScroll")
end

local function ApplyEquipDragHighlight(View, MethodName, Source)
  local Parts = View.Parts
  if not Parts then
    return
  end
  for _, Name in ipairs({
    "EquipmentPanel",
    "Equipping"
  }) do
    local Panel = Parts[Name]
    local Method = Panel and Panel[MethodName]
    if Method then
      Method(Panel, Source)
    end
  end
end

function M:BeginItemDrag(Source)
  if self.bClosing then
    return
  end
  self:CloseBagTips()
  ApplyEquipDragHighlight(self, "SetDragHighlight", Source)
  local Types = SeasonBagCommon.ContainerType
  if Source and (Source.ContainerType == Types.Bag or Source.ContainerType == Types.Stash or Source.ContainerType == Types.Equip) then
    self:StartDragAutoScroll()
  end
end

function M:EndItemDrag()
  self:StopDragAutoScroll()
  ApplyEquipDragHighlight(self, "ClearDragHighlight")
end

function M:OnClickCraftStash()
  self:PlayWidgetClickSound(SeasonBagUI.Get(self, "Btn_CraftStash"), CraftStashClickSoundEvent)
  local Target = SeasonBagCommon.LeftPanel.None
  if SeasonBagController.LeftPanel == SeasonBagCommon.LeftPanel.None then
    Target = SeasonBagController:IsRecycleOnly() and SeasonBagCommon.LeftPanel.Craft or SeasonBagCommon.LeftPanel.Stash
  end
  SeasonBagController:SetLeftPanel(Target)
end

function M:OnClickBackpack()
  self:PlayWidgetClickSound(SeasonBagUI.Get(self, "Tab_Stash"), BackpackTabClickSoundEvent)
  SeasonBagController:SetRightPanel(SeasonBagCommon.RightPanel.Backpack)
end

function M:OnClickEquipping()
  self:PlayWidgetClickSound(SeasonBagUI.Get(self, "Tab_Equip"), BackpackTabClickSoundEvent)
  SeasonBagController:SetRightPanel(SeasonBagCommon.RightPanel.Equipping)
end

function M:OnClickMaterial()
  self:ReportRequestResult(SeasonBagController:OpenDetailPanel(SeasonBagCommon.DetailPanel.Material))
end

function M:OnClickTemporary()
  self:ReportRequestResult(SeasonBagController:OpenDetailPanel(SeasonBagCommon.DetailPanel.Temporary))
end

function M:OnClickAttribute()
  local Kind = SeasonBagCommon.IsAssistPage(SeasonBagController.BagPageIndex) and SeasonBagCommon.DetailPanel.Phantom or SeasonBagCommon.DetailPanel.Attribute
  self:ReportRequestResult(SeasonBagController:OpenDetailPanel(Kind))
end

function M:NotifyOnDataChanged()
  self:RefreshPage()
end

function M:NotifyOnRecycleQuantityChanged(State, ItemUid)
  if not self.bAttached or self.bClosing then
    return
  end
  local Backpack = self.Parts and self.Parts.Backpack
  local Cache = Backpack and Backpack.Cache
  local bSelectionChanged = false
  for _, Content in ipairs(Cache and Cache.Contents or {}) do
    local Info = Content.SeasonBagSlot
    if Info and Info.ItemUid == ItemUid then
      local bSelected = (State.RecycleCounts[ItemUid] or 0) > 0
      bSelectionChanged = Content.bSelectTag ~= bSelected
      SeasonBagUI.UpdateItemContentState(Content, bSelected, Content.bShadow, Info, State)
      break
    end
  end
  local Craft = self:GetCraftWidget()
  if IsValid(Craft) and Craft.RefreshQuantity then
    Craft:RefreshQuantity(State)
  end
  if bSelectionChanged and self.UpdateBottomKeyInfo then
    self:UpdateBottomKeyInfo()
  end
end

function M:NotifyOnStateChanged()
  self:RefreshPage()
end

function M:NotifyOnCraftEquipPlaced()
  if not self.bAttached or self.bClosing then
    return
  end
  AudioManager(self):PlayUISound(self, "event:/ui/common/weapon_replace", nil, nil)
end

function M:NotifyOnCraftInlayPlaced()
  if not self.bAttached or self.bClosing then
    return
  end
  AudioManager(self):PlayUISound(self, "event:/ui/armory/click_select_mod_equip", nil, nil)
end

function M:NotifyOnSelectionChanged(State)
  if not self.bAttached or self.bClosing then
    return
  end
  self:ApplySelectionVisual(State)
end

function M:PlayCraftFinishEffect()
  local Craft = self.Parts and self.Parts.CraftStash and self.Parts.CraftStash.CraftWidget
  local Item = Craft and Craft.Item
  local Selection = SeasonBagController.CraftSelection
  local Slot = IsValid(Item) and Item.Content and Item.Content.SeasonBagSlot
  if not (Selection and Slot) or Slot.ItemUid ~= Selection.ItemUid or not IsValid(Item.Finish) then
    return false
  end
  if Item:IsAnimationPlaying(Item.Finish) then
    Item:StopAnimation(Item.Finish)
  end
  Item:PlayAnimation(Item.Finish)
  return true
end

function M:NotifyOnOperationFinished(Operation, Ret, ...)
  if Ret == ErrorCode.RET_SUCCESS and CraftFeedback.ShouldPlayFinishEffect(Operation) then
    AudioManager(self):PlayUISound(self, "event:/ui/activity/1_8_season_weapon_strength", nil, nil)
  end
  if CraftFeedback.IsResultOperation(Operation) and Ret ~= ErrorCode.RET_SUCCESS then
    local Manager = UIManager(self)
    if Manager and Manager.ShowError then
      local Text = CraftFeedback.GetServerErrorText(Ret, SeasonBagController:GetState(), SeasonBagController.DetailPanel)
      if Text then
        Manager:ShowUITip("CommonToastMain", Text, 1.5)
      else
        Manager:ShowError(Ret, 1.5)
      end
    else
      self:ReportRequestResult(false, "赛季装备打造失败，错误码: " .. tostring(Ret))
    end
  end
  if Ret == ErrorCode.RET_SUCCESS and CraftFeedback.ShouldPlayFinishEffect(Operation) then
    self:PlayCraftFinishEffect()
  end
  if Ret == ErrorCode.RET_SUCCESS and CraftFeedback.IsResultOperation(Operation) then
    self:ShowCraftOperationSuccess(Operation)
  end
  if Ret == ErrorCode.RET_SUCCESS and "Sort" == Operation then
    local SortRule = (...)
    self:ShowSortOperationSuccess(SortRule)
  end
  if "Move" == Operation then
    if Ret == ErrorCode.RET_SUCCESS then
      self:PlayMoveResultSound()
    else
      SeasonBagController.PendingMoveSound = nil
    end
  elseif "TakeTemporary" == Operation and Ret == ErrorCode.RET_SUCCESS then
    AudioManager(self):PlayUISound(self, WeaponReplaceSoundEvent, nil, nil)
  end
  if self.OwnerPanel and self.OwnerPanel.OnSeasonBagOperationFinished then
    self.OwnerPanel:OnSeasonBagOperationFinished(Operation, Ret, ...)
  elseif Ret ~= ErrorCode.RET_SUCCESS then
    local Manager = UIManager(self)
    if Manager and Manager.ShowError then
      Manager:ShowError(Ret, 1.5)
    end
  end
end

function M:OnMouseButtonDown(MyGeometry, MouseEvent)
  if self.IsInUIMode then
    self:SetInputUIOnly(true)
  end
  self:SetFocus()
  if UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Touch then
    self:ClearSelectionByPress(false, MouseEvent)
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnTouchStarted(MyGeometry, InTouchEvent)
  return self:OnMouseButtonDown(MyGeometry, InTouchEvent)
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if ("Escape" == InKeyName or "Android_Back" == InKeyName) and not UIManager(self):GetUIObj("CommonDialog") then
    self:NavigateBack()
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:NavigateBack()
  if self:DismissBagTips() then
    return
  end
  self:NavigateBackLayer()
end

function M:NavigateBackLayer()
  if not SeasonBagController:NavigateBack() then
    self:Close()
  end
end

function M:IsPinnedBagTips(State)
  local Active = self.ActiveBagTips
  if not Active then
    return false
  end
  if IsBagTipsResolved() then
    local PinnedCell = self:FindSelectedCell(State) or self:GetBagTipsClickSource()
    return nil ~= PinnedCell and Active.SourceItem == PinnedCell
  end
  return Active.bHoverState ~= true
end

function M:DismissBagTips()
  if UIUtils.IsGamepadInput() then
    return false
  end
  local State = SeasonBagController:GetState()
  if not self:IsPinnedBagTips(State) then
    return false
  end
  self.BagTipsHoverSource = nil
  if IsBagTipsResolved() and self:ClearBagTipsSelection() then
    return true
  end
  self:CloseBagTips()
  return true
end

function M:DetachController()
  if self.ClearRecycleAcceptRepeat then
    self:ClearRecycleAcceptRepeat()
  end
  if IsValid(self.SeasonRecycleHoldWidget) then
    RecycleInput.Cancel(self.SeasonRecycleHoldWidget)
  end
  if self.bAttached then
    SeasonBagController:UnRegisterEvent(self)
  end
  self.bAttached = false
  self.BagTipsHoverSource = nil
  self.BagTipsClickSource, self.BagTipsClickContent = nil, nil
  SeasonBagUI.UnbindAll(self)
  SeasonBagUI.UnbindClick(SeasonBagUI.Get(self, "Tab_Stash"), self, self.OnClickBackpack)
  SeasonBagUI.UnbindClick(SeasonBagUI.Get(self, "Tab_Equip"), self, self.OnClickEquipping)
end

function M:Close()
  if not self or not IsValid(self) then
    return
  end
  if self.bClosing or self.IsBeginToClose then
    return
  end
  if SeasonBagController:IsEnchantSelectionLocked() then
    return self:ReportRequestResult(false, SeasonBagCommon.Reason.Busy)
  end
  self.bClosing = true
  self:StopPageOpenSound()
  self:StopLeftPanelSound()
  self:CloseBagTips()
  self:EndItemDrag()
  SeasonBagController:CloseDetailPanel()
  SeasonBagController:InvalidateViewRequests(self)
  self:DetachController()
  local bReturnActivity = self:NotifyReturnActivityMain()
  if not self.IsInit then
    M.Super.Close(self)
    return
  end
  if IsValid(self.In) and self:IsAnimationPlaying(self.In) then
    self:StopAnimation(self.In)
  end
  self:StopPanelAnimation(self.Craftstash_In)
  self:StopPanelAnimation(self.Craftstash_Out)
  self:StopPanelAnimation(self.Equipping_In)
  self:StopPanelAnimation(self.Backpack_In)
  self:StopPanelAnimation(self.Equipping_Normal)
  self:StopPanelAnimation(self.Backpack_Normal)
  self:StopPanelAnimation(self.SideTab_In)
  if self.ShownSideTab and IsValid(self.SideTab_Out) then
    self:PlayAnimation(self.SideTab_Out)
  end
  if IsValid(self.Out) and not bReturnActivity then
    self.Auto_Out = self.Out
  end
  ResetPanelVisual(self.Parts.CraftStash, false, 1)
  M.Super.Close(self)
end

function M:OnHide(HideTag)
  DNASeasonActivityBackdrop.OnPageHide(self, HideTag)
end

function M:OnShow(ShowTag)
  DNASeasonActivityBackdrop.OnPageShow(self, ShowTag)
  if ShowTag == UIConst.CommonHideTagName.UIStackChange and self.bAttached and not self.bClosing then
    self:ResolveBagTips(SeasonBagController:GetState())
  end
end

function M:NotifyReturnActivityMain()
  if not DNASeasonActivityBackdrop.GetActivityBackdrop(self) then
    return false
  end
  EventManager:FireEvent(EventID.OnActivityEntryShowVisible)
  return true
end

function M:OnEndClose()
  local Callback = self.OnCloseCallback
  self.OnCloseCallback = nil
  if self.Options then
    self.Options.OnDiscard = nil
  end
  SeasonBagController:ReleaseBagView(self)
  if type(Callback) == "function" then
    Callback()
  end
end

function M:Discard()
  local Callback = self.Options and self.Options.OnDiscard
  if self.Options then
    self.Options.OnDiscard = nil
  end
  self.bClosing, self.OnCloseCallback = true, nil
  self:CloseBagTips()
  self:DetachController()
  SeasonBagController:ReleaseBagView(self)
  self:RemoveFromParent()
  if Callback then
    Callback()
  end
end

function M:Destruct()
  self:StopPageOpenSound()
  self:StopLeftPanelSound()
  local Callback = self.Options and self.Options.OnDiscard
  if self.Options then
    self.Options.OnDiscard = nil
  end
  self:CloseBagTips()
  self:ReleaseBagTipsCache()
  self:DetachController()
  if self.Out then
    self:UnbindAllFromAnimationFinished(self.Out)
  end
  SeasonBagController:ReleaseBagView(self)
  for _, Part in pairs(self.Parts) do
    if IsValid(Part) and Part.Detach then
      Part:Detach()
    end
  end
  self.OwnerPanel, self.Options, self.Parts, self.Bindings, self.TopTab, self.OnCloseCallback, self.ActiveBagTips = nil, nil, nil, nil, nil, nil, nil
  self.bClosing, self.bAttached = nil, nil
  if Callback then
    Callback()
  end
end

return M
