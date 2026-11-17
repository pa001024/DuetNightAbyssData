require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local SeasonBagListUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagListUI")
local SeasonBagCraftModel = require("BluePrints.UI.WBP.DNASeasonBag.Model.DNASeasonBagCraftModel")
local UIConst = require("BluePrints.UI.UIConst")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local MainTabClickSoundEvent = "event:/ui/armory/click_level_02"
local StashPageClickSoundEvent = "event:/ui/common/click_mid"
local CraftTabIcons = {
  Sell = "/Game/UI/Texture/Dynamic/Atlas/Tab/T_Tab_Season_Craft_Sell.T_Tab_Season_Craft_Sell",
  Punch = "/Game/UI/Texture/Dynamic/Atlas/Tab/T_Tab_Season_Craft_Punch.T_Tab_Season_Craft_Punch",
  Enchant = "/Game/UI/Texture/Dynamic/Atlas/Tab/T_Tab_Season_Craft_Enchant.T_Tab_Season_Craft_Enchant",
  Temper = "/Game/UI/Texture/Dynamic/Atlas/Tab/T_Tab_Season_Craft_Temper.T_Tab_Season_Craft_Temper",
  FinalForge = "/Game/UI/Texture/Dynamic/Atlas/Tab/T_Tab_Season_Craft_FinalForge.T_Tab_Season_Craft_FinalForge"
}
local CraftTabConditionIdList = {
  Punch = {
    5,
    6,
    7
  },
  Enchant = {4},
  Temper = {3},
  FinalForge = {1, 2}
}

local function LockDungeonTab(Tab, Index)
  local List = IsValid(Tab) and Tab.List_Tab
  local Item = IsValid(List) and List:GetChildAt(Index - 1)
  if not IsValid(Item) then
    return
  end
  Item.IsLocked = true
  if Item.Info then
    Item.Info.IsLocked = true
  end
  if Item.SetRenderOpacity then
    Item:SetRenderOpacity(0.45)
  end
end

function M:Initialize(Initializer)
  self.OwnerPanel, self.Cache, self.MainTab, self.CraftTab, self.PageList = nil, nil, nil, nil, nil
  self.Bindings, self.PageContents, self.CraftWidget, self.LoadedCraftType, self.bRefreshing = {}, {}, nil, nil, false
  self.bCraftActive, self.bPanelEntered, self.bUnlockButtonShown = false, false, false
  self.MaskBlack, self.bInlayMaskVisible = nil, false
end

