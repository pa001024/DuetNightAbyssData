local T = {}
T.RT_1 = {0, 0}
T.RT_2 = {88803001}
T.RT_3 = {0.8, 0.2}
T.RT_4 = {201}
T.RT_5 = {202}
T.RT_6 = {203}
T.RT_7 = {204}
T.RT_8 = {205}
T.RT_9 = {206}
T.RT_10 = {
  [1] = T.RT_4,
  [2] = T.RT_5,
  [3] = T.RT_6,
  [4] = T.RT_7,
  [5] = T.RT_8,
  [6] = T.RT_9
}
T.RT_11 = {1, 0.2}
T.RT_12 = {100201}
T.RT_13 = {100202}
T.RT_14 = {100203}
T.RT_15 = {100204}
T.RT_16 = {100205}
T.RT_17 = {100206}
T.RT_18 = {
  [1] = T.RT_12,
  [2] = T.RT_13,
  [3] = T.RT_14,
  [4] = T.RT_15,
  [5] = T.RT_16,
  [6] = T.RT_17
}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("SurvivalMini", {
  [24101] = {
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_1,
    DungeonId = 24101,
    EventValue = 50,
    MonsterSpawnId = {
      [1] = T.RT_2,
      [2] = T.RT_2,
      [3] = T.RT_2,
      [4] = T.RT_2,
      [5] = T.RT_2,
      [6] = T.RT_2
    },
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_1
  },
  [60501] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 60501,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [60502] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 60502,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [62501] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 62501,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [62502] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 62502,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [64501] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 64501,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [64502] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 64502,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90401] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90401,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90402] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90402,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90403] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90403,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90404] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90404,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90405] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90405,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90406] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90406,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90407] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90407,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90408] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90408,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90409] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90409,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90410] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90410,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90411] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90411,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90412] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90412,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90413] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90413,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90414] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90414,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90415] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90415,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90416] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90416,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90417] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90417,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90418] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90418,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90419] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90419,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90420] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90420,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90421] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90421,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90422] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90422,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90423] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90423,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90424] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90424,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90425] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90425,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90426] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90426,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90427] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90427,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90428] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90428,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90429] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90429,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90430] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90430,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90431] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90431,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90432] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90432,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90433] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90433,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90434] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90434,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90435] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90435,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90436] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90436,
    EventValue = 50,
    MonsterSpawnId = T.RT_10,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90437] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90437,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90438] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90438,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90439] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90439,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90440] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90440,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90441] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90441,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  },
  [90442] = {
    ButcherMonsterId = 8501002,
    ButcherMonsterSpawnMinWave = 2,
    ButcherMonsterSpawnProbability = T.RT_3,
    DungeonId = 90442,
    EventValue = 50,
    MonsterSpawnId = T.RT_18,
    TreasureMonsterId = 9500001,
    TreasureMonsterSpawnMinWave = 2,
    TreasureMonsterSpawnProbability = T.RT_11
  }
})
