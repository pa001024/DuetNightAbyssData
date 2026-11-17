require("UnLua")
local DNASeasonDeputeCommon = require("BluePrints.UI.WBP.DNASeasonDepute.Common.DNASeasonDeputeCommon")
local DNASeasonUtils = require("Utils.DNASeasonUtils")
local DNASeasonActivityBackdrop = require("BluePrints.UI.WBP.Season.Common.DNASeasonActivityBackdrop")
local ItemUtils = require("Utils.ItemUtils")
local RewardUtils = require("Utils.RewardUtils")
local OpenSoundKey = "SeasonDeputeOpen"
local BagClickSound = "event:/ui/common/click_mid"
local TeamEnterDungeon = require("BluePrints.UI.WBP.Play.Widget.Common.TeamEnterDungeonComponent")
local DEPUTE_ITEM_CONTENT_CLASS_PATH = "/Game/UI/UI_PC/Common/Common_Item_subsize_PC_Content.Common_Item_subsize_PC_Content_C"
local SEASON_BAG_ENTRANCE_PATH_P = "WidgetBlueprint'/Game/UI/WBP/Season/PC/WBP_Season_EntranceBag_P.WBP_Season_EntranceBag_P'"
local SEASON_BAG_ENTRANCE_PATH_M = "WidgetBlueprint'/Game/UI/WBP/Season/Mobile/WBP_Season_EntranceBag_M.WBP_Season_EntranceBag_M'"
local SEASON_POPUP_TEMP_BAG_FULL = DNASeasonUtils.PopupTempBagFullId
local SEASON_POPUP_REWARD_DETAIL = 100156
local BAG_LONG_PRESS_INTERVAL = 0.8
local BAG_LONG_PRESS_TIMER_KEY = "SeasonDeputeBagLongPress"
local VIEW_LONG_PRESS_INTERVAL = 0.5
local VIEW_LONG_PRESS_TIMER_KEY = "SeasonDeputeViewLongPress"
local M = Class({
  "BluePrints.UI.BP_UIState_C",
  "BluePrints.UI.WBP.Play.Widget.Common.TeamEnterDungeonComponent"
})
M.BagEntranceWidgetNames = {
  "EntranceBag",
  "WBP_Season_EntranceBag",
  "BagEntrance",
  "Btn_Bag",
  "Btn_SeasonBag"
}
M.TextConfig = {
  Title = "UI_Season_Depute_Title",
  RewardPreview = "UI_NestBoss_RewardPreview",
  DeputeDesc = "UI_CTL_DeputeInfo",
  StartSolo = "UI_HardBoss_Start",
  StartMulti = "DUNGEONMATCH",
  TempBagFull = "UI_PopUp_TempBag_Full",
  Back = "UI_BACK",
  SeasonBag = "UI_Season_Bag_Title"
}

function M:Initialize(Initializer)
  M.Super.Initialize(self, Initializer)
  self.CommissionList = {}
  self.SelectedIndex = nil
  self.CurSelectedDungeonId = nil
  self.CurCommission = nil
  self.SquadId = nil
  self.CurTierId = nil
  self.bBagLongPressFired = false
  self.bBagLongPressActive = false
  self.bViewLongPressFired = false
  self.bViewLongPressActive = false
  self.bRewardPopupWaitingFocus = false
  self.bRewardPopupFromList = false
  self.PressedKeys = {}
  self.FocusTypeName = "SelfWidget"
  self.bAutoNextRoundFocused = false
  self.bBagEntranceMounted = false
  self.bDetailButtonBound = false
  self.BagEntranceWidget = nil
  self.TeamHeadUI = nil
  self.bStaticTextReady = false
  self.bBottomKeysBuilt = false
  self.CurBgPath = nil
  self.bSquadPresetInited = false
end

function M:OnLoaded(Params)
  M.Super.OnLoaded(self, Params)
  AudioManager(self):PlayUISound(self, "event:/ui/armory/open", OpenSoundKey, nil)
  self.Params = self:NormalizeOpenParams(Params)
  self.TargetHardBossId = self.Params.DungeonId
  self.bBagEntranceMounted = false
  self.CurBgPath = nil
  self.bSquadPresetInited = false
  self.bAutoNextRoundFocused = false
  self.RewardTipContent = nil
  self.bRewardTipOpen = false
  self.bBagLongPressActive = false
  self.bBagLongPressFired = false
  self.bViewLongPressActive = false
  self.bViewLongPressFired = false
  self.bRewardPopupWaitingFocus = false
  self.bRewardPopupFromList = false
  self.FocusTypeName = "SelfWidget"
  self.PressedKeys = {}
  self:AddDispatcher(EventID.UnLoadUI, self, self.OnSystemUIUnLoad)
  self:AddDispatcher(EventID.CurrentSquadChange, self, self.OnCurrentSquadChange)
  self:AddDispatcher(EventID.DNASeasonTierChanged, self, self.OnSeasonTierChanged)
  self:InitStaticText()
  self:InitGamepadKeyWidgets()
  self:InitTab()
  local SysCfgForChat = DataMgr.SystemUI[self:GetUIConfigName()] or {}
  DebugPrint("[SeasonDeputeView] ConfigName=", self:GetUIConfigName(), "IsChat=", SysCfgForChat.IsChat, "TabIsChat=", IsValid(self.Tab) and self.Tab.IsChat or "noTab")
  self:InitDifficulty()
  self:InitEnterButtons()
  self:InitDetailButton()
  self:InitDeputeList()
  self:SelectDefaultCommission()
  self:PlayOpenAnimation()
  self.bIsFocusable = true
  self:FocusSelfForKeyboard()
end

function M:NormalizeOpenParams(Params)
  if type(Params) == "number" then
    return {DungeonId = Params}
  end
  if type(Params) ~= "table" then
    return {}
  end
  return Params
end

function M:Destruct()
  self:ReleaseTeamMenuKey()
  self.TeamHeadUI = nil
  self:LeaveRewardFocus(false)
  self:UnbindDetailButton()
  if self.bListSelectionBound and IsValid(self.List_Depute) and self.List_Depute.BP_OnItemSelectionChanged then
    self.List_Depute.BP_OnItemSelectionChanged:Remove(self, self.OnDeputeItemSelectionChanged)
  end
  self.bListSelectionBound = false
  self:RemoveTimer(BAG_LONG_PRESS_TIMER_KEY)
  self:RemoveTimer(VIEW_LONG_PRESS_TIMER_KEY)
  self:RemoveTimer("SeasonDeputeFocusSelf")
  self:RemoveTimer("SeasonDeputeBagEntranceCheck")
  self:RemoveTimer("SeasonDeputeRestoreFocus")
  self:RemoveTimer("SeasonDeputeRestoreFocusRetry")
  self:RemoveTimer("SeasonDeputeMoveSel")
  self:RemoveTimer("SeasonDeputeFillDeputeEmpty")
  self:RemoveTimer("SeasonDeputeFillRewardEmpty")
  self:RemoveDispatcher(EventID.UnLoadUI)
  self:RemoveDispatcher(EventID.CurrentSquadChange)
  self:RemoveDispatcher(EventID.DNASeasonTierChanged)
  self:DeinitEnterDungeon()
  self.CommissionList = nil
  self.CurCommission = nil
  self.BagEntranceWidget = nil
  if M.Super and M.Super.Destruct then
    M.Super.Destruct(self)
  end
end

function M:SelectDefaultCommission()
  local TargetId = self.TargetHardBossId
  if not TargetId then
    return
  end
  for Index, Commission in ipairs(self.CommissionList or {}) do
    if Commission.DungeonId == TargetId then
      local Content = IsValid(self.List_Depute) and self.List_Depute:GetItemAt(Index - 1) or nil
      if Content and Content.Entry then
        self:TrySelectTargetHardBossId(Content.Entry)
      end
      return
    end
  end
  DebugPrint("[SeasonDepute] 打开参数 DungeonId 不在 DNASeasonCommissions 里，回落选中第一项:", TargetId)
  self.TargetHardBossId = nil
  self:SelectFirstCommission()
end

function M:SelectFirstCommission()
  if self.SelectedIndex or not IsValid(self.List_Depute) then
    return
  end
  local Content = self.List_Depute:GetItemAt(0)
  if Content and Content.Entry then
    self:TrySelectFirstTime(Content.Entry)
  end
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
  if IsValid(self.In) and self.Auto_In == nil then
    self:PlayAnimationForward(self.In)
  end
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
  AudioManager(self):SetEventSoundParam(self, OpenSoundKey, {ToEnd = 1})
  self:ReleaseTeamMenuKey()
  if IsValid(self.In) and self:IsAnimationPlaying(self.In) then
    self:StopAnimation(self.In)
  end
  if IsValid(self.Out) then
    self.Auto_Out = self.Out
  end
  DNASeasonActivityBackdrop.PrepareForReturnToActivity(self)
  M.Super.Close(self)
end

function M:GetText(Key)
  return DNASeasonDeputeCommon.GetText(Key)
end

function M:InitStaticText()
  if self.Text_Rewards then
    self.Text_Rewards:SetText(self:GetText(M.TextConfig.RewardPreview))
  end
  if self.Button_Solo and self.Button_Solo.SetText then
    self.Button_Solo:SetText(self:GetText(M.TextConfig.StartSolo))
  end
  if self.Button_Multi and self.Button_Multi.SetText then
    self.Button_Multi:SetText(self:GetText(M.TextConfig.StartMulti))
  end
  if self.Text_Warning then
    self.Text_Warning:SetText(self:GetText(M.TextConfig.TempBagFull))
  end
  self.bStaticTextReady = true
