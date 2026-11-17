require("UnLua")
local DNASeasonUtils = require("Utils.DNASeasonUtils")
local NestBossUtils = require("BluePrints.UI.WBP.Play.Widget.NestBoss.NestBossUtils")
local Component = {}
local TEXT_TEMP_BAG_KEY = "UI_PopUp_TempBag_Full"
local SEASON_POPUP_TEMP_BAG_FULL = DNASeasonUtils.PopupTempBagFullId
local SEASON_POPUP_NO_KEY = NestBossUtils.PopupNoKeyId
local AGAIN_STEP_TEMP_BAG = "TempBag"
local AGAIN_STEP_NEST_BOSS_KEY = "NestBossKey"
local AGAIN_STEP_ORDER = {AGAIN_STEP_TEMP_BAG, AGAIN_STEP_NEST_BOSS_KEY}

function Component:GetSeasonText(Key)
  if not Key then
    return ""
  end
  return GText(Key) or Key
end

function Component:IsSeasonDungeonForTempBag(DungeonId)
  return DNASeasonUtils.IsDNASeasonDungeon(DungeonId)
end

function Component:RefreshSeasonTempBagHint()
  if not IsValid(self) then
    return
  end
  local bSeasonDungeon = self:IsSeasonDungeonForTempBag(self.DungeonId)
  local bHasTempBagItem = DNASeasonUtils.IsTempBackpackHasItem()
  local bHasItem = bSeasonDungeon and bHasTempBagItem
  if not bSeasonDungeon and bHasTempBagItem then
    DebugPrint("[Settlement] 非赛季副本（DungeonId=" .. tostring(self.DungeonId) .. "），跳过临时背包红字")
  end
  local Vis = bHasItem and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed
  if self.Panel_WarningHint then
    self.Panel_WarningHint:SetVisibility(Vis)
  end
  if self.HB_Warning then
    self.HB_Warning:SetVisibility(Vis)
  end
  if bHasItem and self.Text_Warning then
    self.Text_Warning:SetText(self:GetSeasonText(TEXT_TEMP_BAG_KEY))
  end
end

function Component:OnSeasonTempBagChanged()
  self:RefreshSeasonTempBagHint()
end

function Component:IsNestBossDungeon(DungeonId)
  local DungeonInfo = DungeonId and DataMgr.Dungeon and DataMgr.Dungeon[DungeonId]
  return nil ~= DungeonInfo and DungeonInfo.DungeonType == "NestBoss"
end

function Component:CheckSeasonBeforeAgain()
  if not IsValid(self) then
    return false
  end
  if not self:IsSeasonDungeonForTempBag(self.DungeonId) then
    if DNASeasonUtils.IsTempBackpackHasItem() then
      DebugPrint("[Settlement] 非赛季副本（DungeonId=" .. tostring(self.DungeonId) .. "），再次挑战不拦临时背包")
    end
    return false
  end
  if self.bSeasonAgainChecking then
    return true
  end
  local ConfirmedSteps = self.SeasonAgainConfirmedSteps or {}
  self.SeasonAgainConfirmedSteps = ConfirmedSteps
  for _, Step in ipairs(AGAIN_STEP_ORDER) do
    if not ConfirmedSteps[Step] and self:CheckSeasonAgainStep(Step) then
      return true
    end
  end
  self.SeasonAgainConfirmedSteps = nil
  return false
end

function Component:CheckSeasonAgainStep(Step)
  if Step == AGAIN_STEP_TEMP_BAG then
    if not DNASeasonUtils.IsTempBackpackHasItem() then
      return false
    end
    self:ShowSeasonAgainPopup(SEASON_POPUP_TEMP_BAG_FULL, Step)
    return true
  end
  if Step == AGAIN_STEP_NEST_BOSS_KEY then
    if not self:IsNestBossDungeon(self.DungeonId) then
      return false
    end
    if NestBossUtils.IsKeyEnough(self.DungeonId) then
      return false
    end
    if NestBossUtils.IsNoKeyPopupSkipToday() then
      return false
    end
    self:ShowSeasonAgainPopup(SEASON_POPUP_NO_KEY, Step)
    return true
  end
  return false
end

function Component:ShowSeasonAgainPopup(PopupId, Step)
  self.bSeasonAgainChecking = true
  if self.AddTimer then
    self:AddTimer(3, function()
      if IsValid(self) then
        self.bSeasonAgainChecking = false
      end
    end, false, 0, "SeasonAgainCheckReset", true)
  end
  UIManager(self):ShowCommonPopupUI(PopupId, {
    RightCallbackObj = self,
    RightCallbackFunction = function(_, Data)
      self.bSeasonAgainChecking = false
      if PopupId == SEASON_POPUP_NO_KEY then
        NestBossUtils.SaveNoKeyPopupSkipToday(Data)
      end
      self.SeasonAgainConfirmedSteps = self.SeasonAgainConfirmedSteps or {}
      self.SeasonAgainConfirmedSteps[Step] = true
      self:TryEnterDungeonAgain()
    end,
    LeftCallbackFunction = function()
      self.bSeasonAgainChecking = false
      self.SeasonAgainConfirmedSteps = nil
      self:RefreshSeasonTempBagHint()
    end,
    CloseBtnCallbackFunction = function()
      if IsValid(self) then
        self.bSeasonAgainChecking = false
        self.SeasonAgainConfirmedSteps = nil
        self:RefreshSeasonTempBagHint()
      end
    end
  })
end

return Component
