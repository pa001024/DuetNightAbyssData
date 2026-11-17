require("UnLua")
require("BluePrints.UI.WBP.DNASeasonQuest.Controller.DNASeasonQuestController")
local DNASeasonActivityBackdrop = require("BluePrints.UI.WBP.Season.Common.DNASeasonActivityBackdrop")
local DNASeasonQuestCommon = require("BluePrints.UI.WBP.DNASeasonQuest.Common.DNASeasonQuestCommon")
local PageOpenSoundEvent = "event:/ui/armory/open"
local PageOpenSoundKey = "SeasonQuestOpen"
local PhaseClickSoundEvent = "event:/ui/activity/1_8_season_sort_btn_click"
local M = Class("BluePrints.UI.BP_UIState_C")

function M:Initialize(Initializer)
  self.SelectedPhaseId = nil
  self.bQuestEmptyContentBound = false
  self.bShopClickBound = false
  self.bPhaseListEntryBound = false
  self.bPendingPhaseScrollSecondSlot = false
  self.bQuestListGamepadFocusBound = false
  self.bQuestEntryInActive = false
  self.QuestEntryInToken = 0
  self.QuestEntryInSerial = 0
  self.LockedRewardList = nil
  self.TimeWidget = nil
  self.bPageOpenSoundPlaying = false
end

function M:OnLoaded(...)
  M.Super.OnLoaded(self, ...)
  if IsValid(self.PhaseCoreQuest) and self.PhaseCoreQuest.ResetOpenIn then
    self.PhaseCoreQuest:ResetOpenIn()
  end
  DNASeasonQuestController:RefreshEntryReddots()
  DNASeasonQuestController:GetModel():ClearSeasonQuestNew()
  DNASeasonQuestController:RegisterEvent(self)
  DNASeasonQuestController:SetRemainTimeViewActive(true)
  self:InitComTab()
  self:LoadRemainTimeWidget()
  self:BindQuestEmptyContent()
  self:BindShopClick()
  self:BindPhaseListEntryInitialized()
  self:RefreshPage()
  self:PlayPageOpenSound()
  self:PlayOpenAnimation()
  self.bIsFocusable = true
  self:FocusSelfForKeyboard()
end

function M:FocusSelfForKeyboard()
  if UIUtils.IsGamepadInput() then
    return
  end
  self:AddTimer(0.05, function()
    if not IsValid(self) then
      return
    end
    self:SetFocus()
  end, false, 0, "FocusSelfForKeyboard")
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

function M:PlayPhaseButtonSound(SourceWidget)
  local SoundObject = SourceWidget
  if not IsValid(SoundObject) then
    SoundObject = self
  end
  AudioManager(self):PlayUISound(SoundObject, PhaseClickSoundEvent, nil, nil)
end

function M:PlayOpenAnimation()
  if not IsValid(self) then
    return
  end
  if IsValid(self.Out) then
    self:UnbindAllFromAnimationFinished(self.Out)
    if self:IsAnimationPlaying(self.Out) then
      self:StopAnimation(self.Out)
    end
  end
  if IsValid(self.In) then
    self:PlayAnimationForward(self.In)
  end
end

function M:OnClickClose()
  if not IsValid(self) then
    return
  end
  self:Close()
end

function M:Close()
  if not self or not IsValid(self) then
    return
  end
  if not self.IsInit then
    M.Super.Close(self)
    return
  end
  if self.IsBeginToClose then
    return
  end
  self:StopPageOpenSound()
  local bReturnActivity = self:NotifyReturnActivityMain()
  if IsValid(self.In) and self:IsAnimationPlaying(self.In) then
    self:StopAnimation(self.In)
  end
  if IsValid(self.Out) and not bReturnActivity then
    self.Auto_Out = self.Out
  end
  M.Super.Close(self)
  if IsValid(self.Out) and not self:IsAnimationPlaying(self.Out) and not self.IsMarkToRemove then
    self:RealClose()
  end
end

function M:NotifyReturnActivityMain()
  if not DNASeasonActivityBackdrop.GetActivityBackdrop(self) then
    return false
  end
  EventManager:FireEvent(EventID.OnActivityEntryShowVisible)
  EventManager:FireEvent(EventID.OnReturnToActivityEntry)
  return true
end

