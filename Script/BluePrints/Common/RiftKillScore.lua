local CommonConst = require("CommonConst")
local MonsterTag = CommonConst.DNARiftMonsterTag
local RiftKillScore = {}
RiftKillScore.__index = RiftKillScore

local function GetMonsterScore(Config, GamePlayTags)
  local IsElite, IsAdvanced = false, false
  for _, Tag in ipairs(GamePlayTags or {}) do
    if string.sub(Tag, 1, #MonsterTag.Strong) == MonsterTag.Strong then
      return Config.ScoreStrong
    elseif Tag == MonsterTag.Elite then
      IsElite = true
    elseif Tag == MonsterTag.Advanced then
      IsAdvanced = true
    end
  end
  if IsElite then
    return Config.ScoreElite
  elseif IsAdvanced then
    return Config.ScoreAdvanced
  end
  return Config.ScoreNormal
end

function RiftKillScore.New(ScoreRuleId)
  return setmetatable({
    ScoreRuleId = ScoreRuleId or 0,
    TotalScore = 0,
    RoomScore = 0,
    RoomId = 0,
    RoomReached = false,
    TotalReached = false
  }, RiftKillScore)
end

function RiftKillScore:AddKill(GamePlayTags, IsSummonMonster)
  local ScoreData = DataMgr.RiftMonsterScore[self.ScoreRuleId]
  if not (ScoreData and ScoreData.EnableKillScore) or IsSummonMonster then
    return false, false, false
  end
  local Score = GetMonsterScore(ScoreData, GamePlayTags)
  self.TotalScore = self.TotalScore + Score
  self.RoomScore = self.RoomScore + Score
  local RoomJustReached = not self.RoomReached and self.RoomScore >= ScoreData.SegmentScoreThreshold
  if RoomJustReached then
    self.RoomReached = true
  end
  local TotalJustReached = not self.TotalReached and self.TotalScore >= ScoreData.TotalScoreThreshold
  if TotalJustReached then
    self.TotalReached = true
  end
  return true, RoomJustReached, TotalJustReached
end

function RiftKillScore:BeginRoom(RoomId)
  if self.TotalReached then
    return false, false
  end
  if RoomId == self.RoomId then
    return true, false
  end
  if not self.RoomReached or RoomId ~= self.RoomId + 1 then
    return false, false
  end
  self.RoomId = RoomId
  self.RoomScore = 0
  self.RoomReached = false
  return true, true
end

return RiftKillScore
