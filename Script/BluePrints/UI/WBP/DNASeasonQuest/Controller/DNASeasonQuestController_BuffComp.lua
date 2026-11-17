local PageJumpUtils = require("Utils.PageJumpUtils")
local Component = {}

function Component:SendBuffUpgrade(BuffType, Callback)
  local Avatar = self:GetAvatar()
  local SeasonId = self:GetModel():GetSeasonId()
  if not (Avatar and SeasonId) or not BuffType then
    if Callback then
      Callback(ErrorCode.RET_FAIL)
    end
    return
  end
  
  local function OnUpgradeReturn(Ret)
    self:CheckError(Ret)
    if Callback then
      Callback(Ret)
    end
  end
  
  Avatar:DNASeasonBuffUpgrade(OnUpgradeReturn, SeasonId, BuffType)
end

function Component:JumpToSeasonShop()
  local ShopJumpId = self:GetModel():GetShopJumpId()
  if not ShopJumpId then
    return false
  end
  return PageJumpUtils:JumpToTargetPageByJumpId(ShopJumpId) == true
end

return Component
