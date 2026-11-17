require("UnLua")
local TimeUtils = require("Utils.TimeUtils")
local ReddotManager = require("BluePrints.UI.Reddot.ReddotManager")
local DNASeasonQuestController = require("BluePrints.UI.WBP.DNASeasonQuest.Controller.DNASeasonQuestController")
local DNASeasonTopLevelController = require("BluePrints.UI.WBP.DNASeasonTopLevel.Controller.DNASeasonTopLevelController")
local DNASeasonUtils = require("Utils.DNASeasonUtils")
local ConditionUtils = require("BluePrints.Common.ConditionUtils")
local QuestReddotNode = "DNASeasonQuestEntry"
local NestBossUnlockConditionId = 30001
local SeasonEntranceIconClickSound = "event:/ui/activity/1_8_season_icon_click"
local SeasonEntranceMidClickSound = "event:/ui/activity/1_8_season_mid_click"
local TalentReddotNode = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelCommon").ActivationReddotNode

local function BuildSeasonEquipFilterUpdates(SelectedItems, ItemDatas)
  local Updates = {}
  for DimensionIndex, Dimension in ipairs(ItemDatas) do
    local Field = Dimension.SelectionField[1]
    if "Rarity" == Field then
      Field = "RarityId"
    end
    local Selection = SelectedItems[DimensionIndex]
    local SelectedIndex = Selection and Selection[1]
    Updates[Field] = SelectedIndex and tonumber(Dimension.SelectionDatas[SelectedIndex]) or 0
  end
  return Updates
end

local function ToUnixSeconds(TimeValue)
  if type(TimeValue) == "table" and type(TimeValue.GetTime) == "function" then
    return TimeValue.GetTime()
  end
  if type(TimeValue) == "number" then
    return TimeValue
  end
  return nil
end

local function FindActiveSeasonRow(Now)
  local SeasonTable = DataMgr.DNASeasonMain
  if type(SeasonTable) ~= "table" then
    return nil
  end
  local SeasonId, SeasonRow
  for Id, Row in pairs(SeasonTable) do
    if type(Id) == "number" and type(Row) == "table" then
      local StartUnix = ToUnixSeconds(Row.StartTime)
      local EndUnix = ToUnixSeconds(Row.EndTime)
      if StartUnix and EndUnix and Now >= StartUnix and Now < EndUnix and (nil == SeasonId or Id < SeasonId) then
        SeasonId = Id
        SeasonRow = Row
      end
    end
  end
  return SeasonRow
end

local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C",
  "BluePrints.UI.BP_EMUserWidgetUtils_C"
})
M._components = {
  "BluePrints.UI.WBP.Season.Widget.WBP_Season_Main_C_GamepadComp"
}

function M:Initialize(Initializer)
  self.CurActivityId = nil
  self.ParentTabId = nil
  self.AllActivityId = nil
  self.ParentWidget = nil
  self.bInSeason = false
  self.bEntranceBound = false
  self.bProgressTicking = false
  self.bQuestReddotListening = false
  self.bQuestPhaseListening = false
  self.bBagReddotListening = false
  self.bTalentReddotListening = false
  self.bTopTalentListening = false
  self.bGamepadInSeasonPage = false
  self.LastGamepadFocusButton = nil
  self.bPageOutPlaying = false
  self.bRemovePageAfterOut = false
  self.bNestBossUnlocked = false
  self.bBossEntranceLockApplied = false
end

function M:InitPage(ActivityId, ParentTabId, AllActivityId, ParentWidget)
  self.CurActivityId = ActivityId
  self.ParentTabId = ParentTabId
  self.AllActivityId = AllActivityId
  self.ParentWidget = ParentWidget
  self:BindEntrances()
  self:SetEntranceNames()
  self:ListenBagEntranceReddot()
  self:InitEntranceReddots()
  self:RefreshQuestEntrancePhase()
  self:LimitLeftEntranceNavigation()
  self:InitLeftEntranceCursor()
  self:LimitRightEntranceNavigation()
  self:InitRightEntranceKeys()
  if IsValid(self.Title) and self.Title.ApplyEventInfo then
    self.Title:ApplyEventInfo(ActivityId)
  end
  self:RefreshProgress()
  self:ListenTopTalentLevel()
  self:RefreshTopTalentLevel()
  self:RefreshBossEntranceLock()
  self:ApplyShopJump()
  self:InitSeasonFilterText()
  self:RefreshSeasonFilterIcon()