function M:OnHide(HideTag)
  DNASeasonActivityBackdrop.OnPageHide(self, HideTag)
end

function M:OnShow(ShowTag)
  DNASeasonActivityBackdrop.OnPageShow(self, ShowTag)
end

function M:InitComTab()
  if not IsValid(self.Tab) then
    return
  end
  self.Tab:Init({
    TitleName = GText("UI_DNASeasonQuest_Title"),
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
            ClickCallback = self.OnClickClose,
            Owner = self
          }
        },
        GamePadInfoList = {
          {
            Type = "Img",
            ImgShortPath = "B",
            ClickCallback = self.OnClickClose,
            Owner = self
          }
        },
        Desc = GText("UI_BACK")
      }
    },
    BackCallback = self.OnClickClose,
    OwnerPanel = self
  })
end

function M:OnMouseButtonDown(MyGeometry, MouseEvent)
  if self.IsInUIMode then
    self:SetInputUIOnly(true)
  end
  self:SetFocus()
  return UE4.UWidgetBlueprintLibrary.UnHandled()
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  local IsEventHandled = false
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    if IsValid(self.Tab) then
      IsEventHandled = self.Tab:Handle_KeyEventOnGamePad(InKeyName)
    end
  elseif "Escape" == InKeyName or "Android_Back" == InKeyName then
    if not UIManager(self):GetUIObj("CommonDialog") then
      IsEventHandled = true
      self:OnClickClose()
    end
  elseif IsValid(self.Tab) then
    if self.Tab.Handle_KeyEventOnPC then
      IsEventHandled = self.Tab:Handle_KeyEventOnPC(InKeyName)
    elseif self.Tab.Handle_KeyEventOnTouch then
      IsEventHandled = self.Tab:Handle_KeyEventOnTouch(InKeyName)
    end
  end
  if IsEventHandled then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return UE4.UWidgetBlueprintLibrary.UnHandled()
end

function M:LoadRemainTimeWidget()
  if not IsValid(self.Tab) or not IsValid(self.Tab.Pos_Common) then
    return
  end
  local PosCommon = self.Tab.Pos_Common
  PosCommon:ClearChildren()
  self.TimeWidget = UIManager(self):CreateWidget("WidgetBlueprint'/Game/UI/WBP/Common/Tab/Widget/WBP_Com_TabTime.WBP_Com_TabTime'", false)
  if not IsValid(self.TimeWidget) then
    return
  end
  PosCommon:AddChild(self.TimeWidget)
end

function M:UnloadRemainTimeWidget()
  if IsValid(self.TimeWidget) then
    self.TimeWidget:RemoveFromParent()
    self.TimeWidget = nil
  end
  if IsValid(self.Tab) and IsValid(self.Tab.Pos_Common) then
    self.Tab.Pos_Common:ClearChildren()
    self.Tab.Pos_Common:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function M:RefreshRemainTime()
  if not IsValid(self.Tab) or not IsValid(self.Tab.Pos_Common) then
    return
  end
  local PosCommon = self.Tab.Pos_Common
  if not IsValid(self.TimeWidget) or not IsValid(self.TimeWidget.Com_Time) then
    PosCommon:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  local EndTime = DNASeasonQuestController:GetModel():GetEventEndTime()
  if not EndTime or EndTime <= TimeUtils.NowTime() then
    PosCommon:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  local TimeDict = UIUtils.GetLeftTimeStrStyle2(EndTime)
  self.TimeWidget.Com_Time:SetTimeText(GText("UI_GameEvent_EventTimeRemain"), TimeDict)
  PosCommon:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
end

function M:BindQuestEmptyContent()
  if self.bQuestEmptyContentBound then
    return
  end
  if not IsValid(self.List_Quest) then
    return
  end
  self.List_Quest.OnCreateEmptyContent:Bind(self, self.CreateQuestEmptyContent)
  self.bQuestEmptyContentBound = true
end

function M:CreateQuestEmptyContent()
  local Obj = NewObject(UIUtils.GetCommonItemContentClass())
  Obj.IsEmpty = true
  Obj.OwnerWidget = self
  self:AssignQuestEntryIn(Obj)
  return Obj
end

function M:CancelQuestEntryIn()
  self.bQuestEntryInActive = false
  self.QuestEntryInToken = (self.QuestEntryInToken or 0) + 1
  self.QuestEntryInSerial = 0
