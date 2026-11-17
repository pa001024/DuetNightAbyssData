require("UnLua")
local RiftHudUtils = require("BluePrints.UI.WBP.DNASeasonRift.RiftHudUtils")
local NewAreaUnLockTimerKey = "RiftHudNewAreaUnLock"
local TaskBarHideTimerKey = "RiftHudHideTaskBar"
local TaskContentWidgetNames = {"Title", "Content"}
local TaskTrackTipWidgetNames = {
  "Panel_Tips",
  "Panel_Tips2"
}
local M = Class({
  "BluePrints.UI.BP_EMDungeonWidget_C"
})

function M:Initialize(Initializer)
  self.FloorId = 0
  self.FloorConf = nil
  self.bFloorInited = false
  self.NewAreaUnLock = nil
  self.MapUnfoldKeyVisibility = nil
  self.MapUnfoldKeyOpacity = nil
end

function M:InitDungeonWidget()
  M.Super.InitDungeonWidget(self)
  self.GameMode = UE4.UGameplayStatics.GetGameMode(self)
  self:AddToBattleMain("Task", "Overlay")
  self:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  if self.In then
    self:PlayAnimation(self.In)
  end
  EventManager:AddEvent(EventID.OnRepRiftFloorId, self, self.OnRepRiftFloorId)
  EventManager:AddEvent(EventID.OnReceiveTask, self, self.OnReceiveDungeonTask)
  self:ApplyTaskBarVisibilityByInfo()
  self:RefreshFloor()
  self:InitNewAreaUnLock()
end

function M:InitNewAreaUnLock()
  if self:TryInitNewAreaUnLock() then
    return
  end
  self:AddTimer(0.1, function()
    if self:TryInitNewAreaUnLock() then
      self:RemoveTimer(NewAreaUnLockTimerKey)
    end
  end, true, 0, NewAreaUnLockTimerKey)
end

function M:TryInitNewAreaUnLock()
  if self.NewAreaUnLock and IsValid(self.NewAreaUnLock) then
    return true
  end
  local UIMgr = UIManager(self)
  local BattleMainUI = UIMgr and UIMgr:GetUIObj("BattleMain")
  if not BattleMainUI or not BattleMainUI.Pos_Season_UnlockArea then
    return false
  end
  local Widget = UIMgr:_CreateWidgetNew("RiftHudNewAreaUnLock")
  if not Widget then
    DebugPrint("Error RiftHudTask:TryInitNewAreaUnLock 创建区域解锁提示失败")
    return false
  end
  self.NewAreaUnLock = Widget
  BattleMainUI.Pos_Season_UnlockArea:ClearChildren()
  BattleMainUI.Pos_Season_UnlockArea:AddChild(Widget)
  BattleMainUI.Pos_Season_UnlockArea:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self:SetMapUnfoldKeyVisible(false)
  DebugPrint("RiftHudTask:TryInitNewAreaUnLock 区域解锁提示已挂载")
  return true
end

function M:SetMapUnfoldKeyVisible(bShow)
  local UIMgr = UIManager(self)
  local BattleMainUI = UIMgr and UIMgr:GetUIObj("BattleMain")
  local BattleMap = BattleMainUI and BattleMainUI.Battle_Map
  local Controller = BattleMap and BattleMap.WS_Controller
  if not Controller then
    return
  end
  if bShow then
    Controller:SetVisibility(self.MapUnfoldKeyVisibility or UIConst.VisibilityOp.SelfHitTestInvisible)
    Controller:SetRenderOpacity(self.MapUnfoldKeyOpacity or 1)
  else
    if self.MapUnfoldKeyVisibility == nil then
      self.MapUnfoldKeyVisibility = Controller:GetVisibility()
      self.MapUnfoldKeyOpacity = Controller:GetRenderOpacity()
    end
    Controller:SetRenderOpacity(0)
    Controller:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  DebugPrint("RiftHudTask:SetMapUnfoldKeyVisible", bShow)
end

function M:OnReceiveDungeonTask(TaskIconPath, TextTitle, TextContent, TextWave)
  local bEmpty = (not TextTitle or "" == TextTitle) and (not TextContent or "" == TextContent)
  if bEmpty then
    self:HideBattleTaskBar()
  else
    self:SetBattleTaskBarVisible(true)
    self:SetTaskBarContainerVisible(true)
  end
end

function M:ApplyTaskBarVisibilityByInfo()
  local GameState = RiftHudUtils.GetGameState(self)
  local Info = GameState and GameState.DungeonUIInfo
  if not Info then
    return
  end
  local bEmpty = (Info.TextTitle == nil or Info.TextTitle == "") and (nil == Info.TextMap or "" == Info.TextMap)
  if bEmpty then
    self:HideBattleTaskBar()
  else
    self:SetBattleTaskBarVisible(true)
    self:SetTaskBarContainerVisible(true)
  end
end

function M:ApplyTaskBarCollapsed()
  local bContentOk = self:SetBattleTaskBarVisible(false)
  local bContainerOk = self:SetTaskBarContainerVisible(false)
  return bContentOk and bContainerOk
end

