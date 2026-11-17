require("UnLua")
local ComRankingUtils = require("BluePrints.UI.WBP.Common.Ranking.ComRankingUtils")
local PersonInfoController = require("BluePrints.UI.WBP.PersonInfo.PersonInfoController")
local PageJumpUtils = require("Utils.PageJumpUtils")
local M = Class("BluePrints.UI.UI_PC.Common.Common_Dialog.Common_Dialog_ContentBase")

function M:InitContent(Params, PopupData, Owner)
  M.Super.InitContent(self, Params, PopupData, Owner)
  if self.Slot and self.Slot.SetHorizontalAlignment then
    self.Slot:SetHorizontalAlignment(UE4.EHorizontalAlignment.HAlign_Fill)
  end
  self:Init(Params or {})
end

function M:OnLoaded(...)
  self:Init((...) or {})
end

function M:Init(Params)
  Params = Params or {}
  self.Params = Params
  if not self.List_Team then
    return
  end
  self.List_Team:ClearListItems()
  for Index, RankInfo in ipairs(Params.Members or {}) do
    local Content = NewObject(UIUtils.GetCommonItemContentClass())
    Content.RankInfo = RankInfo
    Content.Index = Index
    Content.ParentWidget = self
    Content.CallbackObj = self
    Content.ClickCallback = self.OnMemberItemClicked
    self.List_Team:AddItem(Content)
  end
end

function M:HandleDialogFocused()
  return self.List_Team
end

function M:InitGamepadView()
  self:FocusDefault()
end

function M:FocusDefault()
  local List = self.List_Team
  if not IsValid(List) then
    return
  end
  if List.SetIsLimitNavigationInside then
    List:SetIsLimitNavigationInside(true)
  end
  if List.SetNavigationRuleBase then
    List:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Stop)
    List:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Stop)
  end
  
  local function FocusList()
    if not IsValid(List) then
      return
    end
    if List.SetFocusWithIndex then
      List:SetFocusWithIndex()
    elseif List.SetFocus then
      List:SetFocus()
    end
  end
  
  if self.AddTimer then
    self:RemoveTimer("RankingTeamFocus")
    self:AddTimer(0.05, FocusList, false, 0, "RankingTeamFocus", true)
  else
    FocusList()
  end
end

function M:GetFocusedTeamRankInfo()
  local List = self.List_Team
  if not IsValid(List) or not List.GetDisplayedEntryWidgets then
    return nil
  end
  local Entries = List:GetDisplayedEntryWidgets()
  if not Entries then
    return nil
  end
  
  local function ReadEntry(Entry)
    if not Entry then
      return nil
    end
    return not Entry.RankInfo and Entry.Content and Entry.Content.RankInfo
  end
  
  local Count = Entries.Length and Entries:Length() or 0
  if Count > 0 then
    for Index = 1, Count do
      local Entry = Entries.GetRef and Entries:GetRef(Index)
      if Entry and (Entry.HasAnyUserFocus and Entry:HasAnyUserFocus() or Entry.HasFocusedDescendants and Entry:HasFocusedDescendants()) then
        return ReadEntry(Entry)
      end
    end
    return ReadEntry(Entries.GetRef and Entries:GetRef(1))
  end
  return nil
end

function M:OpenMemberPersonInfo(RankInfo)
  if not RankInfo or RankInfo.Uid == nil then
    return
  end
  local SelfAvatar = GWorld:GetAvatar()
  if not SelfAvatar then
    return
  end
  if PageJumpUtils and PageJumpUtils.CloseFrontDialog then
    PageJumpUtils:CloseFrontDialog()
  end
  if ComRankingUtils.IsSameUid(RankInfo.Uid, SelfAvatar.Uid) then
    PersonInfoController:OpenView()
  else
    SelfAvatar:CheckOtherPlayerPersonallInfo(RankInfo.Uid, nil, RankInfo)
  end
end

function M:OnContentPreviewKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if not UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    return false
  end
  if InKeyName == UIConst.GamePadKey.SpecialLeft or "Gamepad_Special_Left" == InKeyName then
    self:OpenMemberPersonInfo(self:GetFocusedTeamRankInfo())
    return true
  end
  return false
end

function M:OnMemberItemClicked(Content)
  local Cb = self.Params and self.Params.OnMemberClicked
  if Cb and Content then
    Cb(self, Content.RankInfo)
    return
  end
  if Content then
    self:OpenMemberPersonInfo(Content.RankInfo)
  end
end

function M:CloseSelf()
  if self.Owner and self.Owner.OnCloseBtnClicked then
    self.Owner:OnCloseBtnClicked()
  end
end

return M
