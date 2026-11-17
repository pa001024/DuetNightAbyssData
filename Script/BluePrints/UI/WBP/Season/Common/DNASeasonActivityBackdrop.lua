local ActivityMainUIName = "ActivityMain"
local M = {}

function M.GetActivityBackdrop(Page)
  if not IsValid(Page) then
    return nil
  end
  local UnderUI = UIManager(Page):GetUnderState()
  if IsValid(UnderUI) and UnderUI.GetUIConfigName and UnderUI:GetUIConfigName() == ActivityMainUIName then
    return UnderUI
  end
  return nil
end

function M.OnPageHide(Page, HideTag)
  if HideTag ~= UIConst.CommonHideTagName.UIStackChange then
    return
  end
  local ActivityEntry = M.GetActivityBackdrop(Page)
  if ActivityEntry then
    ActivityEntry:SetUIVisibilityTag(UIConst.CommonHideTagName.UIStackChange, true)
  end
end

function M.OnPageShow(Page, ShowTag)
  if ShowTag ~= UIConst.CommonHideTagName.UIStackChange then
    return
  end
  if M.GetActivityBackdrop(Page) then
    EventManager:FireEvent(EventID.OnActivityEntryShowVisible)
  end
end

function M.PrepareForReturnToActivity(Page)
  if UIManager(Page):GetCurrentState() ~= Page then
    return
  end
  local ActivityEntry = M.GetActivityBackdrop(Page)
  if ActivityEntry then
    ActivityEntry.bSkipBackgroundRefreshOnSeasonReturn = true
    ActivityEntry:SetUIVisibilityTag(UIConst.CommonHideTagName.UIStackChange, false, UIConst.VisibilityOp.HitTestInvisible)
  end
end

return M