end

function M:RefreshProgress()
  local Now = TimeUtils.NowTime()
  local SeasonRow = FindActiveSeasonRow(Now)
  self.bInSeason = nil ~= SeasonRow
  if not self.bInSeason then
    self:StopProgressTimer()
    self:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  local EventEndUnix
  local EventRow = DataMgr.EventMain[self.CurActivityId]
  if type(EventRow) == "table" then
    EventEndUnix = ToUnixSeconds(EventRow.EventEndTime)
  end
  local bEventEnded = nil ~= EventEndUnix and Now >= EventEndUnix
  if IsValid(self.Title) and self.Title.ApplyActivityTime then
    self.Title:ApplyActivityTime(EventEndUnix, bEventEnded)
  end
  self:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self:EnsureProgressTimer()
end

function M:RefreshTopTalentLevel()
  if not IsValid(self.Level) or not self.Level.SetLevelInfo then
    return
  end
  local Avatar = GWorld:GetAvatar()
  local Season = Avatar and Avatar.DNASeason
  local Stage = Season and Season.TopStage
  local Level = Season and Season.TopLevel
  local SeasonId = Avatar and Avatar.DNASeasonSeasonId
  local SeasonRows = type(SeasonId) == "number" and DataMgr and DataMgr.TopLevel and DataMgr.TopLevel[SeasonId]
  local StageRows = type(Stage) == "number" and SeasonRows and SeasonRows[Stage]
  local LevelRow = type(Level) == "number" and StageRows and StageRows[Level]
  local StageIndex = type(LevelRow) == "table" and LevelRow.TopStage == Stage and LevelRow.TopStage or nil
  self.Level:SetLevelInfo((1 == StageIndex or 2 == StageIndex or 3 == StageIndex) and {StyleIndex = StageIndex, Level = Level} or nil)
end

function M:ListenTopTalentLevel()
  if self.bTopTalentListening then
    return
  end
  self.bTopTalentListening = true
  DNASeasonTopLevelController:RegisterEvent(self)
end

function M:UnlistenTopTalentLevel()
  if not self.bTopTalentListening then
    return
  end
  DNASeasonTopLevelController:UnRegisterEvent(self)
  self.bTopTalentListening = false
end

function M:NotifyOnDataChanged(Reason, DataRevision)
  if not IsValid(self) then
    return
  end
  self:RefreshTopTalentLevel()
end

function M:EnsureProgressTimer()
  if self.bProgressTicking then
    return
  end
  self.bProgressTicking = true
  self:AddTimer(1, function()
    if not IsValid(self) then
      return
    end
    self:RefreshProgress()
  end, true, 0, "SeasonProgress", true)
end

function M:StopProgressTimer()
  self:RemoveTimer("SeasonProgress")
  self.bProgressTicking = false
end

function M:ShowPage(IsNeedPlayInAnim)
  self:StopPageOut()
  self:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self:RefreshProgress()
  self:RefreshTopTalentLevel()
  self:RefreshQuestEntrancePhase()
  self:RefreshBossEntranceLock()
  if IsNeedPlayInAnim and self.bInSeason then
    self:PlayFadeIn()
  end
end

function M:HidePage(IsNeedPlayOutAnim)
  self.bGamepadInSeasonPage = false
  self:StopProgressTimer()
  if self.bPageOutPlaying then
    return
  end
  self:PlayFadeOut(false)
end

function M:PlayFadeIn()
  self:StopPageOut()
  if self.In then
    self:PlayAnimation(self.In)
  end
  self:PlayTitleIn()
end

function M:PlayFadeOut(IsRemoveFromParent)
  if self.bPageOutPlaying then
    return
  end
  self:StopPageIn()
  if not self.Out then
    if IsRemoveFromParent then
      self:RemoveFromParent()
    else
      self:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    return
  end
  self.bPageOutPlaying = true
  self.bRemovePageAfterOut = true == IsRemoveFromParent
  self:UnbindAllFromAnimationFinished(self.Out)
  self:BindToAnimationFinished(self.Out, {
    self,
    self.OnPageOutFinished
  })
  self:PlayAnimation(self.Out)
end

