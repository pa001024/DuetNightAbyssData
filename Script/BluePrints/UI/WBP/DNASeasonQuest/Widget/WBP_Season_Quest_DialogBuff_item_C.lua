require("UnLua")
require("BluePrints.UI.WBP.DNASeasonQuest.Controller.DNASeasonQuestController")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local BuffUpgradeSoundEvent = "event:/ui/activity/1_8_season_trail_rank_buff_upgrade"
local BuffSwitchCost = 0
local BuffSwitchMax = 1
local MaxCostCount = 3

function M:Initialize(Initializer)
  self.Content = nil
  self.IconLoadResourceID = nil
  self.bUpgrading = false
  self.bPlayingUpgradeAnim = false
  self.bHovering = false
  self.UpgradeAnim = nil
end

function M:Construct()
  self.bIsFocusable = true
  if IsValid(self.Btn_UpGrade) and self.Btn_UpGrade.BindSingleEventOnClicked then
    self.Btn_UpGrade:BindSingleEventOnClicked(self, self.OnClickUpgrade)
  end
  if IsValid(self.Btn_UpGrade) and self.Btn_UpGrade.BindForbidStateExecuteEvent then
    self.Btn_UpGrade:BindForbidStateExecuteEvent(self, self.OnClickUpgrade)
  end
end

function M:Destruct()
  self:UnlockCostListNavigation()
  self:UnbindUpgradeAnim()
  self:StopHoverAnims()
  self.bHovering = false
  if IsValid(self.Btn_UpGrade) and self.Btn_UpGrade.UnBindEventOnClicked then
    self.Btn_UpGrade:UnBindEventOnClicked(self, self.OnClickUpgrade)
  end
  self:ShowUpgradeButtonReddot(false)
  self.Content = nil
end

function M:OnListItemObjectSet(Content)
  self:UnbindUpgradeAnim()
  self.bUpgrading = false
  self.bHovering = false
  self.Content = Content
  if Content then
    Content.Entry = self
  end
  self:Refresh()
  self:ApplyBuffEntryNavigation()
end

function M:Refresh()
  if not self.Content then
    return
  end
  self:RefreshTexts()
  self:RefreshProgress(self.Content.Percent, self.Content.MaxLevel)
  self:RefreshIcon(self.Content.Icon)
  self:RefreshCostAndButton()
  if self.Content.bPlayUpgradeAnim then
    self.Content.bPlayUpgradeAnim = false
    self:PlayUpgradeAnim()
  else
    self:RefreshIdleIcon()
  end
end

function M:RefreshTexts()
  local Content = self.Content
  if IsValid(self.Text_Buff) then
    if Content.BuffDes and Content.BuffDes ~= "" then
      self.Text_Buff:SetText(GText(Content.BuffDes))
    else
      self.Text_Buff:SetText("")
    end
  end
  if IsValid(self.Text_Buff_Num) then
    self.Text_Buff_Num:SetText(string.format("%.0f", Content.DropBonusPercent or 0))
  end
  if IsValid(self.Text_Now) then
    self.Text_Now:SetText(tostring(Content.Level or 0))
  end
  if IsValid(self.Text_Total) then
    self.Text_Total:SetText(tostring(Content.MaxLevel or 0))
  end
  if IsValid(self.Text_Max) then
    self.Text_Max:SetText(GText("UI_DNASeasonQuest_BuffMax"))
  end
end

function M:RefreshProgress(Percent, MaxLevel)
  if not IsValid(self.Progress) then
    return
  end
  local Material = self.Progress.GetDynamicMaterial and self.Progress:GetDynamicMaterial()
  if not Material then
    return
  end
  local SegmentCount = MaxLevel or 0
  if SegmentCount <= 0 then
    SegmentCount = 1
    Percent = 0
  end
  Material:SetScalarParameterValue("Percent", Percent or 0)
  Material:SetScalarParameterValue("Mask_U_Tiling", SegmentCount)
end