function M:Init(OwnerPanel)
  self:Detach()
  self.MaskBlack = SeasonBagUI.Get(self, "Mask_Black")
  self:SetInlayMaskVisible(false)
  self.BagTipsType = SeasonBagCommon.BagTipsType.CraftStash
  SeasonBagUI.Show(SeasonBagUI.Get(self, "WBP_Season_Bag_Craft_Temper_P"), false)
  self.OwnerPanel, self.Cache = OwnerPanel, SeasonBagListUI.New(self, "List_Item", OwnerPanel)
  local StashList = self.Cache.List
  if IsValid(StashList) and UIUtils.IsPCInput() then
    StashList.BP_OnEntryInitialized:Add(self, self.OnStashEntryInitialized)
  end
  self.MainTab, self.CraftTab, self.PageList = SeasonBagUI.Get(self, "Tab"), SeasonBagUI.Get(self, "SubTab"), SeasonBagUI.Get(self, "List_Tab")
  local bRecycleOnly = SeasonBagController:IsRecycleOnly()
  local LockReasonText = GText(SeasonBagCommon.ReasonText.DungeonRestricted)
  self.bRefreshing = true
  SeasonBagUI.InitTabs(self.MainTab, {
    {
      Text = GText("UI_EquipCraft_TabWarehouse"),
      TabId = "Stash",
      LockReasonText = LockReasonText
    },
    {
      Text = GText("UI_EquipCraft_TabWorkbench"),
      TabId = "Craft"
    }
  }, self, self.OnMainTab, SeasonBagUI.TabKeys)
  local Tabs, TabLockInfos = {}, {}
  for Index, Kind in ipairs(SeasonBagCommon.CraftOrder) do
    local TextId = bRecycleOnly and Kind == SeasonBagCommon.CraftType.Sell and SeasonBagCommon.TextMap.DungeonRecycle or SeasonBagCommon.CraftText[Kind]
    local IsLocked = bRecycleOnly and Kind ~= SeasonBagCommon.CraftType.Sell
    local CraftConditionIdList = CraftTabConditionIdList[Kind]
    local TabLockReasonText = LockReasonText
    if CraftConditionIdList then
      local Avatar = GWorld:GetAvatar()
      for _, CraftId in ipairs(CraftConditionIdList) do
        local CraftConfig = DataMgr.DNASeasonEquipCraft[CraftId]
        if CraftConfig and CraftConfig.Condition and not ConditionUtils.CheckCondition(Avatar, CraftConfig.Condition) then
          IsLocked = true
          TabLockReasonText = GText(DataMgr.Condition[CraftConfig.Condition] and DataMgr.Condition[CraftConfig.Condition].ConditionText)
          break
        end
      end
    end
    TabLockInfos[Index] = IsLocked
    Tabs[Index] = {
      Text = GText(TextId),
      TabId = Kind,
      LockReasonText = TabLockReasonText,
      IconPath = CraftTabIcons[Kind],
      IsLocked = IsLocked
    }
  end
  local CraftKeys = {
    LeftKey = SeasonBagUI.CraftTabKeys.LeftKey,
    RightKey = SeasonBagUI.CraftTabKeys.RightKey,
    LeftGamePadKey = SeasonBagUI.CraftTabKeys.LeftGamePadKey,
    RightGamePadKey = SeasonBagUI.CraftTabKeys.RightGamePadKey,
    ChildWidgetBPPath = "/Game/UI/WBP/Common/Tab/Widget/WBP_Com_TabSubItem09_02.WBP_Com_TabSubItem09_02",
    SoundFunc = function()
      AudioManager(self):PlayUISound(self, "event:/ui/common/click_btn_sort_tab", nil, nil)
    end
  }
  SeasonBagUI.InitTabs(self.CraftTab, Tabs, self, self.OnCraftTab, CraftKeys)
  if bRecycleOnly then
    LockDungeonTab(self.MainTab, 1)
    for Index = 2, #Tabs do
      LockDungeonTab(self.CraftTab, Index)
    end
  end
  self.bRefreshing = false
  SeasonBagUI.BindNamed(self, "Btn_Sort", self.OnSort)
  SeasonBagUI.BindNamed(self, "Btn_Unlock", self.OnUnlock)
  SeasonBagUI.BindNamed(self, "Btn_Add", self.OnUnlock, GText("UI_SeasonBag_UnlockStash"))
  local AddButton = SeasonBagUI.Get(self, "Btn_Add")
  if IsValid(AddButton) and AddButton.SetDefaultGamePadImg then
    AddButton:SetDefaultGamePadImg(UIConst.GamePadImgKey.FaceButtonTop)
  end
  self:InitStashPageKeys()
  local Anchor = SeasonBagUI.Get(self, "Anchor_Panel")
  Anchor:ClearChildren()
end

function M:InitStashPageKeys()
  local Top = SeasonBagUI.Get(self, "Controller_Top")
  local Bottom = SeasonBagUI.Get(self, "Controller_Bottom")
  if IsValid(Top) and Top.CreateGamepadKey then
    Top:CreateGamepadKey(UIConst.GamePadImgKey.DPadUp)
  end
  if IsValid(Bottom) and Bottom.CreateGamepadKey then
    Bottom:CreateGamepadKey(UIConst.GamePadImgKey.DPadDown)
  end
  self:RefreshStashPageKeys()
end

function M:RefreshStashPageKeys()
  local bGamepad = UIUtils.IsGamepadInput()
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Controller_Top"), bGamepad)
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Controller_Bottom"), bGamepad)
end

function M:Handle_OnPreviewKeyDown(KeyName)
  local OwnerPanel = self.OwnerPanel
  if not UIUtils.IsGamepadInput() or not OwnerPanel then
    return false
  end
  if not (not OwnerPanel.bClosing and OwnerPanel.bAttached) or IsValid(SeasonBagController.DetailView) or UIManager(self):GetUIObj("CommonDialog") then
    return false
  end
  local State = SeasonBagController:GetState()
  if State.LeftPanel ~= SeasonBagCommon.LeftPanel.Craft then
    return false
  end
  if State.bBusy then
    return true
  end
  local Widget = self.CraftWidget
  if Widget and Widget.Handle_OnPreviewKeyDown and Widget:Handle_OnPreviewKeyDown(KeyName) then
    return true
  end
  return self.CraftTab:Handle_KeyEventOnGamePad(KeyName)
