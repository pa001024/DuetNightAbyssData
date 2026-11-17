local T = {}
T.RT_1 = {7104}
T.RT_2 = {
  7104,
  7102,
  7103
}
T.RT_3 = {
  0,
  40,
  70
}
T.RT_4 = {
  0,
  120,
  210
}
T.RT_5 = {
  0,
  120,
  240
}
T.RT_6 = {
  0,
  20,
  35
}
T.RT_7 = {
  1000,
  2000,
  3000
}
T.RT_8 = {
  2000,
  3000,
  4000
}
T.RT_9 = {
  5000,
  6500,
  8000
}
T.RT_10 = {
  4000,
  5500,
  7000
}
T.RT_11 = {
  0,
  60,
  120
}
T.RT_12 = {
  1000,
  3000,
  5000
}
T.RT_13 = {
  3000,
  5000,
  7000
}
T.RT_14 = {
  10,
  20,
  40
}
T.RT_15 = {
  2000,
  4000,
  6000
}
T.RT_16 = {
  1000,
  2000,
  4000
}
T.RT_17 = {
  30,
  50,
  80
}
T.RT_18 = {
  7101,
  7102,
  7103
}
T.RT_19 = {
  20,
  40,
  60
}
T.RT_20 = {
  0,
  10,
  15
}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("Temple", {
  [21] = {
    DungeonId = 21,
    RewardId = T.RT_1,
    SucRule = "Time",
    UIHideCombo = 1
  },
  [22] = {
    DungeonId = 22,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [23] = {
    DungeonId = 23,
    RewardId = T.RT_2,
    SucRule = "Time",
    UIHideCombo = 1
  },
  [27] = {
    DungeonId = 27,
    RewardId = T.RT_2,
    SucRule = "Time",
    UIHideCombo = 1
  },
  [39] = {
    DungeonId = 39,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [40] = {
    DungeonId = 40,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [41] = {
    DungeonId = 41,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [42] = {
    DungeonId = 42,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [44] = {
    DungeonId = 44,
    RatingRange = T.RT_3,
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1
  },
  [45] = {
    DungeonId = 45,
    RatingRange = T.RT_4,
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1
  },
  [46] = {
    DungeonId = 46,
    RatingRange = T.RT_4,
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1
  },
  [47] = {
    DungeonId = 47,
    RatingRange = T.RT_3,
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1
  },
  [48] = {
    DungeonId = 48,
    RatingRange = T.RT_5,
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1
  },
  [49] = {
    DungeonId = 49,
    RatingRange = T.RT_5,
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1
  },
  [80000] = {
    DungeonId = 80000,
    RatingRange = T.RT_6,
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1
  },
  [80101] = {
    DungeonId = 80101,
    RatingRange = T.RT_6,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [80102] = {
    DungeonId = 80102,
    RatingRange = {
      0,
      40,
      55
    },
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [80201] = {
    DungeonId = 80201,
    RatingRange = {
      0,
      15,
      25
    },
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [80202] = {
    DungeonId = 80202,
    RatingRange = {
      0,
      22,
      44
    },
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [80301] = {
    DungeonId = 80301,
    RatingRange = {
      0,
      90,
      180
    },
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1
  },
  [80302] = {
    DungeonId = 80302,
    RatingRange = {
      0,
      1620,
      1710
    },
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1,
    UIShowType = 1
  },
  [80401] = {
    DungeonId = 80401,
    RatingRange = T.RT_7,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [80402] = {
    DungeonId = 80402,
    RatingRange = T.RT_8,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [80403] = {
    DungeonId = 80403,
    RatingRange = T.RT_9,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [80404] = {
    DungeonId = 80404,
    RatingRange = T.RT_10,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [80501] = {
    DungeonId = 80501,
    RatingRange = T.RT_11,
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1
  },
  [80502] = {
    DungeonId = 80502,
    RatingRange = {
      0,
      1620,
      1740
    },
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1,
    UIShowType = 1
  },
  [80601] = {
    DungeonId = 80601,
    RatingRange = T.RT_11,
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1
  },
  [80602] = {
    DungeonId = 80602,
    RatingRange = T.RT_11,
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1
  },
  [80701] = {
    DungeonId = 80701,
    RewardId = T.RT_1,
    SucRule = "Time",
    UIHideCombo = 1
  },
  [80702] = {
    DungeonId = 80702,
    RewardId = T.RT_1,
    SucRule = "Time",
    UIHideCombo = 1
  },
  [80703] = {
    DungeonId = 80703,
    RewardId = T.RT_1,
    SucRule = "Time",
    UIHideCombo = 1
  },
  [80704] = {
    DungeonId = 80704,
    RewardId = T.RT_1,
    SucRule = "Time",
    UIHideCombo = 1,
    UIShowType = 1
  },
  [80705] = {
    DungeonId = 80705,
    RewardId = T.RT_1,
    SucRule = "Time",
    UIHideCombo = 1,
    UIShowType = 1
  },
  [80706] = {
    DungeonId = 80706,
    RewardId = T.RT_1,
    SucRule = "Time",
    UIHideCombo = 1
  },
  [80801] = {
    DungeonId = 80801,
    RatingRange = T.RT_7,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [80802] = {
    DungeonId = 80802,
    RatingRange = T.RT_12,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [80803] = {
    DungeonId = 80803,
    RatingRange = T.RT_13,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [80804] = {
    DungeonId = 80804,
    RatingRange = T.RT_13,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [80901] = {
    DungeonId = 80901,
    RatingRange = T.RT_14,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [80902] = {
    DungeonId = 80902,
    RatingRange = {
      5,
      15,
      25
    },
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideDes = 1
  },
  [80903] = {
    DungeonId = 80903,
    RatingRange = {
      10,
      25,
      40
    },
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideDes = 1
  },
  [80904] = {
    DungeonId = 80904,
    RatingRange = T.RT_14,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [81001] = {
    DungeonId = 81001,
    RatingRange = {
      100,
      150,
      200
    },
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [81002] = {
    DungeonId = 81002,
    RatingRange = {
      80,
      160,
      240
    },
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [81003] = {
    DungeonId = 81003,
    RatingRange = {
      0,
      1650,
      1740
    },
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1,
    UIShowType = 1
  },
  [81101] = {
    DungeonId = 81101,
    RatingRange = T.RT_5,
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1
  },
  [81102] = {
    DungeonId = 81102,
    RatingRange = T.RT_5,
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1
  },
  [81103] = {
    DungeonId = 81103,
    RatingRange = T.RT_5,
    RewardId = T.RT_2,
    SucRule = "CountDown",
    UIHideCombo = 1
  },
  [81201] = {
    DungeonId = 81201,
    RatingRange = T.RT_8,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [81202] = {
    DungeonId = 81202,
    RatingRange = T.RT_8,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [81203] = {
    DungeonId = 81203,
    RatingRange = T.RT_15,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [81204] = {
    DungeonId = 81204,
    RatingRange = T.RT_16,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [81301] = {
    DungeonId = 81301,
    RatingRange = T.RT_17,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [81302] = {
    DungeonId = 81302,
    RatingRange = T.RT_17,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [81401] = {
    DungeonId = 81401,
    RatingRange = T.RT_17,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [81402] = {
    DungeonId = 81402,
    RatingRange = T.RT_17,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [81403] = {
    DungeonId = 81403,
    RatingRange = T.RT_17,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1
  },
  [81501] = {
    DungeonId = 81501,
    RatingRange = {
      500,
      1500,
      2500
    },
    RewardId = T.RT_18,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [81502] = {
    DungeonId = 81502,
    RatingRange = {
      1000,
      2500,
      4000
    },
    RewardId = T.RT_18,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [81601] = {
    DungeonId = 81601,
    RatingRange = {
      0,
      1000,
      2000
    },
    RewardId = T.RT_18,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [81602] = {
    DungeonId = 81602,
    RatingRange = T.RT_7,
    RewardId = T.RT_18,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [81701] = {
    DungeonId = 81701,
    RatingRange = T.RT_19,
    RewardId = T.RT_18,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [81702] = {
    DungeonId = 81702,
    RatingRange = T.RT_19,
    RewardId = T.RT_18,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [81703] = {
    DungeonId = 81703,
    RatingRange = {
      30,
      50,
      90
    },
    RewardId = T.RT_18,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [81801] = {
    DungeonId = 81801,
    RatingRange = T.RT_5,
    RewardId = T.RT_18,
    SucRule = "CountDown",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [81802] = {
    DungeonId = 81802,
    RatingRange = T.RT_5,
    RewardId = T.RT_18,
    SucRule = "CountDown",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [81901] = {
    DungeonId = 81901,
    RatingRange = T.RT_20,
    RewardId = T.RT_18,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [81902] = {
    DungeonId = 81902,
    RatingRange = T.RT_20,
    RewardId = T.RT_18,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [81903] = {
    DungeonId = 81903,
    RatingRange = T.RT_20,
    RewardId = T.RT_18,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [8040101] = {
    DungeonId = 8040101,
    RatingRange = T.RT_7,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [8040201] = {
    DungeonId = 8040201,
    RatingRange = T.RT_8,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [8040301] = {
    DungeonId = 8040301,
    RatingRange = T.RT_9,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [8040401] = {
    DungeonId = 8040401,
    RatingRange = T.RT_10,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [8080101] = {
    DungeonId = 8080101,
    RatingRange = T.RT_7,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [8080201] = {
    DungeonId = 8080201,
    RatingRange = T.RT_12,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [8080301] = {
    DungeonId = 8080301,
    RatingRange = T.RT_13,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [8080401] = {
    DungeonId = 8080401,
    RatingRange = T.RT_13,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [8120101] = {
    DungeonId = 8120101,
    RatingRange = T.RT_8,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [8120201] = {
    DungeonId = 8120201,
    RatingRange = T.RT_8,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [8120301] = {
    DungeonId = 8120301,
    RatingRange = T.RT_15,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  },
  [8120401] = {
    DungeonId = 8120401,
    RatingRange = T.RT_16,
    RewardId = T.RT_2,
    SucRule = "Score",
    UIHideCombo = 1,
    UIHideFailCond = 1
  }
})
