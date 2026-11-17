require("UnLua")
require("BluePrints.UI.WBP.DNASeasonQuest.Controller.DNASeasonQuestController")
local M = Class("BluePrints.UI.UI_PC.Common.Common_Dialog.Common_Dialog_ContentBase")
local FocusMode_Buff = 1
local FocusMode_Item = 2
local BuffPanelOpenSoundEvent = "event:/ui/activity/1_8_season_trail_rank_buff_panel_open"

function M:Initialize(Initializer)
  self.bEventRegistered = false
  self.PendingUpgradeBuffType = nil
end

function M:PreInitContent(Params, PopupData, Owner)
  self.Super.PreInitContent(self, Params, PopupData, Owner)
  self:UnRegisterBuffEvent()
  self:RegisterBuffEvent()
end

function M:InitContent(Params, PopupData, Owner)
  self.Super.InitContent(self, Params, PopupData, Owner)
  AudioManager(self):PlayUISound(self, BuffPanelOpenSoundEvent, nil, nil)
  self:RefreshList(true)
end

function M:RegisterBuffEvent()
  if self.bEventRegistered then
    return
  end
  DNASeasonQuestController:RegisterEvent(self)
  self.bEventRegistered = true
end

function M:UnRegisterBuffEvent()
  if not self.bEventRegistered then
    return
  end
  DNASeasonQuestController:UnRegisterEvent(self)
  self.bEventRegistered = false
end

function M:HandleDialogFocused()
  return self.List_Buff
end

function M:InitGamepadView()
  self.GamepadFocusMode = FocusMode_Buff
  self:LockBuffListNavigation()
  self:ChangeCloseShortKeyText(GText("UI_BACK"))
  self:ShowDetailShortcut(false)
  self:ShowViewItemShortcut(false)
  if IsValid(self.Owner) then
    self.Owner:SetFocus()
  end
  if IsValid(self.List_Buff) then
    self.List_Buff:SetFocusWithIndex()
  end
end

function M:InitKeyboardView()
  self.GamepadFocusMode = FocusMode_Buff
  self:ShowDetailShortcut(false)
  self:ShowViewItemShortcut(false)
  self:RefreshAllUpgradeGamepadImg()
  self:ClearAllBuffHoverState()
end

function M:LockBuffListNavigation()
  local List = self.List_Buff
  if not IsValid(List) then
    return
  end
  if List.SetNavigationRuleBase then
    List:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Stop)
    List:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Stop)
  end
end

function M:GetBuffFocusIndex()
  if not IsValid(self.List_Buff) or not self.List_Buff.GetIndexForItem then
    return 0
  end
  local Entry = self:GetFocusedBuffEntry()
  if IsValid(Entry) and Entry.Content then
    local Index = self.List_Buff:GetIndexForItem(Entry.Content)
    if Index and Index >= 0 then
      return Index
    end
  end
  if self.List_Buff.BP_GetSelectedItem then
    local Selected = self.List_Buff:BP_GetSelectedItem()
    if Selected then
      local Index = self.List_Buff:GetIndexForItem(Selected)
      if Index and Index >= 0 then
        return Index
      end
    end
  end
  return 0
end

function M:GetBuffEntryAtIndex(Index)
  if not (IsValid(self.List_Buff) and self.List_Buff.GetItemAt) or not self.List_Buff.GetEntryWidgetFromItem then
    return nil
  end
  local Item = self.List_Buff:GetItemAt(Index)
  if not Item then
    return nil
  end
  local Entry = self.List_Buff:GetEntryWidgetFromItem(Item)
  if IsValid(Entry) then
    return Entry
  end
  return nil
end

function M:OnContentPreviewKeyDown(MyGeometry, InKeyEvent)
  if not UIUtils.IsGamepadInput() then
    return false
  end
  if self:IsBuffItemSlotMode() then
    return false
  end
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if InKeyName == UIConst.GamePadKey.FaceButtonBottom then
    return self:TryUpgradeSelectedBuff()
  end
  return false
end

function M:TryUpgradeSelectedBuff()
  local Entry = self:GetSelectedBuffEntry()
  if not (IsValid(Entry) and Entry.CanRequestBuffUpgrade) or not Entry:CanRequestBuffUpgrade() then
    return false
  end
  if not Entry.OnClickUpgrade then
    return false
  end
  Entry:OnClickUpgrade()
  return true
end

function M:GetSelectedBuffEntry()
  local Entry = self:GetFocusedBuffEntry()
  if IsValid(Entry) and Entry.OnClickUpgrade then
    return Entry
  end
  return self:GetBuffEntryAtIndex(self:GetBuffFocusIndex())
end