end

function M:GetGamepadBottomKeyInfo(State)
  local Widget = self.CraftWidget
  if State.LeftPanel == SeasonBagCommon.LeftPanel.Craft and IsValid(Widget) and Widget.GetGamepadBottomKeyInfo then
    return Widget:GetGamepadBottomKeyInfo(State)
  end
end

function M:SetCraftTabGamepadSwitchEnabled(bEnabled)
  local CraftTab = self.CraftTab
  if not IsValid(CraftTab) or not CraftTab.SetGamepadSwitchKeys then
    return
  end
  if bEnabled then
    CraftTab:SetGamepadSwitchKeys(SeasonBagUI.CraftTabKeys.LeftGamePadKey, SeasonBagUI.CraftTabKeys.RightGamePadKey)
  else
    CraftTab:SetGamepadSwitchKeys("NotShow", "NotShow")
  end
end

function M:Handle_OnGameKeyDown(KeyName)
  local OwnerPanel = self.OwnerPanel
  if not (OwnerPanel and not OwnerPanel.bClosing and OwnerPanel.bAttached) or IsValid(SeasonBagController.DetailView) or UIManager(self):GetUIObj("CommonDialog") then
    return false
  end
  local State = SeasonBagController:GetState()
  if State.LeftPanel == SeasonBagCommon.LeftPanel.None then
    return false
  end
  if KeyName == UIConst.GamePadKey.LeftShoulder or KeyName == UIConst.GamePadKey.RightShoulder then
    if State.bBusy then
      return true
    end
    return IsValid(self.MainTab) and self.MainTab:Handle_KeyEventOnGamePad(KeyName) or false
  end
  if "Q" == KeyName or "E" == KeyName then
    return IsValid(self.MainTab) and self.MainTab:Handle_KeyEventOnPC(KeyName) or false
  end
  if State.LeftPanel ~= SeasonBagCommon.LeftPanel.Craft then
    return false
  end
  local Widget = self.CraftWidget
  if KeyName == UIConst.GamePadKey.SpecialLeft then
    if State.bBusy then
      return true
    end
    if IsValid(Widget) and Widget.OnCraftHelp then
      Widget:OnCraftHelp()
    end
    return true
  end
  if "Z" == KeyName or "C" == KeyName then
    if State.bBusy then
      return true
    end
    return IsValid(self.CraftTab) and self.CraftTab:Handle_KeyEventOnPC(KeyName) or false
  end
  if not IsValid(Widget) then
    return false
  end
  if Widget.Handle_KeyEventOnGamePad and Widget:Handle_KeyEventOnGamePad(KeyName) then
    return true
  end
  return KeyName == UIConst.GamePadKey.FaceButtonTop
end

function M:Refresh(State)
  local bOpen = State.LeftPanel ~= SeasonBagCommon.LeftPanel.None
  if bOpen and not self.bPanelEntered then
    if IsValid(self.In) then
      self:PlayAnimation(self.In)
    end
    self.bPanelEntered = true
  elseif not bOpen then
    if IsValid(self.In) and self:IsAnimationPlaying(self.In) then
      self:StopAnimation(self.In)
    end
    self.bPanelEntered = false
  end
  local bCraft = State.LeftPanel == SeasonBagCommon.LeftPanel.Craft
  SeasonBagUI.Get(self, "WS_Panel"):SetActiveWidgetIndex(bCraft and 1 or 0)
  self:RefreshTabs(State)
  self.bCraftActive = bCraft
  if not bCraft then
    self:ClearCraftWidget()
  end
  if bCraft then
    self.OwnerPanel:AddDelayFrameFunc(function()
      if IsValid(self) and self.bCraftActive then
        self:FitCraftTabs()
      end
    end, 2, "SeasonBagFitCraftTabs")
    self:EnsureCraftWidget(State.CraftType)
    if IsValid(self.CraftWidget) then
      self.CraftWidget:Refresh(State)
    end
  elseif State.LeftPanel == SeasonBagCommon.LeftPanel.Stash then
    local View = SeasonBagController:GetModel():GetContainerView(SeasonBagCommon.ContainerType.Stash, State.StashPageIndex)
    local PreviousPage = self.Cache and self.Cache.PageIndex
    SeasonBagListUI.Refresh(self.Cache, View, State, self, self.OnItemClicked)
    self:RefreshStashPages(State)
    self:RefreshStashPageKeys()
    if nil ~= PreviousPage and PreviousPage ~= State.StashPageIndex and self.Change then
      self:PlayAnimation(self.Change)
    end
  end
  local Page = SeasonBagController:GetModel():GetPage(SeasonBagCommon.ContainerType.Stash, State.StashPageIndex)
  local Unlock = SeasonBagUI.Get(self, "Btn_Unlock")
  SeasonBagUI.Show(Unlock, Page and true == Page.bCanUnlock, true)
  self:RefreshUnlockPage(Page)