function M:RefreshIcon(IconPath)
  self.IconLoadResourceID = nil
  if not IconPath or "" == IconPath then
    self:ClearIcon()
    return
  end
  if not IsValid(self.Img_Buff) then
    return
  end
  local Handle = UE.UResourceLibrary.LoadObjectAsyncWithId(self, IconPath, {
    self,
    M.OnIconLoadFinish
  })
  if Handle then
    self.IconLoadResourceID = Handle.ResourceID
    return
  end
  local Texture = LoadObject(IconPath)
  if IsValid(Texture) then
    self:ApplyIcon(Texture)
  end
end

function M:ClearIcon()
  self.IconLoadResourceID = nil
  if not IsValid(self.Img_Buff) then
    return
  end
  local Material = self.Img_Buff.GetDynamicMaterial and self.Img_Buff:GetDynamicMaterial()
  if Material then
    Material:SetTextureParameterValue("IconTex", nil)
    return
  end
  self.Img_Buff:SetBrushFromTexture(nil)
end

function M:ApplyIcon(Texture)
  if not IsValid(self.Img_Buff) then
    return
  end
  if not IsValid(Texture) then
    return
  end
  local Material = self.Img_Buff.GetDynamicMaterial and self.Img_Buff:GetDynamicMaterial()
  if Material then
    Material:SetTextureParameterValue("IconTex", Texture)
    return
  end
  self.Img_Buff:SetBrushFromTexture(Texture)
end

function M:OnIconLoadFinish(Object, ResourceID)
  if not IsValid(self) then
    return
  end
  if self.IconLoadResourceID ~= ResourceID then
    return
  end
  if not IsValid(Object) then
    return
  end
  self:ApplyIcon(Object)
end

function M:RefreshCostAndButton()
  local Content = self.Content
  if not IsValid(Content) then
    self:ShowUpgradeButtonReddot(false)
    return
  end
  local bHasNext = Content.HasNext == true
  local bIsMax = true == Content.IsMax
  local bEventOpen = true == Content.IsEventOpen
  if IsValid(self.WS_Type) then
    if bIsMax then
      self.WS_Type:SetActiveWidgetIndex(BuffSwitchMax)
    else
      self.WS_Type:SetActiveWidgetIndex(BuffSwitchCost)
    end
  end
  if bHasNext then
    self:RefreshCostList(Content.CostMap)
  else
    self:RefreshCostList(nil)
  end
  if not IsValid(self.Btn_UpGrade) then
    return
  end
  local bShowBtn = bHasNext or bIsMax
  self.Btn_UpGrade:SetVisibility(bShowBtn and UIConst.VisibilityOp.Visible or UIConst.VisibilityOp.Collapsed)
  if not bShowBtn then
    self:ShowUpgradeButtonReddot(false)
    return
  end
  local UpgradeTextId = "UI_DNASeasonQuest_BuffUpgrade"
  if bIsMax then
    UpgradeTextId = "UI_DNASeasonQuest_BuffMax"
  end
  if self.Btn_UpGrade.SetText then
    self.Btn_UpGrade:SetText(GText(UpgradeTextId))
  end
  local bForbid = self.bUpgrading or not bEventOpen or bIsMax or not bHasNext or true ~= Content.CostEnough
  if self.Btn_UpGrade.ForbidBtn then
    self.Btn_UpGrade:ForbidBtn(bForbid)
  end
  self:ShowUpgradeButtonReddot(bEventOpen and bHasNext and not bIsMax and true == Content.CostEnough)
  self:NotifyBuffGamepadHints()
end

function M:ShowUpgradeButtonReddot(bShow)
  if IsValid(self.Btn_UpGrade) and self.Btn_UpGrade.EMShowReddot then
    self.Btn_UpGrade:EMShowReddot(true == bShow, EReddotType.Normal)
  end
end

