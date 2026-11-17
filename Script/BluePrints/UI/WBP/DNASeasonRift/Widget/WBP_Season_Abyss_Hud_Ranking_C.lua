require("UnLua")
local UIUtils = require("Utils.UIUtils")
local RiftHudUtils = require("BluePrints.UI.WBP.DNASeasonRift.RiftHudUtils")
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C"
})
M._components = {
  "BluePrints.UI.BP_EMUserWidgetUtils_C"
}
M.TickInterval = 1
M.TickKey = "RiftHudRankTick"

function M:Initialize(Initializer)
  self.FloorConf = nil
  self.ItemData = {}
  self.bTickerRunning = false
end

function M:Construct()
  self:AddDispatcher(EventID.OnRepRiftRankStats, self, self.Refresh)
  self:AddDispatcher(EventID.OnRepRiftFloorId, self, self.Refresh)
  self:AddDispatcher(EventID.OnRepBattleProgressNum, self, self.Refresh)
  if self.Text_Title then
    self.Text_Title:SetText(RiftHudUtils.BuildRankingTitle())
  end
end

function M:Destruct()
  self:RemoveAllDispatcher()
  self:StopTicker()
  self.ItemData = {}
  self.FloorConf = nil
end

function M:InitPanel(FloorConf)
  if not FloorConf then
    DebugPrint("Error RiftRankPanel:InitPanel 层配置为空")
    return
  end
  self.FloorConf = FloorConf
  self:RebuildList()
  self:StartTicker()
  DebugPrint("RiftRankPanel:InitPanel FloorId", FloorConf.FloorID)
end

function M:RebuildList()
  if not self.List_Data then
    DebugPrint("Error RiftRankPanel:RebuildList 蓝图缺少 List_Data")
    return
  end
  self.ItemData = {}
  self.List_Data:ClearListItems()
  local Rows = RiftHudUtils.BuildRankingRows(RiftHudUtils.GetGameState(self))
  for _, Row in ipairs(Rows) do
    local Content = NewObject(UIUtils.GetCommonItemContentClass())
    Content.Index = Row.Index
    Content.Text_Name = Row.Text_Name
    Content.Text_Data = Row.Text_Data
    self.ItemData[Row.Index] = Content
    self.List_Data:AddItem(Content)
  end
  self.List_Data:RequestRefresh()
end

function M:Refresh()
  if not self.FloorConf then
    return
  end
  self:RefreshRows()
end

function M:RefreshRows()
  local Rows = RiftHudUtils.BuildRankingRows(RiftHudUtils.GetGameState(self))
  for _, Row in ipairs(Rows) do
    local Content = self.ItemData[Row.Index]
    if Content then
      Content.Text_Name = Row.Text_Name
      Content.Text_Data = Row.Text_Data
      self:PushItemData(Content)
    end
  end
end

function M:PushItemData(Content)
  if not Content or not self.List_Data then
    return
  end
  local Displayed = self.List_Data:GetDisplayedEntryWidgets()
  local Num = Displayed and Displayed:Length() or 0
  for i = 1, Num do
    local Entry = Displayed[i]
    if Entry and Entry.SetData then
      local EntryContent = Entry.Content or UE4.UUserObjectListEntryLibrary.GetListItemObject(Entry)
      if EntryContent and EntryContent.Index == Content.Index then
        Entry:SetData(Content)
      end
    end
  end
end

function M:StartTicker()
  if self.bTickerRunning or not self.FloorConf then
    return
  end
  self.bTickerRunning = true
  self:AddTimer(M.TickInterval, self.OnTick, true, 0, M.TickKey)
end

function M:StopTicker()
  if not self.bTickerRunning then
    return
  end
  self.bTickerRunning = false
  self:RemoveTimer(M.TickKey)
end

function M:OnTick()
  if not IsValid(self) then
    return
  end
  self:RefreshRows()
end

AssembleComponents(M)
return M
