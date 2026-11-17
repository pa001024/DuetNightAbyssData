local DNASeasonUtils = require("Utils.DNASeasonUtils")
local DNASeasonComponent = {}

function DNASeasonComponent:IsDNASeasonDungeon()
  if self.IsDungeonTypeDNASeason == nil then
    self.IsDungeonTypeDNASeason = DNASeasonUtils.IsDNASeasonDungeon(self.DungeonId)
  end
  return self.IsDungeonTypeDNASeason
end

function DNASeasonComponent:ApplySeasonDungeonPreInitInfo(SeasonDungeon)
  if type(SeasonDungeon) ~= "table" then
    DebugPrint("DNASeasonComponent:ApplySeasonDungeonPreInitInfo invalid SeasonDungeon", "DungeonId:", tostring(self.DungeonId))
    return
  end
  local MonsterLevel = SeasonDungeon.MonsterLevel
  if type(MonsterLevel) ~= "number" or MonsterLevel <= 0 then
    DebugPrint("DNASeasonComponent:ApplySeasonDungeonPreInitInfo invalid MonsterLevel", tostring(MonsterLevel), "DungeonId:", tostring(self.DungeonId))
  elseif self.GameModeLevel ~= MonsterLevel then
    local PrevLevel = self.GameModeLevel
    self:SetGameModeLevel(MonsterLevel)
    DebugPrint("DNASeasonComponent:ApplySeasonDungeonPreInitInfo", "DungeonId:", tostring(self.DungeonId), "PrevLevel:", tostring(PrevLevel), "MonsterLevel:", tostring(MonsterLevel))
  end
end

return DNASeasonComponent
