require("UnLua")
local M = Class("BluePrints.UI.BP_EMDungeonWidget_C")
local StyleToVisibility = {
  EStandard = false,
  ELeftOnly = false,
  EClassic = true,
  EClassicTime = true,
  ELeftOnlyNumber = false
}
local HIDE_TITLE_TEXT_ON_BOSS_BAR = true

function M:InitWidgetUI()
  local BattleMain = UIManager(self):GetUIObj("BattleMain")
  assert(BattleMain, "加载时拿不到BattleMain！")
  BattleMain.Pos_Abyss_CountDown:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  BattleMain.Pos_Abyss_CountDown:AddChildToOverlay(self)
  self.Panel_time:SetVisibility(ESlateVisibility.Collapsed)
  self.GameState = UE4.UGameplayStatics.GetGameState(self)
  self:InitListenEvent()
  self:OnRepBattleProgressInfo(self.GameState.BattleProgressInfo)
  if not self.CurTimerHandle then
    self.CurTimerHandle = Const.BattleProgressTimerHandle
  end
end

function M:InitListenEvent()
  self:AddDispatcher(EventID.OnRepBattleProgressInfo, self, self.OnRepBattleProgressInfo)
end

function M:OnRepBattleProgressInfo(BattleProgressInfo)
  self.IsFlexibleTimer = BattleProgressInfo.IsFlexibleTimer or false
  local StyleName = EBattleProgressStyle:GetNameByValue(BattleProgressInfo.Style)
  local IsActive = StyleToVisibility[StyleName] or false
  self:SetWidgetActive(IsActive)
  local Text = BattleProgressInfo.DisplayText:GetRef(2) or ""
  self.TaskTitle:SetText(GText(Text))
end

function M:SetWidgetActive(IsActive)
  if IsActive then
    self:ShowCountDown()
  else
    self:HideCountDown()
  end
end

function M:IsBossBloodShown()
  local UIMgr = UIManager(self)
  local BossBlood = UIMgr and UIMgr:GetUIObj("BossBlood")
  if not BossBlood then
    return false
  end
  if BossBlood.IsHudBlockVisible then
    return BossBlood:IsHudBlockVisible()
  end
  return BossBlood:GetVisibility() ~= ESlateVisibility.Collapsed
end

function M:RefreshTitleTextVisibility()
  if not HIDE_TITLE_TEXT_ON_BOSS_BAR or not self.TaskTitle then
    return
  end
  if self.bCountDownHidden then
    return
  end
  local Target = self:IsBossBloodShown() and ESlateVisibility.Collapsed or ESlateVisibility.SelfHitTestInvisible
  if self.TaskTitle:GetVisibility() == Target then
    return
  end
  self.TaskTitle:SetVisibility(Target)
  if not self.BattleMain then
    local UIMgr = UIManager(self)
    self.BattleMain = UIMgr and UIMgr:GetUIObj("BattleMain")
  end
  local BattleMain = self.BattleMain
  if BattleMain and BattleMain.RequestAbyssCountDownRelayout then
    BattleMain:RequestAbyssCountDownRelayout()
  end
end

function M:ShowCountDown()
  self.Panel_time:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self.bCountDownHidden = false
  self:RefreshTitleTextVisibility()
  self:AddTimer(0.1, self.UpdateCountDownUI, true, 0, "UpdateCountDown")
  self:PlayAnimation(self.FadeIn)
end

function M:HideCountDown()
  self.bCountDownHidden = true
  self.Panel_time:SetVisibility(ESlateVisibility.Collapsed)
  self:RemoveTimer("UpdateCountDown")
  self:PlayAnimation(self.Out)
end

function M:UpdateCountDownUI()
  self:RefreshTitleTextVisibility()
  local RawDisplayRemainTime = 0
  if self.IsFlexibleTimer then
    RawDisplayRemainTime = CommonUtils.GetFlexibleTimerRemainTime(self.CurTimerHandle)
  else
    RawDisplayRemainTime = CommonUtils.GetClientTimerStructRemainTime(self.CurTimerHandle)
  end
  local DisplayRemainTime = math.floor(RawDisplayRemainTime)
  if DisplayRemainTime < 0 then
    DisplayRemainTime = 0
  end
  if self.LastDisplayRemainTime == DisplayRemainTime then
    return
  end
  self.LastDisplayRemainTime = DisplayRemainTime
  self.TextBlock_LeftTime:SetText(self:GetTimeStr(DisplayRemainTime))
end

return M
