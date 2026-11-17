require("UnLua")
local TextKey = {
  Ranking = {
    Key = "UI_Rift_Settlement_RankTitle",
    Text = "成绩排名"
  },
  Data = {
    Key = "UI_Rift_Settlement_DataTitle",
    Text = "通关数据"
  },
  RankTotal = {
    Key = "UI_Rift_Settlement_RankTotal",
    Text = "总榜名次"
  },
  RankRoleGroup = {
    Key = "UI_Rift_Settlement_RankRoleGroup",
    Text = "角色分组名次"
  },
  RankTeamTwo = {
    Key = "UI_Rift_Settlement_RankTeamTwo",
    Text = "二人榜名次"
  },
  RankTeamThree = {
    Key = "UI_Rift_Settlement_RankTeamThree",
    Text = "三人榜名次"
  },
  RankTeamFour = {
    Key = "UI_Rift_Settlement_RankTeamFour",
    Text = "四人榜名次"
  },
  StatDeath = {
    Key = "UI_Rift_Settlement_StatDeath",
    Text = "死亡次数"
  },
  StatKill = {
    Key = "UI_Rift_Settlement_StatKill",
    Text = "总消灭数"
  },
  StatScorePerSec = {
    Key = "UI_Rift_Settlement_StatScorePerSec",
    Text = "每秒得分"
  }
}

local function T(Entry)
  local Text = GText(Entry.Key)
  if not Text or "" == Text then
    return Entry.Text
  end
  return Text
end

local TEAM_RANK_ROWS = {
  [2] = {
    Field = "TeamTwo",
    Key = "RankTeamTwo"
  },
  [3] = {
    Field = "TeamThree",
    Key = "RankTeamThree"
  },
  [4] = {
    Field = "TeamFour",
    Key = "RankTeamFour"
  }
}
local STAT_ROWS = {
  {Field = "Death", Key = "StatDeath"},
  {Field = "Kill", Key = "StatKill"},
  {
    Field = "ScorePerSec",
    Key = "StatScorePerSec"
  }
}
local RANK_ITEM_PATH = "WidgetBlueprint'/Game/UI/WBP/Season/Widget/Abyss/" .. "WBP_Season_Abyss_Settlement_RankingItem.WBP_Season_Abyss_Settlement_RankingItem'"
local DATA_ITEM_PATH = "WidgetBlueprint'/Game/UI/WBP/Season/Widget/Abyss/" .. "WBP_Season_Abyss_Settlement_DataItem.WBP_Season_Abyss_Settlement_DataItem'"

local function ToEntryData(Item)
  local Num = tonumber(Item.Num)
  return {
    Desc = Item.Desc,
    NumText = Num and tostring(Num) or ""
  }
end

local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:SetWidgetVisible(Widget, bVisible)
  local Op = bVisible and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed
  Widget:SetVisibility(Op)
end

function M:GetLoadingIcon()
  if self.LoadingIcon then
    return self.LoadingIcon
  end
  local Tree = self.WidgetTree
  local Root = Tree and Tree.RootWidget
  if not Root then
    return nil
  end
  local Level = {Root}
  while #Level > 0 do
    local Children = {}
    for _, Widget in ipairs(Level) do
      if UE4.UKismetSystemLibrary.GetObjectName(Widget) == "Icon_Loading" then
        self.LoadingIcon = Widget
        return Widget
      end
      if Widget.GetChildrenCount then
        for Index = 0, Widget:GetChildrenCount() - 1 do
          Children[#Children + 1] = Widget:GetChildAt(Index)
        end
      end
    end
    Level = Children
  end
  return nil
end

function M:SetLoading(bLoading)
  local Opacity = bLoading and 0 or 1
  self.Panel_Trial:SetRenderOpacity(Opacity)
  self.Panel_Data:SetRenderOpacity(Opacity)
  local LoadingIcon = self.Icon_Loading or self:GetLoadingIcon()
  if LoadingIcon then
    LoadingIcon:SetRenderOpacity(bLoading and 1 or 0)
  end
end

function M:ShowLoading()
  self:SetLoading(true)
end

function M:PlayIn()
  if not self.In then
    return
  end
  if self:IsAnimationPlaying(self.In) then
    self:StopAnimation(self.In)
  end
  self:PlayAnimation(self.In)
end

function M:SetRankData(Data)
  self.Data = Data or {}
  local Rank = self.Data.Rank or {}
  local bHasRank = next(Rank) ~= nil
  self.Text_Ranking:SetText(T(TextKey.Ranking))
  self.Text_Data:SetText(T(TextKey.Data))
  self:FillEntries(self.WBox_Data, DATA_ITEM_PATH, self:BuildStatRows())
  if bHasRank then
    self:FillEntries(self.WBox_Ranking, RANK_ITEM_PATH, self:BuildRankRows())
  else
    self.WBox_Ranking:ClearChildren()
  end
  self:SetWidgetVisible(self.Panel_Trial, bHasRank)
  self:SetLoading(false)
  self:PlayIn()
end

function M:BuildRankRows()
  local Rank = self.Data.Rank or {}
  local TeamSize = self.Data.TeamSize or 1
  if TeamSize <= 1 then
    return {
      {
        Desc = T(TextKey.RankTotal),
        Num = Rank.Total
      },
      {
        Desc = T(TextKey.RankRoleGroup),
        Num = Rank.RoleGroup
      }
    }
  end
  local Row = TEAM_RANK_ROWS[TeamSize]
  if not Row then
    return {}
  end
  return {
    {
      Desc = T(TextKey[Row.Key]),
      Num = Rank[Row.Field]
    }
  }
end

function M:BuildStatRows()
  local Stats = self.Data.Stats or {}
  local Rows = {}
  for Index, Row in ipairs(STAT_ROWS) do
    Rows[Index] = {
      Desc = T(TextKey[Row.Key]),
      Num = tonumber(Stats[Row.Field]) or 0
    }
  end
  return Rows
end

function M:FillEntries(Container, EntryPath, Items)
  Container:ClearChildren()
  for _, Item in ipairs(Items) do
    local Entry = UIManager(self):CreateWidget(EntryPath, false)
    Entry:SetData(ToEntryData(Item))
    Container:AddChild(Entry)
  end
end

return M
