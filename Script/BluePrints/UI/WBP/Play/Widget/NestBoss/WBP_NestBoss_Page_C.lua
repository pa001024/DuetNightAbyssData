require("UnLua")
local ItemUtils = require("Utils.ItemUtils")
local DNASeasonUtils = require("Utils.DNASeasonUtils")
local DNASeasonActivityBackdrop = require("BluePrints.UI.WBP.Season.Common.DNASeasonActivityBackdrop")
local NestBossUtils = require("BluePrints.UI.WBP.Play.Widget.NestBoss.NestBossUtils")
local BOSS_ITEM_CONTENT_CLASS_PATH = "/Game/UI/UI_PC/Common/Common_Item_subsize_PC_Content.Common_Item_subsize_PC_Content_C"
local FILL_BOSS_EMPTY_TIMER = "NestBossFillBossEmpty"
local RESTORE_REWARD_FOCUS_TIMER = "NestBossRestoreRewardFocus"
local FILL_REWARD_EMPTY_TIMER = "NestBossFillRewardEmpty"
local FILL_BOSS_EMPTY_MAX_TRY = 20
local SEASON_POPUP_TEMP_BAG_FULL = DNASeasonUtils.PopupTempBagFullId
local SEASON_POPUP_NO_KEY = NestBossUtils.PopupNoKeyId
local SEASON_BAG_ENTRANCE_PATH_P = "WidgetBlueprint'/Game/UI/WBP/Season/PC/WBP_Season_EntranceBag_P.WBP_Season_EntranceBag_P'"
local SEASON_BAG_ENTRANCE_PATH_M = "WidgetBlueprint'/Game/UI/WBP/Season/Mobile/WBP_Season_EntranceBag_M.WBP_Season_EntranceBag_M'"
local UI_CONFIG_NAME = "NestBossPage"
local BAG_LONG_PRESS_INTERVAL = 0.8
local BAG_LONG_PRESS_TIMER_KEY = "NestBossBagLongPress"
local M = Class({
  "BluePrints.UI.BP_UIState_C",
  "BluePrints.UI.WBP.Play.Widget.Common.TeamEnterDungeonComponent"
})

function M:Initialize(Initializer)
  M.Super.Initialize(self)
  self.SelectedIndex = nil
  self.CurBossId = nil
  self.CurSelectedDungeonId = nil
  self.CurrentBossConfig = nil
  self.SquadId = nil
  self.BossConfigById = {}
  self.BossBackground = nil
  self.TitleWidget = nil
  self.TitleWidgetCache = {}
  self.FillEmptyTryTime = 0
  self.IsInSelectState = false
  self.bRewardTipOpen = false
  self.CurRewardContent = nil
  self.CurTierId = nil
  self.TeamHeadUI = nil
  self.bTeamHeadFocused = false
  self.SavedAuxiliaryKeyTips = nil
  self.bBagLongPressActive = false
  self.bBagLongPressFired = false
  self.EnterPopup = nil
  self.BagEntranceWidget = nil
end

function M:Construct()
  M.Super.Construct(self)
  self.bIsFocusable = true
  self:FocusSelfForKeyboard()
  self:SetBaseName(self.ConfigName or UI_CONFIG_NAME)
  self:InitEnterDungeon({
    SoloButton = self.Btn_Enter,
    SoloTextKey = "UI_HardBoss_Track"
  })
  if self.DefaultList then
    self.DefaultList:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  self:AddDispatcher(EventID.CurrentSquadChange, self, self.OnCurrentSquadChange)
  self:AddDispatcher(EventID.UnLoadUI, self, self.OnSystemUIUnLoad)
  self:AddDispatcher(EventID.DNASeasonTierChanged, self, self.OnSeasonTierChanged)
  if self.ListView_Rewards then
    self.ListView_Rewards.BP_OnItemSelectionChanged:Add(self, self.OnRewardItemSelectionChanged)
  end
  if self.List_Boss then
    self.List_Boss.BP_OnItemSelectionChanged:Add(self, self.OnBossItemSelectionChanged)
  end
  self:InitCommonTab()
  self:FixTopRightOrder()
  self:InitSeasonBagEntrance()
  self:InitTeamInfo()
  self:InitGamepadKeyWidgets()
  self:InitSeasonDifficulty()
  self:RefreshStaticText()
  self:InitBossList()
  self:ListenInputMethodChanged()
end

function M:OnShow(ShowTag)
  M.Super.OnShow(self, ShowTag)
  self:StopBagLongPress()
  self:RefreshSeasonBagEntranceKey(UIUtils.IsGamepadInput())
  self:RefreshTopCurrency()
  self:RefreshBagReddot()
end

function M:Destruct()
  self:RemoveTimer(FILL_BOSS_EMPTY_TIMER)
  self:RemoveTimer(FILL_REWARD_EMPTY_TIMER)
  self:RemoveTimer(RESTORE_REWARD_FOCUS_TIMER)
  self:RemoveTimer(RESTORE_REWARD_FOCUS_TIMER .. "Retry")
  self:RemoveTimer(BAG_LONG_PRESS_TIMER_KEY)
  self:RemoveDispatcher(EventID.CurrentSquadChange)
  self:RemoveDispatcher(EventID.UnLoadUI)
  self:RemoveDispatcher(EventID.DNASeasonTierChanged)
  if self.bInputMethodListening and IsValid(self.GameInputModeSubsystem) then
    self.GameInputModeSubsystem.OnInputMethodChanged:Remove(self, self.OnInputMethodChanged)
    self.bInputMethodListening = false
  end
  self:DeinitEnterDungeon()
  self:ReleaseTeamInfo()
  self.BossConfigById = nil
  self.CurrentBossConfig = nil
  self.BossBackground = nil
  self.TitleWidget = nil
  self.TitleWidgetCache = nil
  self.TopCurrencyWidgets = nil
  self.BagEntranceWidget = nil
  M.Super.Destruct(self)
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

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  if not UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    return M.Super.OnPreviewKeyDown(self, MyGeometry, InKeyEvent)
  end
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if InKeyName == UIConst.GamePadKey.DPadUp then
    if self:IsFocusInBossList() and self:CanTriggerBagLongPress() then
      self:StartBagLongPress()
      return UIUtils.Handled
    end
    return UIUtils.Unhandled
  end
  if InKeyName ~= UIConst.GamePadKey.DPadLeft and InKeyName ~= UIConst.GamePadKey.DPadRight then
    return UIUtils.Unhandled
  end
  if not self:IsFocusInBossList() then
    return UIUtils.Unhandled
  end
  if self.IsInSelectState or self:IsSquadPanelOnGamepad() or self:IsResourceBarFocused() then
    return UIUtils.Unhandled
  end
  if InKeyName == UIConst.GamePadKey.DPadLeft then
    self:OpenAutoPhantomMenu()
  else
    self:ToggleAutoPhantomSummon()
  end
  return UIUtils.Handled
end

function M:IsFocusInBossList()
  local List = self.List_Boss
  if not IsValid(List) then
    return false
  end
  return List:HasAnyUserFocus() or List:HasFocusedDescendants()
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    if self:HandleGamePadKeyDown(InKeyName) then
      return UIUtils.Handled
    end
  elseif "I" == InKeyName then
    if self:IsEnterPopupShowing() then
      return UIUtils.Unhandled
    end
    self:OpenSeasonBag()
    return UIUtils.Handled
  end
  if "Escape" == InKeyName and self:IsEnterPopupShowing() then
    return UIUtils.Unhandled
  end
  return M.Super.OnKeyDown(self, MyGeometry, InKeyEvent)
end

