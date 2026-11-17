local FDisableNpcPerformanceOptimizationComponent = {}

function FDisableNpcPerformanceOptimizationComponent:New()
  local DisableNpcPerformanceOptimizationComponent = setmetatable({}, {__index = FDisableNpcPerformanceOptimizationComponent})
  return DisableNpcPerformanceOptimizationComponent
end

function FDisableNpcPerformanceOptimizationComponent:Execute()
  local UnitHiddenMgr = USubsystemBlueprintLibrary.GetGameInstanceSubsystem(GWorld.GameInstance, UE4.UUnitHiddenBudgetSubsystem)
  DebugPrint("Talk:关闭Npc优化", UnitHiddenMgr)
  if UnitHiddenMgr then
    UnitHiddenMgr:ShowAllNpcEnable(true)
  end
end

function FDisableNpcPerformanceOptimizationComponent:Resume()
  local UnitHiddenMgr = USubsystemBlueprintLibrary.GetGameInstanceSubsystem(GWorld.GameInstance, UE4.UUnitHiddenBudgetSubsystem)
  DebugPrint("Talk:恢复Npc优化", UnitHiddenMgr)
  if UnitHiddenMgr then
    UnitHiddenMgr:ShowAllNpcEnable(false)
  end
end

return FDisableNpcPerformanceOptimizationComponent
