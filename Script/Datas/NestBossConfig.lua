local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("NestBossConfig", {
  [28101] = {
    DungeonId = 28101,
    KeyID = 5001,
    SeasonDifficulty = 1001
  },
  [28102] = {
    DungeonId = 28102,
    KeyID = 5002,
    SeasonDifficulty = 1002
  },
  [28103] = {
    DungeonId = 28103,
    KeyID = 5003,
    SeasonDifficulty = 1003
  },
  [28104] = {
    DungeonId = 28104,
    KeyID = 5001,
    SeasonDifficulty = 1004
  },
  [28105] = {
    DungeonId = 28105,
    KeyID = 5002,
    SeasonDifficulty = 1005
  },
  [28106] = {
    DungeonId = 28106,
    KeyID = 5003,
    SeasonDifficulty = 1006
  }
})
