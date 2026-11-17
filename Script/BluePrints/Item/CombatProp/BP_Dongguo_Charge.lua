require("UnLua")
local M = Class("BluePrints/Item/CombatProp/BP_CombatPropBase_C")

function M:CommonInitInfo(Info)
  M.Super.CommonInitInfo(self, Info)
  self.TalkPercent = self.UnitParams.TalkPercent or 50
  self.ChargeSpeedBase = self.UnitParams.ChargeSpeedBase or 1
  self.ChargeDis = self.UnitParams.ChargeDis or 1000
  self.ChargeMonsterUnitId = self.UnitParams.MonsterUnitId or 10002051
end

function M:ReceiveTick(DeltaSeconds)
  if self.InitSuccess then
    self:GetChargeSpeed()
  end
end

function M:OnDead(KillMineRoleEid, KillMineSkillId, DeathReason)
  M.Super.OnDead(self, KillMineRoleEid, KillMineSkillId, DeathReason)
  if self.BossBloodUI then
    self.BossBloodUI:UnLoadSelf()
    self.BossBloodUI = nil
  end
end

function M:ClientInitInfo(Info)
  M.Super.ClientInitInfo(self, Info)
  if self.Data.BloodUIParmas then
    local DoubleBossUI = UIManager(self):GetUIObj("DoubleBossBlood") or UIManager(self):LoadUINew("DoubleBossBlood")
    if DoubleBossUI then
      local BossType = UE4.EBossUIType.None
      if 1 == self.Data.BloodUIParmas.DoubleChargeLeft then
        self.BossBloodUI = DoubleBossUI.Boss_1
        BossType = UE4.EBossUIType.ChargeLeft
      elseif 1 == self.Data.BloodUIParmas.DoubleChargeRight then
        self.BossBloodUI = DoubleBossUI.Boss_2
        BossType = UE4.EBossUIType.ChargeRight
      end
      DoubleBossUI:ActiveBossUI()
      self.BossBloodUI:InitBossUI(self, false, BossType)
      self:HideBloodUI()
    end
  end
end

function M:HideBloodUI()
  if IsValid(self.BossBloodUI) then
    self.BossBloodUI:Hide("ChargeHide")
  end
end

function M:ShowBloodUI()
  if IsValid(self.BossBloodUI) then
    self.BossBloodUI:Show("ChargeHide")
  end
end

function M:ReceiveEndPlay(Reason)
  M.Super.ReceiveEndPlay(self, Reason)
  self:DeactiveGuide(-1)
end

return M
