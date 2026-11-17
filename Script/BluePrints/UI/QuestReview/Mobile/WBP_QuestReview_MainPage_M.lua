local M = Class({
  "BluePrints.UI.QuestReview.Widget.WBP_QuestReview_MainPage_C"
})

function M:Construct()
  if M.Super.Construct then
    M.Super.Construct(self)
  end
end

function M:Destruct()
  if M.Super.Destruct then
    M.Super.Destruct(self)
  end
end

function M:OnLoaded(...)
  if M.Super.OnLoaded then
    M.Super.OnLoaded(self, ...)
  end
end

function M:OnDestroyed()
  if M.Super.OnDestroyed then
    M.Super.OnDestroyed(self)
  end
end

return M