function M:StopPageIn()
  if self.In and self:IsAnimationPlaying(self.In) then
    self:StopAnimation(self.In)
  end
  if IsValid(self.Title) and self.Title.In and self.Title:IsAnimationPlaying(self.Title.In) then
    self.Title:StopAnimation(self.Title.In)
  end
end

function M:StopPageOut()
  if self.Out then
    self:UnbindAllFromAnimationFinished(self.Out)
    if self:IsAnimationPlaying(self.Out) then
      self:StopAnimation(self.Out)
    end
  end
  self.bPageOutPlaying = false
  self.bRemovePageAfterOut = false
end

function M:PlayTitleIn()
  if IsValid(self.Title) and self.Title.In then
    self.Title:PlayAnimation(self.Title.In)
  end
end

function M:OnPageOutFinished()
  if not IsValid(self) then
    return
  end
  local bRemove = self.bRemovePageAfterOut
  self.bPageOutPlaying = false
  self.bRemovePageAfterOut = false
  if self.Out then
    self:UnbindAllFromAnimationFinished(self.Out)
  end
  if bRemove then
    self:RemoveFromParent()
    return
  end
  self:SetVisibility(UIConst.VisibilityOp.Collapsed)
end

function M:UpdatePage(OperateSrc)
  self:RefreshProgress()
  self:RefreshTopTalentLevel()
  self:RefreshQuestEntrancePhase()
  self:ShowEntranceReddot(self.Entrance_Bag, DNASeasonUtils.IsTempBackpackHasItem())
  self:RefreshSeasonFilterIcon()
end

function M:GetPageConfigData()
  return {}
end

function M:ApplyShopJump()
  if IsValid(self.WS) then
    self.WS:SetActiveWidgetIndex(0)
  end
  if IsValid(self.Group_BtnTask) then
    self.Group_BtnTask:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if IsValid(self.Group_BtnBuy) then
    self.Group_BtnBuy:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if IsValid(self.Btn_Reward) then
    self.Btn_Reward:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  local PageConfigData = DataMgr.EventPortal[self.CurActivityId]
  local EventShop = PageConfigData and PageConfigData.EventShop
  local bShowShop = nil ~= EventShop and "" ~= EventShop
  if not IsValid(self.Btn_Confirm) then
    return
  end
  self.Btn_Confirm:UnBindEventOnClickedByObj(self)
  if not bShowShop then
    self.Btn_Confirm:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  self.Btn_Confirm:SetText(GText("UI_DNASeasonActivity_Shop"))
  self.Btn_Confirm:SetGamePadImg(UIConst.GamePadImgKey.FaceButtonLeft)
  self.Btn_Confirm:TryOverrideSoundFunc(function()
    AudioManager(self):PlayUISound(self, "event:/ui/activity/shop_small_btn_click", nil, nil)
  end)
  self.Btn_Confirm:SetVisibility(UIConst.VisibilityOp.Visible)
  self.Btn_Confirm:BindEventOnClicked(self, self.GoToShopClick)
end

function M:GoToShopClick()
  if self.ParentWidget and type(self.ParentWidget.CheckIsInCloseSelfState) == "function" and self.ParentWidget:CheckIsInCloseSelfState() then
    return
  end
  local PageConfigData = DataMgr.EventPortal[self.CurActivityId]
  if not PageConfigData or not PageConfigData.EventShop then
    return
  end
  PageJumpUtils:JumpToTargetPageByJumpId(PageConfigData.EventShop)
end

function M:UnbindShopJump()
  if IsValid(self.Btn_Confirm) then
    self.Btn_Confirm:UnBindEventOnClickedByObj(self)
  end
end

function M:SetEntranceNames()
  self:SetEntranceName(self.Entrance_Quest, "UI_DNASeasonQuest_Title")
  self:SetEntranceName(self.Entrance_Talent, "UI_Season_Talent_Title")
  self:SetEntranceName(self.Entrance_Bag, "UI_Season_Bag_Title")
  self:SetEntranceName(self.Entrance_Depute, "UI_Season_Depute_Title")
  self:SetEntranceName(self.Entrance_Boss, "UI_NestBoss_Title")
  self:SetEntranceName(self.Entrance_Abyss, "UI_SeasonAbyss_Title")
  self:SetEntranceRecommend(self.Entrance_Abyss, "UI_Server_Recommend")
  self:SetEntranceRecommend(self.Entrance_Depute, nil)
  self:SetEntranceRecommend(self.Entrance_Boss, nil)
end