end

function M:ShowInlayMask()
  if not UIUtils.IsGamepadInput() then
    return false
  end
  self:SetInlayMaskVisible(true)
  return self.bInlayMaskVisible
end

function M:OnInputDeviceChanged(CurInputType)
  if CurInputType ~= ECommonInputType.Gamepad then
    self:SetInlayMaskVisible(false)
  end
  self:RefreshStashPageKeys()
end

function M:SetInlayMaskVisible(bShow)
  SeasonBagUI.Show(self.MaskBlack, true == bShow, true)
  self.bInlayMaskVisible = true == bShow and IsValid(self.MaskBlack)
end

function M:DismissInlayMask()
  if not self.bInlayMaskVisible then
    return false
  end
  self:SetInlayMaskVisible(false)
  return true
end

function M:OnGamepadFocusTargetChanged(Target)
  if not self.bInlayMaskVisible or not IsValid(Target) then
    return false
  end
  local Craft = self.CraftWidget
  if not IsValid(Craft) then
    return false
  end
  local CraftTarget = Craft.GetGamepadFocusTarget and Craft:GetGamepadFocusTarget()
  if Target == CraftTarget or UIUtils.HasAnyFocus(Craft) then
    return self:DismissInlayMask()
  end
  return false
end

function M:HandleInlayMaskBackKey(KeyName)
  if not (KeyName == UIConst.GamePadKey.FaceButtonRight and UIUtils.IsGamepadInput()) or not self.bInlayMaskVisible then
    return false
  end
  self:DismissInlayMask()
  local Craft = self.CraftWidget
  if IsValid(Craft) and Craft.FocusInlayGrooveOnBack then
    Craft:FocusInlayGrooveOnBack()
  end
  return true
end

function M:ForEachSelectionContent(State, Visitor)
  SeasonBagListUI.ForEachSelectionContent(self.Cache, State, Visitor)
end

function M:RefreshUnlockPage(Page)
  local bUnlockPage = Page and Page.bCanUnlock == true
  local Switcher = SeasonBagUI.Get(self, "WS_List")
  if IsValid(Switcher) then
    Switcher:SetActiveWidgetIndex(bUnlockPage and 1 or 0)
  end
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Panel_Add"), bUnlockPage)
  local AddButton = SeasonBagUI.Get(self, "Btn_Add")
  SeasonBagUI.Show(AddButton, bUnlockPage, true)
  if bUnlockPage and IsValid(AddButton) and not self.bUnlockButtonShown then
    AddButton:SwitchNormalAnimation()
    self.bUnlockButtonShown = true
  elseif not bUnlockPage then
    self.bUnlockButtonShown = false
  end
  if bUnlockPage then
    local Empty = SeasonBagUI.Get(self, "Empty")
    SeasonBagUI.SetText(SeasonBagUI.Get(Empty, "Text_Empty"), GText("UI_SeasonBag_StashNoMore"))
  end
  local Cost = SeasonBagUI.Get(self, "Cost")
  if not (bUnlockPage and IsValid(Cost)) or not Cost.InitContent then
    return
  end
  local ResourceId, Count
  for Id, Num in pairs(Page.UnlockResource or {}) do
    ResourceId, Count = Id, Num
    break
  end
  if ResourceId and (self.UnlockResourceId ~= ResourceId or self.UnlockResourceCount ~= Count) then
    Cost:InitContent({
      ResourceId = ResourceId,
      Numerator = Count,
      bShowDenominator = false,
      IsGamePadIconVisible = false,
      Owner = self
    })
    self.UnlockResourceId, self.UnlockResourceCount = ResourceId, Count
  end
  if ResourceId and Cost.SetIsEnough then
    local Model = SeasonBagController:GetModel()
    local Owned = Model and SeasonBagCraftModel.GetResourceCount(Model, ResourceId)
    Cost:SetIsEnough(nil == Owned or Count <= Owned)
  end
