require("UnLua")
local UIUtils = require("Utils.UIUtils")
local SeasonEquipPreview = require("BluePrints.UI.WBP.DNASeasonEquip.DNASeasonEquipPreview")
local TextKey = {
  Trial = {
    Key = "UI_Rift_Settlement_TrialTitle",
    Text = "试炼挑战"
  },
  Reward = {
    Key = "UI_Rift_Settlement_RewardTitle",
    Text = "通关奖励"
  }
}

local function T(Entry)
  local Text = GText(Entry.Key)
  if not Text or "" == Text then
    return Entry.Text
  end
  return Text
end

local DEBUG_LOG = false

local function BuildTrialContent(Trial)
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  Content.IconPath = Trial.IconPath
  Content.Name = Trial.Name
  Content.bSuccess = Trial.bSuccess
  return Content
end

local function BuildSeasonRewardContent(Item, Parent)
  local Model, Reason = SeasonEquipPreview.BuildDisplayModel(Item.Uid)
  if not Model then
    DebugPrint("[AbyssSettle][Material] 赛季装备条目缺少展示模型 Uid=" .. tostring(Item.Uid) .. " Reason=" .. tostring(Reason))
    return nil
  end
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  Content.Type = SeasonEquipPreview.ITEM_TYPE
  Content.ItemType = SeasonEquipPreview.ITEM_TYPE
  Content.Uuid = Item.Uid
  Content.Id = Item.Id
  Content.Icon = Model.Icon
  Content.ParentWidget = Parent
  Content.Avatar = GWorld and GWorld:GetAvatar() or nil
  Content.Rarity = Model.RarityId
  Content.IsShowDetails = not Parent or Parent.bSeasonRewardAsPlain ~= true
  Content.bNotShowAccess = true
  Content.bHideLock = true
  Content.DNASeasonIconViewModel = Model.IconViewModel
  Content.BonusType = SeasonEquipPreview.ResolveBonusType(Item.Uid, Item.bExtra)
  if DEBUG_LOG then
    Content.OnAddedToFocusPathEvent = {
      Obj = Parent,
      Callback = Parent.OnRewardEntryFocused,
      Params = Item
    }
  end
  return Content
end

local function BuildRewardContent(Item, Parent)
  if type(Item) ~= "table" then
    return Item
  end
  if Item.ItemType == SeasonEquipPreview.ITEM_TYPE then
    return BuildSeasonRewardContent(Item, Parent)
  end
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  Content.Id = Item.Id
  Content.Icon = Item.Icon
  Content.ParentWidget = Parent
  Content.Type = Item.ItemType
  Content.ItemType = Item.ItemType
  Content.Rarity = Item.Rarity or 1
  Content.IsShowDetails = true
  Content.Count = Item.Count
  Content.BonusType = true == Item.bExtra and 1 or nil
  if DEBUG_LOG then
    Content.OnAddedToFocusPathEvent = {
      Obj = Parent,
      Callback = Parent.OnRewardEntryFocused,
      Params = Item
    }
  end
  return Content
end

local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:ApplyRewardEntryClass(List, bUseSeason)
  if not List then
    return
  end
  if self.RewardEntryClass == nil then
    self.RewardEntryClass = List.EntryWidgetClass
  end
  local bWantSeason = true == bUseSeason
  if self.bRewardEntryClassIsSeason == bWantSeason then
    return
  end
  local Target = bWantSeason and LoadClass(SeasonEquipPreview.GetEntryClassPath()) or self.RewardEntryClass
  if not Target then
    return
  end
  List.EntryWidgetClass = Target
  self.bRewardEntryClassIsSeason = bWantSeason
  self:Log("奖励条目类切换 赛季=%s", tostring(bWantSeason))
end

local function AnalyzeSeasonRewardList(Items)
  local bHasSeason, bAllCompatible = false, true
  for _, Item in ipairs(Items or {}) do
    if type(Item) == "table" then
      if Item.ItemType == SeasonEquipPreview.ITEM_TYPE then
        bHasSeason = true
      elseif Item.ItemType ~= "Resource" then
        bAllCompatible = false
      end
    end
  end
  return bHasSeason, bAllCompatible
end