function M:SetEntranceName(Entrance, TextMapId)
  if not IsValid(Entrance) or not IsValid(Entrance.Text_Name) then
    return
  end
  Entrance.Text_Name:SetText(GText(TextMapId))
end

function M:SetEntranceRecommend(Entrance, TextMapId)
  if not IsValid(Entrance) or not IsValid(Entrance.Panel_Recommend) then
    return
  end
  if not TextMapId or "" == TextMapId then
    Entrance.Panel_Recommend:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  if IsValid(Entrance.Text_Recommend) then
    Entrance.Text_Recommend:SetText(GText(TextMapId))
  end
  Entrance.Panel_Recommend:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
end

function M:RefreshQuestEntrancePhase()
  self:ListenQuestPhase()
  if not IsValid(self.Text_Phase) then
    return
  end
  DNASeasonQuestController:Init()
  local Model = DNASeasonQuestController:GetModel()
  local PhaseId = Model and Model:GetDefaultPhaseId()
  local PhaseTable = DataMgr.CommonQuestPhase
  local PhaseConfig = PhaseTable and PhaseId and PhaseTable[PhaseId]
  local PhaseIndex = PhaseConfig and PhaseConfig.Index
  if type(PhaseIndex) ~= "number" then
    self.Text_Phase:SetText("")
    return
  end
  self.Text_Phase:SetText(tostring(PhaseIndex))
end

function M:ListenQuestPhase()
  if self.bQuestPhaseListening then
    return
  end
  self.bQuestPhaseListening = true
  DNASeasonQuestController:RegisterEvent(self)
end

function M:UnlistenQuestPhase()
  if not self.bQuestPhaseListening then
    return
  end
  DNASeasonQuestController:UnRegisterEvent(self)
  self.bQuestPhaseListening = false
end

function M:NotifyOnPhaseUnlockChanged()
  if not IsValid(self) then
    return
  end
  self:RefreshQuestEntrancePhase()
end

function M:InitEntranceReddots()
  self:ShowEntranceReddot(self.Entrance_Quest, false)
  self:ShowEntranceReddot(self.Entrance_Talent, false)
  self:ShowEntranceReddot(self.Entrance_Depute, false)
  self:ShowEntranceReddot(self.Entrance_Boss, false)
  self:ShowEntranceReddot(self.Entrance_Abyss, false)
  self:ShowEntranceReddot(self.Entrance_Bag, DNASeasonUtils.IsTempBackpackHasItem())
  self:ListenQuestReddot()
  self:ListenTalentReddot()
end

function M:ListenBagEntranceReddot()
  if self.bBagReddotListening then
    return
  end
  self.bBagReddotListening = true
  self:AddDispatcher(EventID.UnLoadUI, self, self.OnBagEntranceSystemUIUnLoad)
end

function M:UnlistenBagEntranceReddot()
  if not self.bBagReddotListening then
    return
  end
  self:RemoveDispatcher(EventID.UnLoadUI)
  self.bBagReddotListening = false
end

function M:OnBagEntranceSystemUIUnLoad(UIName)
  if "DNASeasonBag" ~= UIName then
    return
  end
  self:ShowEntranceReddot(self.Entrance_Bag, DNASeasonUtils.IsTempBackpackHasItem())
end

function M:ShowEntranceReddot(Entrance, bShow)
  if not IsValid(Entrance) or not Entrance.EMShowReddot then
    return
  end
  Entrance:EMShowReddot(true == bShow, EReddotType.Normal)
end

function M:ListenTalentReddot()
  if self.bTalentReddotListening then
    return
  end
  DNASeasonTopLevelController:RefreshEntryReddots()
  if not ReddotManager.GetTreeNode(TalentReddotNode) then
    return
  end
  self.bTalentReddotListening = true
  ReddotManager.AddListenerEx(TalentReddotNode, self, self.OnTalentReddotChanged)
end

function M:UnlistenTalentReddot()
  if not self.bTalentReddotListening then
    return
  end
  ReddotManager.RemoveListener(TalentReddotNode, self)
  self.bTalentReddotListening = false
end

function M:OnTalentReddotChanged(Count)
  if not IsValid(self) then
    return
  end
  self:ShowEntranceReddot(self.Entrance_Talent, type(Count) == "number" and Count > 0)
end