end

function M:FitCraftTabs()
  local Tab = self.CraftTab
  local Scroll = IsValid(Tab) and Tab.EMScrollBox_0
  local List = IsValid(Tab) and Tab.List_Tab
  if not IsValid(Scroll) or not IsValid(List) then
    return
  end
  local Bar = Scroll:GetParent()
  if not IsValid(Bar) then
    return
  end
  local ScrollIndex = Bar:GetChildIndex(Scroll)
  local Left = Bar:GetChildAt(0)
  local Line = Bar:GetChildAt(ScrollIndex - 1)
  local Right = Bar:GetChildAt(ScrollIndex + 1)
  if not (not (ScrollIndex < 2) and IsValid(Left) and IsValid(Right) and IsValid(Line)) or not IsValid(Line.Slot) then
    return
  end
  local Count = List:GetChildrenCount()
  if 0 == Count then
    return
  end
  local GetSize = UE4.USlateBlueprintLibrary.GetLocalSize
  local BarSize = GetSize(Bar:GetCachedGeometry())
  local LinePadding = Line.Slot.Padding
  local Width = BarSize.X - GetSize(Left:GetCachedGeometry()).X - GetSize(Right:GetCachedGeometry()).X - GetSize(Line:GetCachedGeometry()).X - LinePadding.Left - LinePadding.Right
  if Width <= 0 or BarSize.Y <= 0 then
    return
  end
  local Size = UE4.FVector2D(math.floor(Width / Count), BarSize.Y)
  for Index = 0, Count - 1 do
    local Child = List:GetChildAt(Index)
    if IsValid(Child) and Child.SetFitSize then
      Child:SetFitSize(Size)
    end
  end
end

function M:RefreshTabs(State)
  self.bRefreshing = true
  if IsValid(self.MainTab) and self.MainTab.SelectTab then
    local MainIndex = (State.bRecycleOnly or State.LeftPanel == SeasonBagCommon.LeftPanel.Craft) and 2 or 1
    if self.MainTab.CurrentTab ~= MainIndex then
      self.MainTab:SelectTab(MainIndex)
    end
  end
  if IsValid(self.CraftTab) and self.CraftTab.SelectTab then
    for Index, Kind in ipairs(SeasonBagCommon.CraftOrder) do
      if Kind == State.CraftType then
        if self.CraftTab.CurrentTab ~= Index then
          self.CraftTab:SelectTab(Index)
        end
        break
      end
    end
  end
  self.bRefreshing = false
end

function M:RefreshStashPages(State)
  if not IsValid(self.PageList) then
    return
  end
  local Pages = SeasonBagController:GetModel():GetPages(SeasonBagCommon.ContainerType.Stash)
  local bRebuild = #self.PageContents ~= #Pages
  if bRebuild then
    self.PageList:ClearListItems()
    self.PageContents = {}
  end
  for Index, Page in ipairs(Pages) do
    local Selected = Page.PageIndex == State.StashPageIndex
    if bRebuild then
      local Content = SeasonBagUI.Content({
        Page = Page,
        IsSelected = Selected,
        OwnerPanel = self
      })
      self.PageContents[Index] = Content
      self.PageList:AddItem(Content)
    else
      local Content = self.PageContents[Index]
      Content.Page = Page
      Content.IsSelected = Selected
      if IsValid(Content.EntryWidget) then
        Content.EntryWidget:OnListItemObjectSet(Content)
      end
    end
  end
end

function M:EnsureCraftWidget(Kind)
  if IsValid(self.CraftWidget) and self.LoadedCraftType == Kind then
    return
  end
  self:ClearCraftWidget()
  local Anchor = SeasonBagUI.Get(self, "Anchor_Panel")
  if not IsValid(Anchor) then
    return
  end
  local Widget = SeasonBagUI.Create(self, SeasonBagUI.GetCraftPath(SeasonBagController:IsPC(), Kind))
  if not IsValid(Widget) then
    return
  end
  if not Widget.Init or not Widget.Refresh then
    Widget:RemoveFromParent()
    self.OwnerPanel:ReportRequestResult(false, SeasonBagCommon.Reason.ViewBindingMissing)
    return
  end
  local Slot = Anchor:AddChild(Widget)
  Widget:Init(self.OwnerPanel, self.BagTipsType)
  if not IsValid(Slot) then
    if Widget.DetachCraftPanel then
      Widget:DetachCraftPanel()
    end
    Widget:RemoveFromParent()
    return
  end
  Slot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
  Slot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
  self.CraftWidget, self.LoadedCraftType = Widget, Kind