end

function M:InitGamepadKeyWidgets()
  if IsValid(self.Key_Check_GamePad) and self.Key_Check_GamePad.CreateSubKeyDesc and IsValid(self.Key_Check_GamePad.Key) then
    self.Key_Check_GamePad:CreateSubKeyDesc({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.DPadUp
        },
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonTop
        }
      },
      Type = "Add"
    })
  end
  if IsValid(self.Key_Rewards) and self.Key_Rewards.CreateCommonKey then
    self.Key_Rewards:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.LeftThumbNormal
        }
      }
    })
  end
end

function M:InitTab()
  if not IsValid(self.Tab) or not self.Tab.Init then
    return
  end
  self.Tab:Init({
    DynamicNode = {"Back", "BottomKey"},
    ForceHideTabs = true,
    LeftKey = "NotShow",
    RightKey = "NotShow",
    GamePadLeftKey = "NotShow",
    GamePadRightKey = "NotShow",
    TitleName = self:GetText(M.TextConfig.Title),
    BottomKeyInfo = self:BuildBottomKeyInfo(),
    BackCallback = self.OnReturnKeyDown,
    OwnerPanel = self
  })
  if self.bBottomKeysBuilt then
    self:RefreshBottomKeys(nil, false)
  else
    self.bBottomKeysBuilt = true
    self:RefreshBottomKeys()
  end
  self:MountBagEntrance()
  self:InitTeamHead()
end

function M:InitTeamHead()
  local Tab = self.Tab
  if not IsValid(Tab) then
    return
  end
  local IsPc = CommonUtils.GetDeviceTypeByPlatformName(self) == "PC"
  local AttachWidget = IsPc and Tab.Group_Team or Tab.Panel_Team
  if not IsValid(AttachWidget) then
    return
  end
  AttachWidget:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  if not IsValid(self.TeamHeadUI) then
    if IsPc then
      self.TeamHeadUI = TeamController:OpenHeadUI2(AttachWidget)
    else
      self.TeamHeadUI = TeamController:OpenHeadUI(AttachWidget)
    end
  end
end

function M:ReleaseTeamMenuKey()
  if self.PressedKeys and self.PressedKeys[UIConst.GamePadKey.SpecialRight] then
    self.PressedKeys[UIConst.GamePadKey.SpecialRight] = false
    if IsValid(self.TeamHeadUI) and self.TeamHeadUI.DoGamepadBtnRelease then
      self.TeamHeadUI:DoGamepadBtnRelease()
    end
  end
end

function M:BuildBottomKeyInfo()
  if self.bAutoNextRoundFocused then
    return self:BuildFocusedBottomKeyInfo("UI_SQUAD_SELECT_CONFIRM")
  end
  if self.FocusTypeName == "RewardWidget" then
    return self:BuildFocusedBottomKeyInfo("UI_Controller_CheckDetails")
  end
  if self:IsSquadSummonTipsOpen() then
    return {
      {
        KeyInfoList = {
          {
            Type = "Text",
            Text = "Esc",
            ClickCallback = self.CloseSquadSummonTips,
            Owner = self
          }
        },
        GamePadInfoList = {
          {
            Type = "Img",
            ImgShortPath = UIConst.GamePadImgKey.FaceButtonRight,
            ClickCallback = self.CloseSquadSummonTips,
            Owner = self
          }
        },
        Desc = self:GetText(M.TextConfig.Back)
      }
    }
  end
  local BagKeyDesc = self:GetText(M.TextConfig.SeasonBag)
  return {
    {
      GamePadInfoList = not self:IsSquadGamepadOpen() and {
        {Type = "Add"},
        GamePadSubKeyInfoList = {
          {
            Type = "Img",
            ImgShortPath = UIConst.GamePadImgKey.DPadUp
          },
          {
            Type = "Img",
            ImgShortPath = UIConst.GamePadImgKey.FaceButtonTop
          }
        }
      } or nil,
      Desc = self:GetText(M.TextConfig.DeputeDesc)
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
      Desc = BagKeyDesc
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
      Desc = self:GetText(M.TextConfig.Back)
    }
  }
end

function M:RefreshBottomKeys(BottomKeyInfo, bRebuild)
  if CommonUtils.GetDeviceTypeByPlatformName(self) ~= "PC" then
    return
  end
  if not IsValid(self.Tab) then
    return
  end
  BottomKeyInfo = BottomKeyInfo or self:BuildBottomKeyInfo()
  self:SyncTabInputDevice()
  if false ~= bRebuild and self.Tab.UpdateBottomKeyInfo then
    self.Tab:UpdateBottomKeyInfo(BottomKeyInfo)
  end
end

function M:SyncTabInputDevice()
  local Tab = self.Tab
  if not IsValid(Tab) or not Tab.RefreshOpInfoByInputDevice then
    return
  end
  local InputType = UIUtils.UtilsGetCurrentInputType()
  if InputType ~= ECommonInputType.MouseAndKeyboard and InputType ~= ECommonInputType.Gamepad then
    return
  end
  if Tab.CurInputDeviceType ~= InputType then
    Tab:RefreshOpInfoByInputDevice(InputType)
  end
end

function M:MountBagEntrance()
  if not IsValid(self.Tab) then
    DebugPrint("[SeasonDepute] MountBagEntrance：Tab 无效，背包入口无法挂载")
    return
  end
  if self.bBagEntranceMounted then
    return
  end
  self.bBagEntranceMounted = true
  local IsPc = CommonUtils.GetDeviceTypeByPlatformName(self) == "PC"
  local UIConfig = IsPc and SEASON_BAG_ENTRANCE_PATH_P or SEASON_BAG_ENTRANCE_PATH_M
  local PlatformTag = IsPc and "PC" or "Mobile"
  local BuiltinEntrance = self:FindBuiltinBagEntrance()
  if IsValid(BuiltinEntrance) then
    BuiltinEntrance.ClickSoundPath = BagClickSound
    BuiltinEntrance:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    self.BagEntranceWidget = BuiltinEntrance
    self:RefreshBagEntranceGamepadKey()
    DebugPrint(string.format("[SeasonDepute] 使用蓝图内的背包入口控件（%s 端），跳过 Tab 挂载", PlatformTag))
    return
  end
  if self:MountBagEntranceToPosRight(UIConfig, PlatformTag) then
    return
  end
  local EntranceNode = self.Tab.WBP_Com_Tab_Node_Entrance
  if IsValid(EntranceNode) and EntranceNode.AddEntranceWidget then
    EntranceNode:AddEntranceWidget({
      UIConfig = UIConfig,
      NameTag = "SeasonBag",
      Index = 1,
      InitCallback = function(_, Widget)
        Widget.ClickSoundPath = BagClickSound
      end,
      ConditionCallback = function()
        return true
      end
    })
    DebugPrint(string.format("[SeasonDepute] 背包入口改为挂到 Tab.WBP_Com_Tab_Node_Entrance（%s 端）", PlatformTag))
    return
  end
  DebugPrint("[SeasonDepute] Tab 上既没有 Pos_Right 也没有可用的 WBP_Com_Tab_Node_Entrance，背包入口未挂载" .. "（手机端没有 I 键，此时界面将没有背包入口，需检查蓝图 Tab 节点）")
end

function M:FindBuiltinBagEntrance()
  for _, Name in ipairs(M.BagEntranceWidgetNames) do
    local Widget = self[Name]
    if IsValid(Widget) then
      return Widget
    end
  end
  return nil
end

function M:RefreshBagEntranceGamepadKey()
  local Widget = self.BagEntranceWidget
  if not IsValid(Widget) or not Widget.SetGamePadKeyVisible then
    return
  end
  Widget:SetGamePadKeyVisible(UIUtils.IsGamepadInput() and not self:IsRestrictedGamepadFocus())
end

function M:IsEntranceNodeUsable(EntranceNode)
  if not IsValid(EntranceNode) then
    return false
  end
  if EntranceNode.GetVisibility and EntranceNode:GetVisibility() == UIConst.VisibilityOp.Collapsed then
    return false
  end
  local Count = EntranceNode.GetChildrenCount and EntranceNode:GetChildrenCount() or 0
  if Count <= 0 then
    return false
  end
  if EntranceNode.GetCachedGeometry then
    local Geometry = EntranceNode:GetCachedGeometry()
    if Geometry then
      local Size = USlateBlueprintLibrary.GetLocalSize(Geometry)
      if (Size.X or 0) < 1 and (Size.Y or 0) < 1 then
        return false
      end
    end
  end
  return true
end

function M:MountBagEntranceToPosRight(UIConfig, PlatformTag)
  local PosRight = self.Tab and self.Tab.Pos_Right
  if not IsValid(PosRight) then
    DebugPrint(string.format("[SeasonDepute] Tab.Pos_Right 不存在（%s 端），改用通用入口节点", PlatformTag))
    return false
  end
  if PosRight.GetChildrenCount and PosRight:GetChildrenCount() > 0 then
    DebugPrint(string.format("[SeasonDepute] Tab.Pos_Right 里已有 %d 个残留控件（%s 端），先清空", PosRight:GetChildrenCount(), PlatformTag))
  end
  PosRight:ClearChildren()
  local Widget = UIManager(self):CreateWidget(UIConfig, false)
  if not IsValid(Widget) then
    DebugPrint("[SeasonDepute] 背包入口创建失败（资源加载不到）:", UIConfig)
    return false
  end
  self.BagEntranceWidget = Widget
  Widget.ClickSoundPath = BagClickSound
  PosRight:AddChild(Widget)
  PosRight:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self:RefreshBagEntranceGamepadKey()
  DebugPrint(string.format("[SeasonDepute] 背包入口已挂到 Tab.Pos_Right（%s 端，%s）", PlatformTag, UIConfig))
  self:AddTimer(0.1, function()
    if not IsValid(self) or not IsValid(Widget) then
      return
    end
    if not self:IsEntranceNodeUsable(PosRight) then
      DebugPrint(string.format("[SeasonDepute] 警告：Tab.Pos_Right 尺寸为 0 或被折叠（%s 端），" .. "背包入口已创建但可能看不见 —— 需检查蓝图 Tab 的 Pos_Right 节点", PlatformTag))
    end
  end, false, 0, "SeasonDeputeBagEntranceCheck")
  return true