function M:GetFocusedBuffEntry()
  if not IsValid(self.List_Buff) or not self.List_Buff.GetDisplayedEntryWidgets then
    return nil
  end
  local ItemUIs = self.List_Buff:GetDisplayedEntryWidgets()
  if not (ItemUIs and ItemUIs.Length) or ItemUIs:Length() <= 0 then
    return nil
  end
  local DescendantEntry
  for Index = 1, ItemUIs:Length() do
    local Widget = ItemUIs:GetRef(Index)
    if IsValid(Widget) then
      if Widget.HasAnyUserFocus and Widget:HasAnyUserFocus() then
        return Widget
      end
      if Widget.HasFocusedDescendants and Widget:HasFocusedDescendants() then
        DescendantEntry = Widget
      end
    end
  end
  return DescendantEntry
end

function M:OnBuffEntryFocused(Entry)
  if self.GamepadFocusMode == FocusMode_Item then
    return
  end
  self:RefreshBuffGamepadHints(Entry)
end

function M:EnterBuffItemSlotFocus(Entry)
  self.GamepadFocusMode = FocusMode_Item
  self.ItemSlotEntry = Entry
  self:RefreshBuffGamepadHints(Entry)
end

function M:ExitBuffItemSlotFocus(Entry)
  self.GamepadFocusMode = FocusMode_Buff
  self.ItemSlotEntry = nil
  if IsValid(Entry) then
    Entry:SetFocus()
  end
  self:RefreshBuffGamepadHints(Entry)
end

function M:IsBuffItemSlotMode()
  return self.GamepadFocusMode == FocusMode_Item
end

function M:RefreshBuffGamepadHints(Entry)
  self:RefreshAllUpgradeGamepadImg()
  if not UIUtils.IsGamepadInput() then
    self:ShowViewItemShortcut(false)
    self:ShowDetailShortcut(false)
    return
  end
  if self.GamepadFocusMode == FocusMode_Item then
    self:ShowViewItemShortcut(false)
    self:ShowDetailShortcut(true)
    return
  end
  self:ShowDetailShortcut(false)
  local bHasCost = false
  if IsValid(Entry) and Entry.HasCostItems then
    bHasCost = Entry:HasCostItems()
  end
  self:ShowViewItemShortcut(bHasCost)
end

function M:RefreshAllUpgradeGamepadImg()
  if not IsValid(self.List_Buff) or not self.List_Buff.GetDisplayedEntryWidgets then
    return
  end
  local ItemUIs = self.List_Buff:GetDisplayedEntryWidgets()
  if not (ItemUIs and ItemUIs.Length) or ItemUIs:Length() <= 0 then
    return
  end
  for Index = 1, ItemUIs:Length() do
    local Widget = ItemUIs:GetRef(Index)
    if IsValid(Widget) and Widget.RefreshUpgradeGamepadImg then
      Widget:RefreshUpgradeGamepadImg()
    end
  end
end

function M:ClearAllBuffHoverState()
  if not IsValid(self.List_Buff) or not self.List_Buff.GetDisplayedEntryWidgets then
    return
  end
  local ItemUIs = self.List_Buff:GetDisplayedEntryWidgets()
  if not (ItemUIs and ItemUIs.Length) or ItemUIs:Length() <= 0 then
    return
  end
  for Index = 1, ItemUIs:Length() do
    local Widget = ItemUIs:GetRef(Index)
    if IsValid(Widget) and Widget.PlayUnHoverAnim then
      Widget:PlayUnHoverAnim()
    end
  end
end

function M:ShowViewItemShortcut(bShow)
  if bShow then
    if self.ViewItemShortcutIndex then
      self:ShowGamepadShortcut(self.ViewItemShortcutIndex)
      return
    end
    self.ViewItemShortcutIndex = self:ShowGamepadShortcutBtn({
      KeyInfoList = {
        {Type = "Img", ImgShortPath = "LS"}
      },
      Desc = GText("UI_Controller_CheckItems")
    })
    return
  end
  if self.ViewItemShortcutIndex then
    self:HideGamepadShortcut(self.ViewItemShortcutIndex)
    self.ViewItemShortcutIndex = nil
  end
end

function M:ShowDetailShortcut(bShow)
  if bShow then
    if self.DetailShortcutIndex then
      self:ShowGamepadShortcut(self.DetailShortcutIndex)
      return
    end
    self.DetailShortcutIndex = self:ShowGamepadShortcutBtn({
      KeyInfoList = {
        {Type = "Img", ImgShortPath = "A"}
      },
      Desc = GText("UI_Controller_CheckDetails")
    })
    return
  end
  if self.DetailShortcutIndex then
    self:HideGamepadShortcut(self.DetailShortcutIndex)
    self.DetailShortcutIndex = nil
  end
end

