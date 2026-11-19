require("UnLua")
local UIUtils = require("Utils.UIUtils")
local RankingUtils = require("BluePrints.UI.WBP.Common.Ranking.SeasonAbyssRankingUtils")
local RIFT_TYPE = CommonConst.DNARiftFloorType
local TextKey = {
  TitleSuccess = "UI_HARDBOSS_COMPLETE",
  TitleFail = "Abyss_Battle_Fail",
  Floor = "Raid_Season_Floor_UI_Floor",
  Time = "UI_Wuyousheng_FinishTime",
  NewRecord = "UI_SettlementPage_NewRecord",
  Unlock = "Raid_Season_Floor_Unlock_Floor",
  AutoExit = "UI_Text_ExitTime",
  Again = "Abyss_Battle_Again",
  Go = "Raid_Season_Floor_Enter",
  QuickJump = "Raid_Season_Floor_Speed_Enter",
  Exit = "UI_CTL_Quit",
  Confirm = "UI_Tips_Ensure",
  Back = "UI_BACK"
}
local SettlementSoundKey = {
  Success = "event:/ui/activity/1_8_season_level_success",
  Fail = "event:/ui/activity/1_8_season_level_fail"
}
local FLOOR_SELECT_KEY = "Menu"
local TIMER_AUTO_EXIT = "SeasonAbyssSettlementAutoExit"
local GAMEPAD_ACCEPT = UIConst.GamePadKey.FaceButtonBottom
local STICK_LOG_THRESHOLD = 0.5
local DEBUG_LOG = false

local function CountOf(List)
  return type(List) == "table" and #List or 0
end

local function FloorLabel(FloorItem)
  return string.format(GText(TextKey.Floor), tonumber(FloorItem and FloorItem.Floor) or 0)
end

local function NormalizeData(Data)
  local D = type(Data) == "table" and Data or {}
  local QuickJump = "table" == type(D.QuickJump) and D.QuickJump or {}
  local Unlock = "table" == type(D.Unlock) and D.Unlock or {}
  return {
    ResultType = tonumber(D.ResultType) or RIFT_TYPE.Material,
    bSuccess = D.bSuccess ~= false,
    FloorId = tonumber(D.FloorId),
    Floor = tonumber(D.Floor) or 0,
    TimeMs = tonumber(D.TimeMs) or 0,
    bNewRecord = D.bNewRecord == true,
    UnlockCount = tonumber(Unlock.Count) or 0,
    Trials = D.Trials or {},
    Rewards = D.Rewards or {},
    TeamSize = tonumber(D.TeamSize) or 1,
    Stats = "table" == type(D.Stats) and D.Stats or {},
    QuickJump = {
      bChecked = false ~= QuickJump.bChecked,
      DefaultIndex = tonumber(QuickJump.DefaultIndex) or 1,
      Floors = QuickJump.Floors or {}
    },
    AutoExitSeconds = tonumber(D.AutoExitSeconds),
    FailTips = D.FailTips
  }
end

local M = Class("BluePrints.UI.BP_UIState_C")

function M:Log(Fmt, ...)
  if not DEBUG_LOG then
    return
  end
  local Tag = "[AbyssSettle][" .. tostring(self.WidgetName or self:GetUIConfigName()) .. "] "
  local Ok, Text = pcall(string.format, Fmt, ...)
  DebugPrint(Tag .. (Ok and Text or tostring(Fmt)))
end

local function LogNum(Source, Key)
  local Num = tonumber(Source and Source[Key])
  return Num and tostring(Num) or "-"
end

local function FormatRankLog(Rank)
  return string.format("总=%s 组=%s 二=%s 三=%s 四=%s", LogNum(Rank, "Total"), LogNum(Rank, "RoleGroup"), LogNum(Rank, "TeamTwo"), LogNum(Rank, "TeamThree"), LogNum(Rank, "TeamFour"))
end