end

function M:BeginQuestEntryIn()
  self.bQuestEntryInActive = true
  self.QuestEntryInToken = (self.QuestEntryInToken or 0) + 1
  self.QuestEntryInSerial = 0
end

function M:AssignQuestEntryIn(Content)
  if not Content or not self.bQuestEntryInActive then
    return
  end
  self.QuestEntryInSerial = (self.QuestEntryInSerial or 0) + 1
  Content.EntryInIndex = self.QuestEntryInSerial - 1
  Content.bPlayEntryIn = true
end

function M:RefreshPage()
  local Model = DNASeasonQuestController:GetModel()
  self.SelectedPhaseId = Model:GetDefaultPhaseId()
  self:RefreshPhaseList()
  self:RequestScrollPhaseListToSelectedSecondSlot()
  self:RefreshQuestList(true)
  self:RefreshCoreQuest()
  self:RefreshSeasonBuff()
  self:RefreshShop()
  self:RefreshRemainTime()
end

function M:RefreshQuestProgress(bRefreshLock)
  if not self:TryRefreshQuestItemsBySort() then
    self:RefreshQuestItemsInPlace()
  end
  self:RefreshCoreQuestProgress()
  self:RefreshPhaseItemStates(true == bRefreshLock)
end

function M:TryRefreshQuestItemsBySort()
  if not (IsValid(self.List_Quest) and self.List_Quest.GetListItems) or not self.SelectedPhaseId then
    return false
  end
  local ListItems = self.List_Quest:GetListItems()
  if not ListItems or not ListItems.ToTable then
    return false
  end
  local Model = DNASeasonQuestController:GetModel()
  local ExpectedQuests = {}
  for _, QuestItem in ipairs(Model:GetQuestList(self.SelectedPhaseId)) do
    if not QuestItem.IsCoreQuest then
      ExpectedQuests[#ExpectedQuests + 1] = QuestItem
    end
  end
  local CurrentContents = {}
  for _, Content in ipairs(ListItems:ToTable()) do
    if Content and Content.IsEmpty ~= true and Content.QuestId then
      CurrentContents[#CurrentContents + 1] = Content
    end
  end
  if #ExpectedQuests ~= #CurrentContents then
    self:RefreshQuestList(false)
    return true
  end
  local bOrderChanged = false
  for Index, QuestItem in ipairs(ExpectedQuests) do
    local Content = CurrentContents[Index]
    if not Content or Content.QuestId ~= QuestItem.QuestId then
      bOrderChanged = true
      break
    end
  end
  if not bOrderChanged then
    return false
  end
  local bUnlocked = Model:IsPhaseUnlocked(self.SelectedPhaseId)
  for Index, Content in ipairs(CurrentContents) do
    local QuestItem = ExpectedQuests[Index]
    Content.QuestId = QuestItem.QuestId
    Content.Config = QuestItem.Config
    Content.Runtime = QuestItem.Runtime
    Content.CanGetReward = QuestItem.CanGetReward
    Content.IsUnlocked = bUnlocked
    local Entry = Content.SelfWidget
    if IsValid(Entry) and Entry.Content == Content then
      if Entry.IsQuestTypeShell and Entry:IsQuestTypeShell() and Entry.ApplyShellQuest then
        Entry:ApplyShellQuest(Content)
      elseif Entry.ApplyQuestBody then
        Entry:ApplyQuestBody(Content)
      end
    end
  end
  return true
end

function M:RefreshQuestItemsInPlace()
  if not (IsValid(self.List_Quest) and self.List_Quest.GetListItems) or not self.SelectedPhaseId then
    return
  end
  local ListItems = self.List_Quest:GetListItems()
  if not ListItems or not ListItems.ToTable then
    return
  end
  local Model = DNASeasonQuestController:GetModel()
  local QuestById = {}
  for _, QuestItem in ipairs(Model:GetQuestList(self.SelectedPhaseId)) do
    QuestById[QuestItem.QuestId] = QuestItem
  end
  local bUnlocked = Model:IsPhaseUnlocked(self.SelectedPhaseId)
  for _, Content in ipairs(ListItems:ToTable()) do
    if Content and Content.IsEmpty ~= true and Content.QuestId then
      local QuestItem = QuestById[Content.QuestId]
      if QuestItem then
        Content.Runtime = QuestItem.Runtime
        Content.CanGetReward = QuestItem.CanGetReward
        Content.Config = QuestItem.Config
        Content.IsUnlocked = bUnlocked
        local Entry = Content.SelfWidget
        if IsValid(Entry) and Entry.Content == Content and Entry.RefreshQuestContent then
          Entry:RefreshQuestContent()
        end
      end
    end
  end
end

function M:RefreshPhaseItemStates(bRefreshLock)
  if not IsValid(self.List_Phase) or not self.List_Phase.GetListItems then
    return
  end
  local ListItems = self.List_Phase:GetListItems()
  if not ListItems or not ListItems.ToTable then
    return
  end
  local Model = DNASeasonQuestController:GetModel()
  for _, Content in ipairs(ListItems:ToTable()) do
    if Content and Content.QuestPhaseId then
      Content.IsUnlocked = Model:IsPhaseUnlocked(Content.QuestPhaseId)
      Content.IsFinished = Model:IsPhaseCoreQuestFinished(Content.QuestPhaseId)
      local Entry = Content.Entry
      if IsValid(Entry) and Entry.RefreshPhaseState then
        Entry:RefreshPhaseState(bRefreshLock)
      end
    end
  end
end

function M:RefreshPhaseList()
  if not IsValid(self.List_Phase) then
    return
  end
  self.List_Phase:ClearListItems()
  local Model = DNASeasonQuestController:GetModel()
  local PhaseList = Model:GetPhaseList()
  local PhaseCount = #PhaseList
  for Index, PhaseConfig in ipairs(PhaseList) do
    local QuestPhaseId = PhaseConfig.QuestPhaseId
    local Content = NewObject(UIUtils.GetCommonItemContentClass())
    Content.QuestPhaseId = QuestPhaseId
    Content.Index = PhaseConfig.Index or Index
    Content.IsFirst = 1 == Index
    Content.IsLast = Index == PhaseCount
    Content.IsUnlocked = Model:IsPhaseUnlocked(QuestPhaseId)
    Content.IsFinished = Model:IsPhaseCoreQuestFinished(QuestPhaseId)
    Content.IsSelected = QuestPhaseId == self.SelectedPhaseId
    Content.OwnerWidget = self
    self.List_Phase:AddItem(Content)
  end
  self:RefreshPhaseSwitchKeys()
end

function M:GetSelectedPhaseIndex()
  local Model = DNASeasonQuestController:GetModel()
  local PhaseList = Model:GetPhaseList()
  for Index, PhaseConfig in ipairs(PhaseList) do
    if PhaseConfig.QuestPhaseId == self.SelectedPhaseId then
      return Index
    end
  end
  return nil
end

function M:ScrollPhaseListToSelectedSecondSlot()
  self:TryScrollPhaseListToSelectedSecondSlot()
end

function M:TryScrollPhaseListToSelectedSecondSlot()
  if not IsValid(self.List_Phase) or not self.List_Phase.ScrollIndexIntoView then
    return true
  end
  local SelIndex = self:GetSelectedPhaseIndex()
  if not SelIndex or SelIndex < 2 then
    return true
  end
  if self.List_Phase.GetScrollOffsetOfEnd then
    local MaxOffset = self.List_Phase:GetScrollOffsetOfEnd() or 0
    if MaxOffset <= 0 then
      return false
    end
  end
  self.List_Phase:ScrollIndexIntoView(SelIndex - 2)
  return true
end

function M:RequestScrollPhaseListToSelectedSecondSlot()
  self.bPendingPhaseScrollSecondSlot = true
  if self:TryScrollPhaseListToSelectedSecondSlot() then
    self.bPendingPhaseScrollSecondSlot = false
  end
end

function M:BindPhaseListEntryInitialized()
  if self.bPhaseListEntryBound then
    return
  end
  if not IsValid(self.List_Phase) or not self.List_Phase.BP_OnEntryInitialized then
    return
  end
  self.List_Phase.BP_OnEntryInitialized:Add(self, self.OnPhaseEntryInitialized)
  self.bPhaseListEntryBound = true
end

function M:UnbindPhaseListEntryInitialized()
  if not self.bPhaseListEntryBound then
    return
  end
  if IsValid(self.List_Phase) and self.List_Phase.BP_OnEntryInitialized then
    self.List_Phase.BP_OnEntryInitialized:Remove(self, self.OnPhaseEntryInitialized)
  end
  self.bPhaseListEntryBound = false
end

function M:OnPhaseEntryInitialized(Content, Entry)
  if not IsValid(self) then
    return
  end
  if not self.bPendingPhaseScrollSecondSlot then
    return
  end
  if self:TryScrollPhaseListToSelectedSecondSlot() then
    self.bPendingPhaseScrollSecondSlot = false
  end
end

function M:RefreshQuestList(bPlayEntriesAnim)
  if not IsValid(self.List_Quest) then
    return
  end
  self:CancelQuestEntryIn()
  self.List_Quest:ClearListItems()
  if not self.SelectedPhaseId then
    return
  end
  if bPlayEntriesAnim then
    self:BeginQuestEntryIn()
  end
  local Model = DNASeasonQuestController:GetModel()
  local QuestList = Model:GetQuestList(self.SelectedPhaseId)
  for _, QuestItem in ipairs(QuestList) do
    if not QuestItem.IsCoreQuest then
      local Content = NewObject(UIUtils.GetCommonItemContentClass())
      Content.QuestPhaseId = self.SelectedPhaseId
      Content.QuestId = QuestItem.QuestId
      Content.Config = QuestItem.Config
      Content.Runtime = QuestItem.Runtime
      Content.CanGetReward = QuestItem.CanGetReward
      Content.IsUnlocked = Model:IsPhaseUnlocked(self.SelectedPhaseId)
      Content.OwnerWidget = self
      self:AssignQuestEntryIn(Content)
      self.List_Quest:AddItem(Content)
    end
  end
  self.List_Quest:RequestFillEmptyContent()
  if self.RefreshQuestItemNavigation then
    self:RefreshQuestItemNavigation()
  end
end

function M:CollapseCoreQuest()
  if not IsValid(self.PhaseCoreQuest) then
    return
  end
  if self.PhaseCoreQuest.StopOpenIn then
    self.PhaseCoreQuest:StopOpenIn()
  end
  self.PhaseCoreQuest.QuestData = nil
  if IsValid(self.PhaseCoreQuest.List_Reward) then
    if self.UnlockRewardListNavigation and self.LockedRewardList == self.PhaseCoreQuest.List_Reward then
      self:UnlockRewardListNavigation()
    end
    self.PhaseCoreQuest.List_Reward:ClearListItems()
  end
  self.PhaseCoreQuest:SetVisibility(UIConst.VisibilityOp.Collapsed)
end

function M:BuildCurrentCoreQuestData()
  if not self.SelectedPhaseId then
    return nil
  end
  local Model = DNASeasonQuestController:GetModel()
  local CoreQuestId = Model:GetPhaseCoreQuestId(self.SelectedPhaseId)
  if not CoreQuestId then
    return nil
  end
  local CoreItem
  local QuestList = Model:GetQuestList(self.SelectedPhaseId)
  for _, QuestItem in ipairs(QuestList) do
    if QuestItem.IsCoreQuest then
      CoreItem = QuestItem
      break
    end
  end
  if not CoreItem then
    return nil
  end
  return {
    QuestPhaseId = self.SelectedPhaseId,
    QuestId = CoreItem.QuestId,
    Config = CoreItem.Config,
    Runtime = CoreItem.Runtime,
    CanGetReward = CoreItem.CanGetReward,
    IsUnlocked = Model:IsPhaseUnlocked(self.SelectedPhaseId),
    ImagePath = Model:GetPhotoImagePath(),
    OwnerWidget = self
  }
end

function M:RefreshCoreQuest()
  if not IsValid(self.PhaseCoreQuest) then
    return
  end
  local QuestData = self:BuildCurrentCoreQuestData()
  if not QuestData then
    self:CollapseCoreQuest()
    return
  end
  self.PhaseCoreQuest:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.PhaseCoreQuest:Refresh(QuestData)
end

function M:RefreshCoreQuestProgress()
  if not IsValid(self.PhaseCoreQuest) or not self.PhaseCoreQuest.RefreshProgress then
    return
  end
  local QuestData = self:BuildCurrentCoreQuestData()
  if not QuestData then
    return
  end
  self.PhaseCoreQuest:RefreshProgress(QuestData)
end

function M:RefreshSeasonBuff()
  if not IsValid(self.SeasonBuff) then
    return
  end
  local Model = DNASeasonQuestController:GetModel()
  local BuffList = {}
  for _, BuffTypeInfo in ipairs(Model:GetBuffTypeList()) do
    local BuffType = BuffTypeInfo.BuffType
    local Config = BuffTypeInfo.Config or {}
    local Level = Model:GetBuffLevel(BuffType)
    local MaxLevel = Model:GetMaxBuffLevel(BuffType)
    local Percent = 0
    if MaxLevel > 0 then
      Percent = Level / MaxLevel
    end
    table.insert(BuffList, {
      BuffType = BuffType,
      Level = Level,
      MaxLevel = MaxLevel,
      Percent = Percent,
      DropBonusPercent = Model:ConvertRateToPercent(Model:GetBuffDropBonusRate(BuffType)),
      SIcon = Config.SIcon,
      Icon = Config.Icon,
      BuffDes = Config.BuffDes,
      OwnerWidget = self
    })
  end
  self.SeasonBuff:Refresh({
    BuffList = BuffList,
    CanUpgrade = Model:HasBuffCanUpgrade(),
    IsEventOpen = Model:IsEventOpen() == true,
    OwnerWidget = self
  })
end

function M:OpenBuffDialog()
  if DNASeasonQuestController:GetModel():IsEventOpen() ~= true then
    return
  end
  if self.CaptureGamepadFocusRestore then
    self.BuffDialogRestoreQuestId = self:CaptureGamepadFocusRestore()
  end
  UIManager(self):ShowCommonPopupUI(DNASeasonQuestCommon.PopupBuffDialog, {
    Title = "UI_DNASeasonQuest_BuffTitle",
    OnCloseCallbackObj = self,
    OnCloseCallbackFunction = self.OnBuffDialogClosed
  }, self)
end

function M:OnBuffDialogClosed()
  local QuestId = self.BuffDialogRestoreQuestId
  self.BuffDialogRestoreQuestId = nil
  if not IsValid(self) then
    return
  end
  if not UIUtils.IsGamepadInput() then
    self:FocusSelfForKeyboard()
    return
  end
  if self.RestoreQuestListFocusAfterDialog then
    self:RestoreQuestListFocusAfterDialog(QuestId)
    return
  end
  if self.FocusQuestListByQuestId then
    self:FocusQuestListByQuestId(QuestId)
  end
end

function M:BindShopClick()
  if self.bShopClickBound then
    return
  end
  if not IsValid(self.Btn_Shop) or not IsValid(self.Btn_Shop.Btn_Click) then
    return
  end
  self.Btn_Shop.Btn_Click.OnClicked:Add(self, self.OnClickShop)
  self.bShopClickBound = true
end

function M:RefreshShop()
  local ShopJumpId = DNASeasonQuestController:GetModel():GetShopJumpId()
  if IsValid(self.Btn_Shop) then
    self.Btn_Shop:SetVisibility(ShopJumpId and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
  if IsValid(self.Text_Shop) then
    self.Text_Shop:SetText(GText("UI_DNASeasonQuest_Shop"))
  end
  if self.UpdateGamepadKeyInfo then
    self:UpdateGamepadKeyInfo(self.FocusMode or 1)
  end
end

function M:OnClickShop()
  if not DNASeasonQuestController:GetModel():GetShopJumpId() then
    return false
  end
  if self.CaptureGamepadFocusRestore then
    self.bRestoreFocusAfterShop = true
    self.ShopRestoreQuestId = self:CaptureGamepadFocusRestore()
  end
  local bJumped = true == DNASeasonQuestController:JumpToSeasonShop()
  if not bJumped then
    self.bRestoreFocusAfterShop = false
    self.ShopRestoreQuestId = nil
  end
  return bJumped
end

function M:OnPhaseClicked(QuestPhaseId)
  if not QuestPhaseId or self.SelectedPhaseId == QuestPhaseId then
    return
  end
  self.SelectedPhaseId = QuestPhaseId
  self:ApplyPhaseSelection(QuestPhaseId)
  self:RefreshQuestList(true)
  self:RefreshCoreQuest()
  self:RefreshPhaseSwitchKeys()
  if self.UpdateGamepadKeyInfo then
    self:UpdateGamepadKeyInfo(self.FocusMode or 1)
  end
end

function M:SelectAdjacentPhase(Delta)
  if not Delta or 0 == Delta then
    return false
  end
  local Model = DNASeasonQuestController:GetModel()
  local PhaseList = Model:GetPhaseList()
  local PhaseCount = #PhaseList
  if PhaseCount <= 1 then
    return false
  end
  local CurIndex
  for Index, PhaseConfig in ipairs(PhaseList) do
    if PhaseConfig.QuestPhaseId == self.SelectedPhaseId then
      CurIndex = Index
      break
    end
  end
  if not CurIndex then
    return false
  end
  local NewIndex = CurIndex + Delta
  if NewIndex < 1 or PhaseCount < NewIndex then
    return false
  end
  local NewPhaseId = PhaseList[NewIndex].QuestPhaseId
  self:PlayPhaseButtonSound(self)
  self:OnPhaseClicked(NewPhaseId)
  self:ScrollPhaseListToSelectedSecondSlot()
  return true
end

function M:RefreshPhaseSwitchKeys()
end

function M:ApplyPhaseSelection(QuestPhaseId)
  if not IsValid(self.List_Phase) or not self.List_Phase.GetListItems then
    return
  end
  local ListItems = self.List_Phase:GetListItems()
  if not ListItems or not ListItems.ToTable then
    return
  end
  for _, Content in ipairs(ListItems:ToTable()) do
    if Content then
      local bSelected = Content.QuestPhaseId == QuestPhaseId
      local bChanged = Content.IsSelected == true ~= bSelected
      Content.IsSelected = bSelected
      local Entry = Content.Entry
      if bChanged and IsValid(Entry) and Entry.SetSelected then
        Entry:SetSelected(bSelected)
      end
    end
  end
end

function M:NotifyOnSeasonReady()
  DNASeasonQuestController:GetModel():ClearSeasonQuestNew()
  self:RefreshPage()
end

function M:NotifyOnQuestChanged(QuestIds)
  self:RefreshQuestProgress()
end

function M:NotifyOnPhaseUnlockChanged()
  self:RefreshQuestProgress(true)
end

function M:NotifyOnBuffChanged(BuffTypes)
  self:RefreshSeasonBuff()
end

function M:NotifyOnBuffCostChanged(ResourceId)
  self:RefreshSeasonBuff()
end

function M:NotifyOnRemainTimeTick(RemainSeconds)
  self:RefreshRemainTime()
end

function M:OnDestroyed()
  self:StopPageOpenSound()
  self:CancelQuestEntryIn()
  if self:IsExistTimer("FocusSelfForKeyboard") then
    self:RemoveTimer("FocusSelfForKeyboard")
  end
  if self.UnbindQuestListGamepadFocus then
    self:UnbindQuestListGamepadFocus()
  end
  if self.UnlockRewardListNavigation then
    self:UnlockRewardListNavigation()
  end
  self.bPendingPhaseScrollSecondSlot = false
  self:UnbindPhaseListEntryInitialized()
  if IsValid(self.Out) then
    self:UnbindAllFromAnimationFinished(self.Out)
  end
  if self.bQuestEmptyContentBound and IsValid(self.List_Quest) then
    self.List_Quest.OnCreateEmptyContent:Unbind()
  end
  self.bQuestEmptyContentBound = false
  if self.bShopClickBound and IsValid(self.Btn_Shop) and IsValid(self.Btn_Shop.Btn_Click) then
    self.Btn_Shop.Btn_Click.OnClicked:Remove(self, self.OnClickShop)
  end
  self.bShopClickBound = false
  self:UnloadRemainTimeWidget()
  if IsValid(self.PhaseCoreQuest) and self.PhaseCoreQuest.ResetOpenIn then
    self.PhaseCoreQuest:ResetOpenIn()
  end
  self.SelectedPhaseId = nil
  DNASeasonQuestController:UnRegisterEvent(self)
  DNASeasonQuestController:SetRemainTimeViewActive(false)
  M.Super.OnDestroyed(self)
end

return M
