local M = Class()
local WaitTimeTolerance = 0.05

function M:ReceiveStartTest()
  local StorylineUtils = require("StoryCreator.StoryLogic.StorylineUtils")
  local WaitOfTimeNode = StorylineUtils.CreateQuestNode("WaitOfTimeNode")
  local WaitTime = 1
  WaitOfTimeNode.WaitTime = WaitTime
  local StartTime = UE4.UGameplayStatics.GetTimeSeconds(self)
  WaitOfTimeNode:Execute(function()
    local ElapsedTime = UE4.UGameplayStatics.GetTimeSeconds(self) - StartTime
    if ElapsedTime + WaitTimeTolerance < WaitTime then
      self:FinishTest(UE4.EFunctionalTestResult.Failed, string.format("WaitOfTimeNode should wait at least %s seconds, actual: %s", WaitTime, ElapsedTime))
      return
    end
    self:FinishTest(UE4.EFunctionalTestResult.Succeeded, "Test succeeded")
  end)
end

return M