local function FormatStatsLog(Stats)
  return string.format("死=%s 杀=%s 分=%s", LogNum(Stats, "Death"), LogNum(Stats, "Kill"), LogNum(Stats, "ScorePerSec"))
end

function M:Initialize(Initializer)
  self.SelectedFloorIndex = 1
  self.AutoExitRemain = 0
  self.bFocusRewardList = false
end

function M:Construct()
  M.Super.Construct(self)
  self.bIsFocusable = true
  self.Btn_Exit:BindEventOnClicked(self, self.OnClickExit)
  self.Btn_Continue:BindEventOnClicked(self, self.OnClickRetry)
  self.Btn_RetryFloor_S:BindEventOnClicked(self, self.OnClickRetry)
  self.Btn_GotoFloor:BindEventOnClicked(self, self.OnClickGotoFloor)
  self.Btn_QuickGo:BindEventOnClicked({
    Inst = self,
    Func = self.OnQuickJumpToggled
  })
  self.Btn_Continue:SetText(GText(TextKey.Again))
  self.Btn_GotoFloor:SetText(GText(TextKey.Go))
  self.Btn_Exit:SetText(GText(TextKey.Exit))
  self.Btn_QuickGo.Text_Button:SetText(GText(TextKey.QuickJump))
  self:BindToAnimationFinished(self.Out, {
    self,
    self.OnAnimationFinished
  })
  self:BindToAnimationFinished(self.Fail_Out, {
    self,
    self.OnAnimationFinished
  })
  self:SetupGamepadKeys()
  self:ListenInputMethodChanged()
end

function M:ListenInputMethodChanged()
  if self.bInputMethodListening then
    return
  end
  if not self.GameInputModeSubsystem then
    self.GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
  end
  if not IsValid(self.GameInputModeSubsystem) then
    return
  end
  self.GameInputModeSubsystem.OnInputMethodChanged:Add(self, self.RefreshOpInfoByInputDevice)
  self.bInputMethodListening = true
end

function M:AddInputMethodChangedListen()
  self:ListenInputMethodChanged()
end

function M:OnLoaded(Data)
  M.Super.OnLoaded(self, Data)
  AudioManager(self):PauseAllBGM()
  AudioManager(self):SetSoundPauseByBus(UE4.EPausedBus.SfxVoiceCine, true)
  self:SetData(Data)
end

function M:Close()
  if self.bClosed then
    return
  end
  self.bClosed = true
  self:StopAutoExit()
  self:Log("抛 Closed")
  if self.ClosedFunc then
    self.ClosedFunc(self.ClosedObj)
  end
  self:UnbindAllFromOutside()
  M.Super.Close(self)
end

function M:Destruct()
  AudioManager(self):ResumeAllBGM()
  AudioManager(self):SetSoundPauseByBus(UE4.EPausedBus.SfxVoiceCine, false)
  self:StopAutoExit()
  if self.bInputMethodListening and IsValid(self.GameInputModeSubsystem) then
    self.GameInputModeSubsystem.OnInputMethodChanged:Remove(self, self.RefreshOpInfoByInputDevice)
    self.bInputMethodListening = false
  end
  self.Btn_Exit:UnBindEventOnClickedByObj(self)
  self.Btn_Continue:UnBindEventOnClickedByObj(self)
  self.Btn_RetryFloor_S:UnBindEventOnClickedByObj(self)
  self.Btn_GotoFloor:UnBindEventOnClickedByObj(self)
  self.Btn_QuickGo:UnBindEventOnClickedByObj(self)
  self:UnbindAllFromAnimationFinished(self.Out)
  self:UnbindAllFromAnimationFinished(self.Fail_Out)
  self:UnbindAllFromOutside()
  self:SetNavigateHighlight(false)
  M.Super.Destruct(self)
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local KeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  local bGamepad = UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey)
  local bBack = "Escape" == KeyName or bGamepad and "Gamepad_FaceButton_Right" == KeyName
  if bGamepad and UIUtils.UtilsGetCurrentInputType() ~= ECommonInputType.Gamepad then
    self:Log("收到手柄键 %s，但输入类型仍是键鼠", KeyName)
  end
  if not self.bClosing then
    if bBack then
      if self.bFocusRewardList then
        self:ExitRewardFocus()
      elseif self:IsFloorSelectorOpened() then
        self.Btn_SelectFloor:Activate()
        self:SetNavigateHighlight(false)
      else
        self:OnClickExit()
      end
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
    if bGamepad and KeyName == GAMEPAD_ACCEPT and not self:IsSubFocus() then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
    if bGamepad and self:HandleGamepadAction(KeyName) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
  end
  return M.Super.OnKeyDown(self, MyGeometry, InKeyEvent)