function M:RefreshUpgradeGamepadImg()
  if not IsValid(self.Btn_UpGrade) or not self.Btn_UpGrade.SetGamePadVisibility then
    return
  end
  if self.Btn_UpGrade.SetGamePadImg then
    self.Btn_UpGrade:SetGamePadImg(UIConst.GamePadImgKey.FaceButtonLeft)
  end
  local bShow = false
  if UIUtils.IsGamepadInput() and self:CanRequestBuffUpgrade() then
    local Dialog = self.Content and self.Content.DialogWidget
    local bItemSlot = IsValid(Dialog) and Dialog.IsBuffItemSlotMode and Dialog:IsBuffItemSlotMode()
    local bSelected = false
    if IsValid(Dialog) and Dialog.GetSelectedBuffEntry then
      bSelected = Dialog:GetSelectedBuffEntry() == self
    end
    bShow = bSelected and not bItemSlot
  end
  local Visibility = UIConst.VisibilityOp.Collapsed
  if bShow then
    Visibility = UIConst.VisibilityOp.SelfHitTestInvisible
  end
  self.Btn_UpGrade:SetGamePadVisibility(Visibility)
end

function M:RefreshCostList(CostMap)
  if not IsValid(self.List_Reward) then
    return
  end
  self.List_Reward:ClearListItems()
  if not CostMap then
    return
  end
  local CostList = {}
  for ResourceId, ResourceNum in pairs(CostMap) do
    if ResourceId and ResourceNum and ResourceNum > 0 then
      table.insert(CostList, {ResourceId = ResourceId, ResourceNum = ResourceNum})
    end
  end
  table.sort(CostList, function(Left, Right)
    return Left.ResourceId < Right.ResourceId
  end)
  local Count = #CostList
  if Count > MaxCostCount then
    Count = MaxCostCount
  end
  local Model = DNASeasonQuestController:GetModel()
  for Index = 1, Count do
    local CostItem = CostList[Index]
    local ResourceId = CostItem.ResourceId
    local ResourceTable = DataMgr.Resource
    local ResourceData = ResourceTable and ResourceTable[ResourceId]
    if ResourceData then
      local ItemContent = NewObject(UIUtils.GetCommonItemContentClass())
      ItemContent.Id = ResourceId
      ItemContent.ItemType = "Resource"
      ItemContent.Rarity = ItemUtils.GetItemRarity(ResourceId, "Resource")
      ItemContent.Icon = ResourceData.Icon
      ItemContent.Count = Model:GetResourceCount(ResourceId)
      ItemContent.NeedCount = CostItem.ResourceNum
      ItemContent.IsShowDetails = true
      ItemContent.ParentWidget = self
      ItemContent.ItemDetailKeyDownEvent = {
        Obj = self,
        Callback = self.OnCostItemDetailKeyDown
      }
      self.List_Reward:AddItem(ItemContent)
    end
  end
end

function M:OnClickUpgrade()
  local Content = self.Content
  if not Content then
    return
  end
  if self.bUpgrading then
    return
  end
  if Content.IsEventOpen ~= true then
    return
  end
  if Content.IsMax or not Content.HasNext then
    return
  end
  if true ~= Content.CostEnough then
    UIManager(self):ShowUITip("CommonToastMain", GText("UI_SeasonQuest_Toast_BuffResourceLack"))
    return
  end
  local BuffType = Content.BuffType
  local Avatar = DNASeasonQuestController:GetAvatar()
  local SeasonId = DNASeasonQuestController:GetModel():GetSeasonId()
  if not (BuffType and Avatar) or not SeasonId then
    return
  end
  local DialogWidget = Content.DialogWidget
  if DialogWidget and DialogWidget.SetPendingUpgradeBuffType then
    DialogWidget:SetPendingUpgradeBuffType(BuffType)
  end
  self.bUpgrading = true
  if IsValid(self.Btn_UpGrade) and self.Btn_UpGrade.ForbidBtn then
    self.Btn_UpGrade:ForbidBtn(true)
  end
  DNASeasonQuestController:SendBuffUpgrade(BuffType, function(Ret)
    if not IsValid(self) then
      return
    end
    self.bUpgrading = false
    if Ret ~= ErrorCode.RET_SUCCESS and IsValid(DialogWidget) and DialogWidget.ClearPendingUpgradeBuffType then
      DialogWidget:ClearPendingUpgradeBuffType()
    end
    if IsValid(self.Content) then
      self:RefreshCostAndButton()
    end
  end)