function M:OnContentKeyDown(MyGeometry, InKeyEvent)
  if not UIUtils.IsGamepadInput() then
    return false
  end
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  local Entry = self:GetSelectedBuffEntry()
  if self.GamepadFocusMode == FocusMode_Item then
    if InKeyName == UIConst.GamePadKey.FaceButtonRight and IsValid(Entry) and Entry.ExitCostItemFocus and (not Entry.IsCostTipsOpen or not Entry:IsCostTipsOpen()) then
      Entry:ExitCostItemFocus()
      return true
    end
    return false
  end
  if not IsValid(Entry) then
    return false
  end
  if InKeyName == UIConst.GamePadKey.LeftThumb then
    if Entry.HasCostItems and Entry:HasCostItems() and Entry.EnterCostItemFocus then
      Entry:EnterCostItemFocus()
      return true
    end
    return false
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonLeft then
    return self:TryUpgradeSelectedBuff()
  end
  return false
end

function M:FillBuffContent(Content, BuffTypeInfo)
  local Model = DNASeasonQuestController:GetModel()
  local BuffType = BuffTypeInfo.BuffType
  local Config = BuffTypeInfo.Config or {}
  local Level = Model:GetBuffLevel(BuffType)
  local MaxLevel = Model:GetMaxBuffLevel(BuffType)
  local Percent = 0
  if MaxLevel > 0 then
    Percent = Level / MaxLevel
  end
  local bHasNext = Model:GetNextBuffUpdate(BuffType) ~= nil
  local bIsMax = Model:IsBuffMaxLevel(BuffType)
  local bEventOpen = Model:IsEventOpen() == true
  Content.BuffType = BuffType
  Content.Level = Level
  Content.MaxLevel = MaxLevel
  Content.Percent = Percent
  Content.DropBonusPercent = Model:ConvertRateToPercent(Model:GetBuffDropBonusRate(BuffType))
  Content.Icon = Config.Icon
  Content.BuffDes = Config.BuffDes
  Content.HasNext = bHasNext
  Content.IsMax = bIsMax
  Content.IsEventOpen = bEventOpen
  Content.CostMap = Model:GetNextBuffCost(BuffType)
  Content.CostEnough = Model:IsNextBuffCostEnough(BuffType)
  Content.DialogWidget = self
  Content.bPlayUpgradeAnim = self.PendingUpgradeBuffType == BuffType
  if Content.bPlayUpgradeAnim then
    self.PendingUpgradeBuffType = nil
  end
end

function M:RefreshList(bPlayIn)
  if not IsValid(self.List_Buff) then
    return
  end
  local Model = DNASeasonQuestController:GetModel()
  local BuffTypeList = Model:GetBuffTypeList()
  local ListItems = self.List_Buff:GetListItems()
  local Contents = {}
  if ListItems and ListItems.ToTable then
    Contents = ListItems:ToTable()
  end
  if bPlayIn or #Contents ~= #BuffTypeList then
    self.List_Buff:ClearListItems()
    for _, BuffTypeInfo in ipairs(BuffTypeList) do
      local Content = NewObject(UIUtils.GetCommonItemContentClass())
      self:FillBuffContent(Content, BuffTypeInfo)
      self.List_Buff:AddItem(Content)
    end
    if bPlayIn then
      self.List_Buff:RequestPlayEntriesAnim()
    end
    return
  end
  for Index, BuffTypeInfo in ipairs(BuffTypeList) do
    local Content = Contents[Index]
    if Content then
      self:FillBuffContent(Content, BuffTypeInfo)
      local Entry = Content.Entry
      if IsValid(Entry) and Entry.Refresh then
        Entry:Refresh()
      end
    end
  end
end

function M:RefreshCostOnly()
  if not IsValid(self.List_Buff) then
    return
  end
  local Model = DNASeasonQuestController:GetModel()
  local ListItems = self.List_Buff:GetListItems()
  local Contents = {}
  if ListItems and ListItems.ToTable then
    Contents = ListItems:ToTable()
  end
  local bEventOpen = Model:IsEventOpen() == true
  for _, Content in ipairs(Contents) do
    if IsValid(Content) then
      local BuffType = Content.BuffType
      Content.CostMap = Model:GetNextBuffCost(BuffType)
      Content.CostEnough = Model:IsNextBuffCostEnough(BuffType)
      Content.IsEventOpen = bEventOpen
      local Entry = Content.Entry
      if IsValid(Entry) and Entry.RefreshCostAndButton then
        Entry:RefreshCostAndButton()
      end
    end
  end
end

function M:NotifyOnBuffChanged(BuffTypes)
  self:RefreshList(false)
end

function M:NotifyOnBuffCostChanged(ResourceId)
  self:RefreshCostOnly()
end

function M:SetPendingUpgradeBuffType(BuffType)
  self.PendingUpgradeBuffType = BuffType
end

function M:ClearPendingUpgradeBuffType()
  self.PendingUpgradeBuffType = nil
end

function M:Destruct()
  self:ShowDetailShortcut(false)
  self:ShowViewItemShortcut(false)
  self:UnRegisterBuffEvent()
  self.PendingUpgradeBuffType = nil
  if self.Super and self.Super.Destruct then
    self.Super.Destruct(self)
  end
end

return M