function M:ListenQuestReddot()
  if self.bQuestReddotListening then
    return
  end
  DNASeasonQuestController:RefreshEntryReddots()
  if not ReddotManager.GetTreeNode(QuestReddotNode) then
    return
  end
  self.bQuestReddotListening = true
  ReddotManager.AddListenerEx(QuestReddotNode, self, self.OnQuestReddotChanged)
end

function M:UnlistenQuestReddot()
  if not self.bQuestReddotListening then
    return
  end
  ReddotManager.RemoveListener(QuestReddotNode, self)
  self.bQuestReddotListening = false
end

function M:OnQuestReddotChanged(Count, RdType, RdName)
  if not IsValid(self) then
    return
  end
  self:ShowEntranceReddot(self.Entrance_Quest, type(Count) == "number" and Count > 0)
end

function M:BindEntrances()
  if self.bEntranceBound then
    return
  end
  self.bEntranceBound = true
  self:BindEntrance(self.Entrance_Quest, self.OnClickQuest)
  self:BindEntrance(self.Entrance_Talent, self.OnClickTalent)
  self:BindEntrance(self.Entrance_Bag, self.OnClickBag)
  self:BindEntrance(self.Entrance_Depute, self.OnClickDepute)
  self:BindEntrance(self.Entrance_Boss, self.OnClickBoss)
  self:BindEntrance(self.Entrance_Abyss, self.OnClickAbyss)
end

function M:BindEntrance(Entrance, ClickFunc)
  if not IsValid(Entrance) or not IsValid(Entrance.Btn_Click) then
    return
  end
  Entrance.Btn_Click.OnClicked:Add(self, ClickFunc)
end

function M:UnbindEntrances()
  self:UnbindEntrance(self.Entrance_Quest, self.OnClickQuest)
  self:UnbindEntrance(self.Entrance_Talent, self.OnClickTalent)
  self:UnbindEntrance(self.Entrance_Bag, self.OnClickBag)
  self:UnbindEntrance(self.Entrance_Depute, self.OnClickDepute)
  self:UnbindEntrance(self.Entrance_Boss, self.OnClickBoss)
  self:UnbindEntrance(self.Entrance_Abyss, self.OnClickAbyss)
  self.bEntranceBound = false
end

function M:UnbindEntrance(Entrance, ClickFunc)
  if not IsValid(Entrance) or not IsValid(Entrance.Btn_Click) then
    return
  end
  Entrance.Btn_Click.OnClicked:Remove(self, ClickFunc)
end

function M:PlayEntranceClickSound(Entrance, EventPath)
  if not (IsValid(self) and EventPath) or "" == EventPath then
    return
  end
  local SoundObject = self
  if IsValid(Entrance) and IsValid(Entrance.Btn_Click) then
    SoundObject = Entrance.Btn_Click
  end
  AudioManager(self):PlayUISound(SoundObject, EventPath, nil, nil)
end

function M:OnClickQuest()
  if not IsValid(self) then
    return
  end
  self:PlayEntranceClickSound(self.Entrance_Quest, SeasonEntranceMidClickSound)
  self:OpenEntrance("DNASeasonQuest")
end

function M:OnClickTalent()
  if not IsValid(self) then
    return
  end
  self:PlayEntranceClickSound(self.Entrance_Talent, SeasonEntranceMidClickSound)
  self:OpenEntrance("DNASeasonTopLevel")
end

function M:OnClickBag()
  if not IsValid(self) then
    return
  end
  self:PlayEntranceClickSound(self.Entrance_Bag, SeasonEntranceMidClickSound)
  if not self:CanOpenEntrance() then
    return
  end
  self:RememberGamepadFocusTarget()
  local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
  local BagView, Reason = SeasonBagController:OpenBag({}, self)
  if not BagView then
    DebugPrint("[SeasonMain] 打开赛季背包失败:", Reason)
    return
  end
  self:ShowActivityEntryForQuest(BagView)
end

function M:OnClickDepute()
  if not IsValid(self) then
    return
  end
  self:PlayEntranceClickSound(self.Entrance_Depute, SeasonEntranceIconClickSound)
  self:OpenEntrance("DNASeasonDepute")
end