end

function M:HandleGamepadAction(KeyName)
  if self:IsSubFocus() then
    return false
  end
  if KeyName == Const.GamepadLeftThumbstick then
    if not self:CanEnterRewardFocus() then
      return false
    end
    return self:EnterRewardFocus()
  end
  if KeyName == Const.GamepadFaceButtonUp then
    self:OnClickRetry()
    return true
  end
  if KeyName == Const.GamepadSpecialRight then
    if not self:IsQuickJumpVisible() then
      return false
    end
    local bHandled = self.Btn_SelectFloor:FocusToSelf() == true
    if bHandled then
      self:SetNavigateHighlight(true)
      self:RefreshGamepadKeyHints(UIUtils.UtilsGetCurrentInputType())
    end
    return bHandled
  end
  if KeyName == Const.GamepadRightThumbstick then
    if not self:IsQuickJumpVisible() then
      return false
    end
    self.Btn_QuickGo:SetIsChecked(not self.QuickJumpChecked, true)
    return true
  end
  if KeyName == Const.GamepadFaceButtonLeft then
    if not self.QuickJumpChecked then
      return false
    end
    self:OnClickGotoFloor()
    return true
  end
  return false
end

function M:OnAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  local Value = UE4.UKismetInputLibrary.GetAnalogValue(InAnalogInputEvent)
  if math.abs(Value) < STICK_LOG_THRESHOLD then
    self.bStickLogged = false
  elseif not self.bStickLogged then
    self.bStickLogged = true
    self:Log("摇杆推过阈值 %.2f：聚焦1/2=%s，%s", Value, tostring(self:IsSubFocus()), self:IsSubFocus() and "放行给列表" or "吞掉")
  end
  if self:IsSubFocus() then
    return UE4.UWidgetBlueprintLibrary.UnHandled()
  end
  return UE4.UWidgetBlueprintLibrary.Handled()
end

function M:BP_GetDesiredFocusTarget()
  return self
end

function M:ApplyBtnGamePad(Btn, Value, bSetupImg)
  if not IsValid(Btn) then
    return
  end
  if bSetupImg then
    if Btn.SetGamePadImg then
      Btn:SetGamePadImg(Value)
    end
  elseif Btn.SetGamePadVisibility then
    Btn:SetGamePadVisibility(Value)
  end
end

function M:SetupGamepadKeys()
  self.Controller_Retry:CreateCommonKey({
    KeyInfoList = {
      {Type = "Img", ImgShortPath = "Y"}
    }
  })
  self:ApplyBtnGamePad(self.Btn_Exit, "B", true)
  self:ApplyBtnGamePad(self.Btn_Continue, "Y", true)
  self:ApplyBtnGamePad(self.Btn_GotoFloor, "X", true)
  self.Btn_QuickGo:InitGamepadKey("RS")
  self:RefreshGamepadKeyHints(UIUtils.UtilsGetCurrentInputType())
end

function M:SetNavigateHighlight(bShow)
  self.bNavigateHighlight = bShow and true or false
  local Subsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
  if IsValid(Subsystem) then
    Subsystem:SetNavigateWidgetOpacity(bShow and 1 or 0)
  end
end