function M:OnKeyUp(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if InKeyName == UIConst.GamePadKey.DPadUp then
    self:StopBagLongPress()
  end
  if M.Super.OnKeyUp then
    return M.Super.OnKeyUp(self, MyGeometry, InKeyEvent)
  end
  return UIUtils.Unhandled
end

function M:CanTriggerBagLongPress()
  if self.IsInSelectState or self.bRewardTipOpen or self:IsEnterPopupShowing() then
    return false
  end
  if self:IsSquadPanelExpanded() or self.bTeamHeadFocused or self:IsResourceBarFocused() then
    return false
  end
  return true
end

function M:StartBagLongPress()
  if self.bBagLongPressActive or self.bBagLongPressFired then
    return
  end
  self.bBagLongPressActive = true
  self.bBagLongPressFired = false
  self:AddTimer(BAG_LONG_PRESS_INTERVAL, function()
    if not IsValid(self) then
      return
    end
    self.bBagLongPressActive = false
    self.bBagLongPressFired = true
    self:OpenSeasonBag()
  end, false, 0, BAG_LONG_PRESS_TIMER_KEY, true)
end

function M:StopBagLongPress()
  self:RemoveTimer(BAG_LONG_PRESS_TIMER_KEY)
  self.bBagLongPressActive = false
  self.bBagLongPressFired = false
end

function M:HandleGamePadKeyDown(InKeyName)
  if self:IsEnterPopupShowing() then
    return false
  end
  if self.IsInSelectState then
    if self.bRewardTipOpen then
      return false
    end
    if InKeyName == UIConst.GamePadKey.FaceButtonRight then
      self:LeaveSelectMode()
      return true
    end
    if InKeyName == UIConst.GamePadKey.DPadLeft or InKeyName == UIConst.GamePadKey.DPadRight or InKeyName == UIConst.GamePadKey.DPadUp or InKeyName == UIConst.GamePadKey.DPadDown then
      return false
    end
    return true
  end
  if self:IsSquadPanelOnGamepad() then
    if InKeyName == UIConst.GamePadKey.SpecialRight or InKeyName == UIConst.GamePadKey.FaceButtonRight then
      self.DefaultList:OnCloseSquadGamepad()
      self:FocusBossList()
      return true
    end
    return false
  end
  if self:IsResourceBarFocused() then
    return false
  end
  if InKeyName == UIConst.GamePadKey.RightThumb then
    return self:FocusResourceBar()
  end
  if InKeyName == UIConst.GamePadKey.DPadLeft or InKeyName == UIConst.GamePadKey.DPadRight then
    if not self:IsFocusInBossList() then
      return false
    end
    if InKeyName == UIConst.GamePadKey.DPadLeft then
      self:OpenAutoPhantomMenu()
    else
      self:ToggleAutoPhantomSummon()
    end
    return true
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonBottom then
    self:OnClickSolo()
    return true
  end
  if InKeyName == UIConst.GamePadKey.LeftThumb then
    if self.ListView_Rewards and self.ListView_Rewards:GetVisibility() ~= UIConst.VisibilityOp.Collapsed then
      self:EnterSelectMode()
      return true
    end
    return false
  end
  if InKeyName == UIConst.GamePadKey.SpecialLeft then
    if self.Btn_Difficulty then
      self.Btn_Difficulty:Trigger()
    end
    return true
  end
  if InKeyName == UIConst.GamePadKey.SpecialRight then
    if self.DefaultList and self.DefaultList:GetVisibility() ~= UIConst.VisibilityOp.Collapsed then
      self.DefaultList:OnOpenSquadGamepad()
      return true
    end
    return false
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonRight then
    self:OnReturnKeyDown()
    return true
  end
  return false
end

function M:ListenInputMethodChanged()
  if self.bInputMethodListening then
    return
  end
  if not IsValid(self.GameInputModeSubsystem) then
    self.GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
  end
  if not IsValid(self.GameInputModeSubsystem) then
    return
  end
  self.GameInputModeSubsystem.OnInputMethodChanged:Add(self, self.OnInputMethodChanged)
  self.bInputMethodListening = true
end

function M:OnInputMethodChanged(CurInputDevice)
  if CurInputDevice ~= ECommonInputType.Gamepad then
    return
  end
  if not self:IsSquadPanelExpanded() then
    return
  end
  self:FocusSquadPanel()
end

function M:OnUpdateUIStyleByInputTypeChange(CurInputDevice, CurGamepadName)
  if CurInputDevice == ECommonInputType.Touch then
    return
  end
  local bGamepad = CurInputDevice == ECommonInputType.Gamepad
  self:RefreshSeasonBagEntranceKey(bGamepad)
  if bGamepad and self:IsSquadPanelExpanded() then
    self.DefaultList:OnUpdateUIStyleByInputTypeChange(CurInputDevice, CurGamepadName)
    self:FocusSquadPanel()
    return
  end
  self:RefreshEnterDungeonKeyVisible(CurInputDevice)
  if self.DefaultList then
    self.DefaultList:OnUpdateUIStyleByInputTypeChange(CurInputDevice, CurGamepadName)
  end
  if self.IsInSelectState then
    self:SetAuxiliaryKeyTipsVisible(false)
  end
  self:UpdateUIStyleInPlatform(not bGamepad)
end

function M:UpdateUIStyleInPlatform(IsUseKeyAndMouse)
  if IsUseKeyAndMouse then
    self:InitKeyboardView()
  else
    self:InitGamepadView()
  end
end

function M:InitGamepadKeyWidgets()
  if self.Key_Rewards then
    self.Key_Rewards:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.LeftThumb
        }
      }
    })
  end
  if self.Btn_Enter and self.Btn_Enter.SetDefaultGamePadImg then
    self.Btn_Enter:SetDefaultGamePadImg(UIConst.GamePadImgKey.FaceButtonBottom)
  end
end

function M:InitGamepadView()
  if self:IsSquadPanelExpanded() then
    return
  end
  if self.Key_Rewards then
    self.Key_Rewards:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  if self.Btn_Difficulty then
    self.Btn_Difficulty:SetGamePadKeyVisible(true)
  end
  self:SetEnterDungeonKeyVisible(true)
  self:InitNormalTab()
  if self:FocusEnterPopup() then
    return
  end
  self:FocusBossList()
end

function M:InitKeyboardView()
  self:LeaveSelectMode()
  if self.Key_Rewards then
    self.Key_Rewards:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if self.Btn_Difficulty then
    self.Btn_Difficulty:SetGamePadKeyVisible(false)
  end
  self:SetEnterDungeonKeyVisible(false)
  self:InitNormalTab()
end

function M:InitNormalTab()
  local Tab = self.Tab
  if not IsValid(Tab) or type(Tab.UpdateBottomKeyInfo) ~= "function" then
    return
  end
  self:SyncTabInputDevice()
  Tab:UpdateBottomKeyInfo(self:BuildBottomKeyInfo())
end

function M:BuildBottomKeyInfo()
  return {
    {
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.LeftThumb
        }
      },
      Desc = GText("UI_Controller_CheckReward"),
      bLongPress = false
    },
    {
      KeyInfoList = {
        {
          Type = "Text",
          Text = "I",
          ClickCallback = self.OnOpenSeasonBagKey,
          Owner = self
        }
      },
      Desc = GText("UI_Season_Bag_Title"),
      bLongPress = false
    },
    {
      KeyInfoList = {
        {
          Type = "Text",
          Text = "Esc",
          ClickCallback = self.OnReturnKeyDown,
          Owner = self
        }
      },
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonRight,
          ClickCallback = self.OnReturnKeyDown,
          Owner = self
        }
      },
      Desc = GText("UI_BACK"),
      bLongPress = false
    }
  }
end

function M:InitSelectTab()
  local Tab = self.Tab
  if not IsValid(Tab) or type(Tab.UpdateBottomKeyInfo) ~= "function" then
    return
  end
  self:SyncTabInputDevice()
  Tab:UpdateBottomKeyInfo({
    {
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonBottom
        }
      },
      Desc = GText("UI_Controller_CheckDetails"),
      bLongPress = false
    },
    {
      KeyInfoList = {
        {
          Type = "Text",
          Text = "Esc",
          ClickCallback = self.OnReturnKeyDown,
          Owner = self
        }
      },
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonRight,
          ClickCallback = self.OnReturnKeyDown,
          Owner = self
        }
      },
      Desc = GText("UI_BACK"),
      bLongPress = false
    }
  })