function M:RefreshBossEntranceLock()
  local Avatar = GWorld:GetAvatar()
  local bUnlocked = ConditionUtils.CheckCondition(Avatar, NestBossUnlockConditionId)
  local Entrance = self.Entrance_Boss
  if not IsValid(Entrance) or not IsValid(Entrance.Btn_Click) then
    return bUnlocked
  end
  if self.bBossEntranceLockApplied and self.bNestBossUnlocked == bUnlocked then
    return bUnlocked
  end
  self.bNestBossUnlocked = bUnlocked
  self.bBossEntranceLockApplied = true
  Entrance.Btn_Click:SetForbidden(not bUnlocked)
  if not bUnlocked and Entrance.Lock then
    Entrance:PlayAnimation(Entrance.Lock)
  end
  return bUnlocked
end

function M:OnClickBoss()
  if not IsValid(self) then
    return
  end
  self:PlayEntranceClickSound(self.Entrance_Boss, SeasonEntranceIconClickSound)
  local bUnlocked = self:RefreshBossEntranceLock()
  if bUnlocked then
    self:OpenEntrance("NestBossPage")
    return
  end
  local Avatar = GWorld:GetAvatar()
  ConditionUtils.CheckCondition(Avatar, NestBossUnlockConditionId, true)
end

function M:OnClickAbyss()
  if not IsValid(self) then
    return
  end
  self:PlayEntranceClickSound(self.Entrance_Abyss, SeasonEntranceIconClickSound)
  self:OpenEntrance("SeasonAbyss")
end

function M:CanOpenEntrance()
  local Parent = self.ParentWidget
  if Parent and type(Parent.CheckIsInCloseSelfState) == "function" and Parent:CheckIsInCloseSelfState() then
    return false
  end
  return true
end

function M:OpenEntrance(UIName)
  if not self:CanOpenEntrance() then
    return
  end
  self:RememberGamepadFocusTarget()
  local Page = UIManager(self):LoadUINew(UIName)
  if not IsValid(Page) then
    return
  end
  if "DNASeasonQuest" == UIName then
    self:ShowActivityEntryForQuest(Page)
  end
end

function M:ShowActivityEntryForQuest(Page)
  if not IsValid(Page) then
    return
  end
  local UnderUI = UIManager(Page):GetUnderState()
  if not (IsValid(UnderUI) and UnderUI.GetUIConfigName) or UnderUI:GetUIConfigName() ~= "ActivityMain" then
    return
  end
  EventManager:FireEvent(EventID.OnActivityEntryShowVisible)
end