function M:HideBattleTaskBar()
  if self:ApplyTaskBarCollapsed() then
    return
  end
  self:AddTimer(0.1, function()
    if self:ApplyTaskBarCollapsed() then
      self:RemoveTimer(TaskBarHideTimerKey)
    end
  end, true, 0, TaskBarHideTimerKey)
end

function M:SetTaskBarContainerVisible(bShow)
  local UIMgr = UIManager(self)
  local BattleMainUI = UIMgr and UIMgr:GetUIObj("BattleMain")
  if not BattleMainUI or not BattleMainUI.Pos_TaskBar then
    return false
  end
  BattleMainUI.Pos_TaskBar:SetVisibility(bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  return true
end

function M:SetBattleTaskBarVisible(bShow)
  local UIMgr = UIManager(self)
  local BattleMainUI = UIMgr and UIMgr:GetUIObj("BattleMain")
  if not BattleMainUI then
    return false
  end
  local Vis = bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed
  local TaskBar = BattleMainUI.Pos_TaskBar and BattleMainUI.Pos_TaskBar:GetChildAt(0)
  if TaskBar then
    for _, WidgetName in ipairs(TaskContentWidgetNames) do
      local Widget = TaskBar[WidgetName]
      if not IsValid(Widget) and TaskBar.GetWidgetFromName then
        Widget = TaskBar:GetWidgetFromName(WidgetName)
      end
      if IsValid(Widget) then
        Widget:SetVisibility(Vis)
      end
    end
    if not bShow then
      for _, WidgetName in ipairs(TaskTrackTipWidgetNames) do
        local Widget = TaskBar[WidgetName]
        if IsValid(Widget) then
          Widget:SetVisibility(UIConst.VisibilityOp.Collapsed)
        end
      end
    end
  end
  if BattleMainUI.Btn_Task then
    BattleMainUI.Btn_Task:SetVisibility(Vis)
  end
  DebugPrint("RiftHudTask:SetBattleTaskBarVisible", bShow)
  return true
end

function M:OnRepRiftFloorId(FloorId)
  self:RefreshFloor(FloorId)
  self:ApplyTaskBarVisibilityByInfo()
end

function M:RefreshFloor(FloorId)
  local Id = FloorId or RiftHudUtils.GetFloorId(self)
  if not Id or Id <= 0 then
    DebugPrint("RiftHudTask:RefreshFloor 层 Id 尚未同步，等待 OnRepRiftFloorId")
    return
  end
  if self.bFloorInited and self.FloorId == Id then
    return
  end
  local FloorConf = RiftHudUtils.GetFloorConf(Id)
  if not FloorConf then
    DebugPrint("Error RiftHudTask:RefreshFloor 读表失败 FloorId", Id)
    return
  end
  self.FloorId = Id
  self.FloorConf = FloorConf
  if self.Text_Title then
    self.Text_Title:SetText(RiftHudUtils.BuildFloorTitle(FloorConf))
  end
  local bMaterial = RiftHudUtils.IsMaterialRift(FloorConf)
  if self.WS_Show then
    self.WS_Show:SetActiveWidgetIndex(bMaterial and RiftHudUtils.ShowPage.Material or RiftHudUtils.ShowPage.Ranking)
  end
  if bMaterial then
    self:InitMaterialPanel(FloorConf)
  else
    self:InitRankingPanel(FloorConf)
  end
  self.bFloorInited = true
  DebugPrint("RiftHudTask:RefreshFloor 完成 FloorId", Id, "bMaterial", bMaterial)
end

function M:InitMaterialPanel(FloorConf)
  if not self.Material then
    DebugPrint("Error RiftHudTask:InitMaterialPanel 蓝图缺少内嵌 Material 控件")
    return
  end
  if type(self.Material.InitPanel) ~= "function" then
    DebugPrint("Error RiftHudTask:InitMaterialPanel Material 未绑定 Lua 或缺少 InitPanel")
    return
  end
  self.Material:InitPanel(FloorConf)
end

function M:InitRankingPanel(FloorConf)
  if not self.Ranking then
    DebugPrint("Error RiftHudTask:InitRankingPanel 蓝图缺少内嵌 Ranking 控件")
    return
  end
  if type(self.Ranking.InitPanel) ~= "function" then
    DebugPrint("Error RiftHudTask:InitRankingPanel Ranking 未绑定 Lua 或缺少 InitPanel")
    return
  end
  self.Ranking:InitPanel(FloorConf)
end

function M:Destruct()
  EventManager:RemoveEvent(EventID.OnRepRiftFloorId, self)
  EventManager:RemoveEvent(EventID.OnReceiveTask, self)
  self:SetBattleTaskBarVisible(true)
  self:SetTaskBarContainerVisible(true)
  self:RemoveTimer(NewAreaUnLockTimerKey)
  self:RemoveTimer(TaskBarHideTimerKey)
  if self.NewAreaUnLock and IsValid(self.NewAreaUnLock) then
    self.NewAreaUnLock:RemoveFromParent()
  end
  self.NewAreaUnLock = nil
  self:SetMapUnfoldKeyVisible(true)
  self.MapUnfoldKeyVisibility = nil
  self.MapUnfoldKeyOpacity = nil
  self.bFloorInited = false
  self.FloorConf = nil
end

return M
