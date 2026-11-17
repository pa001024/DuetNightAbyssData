local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local M = {}

function M:Open(WorldContext)
  WorldContext = WorldContext or GWorld and GWorld.GameInstance
  if not IsValid(WorldContext) then
    return nil, "InvalidWorldContext"
  end
  local UIManager = WorldContext:GetGameUIManager()
  if not UIManager then
    return nil, "UIManagerUnavailable"
  end
  local Existing = UIManager:GetUIObj(SeasonBagCommon.MainUIName)
  if IsValid(Existing) then
    self.Widget = Existing
    if Existing.bClosing or Existing.IsBeginToClose then
      return nil, "ViewClosing"
    end
    return Existing
  end
  local View
  
  local function OnClosed()
    if View and self.Widget == View then
      self.Widget = nil
    end
  end
  
  View = UIManager:LoadUINew(SeasonBagCommon.MainUIName, {
    TitleName = "赛季背包（GM 测试）",
    OnClose = OnClosed,
    OnDiscard = OnClosed
  })
  if not IsValid(View) then
    ScreenPrint("OpenDNASeasonBag: CreateFailed")
    return nil, "CreateFailed"
  end
  self.Widget = View
  return View
end

function M:Close()
  local View = self.Widget
  if not IsValid(View) then
    self.Widget = nil
    return false
  end
  View:Close()
  return true
end

return M