end

function M:OpenSeasonBag()
  AudioManager(self):PlayUISound(self, BagClickSound, nil, nil)
  self:ResetPressedKeys()
  local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
  local BagView, Reason = SeasonBagController:OpenBag({}, self)
  if not BagView then
    DebugPrint("[SeasonDepute] 打开赛季背包失败:", Reason)
  end
end

function M:ResetPressedKeys()
  self.PressedKeys = {}
  self:StopBagLongPress()
end

function M:OnOpenSeasonBagKey()
  if IsValid(self) then
    self:OpenSeasonBag()
  end
end

function M:OnReturnKeyDown()
  if not IsValid(self) then
    return
  end
  if self.bAutoNextRoundFocused then
    self:LeaveAutoNextRoundFocus(true)
  elseif self.FocusTypeName == "RewardWidget" then
    if not self.bRewardTipOpen then
      self:LeaveRewardFocus(true)
    end
  else
    self:Close()
  end
end

function M:InitDifficulty()
  self.CurTierId = DNASeasonDeputeCommon.GetCurrentTierId()
  if not IsValid(self.Btn_Difficulty) or not self.Btn_Difficulty.Init then
    return
  end
  self.Btn_Difficulty:Init({
    Owner = self,
    GamePadKey = UIConst.GamePadImgKey.SpecialLeft,
    ClickCallback = self.OpenSeasonDifficulty
  })
end

function M:OpenSeasonDifficulty()
  AudioManager(self):PlayUISound(nil, "event:/ui/common/click_btn_large_crystal", nil, nil)
  UIManager(self):LoadUINew("DNASeasonTier")
end

function M:OnSystemUIUnLoad(UIName)
  if not IsValid(self) then
    return
  end
  if "CommonDialog" == UIName and self.bRewardPopupWaitingFocus then
    local bFromList = self.bRewardPopupFromList
    self.bRewardPopupWaitingFocus = false
    self.bRewardPopupFromList = false
    self:RestoreFocusAfterRewardPopup(bFromList)
    return
  end
  if "SquadMainUINew" == UIName then
    self:RestoreFocusAfterSquadEdit()
    return
  end
  if "ItemInformation" == UIName then
    self:RestoreFocusAfterPopup()
    return
  end
  if "ChatMain" == UIName then
    if UIUtils.IsGamepadInput() then
      self:RestoreFocusAfterChat()
    end
    return
  end
  if "DNASeasonBag" == UIName then
    self:RefreshWarningHint()
    if UIUtils.IsGamepadInput() then
      self:RestoreFocusAfterPopup()
    end
    return
  end
  if "DNASeasonTier" ~= UIName then
    if self.FocusTypeName == "RewardWidget" then
      self:RestoreRewardFocus()
    end
    return
  end
  if UIUtils.IsGamepadInput() then
    self:RestoreFocusAfterPopup()
  end
  self:OnSeasonTierChanged()
end

function M:OnSeasonTierChanged(NewTierId)
  if not IsValid(self) or self.IsBeginToClose or self.IsMarkToRemove then
    return
  end
  NewTierId = NewTierId or DNASeasonDeputeCommon.GetCurrentTierId()
  if NewTierId == self.CurTierId then
    return
  end
  self.CurTierId = NewTierId
  if IsValid(self.Btn_Difficulty) and self.Btn_Difficulty.SetTierId then
    self.Btn_Difficulty:SetTierId(NewTierId)
  end
  if self.CurCommission then
    self:RefreshRewards(self.CurCommission)
  end
end

function M:InitEnterButtons()
  local SoloButton = self.Button_Solo
  if IsValid(SoloButton) and SoloButton.TryOverrideSoundFunc then
    SoloButton.AudioEventPath = ""
    SoloButton:TryOverrideSoundFunc(function()
    end)
  end
  self:InitEnterDungeon({
    SoloButton = self.Button_Solo,
    MultiButton = self.Button_Multi
  })
end

function M:OnClickSolo(DungeonId)
  AudioManager(self):PlayUISound(self, "event:/ui/common/click_btn_confirm", nil, nil)
  TeamEnterDungeon.OnClickSolo(self, DungeonId)
end

function M:RefreshEnterButtons(DungeonId)
  if not IsValid(self.Button_Multi) then
    return
  end
  local bDisableMatch = DNASeasonDeputeCommon.IsMatchDisabled(DungeonId)
  self.Button_Multi:SetVisibility(bDisableMatch and UIConst.VisibilityOp.Collapsed or UIConst.VisibilityOp.Visible)
end

function M:InitDetailButton()
  local Btn = self.Btn_Check
  if not IsValid(Btn) then
    return
  end
  if self.bDetailButtonBound then
    return
  end
  if Btn.BindEventOnClicked then
    Btn:BindEventOnClicked(self, self.OnClickDetail)
    self.bDetailButtonBound = true
    return
  end
  local DelegateOwner = IsValid(Btn.Btn_Click) and Btn.Btn_Click or Btn
  if DelegateOwner.OnClicked then
    DelegateOwner.OnClicked:Add(self, self.OnClickDetail)
    self.bDetailButtonBound = true
    self.DetailButtonDelegateOwner = DelegateOwner
    return
  end
  DebugPrint("[SeasonDepute] Btn_Check 上找不到可用的点击接口（BindEventOnClicked / Btn_Click.OnClicked），详情按钮不会响应")
end

function M:UnbindDetailButton()
  if not self.bDetailButtonBound then
    return
  end
  self.bDetailButtonBound = false
  local Owner = self.DetailButtonDelegateOwner
  if IsValid(Owner) and Owner.OnClicked then
    Owner.OnClicked:Remove(self, self.OnClickDetail)
  end
  if IsValid(self.Btn_Check) and self.Btn_Check.UnBindEventOnClickedByObj then
    self.Btn_Check:UnBindEventOnClickedByObj(self)
  end
  self.DetailButtonDelegateOwner = nil
end

function M:OnClickDetail()
  AudioManager(self):PlayUISound(self, "event:/ui/common/click_btn_small", nil, nil)
  local Commission = self.CurCommission
  if not Commission then
    DebugPrint("[SeasonDepute] 详情按钮：当前没有选中委托，不弹窗")
    return
  end
  local RewardList = self:BuildRewardDetailList(Commission)
  if 0 == #RewardList then
    DebugPrint(string.format("[SeasonDepute] 详情按钮：当前难度取不到奖励（DungeonId=%s TierId=%s），不弹窗", tostring(Commission.DungeonId), tostring(self.CurTierId)))
    return
  end
  self.bRewardPopupFromList = self:IsFocusInDeputeList()
  self.bRewardPopupWaitingFocus = true
  self:ResetPressedKeys()
  UIManager(self):ShowCommonPopupUI(SEASON_POPUP_REWARD_DETAIL, {RewardList = RewardList, AutoFocus = true}, self)
end

function M:RestoreFocusAfterRewardPopup(bFromList)
  if not IsValid(self) then
    return
  end
  self:AddTimer(0.1, function()
    if not IsValid(self) or self:IsHide() then
      return
    end
    if not UIUtils.IsGamepadInput() then
      self:SetFocus()
      return
    end
    if bFromList then
      self:FocusDeputeList()
    else
      self:FocusDetailButton()
    end
    DebugPrint("[SeasonDepute] 奖励弹窗关闭，焦点恢复：", bFromList and "委托列表" or "详情按钮")
  end, false, 0, "SeasonDeputeRestoreFocus")
end

function M:FocusDetailButton()
  local Btn = self.Btn_Check
  if not IsValid(Btn) then
    self:FocusDeputeList()
    return
  end
  if IsValid(Btn.Btn_Click) then
    Btn.Btn_Click:SetFocus()
  else
    Btn:SetFocus()
  end
end

function M:FocusSquadPanel()
  local List = self.DefaultList
  if not IsValid(List) then
    return false
  end
  if 0 == List.CurrentSquad then
    if IsValid(List.Team_Armory) then
      List.Team_Armory:SetFocus()
      return true
    end
    return false
  end
  local SquadList = List.List_Default
  if not IsValid(SquadList) then
    return false
  end
  for _, Widget in pairs(SquadList:GetDisplayedEntryWidgets() or {}) do
    if Widget.IsSelected then
      Widget:SetFocus()
      return true
    end
  end
  if SquadList.GetNumItems and SquadList:GetNumItems() > 0 then
    SquadList:NavigateToIndex(0)
    if not SquadList.HasFocusedDescendants or not SquadList:HasFocusedDescendants() then
      SquadList:SetFocus()
    end
    return true
  end
  SquadList:SetFocus()
  return true
end

function M:RestoreFocusAfterSquadEdit()
  if not IsValid(self) then
    return
  end
  self:AddTimer(0.1, function()
    if not IsValid(self) or self:IsHide() then
      return
    end
    self:ResetPressedKeys()
    if not UIUtils.IsGamepadInput() then
      self:SetFocus()
      return
    end
    if self:IsSquadGamepadOpen() then
      self:FocusSquadPanel()
    else
      self:FocusDeputeList()
    end
  end, false, 0, "SeasonDeputeRestoreFocus")
