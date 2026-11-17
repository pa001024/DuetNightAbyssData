require("UnLua")
local RiftHudUtils = require("BluePrints.UI.WBP.DNASeasonRift.RiftHudUtils")
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C"
})
M._components = {
  "BluePrints.UI.BP_EMUserWidgetUtils_C"
}
M.BarPercentParam = "Percent"

function M:Initialize(Initializer)
  self.BarMat = nil
  self.UnlockState = nil
  self.Percent = 0
end

function M:Construct()
  self:AddDispatcher(EventID.OnRepBattleProgressNum, self, self.Refresh)
  self:AddDispatcher(EventID.OnRepRiftFloorId, self, self.Refresh)
  self:BindGuideEidsDelegate(true)
  self:ApplyRootAlign()
  self:Refresh()
end

function M:BindGuideEidsDelegate(bBind)
  local GameState = RiftHudUtils.GetGameState(self)
  local Delegate = GameState and GameState.OnRepEidsDelegate
  if not Delegate then
    return
  end
  Delegate:Remove(self, self.Refresh)
  if bBind then
    Delegate:Add(self, self.Refresh)
  end
end

function M:ApplyRootAlign()
  local Main = self.Main
  if not IsValid(Main) and self.GetWidgetFromName then
    Main = self:GetWidgetFromName("Main")
  end
  if not IsValid(Main) then
    return
  end
  local MainSlot = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(Main)
  if not MainSlot then
    return
  end
  local Offsets = MainSlot:GetOffsets()
  local Width = Offsets.Right - Offsets.Left
  local Height = Offsets.Bottom - Offsets.Top
  local Anchors = FAnchors()
  Anchors.Minimum = FVector2D(0, 0)
  Anchors.Maximum = FVector2D(0, 0)
  MainSlot:SetAnchors(Anchors)
  MainSlot:SetAlignment(FVector2D(0, 0))
  MainSlot:SetOffsets(FMargin(0, 0, Width, Height))
end

function M:Destruct()
  self:BindGuideEidsDelegate(false)
  self:RemoveAllDispatcher()
  self.BarMat = nil
end

function M:Refresh()
  local GameState = RiftHudUtils.GetGameState(self)
  local FloorId = GameState and GameState.RiftFloorId or 0
  local FloorConf = RiftHudUtils.GetFloorConf(FloorId)
  local State, Percent = RiftHudUtils.GetUnlockAreaProgress(FloorConf, GameState)
  if State ~= self.UnlockState then
    DebugPrint("RiftNewAreaUnLock:Refresh 状态", State, "进度", Percent, "FloorId", FloorId, "DungeonId", GameState and GameState.DungeonId, "RoomScore", GameState and GameState.RiftProgress and GameState.RiftProgress.RoomScore, "TotalScore", GameState and GameState.RiftProgress and GameState.RiftProgress.TotalScore, "有引导点", RiftHudUtils.HasAreaStartGuide(GameState))
  end
  if not State then
    self.UnlockState = nil
    self:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  self.UnlockState = State
  self.Percent = Percent or 0
  self:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  if self.Text_Desc then
    self.Text_Desc:SetText(RiftHudUtils.BuildUnlockAreaText(State, self.Percent))
  end
  self:RefreshBar(self.Percent)
end

function M:RefreshBar(Percent)
  if not self.Bar then
    return
  end
  if not self.BarMat then
    self.BarMat = self.Bar:GetDynamicMaterial()
  end
  if self.BarMat then
    self.BarMat:SetScalarParameterValue(M.BarPercentParam, math.max(0, math.min(1, Percent or 0)))
  end
end

AssembleComponents(M)
return M
