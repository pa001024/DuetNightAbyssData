require("UnLua")
local DNASeasonUtils = require("Utils.DNASeasonUtils")
local M = Class("BluePrints.Item.Chest.BP_ChestBase_C")
local KEY_NOT_ENOUGH_MSG = "UI_NestBoss_KeyNotEnough"
local BOX_COST_DESC = "UI_NestBoss_BoxCost"

function M:GetInteractiveName(PlayerActor)
  return GText(BOX_COST_DESC)
end

function M:CheckExtraInteractiveCondition(PlayerActor)
  local KeyId, CostNum = DNASeasonUtils.GetNestBossChestKeyInfo(self.UnitId)
  if not KeyId then
    return true
  end
  if IsDedicatedServer(self) then
    return true
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return true
  end
  if CostNum <= DNASeasonUtils.GetDNASeasonResourceNum(KeyId, Avatar) then
    return true
  end
  if self.ChestInteractiveComponent then
    self.ChestInteractiveComponent:SetOverridenFailMsg(KEY_NOT_ENOUGH_MSG)
  end
  return false
end

function M:GetCostItemInfo()
  local KeyId, CostNum = DNASeasonUtils.GetNestBossChestKeyInfo(self.UnitId)
  if not KeyId then
    return nil
  end
  local Resource = DataMgr.Resource and DataMgr.Resource[KeyId]
  local IconPath = Resource and Resource.Icon
  if not IconPath then
    return nil
  end
  local PossessNum = DNASeasonUtils.GetDNASeasonResourceNum(KeyId)
  return {
    IconPath = IconPath,
    CostNum = CostNum,
    PossessNum = PossessNum,
    CostText = string.format("%d/%d", PossessNum, CostNum)
  }
end

return M