end

function M:EnterSelectMode()
  if self.IsInSelectState then
    return
  end
  self.IsInSelectState = true
  self.bRewardTipOpen = false
  if self.Key_Rewards then
    self.Key_Rewards:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if self.Btn_Difficulty then
    self.Btn_Difficulty:SetGamePadKeyVisible(false)
  end
  self:SetEnterDungeonKeyVisible(false)
  self:SetAuxiliaryKeyTipsVisible(false)
  self:InitSelectTab()
  self:SelectFirstRewardItem()
  self:SetupRewardListNavigation()
end

function M:LeaveSelectMode()
  if not self.IsInSelectState then
    return
  end
  self.IsInSelectState = false
  if self.Key_Rewards then
    self.Key_Rewards:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  if self.Btn_Difficulty then
    self.Btn_Difficulty:SetGamePadKeyVisible(true)
  end
  self:SetEnterDungeonKeyVisible(true)
  self:SetAuxiliaryKeyTipsVisible(true)
  self:InitNormalTab()
  self:ResetRewardListNavigation()
  self:FocusBossList()
end

function M:SelectFirstRewardItem()
  if not self.ListView_Rewards then
    return
  end
  if self.ListView_Rewards:GetNumItems() > 0 then
    self.CurRewardContent = self.ListView_Rewards:GetItemAt(0)
    self.ListView_Rewards:NavigateToIndex(0)
  else
    self.ListView_Rewards:SetFocus()
  end
end

function M:GetOrderedRewardEntries()
  local List = self.ListView_Rewards
  if not IsValid(List) then
    return {}
  end
  local Rows = {}
  for Index, Entry in pairs(List:GetDisplayedEntryWidgets() or {}) do
    Rows[#Rows + 1] = {Index = Index, Entry = Entry}
  end
  table.sort(Rows, function(A, B)
    return A.Index < B.Index
  end)
  local Entries = {}
  for _, Row in ipairs(Rows) do
    Entries[#Entries + 1] = Row.Entry
  end
  return Entries
end

function M:SetupRewardListNavigation()
  local List = self.ListView_Rewards
  if not IsValid(List) then
    return
  end
  local Prev
  for _, Entry in ipairs(self:GetOrderedRewardEntries()) do
    if IsValid(Entry) then
      Entry:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Stop)
      Entry:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Stop)
      if Prev then
        Prev:SetNavigationRuleExplicit(EUINavigation.Right, Entry)
        Entry:SetNavigationRuleExplicit(EUINavigation.Left, Prev)
      else
        Entry:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Stop)
      end
      Prev = Entry
    end
  end
  if Prev then
    Prev:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Stop)
  end
  List:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Stop)
  List:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Stop)
  List:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Stop)
  List:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Stop)
end

function M:ResetRewardListNavigation()
  local List = self.ListView_Rewards
  if not IsValid(List) then
    return
  end
  for _, Entry in ipairs(self:GetOrderedRewardEntries()) do
    if IsValid(Entry) then
      Entry:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Escape)
      Entry:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Escape)
      Entry:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Escape)
      Entry:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Escape)
    end
  end
  List:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Escape)
  List:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Escape)
  List:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Escape)
  List:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Escape)
end

function M:FocusBossList()
  if not self.List_Boss then
    return
  end
  if self:IsEnterPopupShowing() then
    return
  end
  local Content = self.SelectedIndex and self.List_Boss:GetItemAt(math.max(self.SelectedIndex - 1, 0))
  if Content then
    self.List_Boss:BP_NavigateToItem(Content)
  else
    self.List_Boss:SetFocus()
  end
end

function M:GetTabResourceBar()
  local Tab = self.Tab
  if not IsValid(Tab) then
    return nil
  end
  local ResourceBar = Tab.WBP_Com_Tab_ResourceBar
  if not IsValid(ResourceBar) and type(Tab.ResourceBar) == "userdata" then
    ResourceBar = Tab.ResourceBar
  end
  return IsValid(ResourceBar) and ResourceBar or nil
end

function M:FocusResourceBar()
  local Tab = self.Tab
  if not IsValid(Tab) or type(Tab.Handle_KeyEventOnGamePad) ~= "function" then
    return false
  end
  local ResourceBar = self:GetTabResourceBar()
  if ResourceBar and ResourceBar.SetLastFocusWidget then
    ResourceBar:SetLastFocusWidget(self.List_Boss)
  end
  return Tab:Handle_KeyEventOnGamePad(UIConst.GamePadKey.RightThumb)
end

function M:IsResourceBarFocused()
  local ResourceBar = self:GetTabResourceBar()
  if not ResourceBar then
    return false
  end
  return ResourceBar:HasAnyUserFocus() or ResourceBar:HasFocusedDescendants()
end

function M:OpenAutoPhantomMenu()
  local DefaultList = self.DefaultList
  if not IsValid(DefaultList) or DefaultList:GetVisibility() ~= UIConst.VisibilityOp.SelfHitTestInvisible then
    return false
  end
  local Preview = DefaultList.Preview
  if not IsValid(Preview) or type(Preview.OpenDefaultMenuAnchor) ~= "function" then
    return false
  end
  if IsValid(Preview.Panel_Summon) and Preview.Panel_Summon:GetVisibility() == UIConst.VisibilityOp.Collapsed then
    return false
  end
  Preview:OpenDefaultMenuAnchor()
  return true
end

function M:ToggleAutoPhantomSummon()
  local DefaultList = self.DefaultList
  if not IsValid(DefaultList) or DefaultList:GetVisibility() ~= UIConst.VisibilityOp.SelfHitTestInvisible then
    return false
  end
  if DefaultList.IsShow then
    return false
  end
  local Preview = DefaultList.Preview
  if not IsValid(Preview) then
    return false
  end
  local Switch = Preview.Switch_Summon
  if not IsValid(Switch) then
    return false
  end
  if IsValid(Preview.Panel_Summon) and Preview.Panel_Summon:GetVisibility() == UIConst.VisibilityOp.Collapsed then
    return false
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return false
  end
  local IsChecked = not Switch:GetChecked()
  Switch:SetChecked(IsChecked)
  Avatar:SwitchSquadAutoPhantom(IsChecked)
  return true
end

function M:SelectCellFocus()
  self:FocusBossList()
end

function M:IsSquadPanelOnGamepad()
  return self:IsSquadPanelExpanded()
end

function M:IsSquadPanelExpanded()
  local DefaultList = self.DefaultList
  if not IsValid(DefaultList) or DefaultList:GetVisibility() == UIConst.VisibilityOp.Collapsed then
    return false
  end
  if DefaultList.IsShow == true then
    return true
  end
  local Preview = DefaultList.Preview
  return IsValid(Preview) and true == Preview.IsExpand
end

function M:FocusSquadPanel()
  local DefaultList = self.DefaultList
  if not IsValid(DefaultList) then
    return false
  end
  local Armory = DefaultList.Team_Armory
  if IsValid(Armory) then
    Armory:SetFocus()
    return true
  end
  return false
end

function M:BP_GetDesiredFocusTarget()
  if self:IsSquadPanelExpanded() then
    local Armory = self.DefaultList and self.DefaultList.Team_Armory
    if IsValid(Armory) then
      return Armory
    end
  end
  local Content = self.SelectedIndex and self.List_Boss:GetItemAt(math.max(self.SelectedIndex - 1, 0))
  return Content and Content.Entry or self.List_Boss
end

