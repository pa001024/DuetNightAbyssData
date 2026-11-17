local T = {}
T.RT_1 = {140}
T.RT_2 = {140, 150}
T.RT_3 = {150}
T.RT_4 = {160}
T.RT_5 = {160, 170}
T.RT_6 = {170}
T.RT_7 = {170, 180}
T.RT_8 = {180}
T.RT_9 = {180, 200}
T.RT_10 = {130}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("LimitEventRewardCollection", {
  [101012] = {
    EventId = 101012,
    RewardId = 101012,
    ShowVersion = T.RT_1
  },
  [101013] = {
    EventId = 101013,
    RewardId = 101012,
    ShowVersion = T.RT_1
  },
  [101015] = {
    EventId = 101015,
    RewardId = 101015,
    ShowVersion = T.RT_2
  },
  [101016] = {
    EventId = 101016,
    RewardId = 101015,
    ShowVersion = {150, 160}
  },
  [101017] = {
    EventId = 101017,
    RewardId = 101012,
    ShowVersion = T.RT_3
  },
  [101018] = {
    EventId = 101018,
    RewardId = 101012,
    ShowVersion = T.RT_4
  },
  [101019] = {
    EventId = 101019,
    RewardId = 101015,
    ShowVersion = T.RT_5
  },
  [101020] = {
    EventId = 101020,
    RewardId = 101012,
    ShowVersion = T.RT_6
  },
  [101021] = {
    EventId = 101021,
    RewardId = 101015,
    ShowVersion = T.RT_7
  },
  [101022] = {
    EventId = 101022,
    RewardId = 101012,
    ShowVersion = T.RT_8
  },
  [101023] = {
    EventId = 101023,
    RewardId = 101015,
    ShowVersion = T.RT_9
  },
  [102002] = {
    EventId = 102002,
    RewardId = 102002,
    ShowVersion = T.RT_1
  },
  [102003] = {
    EventId = 102003,
    RewardId = 102003,
    ShowVersion = T.RT_3
  },
  [102004] = {
    EventId = 102004,
    RewardId = 102004,
    ShowVersion = T.RT_4
  },
  [102005] = {
    EventId = 102005,
    RewardId = 102005,
    ShowVersion = T.RT_6
  },
  [102006] = {
    EventId = 102006,
    RewardId = 102006,
    ShowVersion = T.RT_8
  },
  [102007] = {
    EventId = 102007,
    RewardId = 102007,
    ShowVersion = T.RT_8
  },
  [103014] = {
    EventId = 103014,
    RewardId = 10301401,
    ShowVersion = T.RT_10
  },
  [103018] = {
    EventId = 103018,
    RewardId = 1030106,
    ShowVersion = T.RT_10
  },
  [103019] = {
    EventId = 103019,
    RewardId = 1030112,
    ShowVersion = T.RT_10
  },
  [103020] = {
    EventId = 103020,
    RewardId = 10302001,
    ShowVersion = T.RT_10
  },
  [103021] = {
    EventId = 103021,
    RewardId = 10302100,
    ShowVersion = T.RT_6
  },
  [103023] = {
    EventId = 103023,
    RewardId = 1030112,
    ShowVersion = T.RT_1
  },
  [103024] = {
    EventId = 103024,
    RewardId = 10302400,
    ShowVersion = T.RT_1
  },
  [103025] = {
    EventId = 103025,
    RewardId = 103025,
    ShowVersion = T.RT_3
  },
  [103026] = {
    EventId = 103026,
    RewardId = 103026,
    ShowVersion = T.RT_3
  },
  [103027] = {
    EventId = 103027,
    RewardId = 103027,
    ShowVersion = T.RT_3
  },
  [103029] = {
    EventId = 103029,
    RewardId = 103029,
    ShowVersion = T.RT_4
  },
  [103030] = {
    EventId = 103030,
    RewardId = 103030,
    ShowVersion = T.RT_4
  },
  [103031] = {
    EventId = 103031,
    RewardId = 103031,
    ShowVersion = T.RT_4
  },
  [103032] = {
    EventId = 103032,
    RewardId = 103032,
    ShowVersion = T.RT_4
  },
  [103036] = {
    EventId = 103036,
    RewardId = 103036,
    ShowVersion = T.RT_6
  },
  [103037] = {
    EventId = 103037,
    RewardId = 103037,
    ShowVersion = T.RT_6
  },
  [103038] = {
    EventId = 103038,
    RewardId = 103038,
    ShowVersion = T.RT_6
  },
  [103039] = {
    EventId = 103039,
    RewardId = 103039,
    ShowVersion = T.RT_8
  },
  [107004] = {
    EventId = 107004,
    RewardId = 107004,
    ShowVersion = T.RT_6
  },
  [108002] = {
    EventId = 108002,
    RewardId = 108002,
    ShowVersion = T.RT_8
  },
  [109003] = {
    EventId = 109003,
    RewardId = 109003,
    ShowVersion = T.RT_2
  },
  [109004] = {
    EventId = 109004,
    RewardId = 109003,
    ShowVersion = T.RT_3
  },
  [111004] = {
    EventId = 111004,
    RewardId = 1030083,
    ShowVersion = T.RT_1
  },
  [111005] = {
    EventId = 111005,
    RewardId = 1030083,
    ShowVersion = T.RT_3
  },
  [111006] = {
    EventId = 111006,
    RewardId = 1030083,
    ShowVersion = T.RT_4
  },
  [111007] = {
    EventId = 111007,
    RewardId = 1030083,
    ShowVersion = T.RT_6
  },
  [111008] = {
    EventId = 111008,
    RewardId = 1030083,
    ShowVersion = T.RT_8
  },
  [112003] = {
    EventId = 112003,
    RewardId = 112003,
    ShowVersion = T.RT_1
  },
  [112004] = {
    EventId = 112004,
    RewardId = 112004,
    ShowVersion = T.RT_3
  },
  [112005] = {
    EventId = 112005,
    RewardId = 112005,
    ShowVersion = T.RT_4
  },
  [112006] = {
    EventId = 112006,
    RewardId = 112005,
    ShowVersion = T.RT_6
  },
  [112007] = {
    EventId = 112007,
    RewardId = 112007,
    ShowVersion = T.RT_8
  },
  [113001] = {
    EventId = 113001,
    RewardId = 113001,
    ShowVersion = T.RT_4
  },
  [121001] = {
    EventId = 121001,
    ShowVersion = T.RT_1
  },
  [121002] = {
    EventId = 121002,
    ShowVersion = T.RT_3
  },
  [121003] = {
    EventId = 121003,
    ShowVersion = T.RT_4
  },
  [121004] = {
    EventId = 121004,
    ShowVersion = T.RT_6
  },
  [121005] = {
    EventId = 121005,
    ShowVersion = T.RT_8
  },
  [1030025] = {
    EventId = 1030025,
    RewardId = 1030025,
    ShowVersion = T.RT_10
  },
  [1030026] = {
    EventId = 1030026,
    RewardId = 1030026,
    ShowVersion = T.RT_10
  },
  [1030029] = {
    EventId = 1030029,
    RewardId = 1030029,
    ShowVersion = T.RT_1
  },
  [1030030] = {
    EventId = 1030030,
    RewardId = 1030030,
    ShowVersion = T.RT_1
  },
  [1030032] = {
    EventId = 1030032,
    RewardId = 1030032,
    ShowVersion = T.RT_3
  },
  [1030033] = {
    EventId = 1030033,
    RewardId = 1030033,
    ShowVersion = T.RT_3
  },
  [1030034] = {
    EventId = 1030034,
    RewardId = 1030034,
    ShowVersion = T.RT_4
  },
  [1030035] = {
    EventId = 1030035,
    RewardId = 1030035,
    ShowVersion = T.RT_4
  },
  [1030036] = {
    EventId = 1030036,
    RewardId = 1030036,
    ShowVersion = T.RT_6
  },
  [1030037] = {
    EventId = 1030037,
    RewardId = 1030037,
    ShowVersion = T.RT_6
  },
  [10300602] = {
    EventId = 10300602,
    RewardId = 1030071,
    ShowVersion = T.RT_1
  },
  [10300603] = {
    EventId = 10300603,
    RewardId = 1030071,
    ShowVersion = T.RT_6
  },
  [10300604] = {
    EventId = 10300604,
    RewardId = 1030071,
    ShowVersion = T.RT_8
  },
  [10301101] = {
    EventId = 10301101,
    RewardId = 1030100,
    ShowVersion = T.RT_1
  },
  [10301601] = {
    EventId = 10301601,
    RewardId = 10301601,
    ShowVersion = T.RT_3
  },
  [10302001] = {
    EventId = 10302001,
    RewardId = 10302002,
    ShowVersion = T.RT_1
  },
  [10302002] = {
    EventId = 10302002,
    RewardId = 10302003,
    ShowVersion = T.RT_3
  },
  [10302003] = {
    EventId = 10302003,
    RewardId = 10302004,
    ShowVersion = T.RT_4
  },
  [10302004] = {
    EventId = 10302004,
    RewardId = 10302005,
    ShowVersion = T.RT_6
  },
  [10302005] = {
    EventId = 10302005,
    RewardId = 10302006,
    ShowVersion = T.RT_8
  },
  [10302101] = {
    EventId = 10302101,
    RewardId = 10302101,
    ShowVersion = {140, 180}
  },
  [10302102] = {
    EventId = 10302102,
    RewardId = 10302102,
    ShowVersion = T.RT_3
  },
  [10302103] = {
    EventId = 10302103,
    RewardId = 10302103,
    ShowVersion = T.RT_5
  },
  [10302104] = {
    EventId = 10302104,
    RewardId = 10302104,
    ShowVersion = T.RT_7
  },
  [10302105] = {
    EventId = 10302105,
    RewardId = 10302105,
    ShowVersion = T.RT_9
  },
  [10302402] = {
    EventId = 10302402,
    RewardId = 10302402,
    ShowVersion = T.RT_4
  },
  [10302403] = {
    EventId = 10302403,
    RewardId = 10302403,
    ShowVersion = T.RT_6
  },
  [10302404] = {
    EventId = 10302404,
    RewardId = 10302404,
    ShowVersion = T.RT_8
  },
  [103009002] = {
    EventId = 103009002,
    ShowVersion = T.RT_10
  },
  [103009006] = {
    EventId = 103009006,
    ShowVersion = T.RT_1
  },
  [103009007] = {
    EventId = 103009007,
    ShowVersion = T.RT_1
  },
  [103009008] = {
    EventId = 103009008,
    ShowVersion = T.RT_3
  },
  [103009009] = {
    EventId = 103009009,
    ShowVersion = T.RT_3
  },
  [103009010] = {
    EventId = 103009010,
    ShowVersion = T.RT_4
  },
  [103009011] = {
    EventId = 103009011,
    ShowVersion = T.RT_4
  },
  [103009012] = {
    EventId = 103009012,
    ShowVersion = T.RT_6
  },
  [103009013] = {
    EventId = 103009013,
    ShowVersion = T.RT_6
  },
  [103009014] = {
    EventId = 103009014,
    ShowVersion = T.RT_8
  },
  [103009015] = {
    EventId = 103009015,
    ShowVersion = T.RT_8
  },
  [105101020] = {
    EventId = 105101020,
    RewardId = 20000,
    ShowVersion = T.RT_1
  },
  [105101021] = {
    EventId = 105101021,
    RewardId = 20000,
    ShowVersion = T.RT_1
  },
  [105101022] = {
    EventId = 105101022,
    RewardId = 20000,
    ShowVersion = T.RT_3
  },
  [105101023] = {
    EventId = 105101023,
    RewardId = 20000,
    ShowVersion = T.RT_4
  },
  [105101024] = {
    EventId = 105101024,
    RewardId = 20000,
    ShowVersion = T.RT_6
  },
  [105102022] = {
    EventId = 105102022,
    RewardId = 20000,
    ShowVersion = T.RT_1
  },
  [105102023] = {
    EventId = 105102023,
    RewardId = 20000,
    ShowVersion = T.RT_1
  },
  [105102024] = {
    EventId = 105102024,
    RewardId = 20000,
    ShowVersion = T.RT_3
  },
  [105102025] = {
    EventId = 105102025,
    RewardId = 20000,
    ShowVersion = T.RT_4
  },
  [105102026] = {
    EventId = 105102026,
    RewardId = 20000,
    ShowVersion = T.RT_6
  },
  [105102027] = {
    EventId = 105102027,
    RewardId = 20002,
    ShowVersion = T.RT_8
  }
})
