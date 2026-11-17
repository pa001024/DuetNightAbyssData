local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local M = {}
local FinishOperations = {
  PunchAdd = true,
  PunchInlay = true,
  PunchDetach = true,
  Temper = true,
  Masterwork = true,
  EnchantSelect = true
}
local ResultOperations = {
  Sell = true,
  Breakdown = true,
  PunchAdd = true,
  PunchInlay = true,
  PunchDetach = true,
  Temper = true,
  Masterwork = true,
  Enchant = true,
  EnchantSelect = true
}
local SuccessTextIds = {
  Sell = "UI_SeasonBag_CraftToast_Success_Sell",
  Breakdown = "UI_SeasonBag_CraftToast_Success_Breakdown",
  PunchAdd = "UI_SeasonBag_CraftToast_Success_PunchAdd",
  PunchInlay = "UI_SeasonBag_CraftToast_Success_PunchInlay",
  PunchDetach = "UI_SeasonBag_CraftToast_Success_PunchDetach",
  Temper = "UI_SeasonBag_CraftToast_Success_Temper",
  Masterwork = "UI_SeasonBag_CraftToast_Success_Masterwork",
  EnchantSelect = "UI_SeasonBag_CraftToast_Success_Enchant"
}
local SortSuccessTextIds = {
  [SeasonBagCommon.SortRule.Score] = "UI_SeasonBag_Toast_Sort1",
  [SeasonBagCommon.SortRule.Rarity] = "UI_SeasonBag_Toast_Sort2"
}
local CraftUnsupportedTextIds = {
  [SeasonBagCommon.CraftType.Punch] = "UI_SeasonBag_CraftToast_Unsupported_PunchInlay",
  [SeasonBagCommon.CraftType.Enchant] = "UI_SeasonBag_CraftToast_Unsupported_Enchant",
  [SeasonBagCommon.CraftType.Temper] = "UI_SeasonBag_CraftToast_Unsupported_Temper",
  [SeasonBagCommon.CraftType.FinalForge] = "UI_SeasonBag_CraftToast_Unsupported_Masterwork"
}
local EnchantInvalidTargetTextIds = {
  [SeasonBagCommon.DetailPanel.EnchantCandidates] = "UI_SeasonBag_CraftToast_Select_EnchantCandidate",
  [SeasonBagCommon.DetailPanel.SelectAffix] = "UI_EquipCraft_EnchantSelectAffixHint"
}

local function GetText(TextId)
  if not TextId then
    return
  end
  return GText(TextId)
end

local function GetCraftType(State)
  return State and State.CraftType
end

local function IsCraftMode(State)
  return State and State.LeftPanel == SeasonBagCommon.LeftPanel.Craft
end

local function GetPunchMode(State)
  return State and State.PunchMode
end

local function GetCraftTypeText(Texts, State)
  return Texts[GetCraftType(State)]
end

local function GetCrossSeasonRestrictedText(State)
  if GetCraftType(State) == SeasonBagCommon.CraftType.Sell then
    return "UI_SeasonBag_CraftToast_OldSeason_CannotBreakdown"
  end
  return "UI_SeasonBag_CraftToast_OldSeason_CannotCraft"
end

local function GetLimitReachedText(State)
  if GetCraftType(State) == SeasonBagCommon.CraftType.Punch then
    return "UI_SeasonBag_CraftToast_Limit_PunchAdd"
  end
end

local function GetInvalidTargetText(State, DetailPanel)
  local CraftType = GetCraftType(State)
  if CraftType == SeasonBagCommon.CraftType.Sell then
    return "UI_SeasonBag_CraftToast_NotEquip_CannotRecycle"
  end
  if CraftType == SeasonBagCommon.CraftType.Punch then
    local PunchMode = GetPunchMode(State)
    if PunchMode == SeasonBagCommon.PunchMode.Inlay then
      return
    end
    if PunchMode == SeasonBagCommon.PunchMode.Detach then
      return "UI_SeasonBag_CraftToast_NoDetachableInlay"
    end
    return "UI_SeasonBag_CraftToast_Limit_PunchAdd"
  end
  if CraftType == SeasonBagCommon.CraftType.Enchant then
    return EnchantInvalidTargetTextIds[DetailPanel]
  end
  if CraftType == SeasonBagCommon.CraftType.FinalForge then
    return "UI_SeasonBag_CraftToast_Unsupported_Masterwork"
  end
end

local RejectTextResolvers = {
  [SeasonBagCommon.Reason.ConfigMissing] = function()
    return "UI_SeasonBag_CraftToast_FeatureUnavailable"
  end,
  [SeasonBagCommon.Reason.PunchInlayUnavailable] = function()
    return "UI_SeasonBag_CraftToast_NoEmptySocket"
  end,
  [SeasonBagCommon.Reason.PunchDetachUnavailable] = function()
    return "UI_SeasonBag_CraftToast_NoDetachableInlay"
  end,
  [SeasonBagCommon.Reason.CrossSeasonRestricted] = GetCrossSeasonRestrictedText,
  [SeasonBagCommon.Reason.CraftUnsupported] = function(State)
    return GetCraftTypeText(CraftUnsupportedTextIds, State)
  end,
  [SeasonBagCommon.Reason.LimitReached] = GetLimitReachedText,
  [SeasonBagCommon.Reason.NotEnoughResource] = function()
    return "UI_SeasonBag_Tip_NotEnoughResource"
  end,
  [SeasonBagCommon.Reason.InvalidTarget] = GetInvalidTargetText
}

function M.IsResultOperation(Operation)
  return true == ResultOperations[Operation]
end

function M.ShouldPlayFinishEffect(Operation)
  return true == FinishOperations[Operation]
end

function M.GetSuccessText(Operation)
  return GetText(SuccessTextIds[Operation])
end

function M.GetSortSuccessText(SortRule)
  return GetText(SortSuccessTextIds[SortRule])
end

function M.GetRejectText(Reason, State, DetailPanel)
  if not IsCraftMode(State) then
    return
  end
  local Resolver = RejectTextResolvers[Reason]
  if not Resolver then
    return
  end
  return GetText(Resolver(State, DetailPanel))
end

function M.GetServerErrorText(Ret, State, DetailPanel)
  if Ret == ErrorCode.RET_DNASEASON_TOP_BAG_FULL then
    return GetText(SeasonBagCommon.ReasonText.BagFull)
  end
  if Ret == ErrorCode.RET_DNASEASON_ITEM_CRAFT_NOT_ALLOWED then
    return M.GetRejectText(SeasonBagCommon.Reason.CraftUnsupported, State, DetailPanel)
  end
end

return M
