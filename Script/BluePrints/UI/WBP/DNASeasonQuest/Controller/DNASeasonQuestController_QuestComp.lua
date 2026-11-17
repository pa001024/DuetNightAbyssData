local PageJumpUtils = require("Utils.PageJumpUtils")
local Component = {}

function Component:SendGetQuestReward(QuestId, Callback, OnGetItemPageClosed)
  local Avatar = self:GetAvatar()
  local EventId = self:GetModel():GetEventId()
  if not (Avatar and EventId) or not QuestId then
    return
  end
  Avatar:CommonQuestActivityGetReward(function(Ret, Rewards)
    UIUtils.ShowGetItemPageAndOpenBagIfNeeded(nil, nil, nil, Rewards, false, OnGetItemPageClosed)
    if Callback then
      Callback(Ret, Rewards)
    end
  end, EventId, QuestId)
end

function Component:JumpToQuestTarget(QuestId)
  local JumpId = self:GetModel():GetQuestJumpId(QuestId)
  if not JumpId then
    return false
  end
  return PageJumpUtils:JumpToTargetPageByJumpId(JumpId) == true
end

return Component