end

function M:PlayUpgradeAnim()
  AudioManager(self):PlayUISound(self, BuffUpgradeSoundEvent, nil, nil)
  local Anim
  if self.Content and self.Content.IsMax then
    Anim = self.LevlUp_Max
  else
    Anim = self.LevlUp_Normal
  end
  if not IsValid(Anim) then
    self:RefreshIdleIcon()
    return
  end
  self:UnbindUpgradeAnim()
  self:StopIconAnims()
  self.bPlayingUpgradeAnim = true
  self.UpgradeAnim = Anim
  self:BindToAnimationFinished(Anim, {
    self,
    self.OnUpgradeAnimFinished
  })
  self:PlayAnimationForward(Anim)
end

function M:OnUpgradeAnimFinished()
  if not IsValid(self) then
    return
  end
  if IsValid(self.UpgradeAnim) then
    self:UnbindAllFromAnimationFinished(self.UpgradeAnim)
  end
  self.bPlayingUpgradeAnim = false
  self.UpgradeAnim = nil
  self:RefreshIdleIcon()
end

function M:RefreshIdleIcon()
  if self.bPlayingUpgradeAnim then
    return
  end
  self:StopIconAnims()
  local Anim = self.Icon_Normal
  if self.Content and self.Content.IsMax then
    Anim = self.Icon_Max
  end
  if IsValid(Anim) then
    self:PlayAnimationForward(Anim)
  end
end

function M:StopIconAnims()
  if IsValid(self.Icon_Normal) and self:IsAnimationPlaying(self.Icon_Normal) then
    self:StopAnimation(self.Icon_Normal)
  end
  if IsValid(self.Icon_Max) and self:IsAnimationPlaying(self.Icon_Max) then
    self:StopAnimation(self.Icon_Max)
  end
end

function M:StopHoverAnims()
  if IsValid(self.Hover) and self:IsAnimationPlaying(self.Hover) then
    self:StopAnimation(self.Hover)
  end
  if IsValid(self.UnHover) and self:IsAnimationPlaying(self.UnHover) then
    self:StopAnimation(self.UnHover)
  end
end

function M:UnbindUpgradeAnim()
  if IsValid(self.LevlUp_Normal) then
    self:UnbindAllFromAnimationFinished(self.LevlUp_Normal)
    if self:IsAnimationPlaying(self.LevlUp_Normal) then
      self:StopAnimation(self.LevlUp_Normal)
    end
  end
  if IsValid(self.LevlUp_Max) then
    self:UnbindAllFromAnimationFinished(self.LevlUp_Max)
    if self:IsAnimationPlaying(self.LevlUp_Max) then
      self:StopAnimation(self.LevlUp_Max)
    end
  end
  self.bPlayingUpgradeAnim = false
  self.UpgradeAnim = nil
end

function M:ApplyBuffEntryNavigation()
  if self.SetNavigationRuleCustom then
    self:SetNavigationRuleCustom(EUINavigation.Up, {
      self,
      self.OnBuffNavigateStop
    })
    self:SetNavigationRuleCustom(EUINavigation.Down, {
      self,
      self.OnBuffNavigateStop
    })
  end
end

function M:OnBuffNavigateStop()
  return self
end

function M:CanRequestBuffUpgrade()
  local Content = self.Content
  if not Content then
    return false
  end
  if self.bUpgrading then
    return false
  end
  if Content.IsEventOpen ~= true then
    return false
  end
  if Content.IsMax or not Content.HasNext then
    return false
  end
  return true
end

function M:CanGamepadUpgrade()
  return self:CanRequestBuffUpgrade() and self.Content.CostEnough == true
end

function M:HasCostItems()
  return IsValid(self.List_Reward) and self.List_Reward:GetNumItems() > 0
end