function M:SetData(Data)
  self.Data = Data or {}
  self.Text_Trial:SetText(T(TextKey.Trial))
  self.Text_Reward:SetText(T(TextKey.Reward))
  local bHasSeason, bAllCompatible = AnalyzeSeasonRewardList(self.Data.Rewards)
  self.bUseSeasonEntryClass = bHasSeason and bAllCompatible
  self.bSeasonRewardAsPlain = bHasSeason and not bAllCompatible
  if self.bSeasonRewardAsPlain then
    DebugPrint(WarningTag, "[AbyssSettle][Material] 奖励混有非 Resource 类型，赛季装备降级为仅图标展示")
  end
  self:ApplyRewardEntryClass(self.List_Reward, self.bUseSeasonEntryClass)
  self:FillList(self.List_Trial, self.Data.Trials, BuildTrialContent)
  self:FillList(self.List_Reward, self.Data.Rewards, BuildRewardContent)
end

function M:Log(Fmt, ...)
  if not DEBUG_LOG then
    return
  end
  local Ok, Text = pcall(string.format, Fmt, ...)
  DebugPrint("[AbyssSettle][Material] " .. (Ok and Text or tostring(Fmt)))
end

function M:OnRewardEntryFocused(Item)
  local Id = type(Item) == "table" and (Item.Id or Item.Name) or "?"
  self:Log("条目获得焦点：Id=%s", tostring(Id))
end

function M:GetOrderedEntries(List)
  local Rows = {}
  for Index, Entry in pairs(List:GetDisplayedEntryWidgets() or {}) do
    Rows[#Rows + 1] = {Index = Index, Entry = Entry}
  end
  table.sort(Rows, function(A, B)
    return A.Index < B.Index
  end)
  local Entries = {}
  for i, Row in ipairs(Rows) do
    Entries[i] = Row.Entry
  end
  return Entries
end

function M:SetupEntryNavigation(List, Entries)
  if 0 == #Entries then
    return
  end
  local Prev
  for _, Entry in ipairs(Entries) do
    Entry:SetNavigationRuleBase(UE4.EUINavigation.Up, UE4.EUINavigationRule.Stop)
    Entry:SetNavigationRuleBase(UE4.EUINavigation.Down, UE4.EUINavigationRule.Stop)
    if Prev then
      Prev:SetNavigationRuleExplicit(UE4.EUINavigation.Right, Entry)
      Entry:SetNavigationRuleExplicit(UE4.EUINavigation.Left, Prev)
    else
      Entry:SetNavigationRuleBase(UE4.EUINavigation.Left, UE4.EUINavigationRule.Stop)
    end
    Prev = Entry
  end
  Prev:SetNavigationRuleBase(UE4.EUINavigation.Right, UE4.EUINavigationRule.Stop)
  List:SetNavigationRuleExplicit(UE4.EUINavigation.Right, Entries[1])
  List:SetNavigationRuleExplicit(UE4.EUINavigation.Down, Entries[1])
  List:SetNavigationRuleBase(UE4.EUINavigation.Left, UE4.EUINavigationRule.Stop)
  List:SetNavigationRuleBase(UE4.EUINavigation.Up, UE4.EUINavigationRule.Stop)
end

function M:FocusRewardList()
  local List = self.List_Reward
  if not List or 0 == List:GetNumItems() or not List:IsVisible() then
    self:Log("聚焦2 进不去：Items=%s Visible=%s", List and tostring(List:GetNumItems()) or "无列表", List and tostring(List:IsVisible()) or "-")
    return false
  end
  List:SetFocusWithIndex(0)
  self:Log("聚焦2 进入：Items=%d bNeverUseListNavigation=%s 条目持焦=%s", List:GetNumItems(), tostring(List.bNeverUseListNavigation), tostring(List:HasFocusedDescendants()))
  self:SetupEntryNavigation(List, self:GetOrderedEntries(List))
  return true
end

function M:FillList(List, Items, BuildContent)
  List:ClearListItems()
  for _, Item in ipairs(Items or {}) do
    local Content = BuildContent(Item, self)
    if nil ~= Content then
      List:AddItem(Content)
    end
  end
  List:RequestRefresh()
end

return M