function M:InitCommonTab()
  if not self.Tab then
    return
  end
  self.Tab:Init({
    LeftKey = "NotShow",
    RightKey = "NotShow",
    Tabs = {},
    DynamicNode = {
      "Back",
      "ResourceBar",
      "BottomKey"
    },
    BottomKeyInfo = {},
    StyleName = "Text",
    TitleName = GText("UI_NestBoss_Title"),
    OwnerPanel = self,
    OverridenTopResouces = {},
    BackCallback = self.OnReturnKeyDown
  })
  self:InitTopCurrency()
  self:SyncTabInputDevice()
end

function M:SyncTabInputDevice()
  local InputType = UIUtils.UtilsGetCurrentInputType()
  if InputType ~= ECommonInputType.MouseAndKeyboard and InputType ~= ECommonInputType.Gamepad then
    return
  end
  local Tab = self.Tab
  if IsValid(Tab) and type(Tab.RefreshOpInfoByInputDevice) == "function" and Tab.CurInputDeviceType ~= InputType then
    Tab:RefreshOpInfoByInputDevice(InputType, UIUtils.UtilsGetCurrentGamepadName())
  end
  local Bar = self:GetTabResourceBar()
  if IsValid(Bar) and "function" == type(Bar.HideGamePadKey) then
    Bar:HideGamePadKey(InputType ~= ECommonInputType.Gamepad)
  end
end

function M:GetTopCurrencyResourceIds()
  local Config = DataMgr.SystemUI[self.ConfigName or UI_CONFIG_NAME]
  return Config and Config.TabCoin or {}
end

function M:RefreshTopCurrencyItem(ResourceId, Widget)
  if not ResourceId or not IsValid(Widget) then
    return
  end
  local Resource = DataMgr.Resource[ResourceId]
  local Icon = Resource and Resource.Icon
  if Widget.CurrencyResourceId ~= ResourceId or Widget.CurrencyIcon ~= Icon then
    Widget.Common_Item_Icon:Init({
      UIName = "BagMain",
      Id = ResourceId,
      ItemType = "Resource",
      Icon = Icon and LoadObject(Icon),
      IsShowDetails = true,
      IsCantItemSelection = true,
      HandleMouseDown = true,
      MenuPlacement = EMenuPlacement.MenuPlacement_MenuRight
    })
    Widget.CurrencyResourceId, Widget.CurrencyIcon = ResourceId, Icon
  end
  Widget:SetAddVisibilty(false)
  Widget.WidgetSwitcher_Num:SetActiveWidgetIndex(0)
  Widget.Text_Num:SetText(DNASeasonUtils.GetDNASeasonResourceNum(ResourceId))
  Widget.Panel_Resource:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
end