function M:RefreshGamepadKeyHints(CurInputType)
  local bGamepad = CurInputType == ECommonInputType.Gamepad
  local bFocused = self:IsSubFocus()
  local bAction = bGamepad and not bFocused
  local BaseOp = bGamepad and UE4.ESlateVisibility.Visible or UE4.ESlateVisibility.Collapsed
  self:ApplyBtnGamePad(self.Btn_Exit, BaseOp, false)
  self:ApplyBtnGamePad(self.Btn_GotoFloor, BaseOp, false)
  self:SetWidgetVisible(self.Panel_Controller_Retry, bAction)
  self:SetWidgetVisible(self.Controller_Retry, bAction)
  self:ApplyBtnGamePad(self.Btn_Continue, bAction and UE4.ESlateVisibility.Visible or UE4.ESlateVisibility.Collapsed, false)
  if self.Btn_SelectFloor.HideControllerTags then
    self.Btn_SelectFloor:HideGamePadIcon(not bAction, "SeasonAbyssFocus")
  end
  local KeyHolder = self.Btn_QuickGo.KeyHolder
  if KeyHolder then
    KeyHolder:SetVisibility(bAction and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
  self:RefreshBottomKeyTips(bGamepad and bFocused)
end

function M:RefreshBottomKeyTips(bShow)
  if not self.Key_GamePad then
    return
  end
  if not bShow then
    self.Key_GamePad:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  if not self.bBottomKeyTipsBuilt then
    self.bBottomKeyTipsBuilt = true
    self.Key_GamePad:UpdateKeyInfoNew({
      {
        KeyInfoList = {
          {Type = "Img", ImgShortPath = "A"}
        },
        Desc = GText(TextKey.Confirm)
      },
      {
        KeyInfoList = {
          {Type = "Img", ImgShortPath = "B"}
        },
        Desc = GText(TextKey.Back)
      }
    })
  end
  self.Key_GamePad:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
end

function M:RefreshOpInfoByInputDevice(CurInputType, CurGamepadName)
  self:Log("输入设备切换 → %s（%s）", CurInputType == ECommonInputType.Gamepad and "手柄" or "键鼠", tostring(CurGamepadName))
  M.Super.RefreshOpInfoByInputDevice(self, CurInputType, CurGamepadName)
  if CurInputType == ECommonInputType.Gamepad then
    self:EnterGamepadDefaultFocus()
  elseif CurInputType == ECommonInputType.MouseAndKeyboard then
    self:ClearGamepadFocus()
  end
  self:RefreshGamepadKeyHints(CurInputType)
end

function M:ClearGamepadFocus()
  local bWasGamepad = self:IsSubFocus() or self.bNavigateHighlight
  if self.bFocusRewardList then
    self:ExitRewardFocus()
  end
  if self:IsFloorSelectorOpened() then
    self.Btn_SelectFloor:OnListClosed()
  end
  self:SetNavigateHighlight(false)
  self.bStickLogged = false
  if bWasGamepad then
    self:Log("换回键鼠：清手柄聚焦态，回默认聚焦")
    local Target = self:BP_GetDesiredFocusTarget()
    if Target then
      Target:SetFocus()
    end
  end
  return bWasGamepad
end

function M:EnterGamepadDefaultFocus()
  if self:IsSubFocus() then
    return
  end
  local Target = self:BP_GetDesiredFocusTarget()
  if Target and not Target:HasAnyUserFocus() then
    Target:SetFocus()
    self:Log("换回手柄：焦点回界面根")
  end
end

function M:SetData(Data)
  self.Data = NormalizeData(Data)
  self.bClosing = false
  self.bClosed = false
  if self.bFocusRewardList then
    self:SetNavigateHighlight(false)
  end
  self.bFocusRewardList = false
  local D = self.Data
  self:Log("SetData 类型=%d 成功=%s 层=%d 用时=%dms 新纪录=%s", D.ResultType, tostring(D.bSuccess), D.Floor, D.TimeMs, tostring(D.bNewRecord))
  self:Log("数据 试炼=%d 奖励=%d 提示=%d 解锁=%d 候选层=%d 自动退出=%s", CountOf(D.Trials), CountOf(D.Rewards), CountOf(D.FailTips), D.UnlockCount, #D.QuickJump.Floors, D.AutoExitSeconds and tostring(D.AutoExitSeconds) or "无")
  self:Log("排行 人数=%d 数据 %s", D.TeamSize, FormatStatsLog(D.Stats))
  local Subsystem = self.GameInputModeSubsystem
  if IsValid(Subsystem) then
    self:Log("输入设备 当前=%s 注册手柄=%s", tostring(Subsystem:GetCurrentInputType()), tostring(Subsystem:GetRegisteredDeviceNameForGamepad()))
  end
  self:RefreshTitle()
  self:RefreshHeader()
  self:RefreshSubPage()
  self:RefreshFailTips()
  self:RefreshFooter()
  self:RefreshGamepadKeyHints(UIUtils.UtilsGetCurrentInputType())
  self:StartAutoExit()
  self:PlayIn()
end

function M:SetRankData(Rank)
  local D = self.Data
  if not (D and D.bSuccess) or D.ResultType ~= RIFT_TYPE.Ranking then
    return
  end
  self.Rank = type(Rank) == "table" and Rank or {}
  self:Log("名次数据 人数=%d 名次 %s", D.TeamSize, FormatRankLog(self.Rank))
  self.Ranking:SetRankData({
    TeamSize = D.TeamSize,
    Rank = self.Rank,
    Stats = D.Stats
  })
end

function M:BindEventOnExit(Obj, Func)
  self.ExitObj, self.ExitFunc = Obj, Func
end

function M:BindEventOnRetry(Obj, Func)
  self.RetryObj, self.RetryFunc = Obj, Func
end

function M:BindEventOnGotoFloor(Obj, Func)
  self.GotoObj, self.GotoFunc = Obj, Func
end

function M:BindEventOnQuickJumpChanged(Obj, Func)
  self.QuickJumpObj, self.QuickJumpFunc = Obj, Func
end

function M:BindEventOnFloorSelected(Obj, Func)
  self.FloorObj, self.FloorFunc = Obj, Func
end

function M:BindEventOnClosed(Obj, Func)
  self.ClosedObj, self.ClosedFunc = Obj, Func
end

function M:SetSelectedFloor(FloorId)
  for Index, FloorItem in ipairs(self.Data.QuickJump.Floors) do
    if FloorItem.FloorId == FloorId then
      self:SelectFloorAt(Index)
      return
    end
  end
end

function M:SetWidgetVisible(Widget, bVisible)
  local Op = bVisible and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed
  Widget:SetVisibility(Op)
end

function M:RefreshTitle()
  local Title = GText(self.Data.bSuccess and TextKey.TitleSuccess or TextKey.TitleFail)
  self.Text_Title:SetText(Title)
  self.Text_Title_1:SetText(Title)
end

function M:RefreshHeader()
  local D = self.Data
  local bSuccess = D.bSuccess
  self.WS_Icon:SetActiveWidgetIndex(bSuccess and 0 or 1)
  self:SetWidgetVisible(self.Panel_Content, bSuccess)
  self:Log("Header 内容区=%s 图标=%s", bSuccess and "显示" or "折叠", bSuccess and "成功" or "失败")
  if not bSuccess then
    return
  end
  self.Text_Floor:SetText(FloorLabel(D))
  local TimeText = RankingUtils.FormatRankTime(D.TimeMs / 1000)
  self.Text_Time:SetText(string.format("%s %s", GText(TextKey.Time), TimeText))
  local bShowNewRecord = D.bNewRecord
  self:SetWidgetVisible(self.Text_NewRecord, bShowNewRecord)
  if bShowNewRecord then
    self.Text_NewRecord:SetText(GText(TextKey.NewRecord))
  end
  local bShowUnlock = D.ResultType == RIFT_TYPE.Material and D.UnlockCount > 0
  self:SetWidgetVisible(self.Text_UnLock, bShowUnlock)
  if bShowUnlock then
    self.Text_UnLock:SetText(string.format(GText(TextKey.Unlock), D.UnlockCount))
  end
  self:Log("Header 新纪录=%s 解锁=%s", bShowNewRecord and "显示" or "隐藏", bShowUnlock and string.format("显示(%d)", D.UnlockCount) or "隐藏")
end

function M:RefreshSubPage()
  local ResultType = self.Data.ResultType
  local Page = self:GetSubPage(ResultType)
  self.WS_Show:SetActiveWidget(Page)
  if not self.Data.bSuccess then
    self:Log("子页=跳过（失败态）")
    return
  end
  if ResultType == RIFT_TYPE.Ranking then
    Page:ShowLoading()
    self:Log("子页=排行（加载态）")
    return
  end
  self:Log("子页=材料")
  Page:SetData({
    Trials = self.Data.Trials,
    Rewards = self.Data.Rewards
  })
end

function M:RefreshFailTips()
  local bShow = not self.Data.bSuccess
  local Tips = bShow and self.Data.FailTips or nil
  local List = self.List_FailTips
  self:SetWidgetVisible(self.Panel_FailTip, bShow)
  List:ClearListItems()
  if not Tips then
    self:Log("失败提示=隐藏")
    return
  end
  for _, Tip in ipairs(Tips) do
    local Content = NewObject(UIUtils.GetCommonItemContentClass())
    Content.Tip = Tip
    List:AddItem(Content)
  end
  List:RequestRefresh()
  self:Log("失败提示=%d条", #Tips)
end

function M:RefreshFooter()
  local bQuickJump = self:RefreshQuickJump()
  if self.Panel_Cost then
    self:SetWidgetVisible(self.Panel_Cost, false)
  end
  self:RefreshFooterButtons()
  self:Log("Footer 快速前往=%s 候选层=%d 选中=%d 按钮=%s", bQuickJump and "显示" or "折叠", #self.Data.QuickJump.Floors, self.SelectedFloorIndex, self.QuickJumpChecked and "前往+图标再次挑战" or "退出+再次挑战")
end

function M:IsQuickJumpVisible()
  return self.Panel_JumpFloor:IsVisible()
end

function M:IsFloorSelectorOpened()
  return self.Btn_SelectFloor.IsListViewOpened == true
end

function M:IsSubFocus()
  return self.bFocusRewardList or self:IsFloorSelectorOpened()
end

function M:CanEnterRewardFocus()
  if self.Data.ResultType ~= RIFT_TYPE.Material then
    return false
  end
  return CountOf(self.Data.Rewards) > 0
end

function M:EnterRewardFocus()
  if not self.Material:FocusRewardList() then
    return false
  end
  self.bFocusRewardList = true
  self:SetNavigateHighlight(true)
  self:RefreshGamepadKeyHints(UIUtils.UtilsGetCurrentInputType())
  return true
end

function M:ExitRewardFocus()
  self.bFocusRewardList = false
  self:SetNavigateHighlight(false)
  self:RefreshGamepadKeyHints(UIUtils.UtilsGetCurrentInputType())
  local Target = self:BP_GetDesiredFocusTarget()
  if Target then
    Target:SetFocus()
  end
end

function M:RefreshQuickJump()
  local QuickJump = self.Data.QuickJump
  local bShow = self.Data.bSuccess and #QuickJump.Floors > 0
  self:SetWidgetVisible(self.Panel_JumpFloor, bShow)
  self.QuickJumpChecked = bShow and QuickJump.bChecked
  if not bShow then
    return false
  end
  self.Btn_QuickGo:SetIsCheckedWithoutCallback(self.QuickJumpChecked)
  self:RefreshFloorSelector(QuickJump.DefaultIndex)
  return true
end

function M:RefreshFooterButtons()
  local bQuickJump = self.QuickJumpChecked
  self:SetWidgetVisible(self.Panel_Again, not bQuickJump)
  self:SetWidgetVisible(self.Panel_Retry, bQuickJump)
  self:SetWidgetVisible(self.Panel_Goto, bQuickJump)
  self:SetWidgetVisible(self.Panel_Exit, true)
  if self:IsQuickJumpVisible() then
    self:SetFloorSelectorEnabled(bQuickJump)
  end
end

function M:SetFloorSelectorEnabled(bEnable)
  self.Btn_SelectFloor:SetListForbidden(not bEnable)
  self.Btn_SelectFloor:HideGamePadIcon(not bEnable, "SeasonAbyssFloor")
  self:PlayGrayStateAnim(self.Btn_SelectFloor, bEnable)
end

function M:PlayGrayStateAnim(Widget, bEnabled)
  if not IsValid(Widget) then
    return
  end
  local Anim = bEnabled and Widget.Select or Widget.UnSelect
  if Anim then
    EMUIAnimationSubsystem:EMPlayAnimation(Widget, Anim)
  end
end

function M:RefreshFloorSelector(DefaultIndex)
  local Floors = self.Data.QuickJump.Floors
  if 0 == #Floors then
    return
  end
  local Labels = {}
  for Index, FloorItem in ipairs(Floors) do
    Labels[Index] = FloorLabel(FloorItem)
  end
  local Key = table.concat(Labels, "|")
  if self.FloorLabelsKey ~= Key then
    self.FloorLabelsKey = Key
    self.Btn_SelectFloor:Init(Labels, FLOOR_SELECT_KEY, self)
    self.Btn_SelectFloor:BindEventOnSelectionsChanged(self, self.OnFloorSelected)
    self.Btn_SelectFloor:BindOnRemovedFromFocusPathEvent(self, self.OnFloorSelectorFocusLost)
    self.SelectedFloorIndex = 1
  end
  self:SelectFloorAt(math.max(1, math.min(#Floors, DefaultIndex)))
end

function M:SelectFloorAt(Index)
  if Index == self.SelectedFloorIndex then
    return
  end
  self.SelectedFloorIndex = Index
  self.bSyncFloorSelect = true
  self.Btn_SelectFloor:SelectItem(Index)
  self.bSyncFloorSelect = false
end

function M:RefreshAutoExitText()
  self.Text_ExitTime:SetText(string.format(GText(TextKey.AutoExit), self.AutoExitRemain))
end

function M:GetSubPage(ResultType)
  if ResultType == RIFT_TYPE.Ranking then
    return self.Ranking
  end
  return self.Material
end

function M:OnClickExit()
  if self.bClosing then
    return
  end
  self:Log("抛 Exit")
  if self.ExitFunc then
    self.ExitFunc(self.ExitObj)
  end
  self:PlayOut()
end

function M:OnClickRetry()
  if self.bClosing then
    return
  end
  self:Log("抛 Retry FloorId=%s Floor=%s", tostring(self.Data.FloorId), tostring(self.Data.Floor))
  if self.RetryFunc then
    self.RetryFunc(self.RetryObj, {
      bQuickJump = false,
      FloorId = self.Data.FloorId,
      Floor = self.Data.Floor
    })
  end
end

function M:OnClickGotoFloor()
  if self.bClosing then
    return
  end
  local Floors = self.Data.QuickJump.Floors
  local Index = math.max(1, math.min(#Floors, self.SelectedFloorIndex))
  local FloorItem = Floors[Index]
  if not FloorItem then
    return
  end
  self:Log("抛 GotoFloor FloorId=%s Floor=%s Index=%d", tostring(FloorItem.FloorId), tostring(FloorItem.Floor), Index)
  if self.GotoFunc then
    self.GotoFunc(self.GotoObj, {
      bQuickJump = true,
      FloorId = FloorItem.FloorId,
      Floor = FloorItem.Floor,
      Index = Index
    })
  end
end

function M:OnFloorSelectorFocusLost()
  self:AddDelayFrameFunc(function()
    if self.bClosed then
      return
    end
    self:SetNavigateHighlight(false)
    self:RefreshGamepadKeyHints(UIUtils.UtilsGetCurrentInputType())
  end, 1)
end

function M:OnQuickJumpToggled(bChecked)
  if self.QuickJumpChecked == bChecked then
    return
  end
  self.QuickJumpChecked = true == bChecked
  self:RefreshFooterButtons()
  self:Log("抛 QuickJumpChanged %s", tostring(self.QuickJumpChecked))
  if self.QuickJumpFunc then
    self.QuickJumpFunc(self.QuickJumpObj, self.QuickJumpChecked)
  end
end

function M:OnFloorSelected(Index)
  if self.bSyncFloorSelect then
    return
  end
  local FloorItem = self.Data.QuickJump.Floors[Index]
  if not FloorItem then
    return
  end
  self.SelectedFloorIndex = Index
  self:Log("抛 FloorSelected Floor=%s Index=%d", tostring(FloorItem.Floor), Index)
  if self.FloorFunc then
    self.FloorFunc(self.FloorObj, FloorItem, Index)
  end
end

function M:GetInAnim()
  return self.Data.bSuccess and self.In or self.Fail_In
end

function M:GetOutAnim()
  return self.Data.bSuccess and self.Out or self.Fail_Out
end

function M:StopOutAnims()
  for _, Anim in ipairs({
    self.Out,
    self.Fail_Out
  }) do
    if self:IsAnimationPlaying(Anim) then
      self:StopAnimation(Anim)
    end
  end
end

function M:PlayIn()
  self:StopOutAnims()
  self:Log("播放入场 %s", self.Data.bSuccess and "In" or "Fail_In")
  self:PlayAnimation(self:GetInAnim())
  AudioManager(self):PlayUISound(self, self.Data.bSuccess and SettlementSoundKey.Success or SettlementSoundKey.Fail, nil, nil)
end

function M:PlayOut()
  if self.bClosing then
    return
  end
  self.bClosing = true
  self:StopAutoExit()
  self:Log("播放退场 %s", self.Data.bSuccess and "Out" or "Fail_Out")
  self:PlayAnimation(self:GetOutAnim())
end

function M:OnAnimationFinished(FinishedAnim)
  if not self.bClosing then
    return
  end
  if FinishedAnim ~= self.Out and FinishedAnim ~= self.Fail_Out then
    return
  end
  self:Close()
end

function M:StartAutoExit()
  self:StopAutoExit()
  local Seconds = self.Data.AutoExitSeconds
  local bEnable = nil ~= Seconds and Seconds > 0
  self:SetWidgetVisible(self.Text_ExitTime, bEnable)
  if not bEnable then
    return
  end
  self.AutoExitRemain = math.floor(Seconds)
  self:Log("自动退出 %ds 开始", self.AutoExitRemain)
  self:RefreshAutoExitText()
  self:AddTimer(1, self.OnAutoExitTick, true, 0, TIMER_AUTO_EXIT)
end

function M:StopAutoExit()
  self:RemoveTimer(TIMER_AUTO_EXIT)
end

function M:OnAutoExitTick()
  if self.bClosing then
    self:StopAutoExit()
    return
  end
  self.AutoExitRemain = self.AutoExitRemain - 1
  self:RefreshAutoExitText()
  if self.AutoExitRemain > 0 then
    return
  end
  self:Log("自动退出 到点")
  self:StopAutoExit()
  self:OnClickExit()
end

function M:UnbindAllFromOutside()
  self.ExitObj, self.ExitFunc = nil, nil
  self.RetryObj, self.RetryFunc = nil, nil
  self.GotoObj, self.GotoFunc = nil, nil
  self.QuickJumpObj, self.QuickJumpFunc = nil, nil
  self.FloorObj, self.FloorFunc = nil, nil
  self.ClosedObj, self.ClosedFunc = nil, nil
end

return M