function M:NotifyBuffGamepadHints()
  if not self.HasAnyUserFocus or not self:HasAnyUserFocus() then
    return
  end
  local Dialog = self.Content and self.Content.DialogWidget
  if IsValid(Dialog) and Dialog.OnBuffEntryFocused then
    Dialog:OnBuffEntryFocused(self)
  end
end

function M:EnterCostItemFocus()
  if not self:HasCostItems() then
    return
  end
  local Dialog = self.Content and self.Content.DialogWidget
  if IsValid(Dialog) and Dialog.EnterBuffItemSlotFocus then
    Dialog:EnterBuffItemSlotFocus(self)
  end
  self:LockCostListNavigation()
  self.List_Reward:SetFocusWithIndex()
end

function M:ExitCostItemFocus()
  self:UnlockCostListNavigation()
  local Dialog = self.Content and self.Content.DialogWidget
  if IsValid(Dialog) and Dialog.ExitBuffItemSlotFocus then
    Dialog:ExitBuffItemSlotFocus(self)
    return
  end
  self:SetFocus()
end

function M:IsCostTipsOpen()
  return IsValid(self:GetOpenedCostEntry())
end

function M:OnCostItemDetailKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if InKeyName ~= UIConst.GamePadKey.FaceButtonRight then
    return nil, false
  end
  local Entry = self:GetOpenedCostEntry()
  if IsValid(Entry) and Entry.Item and Entry.Item.ItemDetails_MenuAnchor then
    Entry.Item.ItemDetails_MenuAnchor:CloseItemDetailsWidget(true)
  end
  if IsValid(Entry) then
    Entry:SetFocus()
  end
  return UE4.UWidgetBlueprintLibrary.Handled(), true
end

function M:LockCostListNavigation()
  local List = self.List_Reward
  if not IsValid(List) then
    return
  end
  if List.SetNavigationRuleBase then
    List:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Stop)
    List:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Stop)
    List:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Stop)
    List:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Stop)
  end
  if not List.GetDisplayedEntryWidgets then
    return
  end
  local ItemUIs = List:GetDisplayedEntryWidgets()
  if not (ItemUIs and ItemUIs.Length) or ItemUIs:Length() <= 0 then
    return
  end
  for Index = 1, ItemUIs:Length() do
    local Widget = ItemUIs:GetRef(Index)
    if IsValid(Widget) and Widget.SetNavigationRuleCustom then
      Widget:SetNavigationRuleCustom(EUINavigation.Up, {
        self,
        self.OnCostNavigateStop
      })
      Widget:SetNavigationRuleCustom(EUINavigation.Down, {
        self,
        self.OnCostNavigateStop
      })
    end
  end
end

function M:UnlockCostListNavigation()
  local List = self.List_Reward
  if not IsValid(List) then
    return
  end
  if List.SetNavigationRuleBase then
    List:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Escape)
    List:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Escape)
    List:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Escape)
    List:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Escape)
  end
  if not List.GetDisplayedEntryWidgets then
    return
  end
  local ItemUIs = List:GetDisplayedEntryWidgets()
  if not (ItemUIs and ItemUIs.Length) or ItemUIs:Length() <= 0 then
    return
  end
  for Index = 1, ItemUIs:Length() do
    local Widget = ItemUIs:GetRef(Index)
    if IsValid(Widget) and Widget.SetNavigationRuleBase then
      Widget:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Escape)
      Widget:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Escape)
      Widget:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Escape)
      Widget:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Escape)
    end
  end
end

function M:OnCostNavigateStop()
  local Entry = self:GetFocusedCostEntry()
  if IsValid(Entry) then
    return Entry
  end
  return self:GetCostEntryByIndex(1)
end

function M:GetFocusedCostEntry()
  if not IsValid(self.List_Reward) or not self.List_Reward.GetDisplayedEntryWidgets then
    return nil
  end
  local ItemUIs = self.List_Reward:GetDisplayedEntryWidgets()
  if not (ItemUIs and ItemUIs.Length) or ItemUIs:Length() <= 0 then
    return nil
  end
  for Index = 1, ItemUIs:Length() do
    local Widget = ItemUIs:GetRef(Index)
    if IsValid(Widget) then
      if Widget.HasAnyUserFocus and Widget:HasAnyUserFocus() then
        return Widget
      end
      if Widget.HasFocusedDescendants and Widget:HasFocusedDescendants() then
        return Widget
      end
    end
  end
  return nil
