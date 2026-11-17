local M = Class("BluePrints.Story.Talk.Object.BP_TalkSequencerObject_C")

function M:SetUpLua(TalkTask)
  assert(nil ~= TalkTask, "TalkSequencerProxy: TalkSequencerRuntimeProxy Setup Failed, TalkTask is nil")
  self.TalkTask = TalkTask
  local TalkTaskData = TalkTask.TalkTaskData
  self:SetQuestChainId(TalkTaskData.BGMQuestChainId or TalkTaskData.QuestChainId or 0)
  self:InitAfterSetupLua()
end

function M:RealShowMediaUI_Lua(bShow)
  DebugPrint("TalkSequencerProxy:RealShowMediaUI_Lua", bShow)
  local TalkTask = self.TalkTask
  if TalkTask and TalkTask.OnSequenceShowVideoUI then
    TalkTask:OnSequenceShowVideoUI(bShow)
  end
end

return M