end

function M:RestoreFocusAfterChat()
  if not IsValid(self) then
    return
  end
  
  local function TryFocus()
    if not IsValid(self) or self:IsHide() or self.IsBeginToClose or self.IsMarkToRemove then
      return
    end
    if self:HasAnyUserFocus() or self:HasFocusedDescendants() then
      return
    end
    self:ResetPressedKeys()
    self:RestoreFocusByState()
  end
  
  self:AddTimer(0.1, TryFocus, false, 0, "SeasonDeputeRestoreFocus")
  self:AddTimer(0.35, TryFocus, false, 0, "SeasonDeputeRestoreFocusRetry")
end

function M:RestoreFocusAfterPopup()
  if not IsValid(self) then
    return
  end
  self:AddTimer(0.1, function()
    if not IsValid(self) or self:IsHide() then
      return
    end
    self:ResetPressedKeys()
    if UIUtils.IsGamepadInput() then
      self:FocusDeputeList()
    else
      self:SetFocus()
    end
  end, false, 0, "SeasonDeputeRestoreFocus")
end

function M:OpenDeputeDescription()
  local DungeonInfo = DNASeasonDeputeCommon.GetDungeonConfig(self.CurSelectedDungeonId)
  if not DungeonInfo then
    DebugPrint("[SeasonDepute] 任务描述：当前没有选中委托，不弹窗")
    return
  end
  if not DungeonInfo.DungeonContent or DungeonInfo.DungeonContent == "" then
    DebugPrint(string.format("[SeasonDepute] 任务描述：Dungeon[%s] 没配 DungeonContent，不弹窗", tostring(self.CurSelectedDungeonId)))
    return
  end
  UIManager(self):LoadUINew("ItemInformation", {
    Name = self:GetText(DungeonInfo.DungeonName),
    Desc = self:GetText(DungeonInfo.DungeonContent)
  }, "LevelDatail")
  self:ResetPressedKeys()
end

function M:BuildRewardDetailList(Commission)
  local Result = {}
  local RewardViewId = DNASeasonDeputeCommon.GetRewardView(Commission, self.CurTierId)
  if not RewardViewId then
    return Result
  end
  local RewardList = RewardUtils:GetRewardViewInfoById(RewardViewId)
  if not RewardList then
    return Result
  end
  for _, ItemData in ipairs(RewardList) do
    table.insert(Result, {
      Id = ItemData.Id,
      Type = ItemData.Type,
      Rarity = ItemData.Rarity or 1,
      Quantity = ItemData.Quantity,
      ItemCount = "table" == type(ItemData.Quantity) and ItemData.Quantity[1] or ItemData.Quantity,
      DropType = ItemData.DropType or "DropType_Fixed"
    })
  end
  table.sort(Result, function(A, B)
    if A.Rarity == B.Rarity then
      return A.Id < B.Id
    end
    return A.Rarity > B.Rarity
  end)
  return Result
end

function M:InitDeputeList()
  self.SelectedIndex = nil
  self.CurSelectedDungeonId = nil
  self.CurCommission = nil
  self.CommissionList = DNASeasonDeputeCommon.GetCommissionList()
  if not IsValid(self.List_Depute) then
    DebugPrint("[SeasonDepute] List_Depute 缺失，委托列表不生成")
    return
  end
  self.List_Depute:SetAllowOverscroll(false)
  self.List_Depute:ClearListItems()
  if self.List_Depute.SetEmptyGridItemCount then
    self.List_Depute:SetEmptyGridItemCount(0)
  end
  local ContentClass = UE4.LoadClass(DEPUTE_ITEM_CONTENT_CLASS_PATH)
  if not ContentClass then
    DebugPrint("[SeasonDepute] 委托条目 Content 类加载失败:", DEPUTE_ITEM_CONTENT_CLASS_PATH)
    return
  end
  self.DeputeContentClass = ContentClass
  for Index, Commission in ipairs(self.CommissionList) do
    local Content = NewObject(ContentClass)
    Content.Id = Commission.DungeonId
    Content.Index = Index
    Content.Parent = self
    Content.Empty = false
    Content.IsSelect = false
    Content.IgnoreHardBossReddot = true
    Content.BossConfig = self:BuildItemConfig(Commission)
    self.List_Depute:AddItem(Content)
  end
  if self.List_Depute.BP_OnItemSelectionChanged then
    self.List_Depute.BP_OnItemSelectionChanged:Add(self, self.OnDeputeItemSelectionChanged)
    self.bListSelectionBound = true
  end
  if 0 == #self.CommissionList then
    DebugPrint("[SeasonDepute] DNASeasonCommissions 没有配数据，委托列表为空")
    if self.Title_Level then
      self.Title_Level:SetText("")
    end
    if self.Text_Summary then
      self.Text_Summary:SetText("")
    end
    return
  end
  self:FillListViewEmptyContent(self.List_Depute, #self.CommissionList, function()
    return self:MakeDeputeEmptyContent()
  end, "SeasonDeputeFillDeputeEmpty")
end

function M:BuildItemConfig(Commission)
  local DungeonId = Commission.DungeonId
  return {
    DungeonId = DungeonId,
    HardBossName = DNASeasonDeputeCommon.GetNameKey(DungeonId),
    HardBossDes = DNASeasonDeputeCommon.GetSummaryKey(DungeonId),
    MonsterIcon = DNASeasonDeputeCommon.GetTabImagePath(DungeonId)
  }
end

function M:TrySelectFirstTime(Entry)
  if self.SelectedIndex or not Entry then
    return
  end
  if self.TargetHardBossId and Entry.Content and Entry.Content.Id ~= self.TargetHardBossId then
    return
  end
  Entry:OnCellClickedWithoutSound(true, true)
  if UIUtils.IsGamepadInput() then
    Entry:SetFocus()
    if Entry.Content then
      self.List_Depute:BP_NavigateToItem(Entry.Content)
    end
  end
end

function M:TrySelectTargetHardBossId(Entry)
  if not Entry or not Entry.Content then
    return
  end
  if self.SelectedIndex == Entry.Content.Index then
    return
  end
  Entry:OnCellClickedWithoutSound(true, true)
  if UIUtils.IsGamepadInput() then
    Entry:SetFocus()
    self.List_Depute:BP_NavigateToItem(Entry.Content)
  end
end

function M:OnDeputeItemSelectionChanged(SelectedItem)
  if not SelectedItem or not SelectedItem.Entry then
    return
  end
  if SelectedItem.Empty then
    return
  end
  if UIUtils.UtilsGetCurrentInputType() ~= ECommonInputType.Gamepad then
    return
  end
  SelectedItem.Entry:OnCellClicked()
end

function M:RefreshListBossInfo(Index, IsFirstTime)
  local Content = IsValid(self.List_Depute) and self.List_Depute:GetItemAt(math.max(Index - 1, 0)) or nil
  if not Content then
    DebugPrint("[SeasonDepute] RefreshListBossInfo 收到越界 Index:", tostring(Index))
    return
  end
  local Commission = self.CommissionList and self.CommissionList[Index]
  if not Commission then
    return
  end
  if self.SelectedIndex and self.SelectedIndex ~= Index then
    local PrevContent = self.List_Depute:GetItemAt(math.max(self.SelectedIndex - 1, 0))
    if PrevContent then
      PrevContent.IsSelect = false
      local PrevEntry = PrevContent.Entry
      if PrevEntry and PrevEntry.Normal then
        PrevEntry:StopAllAnimationsExceptIn()
        PrevEntry:PlayAnimation(PrevEntry.Normal)
      end
    end
  end
  Content.IsSelect = true
  self.SelectedIndex = Index
  self.CurCommission = Commission
  self.CurSelectedDungeonId = Commission.DungeonId
  if self.TargetHardBossId == Commission.DungeonId then
    self.TargetHardBossId = nil
  end
  self:RefreshDetail(Commission)
  self:RefreshEnterButtons(Commission.DungeonId)
  self:RefreshBackground(Commission.DungeonId)
  self:RefreshRewards(Commission)
  self:RefreshSquad(Commission.DungeonId)
  self:RefreshAutoNextRound(Commission.DungeonId)
  self:RefreshWarningHint()
  if IsFirstTime then
    if self.In then
      self:PlayAnimationForward(self.In)
    end
    return
  end
  if self.Change then
    self:PlayAnimation(self.Change)
  end
end

function M:RefreshDetail(Commission)
  local DungeonId = Commission.DungeonId
  if self.Title_Level then
    self.Title_Level:SetText(DNASeasonDeputeCommon.GetName(DungeonId))
  end
  if self.Text_Summary then
    self.Text_Summary:SetText(DNASeasonDeputeCommon.GetSummary(DungeonId))
  end
end