end

function M:GetOpenedCostEntry()
  if not IsValid(self.List_Reward) or not self.List_Reward.GetDisplayedEntryWidgets then
    return nil
  end
  local ItemUIs = self.List_Reward:GetDisplayedEntryWidgets()
  if not (ItemUIs and ItemUIs.Length) or ItemUIs:Length() <= 0 then
    return nil
  end
  for Index = 1, ItemUIs:Length() do
    local Widget = ItemUIs:GetRef(Index)
    if IsValid(Widget) and Widget.Item and Widget.Item.ItemDetails_MenuAnchor then
      local Anchor = Widget.Item.ItemDetails_MenuAnchor.ItemDetailsMenuAnchor
      if Anchor and Anchor.IsOpen and Anchor:IsOpen() then
        return Widget
      end
    end
  end
  return nil
end

function M:GetCostEntryByIndex(Index)
  if not IsValid(self.List_Reward) or not self.List_Reward.GetListItems then
    return nil
  end
  local ListItems = self.List_Reward:GetListItems()
  if not (ListItems and ListItems.ToTable) or not self.List_Reward.GetEntryWidgetFromItem then
    return nil
  end
  local Contents = ListItems:ToTable()
  local Content = Contents[Index]
  if not Content then
    return nil
  end
  return self.List_Reward:GetEntryWidgetFromItem(Content)
end

function M:OnFocusReceived(MyGeometry, InFocusEvent)
  if UIUtils.IsGamepadInput() then
    self:PlayHoverAnim()
  end
  local Dialog = self.Content and self.Content.DialogWidget
  if IsValid(Dialog) and Dialog.OnBuffEntryFocused then
    Dialog:OnBuffEntryFocused(self)
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnRemovedFromFocusPath(InFocusEvent)
  if UIUtils.IsGamepadInput() then
    self:PlayUnHoverAnim()
  end
end

function M:PlayHoverStateAnim(Anim, OppositeAnim)
  if IsValid(OppositeAnim) and self:IsAnimationPlaying(OppositeAnim) then
    self:StopAnimation(OppositeAnim)
  end
  if not IsValid(Anim) then
    return
  end
  if self:IsAnimationPlaying(Anim) then
    self:StopAnimation(Anim)
  end
  self:PlayAnimationForward(Anim)
end

function M:PlayHoverAnim()
  if self.bHovering then
    return
  end
  self.bHovering = true
  self:PlayHoverStateAnim(self.Hover, self.UnHover)
end

function M:PlayUnHoverAnim()
  if not self.bHovering then
    return
  end
  self.bHovering = false
  self:PlayHoverStateAnim(self.UnHover, self.Hover)
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    local Dialog = self.Content and self.Content.DialogWidget
    local bItemSlot = IsValid(Dialog) and Dialog.IsBuffItemSlotMode and Dialog:IsBuffItemSlotMode()
    if bItemSlot and InKeyName == UIConst.GamePadKey.FaceButtonRight and not self:IsCostTipsOpen() then
      self:ExitCostItemFocus()
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
    if not bItemSlot and InKeyName == UIConst.GamePadKey.LeftThumb and self:HasCostItems() then
      self:EnterCostItemFocus()
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
    if not bItemSlot and InKeyName == UIConst.GamePadKey.FaceButtonLeft then
      if self:CanRequestBuffUpgrade() then
        self:OnClickUpgrade()
      end
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
    if not bItemSlot and InKeyName == UIConst.GamePadKey.FaceButtonBottom and self:CanRequestBuffUpgrade() then
      self:OnClickUpgrade()
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
  end
  if M.Super and M.Super.OnKeyDown then
    return M.Super.OnKeyDown(self, MyGeometry, InKeyEvent)
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

return M
