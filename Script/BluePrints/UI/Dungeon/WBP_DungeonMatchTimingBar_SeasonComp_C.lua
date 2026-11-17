require("UnLua")
local CommonConst = require("CommonConst")
local DNASeasonUtils = require("Utils.DNASeasonUtils")
local Component = {}
local SEASON_TEXT = {
  CostTitle = "UI_NestBoss_BoxCost_2",
  KeyNotEnough = "UI_NestBoss_KeyNotEnough",
  TempBackpack = "临时背包中存在未领取的[装备, 协战装备, 镶嵌物, 消耗品]，本次挑战将无法获取对应类型奖励(待配置)"
}
local SEASON_TIER_ICON_FMT = "/Game/UI/Texture/Dynamic/Image/Sesaon/T_Season_TierIcon_N%d.T_Season_TierIcon_N%d"

local function GetDungeonType(DungeonId)
  local DungeonInfo = DungeonId and DataMgr.Dungeon and DataMgr.Dungeon[DungeonId]
  return DungeonInfo and DungeonInfo.DungeonType
end

local function IsRiftDungeon(DungeonId)
  return GetDungeonType(DungeonId) == CommonConst.DungeonType.Rift
end

local function IsNestBossDungeon(DungeonId)
  return GetDungeonType(DungeonId) == CommonConst.DungeonType.NestBoss
end

function Component:RefreshSeasonPanel()
  local DungeonId = self.DungeonId
  if not DungeonId or not DNASeasonUtils.IsDNASeasonDungeon(DungeonId) then
    self.Panel_SeasonDifficulty:SetVisibility(ESlateVisibility.Collapsed)
    self.Panel_Cost:SetVisibility(ESlateVisibility.Collapsed)
    return
  end
  if IsRiftDungeon(DungeonId) then
    self.Panel_SeasonDifficulty:SetVisibility(ESlateVisibility.Collapsed)
  else
    self:RefreshSeasonDifficulty()
  end
  if IsNestBossDungeon(DungeonId) then
    self:RefreshSeasonCost()
  else
    self.Panel_Cost:SetVisibility(ESlateVisibility.Collapsed)
  end
end

function Component:RefreshSeasonDifficulty()
  local TierId = self.SeasonTierId
  if type(TierId) ~= "number" or TierId <= 0 then
    TierId = DNASeasonUtils.GetCurrentTierId()
  end
  self.Panel_SeasonDifficulty:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self.Text_Tier:SetText(DNASeasonUtils.GetTierDifficultyText(TierId))
  local TierIcon = LoadObject(string.format(SEASON_TIER_ICON_FMT, TierId, TierId))
  if TierIcon then
    self.Icon_Tier:GetDynamicMaterial():SetTextureParameterValue("MainTex", TierIcon)
  end
end

function Component:RefreshSeasonCost()
  self.Panel_Cost:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  local KeyId = DNASeasonUtils.GetNestBossKeyId(self.DungeonId)
  local CurNum = DNASeasonUtils.GetNestBossKeyNum(self.DungeonId)
  local NeedNum = DNASeasonUtils.NestBossBoxKeyCost
  if DNASeasonUtils.IsTempBackpackHasItem() then
    self.Cost:SetVisibility(ESlateVisibility.Collapsed)
    self.Text_CostTip:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.Text_CostTip:SetText(GText(SEASON_TEXT.TempBackpack))
    return
  end
  if CurNum < NeedNum then
    self.Cost:SetVisibility(ESlateVisibility.Collapsed)
    self.Text_CostTip:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.Text_CostTip:SetText(string.format("%d/%d %s", NeedNum, CurNum, GText(SEASON_TEXT.KeyNotEnough)))
    return
  end
  self.Text_CostTip:SetVisibility(ESlateVisibility.Collapsed)
  self.Cost:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self.Cost:InitContent({
    ResourceId = KeyId,
    UIName = "DungeonMatchTimingBar",
    bShowNumerator = true,
    bShowDenominator = true,
    Numerator = CurNum,
    Denominator = NeedNum,
    CostText = GText(SEASON_TEXT.CostTitle),
    IsGamePadIconVisible = false,
    Owner = self
  })
  self.Cost:SetIsEnough(true)
end

return Component