function M:RefreshBackground(DungeonId)
  local Container = self.Anchor_BG
  if not IsValid(Container) then
    DebugPrint("[SeasonDepute] Anchor_BG 不存在，跳过背景切换")
    return
  end
  if not Container.AddChild then
    DebugPrint("[SeasonDepute] Anchor_BG 不是容器（不支持 AddChild），无法载入背景 widget" .. " —— 蓝图侧需要把 Anchor_BG 做成 Panel/NamedSlot")
    return
  end
  local BgPath, Source = DNASeasonDeputeCommon.GetBackgroundPath(DungeonId)
  if not BgPath then
    return
  end
  if BgPath == self.CurBgPath then
    return
  end
  local Widget = UIManager(self):CreateWidget(BgPath)
  if not IsValid(Widget) then
    DebugPrint(string.format("[SeasonDepute] 背景创建失败：DungeonId=%s 路径=%s（来源 %s）", tostring(DungeonId), BgPath, tostring(Source)))
    return
  end
  local OldItems = {}
  for Index = 0, Container:GetChildrenCount() - 1 do
    OldItems[#OldItems + 1] = Container:GetChildAt(Index)
  end
  if not Container:AddChild(Widget) then
    DebugPrint("[SeasonDepute] 背景挂载失败:", BgPath)
    return
  end
  
  local function RemoveOldBackgrounds()
    if not IsValid(self) or not IsValid(Container) then
      return
    end
    for _, OldItem in ipairs(OldItems) do
      if IsValid(OldItem) then
        Container:RemoveChild(OldItem)
      end
    end
  end
  
  if self.AddDelayFrameFunc then
    self:AddDelayFrameFunc(RemoveOldBackgrounds, 8, "SeasonDeputeRemoveOldBG")
  else
    RemoveOldBackgrounds()
  end
  self.CurBgPath = BgPath
  local Slot = Widget.Slot
  if Slot and Slot.SetHorizontalAlignment then
    Slot:SetHorizontalAlignment(EHorizontalAlignment.HAlign_Fill)
    Slot:SetVerticalAlignment(EVerticalAlignment.VAlign_Fill)
  end
  if Widget.Loop then
    Widget:PlayAnimation(Widget.Loop, 0, 0)
  end
  if Widget.In then
    AudioManager(self):PlayUISound(self, "event:/ui/common/normal_boss_select_in", nil, nil)
    Widget:PlayAnimation(Widget.In)
  end
  DebugPrint(string.format("[SeasonDepute] 背景已切换：DungeonId=%s 来源=%s 路径=%s", tostring(DungeonId), tostring(Source), BgPath))
end

function M:RefreshRewards(Commission)
  if not IsValid(self.ListView_Rewards) then
    return
  end
  self.RewardTipContent = nil
  self.bRewardTipOpen = false
  self.ListView_Rewards:ClearListItems()
  if self.ListView_Rewards.SetEmptyGridItemCount then
    self.ListView_Rewards:SetEmptyGridItemCount(0)
  end
  local Contents = self:BuildRewardContents(Commission)
  local bHasReward = #Contents > 0 and true or false
  local Vis = bHasReward and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed
  if self.HB_Rewards then
    self.HB_Rewards:SetVisibility(Vis)
  end
  if self.Text_Rewards then
    self.Text_Rewards:SetVisibility(Vis)
  end
  self.ListView_Rewards:SetVisibility(Vis)
  for _, Content in ipairs(Contents) do
    Content.OnMenuOpenChangedEvents = {
      Obj = self,
      Callback = self.OnRewardTipOpenChanged
    }
    self.ListView_Rewards:AddItem(Content)
  end
  self:FillListViewEmptyContent(self.ListView_Rewards, #Contents, function()
    return self:MakeRewardEmptyContent()
  end, "SeasonDeputeFillRewardEmpty")
  if self.FocusTypeName == "RewardWidget" then
    if bHasReward then
      self:RestoreRewardFocus()
    else
      self:LeaveRewardFocus(true)
    end
  end
end

function M:BuildRewardContents(Commission)
  local Result = {}
  local RewardViewId, Source = DNASeasonDeputeCommon.GetRewardView(Commission, self.CurTierId)
  if not RewardViewId then
    DebugPrint(string.format("[SeasonDepute] 奖励预览为空：DungeonId=%s RuleId=%s TierId=%s（CommissionsTierRule 没配 DungeonRewardView）", tostring(Commission and Commission.DungeonId), tostring(Commission and Commission.CommissionsRuleId), tostring(self.CurTierId)))
    return Result
  end
  DebugPrint(string.format("[SeasonDepute] 奖励预览：DungeonId=%s RuleId=%s TierId=%s → RewardView=%s（来源 %s）", tostring(Commission and Commission.DungeonId), tostring(Commission and Commission.CommissionsRuleId), tostring(self.CurTierId), tostring(RewardViewId), tostring(Source)))
  local RewardList = RewardUtils:GetRewardViewInfoById(RewardViewId)
  if not RewardList or 0 == #RewardList then
    DebugPrint("[SeasonDepute] RewardView[" .. tostring(RewardViewId) .. "] 取不到奖励内容（RewardView 表里没有或为空）")
    return Result
  end
  local ContentClass = UIUtils.GetCommonItemContentClass()
  if not ContentClass then
    return Result
  end
  for _, ItemData in ipairs(RewardList) do
    local Content = NewObject(ContentClass)
    Content.UIName = DNASeasonDeputeCommon.UIName
    Content.IsShowDetails = true
    Content.Id = ItemData.Id
    Content.ItemType = ItemData.Type
    Content.Icon = ItemUtils.GetItemIconPath(ItemData.Id, ItemData.Type)
    Content.Rarity = ItemData.Rarity or 1
    if type(ItemData.Quantity) == "table" then
      Content.Count = ItemData.Quantity[1]
      Content.MaxCount = #ItemData.Quantity > 1 and ItemData.Quantity[2] or nil
    elseif ItemData.Quantity then
      Content.Count = ItemData.Quantity
    end
    table.insert(Result, Content)
  end
  table.sort(Result, function(A, B)
    if A.Rarity == B.Rarity then
      return A.Id < B.Id
    end
    return A.Rarity > B.Rarity
  end)
  return Result
end

local EMPTY_FILL_RETRY_TIMES = 15
local EMPTY_FILL_RETRY_INTERVAL = 0.02
local EMPTY_FILL_MAX_COUNT = 40
local ENTRY_SIZE_STABLE_TOLERANCE = 0.05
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
      DebugPrint("[SeasonDepute] 列表尺寸=内容尺寸且没有 SizeBox 设计宽度，算不出空位（需给它一个固定宽度容器）:", ListView:GetName(), Budget)
    end
  end
  return Budget
end

function M:GetListViewEntryMaxAxisSize(ListView, bHorizontal)
  local ItemUIs = ListView:GetDisplayedEntryWidgets()
  if not ItemUIs or 0 == ItemUIs:Length() then
    return 0
  end
  local UIManagerObj = UIManager(self)
  local MaxAxisSize = 0
  for Index = 1, ItemUIs:Length() do
    local EntryWidget = ItemUIs:GetRef(Index)
    if EntryWidget and EntryWidget.WidgetTree then
      local RootWidget = EntryWidget.WidgetTree.RootWidget
      if RootWidget then
        local ItemSize = UIManagerObj:GetWidgetRenderSize(RootWidget)
        local AxisSize = bHorizontal and ItemSize.X or ItemSize.Y
        if MaxAxisSize < AxisSize then
          MaxAxisSize = AxisSize
        end
      end
    end
  end
  return MaxAxisSize
end

function M:CalcListViewVisibleCountByEntrySize(ListView, EntrySize)
  if not (IsValid(ListView) and ListView:IsVisible() and EntrySize) or EntrySize <= 0 then
    return 0
  end
  local Spacing = ListView.EntrySpacing or 0
  local bHorizontal = ListView.Orientation == EOrientation.Orient_Horizontal
  local TotalSize = self:CalcListViewAxisBudget(ListView, bHorizontal, EntrySize, Spacing)
  if TotalSize <= 0 then
    return 0
  end
  local RawCount = TotalSize / EntrySize - Spacing / EntrySize
  return math.max(0, math.ceil(RawCount - 0.05))
end

function M:CalcListViewVisibleCount(ListView)
  if not IsValid(ListView) or not ListView:IsVisible() then
    return 0, 0
  end
  local Spacing = ListView.EntrySpacing or 0
  local bHorizontal = ListView.Orientation == EOrientation.Orient_Horizontal
  local ItemAxisSize = self:GetListViewEntryMaxAxisSize(ListView, bHorizontal)
  if ItemAxisSize <= 0 then
    return 0, 0
  end
  local EntrySize = ItemAxisSize + Spacing
  return self:CalcListViewVisibleCountByEntrySize(ListView, EntrySize), EntrySize
end

function M:FillListViewEmptyContent(ListView, RealCount, CreateEmptyContent, TimerKey, RetryTimes, LastEntrySize)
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
  local ListKey = ListView:GetName()
  if not RetryTimes then
    self.MaxSeenEntrySize = self.MaxSeenEntrySize or {}
    self.MaxSeenEntrySize[ListKey] = nil
  end
  local MaxCount, EntrySize = self:CalcListViewVisibleCount(ListView)
  self.MaxSeenEntrySize = self.MaxSeenEntrySize or {}
  if EntrySize > (self.MaxSeenEntrySize[ListKey] or 0) then
    self.MaxSeenEntrySize[ListKey] = EntrySize
  end
  local bSizeStable = LastEntrySize and LastEntrySize > 0 and EntrySize > 0 and math.abs(EntrySize - LastEntrySize) <= LastEntrySize * ENTRY_SIZE_STABLE_TOLERANCE
  if MaxCount <= 0 or not bSizeStable then
    RetryTimes = RetryTimes or EMPTY_FILL_RETRY_TIMES
    if RetryTimes > 0 then
      self:AddTimer(EMPTY_FILL_RETRY_INTERVAL, function()
        if IsValid(self) then
          self:FillListViewEmptyContent(ListView, RealCount, CreateEmptyContent, TimerKey, RetryTimes - 1, EntrySize)
        end
      end, false, 0, TimerKey)
      return
    end
    if MaxCount <= 0 then
      return
    end
    local MaxSeen = self.MaxSeenEntrySize[ListKey] or 0
    if EntrySize < MaxSeen then
      EntrySize = MaxSeen
      MaxCount = self:CalcListViewVisibleCountByEntrySize(ListView, EntrySize)
    end
  end
  if MaxCount <= 0 then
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
  DebugPrint("[SeasonDepute] 列表空态填充：", TimerKey, "真实", RealCount, "补", EmptyCount, "合计", RealCount + EmptyCount, "预算", self:CalcListViewAxisBudget(ListView, ListView.Orientation == EOrientation.Orient_Horizontal), "条目", EntrySize, "容量", MaxCount)
end

function M:MakeDeputeEmptyContent()
  local ContentClass = self.DeputeContentClass or UE4.LoadClass(DEPUTE_ITEM_CONTENT_CLASS_PATH)
  if not ContentClass then
    return nil
  end
  local Content = NewObject(ContentClass)
  Content.Empty = true
  Content.Parent = self
  Content.IgnoreHardBossReddot = true
  return Content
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

function M:RefreshSquad(DungeonId)
  if not IsValid(self.DefaultList) then
    return
  end
  if not DNASeasonDeputeCommon.IsSquadEnabled(DungeonId) then
    self.SquadId = nil
    self.DefaultList:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  self.DefaultList:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.SquadId = self:GetCurSquadId(DungeonId)
  if not self.bSquadPresetInited then
    self.DefaultList:Init(self, false, self.SquadId, DungeonId, false, {OpenEditorDirectly = true})
    self.bSquadPresetInited = true
  else
    self.DefaultList.CurSelectedDungeonId = DungeonId
    self.DefaultList:UpdateCurrentDungeonSquad(self.SquadId)
  end
end

function M:GetCurSquadId(DungeonId)
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not Avatar.DungeonSquad then
    return 0
  end
  local DungeonInfo = DNASeasonDeputeCommon.GetDungeonConfig(DungeonId or self.CurSelectedDungeonId)
  local DungeonType = DungeonInfo and DungeonInfo.DungeonType
  if not DungeonType then
    return 0
  end
  return Avatar.DungeonSquad[DungeonType] or 0
end

function M:OnCurrentSquadChange(SquadId, IsComMissing, CurSelectedDungeonId)
  if not IsValid(self) then
    return
  end
  if not DNASeasonDeputeCommon.IsSquadEnabled(self.CurSelectedDungeonId) then
    return
  end
  if nil ~= CurSelectedDungeonId and self.CurSelectedDungeonId ~= nil and CurSelectedDungeonId ~= self.CurSelectedDungeonId then
    return
  end
  self.SquadId = SquadId or 0
end

function M:RefreshAutoNextRound(DungeonId)
  if not IsValid(self.AutoNextRound) then
    return
  end
  local DungeonInfo = DNASeasonDeputeCommon.GetDungeonConfig(DungeonId)
  local MaxRounds = DNASeasonDeputeCommon.GetMaxAutoRounds()
  local bEnabled = DNASeasonDeputeCommon.IsAutoNextRoundEnabled(DungeonId)
  if not bEnabled or MaxRounds <= 0 then
    self.AutoNextRound:SetVisibility(UIConst.VisibilityOp.Collapsed)
    if self.bAutoNextRoundFocused then
      self:LeaveAutoNextRoundFocus(true)
    end
    DebugPrint(string.format("[SeasonDepute] 自动轮次隐藏：DungeonId=%s AutoNextRound=%s MaxAutoRounds=%s（配了开关才会显示）", tostring(DungeonId), tostring(DungeonInfo and DungeonInfo.AutoNextRound), tostring(MaxRounds)))
    return
  end
  self.AutoNextRound:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  if self.AutoNextRound.Init then
    self.AutoNextRound:Init(DungeonInfo)
  end
end

function M:RefreshWarningHint()
  local bHasTempBagItem = DNASeasonUtils.IsTempBackpackHasItem()
  if self.Panel_WarningHint then
    self.Panel_WarningHint:SetVisibility(bHasTempBagItem and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
  if self.HB_Warning then
    self.HB_Warning:SetVisibility(bHasTempBagItem and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
  if IsValid(self.BagEntranceWidget) and self.BagEntranceWidget.RefreshTempBagReddot then
    self.BagEntranceWidget:RefreshTempBagReddot(bHasTempBagItem)
  end
end

function M:OnPreEnterDungeonCheck(DungeonId, bIsSolo, continueCallback)
  self:ReportAutoNextRound(DungeonId)
  if not DNASeasonUtils.IsTempBackpackHasItem() then
    return true
  end
  UIManager(self):ShowCommonPopupUI(SEASON_POPUP_TEMP_BAG_FULL, {
    RightCallbackObj = self,
    RightCallbackFunction = function()
      continueCallback(true)
    end,
    LeftCallbackFunction = function()
      continueCallback(false)
    end
  })
  return false
end

function M:ReportAutoNextRound(DungeonId)
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not IsValid(self.AutoNextRound) then
    return
  end
  if not DNASeasonDeputeCommon.IsAutoNextRoundConfigured(DungeonId) then
    return
  end
  if not self.AutoNextRound.GetSelectCount then
    return
  end
  Avatar:SetDungeonAutoProgress(DungeonId, self.AutoNextRound:GetSelectCount())
end

function M:OnShow(ShowTag)
  M.Super.OnShow(self, ShowTag)
  self:OnSeasonTierChanged()
  self:ResetPressedKeys()
  if not UIUtils.IsGamepadInput() then
    return
  end
  if self:HasAnyUserFocus() or self:HasFocusedDescendants() then
    return
  end
  self:RestoreFocusByState()
end

function M:RestoreFocusByState()
  if self.bRewardPopupWaitingFocus then
    return
  end
  if self:IsSquadGamepadOpen() then
    self:FocusSquadPanel()
    return
  end
  if self.bAutoNextRoundFocused then
    if IsValid(self.AutoNextRound) and self.AutoNextRound.SetAutoNextRoundFocus then
      self.AutoNextRound:SetAutoNextRoundFocus(true)
    end
    return
  end
  if self.FocusTypeName == "RewardWidget" then
    self:RestoreRewardFocus()
    return
  end
  self:FocusDeputeList()
end

function M:OnUpdateUIStyleByInputTypeChange(CurInputDevice, CurGamepadName)
  if CurInputDevice == ECommonInputType.Touch then
    return
  end
  local bUseKeyAndMouse = CurInputDevice == ECommonInputType.MouseAndKeyboard
  if bUseKeyAndMouse then
    self:InitKeyboardView()
  else
    self:InitGamepadView(CurGamepadName)
  end
  self:RefreshBottomKeys()
end

function M:InitKeyboardView()
  self:ReleaseTeamMenuKey()
  self:LeaveRewardFocus(false)
  self:LeaveAutoNextRoundFocus(false)
  self:RefreshPageGamepadKeys(false)
end

function M:RefreshPageGamepadKeys(bGamepad, CurGamepadName)
  local bShowPageKeys = bGamepad and not self:IsRestrictedGamepadFocus()
  if self.Key_Check_GamePad then
    self.Key_Check_GamePad:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if IsValid(self.Key_Rewards) then
    self.Key_Rewards:SetVisibility(bShowPageKeys and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
  if IsValid(self.Btn_Difficulty) and self.Btn_Difficulty.SetGamePadKeyVisible then
    self.Btn_Difficulty:SetGamePadKeyVisible(bShowPageKeys)
  end
  if IsValid(self.TeamHeadUI) and IsValid(self.TeamHeadUI.Key_GamePad) then
    self.TeamHeadUI.Key_GamePad:SetVisibility(bShowPageKeys and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
  self:SetEnterDungeonKeyVisible(bShowPageKeys)
  if IsValid(self.BagEntranceWidget) and self.BagEntranceWidget.SetGamePadKeyVisible then
    self.BagEntranceWidget:SetGamePadKeyVisible(bShowPageKeys)
  end
  if IsValid(self.AutoNextRound) and self.AutoNextRound.UpdateUIStyleInPlatform then
    self.AutoNextRound:UpdateUIStyleInPlatform(not bShowPageKeys)
  end
  if IsValid(self.DefaultList) and self.DefaultList.RefreshOpInfoByInputDevice then
    local InputType = bShowPageKeys and ECommonInputType.Gamepad or ECommonInputType.MouseAndKeyboard
    self.DefaultList:RefreshOpInfoByInputDevice(InputType, CurGamepadName)
  end
end

function M:InitGamepadView(CurGamepadName)
  self:RefreshPageGamepadKeys(true, CurGamepadName)
  if not self:IsSquadGamepadOpen() and not self:IsRestrictedGamepadFocus() then
    self:FocusDeputeList()
  end
end

function M:FocusDeputeList()
  if not IsValid(self.List_Depute) then
    return
  end
  local Index = self.SelectedIndex and math.max(self.SelectedIndex - 1, 0) or 0
  local Content = self.List_Depute:GetItemAt(Index)
  if Content then
    self.List_Depute:BP_NavigateToItem(Content)
    if Content.Entry then
      Content.Entry:SetFocus()
    end
    return
  end
  self.List_Depute:SetFocus()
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
  end, false, 0, "SeasonDeputeFocusSelf")
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    if InKeyName == UIConst.GamePadKey.FaceButtonRight and UE4.UKismetInputLibrary.InputEvent_IsRepeat(InKeyEvent) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
    if self:HandleGamePadKeyDown(InKeyName) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
  elseif self:HandlePCKeyDown(InKeyName) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  local SuperRet = M.Super and M.Super.OnKeyDown and M.Super.OnKeyDown(self, MyGeometry, InKeyEvent)
  if nil ~= SuperRet then
    return SuperRet
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnKeyUp(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    self:HandleGamePadKeyUp(InKeyName)
    if self:IsRestrictedGamepadFocus() and not self.bRewardTipOpen then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
    local SuperRet = M.Super and M.Super.OnKeyUp and M.Super.OnKeyUp(self, MyGeometry, InKeyEvent)
    return SuperRet or UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) and self:HandleGamePadPreview(InKeyName) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  local SuperRet = M.Super and M.Super.OnPreviewKeyDown and M.Super.OnPreviewKeyDown(self, MyGeometry, InKeyEvent)
  if nil ~= SuperRet then
    return SuperRet
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M:HandlePCKeyDown(InKeyName)
  if "Escape" == InKeyName then
    self:OnReturnKeyDown()
    return true
  end
  if "I" == InKeyName then
    self:OpenSeasonBag()
    return true
  end
  return false
end

function M:HandleGamePadPreview(InKeyName)
  if IsValid(self.TeamHeadUI) and self.TeamHeadUI.bIsFocusable then
    return false
  end
  if self:IsRestrictedGamepadFocus() then
    if self.bRewardTipOpen then
      return false
    end
    if self.bAutoNextRoundFocused and IsValid(self.AutoNextRound) then
      local Slider = self.AutoNextRound.Slider
      if IsValid(Slider) and Slider:IsOperationGamePadKey(InKeyName) then
        return false
      end
    end
    return InKeyName ~= UIConst.GamePadKey.FaceButtonBottom and InKeyName ~= UIConst.GamePadKey.FaceButtonRight and InKeyName ~= UIConst.GamePadKey.DPadLeft and InKeyName ~= UIConst.GamePadKey.DPadRight and InKeyName ~= UIConst.GamePadKey.LeftStickLeft and InKeyName ~= UIConst.GamePadKey.LeftStickRight
  end
  local bAlreadyDown = self.PressedKeys[InKeyName] == true
  self.PressedKeys[InKeyName] = true
  if InKeyName == UIConst.GamePadKey.SpecialRight then
    if not bAlreadyDown and IsValid(self.TeamHeadUI) and self.TeamHeadUI.DoGamepadBtnPress then
      self.TeamHeadUI:DoGamepadBtnPress()
    end
    return true
  end
  if self:IsSquadGamepadOpen() or self.bAutoNextRoundFocused then
    return false
  end
  local bUpHeld = true == self.PressedKeys[UIConst.GamePadKey.DPadUp]
  if InKeyName == UIConst.GamePadKey.DPadLeft or InKeyName == UIConst.GamePadKey.DPadRight then
    if self:IsSquadSummonTipsOpen() then
      return true
    end
    if not self:IsSquadSummonOperable() then
      return false
    end
    if bAlreadyDown then
      return true
    end
    if InKeyName == UIConst.GamePadKey.DPadLeft then
      if self:OpenSquadSummonTips() then
        self:RefreshBottomKeys(self:BuildBottomKeyInfo())
        return true
      end
      return false
    end
    return self:ToggleSquadSummonSwitch()
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonTop and bUpHeld then
    self:StopBagLongPress()
    self:OpenDeputeDescription()
    return true
  end
  if InKeyName == UIConst.GamePadKey.RightThumb and bUpHeld then
    if not self:IsAutoNextRoundUsable() then
      return false
    end
    self:StopBagLongPress()
    self:EnterAutoNextRoundFocus()
    return true
  end
  if InKeyName == UIConst.GamePadKey.DPadUp then
    if true == self.PressedKeys[UIConst.GamePadKey.RightThumb] and self:IsAutoNextRoundUsable() then
      self:EnterAutoNextRoundFocus()
      return true
    end
    if self:IsFocusInDeputeList() or self:IsBagEntranceFocused() then
      self:StartBagLongPress()
      return true
    end
    return false
  end
  if InKeyName == UIConst.GamePadKey.LeftThumb then
    local Rewards = self.ListView_Rewards
    if not (self:IsRewardPreviewVisible() and IsValid(Rewards)) or 0 == Rewards:GetNumItems() then
      return false
    end
    if not bAlreadyDown then
      self:EnterRewardFocus()
    end
    return true
  end
  return false
end

function M:IsFocusInDeputeList()
  if not IsValid(self.List_Depute) then
    return false
  end
  if self.List_Depute.HasFocusedDescendants and self.List_Depute:HasFocusedDescendants() then
    return true
  end
  if self.List_Depute.HasAnyUserFocus and self.List_Depute:HasAnyUserFocus() then
    return true
  end
  return false
end

function M:IsBagEntranceFocused()
  local Widget = self.BagEntranceWidget
  if not IsValid(Widget) then
    return false
  end
  if Widget.HasAnyUserFocus and Widget:HasAnyUserFocus() then
    return true
  end
  if Widget.HasFocusedDescendants and Widget:HasFocusedDescendants() then
    return true
  end
  return false
end

function M:IsRewardPreviewVisible()
  local Panel = self.HB_Rewards
  if not IsValid(Panel) then
    return false
  end
  return Panel:GetVisibility() ~= UIConst.VisibilityOp.Collapsed
end

function M:IsAutoNextRoundUsable()
  local Widget = self.AutoNextRound
  if not IsValid(Widget) then
    return false
  end
  return Widget:GetVisibility() ~= UIConst.VisibilityOp.Collapsed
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
    if self.PressedKeys[UIConst.GamePadKey.FaceButtonTop] == true or true == self.PressedKeys[UIConst.GamePadKey.RightThumb] then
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

function M:StartViewLongPress()
  if self.bViewLongPressActive then
    return
  end
  self.bViewLongPressActive = true
  self.bViewLongPressFired = false
  self:AddTimer(VIEW_LONG_PRESS_INTERVAL, function()
    if not IsValid(self) then
      return
    end
    self.bViewLongPressActive = false
    self.bViewLongPressFired = true
  end, false, 0, VIEW_LONG_PRESS_TIMER_KEY, true)
end

function M:StopViewLongPress()
  self:RemoveTimer(VIEW_LONG_PRESS_TIMER_KEY)
  self.bViewLongPressActive = false
  self.bViewLongPressFired = false
end

function M:CancelWorldChatLongPress()
  local Character = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if not IsValid(Character) or not Character.CancelChatEntryLongPress then
    DebugPrint("[SeasonDeputeView] 撤销世界层聊天长按：Character 无效或缺少接口，跳过")
    return
  end
  DebugPrint("[SeasonDeputeView] 撤销世界层聊天长按：KeyChatEntry=", IsValid(Character.Key_ChatEntry) and Character.Key_ChatEntry:GetName() or "nil")
  Character:CancelChatEntryLongPress()
end

function M:EnterAutoNextRoundFocus()
  if self.bAutoNextRoundFocused then
    return
  end
  self.bAutoNextRoundFocused = true
  self.FocusTypeName = "AutoNextRound"
  DebugPrint("[SeasonDepute] 自动轮次：聚焦（上 + RS）")
  self:ResetPressedKeys()
  if IsValid(self.AutoNextRound) and self.AutoNextRound.SetAutoNextRoundFocus then
    self.AutoNextRound:SetAutoNextRoundFocus(true)
  end
  self:RefreshPageGamepadKeys(true)
  self:RefreshBottomKeys()
end

function M:LeaveAutoNextRoundFocus(bFocusList)
  if not self.bAutoNextRoundFocused then
    return
  end
  self.bAutoNextRoundFocused = false
  self.FocusTypeName = "SelfWidget"
  DebugPrint("[SeasonDepute] 自动轮次：退出聚焦（B）")
  if IsValid(self.AutoNextRound) and self.AutoNextRound.SetAutoNextRoundFocus then
    self.AutoNextRound:SetAutoNextRoundFocus(false)
  end
  self:ResetPressedKeys()
  if false ~= bFocusList then
    self:RefreshPageGamepadKeys(true)
    self:RefreshBottomKeys()
    self:FocusDeputeList()
  end
end

function M:BuildFocusedBottomKeyInfo(ConfirmText)
  return {
    {
      GamePadInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonBottom
        }
      },
      Desc = self:GetText(ConfirmText),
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
      Desc = self:GetText(M.TextConfig.Back)
    }
  }
end

function M:IsRestrictedGamepadFocus()
  return self.bAutoNextRoundFocused or self.FocusTypeName == "RewardWidget"
end

function M:SetRewardNavigationRule(Rule)
  local List = self.ListView_Rewards
  if not IsValid(List) then
    return
  end
  List:SetNavigationRuleBase(EUINavigation.Up, Rule)
  List:SetNavigationRuleBase(EUINavigation.Down, Rule)
  List:SetNavigationRuleBase(EUINavigation.Left, Rule)
  List:SetNavigationRuleBase(EUINavigation.Right, Rule)
end

function M:EnterRewardFocus()
  self.FocusTypeName = "RewardWidget"
  self:ResetPressedKeys()
  self:SetRewardNavigationRule(EUINavigationRule.Stop)
  self:RefreshPageGamepadKeys(true)
  self:RefreshBottomKeys()
  self.ListView_Rewards:SetFocusWithIndex(0)
end

function M:LeaveRewardFocus(bFocusList)
  if self.FocusTypeName ~= "RewardWidget" then
    return
  end
  self.FocusTypeName = "SelfWidget"
  self.bRewardTipOpen = false
  self.RewardTipContent = nil
  self:ResetPressedKeys()
  self:SetRewardNavigationRule(EUINavigationRule.Escape)
  if bFocusList then
    self:RefreshPageGamepadKeys(true)
    self:RefreshBottomKeys()
    self:FocusDeputeList()
  end
end

function M:OnRewardTipOpenChanged(bIsOpen, Content)
  if self.FocusTypeName ~= "RewardWidget" then
    return
  end
  self.bRewardTipOpen = bIsOpen
  self.RewardTipContent = Content
  if not bIsOpen then
    self:RestoreRewardFocus()
  end
end

function M:RestoreRewardFocus()
  local List = self.ListView_Rewards
  if not (not self.bRewardTipOpen and IsValid(List)) or not self:IsRewardPreviewVisible() then
    return
  end
  if List:HasAnyUserFocus() or List:HasFocusedDescendants() then
    return
  end
  local Content = self.RewardTipContent
  local Entry = Content and (Content.Entry or Content.SelfWidget)
  if IsValid(Entry) then
    Entry:SetFocus()
  else
    List:SetFocusWithIndex(0)
  end
end

function M:IsSquadGamepadAvailable()
  local List = self.DefaultList
  if not IsValid(List) then
    return false
  end
  return List:GetVisibility() ~= UIConst.VisibilityOp.Collapsed
end

function M:IsSquadSummonOperable()
  local List = self.DefaultList
  if not IsValid(List) then
    return false
  end
  if List:GetVisibility() == UIConst.VisibilityOp.Collapsed then
    return false
  end
  if self:IsSquadGamepadOpen() then
    return false
  end
  local Preview = List.Preview
  if not IsValid(Preview) then
    return false
  end
  local Panel = Preview.Panel_Summon
  if IsValid(Panel) and Panel:GetVisibility() == UIConst.VisibilityOp.Collapsed then
    return false
  end
  if not self:IsFocusInDeputeList() and self:HasFocusedDescendants() then
    return false
  end
  return true
end

function M:IsSquadSummonTipsOpen()
  local List = self.DefaultList
  if not IsValid(List) then
    return false
  end
  local Preview = List.Preview
  if not IsValid(Preview) then
    return false
  end
  local Btn = Preview.Btn_Qa_Summon
  if not IsValid(Btn) or not Btn.IsMenuAnchorOpen then
    return false
  end
  return Btn:IsMenuAnchorOpen() == true
end

function M:OpenSquadSummonTips()
  local List = self.DefaultList
  if not IsValid(List) then
    return false
  end
  local Preview = List.Preview
  if not IsValid(Preview) or not Preview.OpenDefaultMenuAnchor then
    return false
  end
  Preview:OpenDefaultMenuAnchor()
  return true
end

function M:CloseSquadSummonTips()
  local List = self.DefaultList
  if IsValid(List) then
    local Preview = List.Preview
    if IsValid(Preview) and Preview.CloseMenuAnchor then
      Preview:CloseMenuAnchor()
    end
  end
  self:RefreshBottomKeys(self:BuildBottomKeyInfo())
  self:FocusDeputeList()
end

function M:ToggleSquadSummonSwitch()
  local List = self.DefaultList
  if not IsValid(List) then
    return false
  end
  local Preview = List.Preview
  local Switch = IsValid(Preview) and Preview.Switch_Summon
  if not IsValid(Switch) then
    return false
  end
  local IsChecked = not Switch:GetChecked()
  Switch:SetChecked(IsChecked)
  local Avatar = GWorld:GetAvatar()
  if Avatar and Avatar.SwitchSquadAutoPhantom then
    Avatar:SwitchSquadAutoPhantom(IsChecked)
  end
  return true
end

function M:IsSquadGamepadOpen()
  local List = self.DefaultList
  if not IsValid(List) then
    return false
  end
  if List:GetVisibility() == UIConst.VisibilityOp.Collapsed then
    return false
  end
  return List.IsShow == true
end

function M:OpenSquadGamepad()
  local List = self.DefaultList
  if not self:IsSquadGamepadAvailable() or not List.OnOpenSquadGamepad then
    return
  end
  if self:IsSquadGamepadOpen() then
    return
  end
  self:ResetPressedKeys()
  List:OnOpenSquadGamepad()
  self:RefreshBottomKeys()
  self.FocusTypeName = "DefaultList"
end

function M:CloseSquadGamepad()
  local List = self.DefaultList
  if IsValid(List) and List.IsShow and List.OnCloseSquadGamepad then
    List:OnCloseSquadGamepad()
    self:RefreshBottomKeys()
  end
  self:ResetPressedKeys()
  self.FocusTypeName = "SelfWidget"
  self:FocusDeputeList()
end

function M:HandleGamePadKeyUp(InKeyName)
  local bWasDown = self.PressedKeys[InKeyName] == true
  self.PressedKeys[InKeyName] = false
  if InKeyName == UIConst.GamePadKey.SpecialRight and bWasDown and IsValid(self.TeamHeadUI) and self.TeamHeadUI.DoGamepadBtnRelease then
    self.TeamHeadUI:DoGamepadBtnRelease()
    if self.TeamHeadUI.bIsFocusable then
      return
    end
  end
  if InKeyName == UIConst.GamePadKey.SpecialLeft then
    local bOwned = self.bViewLongPressActive or self.bViewLongPressFired
    local bLongPress = self.bViewLongPressFired
    self:StopViewLongPress()
    DebugPrint("[SeasonDeputeView] 抬手：Owned=", bOwned, "LongPress=", bLongPress)
    if not bOwned then
      return
    end
    self:CancelWorldChatLongPress()
    if bLongPress or self:IsRestrictedGamepadFocus() then
      return
    end
    if IsValid(self.Btn_Difficulty) and self.Btn_Difficulty.Trigger then
      self.Btn_Difficulty:Trigger()
    end
    return
  end
  if not bWasDown or self:IsRestrictedGamepadFocus() then
    return
  end
  if InKeyName == UIConst.GamePadKey.SpecialRight then
    if not self:IsSquadGamepadAvailable() then
      return
    end
    if self:IsSquadGamepadOpen() then
      self:CloseSquadGamepad()
    else
      self:OpenSquadGamepad()
    end
    return
  end
  if InKeyName ~= UIConst.GamePadKey.DPadUp then
    return
  end
  local bFired = self.bBagLongPressFired
  self:StopBagLongPress()
  if not bFired and not self:IsSquadGamepadOpen() and self:IsFocusInDeputeList() then
    self:MoveDeputeSelection(-1)
  end
end

function M:HandleGamePadKeyDown(InKeyName)
  if IsValid(self.TeamHeadUI) and self.TeamHeadUI.bIsFocusable then
    if InKeyName == UIConst.GamePadKey.FaceButtonRight then
      self.TeamHeadUI.bIsFocusable = false
      if self:IsSquadGamepadOpen() then
        self.DefaultList.Team_Armory:SetFocus()
      else
        self:FocusDeputeList()
      end
      return true
    end
    return false
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonRight and self:IsSquadSummonTipsOpen() then
    self:CloseSquadSummonTips()
    return true
  end
  if self:IsSquadGamepadOpen() then
    if InKeyName == UIConst.GamePadKey.FaceButtonRight then
      self:CloseSquadGamepad()
      return true
    end
    return false
  end
  if self:IsRestrictedGamepadFocus() then
    if self.bRewardTipOpen then
      return false
    end
    if InKeyName == UIConst.GamePadKey.FaceButtonRight then
      self:OnReturnKeyDown()
    end
    return true
  end
  if InKeyName == UIConst.GamePadKey.DPadDown and self:IsFocusInDeputeList() then
    self:MoveDeputeSelection(1)
    return true
  end
  if self:OnEnterDungeonGamePadDown(InKeyName) then
    return true
  end
  if InKeyName == UIConst.GamePadKey.SpecialLeft then
    if IsValid(self.Btn_Difficulty) and self.Btn_Difficulty.Trigger then
      self:StartViewLongPress()
      DebugPrint("[SeasonDeputeView] 按下：开始 0.5s 长按计时（难度等抬手再判）")
      return true
    end
    return false
  end
  if InKeyName == UIConst.GamePadKey.RightThumb and self.PressedKeys[UIConst.GamePadKey.DPadUp] == true then
    if not self:IsAutoNextRoundUsable() then
      return false
    end
    self:StopBagLongPress()
    self:EnterAutoNextRoundFocus()
    return true
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonRight then
    self:OnReturnKeyDown()
    return true
  end
  return false
end

function M:MoveDeputeSelection(Step)
  local List = self.CommissionList
  if not List or 0 == #List then
    return
  end
  local CurIndex = self.SelectedIndex or 1
  local NextIndex = math.max(1, math.min(#List, CurIndex + Step))
  if NextIndex == CurIndex then
    return
  end
  local Content = self.List_Depute:GetItemAt(NextIndex - 1)
  if not Content then
    return
  end
  self.List_Depute:BP_NavigateToItem(Content)
  if Content.Entry then
    Content.Entry:OnCellClicked()
    Content.Entry:SetFocus()
    return
  end
  local TargetIndex = NextIndex
  
  local function TrySelect(Remaining)
    if not IsValid(self) or Remaining <= 0 then
      return
    end
    local RetryContent = self.List_Depute:GetItemAt(TargetIndex - 1)
    if RetryContent and RetryContent.Entry then
      RetryContent.Entry:OnCellClicked()
      RetryContent.Entry:SetFocus()
      return
    end
    self:AddTimer(0.05, function()
      TrySelect(Remaining - 1)
    end, false, 0, "SeasonDeputeMoveSel")
  end
  
  TrySelect(10)
end

return M
