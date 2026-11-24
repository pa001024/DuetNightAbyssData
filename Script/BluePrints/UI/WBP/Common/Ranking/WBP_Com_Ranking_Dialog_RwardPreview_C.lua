require("UnLua")
local TimeUtils = require("Utils.TimeUtils")

local function FormatRewardTime(Timestamp)
  if not Timestamp then
    return nil
  end
  if type(Timestamp) == "table" and Timestamp.GetTime then
    Timestamp = Timestamp:GetTime()
  end
  if type(Timestamp) ~= "number" then
    return nil
  end
  local Date = TimeUtils.TimestampToDataObj(Timestamp)
  if not Date then
    return nil
  end
  local DateStr = GDate("Date_MD", {
    Year = Date.year,
    Month = Date.month,
    Day = Date.day
  })
  if not DateStr then
    return nil
  end
  local Hour, Minute, Second = Date.hour or 0, Date.minute or 0, Date.second or 0
  if 23 == Hour and 59 == Minute and 59 == Second then
    Hour, Minute, Second = 24, 0, 0
  end
  return string.format("%s %02d:%02d:%02d", DateStr, Hour, Minute, Second)
end

local M = Class("BluePrints.UI.UI_PC.Common.Common_Dialog.Common_Dialog_ContentBase")

function M:OnLoaded(...)
  self:Init((...) or {})
end

function M:InitContent(Params, PopupData, Owner)
  M.Super.InitContent(self, Params, PopupData, Owner)
  Params = Params or {}
  PopupData = PopupData or {}
  local ContentParams = {}
  for Key, Value in pairs(Params) do
    ContentParams[Key] = Value
  end
  ContentParams.DescText = Params.DescText or Params.ShortText or PopupData.PopoverText
  if Params.ShortTextParams and not Params.DescText and ContentParams.DescText then
    ContentParams.DescText = string.format(GText(ContentParams.DescText), table.unpack(Params.ShortTextParams))
    ContentParams.bDescIsRaw = true
  end
  local Tips = Params.Tips or PopupData.Tip
  ContentParams.TimeText = Params.TimeText or Tips and Tips[1]
  self:Init(ContentParams)
end

function M:Init(Params)
  Params = Params or {}
  self.Params = Params
  if self.Text_Desc then
    local Desc = Params.DescText
    if Desc and "" ~= Desc then
      if not Params.bDescIsRaw then
        Desc = GText(Desc)
      end
      self.Text_Desc:SetText(Desc)
      self.Text_Desc:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    else
      self.Text_Desc:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
  end
  if self.List_Reward then
    self.List_Reward:ClearListItems()
    for _, Item in ipairs(Params.RewardItems or {}) do
      if Item then
        self.List_Reward:AddItem(Item)
      end
    end
  end
  local bTipShown = false
  if self.Time then
    local TipText = Params.TipText or Params.TimeText
    if TipText and "" ~= TipText and not Params.bTipIsRaw then
      TipText = GText(TipText)
    end
    local TimeStr = FormatRewardTime(Params.EndTime)
    if not Params.EndTime and Params.PeriodEndedText and self.Time.Text_TimeTitle and self.Time.Text_TimeDesc then
      self.Time.Text_TimeTitle:SetText("")
      self.Time.Text_TimeDesc:SetText(Params.PeriodEndedText)
      bTipShown = true
    elseif TipText and "" ~= TipText then
      if TimeStr and self.Time.Text_TimeTitle and self.Time.Text_TimeDesc then
        self.Time.Text_TimeTitle:SetText(TimeStr)
        self.Time.Text_TimeDesc:SetText(TipText)
        bTipShown = true
      elseif self.Time.SetTimeText and TimeStr then
        self.Time:SetTimeText(TimeStr, nil)
        bTipShown = true
      end
    end
  end
  if self.Panel_Tip then
    self.Panel_Tip:SetVisibility(bTipShown and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
end

function M:HandleDialogFocused()
  return self.List_Reward
end

function M:InitGamepadView()
  self:FocusDefault()
end

function M:FocusDefault()
  local List = self.List_Reward
  if not IsValid(List) then
    return
  end
  
  local function EnsureEntryFocusable(Entry)
    if not Entry then
      return
    end
    if Entry.bIsFocusable ~= true then
      Entry.bIsFocusable = true
      if Entry.SetIsFocusable then
        Entry:SetIsFocusable(true)
      end
    end
  end
  
  local Retry = 0
  local MaxRetry = 8
  
  local function FocusList()
    if not IsValid(List) then
      return
    end
    local Entries = List.GetDisplayedEntryWidgets and List:GetDisplayedEntryWidgets() or nil
    local Count = Entries and Entries:Length() or 0
    if Count <= 0 and self.AddTimer and Retry < MaxRetry then
      Retry = Retry + 1
      self:AddTimer(0.05, FocusList, false, 0, "RankingRewardFocus", true)
      return
    end
    for Index = 1, Count do
      EnsureEntryFocusable(Entries:GetRef(Index))
    end
    if Count > 0 and List.SetFocusWithIndex then
      List:SetFocusWithIndex()
    elseif List.SetFocus then
      List:SetFocus()
    end
  end
  
  if self.AddTimer then
    self:RemoveTimer("RankingRewardFocus")
    self:AddTimer(0.05, FocusList, false, 0, "RankingRewardFocus", true)
  else
    FocusList()
  end
end

function M:Destruct()
  if self.RemoveTimer then
    self:RemoveTimer("RankingRewardFocus")
  end
  M.Super.Destruct(self)
end

function M:CloseSelf()
  if self.Owner then
    self.Owner:CloseSelf()
    return
  end
  local Cb = self.Params and self.Params.OnClose
  if Cb then
    Cb(self)
  end
  M.Super.CloseSelf(self)
end

return M