end

function M:OnMainTab(Widget, Tab)
  if not self.bRefreshing and Tab then
    local SoundObject = Widget
    if not IsValid(SoundObject) then
      SoundObject = self
    end
    AudioManager(self):PlayUISound(SoundObject, MainTabClickSoundEvent, nil, nil)
    SeasonBagController:SetLeftPanel(Tab.TabId)
    if Tab.TabId == "Craft" and self.CraftWidget and self.CraftWidget.InitGamepadFocusWidget then
      self.CraftWidget:InitGamepadFocusWidget()
    end
  end
end

function M:OnCraftTab(Widget, Tab)
  if not self.bRefreshing and Tab then
    SeasonBagController:SetCraftType(Tab.TabId)
  end
end

function M:OnStashPage(Page)
  if Page then
    AudioManager(self):PlayUISound(self, StashPageClickSoundEvent, nil, nil)
  end
  local Ok, Reason
  if Page.bUnlocked or Page.bCanUnlock then
    Ok, Reason = SeasonBagController:SelectPage(SeasonBagCommon.ContainerType.Stash, Page.PageIndex)
  else
    return
  end
  if self.OwnerPanel then
    self.OwnerPanel:ReportRequestResult(Ok, Reason)
  end
end

function M:OnItemClicked(Info)
  if self.OwnerPanel then
    return self.OwnerPanel:OnItemClicked(Info)
  end
end

function M:OnSort()
  if self.OwnerPanel then
    self.OwnerPanel:ReportRequestResult(SeasonBagController:RequestSort(SeasonBagCommon.ContainerType.Stash, SeasonBagController.StashPageIndex))
  end
end

function M:OnUnlock()
  if self.OwnerPanel then
    self.OwnerPanel:ReportRequestResult(SeasonBagController:RequestUnlockStashPage(SeasonBagController.StashPageIndex))
  end
end

function M:ClearCraftWidget()
  if IsValid(self.CraftWidget) then
    if self.CraftWidget.DetachCraftPanel then
      self.CraftWidget:DetachCraftPanel()
    end
    self.CraftWidget:RemoveFromParent()
  end
  self.CraftWidget, self.LoadedCraftType = nil, nil
end

function M:OnStashEntryInitialized(Content, Entry)
  local StashList = self.Cache and self.Cache.List
  if not IsValid(StashList) then
    return
  end
  local ItemCount = StashList:GetNumItems()
  if ItemCount ~= self.StashLayoutItemCount and UIUtils.GetTileViewContentMaxCount(StashList, "X") > 0 then
    self.StashLayoutItemCount = ItemCount
  end
end

function M:Detach()
  self:SetInlayMaskVisible(false)
  self.bCraftActive, self.bPanelEntered, self.bUnlockButtonShown = false, false, false
  self.UnlockResourceId, self.UnlockResourceCount, self.StashLayoutItemCount = nil, nil, nil
  if IsValid(self.In) and self:IsAnimationPlaying(self.In) then
    self:StopAnimation(self.In)
  end
  self:ClearCraftWidget()
  SeasonBagUI.UnbindAll(self)
  SeasonBagUI.UnbindTabs(self.MainTab)
  SeasonBagUI.UnbindTabs(self.CraftTab)
  local StashList = self.Cache and self.Cache.List
  if IsValid(StashList) then
    StashList.BP_OnEntryInitialized:Remove(self, self.OnStashEntryInitialized)
  end
  SeasonBagListUI.Clear(self.Cache)
  if IsValid(self.PageList) then
    self.PageList:ClearListItems()
  end
  for _, Content in ipairs(self.PageContents or {}) do
    Content.OwnerPanel = nil
  end
  self.OwnerPanel, self.Cache, self.MainTab, self.CraftTab, self.PageList, self.PageContents, self.BagTipsType = nil, nil, nil, nil, nil, {}, nil
  self.MaskBlack, self.bInlayMaskVisible = nil, false
end

function M:Destruct()
  self:Detach()
  self.Bindings, self.bRefreshing = nil, nil
end

return M
