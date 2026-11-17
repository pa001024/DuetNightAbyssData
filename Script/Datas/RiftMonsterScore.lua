local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("RiftMonsterScore", {
  [1] = {
    EnableKillScore = true,
    ID = 1,
    ScoreAdvanced = 10,
    ScoreElite = 60,
    ScoreNormal = 1,
    ScoreStrong = 60,
    SegmentScoreThreshold = 130,
    TotalScoreThreshold = 900
  },
  [2] = {
    EnableKillScore = true,
    ID = 2,
    ScoreAdvanced = 10,
    ScoreElite = 60,
    ScoreNormal = 1,
    ScoreStrong = 60,
    SegmentScoreThreshold = 130,
    TotalScoreThreshold = 900
  }
})
