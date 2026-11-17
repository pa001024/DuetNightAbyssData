local MonsterUnitIds = {
  6001001,
  6005001,
  6017001,
  7010001,
  7019001,
  8004001,
  8005001,
  8501001,
  9007001
}
local BulletCreatureGM = {}

function BulletCreatureGM:BCMon(Level)
  Level = tonumber(Level) or 1
  for _, UnitId in ipairs(MonsterUnitIds) do
    self:ServerBattleCommand("CreateMonster", self.Player.Eid, UnitId, 1, Level, "StaticCreator")
  end
end

return BulletCreatureGM