function M:LimitLeftEntranceNavigation()
  local Entrances = {
    self.Entrance_Abyss,
    self.Entrance_Depute,
    self.Entrance_Boss
  }
  local Buttons = {}
  local Index = 1
  while Entrances[Index] do
    local Entrance = Entrances[Index]
    if IsValid(Entrance) and IsValid(Entrance.Btn_Click) then
      Buttons[#Buttons + 1] = Entrance.Btn_Click
    end
    Index = Index + 1
  end
  Index = 1
  while Buttons[Index] do
    local Button = Buttons[Index]
    Button:SetNavigationRuleBase(UE4.EUINavigation.Left, UE4.EUINavigationRule.Stop)
    Button:SetNavigationRuleBase(UE4.EUINavigation.Right, UE4.EUINavigationRule.Stop)
    if Buttons[Index - 1] then
      Button:SetNavigationRuleExplicit(UE4.EUINavigation.Up, Buttons[Index - 1])
    else
      Button:SetNavigationRuleBase(UE4.EUINavigation.Up, UE4.EUINavigationRule.Stop)
    end
    if Buttons[Index + 1] then
      Button:SetNavigationRuleExplicit(UE4.EUINavigation.Down, Buttons[Index + 1])
    else
      Button:SetNavigationRuleBase(UE4.EUINavigation.Down, UE4.EUINavigationRule.Stop)
    end
    Index = Index + 1
  end
end

function M:GetSiftActive(Filter)
  if not Filter then
    local Avatar = GWorld:GetAvatar()
    local Season = Avatar and Avatar.DNASeason
    local ItemModule = Season and Season.DNASeasonItemModule
    Filter = ItemModule and ItemModule.EquipFilter
  end
  return nil ~= Filter and ((Filter.RarityId or 0) > 0 or (Filter.AncientAffixCount or 0) > 0 or (Filter.EquipPower or 0) > 0)
end

function M:GetSiftTextMapKey()
  return "DNASeasonEquip_Filter_Entry"
end

function M:GetSeasonFilterResourceBar()
  local Parent = self.ParentWidget
  if not (IsValid(self) and IsValid(Parent)) or Parent.CurActivityId ~= self.CurActivityId then
    return nil
  end
  local TopTab = Parent.Activity_Tab
  local ResourceBar = IsValid(TopTab) and TopTab.WBP_Com_Tab_ResourceBar
  return IsValid(ResourceBar) and ResourceBar or nil
end

function M:InitSeasonFilterText()
  local ResourceBar = self:GetSeasonFilterResourceBar()
  if ResourceBar then
    ResourceBar:SetSiftText(self:GetSiftTextMapKey())
  end
end

function M:RefreshSeasonFilterIcon(Filter)
  local ResourceBar = self:GetSeasonFilterResourceBar()
  if ResourceBar then
    ResourceBar:SetSiftActive(self:GetSiftActive(Filter))
  end
end

function M:OnFilterButtonClicked()
  local Model = DataMgr.SiftModel[DataMgr.DNASeasonGlobalConstant.DNASeasonSiftId.ConstantValue]
  if not Model or not Model.SubId then
    return
  end
  local ItemDatas = {}
  for _, DimensionId in ipairs(Model.SubId) do
    local Dimension = DataMgr.SiftDimens[DimensionId]
    if not Dimension then
      return
    end
    ItemDatas[#ItemDatas + 1] = Dimension
  end
  UIManager(self):ShowCommonPopupUI(100129, {
    ParentWidget = self,
    SingleSelect = true,
    ItemDatas = ItemDatas,
    DontCloseWhenLeftBtnClicked = true,
    LeftGamepadImg = UIConst.GamePadImgKey.FaceButtonTop,
    RightGamepadImg = UIConst.GamePadImgKey.FaceButtonLeft,
    ReselectionCallback = function(SiftBox)
      local Avatar = GWorld:GetAvatar()
      local Filter = Avatar.DNASeason.DNASeasonItemModule.EquipFilter
      local SelectedItems = {}
      local FilterMap = {
        Rarity = "RarityId",
        AncientAffixCount = "AncientAffixCount",
        EquipPower = "EquipPower"
      }
      for DimensionIndex, Dimension in ipairs(ItemDatas) do
        local SavedValue = Filter[FilterMap[Dimension.SelectionField[1]]]
        if 0 ~= SavedValue then
          for SelectionIndex, Value in ipairs(Dimension.SelectionDatas) do
            if tonumber(Value) == SavedValue then
              SelectedItems[DimensionIndex] = {SelectionIndex}
              break
            end
          end
        end
      end
      SiftBox:Reselection(SelectedItems)
    end,
    OnConfirmCallback = function(ItemUI, DialogObj, SelectedItems, Datas)
      self:OnSeasonFilterConfirmed(SelectedItems, Datas)
    end
  }, self)
end

function M:OnSeasonFilterConfirmed(SelectedItems, ItemDatas)
  local Updates = BuildSeasonEquipFilterUpdates(SelectedItems, ItemDatas)
  local Avatar = GWorld:GetAvatar()
  if not Avatar or type(Avatar.DNASeasonSetEquipFilter) ~= "function" then
    return
  end
  Avatar:DNASeasonSetEquipFilter(function(Ret)
    if ErrorCode:Check(Ret) and IsValid(self) then
      self:RefreshSeasonFilterIcon(Updates)
      UIManager(self):ShowUITip(UIConst.Tip_CommonToast, GText("UI_DNASeasonEquip_FilterToast"))
    end
  end, Updates)
end

function M:Destruct()
  self:UnbindShopJump()
  self:StopPageOut()
  self:CleanTimer()
  self:UnbindEntrances()
  self:UnlistenQuestReddot()
  self:UnlistenQuestPhase()
  self:UnlistenBagEntranceReddot()
  self:UnlistenTalentReddot()
  self:UnlistenTopTalentLevel()
  self.CurActivityId = nil
  self.ParentTabId = nil
  self.AllActivityId = nil
  self.ParentWidget = nil
  self.bInSeason = false
  self.bEntranceBound = false
  self.bProgressTicking = false
  self.bTopTalentListening = false
  self.bGamepadInSeasonPage = false
  self.LastGamepadFocusButton = nil
  self.bPageOutPlaying = false
  self.bRemovePageAfterOut = false
  self.bNestBossUnlocked = false
  self.bBossEntranceLockApplied = false
end

AssembleComponents(M)
return M