function M:InitTopCurrency()
  self.TopCurrencyWidgets = {}
  if not self.Tab then
    return
  end
  local ResourceIds = self:GetTopCurrencyResourceIds()
  local Bar = self:GetTabResourceBar()
  local Panel = IsValid(Bar) and Bar.Panel_ResourceBar or self.Tab.Panel_ResourceBar
  if not IsValid(Panel) then
    return
  end
  Panel:ClearChildren()
  if IsValid(Bar) then
    Bar.ResourceBarWidget = {}
    Bar.Info = ResourceIds
  end
  for _, ResourceId in ipairs(ResourceIds) do
    local Widget = UIManager(self):_CreateWidgetNew("ResourceBar")
    if IsValid(Widget) then
      function Widget.RefreshItemInfo(Item)
        self:RefreshTopCurrencyItem(ResourceId, Item)
      end
      
      if IsValid(Bar) then
        Widget.ResourceBarHost = Bar
        Widget:BindNavigationEvents(Bar, {
          OnNavigationToBoundary = Bar.OnResourceNavigationToBoundary,
          OnAddedToFocusPath = Bar.OnResourceAddedToFocusPath
        })
        Widget:BindEventOnMenuOpenChanged(Bar, Bar.OnMenuOpenChanged)
        Bar.ResourceBarWidget[ResourceId] = Widget
      end
      Panel:AddChild(Widget)
      Widget:SetItemId(ResourceId, "Resource")
      self.TopCurrencyWidgets[ResourceId] = Widget
      if type(self.Tab.ResourceBarWidget) == "table" then
        self.Tab.ResourceBarWidget[ResourceId] = Widget
      end
    end
  end
  if next(self.TopCurrencyWidgets or {}) == nil then
    self.TopCurrencyWidgets = nil
    if type(self.Tab.OverrideTopResource) == "function" then
      self.Tab:OverrideTopResource(nil, true)
    end
    return
  end
  self:RefreshTopCurrency()
  local HasCurrency = next(ResourceIds) ~= nil
  Panel:SetVisibility(HasCurrency and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
end

function M:RefreshTopCurrency()
  for _, Widget in pairs(self.TopCurrencyWidgets or {}) do
    if IsValid(Widget) then
      Widget:RefreshItemInfo()
    end
  end
end

function M:RefreshStaticText()
  if self.Text_BossRewards then
    self.Text_BossRewards:SetText(GText("UI_NestBoss_RewardPreview"))
  end
end

function M:Close()
  if IsValid(self) and self.IsInit and not self.IsBeginToClose then
    DNASeasonActivityBackdrop.PrepareForReturnToActivity(self)
  end
  M.Super.Close(self)
end

function M:OnReturnKeyDown()
  self:Close()
end

function M:OpenSeasonBag()
  if not IsValid(self) then
    return
  end
  local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
  local BagView, Reason = SeasonBagController:OpenBag({}, self)
  if not BagView then
    DebugPrint("[NestBoss] 打开赛季背包失败:", Reason)
    self:StopBagLongPress()
  end
end

function M:OnOpenSeasonBagKey()
  self:OpenSeasonBag()
end

function M:IsMobilePlatform()
  return CommonUtils.GetDeviceTypeByPlatformName(self) == "Mobile"
end

function M:FixTopRightOrder()
  local Tab = self.Tab
  if not IsValid(Tab) then
    return
  end
  local HB = Tab.HB_RC
  local Entrance = Tab.WBP_Com_Tab_Node_Entrance
  local ResourceBar = Tab.WBP_Com_Tab_ResourceBar
  if not (IsValid(HB) and IsValid(Entrance)) or not IsValid(ResourceBar) then
    return
  end
  local EntranceIdx = HB:GetChildIndex(Entrance)
  local ResourceIdx = HB:GetChildIndex(ResourceBar)
  if EntranceIdx < 0 or EntranceIdx > ResourceIdx then
    return
  end
  if not HB:RemoveChild(Entrance) then
    DebugPrint("[NestBoss] FixTopRightOrder: RemoveChild 失败，放弃调整")
    return
  end
  local NewSlot = HB:AddChildToHorizontalBox(Entrance)
  if HB:GetChildIndex(Entrance) < 0 then
    DebugPrint("[NestBoss] FixTopRightOrder: AddChildToHorizontalBox 未生效，改走 AddChild")
    HB:AddChild(Entrance)
  end
  local Slot = UE4.UWidgetLayoutLibrary.SlotAsHorizontalBoxSlot(Entrance)
  if Slot then
    Slot:SetVerticalAlignment(EVerticalAlignment.VAlign_Center)
    Slot:SetPadding(FMargin(10, 0, 0, 0))
  end
end

function M:InitSeasonBagEntrance()
  local UIConfig = self:IsMobilePlatform() and SEASON_BAG_ENTRANCE_PATH_M or SEASON_BAG_ENTRANCE_PATH_P
  if self:IsMobilePlatform() and self:MountBagEntranceToPosRight(UIConfig) then
    self:RefreshBagReddot()
    return
  end
  local EntranceNode = self.Tab and self.Tab.WBP_Com_Tab_Node_Entrance
  if not IsValid(EntranceNode) or type(EntranceNode.AddEntranceWidget) ~= "function" then
    return
  end
  EntranceNode:AddEntranceWidget({
    UIConfig = UIConfig,
    NameTag = "SeasonBag",
    Index = 1,
    ConditionCallback = function()
      return true
    end
  })
  self:HideEntranceMenuKeyHint()
  self:RefreshSeasonBagEntranceKey(UIUtils.IsGamepadInput())
  self:RefreshBagReddot()
end

function M:HideEntranceMenuKeyHint()
  local EntranceNode = self.Tab and self.Tab.WBP_Com_Tab_Node_Entrance
  if not IsValid(EntranceNode) then
    return
  end
  EntranceNode.bHostAllowGamePadKey = false
  if type(EntranceNode.RefreshMenuKeyByInputType) == "function" then
    EntranceNode:RefreshMenuKeyByInputType()
  end
  if IsValid(EntranceNode.KeyImg_GamePad) then
    EntranceNode.KeyImg_GamePad:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function M:RefreshSeasonBagEntranceKey(bGamepad)
  if self:IsMobilePlatform() then
    return
  end
  local EntranceNode = self.Tab and self.Tab.WBP_Com_Tab_Node_Entrance
  if not IsValid(EntranceNode) then
    return
  end
  local EntranceWidget = EntranceNode.EntranceWidgetList and EntranceNode.EntranceWidgetList.SeasonBag
  if not IsValid(EntranceWidget) then
    return
  end
  if type(EntranceWidget.SetGamePadKeyVisible) == "function" then
    EntranceWidget:SetGamePadKeyVisible(true == bGamepad)
  end
end

function M:GetBagEntranceWidget()
  local EntranceNode = self.Tab and self.Tab.WBP_Com_Tab_Node_Entrance
  local Widget = EntranceNode and EntranceNode.EntranceWidgetList and EntranceNode.EntranceWidgetList.SeasonBag
  if IsValid(Widget) then
    self.BagEntranceWidget = Widget
    return Widget
  end
  if IsValid(self.BagEntranceWidget) then
    return self.BagEntranceWidget
  end
  return nil
end

function M:RefreshBagReddot(bShow)
  local Widget = self:GetBagEntranceWidget()
  if not IsValid(Widget) or type(Widget.RefreshTempBagReddot) ~= "function" then
    return
  end
  Widget:RefreshTempBagReddot(bShow)
end

function M:MountBagEntranceToPosRight(UIConfig)
  local PosRight = self.Tab and self.Tab.Pos_Right
  if not IsValid(PosRight) then
    DebugPrint("[NestBoss] Tab.Pos_Right 不存在（Mobile 端），改用通用入口节点")
    return false
  end
  if PosRight.GetChildrenCount and PosRight:GetChildrenCount() > 0 then
    DebugPrint("[NestBoss] Tab.Pos_Right 里已有残留控件（Mobile 端），先清空:", PosRight:GetChildrenCount())
  end
  PosRight:ClearChildren()
  local Widget = UIManager(self):CreateWidget(UIConfig, false)
  if not IsValid(Widget) then
    DebugPrint("[NestBoss] 背包入口创建失败（资源加载不到）:", UIConfig)
    return false
  end
  self.BagEntranceWidget = Widget
  PosRight:AddChild(Widget)
  PosRight:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  DebugPrint("[NestBoss] 背包入口已挂到 Tab.Pos_Right（Mobile 端）:", UIConfig)
  return true
end

function M:InitTeamInfo()
  if IsValid(self.TeamHeadUI) then
    return
  end
  local AttachWidget = self:GetTeamHeadAttachWidget()
  if not IsValid(AttachWidget) then
    return
  end
  self.TeamHeadUI = TeamController:OpenHeadUI(AttachWidget)
  if not IsValid(self.TeamHeadUI) then
    return
  end
  
  function self.TeamHeadUI.OnTeamMainFocusChanged(bFocused)
    if IsValid(self) then
      self:SetKeyTipsVisibleByTeamFocus(bFocused)
    end
  end
end

function M:GetTeamHeadAttachWidget()
  local Tab = self.Tab
  if not IsValid(Tab) then
    return nil
  end
  local AttachWidget = self:IsMobilePlatform() and Tab.Panel_Team or Tab.Group_Team
  if not IsValid(AttachWidget) then
    return nil
  end
  AttachWidget:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  return AttachWidget
end

function M:ReleaseTeamInfo()
  local TeamHeadUI = self.TeamHeadUI
  self.TeamHeadUI = nil
  if not IsValid(TeamHeadUI) then
    return
  end
  local AttachWidget = self:GetTeamHeadAttachWidget()
  if IsValid(AttachWidget) and TeamController:GetHeadUI(AttachWidget) == TeamHeadUI then
    TeamHeadUI:Close()
    AttachWidget:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function M:SetKeyTipsVisibleByTeamFocus(bFocused)
  self.bTeamHeadFocused = true == bFocused
  local ShowBottomKey = not self.bTeamHeadFocused
  local ShowPageKey = ShowBottomKey and not self.IsInSelectState
  local PageVis = ShowPageKey and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed
  if self.Key_Rewards then
    self.Key_Rewards:SetVisibility(PageVis)
  end
  if self.Btn_Difficulty then
    self.Btn_Difficulty:SetGamePadKeyVisible(ShowPageKey)
  end
  self:SetEnterDungeonKeyVisible(ShowPageKey)
  local PanelKey = self.Tab and self.Tab.Com_KeyTips and self.Tab.Com_KeyTips.Panel_Key
  if IsValid(PanelKey) then
    PanelKey:SetVisibility(ShowBottomKey and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
end

function M:CollectAuxiliaryKeyTipWidgets()
  local Widgets = {}
  
  local function Add(Widget)
    if IsValid(Widget) then
      Widgets[#Widgets + 1] = Widget
    end
  end
  
  local TeamHeadUI = self.TeamHeadUI
  if IsValid(TeamHeadUI) then
    Add(TeamHeadUI.Key_GamePad)
  end
  local DefaultList = self.DefaultList
  if IsValid(DefaultList) then
    Add(DefaultList.Key_Default)
    local BtnBuild = DefaultList.Btn_Build
    if IsValid(BtnBuild) then
      Add(BtnBuild.Key_GamePad)
    end
    local Preview = DefaultList.Preview
    if IsValid(Preview) then
      Add(Preview.Key_Controller_Fold)
      Add(Preview.Key_Controller_Summon)
      Add(Preview.Key_Controller_Summon_Switch)
      local PanelController = Preview.Panel_Controller
      if IsValid(PanelController) then
        Add(PanelController.Key_Controller_Show)
      end
    end
  end
  return Widgets
end

function M:SetAuxiliaryKeyTipsVisible(bVisible)
  local Saved = self.SavedAuxiliaryKeyTips
  if not bVisible then
    if not Saved then
      Saved = {}
      for _, Widget in ipairs(self:CollectAuxiliaryKeyTipWidgets()) do
        Saved[#Saved + 1] = {
          Widget = Widget,
          Visibility = Widget:GetVisibility()
        }
      end
      self.SavedAuxiliaryKeyTips = Saved
    end
    for _, Item in ipairs(Saved) do
      if IsValid(Item.Widget) then
        Item.Widget:SetVisibility(UIConst.VisibilityOp.Collapsed)
      end
    end
    return
  end
  self.SavedAuxiliaryKeyTips = nil
  if not Saved then
    return
  end
  local bGamepad = UIUtils.IsGamepadInput()
  for _, Item in ipairs(Saved) do
    if IsValid(Item.Widget) then
      Item.Widget:SetVisibility(bGamepad and Item.Visibility or UIConst.VisibilityOp.Collapsed)
    end
  end
end

function M:InitSeasonDifficulty()
  self.CurTierId = DNASeasonUtils.GetCurrentTierId()
  if not self.Btn_Difficulty then
    return
  end
  self.Btn_Difficulty:Init({
    Owner = self,
    GamePadKey = UIConst.GamePadImgKey.SpecialLeft
  })
  self.Btn_Difficulty:SetTierId(self.CurTierId)
end

function M:OnSeasonTierChanged(NewTierId)
  NewTierId = NewTierId or DNASeasonUtils.GetCurrentTierId()
  if NewTierId == self.CurTierId then
    return
  end
  self.CurTierId = NewTierId
  if self.Btn_Difficulty then
    self.Btn_Difficulty:SetTierId(NewTierId)
  end
  if self.CurrentBossConfig then
    self:RefreshRewards(self.CurrentBossConfig)
    if self.IsInSelectState then
      self:SelectFirstRewardItem()
    end
  end
end

function M:RefreshCost(DungeonId)
  if not self.Cost then
    return
  end
  local KeyId = DNASeasonUtils.GetNestBossKeyId(DungeonId)
  if not KeyId then
    self.Cost:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  local OwnedNum = DNASeasonUtils.GetNestBossKeyNum(DungeonId)
  local CostNum = DNASeasonUtils.NestBossBoxKeyCost
  self.Cost:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.Cost:InitContent({
    ResourceId = KeyId,
    UIName = "NestBossPage",
    bShowDenominator = false,
    Numerator = CostNum,
    CostText = GText("UI_NestBoss_BoxCost"),
    IsGamePadIconVisible = false,
    Owner = self
  })
  self.Cost:SetIsEnough(OwnedNum >= CostNum)
  self:RefreshTopCurrency()
end

function M:OnPreEnterDungeonCheck(DungeonId, bIsSolo, continueCallback)
  if not bIsSolo then
    return true
  end
  if DNASeasonUtils.IsTempBackpackHasItem() then
    self:ShowSeasonEnterPopup(SEASON_POPUP_TEMP_BAG_FULL, function(bContinue)
      if not bContinue then
        continueCallback(false)
        return
      end
      if not self:CheckEnterDungeonKey(DungeonId, continueCallback) then
        continueCallback(true)
      end
    end)
    return false
  end
  return not self:CheckEnterDungeonKey(DungeonId, continueCallback)
end

function M:CheckEnterDungeonKey(DungeonId, Callback)
  if NestBossUtils.IsKeyEnough(DungeonId) then
    return false
  end
  if self:IsNoKeyPopupSkipToday() then
    return false
  end
  self:ShowSeasonEnterPopup(SEASON_POPUP_NO_KEY, function(bContinue, Data)
    self:SaveNoKeyPopupSkipToday(Data)
    Callback(bContinue)
  end)
  return true
end

function M:ShowSeasonEnterPopup(PopupId, Callback)
  self.EnterPopup = UIManager(self):ShowCommonPopupUI(PopupId, {
    RightCallbackObj = self,
    RightCallbackFunction = function(_, Data)
      self.EnterPopup = nil
      Callback(true, Data)
    end,
    LeftCallbackFunction = function(_, Data)
      self.EnterPopup = nil
      Callback(false, Data)
    end
  })
end

function M:IsEnterPopupShowing()
  local Popup = self.EnterPopup
  if not IsValid(Popup) then
    return false
  end
  return Popup:IsInViewport() and Popup:IsVisible()
end

function M:FocusEnterPopup()
  local Popup = self.EnterPopup
  if not IsValid(Popup) or not self:IsEnterPopupShowing() then
    return false
  end
  if type(Popup.RefreshOpInfoByInputDevice) == "function" then
    Popup:RefreshOpInfoByInputDevice()
  end
  if not Popup:HasFocusedDescendants() and "function" == type(Popup.SetFocus) then
    Popup:SetFocus()
  end
  return true
end

function M:IsNoKeyPopupSkipToday()
  return NestBossUtils.IsNoKeyPopupSkipToday()
end

function M:SaveNoKeyPopupSkipToday(Data)
  NestBossUtils.SaveNoKeyPopupSkipToday(Data)
end

function M:OnEnterDungeonSuccess(RetCode, ...)
  if GWorld and GWorld.GameInstance then
    GWorld.GameInstance:SetExitDungeonData({Type = "NestBoss"})
  end
end

function M:InitSquad(DungeonId)
  if not self.DefaultList then
    return
  end
  local DungeonData = DataMgr.Dungeon[DungeonId]
  if not DungeonData then
    return
  end
  if not DungeonData.Squad then
    self.SquadId = nil
    self.DefaultList:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  local Avatar = GWorld:GetAvatar()
  local SquadId = Avatar and Avatar.DungeonSquad and Avatar.DungeonSquad[DungeonData.DungeonType] or 0
  self.SquadId = SquadId
  self.DefaultList:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.DefaultList:Init(self, false, SquadId, DungeonId)
end

function M:OnCurrentSquadChange(SquadId)
  self.SquadId = SquadId
end

function M:InitBossList()
  self.SelectedIndex = nil
  self.CurrentBossConfig = nil
  self.BossConfigById = {}
  self.List_Boss:ClearListItems()
  local SortedList = {}
  for _, Config in pairs(DataMgr.NestBossInfo or {}) do
    table.insert(SortedList, Config)
  end
  table.sort(SortedList, function(A, B)
    return (A.Order or 0) < (B.Order or 0)
  end)
  local ContentClass = UE4.LoadClass(BOSS_ITEM_CONTENT_CLASS_PATH)
  if not ContentClass then
    return
  end
  local AddedCount = 0
  for _, Config in ipairs(SortedList) do
    local BossId = Config.DungeonId
    if BossId then
      AddedCount = AddedCount + 1
      local Content = NewObject(ContentClass)
      Content.Id = BossId
      Content.Index = AddedCount
      Content.Parent = self
      Content.Empty = false
      Content.IsSelect = false
      Content.BossConfig = self:BuildBossItemConfig(Config)
      self.BossConfigById[BossId] = Content.BossConfig
      self.List_Boss:AddItem(Content)
    end
  end
  self:FillBossListEmptyCells(AddedCount)
end

function M:BuildBossItemConfig(Config)
  return {
    DungeonId = Config.DungeonId,
    HardBossName = Config.HardBossName,
    HardBossDes = Config.HardBossDes,
    MonsterIcon = Config.TabIconPath,
    BossMainBgPath = Config.BossMainBgPath,
    TitleBp = Config.TitleBp
  }
end

function M:FillBossListEmptyCells(BossCount)
  self:RemoveTimer(FILL_BOSS_EMPTY_TIMER)
  if 0 == BossCount then
    self.List_Boss.ConsumeMouseWheel = EConsumeMouseWheel.Never
    return
  end
  self.FillEmptyTryTime = 0
  self:AddTimer(0.05, function()
    if not IsValid(self) then
      return
    end
    local FirstItem = self.List_Boss:GetItemAt(0)
    local Entry = FirstItem and FirstItem.Entry
    local ListSize = USlateBlueprintLibrary.GetLocalSize(self.List_Boss:GetCachedGeometry())
    local EntrySize = Entry and USlateBlueprintLibrary.GetLocalSize(Entry:GetCachedGeometry())
    if not EntrySize or 0 == ListSize.X or 0 == EntrySize.X then
      self.FillEmptyTryTime = self.FillEmptyTryTime + 1
      if self.FillEmptyTryTime >= FILL_BOSS_EMPTY_MAX_TRY then
        self:RemoveTimer(FILL_BOSS_EMPTY_TIMER)
      end
      return
    end
    local ColumnCount = math.max(1, math.floor(ListSize.X / EntrySize.X) + 1)
    local EmptyCount = (ColumnCount - BossCount % ColumnCount) % ColumnCount
    local ContentClass = UE4.LoadClass(BOSS_ITEM_CONTENT_CLASS_PATH)
    if not ContentClass then
      self:RemoveTimer(FILL_BOSS_EMPTY_TIMER)
      return
    end
    for _ = 1, EmptyCount do
      local EmptyContent = NewObject(ContentClass)
      EmptyContent.Parent = self
      EmptyContent.Empty = true
      self.List_Boss:AddItem(EmptyContent)
    end
    if EmptyCount > 0 then
      self.List_Boss.ConsumeMouseWheel = EConsumeMouseWheel.Never
      self.List_Boss:SetEmptyGridItemCount(EmptyCount)
    else
      self.List_Boss.ConsumeMouseWheel = EConsumeMouseWheel.WhenScrollingPossible
    end
    self:RemoveTimer(FILL_BOSS_EMPTY_TIMER)
  end, true, 0, FILL_BOSS_EMPTY_TIMER, true)
end

function M:TrySelectFirstTime(Entry)
  if self.SelectedIndex or not Entry then
    return
  end
  Entry:OnCellClickedWithoutSound(true, true)
  Entry:SetFocus()
  if Entry.Content then
    self.List_Boss:BP_NavigateToItem(Entry.Content)
  end
end

function M:OnBossItemSelectionChanged(SelectedItem)
  if not SelectedItem or not SelectedItem.Entry then
    return
  end
  if UIUtils.UtilsGetCurrentInputType() ~= ECommonInputType.Gamepad then
    return
  end
  SelectedItem.Entry:OnCellClicked()
end

function M:RefreshListBossInfo(Index, IsFirstTime)
  if self.SelectedIndex then
    local PrevContent = self.List_Boss:GetItemAt(math.max(self.SelectedIndex - 1, 0))
    if PrevContent then
      PrevContent.IsSelect = false
      local PrevEntry = PrevContent.Entry
      if PrevEntry then
        PrevEntry:StopAllAnimationsExceptIn()
        PrevEntry:PlayAnimation(PrevEntry.Normal)
      end
    end
  end
  self.SelectedIndex = Index
  local Content = self.List_Boss:GetItemAt(math.max(Index - 1, 0))
  if not Content then
    return
  end
  self.CurBossId = Content.Id
  self.CurrentBossConfig = self.BossConfigById[Content.Id]
  if not self.CurrentBossConfig then
    return
  end
  self.CurSelectedDungeonId = self.CurrentBossConfig.DungeonId
  self:RefreshBossTitle(self.CurrentBossConfig)
  self:RefreshBossBackground(self.CurrentBossConfig)
  if self.Text_BossDetail then
    self.Text_BossDetail:SetText(GText(self.CurrentBossConfig.HardBossDes))
  end
  self:RefreshRewards(self.CurrentBossConfig)
  self:InitSquad(self.CurSelectedDungeonId)
  self:RefreshCost(self.CurSelectedDungeonId)
  if IsFirstTime then
    if self.In then
      self:PlayAnimation(self.In)
    end
    return
  end
  AudioManager(self):PlayUISound(self, "event:/ui/common/normal_boss_select_in", nil, nil)
  if self.Change then
    self:PlayAnimation(self.Change)
  end
  self:PlayBossTitleIn()
end

function M:RefreshBossTitle(Config)
  if not self.Group_Title then
    return
  end
  local TitleWidget = self:GetBossTitleWidget(Config)
  if not IsValid(TitleWidget) then
    return
  end
  self.TitleWidget = TitleWidget
  self.Group_Title:ClearChildren()
  self.Group_Title:AddChild(TitleWidget)
  local OverlaySlot = UE4.UWidgetLayoutLibrary.SlotAsOverlaySlot(TitleWidget)
  if OverlaySlot then
    OverlaySlot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Left)
    OverlaySlot:SetVerticalAlignment(EVerticalAlignment.VAlign_Top)
  end
  if TitleWidget.SetInfo then
    TitleWidget:SetInfo(Config.HardBossName)
  end
end

function M:GetBossTitleWidget(Config)
  local TitleBp = Config.TitleBp
  if not TitleBp then
    return self.WBP_Play_HardBoss_Title_Xibi
  end
  self.TitleWidgetCache = self.TitleWidgetCache or {}
  local Cached = self.TitleWidgetCache[TitleBp]
  if IsValid(Cached) then
    return Cached
  end
  local TitleWidget = UIManager(self):CreateWidget(TitleBp, false)
  if not IsValid(TitleWidget) then
    DebugPrint("[NestBoss] 创建 BOSS 标题失败:", TitleBp)
    return nil
  end
  TitleWidget:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.TitleWidgetCache[TitleBp] = TitleWidget
  return TitleWidget
end

function M:PlayBossTitleIn()
  local TitleWidget = self.TitleWidget
  if IsValid(TitleWidget) and TitleWidget.In then
    TitleWidget:PlayAnimation(TitleWidget.In)
  end
end

function M:RefreshBossBackground(Config)
  if not self.Group_BossAnchor then
    return
  end
  self.Group_BossAnchor:ClearChildren()
  self.BossBackground = nil
  if not Config.BossMainBgPath then
    return
  end
  local Bg = UIManager(self):CreateWidget(Config.BossMainBgPath, false)
  if not Bg then
    return
  end
  self.BossBackground = Bg
  self.Group_BossAnchor:AddChild(Bg)
  local OverlaySlot = UE4.UWidgetLayoutLibrary.SlotAsOverlaySlot(Bg)
  if OverlaySlot then
    OverlaySlot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
    OverlaySlot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
  end
end

function M:RefreshRewards(Config)
  self.ListView_Rewards:ClearListItems()
  if self.ListView_Rewards.SetEmptyGridItemCount then
    self.ListView_Rewards:SetEmptyGridItemCount(0)
  end
  local Contents = self:BuildRewardContents(Config)
  local HasReward = #Contents > 0
  local Vis = HasReward and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed
  if self.HB_Rewards then
    self.HB_Rewards:SetVisibility(Vis)
  elseif self.Text_BossRewards then
    self.Text_BossRewards:SetVisibility(Vis)
  end
  self.ListView_Rewards:SetVisibility(Vis)
  for _, Content in ipairs(Contents) do
    Content.OnMenuOpenChangedEvents = {
      Obj = self,
      Callback = self.OnRewardTipsOpenChanged
    }
    self.ListView_Rewards:AddItem(Content)
  end
  self:FillListViewEmptyContent(self.ListView_Rewards, #Contents, function()
    return self:MakeRewardEmptyContent()
  end, FILL_REWARD_EMPTY_TIMER)
end

function M:OnRewardTipsOpenChanged(bIsOpen, Content)
  self.bRewardTipOpen = bIsOpen
  if bIsOpen or not self.IsInSelectState then
    return
  end
  self:FocusRewardContent(Content)
  self:InitSelectTab()
end

function M:FocusRewardContent(Content)
  if not self.ListView_Rewards then
    return
  end
  Content = Content or self.ListView_Rewards:GetItemAt(0)
  if not Content then
    return
  end
  self.ListView_Rewards:BP_NavigateToItem(Content)
  if Content.Entry then
    Content.Entry:SetFocus()
  end
end

function M:OnRewardItemSelectionChanged(SelectedItem)
  self.CurRewardContent = SelectedItem
end

function M:OnSystemUIUnLoad(UIName)
  if "ChatMain" == UIName then
    if self.IsInSelectState then
      self:RestoreRewardFocus()
    elseif UIUtils.UtilsGetCurrentInputType() ~= ECommonInputType.Gamepad then
      self:FocusSelfForKeyboard()
    end
    return
  end
  if "DNASeasonBag" == UIName then
    self:RefreshBagReddot()
  end
  if not self.IsInSelectState then
    return
  end
  self:RestoreRewardFocus()
end

function M:IsRewardsFocused()
  if not IsValid(self.ListView_Rewards) then
    return false
  end
  return self.ListView_Rewards:HasAnyUserFocus() or self.ListView_Rewards:HasFocusedDescendants()
end

function M:RestoreRewardFocus()
  self:RemoveTimer(RESTORE_REWARD_FOCUS_TIMER)
  
  local function TryRestore()
    if not IsValid(self) or not self.IsInSelectState then
      return
    end
    if self:IsRewardsFocused() then
      return
    end
    self:FocusRewardContent(self.CurRewardContent)
    self:InitSelectTab()
  end
  
  self:AddTimer(0.05, TryRestore, false, 0, RESTORE_REWARD_FOCUS_TIMER, true)
  self:AddTimer(0.35, TryRestore, false, 0, RESTORE_REWARD_FOCUS_TIMER .. "Retry", true)
end

function M:BuildRewardContents(Config)
  local Result = {}
  local RewardViewId = DNASeasonUtils.GetNestBossRewardViewId(Config.DungeonId, self.CurTierId)
  local RewardView = RewardViewId and DataMgr.RewardView[RewardViewId]
  if not RewardView then
    return Result
  end
  local ContentClass = UIUtils.GetCommonItemContentClass()
  if not ContentClass then
    return Result
  end
  local Ids = RewardView.Id or {}
  local Types = RewardView.Type or {}
  local Quantities = RewardView.Quantity or {}
  for Index, ItemId in ipairs(Ids) do
    local ItemType = Types[Index]
    local Content = NewObject(ContentClass)
    Content.UIName = "NestBossPage"
    Content.IsShowDetails = true
    Content.Id = ItemId
    Content.ItemType = ItemType
    Content.Icon = ItemUtils.GetItemIconPath(ItemId, ItemType)
    Content.Rarity = ItemUtils.GetItemRarity(ItemId, ItemType)
    local Quantity = Quantities[Index]
    if type(Quantity) == "table" then
      Content.Count = Quantity[1]
      Content.MaxCount = #Quantity > 1 and Quantity[2] or nil
    elseif Quantity then
      Content.Count = Quantity
    end
    table.insert(Result, Content)
  end
  table.sort(Result, function(A, B)
    if A.Rarity == B.Rarity then
      return A.Id > B.Id
    end
    return A.Rarity > B.Rarity
  end)
  return Result
end

local EMPTY_FILL_RETRY_TIMES = 15
local EMPTY_FILL_RETRY_INTERVAL = 0.02
local EMPTY_FILL_MAX_COUNT = 40
local SIZEBOX_LOOKUP_DEPTH = 5

function M:GetSizeBoxDesignSize(SizeBox, bHorizontal)
  local Ok, DesignSize = pcall(function()
    local FixSize, FixFlag, MaxSize, MaxFlag
    if bHorizontal then
      FixSize, FixFlag = SizeBox.WidthOverride, SizeBox.bOverride_WidthOverride
      MaxSize, MaxFlag = SizeBox.MaxDesiredWidth, SizeBox.bOverride_MaxDesiredWidth
    else
      FixSize, FixFlag = SizeBox.HeightOverride, SizeBox.bOverride_HeightOverride
      MaxSize, MaxFlag = SizeBox.MaxDesiredHeight, SizeBox.bOverride_MaxDesiredHeight
    end
    if FixFlag and FixSize and FixSize > 0 then
      return FixSize
    end
    if MaxFlag and MaxSize and MaxSize > 0 then
      return MaxSize
    end
    return nil
  end)
  if not Ok then
    return nil
  end
  return DesignSize
end

function M:IsListViewContentSized(ListView, AxisSize, EntrySize, Spacing)
  local Count = ListView.GetNumItems and ListView:GetNumItems() or 0
  if Count <= 0 or EntrySize <= 0 then
    return false
  end
  local ContentSize = Count * EntrySize - Spacing
  return math.abs(AxisSize - ContentSize) <= 2
end

function M:CalcListViewAxisBudget(ListView, bHorizontal, EntrySize, Spacing)
  local UIManagerObj = UIManager(self)
  local ListSize = UIManagerObj:GetWidgetRenderSize(ListView)
  local Budget = bHorizontal and ListSize.X or ListSize.Y
  local Parent = ListView:GetParent()
  if Parent and Parent:Cast(UScrollBox) then
    local ParentSize = UIManagerObj:GetWidgetRenderSize(Parent)
    Budget = bHorizontal and ParentSize.X or ParentSize.Y
  end
  if Budget <= 0 then
    return 0
  end
  local bFoundSizeBox = false
  local Widget = ListView
  for _ = 1, SIZEBOX_LOOKUP_DEPTH do
    local Walker = Widget:GetParent()
    if not IsValid(Walker) then
      break
    end
    if Walker:Cast(UE4.USizeBox) then
      bFoundSizeBox = true
      local DesignSize = self:GetSizeBoxDesignSize(Walker, bHorizontal)
      if DesignSize and Budget < DesignSize then
        Budget = DesignSize
      end
      break
    end
    Widget = Walker
  end
  if not bFoundSizeBox and EntrySize and Spacing and self:IsListViewContentSized(ListView, Budget, EntrySize, Spacing) then
    self.LoggedContentSizedList = self.LoggedContentSizedList or {}
    if not self.LoggedContentSizedList[ListView] then
      self.LoggedContentSizedList[ListView] = true
      DebugPrint("[NestBoss] 列表尺寸=内容尺寸且没有 SizeBox 设计宽度，算不出空位（需给它一个固定宽度容器）:", ListView:GetName(), Budget)
    end
  end
  return Budget
end

function M:CalcListViewVisibleCount(ListView)
  if not IsValid(ListView) or not ListView:IsVisible() then
    return 0
  end
  local ItemUIs = ListView:GetDisplayedEntryWidgets()
  if not ItemUIs or 0 == ItemUIs:Length() then
    return 0
  end
  local UIManagerObj = UIManager(self)
  local EntryWidget = ItemUIs:GetRef(1)
  local ItemSize = UIManagerObj:GetWidgetRenderSize(EntryWidget.WidgetTree.RootWidget)
  local Spacing = ListView.EntrySpacing or 0
  local bHorizontal = ListView.Orientation == EOrientation.Orient_Horizontal
  local EntrySize = (bHorizontal and ItemSize.X or ItemSize.Y) + Spacing
  local TotalSize = self:CalcListViewAxisBudget(ListView, bHorizontal, EntrySize, Spacing)
  if EntrySize <= 0 or TotalSize <= 0 then
    return 0
  end
  local RawCount = TotalSize / EntrySize - Spacing / EntrySize
  return math.max(0, math.ceil(RawCount - 0.05))
end

function M:FillListViewEmptyContent(ListView, RealCount, CreateEmptyContent, TimerKey, RetryTimes)
  if TimerKey then
    self:RemoveTimer(TimerKey)
  end
  if not IsValid(ListView) or not CreateEmptyContent then
    return
  end
  if not ListView:IsVisible() then
    return
  end
  if not RealCount or RealCount <= 0 then
    return
  end
  local MaxCount = self:CalcListViewVisibleCount(ListView)
  if MaxCount <= 0 then
    RetryTimes = RetryTimes or EMPTY_FILL_RETRY_TIMES
    if RetryTimes > 0 then
      self:AddTimer(EMPTY_FILL_RETRY_INTERVAL, function()
        if IsValid(self) then
          self:FillListViewEmptyContent(ListView, RealCount, CreateEmptyContent, TimerKey, RetryTimes - 1)
        end
      end, false, 0, TimerKey)
    end
    return
  end
  local EmptyCount = math.min(MaxCount - RealCount, EMPTY_FILL_MAX_COUNT)
  if EmptyCount <= 0 then
    if ListView.SetEmptyGridItemCount then
      ListView:SetEmptyGridItemCount(0)
    end
    return
  end
  for _ = 1, EmptyCount do
    local Content = CreateEmptyContent()
    if not Content then
      return
    end
    ListView:AddItem(Content)
  end
  if ListView.SetEmptyGridItemCount then
    ListView:SetEmptyGridItemCount(EmptyCount)
  end
  DebugPrint("[NestBoss] 列表空态填充：", TimerKey, "真实", RealCount, "补", EmptyCount, "合计", RealCount + EmptyCount, "预算", self:CalcListViewAxisBudget(ListView, ListView.Orientation == EOrientation.Orient_Horizontal))
end

function M:MakeRewardEmptyContent()
  local ContentClass = UIUtils.GetCommonItemContentClass()
  if not ContentClass then
    return nil
  end
  local Content = NewObject(ContentClass)
  Content.IsEmpty = true
  return Content
end

return M
