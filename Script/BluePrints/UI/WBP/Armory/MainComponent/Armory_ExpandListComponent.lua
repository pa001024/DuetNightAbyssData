require("UnLua")
local ArmoryUtils = require("BluePrints.UI.WBP.Armory.ArmoryUtils")
local UIUtils = require("Utils.UIUtils")
local M = {}

function M:Construct()
  if self.PetExpandSortState then
    self:UpdatePetExpandSortLayer(false)
  end
  self.PetExpandSortState = nil
  self.CharFilterTags, self.CharFilterNames = UIUtils.GetAllElementTypes()
  self.CharFilterIcons = {}
  for key, Tag in pairs(self.CharFilterTags) do
    local IconName = "Armory_" .. Tag
    table.insert(self.CharFilterIcons, "/Game/UI/Texture/Dynamic/Atlas/Armory/T_" .. IconName .. ".T_" .. IconName)
  end
  self.MeleeFilterTags, self.MeleeFilterNames, self.RangedFilterTags, self.RangedFilterNames = UIUtils.GetAllWeaponTags()
  self.MeleeFilterIcons, self.Melee2Icon, self.RangedFilterIcons, self.Ranged2Icon = UIUtils.GetAllWeaponTagIcons()
  self.Btn_Selective:BindEventOnClicked(self, self.OnExpandListButtonClicked)
  self.IsListExpanded = false
end

function M:CreateWeaponFilterTags()
  if not self.ComparedWeaponName or not self[self.ComparedWeaponName] then
    return
  end
  
  local function _concat(FromTable, ToTable)
    table.move(FromTable, 1, #FromTable, #ToTable + 1, ToTable)
  end
  
  self.WeaponFilterTags = {}
  self.WeaponFilterNames = {}
  self.WeaponFilterIcons = {}
  if self.bFromArchive then
    if self[self.ComparedWeaponName]:HasTag(CommonConst.WeaponType.MeleeWeapon) then
      _concat(self.MeleeFilterTags, self.WeaponFilterTags)
      _concat(self.MeleeFilterNames, self.WeaponFilterNames)
      _concat(self.MeleeFilterIcons, self.WeaponFilterIcons)
    else
      _concat(self.RangedFilterTags, self.WeaponFilterTags)
      _concat(self.RangedFilterNames, self.WeaponFilterNames)
      _concat(self.RangedFilterIcons, self.WeaponFilterIcons)
    end
  else
    _concat(self.MeleeFilterTags, self.WeaponFilterTags)
    _concat(self.RangedFilterTags, self.WeaponFilterTags)
    _concat(self.MeleeFilterNames, self.WeaponFilterNames)
    _concat(self.RangedFilterNames, self.WeaponFilterNames)
    _concat(self.MeleeFilterIcons, self.WeaponFilterIcons)
    _concat(self.RangedFilterIcons, self.WeaponFilterIcons)
  end
end

function M:InitUIInfo()
  if self.bFromArchive then
    self.Arr_OrderBy = {
      "UI_LEVEL_SELECT"
    }
    self.CommonOrderByAttrNames = {
      "SortPriority",
      "UnitId"
    }
  else
    self.Arr_OrderBy = {
      "UI_LEVEL_SELECT"
    }
    self.CommonOrderByAttrNames = {
      "Level",
      "SortPriority",
      "UnitId"
    }
  end
  self.CharOrderByDisplayNames = self.Arr_OrderBy
  self.MeleeOrderByDisplayNames = self.Arr_OrderBy
  self.RangedOrderByDisplayNames = self.Arr_OrderBy
  self.WeaponOrderByDisplayNames = self.Arr_OrderBy
  self.PetOrderByDisplayNames = {
    "UI_LEVEL_SELECT",
    "UI_RARITY_NAME"
  }
  self.ResourcePetOrderByDisplayNames = {
    "UI_RARITY_NAME",
    "Pet_Affix_Type",
    "Pet_Affix"
  }
  self.CharOrderByAttrNames = self.CommonOrderByAttrNames
  self.MeleeOrderByAttrNames = self.CommonOrderByAttrNames
  self.RangedOrderByAttrNames = self.CommonOrderByAttrNames
  self.WeaponOrderByAttrNames = self.CommonOrderByAttrNames
  self.PetOrderByAttrNames = {
    "BreakNum",
    "Level",
    "Rarity",
    "SortPriority",
    "UnitId"
  }
  self.ResourcePetOrderByAttrNames = {
    "_PetEntryRarity",
    "_PetEntryId",
    "SortPriority",
    "UnitId"
  }
end

function M:CreateFilters(InTags, InTexts, InIcons, ExcelWeaponTags)
  local Filters = {}
  for i, value in ipairs(InTags) do
    table.insert(Filters, {
      Tag = value,
      Text = InTexts[i],
      Icon = InIcons[i],
      bShowRecommend = ExcelWeaponTags and CommonUtils.HasValue(ExcelWeaponTags, value)
    })
  end
  return Filters
end

function M:OnBackKeyDown()
  if not self.IsListExpanded then
    return
  end
  return self:OnBackBtnClicked()
end

function M:OnBackBtnClicked()
  if not self.IsListExpanded then
    return
  end
  self:ExpandList(false)
end

function M:OnExpandListButtonClicked()
  self:OnExpandListKeyDown()
end

function M:OnExpandListKeyDown()
  self:ExpandList(not self.IsListExpanded)
end

function M:ResetMainTabStyle(IsListExpanded)
  if IsListExpanded then
    local MainTabName = self.CurMainTab.Name
    local TitleName = ""
    local RoleName = ""
    if MainTabName == ArmoryUtils.ArmoryMainTabNames.Char then
      TitleName = GText("UI_Armory_Replace_Character") .. "/"
      RoleName = self.CharMain_CmpContent.UnitName
    elseif MainTabName == ArmoryUtils.ArmoryMainTabNames.Pet then
      if 1 == self.CurPetTabIdx then
        TitleName = GText("UI_Armory_Replace_Pet") .. "/"
      else
        TitleName = ""
      end
      RoleName = self.PetMain_CmpContent.UnitName
    else
      TitleName = GText("UI_Armory_Replace_Weapon") .. "/"
      RoleName = self[self.CmpContentName].UnitName
    end
    if self.IsPreviewMode then
      TitleName = GText("UI_Preview_Switch") .. "/"
    end
    self.TitleName = TitleName .. RoleName
    self:UpdateMainTabs({})
    self.Tab_Arm:UpdateTopTitle(self.TitleName)
    if not self.IsPC then
      self.Tab_Arm.Panel_Tab:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    end
  else
    self:InitMainTabsStyle(self.MainTabsStyle, true)
    local CurMainTabIdx = self.MainTabName2Idx[self.CurMainTab.Name]
    self:UpdateMainTabs(self.MainTabs)
    if CurMainTabIdx then
      self.Tab_Arm:SelectTab(CurMainTabIdx)
    end
  end
end

function M:SetReceivedEvent(IsReceive)
  self.ComponentReceivedEvent.Back = IsReceive
  self.ComponentReceivedEvent.WheelScroll = IsReceive
  self.ComponentReceivedEvent.OnClose = IsReceive
  self.ComponentReceivedEvent.ReceiveEnterState = IsReceive
  self.ComponentReceivedEvent.RoleUp = IsReceive
  self.ComponentReceivedEvent.RoleDown = IsReceive
  self.ComponentReceivedEvent.OnLeftThumbstickKeyDown = IsReceive
  self.ComponentReceivedEvent.OnLeftThumbstickKeyUp = IsReceive
  self.ComponentReceivedEvent.InitKeySetting = IsReceive
  self.ComponentReceivedEvent.GetDesiredFocusTargetInfo = IsReceive
  self.ComponentReceivedEvent.OnGetSubUINavigationInfo = IsReceive
  self.ComponentReceivedEvent.SelectRoleListItem = IsReceive
end

function M:UpdatePetExpandSortLayer(bPet)
  local Listing = self.Selective_Listing
  local SortPanel = Listing.Panel_Sort
  local State = self.PetExpandSortState
  if not bPet then
    if not State then
      return
    end
    local ListSlot = State.Parent.Slot
    local Offsets = ListSlot:GetOffsets()
    Offsets.Bottom = State.Bottom
    ListSlot:SetOffsets(Offsets)
    SortPanel:RemoveFromParent()
    local Slot = State.Parent:AddChildToVerticalBox(SortPanel)
    local Size = FSlateChildSize()
    Size.Value, Size.SizeRule = State.SizeValue, State.SizeRule
    Slot:SetSize(Size)
    local Padding = FMargin()
    Padding.Left, Padding.Top, Padding.Right, Padding.Bottom = State.Left, State.Top, State.Right, State.PaddingBottom
    Slot:SetPadding(Padding)
    Slot:SetHorizontalAlignment(State.HorizontalAlignment)
    Slot:SetVerticalAlignment(State.VerticalAlignment)
    self.PetExpandSortState = nil
    return
  end
  if State then
    return
  end
  local Parent = SortPanel:GetParent()
  if not Parent or Parent == Listing.Panel_List or Parent:GetChildIndex(SortPanel) ~= Parent:GetChildrenCount() - 1 then
    return
  end
  SortPanel:ForceLayoutPrepass()
  local Height = SortPanel:GetDesiredSize().Y
  if Height <= 0 then
    return
  end
  local OldSlot = SortPanel.Slot
  local ListSlot = Parent.Slot
  local Offsets = ListSlot:GetOffsets()
  local Anchors = ListSlot:GetAnchors()
  local Alignment = ListSlot:GetAlignment()
  self.PetExpandSortState = {
    Parent = Parent,
    Bottom = Offsets.Bottom,
    SizeValue = OldSlot.Size.Value,
    SizeRule = OldSlot.Size.SizeRule,
    Left = OldSlot.Padding.Left,
    Top = OldSlot.Padding.Top,
    Right = OldSlot.Padding.Right,
    PaddingBottom = OldSlot.Padding.Bottom,
    HorizontalAlignment = OldSlot.HorizontalAlignment,
    VerticalAlignment = OldSlot.VerticalAlignment
  }
  SortPanel:RemoveFromParent()
  local SortSlot = Listing.Panel_List:AddChildToCanvas(SortPanel)
  local SortAnchors = FAnchors()
  SortAnchors.Minimum = FVector2D(Anchors.Minimum.X, Anchors.Maximum.Y)
  SortAnchors.Maximum = FVector2D(Anchors.Maximum.X, Anchors.Maximum.Y)
  SortSlot:SetAnchors(SortAnchors)
  SortSlot:SetAlignment(FVector2D(Alignment.X, 1))
  local SortOffsets = FMargin()
  SortOffsets.Left, SortOffsets.Top = Offsets.Left, -Offsets.Bottom
  SortOffsets.Right, SortOffsets.Bottom = Offsets.Right, Height
  SortSlot:SetOffsets(SortOffsets)
  SortSlot:SetZOrder(ListSlot:GetZOrder() + 1)
  Offsets.Bottom = Offsets.Bottom + Height
  ListSlot:SetOffsets(Offsets)
end

function M:ExpandList(IsListExpanded)
  if IsListExpanded then
    self.IsListExpanded = true
    self.ExcelWeaponTags = nil
    self:SetReceivedEvent(IsListExpanded)
    self:ResetMainTabStyle(IsListExpanded)
    if self.CurMainTab.Name == ArmoryUtils.ArmoryMainTabNames.Melee or self.CurMainTab.Name == ArmoryUtils.ArmoryMainTabNames.Ranged then
      self.ExcelWeaponTags = UIUtils.GetExcelWeaponTags(self.ComparedChar.CharId)
    end
    self:CreateWeaponFilterTags()
    if self[self.CurMainTab.Name .. "FilterTags"] then
      self.Filters = self:CreateFilters(self[self.CurMainTab.Name .. "FilterTags"], self[self.CurMainTab.Name .. "FilterNames"], self[self.CurMainTab.Name .. "FilterIcons"], self.ExcelWeaponTags)
    else
      self.Filters = nil
    end
    self.Selective_Listing:BindEvents(self, {
      OnListItemClicked = self.OnExpandListItemClicked,
      OnListItemSelectionChanged = self.OnExpandListItemSelectionChanged,
      OnEntryInitialized = self.OnExpandListEntryInitialized,
      SortFuncion = self.ExpandList_SortItemContents,
      FilterFunction = self.FilterItemContents
    })
    local OrderByDisplayNames
    local DefaultSortIdx = 1
    if self.CurMainTab.Name == ArmoryUtils.ArmoryMainTabNames.Pet and self.PetItemContentsArray == self.ResourcePetItemContentsArray then
      OrderByDisplayNames = self.ResourcePetOrderByDisplayNames
      DefaultSortIdx = 3
    else
      OrderByDisplayNames = self[self.CurMainTab.Name .. "OrderByDisplayNames"]
    end
    local ItemContents = self[self.CurMainTab.Name .. "ItemContentsArray"]
    if self.CurMainTab.Name == ArmoryUtils.ArmoryMainTabNames.Melee or self.CurMainTab.Name == ArmoryUtils.ArmoryMainTabNames.Ranged then
      ItemContents = self.WeaponItemContentsArray
    end
    self.Selective_Listing:Init(self, {
      Filters = self.Filters,
      OrderByDisplayNames = OrderByDisplayNames,
      SortIdx = self:GetCurSortIdx() or DefaultSortIdx,
      SortType = self:GetCurSortType() or CommonConst.DESC,
      ItemContents = ItemContents
    })
    self:UpdatePetExpandSortLayer(self.CurMainTab.Name == ArmoryUtils.ArmoryMainTabNames.Pet)
    if 3 == DefaultSortIdx then
      self.Selective_Listing.Common_Sort_List:SelectItem(self:GetCurSortIdx() or DefaultSortIdx)
    end
    local LastCameraTags = self.ActorController.LastCameraTags
    if LastCameraTags then
      self.LastCameraTagsBeforeExpandList = {
        table.unpack(LastCameraTags)
      }
      self.ActorController:SetArmoryCameraTag(LastCameraTags[1], LastCameraTags[2], "Switch", LastCameraTags[4])
    end
    self.Tab_L_Visibility = self.Tab_L:GetVisibility()
    self.Panel_SubTab_Visibility = self.Panel_SubTab:GetVisibility()
    self.Tab_PetAlive_Visibility = self.Tab_PetAlive:GetVisibility()
    self.Tab_PetAlive:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self:HideLeftPanels(IsListExpanded)
    if self.CurMainTab.Name == ArmoryUtils.ArmoryMainTabNames.Char then
      self.Selective_Listing:SetEmptyStateText(GText("UI_Armory_Char_Empty"))
    elseif self.CurMainTab.Name == ArmoryUtils.ArmoryMainTabNames.Pet then
      self.Selective_Listing:SetEmptyStateText(GText("UI_Armory_Pet_Empty"))
    else
      self.Selective_Listing:SetEmptyStateText(GText("UI_Armory_Weapon_Empty"))
    end
    self.Selective_Listing:PlayInAnim()
    self.Selective_Listing:SetFocusToList()
    if self.IsPC then
      self:InitKeySetting()
    end
  else
    self.IsListExpanded = false
    self:UpdatePetExpandSortLayer(false)
    self.Selective_Listing:PlayOutAnim()
    self:PlayAnimation(self.RoleList_In)
    self:PlayAnimation(self.BG_BackFirst)
    self.Panel_SubTab:SetVisibility(self.Tab_L_Visibility)
    self.Tab_L:SetVisibility(self.Panel_SubTab_Visibility)
    self.Tab_PetAlive:SetVisibility(self.Tab_PetAlive_Visibility)
    self:SetReceivedEvent(IsListExpanded)
    self:ResetMainTabStyle(IsListExpanded)
    local LastCameraTags = self.ActorController.LastCameraTags
    if LastCameraTags then
      local CameraTags = {
        table.unpack(LastCameraTags)
      }
      if "Switch" == CameraTags[3] then
        CameraTags[3] = self.LastCameraTagsBeforeExpandList[3]
      end
      self.ActorController:SetArmoryCameraTag(table.unpack(CameraTags))
    end
    self:SetAllReddotRead()
    self:SortItemContents()
    self:InitRoleList()
    if self.GetDesiredFocusTargetInfo then
      local Info = {}
      self:GetDesiredFocusTargetInfo(Info)
      if Info.Widget then
        Info.Widget:SetFocus()
      else
        self:SetFocus()
      end
    end
    if self.IsPC then
      self:InitKeySetting()
    end
  end
  if self.IsPC and self.CurMainTab.Name == ArmoryUtils.ArmoryMainTabNames.Pet and self.CurrentSubUI and self.CurrentSubUI.RefreshHidePetVisibility then
    self.CurrentSubUI:RefreshHidePetVisibility()
  end
end

function M:UpdataExpandList()
end

function M:OnWeaponGradeLevelUp()
  if not self.IsListExpanded then
    return
  end
end

function M:OnExpandListItemClicked(Content)
  if not self.IsListExpanded then
    return
  end
  if not Content.Uuid then
    return
  end
  self:CallFunctionByName(self.CurMainTab.Name .. "Main_OnRoleListItemClicked", Content)
end

function M:SelectRoleListItem(Content)
  if not self.IsListExpanded then
    return
  end
  self:CallFunctionByName(self.CurMainTab.Name .. "Main_SelectRoleListItem", Content)
  self:ResetMainTabStyle(self.IsListExpanded)
  self:HideLeftPanels()
end

function M:OnExpandListItemSelectionChanged(Content, IsSelected)
  if not self.IsGamepadInput or not IsSelected then
    return
  end
  self:OnExpandListItemClicked(Content)
end

function M:OnExpandListEntryInitialized(Content, Widget)
  if self.CurMainTab.Name == ArmoryUtils.ArmoryMainTabNames.Pet and not Content.IsResourcePet then
    Widget:SetLevel(Content.Level)
  end
end

function M:HideLeftPanels()
  self.Tab_L:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.Panel_SubTab:SetVisibility(UIConst.VisibilityOp.Collapsed)
end

function M:InitRoleList()
  if self.IsListExpanded then
    self.Selective_Listing:Resort()
  end
end

function M:Replaced_SortItemContent(InOutContentArray)
  if not self:GetCurSortIdx() then
    return
  end
  self:ExpandList_SortItemContents(InOutContentArray, self:GetCurSortIdx(), self:GetCurSortType())
end

function M:Replaced_CharMain_SortItemContents()
  self:Replaced_SortItemContent(self.CharItemContentsArray)
end

function M:Replaced_MeleeMain_SortItemContents()
  self:Replaced_SortItemContent(self.WeaponItemContentsArray)
end

function M:Replaced_RangedMain_SortItemContents()
  self:Replaced_SortItemContent(self.WeaponItemContentsArray)
end

function M:Replaced_WeaponMain_SortItemContents()
  self:Replaced_SortItemContent(self.WeaponItemContentsArray)
end

function M:Replaced_PetMain_SortItemContents()
  self:Replaced_SortItemContent(self.PetItemContentsArray)
end

function M:SetCurSortType(SortType)
  if self.CurMainTab.Name == ArmoryUtils.ArmoryMainTabNames.Pet and self.PetItemContentsArray == self.ResourcePetItemContentsArray then
    rawset(self, "Resource" .. self.CurMainTab.Name .. "SortType", SortType)
    return
  end
  rawset(self, self.CurMainTab.Name .. "SortType", SortType)
end

function M:GetCurSortType()
  if self.CurMainTab.Name == ArmoryUtils.ArmoryMainTabNames.Pet and self.PetItemContentsArray == self.ResourcePetItemContentsArray then
    return rawget(self, "Resource" .. self.CurMainTab.Name .. "SortType")
  end
  return rawget(self, self.CurMainTab.Name .. "SortType")
end

function M:SetCurSortIdx(SortIdx)
  if self.CurMainTab.Name == ArmoryUtils.ArmoryMainTabNames.Pet and self.PetItemContentsArray == self.ResourcePetItemContentsArray then
    rawset(self, "Resource" .. self.CurMainTab.Name .. "SortIdx", SortIdx)
    return
  end
  rawset(self, self.CurMainTab.Name .. "SortIdx", SortIdx)
end

function M:GetCurSortIdx()
  if self.CurMainTab.Name == ArmoryUtils.ArmoryMainTabNames.Pet and self.PetItemContentsArray == self.ResourcePetItemContentsArray then
    return rawget(self, "Resource" .. self.CurMainTab.Name .. "SortIdx")
  end
  return rawget(self, self.CurMainTab.Name .. "SortIdx")
end

function M:ExpandList_SortItemContents(InOutContentArray, SortIdx, SortType)
  if not self:GetCurSortIdx() then
    local SortFuncName = self.CurMainTab.Name .. "Main_SortItemContents"
    rawset(self, SortFuncName, self["Replaced_" .. SortFuncName])
  end
  self:SetCurSortIdx(SortIdx)
  self:SetCurSortType(SortType)
  if self.CurMainTab.Name == ArmoryUtils.ArmoryMainTabNames.Pet and self.PetItemContentsArray == self.ResourcePetItemContentsArray and 3 == SortIdx then
    ArmoryUtils:SortEntryPets(InOutContentArray, 3, SortType == CommonConst.DESC)
    return
  end
  local FirtContent = self[self.CurMainTab.Name .. "Main_CurContent"]
  local SortAttrNames
  local Func = self[self.CurMainTab.Name .. "_GetSortAttrNames"]
  if Func then
    SortAttrNames = Func(self, SortIdx)
  else
    SortAttrNames = self:Common_GetSortAttrNames(SortIdx)
  end
  ArmoryUtils:SortItemContents(InOutContentArray, SortAttrNames, SortType, FirtContent, function(a, b)
    if a.IsOwned or b.IsOwned then
      return ArmoryUtils.IsOwnedCmpFunc(a, b)
    end
    if a.Unlockable ~= b.Unlockable then
      if a.Unlockable then
        return true
      else
        return false
      end
    end
  end)
end

function M:Common_GetSortAttrNames(SortIdx)
  local OrderAttrNames = self[self.CurMainTab.Name .. "OrderByAttrNames"]
  local SortAttrNames = {
    OrderAttrNames[SortIdx]
  }
  for index, value in ipairs(OrderAttrNames) do
    if index ~= SortIdx then
      table.insert(SortAttrNames, value)
    end
  end
  return SortAttrNames
end

function M:Pet_GetSortAttrNames(SortIdx)
  local SortAttrNames
  if self.PetItemContentsArray == self.UseablePetItemContentsArray then
    local OrderByAttrNames = self.PetOrderByAttrNames
    if 2 == SortIdx then
      SortAttrNames = {"Rarity"}
      for index, value in ipairs(OrderByAttrNames) do
        if value ~= SortAttrNames[1] then
          table.insert(SortAttrNames, value)
        end
      end
    else
      SortAttrNames = OrderByAttrNames
    end
  elseif 1 == SortIdx then
    SortAttrNames = self.ResourcePetOrderByAttrNames
  else
    SortAttrNames = {
      "_PetEntryId"
    }
    for index, value in ipairs(self.ResourcePetOrderByAttrNames) do
      if value ~= SortAttrNames[1] then
        table.insert(SortAttrNames, value)
      end
    end
  end
  return SortAttrNames
end

function M:FilterItemContents(InContentArray, FilterIdxes)
  local TabName = self.CurMainTab.Name
  local FilteredItems = {}
  local FilterFunc
  if TabName == ArmoryUtils.ArmoryMainTabNames.Char then
    function FilterFunc(FilterTag, Content)
      local Data = DataMgr.BattleChar[Content.UnitId]
      
      return FilterTag == Data.Attribute
    end
  elseif TabName == ArmoryUtils.ArmoryMainTabNames.Melee or TabName == ArmoryUtils.ArmoryMainTabNames.Ranged or TabName == ArmoryUtils.ArmoryMainTabNames.Weapon then
    function FilterFunc(FilterTag, Content)
      local Data = DataMgr.BattleWeapon[Content.UnitId]
      
      local Tags = Data and Data.WeaponTag
      if not Tags then
        return
      end
      for key, value in pairs(Tags) do
        if value == FilterTag then
          return true
        end
      end
    end
  elseif TabName == ArmoryUtils.ArmoryMainTabNames.Pet then
    function FilterFunc()
      return true
    end
  end
  if FilterFunc then
    for _, Content in ipairs(InContentArray) do
      if FilterIdxes and next(FilterIdxes) then
        for _, Idx in ipairs(FilterIdxes) do
          local Tag = self[TabName .. "FilterTags"][Idx]
          if FilterFunc(Tag, Content) then
            table.insert(FilteredItems, Content)
            break
          end
        end
      else
        table.insert(FilteredItems, Content)
      end
    end
  end
  local bShowSubTile = false
  if FilterIdxes and 1 == #FilterIdxes then
    local Tag = self[TabName .. "FilterTags"][FilterIdxes[1]]
    if self.ExcelWeaponTags and CommonUtils.HasValue(self.ExcelWeaponTags, Tag) then
      bShowSubTile = true
    end
  end
  if bShowSubTile then
    self.Selective_Listing:SetSubTitle(GText("UI_Armory_CharExcelWeapon"))
  else
    self.Selective_Listing:SetSubTitle()
  end
  return FilteredItems
end

function M:OnArmoryModClosed(Type, Tag)
  if not self.IsListExpanded then
    return
  end
  self:UpdateMontageAndCamera()
end

function M:RealClose()
  if not self.IsListExpanded then
    return
  end
  self:ExpandList(false)
end

function M:ReceiveEnterState(StackAction)
  if not self.IsListExpanded then
    return
  end
end

function M:InitKeySetting()
  if not self.IsListExpanded then
    return
  end
  self:InitKeySettingCommon()
  self:CallFunctionByName("ExpandList_" .. self.CurMainTab.Name .. "Main_InitKeySetting", self.KeyDownEvents, self.KeyUpEvents, self.BottomKeyInfo)
  self:UpdateBottomKeyInfo(self.BottomKeyInfo)
end

function M:ExpandList_CharMain_InitKeySetting(KeyDownEvents, KeyUpEvents, BottomKeyInfo)
  if not self.bHideSquadBuildBtn or not self.IsPreviewMode then
    self:AddKeyEvents(KeyDownEvents, self.MenuKeyDownEvents)
  end
  self:AddKeyEvents(KeyDownEvents, self.LeftThumbstickKeyDownEvents, self.CommonKeyDownEvents)
  if self.CurSubTab.Name == ArmoryUtils.ArmorySubTabNames.Attribute and not self.AttributeButtonStyleParams[1].ForbidBtn and not self.IsPreviewMode then
    self:AddKeyEvents(KeyDownEvents, self.UpgradeKeyDownEvents)
  end
  self.InGearKeyDownEvents = {}
  self:AddKeyEvent(self.InGearKeyDownEvents, self.OnSetInGear, UIConst.GamePadKey.FaceButtonTop)
  self:AddKeyEvents(KeyUpEvents, self.InGearKeyDownEvents)
  table.insert(BottomKeyInfo, self.ESCKeyInfoList)
end

function M:ExpandList_MeleeMain_InitKeySetting(KeyDownEvents, KeyUpEvents, BottomKeyInfo)
  self:ExpandList_WeaponMain_InitKeySetting(KeyDownEvents, KeyUpEvents, BottomKeyInfo)
end

function M:ExpandList_RangedMain_InitKeySetting(KeyDownEvents, KeyUpEvents, BottomKeyInfo)
  self:ExpandList_WeaponMain_InitKeySetting(KeyDownEvents, KeyUpEvents, BottomKeyInfo)
end

function M:ExpandList_WeaponMain_InitKeySetting(KeyDownEvents, KeyUpEvents, BottomKeyInfo)
  if not self.bHideSquadBuildBtn or not self.IsPreviewMode then
    self:AddKeyEvents(KeyDownEvents, self.MenuKeyDownEvents)
  end
  self:AddKeyEvents(KeyDownEvents, self.LeftThumbstickKeyDownEvents, self.CommonKeyDownEvents)
  self:AddKeyEvents(KeyUpEvents, self.LeftThumbstickKeyUpEvents)
  if self.WeaponTag ~= CommonConst.ArmoryTag.UWeapon and not self.IsPreviewMode and self.CurSubTab.Name == ArmoryUtils.ArmorySubTabNames.Attribute and not self.AttributeButtonStyleParams[1].ForbidBtn then
    self:AddKeyEvents(KeyDownEvents, self.UpgradeKeyDownEvents)
  end
  self.InGearKeyDownEvents = {}
  self:AddKeyEvent(self.InGearKeyDownEvents, self.OnSetInGear, UIConst.GamePadKey.FaceButtonTop)
  self:AddKeyEvents(KeyUpEvents, self.InGearKeyDownEvents)
  table.insert(self.BottomKeyInfo, self.ESCKeyInfoList)
end

function M:ExpandList_PetMain_InitKeySetting(KeyDownEvents, KeyUpEvents, BottomKeyInfo)
  if not self.bHideSquadBuildBtn or not self.IsPreviewMode then
    self:AddKeyEvents(KeyDownEvents, self.MenuKeyDownEvents)
  end
  self:AddKeyEvents(KeyDownEvents, self.CommonKeyDownEvents, self.LeftThumbstickKeyDownEvents)
  if self.CurSubTab.Name == ArmoryUtils.ArmorySubTabNames.Attribute and not self.SubUIButtonStyleInfo[1].ForbidBtn then
    self:AddKeyEvents(KeyDownEvents, self.UpgradeKeyDownEvents)
  end
  self.InGearKeyDownEvents = {}
  self:AddKeyEvent(self.InGearKeyDownEvents, self.OnSetInGear, UIConst.GamePadKey.FaceButtonTop)
  self:AddKeyEvents(KeyUpEvents, self.InGearKeyDownEvents)
  table.insert(BottomKeyInfo, self.ESCKeyInfoList)
end

function M:InitKeySettingCommon()
  if self.IsListExpanded then
    self:AddKeyClickEvent(UIConst.GamePadKey.SpecialLeft, self.OnViewKeyDown)
  elseif self.BoxWidget:IsVisible() then
    self:AddKeyClickEvent(UIConst.GamePadKey.SpecialLeft, self.OnViewKeyDown)
  end
end

function M:OnSetInGear()
  if not self.IsListExpanded then
    return
  end
  if not rawget(self.CurrentSubUI, "OnFaceButtonTopKeyDown") then
    return
  end
  self.CurrentSubUI:OnFaceButtonTopKeyDown()
end

function M:CharMain_OnViewKeyDown(ReplyInfo)
  self:ExpandList_OnViewKeyDown(ReplyInfo)
end

function M:WeaponMain_OnViewKeyDown(ReplyInfo)
  self:ExpandList_OnViewKeyDown(ReplyInfo)
end

function M:PetMain_OnViewKeyDown(ReplyInfo)
  self:ExpandList_OnViewKeyDown(ReplyInfo)
end

function M:ExpandList_OnViewKeyDown(ReplyInfo)
  if self.IsListExpanded then
    self:ExpandList(false)
    ReplyInfo.Reply = UIUtils.Handled
    ReplyInfo.IsHandled = true
  elseif self.BoxWidget:IsVisible() then
    self:ExpandList(true)
    ReplyInfo.Reply = UIUtils.Handled
    ReplyInfo.IsHandled = true
  end
end

function M:OnLeftThumbstickKeyDown()
  if not self.IsListExpanded then
    return
  end
  self.Selective_Listing:SetSortWidgetFocus()
end

function M:OnBackgroundClicked()
  if self.IsListExpanded then
    self:ExpandList(false)
  end
end

function M:CharMain_OnFocusReceived(ReplyInfo)
  self:ExpandList_OnFocusReceived(ReplyInfo)
end

function M:WeaponMain_OnFocusReceived(ReplyInfo)
  self:ExpandList_OnFocusReceived(ReplyInfo)
end

function M:PetMain_OnFocusReceived(ReplyInfo)
  self:ExpandList_OnFocusReceived(ReplyInfo)
end

function M:ExpandList_OnFocusReceived(ReplyInfo)
  if not self.IsListExpanded then
    return
  end
  ReplyInfo.Reply = UWidgetBlueprintLibrary.SetUserFocus(UWidgetBlueprintLibrary.Handled(), self.Selective_Listing)
  ReplyInfo.IsHandled = true
end

function M:GetDesiredFocusTargetInfo(Info)
  if self.IsListExpanded then
    if self.CurrentSubUI and self.CurrentSubUI.UnlockDialog then
      Info.Widget = self.CurrentSubUI.UnlockDialog
      return
    end
    Info.Widget = self.Selective_Listing
  end
end

function M:OnGetSubUINavigationInfo(Info, NavigationDirection)
  if not self.IsListExpanded then
    return
  end
  if NavigationDirection == EUINavigation.Left then
    Info.Widget = self.Selective_Listing
  end
end

function M:PetMain_Init()
  if not self.IsListExpanded then
    return
  end
  self:ExpandList(true)
end

function M:WeaponMain_Init()
  if not self.IsListExpanded then
    return
  end
  self:ExpandList(true)
end

function M:CharMain_Init()
  if not self.IsListExpanded then
    return
  end
  self:ExpandList(true)
end

function M:ExpandList_OnItemContentsChanged()
  if not self.IsListExpanded then
    return
  end
  self.Selective_Listing:SetItemContents(self[self.CurMainTab.Name .. "ItemContentsArray"])
  local Item = self.Selective_Listing:GetSelectedListItem()
  if Item then
    self.Selective_Listing:ScrollItemIntoView(Item)
  end
end

function M:OnNewCharObtained()
  self:ExpandList_OnItemContentsChanged()
end

function M:OnNewWeaponObtained()
  self:ExpandList_OnItemContentsChanged()
end

function M:OnWeaponDeleted()
  self:ExpandList_OnItemContentsChanged()
end

function M:OnNewPetObtained()
  self:ExpandList_OnItemContentsChanged()
end

function M:OnPetDeleted()
  self:ExpandList_OnItemContentsChanged()
end

return M
