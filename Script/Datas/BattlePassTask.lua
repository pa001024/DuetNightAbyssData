local T = {}
T.RT_1 = {10150}
T.RT_2 = {201}
T.RT_3 = {10100}
T.RT_4 = {10116}
T.RT_5 = {30101}
T.RT_6 = {1400101}
T.RT_7 = {10200}
T.RT_8 = {1900101}
T.RT_9 = {11000}
T.RT_10 = {10600}
T.RT_11 = {10201}
T.RT_12 = {50930}
T.RT_13 = {10800}
T.RT_14 = {9000}
T.RT_15 = {10051601}
T.RT_16 = {1400201}
T.RT_17 = {2300101}
T.RT_18 = {11600}
T.RT_19 = {22000}
T.RT_20 = {1500102}
T.RT_21 = {23000}
T.RT_22 = {100101}
T.RT_23 = {22500}
T.RT_24 = {20300}
T.RT_25 = {1080201}
T.RT_26 = {1500110}
T.RT_27 = {1500111}
T.RT_28 = {1000501}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("BattlePassTask", {
  [100001001] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001001",
    BattlePassTaskId = 100001001,
    BattlePassType = "Daily",
    QuestReward = T.RT_1,
    Target = 1,
    TargetId = T.RT_2
  },
  [100001003] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001003",
    BattlePassTaskId = 100001003,
    BattlePassType = "Daily",
    JumpUIId = 31,
    QuestReward = T.RT_3,
    Target = 200,
    TargetId = T.RT_4
  },
  [100001004] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001004",
    BattlePassTaskId = 100001004,
    BattlePassType = "Daily",
    JumpUIId = 20,
    QuestReward = T.RT_3,
    Target = 3,
    TargetId = T.RT_5
  },
  [100001005] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001005",
    BattlePassTaskId = 100001005,
    BattlePassType = "Daily",
    QuestReward = T.RT_3,
    Target = 1,
    TargetId = T.RT_6
  },
  [100001006] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001006",
    BattlePassTaskId = 100001006,
    BattlePassType = "Daily",
    JumpUIId = 21,
    QuestReward = T.RT_7,
    Target = 1,
    TargetId = T.RT_8
  },
  [100001101] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001101",
    BattlePassTaskId = 100001101,
    BattlePassType = "Weekly",
    JumpUIId = 20,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_5
  },
  [100001102] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001102",
    BattlePassTaskId = 100001102,
    BattlePassType = "Weekly",
    QuestReward = T.RT_10,
    Target = 300000,
    TargetId = T.RT_11
  },
  [100001103] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001103",
    BattlePassTaskId = 100001103,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_10,
    Target = 10,
    TargetId = T.RT_12
  },
  [100001104] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001104",
    BattlePassTaskId = 100001104,
    BattlePassType = "Weekly",
    JumpUIId = 13,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_14
  },
  [100001105] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001105",
    BattlePassTaskId = 100001105,
    BattlePassType = "Weekly",
    QuestReward = T.RT_10,
    Target = 1,
    TargetId = T.RT_15
  },
  [100001106] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001106",
    BattlePassTaskId = 100001106,
    BattlePassType = "Weekly",
    QuestReward = T.RT_13,
    Target = 10,
    TargetId = T.RT_6
  },
  [100001107] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001107",
    BattlePassTaskId = 100001107,
    BattlePassType = "Weekly",
    JumpUIId = 50,
    QuestReward = T.RT_10,
    Target = 3,
    TargetId = T.RT_16
  },
  [100001108] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001108",
    BattlePassTaskId = 100001108,
    BattlePassType = "Weekly",
    JumpUIId = 22,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_17
  },
  [100001109] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001109",
    BattlePassTaskId = 100001109,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 6,
    TargetId = T.RT_8
  },
  [100001110] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001110",
    BattlePassTaskId = 100001110,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 12,
    TargetId = T.RT_8
  },
  [100001111] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001111",
    BattlePassTaskId = 100001111,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 18,
    TargetId = T.RT_8
  },
  [100001112] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001112",
    BattlePassTaskId = 100001112,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 24,
    TargetId = T.RT_8
  },
  [100001201] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001201",
    BattlePassTaskId = 100001201,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_20
  },
  [100001202] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001202",
    BattlePassTaskId = 100001202,
    BattlePassType = "Version",
    JumpUIId = 5,
    QuestReward = T.RT_21,
    Target = 40,
    TargetId = T.RT_22
  },
  [100001203] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001203",
    BattlePassTaskId = 100001203,
    BattlePassType = "Version",
    JumpUIId = 11,
    QuestReward = T.RT_23,
    Target = 1,
    TargetId = {70108}
  },
  [100001204] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001204",
    BattlePassTaskId = 100001204,
    BattlePassType = "Version",
    JumpUIId = 17,
    QuestReward = T.RT_23,
    Target = 1,
    TargetId = {70110}
  },
  [100001205] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001205",
    BattlePassTaskId = 100001205,
    BattlePassType = "Version",
    JumpUIId = 32,
    QuestReward = T.RT_23,
    Target = 1,
    TargetId = {1800101}
  },
  [100001206] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100001206",
    BattlePassTaskId = 100001206,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 8,
    TargetId = T.RT_2
  },
  [100001207] = {
    BattlePassId = 100001,
    BattlePassTaskDes = "BattlePass_Task_Des_100002202",
    BattlePassTaskId = 100001207,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 1000,
    TargetId = {2200601},
    TaskUnlockTime = LocalTimeProxy(1762135200)
  },
  [100002001] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001001",
    BattlePassTaskId = 100002001,
    BattlePassType = "Daily",
    QuestReward = T.RT_1,
    Target = 1,
    TargetId = T.RT_2
  },
  [100002003] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001003",
    BattlePassTaskId = 100002003,
    BattlePassType = "Daily",
    JumpUIId = 31,
    QuestReward = T.RT_3,
    Target = 200,
    TargetId = T.RT_4
  },
  [100002004] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001004",
    BattlePassTaskId = 100002004,
    BattlePassType = "Daily",
    JumpUIId = 20,
    QuestReward = T.RT_3,
    Target = 3,
    TargetId = T.RT_5
  },
  [100002005] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001005",
    BattlePassTaskId = 100002005,
    BattlePassType = "Daily",
    QuestReward = T.RT_3,
    Target = 1,
    TargetId = T.RT_6
  },
  [100002006] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001006",
    BattlePassTaskId = 100002006,
    BattlePassType = "Daily",
    JumpUIId = 21,
    QuestReward = T.RT_7,
    Target = 1,
    TargetId = T.RT_8
  },
  [100002101] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001101",
    BattlePassTaskId = 100002101,
    BattlePassType = "Weekly",
    JumpUIId = 20,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_5
  },
  [100002102] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001102",
    BattlePassTaskId = 100002102,
    BattlePassType = "Weekly",
    QuestReward = T.RT_10,
    Target = 300000,
    TargetId = T.RT_11
  },
  [100002103] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001103",
    BattlePassTaskId = 100002103,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_10,
    Target = 10,
    TargetId = T.RT_12
  },
  [100002104] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001104",
    BattlePassTaskId = 100002104,
    BattlePassType = "Weekly",
    JumpUIId = 13,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_14
  },
  [100002105] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001105",
    BattlePassTaskId = 100002105,
    BattlePassType = "Weekly",
    QuestReward = T.RT_10,
    Target = 1,
    TargetId = T.RT_15
  },
  [100002106] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001106",
    BattlePassTaskId = 100002106,
    BattlePassType = "Weekly",
    QuestReward = T.RT_13,
    Target = 10,
    TargetId = T.RT_6
  },
  [100002107] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001107",
    BattlePassTaskId = 100002107,
    BattlePassType = "Weekly",
    JumpUIId = 50,
    QuestReward = T.RT_10,
    Target = 3,
    TargetId = T.RT_16
  },
  [100002108] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001108",
    BattlePassTaskId = 100002108,
    BattlePassType = "Weekly",
    JumpUIId = 22,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_17
  },
  [100002109] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001109",
    BattlePassTaskId = 100002109,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 6,
    TargetId = T.RT_8
  },
  [100002110] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001110",
    BattlePassTaskId = 100002110,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 12,
    TargetId = T.RT_8
  },
  [100002111] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001111",
    BattlePassTaskId = 100002111,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 18,
    TargetId = T.RT_8
  },
  [100002112] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001112",
    BattlePassTaskId = 100002112,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 24,
    TargetId = T.RT_8
  },
  [100002201] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001201",
    BattlePassTaskId = 100002201,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_20
  },
  [100002202] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001202",
    BattlePassTaskId = 100002202,
    BattlePassType = "Version",
    JumpUIId = 5,
    QuestReward = T.RT_21,
    Target = 40,
    TargetId = T.RT_22
  },
  [100002206] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001206",
    BattlePassTaskId = 100002206,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 8,
    TargetId = T.RT_2
  },
  [100002207] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001207",
    BattlePassTaskId = 100002207,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 10,
    TargetId = {2200301},
    TaskUnlockTime = LocalTimeProxy(1765159200)
  },
  [100002208] = {
    BattlePassId = 100002,
    BattlePassTaskDes = "BattlePass_Task_Des_100001209",
    BattlePassTaskId = 100002208,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = {2200501},
    TaskUnlockTime = LocalTimeProxy(1764036000)
  },
  [100003001] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001001",
    BattlePassTaskId = 100003001,
    BattlePassType = "Daily",
    QuestReward = T.RT_1,
    Target = 1,
    TargetId = T.RT_2
  },
  [100003002] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100003002",
    BattlePassTaskId = 100003002,
    BattlePassType = "Daily",
    JumpUIId = 19,
    QuestReward = T.RT_24,
    Target = 10,
    TargetId = T.RT_12
  },
  [100003003] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001003",
    BattlePassTaskId = 100003003,
    BattlePassType = "Daily",
    JumpUIId = 31,
    QuestReward = T.RT_3,
    Target = 200,
    TargetId = T.RT_4
  },
  [100003004] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001004",
    BattlePassTaskId = 100003004,
    BattlePassType = "Daily",
    JumpUIId = 20,
    QuestReward = T.RT_3,
    Target = 3,
    TargetId = T.RT_5
  },
  [100003005] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001005",
    BattlePassTaskId = 100003005,
    BattlePassType = "Daily",
    QuestReward = T.RT_3,
    Target = 1,
    TargetId = T.RT_6
  },
  [100003006] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001006",
    BattlePassTaskId = 100003006,
    BattlePassType = "Daily",
    JumpUIId = 21,
    QuestReward = T.RT_7,
    Target = 1,
    TargetId = T.RT_8
  },
  [100003101] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001101",
    BattlePassTaskId = 100003101,
    BattlePassType = "Weekly",
    JumpUIId = 20,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_5
  },
  [100003102] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001102",
    BattlePassTaskId = 100003102,
    BattlePassType = "Weekly",
    QuestReward = T.RT_10,
    Target = 300000,
    TargetId = T.RT_11
  },
  [100003103] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001103",
    BattlePassTaskId = 100003103,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_10,
    Target = 10,
    TargetId = T.RT_12
  },
  [100003104] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100003104",
    BattlePassTaskId = 100003104,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 50,
    TargetId = T.RT_12
  },
  [100003105] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001104",
    BattlePassTaskId = 100003105,
    BattlePassType = "Weekly",
    JumpUIId = 13,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_14
  },
  [100003106] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001106",
    BattlePassTaskId = 100003106,
    BattlePassType = "Weekly",
    QuestReward = T.RT_13,
    Target = 10,
    TargetId = T.RT_6
  },
  [100003107] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001108",
    BattlePassTaskId = 100003107,
    BattlePassType = "Weekly",
    JumpUIId = 22,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_17
  },
  [100003108] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001109",
    BattlePassTaskId = 100003108,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 6,
    TargetId = T.RT_8
  },
  [100003109] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001110",
    BattlePassTaskId = 100003109,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 12,
    TargetId = T.RT_8
  },
  [100003110] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001111",
    BattlePassTaskId = 100003110,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 18,
    TargetId = T.RT_8
  },
  [100003111] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100003113",
    BattlePassTaskId = 100003111,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 10,
    TargetId = T.RT_25
  },
  [100003112] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100003114",
    BattlePassTaskId = 100003112,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_25
  },
  [100003113] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100003115",
    BattlePassTaskId = 100003113,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 60,
    TargetId = T.RT_25
  },
  [100003201] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001201",
    BattlePassTaskId = 100003201,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_20
  },
  [100003202] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100003202",
    BattlePassTaskId = 100003202,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_26
  },
  [100003203] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001202",
    BattlePassTaskId = 100003203,
    BattlePassType = "Version",
    JumpUIId = 5,
    QuestReward = T.RT_21,
    Target = 40,
    TargetId = T.RT_22
  },
  [100003205] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100001206",
    BattlePassTaskId = 100003205,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 8,
    TargetId = T.RT_2
  },
  [100003207] = {
    BattlePassId = 100003,
    BattlePassTaskDes = "BattlePass_Task_Des_100003207",
    BattlePassTaskId = 100003207,
    BattlePassType = "Version",
    QuestReward = T.RT_21,
    Target = 1,
    TargetId = {10200106}
  },
  [100004001] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100004001",
    BattlePassTaskId = 100004001,
    BattlePassType = "Daily",
    QuestReward = T.RT_24,
    Target = 1,
    TargetId = T.RT_2
  },
  [100004002] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100003002",
    BattlePassTaskId = 100004002,
    BattlePassType = "Daily",
    JumpUIId = 19,
    QuestReward = T.RT_24,
    Target = 10,
    TargetId = T.RT_12
  },
  [100004003] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100001003",
    BattlePassTaskId = 100004003,
    BattlePassType = "Daily",
    JumpUIId = 31,
    QuestReward = T.RT_3,
    Target = 200,
    TargetId = T.RT_4
  },
  [100004004] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100001004",
    BattlePassTaskId = 100004004,
    BattlePassType = "Daily",
    JumpUIId = 20,
    QuestReward = T.RT_3,
    Target = 3,
    TargetId = T.RT_5
  },
  [100004005] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100001005",
    BattlePassTaskId = 100004005,
    BattlePassType = "Daily",
    QuestReward = T.RT_3,
    Target = 1,
    TargetId = T.RT_6
  },
  [100004006] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100001006",
    BattlePassTaskId = 100004006,
    BattlePassType = "Daily",
    JumpUIId = 21,
    QuestReward = T.RT_7,
    Target = 1,
    TargetId = T.RT_8
  },
  [100004100] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100004100",
    BattlePassTaskId = 100004100,
    BattlePassType = "Weekly",
    QuestReward = T.RT_21,
    Target = 5,
    TargetId = T.RT_2
  },
  [100004101] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100001101",
    BattlePassTaskId = 100004101,
    BattlePassType = "Weekly",
    JumpUIId = 20,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_5
  },
  [100004102] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100001102",
    BattlePassTaskId = 100004102,
    BattlePassType = "Weekly",
    QuestReward = T.RT_10,
    Target = 300000,
    TargetId = T.RT_11
  },
  [100004103] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100001103",
    BattlePassTaskId = 100004103,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_10,
    Target = 10,
    TargetId = T.RT_12
  },
  [100004104] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100003104",
    BattlePassTaskId = 100004104,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 50,
    TargetId = T.RT_12
  },
  [100004105] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100001104",
    BattlePassTaskId = 100004105,
    BattlePassType = "Weekly",
    JumpUIId = 13,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_14
  },
  [100004106] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100001106",
    BattlePassTaskId = 100004106,
    BattlePassType = "Weekly",
    QuestReward = T.RT_13,
    Target = 10,
    TargetId = T.RT_6
  },
  [100004107] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100001108",
    BattlePassTaskId = 100004107,
    BattlePassType = "Weekly",
    JumpUIId = 22,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_17
  },
  [100004108] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100001109",
    BattlePassTaskId = 100004108,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 6,
    TargetId = T.RT_8
  },
  [100004109] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100001110",
    BattlePassTaskId = 100004109,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 12,
    TargetId = T.RT_8
  },
  [100004110] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100001111",
    BattlePassTaskId = 100004110,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 18,
    TargetId = T.RT_8
  },
  [100004111] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100003113",
    BattlePassTaskId = 100004111,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 10,
    TargetId = T.RT_25
  },
  [100004112] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100003114",
    BattlePassTaskId = 100004112,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_25
  },
  [100004113] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100003115",
    BattlePassTaskId = 100004113,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 60,
    TargetId = T.RT_25
  },
  [100004201] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100001201",
    BattlePassTaskId = 100004201,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_20
  },
  [100004202] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100003202",
    BattlePassTaskId = 100004202,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_26
  },
  [100004203] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100004203",
    BattlePassTaskId = 100004203,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_21,
    Target = 1,
    TargetId = T.RT_27
  },
  [100004204] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100001206",
    BattlePassTaskId = 100004204,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 8,
    TargetId = T.RT_2
  },
  [100004205] = {
    BattlePassId = 100004,
    BattlePassTaskDes = "BattlePass_Task_Des_100004205",
    BattlePassTaskId = 100004205,
    BattlePassType = "Version",
    JumpUIId = 74,
    QuestReward = T.RT_21,
    Target = 1,
    TargetId = {100004205}
  },
  [100005001] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001001",
    BattlePassTaskId = 100005001,
    BattlePassType = "Daily",
    QuestReward = T.RT_1,
    Target = 1,
    TargetId = T.RT_28
  },
  [100005002] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100003002",
    BattlePassTaskId = 100005002,
    BattlePassType = "Daily",
    JumpUIId = 19,
    QuestReward = T.RT_24,
    Target = 10,
    TargetId = T.RT_12
  },
  [100005003] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001003",
    BattlePassTaskId = 100005003,
    BattlePassType = "Daily",
    JumpUIId = 31,
    QuestReward = T.RT_3,
    Target = 200,
    TargetId = T.RT_4
  },
  [100005004] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001004",
    BattlePassTaskId = 100005004,
    BattlePassType = "Daily",
    JumpUIId = 20,
    QuestReward = T.RT_3,
    Target = 3,
    TargetId = T.RT_5
  },
  [100005005] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001005",
    BattlePassTaskId = 100005005,
    BattlePassType = "Daily",
    QuestReward = T.RT_3,
    Target = 1,
    TargetId = T.RT_6
  },
  [100005006] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001006",
    BattlePassTaskId = 100005006,
    BattlePassType = "Daily",
    JumpUIId = 21,
    QuestReward = T.RT_7,
    Target = 1,
    TargetId = T.RT_8
  },
  [100005101] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001101",
    BattlePassTaskId = 100005101,
    BattlePassType = "Weekly",
    JumpUIId = 20,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_5
  },
  [100005102] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001102",
    BattlePassTaskId = 100005102,
    BattlePassType = "Weekly",
    QuestReward = T.RT_10,
    Target = 300000,
    TargetId = T.RT_11
  },
  [100005103] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001103",
    BattlePassTaskId = 100005103,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_10,
    Target = 10,
    TargetId = T.RT_12
  },
  [100005104] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100003104",
    BattlePassTaskId = 100005104,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 50,
    TargetId = T.RT_12
  },
  [100005105] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001104",
    BattlePassTaskId = 100005105,
    BattlePassType = "Weekly",
    JumpUIId = 13,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_14
  },
  [100005106] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001106",
    BattlePassTaskId = 100005106,
    BattlePassType = "Weekly",
    QuestReward = T.RT_13,
    Target = 10,
    TargetId = T.RT_6
  },
  [100005107] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001108",
    BattlePassTaskId = 100005107,
    BattlePassType = "Weekly",
    JumpUIId = 22,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_17
  },
  [100005108] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001109",
    BattlePassTaskId = 100005108,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 6,
    TargetId = T.RT_8
  },
  [100005109] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001110",
    BattlePassTaskId = 100005109,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 12,
    TargetId = T.RT_8
  },
  [100005110] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001111",
    BattlePassTaskId = 100005110,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 18,
    TargetId = T.RT_8
  },
  [100005111] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100003113",
    BattlePassTaskId = 100005111,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 10,
    TargetId = T.RT_25
  },
  [100005112] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100003114",
    BattlePassTaskId = 100005112,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_25
  },
  [100005113] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100003115",
    BattlePassTaskId = 100005113,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 60,
    TargetId = T.RT_25
  },
  [100005201] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001201",
    BattlePassTaskId = 100005201,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_20
  },
  [100005202] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100003202",
    BattlePassTaskId = 100005202,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_26
  },
  [100005203] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001202",
    BattlePassTaskId = 100005203,
    BattlePassType = "Version",
    JumpUIId = 5,
    QuestReward = T.RT_21,
    Target = 40,
    TargetId = T.RT_22
  },
  [100005204] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100005204",
    BattlePassTaskId = 100005204,
    BattlePassType = "Version",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 70,
    TargetId = T.RT_12
  },
  [100005205] = {
    BattlePassId = 100005,
    BattlePassTaskDes = "BattlePass_Task_Des_100001206",
    BattlePassTaskId = 100005205,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 8,
    TargetId = T.RT_28
  },
  [100006001] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100001001",
    BattlePassTaskId = 100006001,
    BattlePassType = "Daily",
    QuestReward = T.RT_1,
    Target = 1,
    TargetId = T.RT_28
  },
  [100006002] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100003002",
    BattlePassTaskId = 100006002,
    BattlePassType = "Daily",
    JumpUIId = 19,
    QuestReward = T.RT_24,
    Target = 10,
    TargetId = T.RT_12
  },
  [100006003] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100001003",
    BattlePassTaskId = 100006003,
    BattlePassType = "Daily",
    JumpUIId = 31,
    QuestReward = T.RT_3,
    Target = 200,
    TargetId = T.RT_4
  },
  [100006004] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100001004",
    BattlePassTaskId = 100006004,
    BattlePassType = "Daily",
    JumpUIId = 20,
    QuestReward = T.RT_3,
    Target = 3,
    TargetId = T.RT_5
  },
  [100006005] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100001005",
    BattlePassTaskId = 100006005,
    BattlePassType = "Daily",
    QuestReward = T.RT_3,
    Target = 1,
    TargetId = T.RT_6
  },
  [100006006] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100001006",
    BattlePassTaskId = 100006006,
    BattlePassType = "Daily",
    JumpUIId = 21,
    QuestReward = T.RT_7,
    Target = 1,
    TargetId = T.RT_8
  },
  [100006101] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100001101",
    BattlePassTaskId = 100006101,
    BattlePassType = "Weekly",
    JumpUIId = 20,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_5
  },
  [100006102] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100001102",
    BattlePassTaskId = 100006102,
    BattlePassType = "Weekly",
    QuestReward = T.RT_10,
    Target = 300000,
    TargetId = T.RT_11
  },
  [100006103] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100001103",
    BattlePassTaskId = 100006103,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_10,
    Target = 10,
    TargetId = T.RT_12
  },
  [100006104] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100003104",
    BattlePassTaskId = 100006104,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 50,
    TargetId = T.RT_12
  },
  [100006105] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100001104",
    BattlePassTaskId = 100006105,
    BattlePassType = "Weekly",
    JumpUIId = 13,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_14
  },
  [100006106] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100001106",
    BattlePassTaskId = 100006106,
    BattlePassType = "Weekly",
    QuestReward = T.RT_13,
    Target = 10,
    TargetId = T.RT_6
  },
  [100006107] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100001108",
    BattlePassTaskId = 100006107,
    BattlePassType = "Weekly",
    JumpUIId = 22,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_17
  },
  [100006108] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100001109",
    BattlePassTaskId = 100006108,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 6,
    TargetId = T.RT_8
  },
  [100006109] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100001110",
    BattlePassTaskId = 100006109,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 12,
    TargetId = T.RT_8
  },
  [100006110] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100001111",
    BattlePassTaskId = 100006110,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 18,
    TargetId = T.RT_8
  },
  [100006111] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100003113",
    BattlePassTaskId = 100006111,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 10,
    TargetId = T.RT_25
  },
  [100006112] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100003114",
    BattlePassTaskId = 100006112,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_25
  },
  [100006113] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100003115",
    BattlePassTaskId = 100006113,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 60,
    TargetId = T.RT_25
  },
  [100006201] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100001201",
    BattlePassTaskId = 100006201,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_20
  },
  [100006202] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100003202",
    BattlePassTaskId = 100006202,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_26
  },
  [100006203] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100004203",
    BattlePassTaskId = 100006203,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_21,
    Target = 1,
    TargetId = T.RT_27
  },
  [100006204] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100005204",
    BattlePassTaskId = 100006204,
    BattlePassType = "Version",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 70,
    TargetId = T.RT_12
  },
  [100006205] = {
    BattlePassId = 100006,
    BattlePassTaskDes = "BattlePass_Task_Des_100001206",
    BattlePassTaskId = 100006205,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 8,
    TargetId = T.RT_28
  },
  [100007001] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100001001",
    BattlePassTaskId = 100007001,
    BattlePassType = "Daily",
    QuestReward = T.RT_1,
    Target = 1,
    TargetId = T.RT_28
  },
  [100007002] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100003002",
    BattlePassTaskId = 100007002,
    BattlePassType = "Daily",
    JumpUIId = 19,
    QuestReward = T.RT_24,
    Target = 10,
    TargetId = T.RT_12
  },
  [100007003] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100001003",
    BattlePassTaskId = 100007003,
    BattlePassType = "Daily",
    JumpUIId = 31,
    QuestReward = T.RT_3,
    Target = 200,
    TargetId = T.RT_4
  },
  [100007004] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100001004",
    BattlePassTaskId = 100007004,
    BattlePassType = "Daily",
    JumpUIId = 20,
    QuestReward = T.RT_3,
    Target = 3,
    TargetId = T.RT_5
  },
  [100007005] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100001005",
    BattlePassTaskId = 100007005,
    BattlePassType = "Daily",
    QuestReward = T.RT_3,
    Target = 1,
    TargetId = T.RT_6
  },
  [100007006] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100001006",
    BattlePassTaskId = 100007006,
    BattlePassType = "Daily",
    JumpUIId = 21,
    QuestReward = T.RT_7,
    Target = 1,
    TargetId = T.RT_8
  },
  [100007101] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100001101",
    BattlePassTaskId = 100007101,
    BattlePassType = "Weekly",
    JumpUIId = 20,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_5
  },
  [100007102] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100001102",
    BattlePassTaskId = 100007102,
    BattlePassType = "Weekly",
    QuestReward = T.RT_10,
    Target = 300000,
    TargetId = T.RT_11
  },
  [100007103] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100001103",
    BattlePassTaskId = 100007103,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_10,
    Target = 10,
    TargetId = T.RT_12
  },
  [100007104] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100003104",
    BattlePassTaskId = 100007104,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 50,
    TargetId = T.RT_12
  },
  [100007105] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100001104",
    BattlePassTaskId = 100007105,
    BattlePassType = "Weekly",
    JumpUIId = 13,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_14
  },
  [100007106] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100001106",
    BattlePassTaskId = 100007106,
    BattlePassType = "Weekly",
    QuestReward = T.RT_13,
    Target = 10,
    TargetId = T.RT_6
  },
  [100007107] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100001108",
    BattlePassTaskId = 100007107,
    BattlePassType = "Weekly",
    JumpUIId = 22,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_17
  },
  [100007108] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100001109",
    BattlePassTaskId = 100007108,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 6,
    TargetId = T.RT_8
  },
  [100007109] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100001110",
    BattlePassTaskId = 100007109,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 12,
    TargetId = T.RT_8
  },
  [100007110] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100001111",
    BattlePassTaskId = 100007110,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 18,
    TargetId = T.RT_8
  },
  [100007111] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100003113",
    BattlePassTaskId = 100007111,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 10,
    TargetId = T.RT_25
  },
  [100007112] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100003114",
    BattlePassTaskId = 100007112,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_25
  },
  [100007113] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100003115",
    BattlePassTaskId = 100007113,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 60,
    TargetId = T.RT_25
  },
  [100007201] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100001201",
    BattlePassTaskId = 100007201,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_20
  },
  [100007202] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100003202",
    BattlePassTaskId = 100007202,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_26
  },
  [100007203] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100004203",
    BattlePassTaskId = 100007203,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_21,
    Target = 1,
    TargetId = T.RT_27
  },
  [100007204] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100005204",
    BattlePassTaskId = 100007204,
    BattlePassType = "Version",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 70,
    TargetId = T.RT_12
  },
  [100007205] = {
    BattlePassId = 100007,
    BattlePassTaskDes = "BattlePass_Task_Des_100001206",
    BattlePassTaskId = 100007205,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 8,
    TargetId = T.RT_28
  },
  [100008001] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100001001",
    BattlePassTaskId = 100008001,
    BattlePassType = "Daily",
    QuestReward = T.RT_1,
    Target = 1,
    TargetId = T.RT_28
  },
  [100008002] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100003002",
    BattlePassTaskId = 100008002,
    BattlePassType = "Daily",
    JumpUIId = 19,
    QuestReward = T.RT_24,
    Target = 10,
    TargetId = T.RT_12
  },
  [100008003] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100001003",
    BattlePassTaskId = 100008003,
    BattlePassType = "Daily",
    JumpUIId = 31,
    QuestReward = T.RT_3,
    Target = 200,
    TargetId = T.RT_4
  },
  [100008004] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100001004",
    BattlePassTaskId = 100008004,
    BattlePassType = "Daily",
    JumpUIId = 20,
    QuestReward = T.RT_3,
    Target = 3,
    TargetId = T.RT_5
  },
  [100008005] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100001005",
    BattlePassTaskId = 100008005,
    BattlePassType = "Daily",
    QuestReward = T.RT_3,
    Target = 1,
    TargetId = T.RT_6
  },
  [100008006] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100001006",
    BattlePassTaskId = 100008006,
    BattlePassType = "Daily",
    JumpUIId = 21,
    QuestReward = T.RT_7,
    Target = 1,
    TargetId = T.RT_8
  },
  [100008101] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100001101",
    BattlePassTaskId = 100008101,
    BattlePassType = "Weekly",
    JumpUIId = 20,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_5
  },
  [100008102] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100001102",
    BattlePassTaskId = 100008102,
    BattlePassType = "Weekly",
    QuestReward = T.RT_10,
    Target = 300000,
    TargetId = T.RT_11
  },
  [100008103] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100001103",
    BattlePassTaskId = 100008103,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_10,
    Target = 10,
    TargetId = T.RT_12
  },
  [100008104] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100003104",
    BattlePassTaskId = 100008104,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 50,
    TargetId = T.RT_12
  },
  [100008105] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100001104",
    BattlePassTaskId = 100008105,
    BattlePassType = "Weekly",
    JumpUIId = 13,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_14
  },
  [100008106] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100001106",
    BattlePassTaskId = 100008106,
    BattlePassType = "Weekly",
    QuestReward = T.RT_13,
    Target = 10,
    TargetId = T.RT_6
  },
  [100008107] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100001108",
    BattlePassTaskId = 100008107,
    BattlePassType = "Weekly",
    JumpUIId = 22,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_17
  },
  [100008108] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100001109",
    BattlePassTaskId = 100008108,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 6,
    TargetId = T.RT_8
  },
  [100008109] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100001110",
    BattlePassTaskId = 100008109,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 12,
    TargetId = T.RT_8
  },
  [100008110] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100001111",
    BattlePassTaskId = 100008110,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 18,
    TargetId = T.RT_8
  },
  [100008111] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100003113",
    BattlePassTaskId = 100008111,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 10,
    TargetId = T.RT_25
  },
  [100008112] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100003114",
    BattlePassTaskId = 100008112,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_25
  },
  [100008113] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100003115",
    BattlePassTaskId = 100008113,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 60,
    TargetId = T.RT_25
  },
  [100008201] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100001201",
    BattlePassTaskId = 100008201,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_20
  },
  [100008202] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100003202",
    BattlePassTaskId = 100008202,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_26
  },
  [100008203] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100004203",
    BattlePassTaskId = 100008203,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_21,
    Target = 1,
    TargetId = T.RT_27
  },
  [100008204] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100005204",
    BattlePassTaskId = 100008204,
    BattlePassType = "Version",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 70,
    TargetId = T.RT_12
  },
  [100008205] = {
    BattlePassId = 100008,
    BattlePassTaskDes = "BattlePass_Task_Des_100001206",
    BattlePassTaskId = 100008205,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 8,
    TargetId = T.RT_28
  },
  [100009001] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100001001",
    BattlePassTaskId = 100009001,
    BattlePassType = "Daily",
    QuestReward = T.RT_1,
    Target = 1,
    TargetId = T.RT_28
  },
  [100009002] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100003002",
    BattlePassTaskId = 100009002,
    BattlePassType = "Daily",
    JumpUIId = 19,
    QuestReward = T.RT_24,
    Target = 10,
    TargetId = T.RT_12
  },
  [100009003] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100001003",
    BattlePassTaskId = 100009003,
    BattlePassType = "Daily",
    JumpUIId = 31,
    QuestReward = T.RT_3,
    Target = 200,
    TargetId = T.RT_4
  },
  [100009004] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100001004",
    BattlePassTaskId = 100009004,
    BattlePassType = "Daily",
    JumpUIId = 20,
    QuestReward = T.RT_3,
    Target = 3,
    TargetId = T.RT_5
  },
  [100009005] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100001005",
    BattlePassTaskId = 100009005,
    BattlePassType = "Daily",
    QuestReward = T.RT_3,
    Target = 1,
    TargetId = T.RT_6
  },
  [100009006] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100001006",
    BattlePassTaskId = 100009006,
    BattlePassType = "Daily",
    JumpUIId = 21,
    QuestReward = T.RT_7,
    Target = 1,
    TargetId = T.RT_8
  },
  [100009101] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100001101",
    BattlePassTaskId = 100009101,
    BattlePassType = "Weekly",
    JumpUIId = 20,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_5
  },
  [100009102] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100001102",
    BattlePassTaskId = 100009102,
    BattlePassType = "Weekly",
    QuestReward = T.RT_10,
    Target = 300000,
    TargetId = T.RT_11
  },
  [100009103] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100001103",
    BattlePassTaskId = 100009103,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_10,
    Target = 10,
    TargetId = T.RT_12
  },
  [100009104] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100003104",
    BattlePassTaskId = 100009104,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 50,
    TargetId = T.RT_12
  },
  [100009105] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100001104",
    BattlePassTaskId = 100009105,
    BattlePassType = "Weekly",
    JumpUIId = 13,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_14
  },
  [100009106] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100001106",
    BattlePassTaskId = 100009106,
    BattlePassType = "Weekly",
    QuestReward = T.RT_13,
    Target = 10,
    TargetId = T.RT_6
  },
  [100009107] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100001108",
    BattlePassTaskId = 100009107,
    BattlePassType = "Weekly",
    JumpUIId = 22,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_17
  },
  [100009108] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100001109",
    BattlePassTaskId = 100009108,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 6,
    TargetId = T.RT_8
  },
  [100009109] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100001110",
    BattlePassTaskId = 100009109,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 12,
    TargetId = T.RT_8
  },
  [100009110] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100001111",
    BattlePassTaskId = 100009110,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 18,
    TargetId = T.RT_8
  },
  [100009111] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100003113",
    BattlePassTaskId = 100009111,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 10,
    TargetId = T.RT_25
  },
  [100009112] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100003114",
    BattlePassTaskId = 100009112,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_25
  },
  [100009113] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100003115",
    BattlePassTaskId = 100009113,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 60,
    TargetId = T.RT_25
  },
  [100009201] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100001201",
    BattlePassTaskId = 100009201,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_20
  },
  [100009202] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100003202",
    BattlePassTaskId = 100009202,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_26
  },
  [100009203] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100004203",
    BattlePassTaskId = 100009203,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_21,
    Target = 1,
    TargetId = T.RT_27
  },
  [100009204] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100005204",
    BattlePassTaskId = 100009204,
    BattlePassType = "Version",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 70,
    TargetId = T.RT_12
  },
  [100009205] = {
    BattlePassId = 100009,
    BattlePassTaskDes = "BattlePass_Task_Des_100001206",
    BattlePassTaskId = 100009205,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 8,
    TargetId = T.RT_28
  },
  [100010001] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100001001",
    BattlePassTaskId = 100010001,
    BattlePassType = "Daily",
    QuestReward = T.RT_1,
    Target = 1,
    TargetId = T.RT_28
  },
  [100010002] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100003002",
    BattlePassTaskId = 100010002,
    BattlePassType = "Daily",
    JumpUIId = 19,
    QuestReward = T.RT_24,
    Target = 10,
    TargetId = T.RT_12
  },
  [100010003] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100001003",
    BattlePassTaskId = 100010003,
    BattlePassType = "Daily",
    JumpUIId = 31,
    QuestReward = T.RT_3,
    Target = 200,
    TargetId = T.RT_4
  },
  [100010004] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100001004",
    BattlePassTaskId = 100010004,
    BattlePassType = "Daily",
    JumpUIId = 20,
    QuestReward = T.RT_3,
    Target = 3,
    TargetId = T.RT_5
  },
  [100010005] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100001005",
    BattlePassTaskId = 100010005,
    BattlePassType = "Daily",
    QuestReward = T.RT_3,
    Target = 1,
    TargetId = T.RT_6
  },
  [100010006] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100001006",
    BattlePassTaskId = 100010006,
    BattlePassType = "Daily",
    JumpUIId = 21,
    QuestReward = T.RT_7,
    Target = 1,
    TargetId = T.RT_8
  },
  [100010101] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100001101",
    BattlePassTaskId = 100010101,
    BattlePassType = "Weekly",
    JumpUIId = 20,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_5
  },
  [100010102] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100001102",
    BattlePassTaskId = 100010102,
    BattlePassType = "Weekly",
    QuestReward = T.RT_10,
    Target = 300000,
    TargetId = T.RT_11
  },
  [100010103] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100001103",
    BattlePassTaskId = 100010103,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_10,
    Target = 10,
    TargetId = T.RT_12
  },
  [100010104] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100003104",
    BattlePassTaskId = 100010104,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 50,
    TargetId = T.RT_12
  },
  [100010105] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100001104",
    BattlePassTaskId = 100010105,
    BattlePassType = "Weekly",
    JumpUIId = 13,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_14
  },
  [100010106] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100001106",
    BattlePassTaskId = 100010106,
    BattlePassType = "Weekly",
    QuestReward = T.RT_13,
    Target = 10,
    TargetId = T.RT_6
  },
  [100010107] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100001108",
    BattlePassTaskId = 100010107,
    BattlePassType = "Weekly",
    JumpUIId = 22,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_17
  },
  [100010108] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100001109",
    BattlePassTaskId = 100010108,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 6,
    TargetId = T.RT_8
  },
  [100010109] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100001110",
    BattlePassTaskId = 100010109,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 12,
    TargetId = T.RT_8
  },
  [100010110] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100001111",
    BattlePassTaskId = 100010110,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 18,
    TargetId = T.RT_8
  },
  [100010111] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100003113",
    BattlePassTaskId = 100010111,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 10,
    TargetId = T.RT_25
  },
  [100010112] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100003114",
    BattlePassTaskId = 100010112,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_25
  },
  [100010113] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100003115",
    BattlePassTaskId = 100010113,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 60,
    TargetId = T.RT_25
  },
  [100010201] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100001201",
    BattlePassTaskId = 100010201,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_20
  },
  [100010202] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100003202",
    BattlePassTaskId = 100010202,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_26
  },
  [100010203] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100004203",
    BattlePassTaskId = 100010203,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_21,
    Target = 1,
    TargetId = T.RT_27
  },
  [100010204] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100005204",
    BattlePassTaskId = 100010204,
    BattlePassType = "Version",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 70,
    TargetId = T.RT_12
  },
  [100010205] = {
    BattlePassId = 100010,
    BattlePassTaskDes = "BattlePass_Task_Des_100001206",
    BattlePassTaskId = 100010205,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 8,
    TargetId = T.RT_28
  },
  [100011001] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100001001",
    BattlePassTaskId = 100011001,
    BattlePassType = "Daily",
    QuestReward = T.RT_1,
    Target = 1,
    TargetId = T.RT_28
  },
  [100011002] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100003002",
    BattlePassTaskId = 100011002,
    BattlePassType = "Daily",
    JumpUIId = 19,
    QuestReward = T.RT_24,
    Target = 10,
    TargetId = T.RT_12
  },
  [100011003] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100001003",
    BattlePassTaskId = 100011003,
    BattlePassType = "Daily",
    JumpUIId = 31,
    QuestReward = T.RT_3,
    Target = 200,
    TargetId = T.RT_4
  },
  [100011004] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100001004",
    BattlePassTaskId = 100011004,
    BattlePassType = "Daily",
    JumpUIId = 20,
    QuestReward = T.RT_3,
    Target = 3,
    TargetId = T.RT_5
  },
  [100011005] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100001005",
    BattlePassTaskId = 100011005,
    BattlePassType = "Daily",
    QuestReward = T.RT_3,
    Target = 1,
    TargetId = T.RT_6
  },
  [100011006] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100001006",
    BattlePassTaskId = 100011006,
    BattlePassType = "Daily",
    JumpUIId = 21,
    QuestReward = T.RT_7,
    Target = 1,
    TargetId = T.RT_8
  },
  [100011101] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100001101",
    BattlePassTaskId = 100011101,
    BattlePassType = "Weekly",
    JumpUIId = 20,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_5
  },
  [100011102] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100001102",
    BattlePassTaskId = 100011102,
    BattlePassType = "Weekly",
    QuestReward = T.RT_10,
    Target = 300000,
    TargetId = T.RT_11
  },
  [100011103] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100001103",
    BattlePassTaskId = 100011103,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_10,
    Target = 10,
    TargetId = T.RT_12
  },
  [100011104] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100003104",
    BattlePassTaskId = 100011104,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 50,
    TargetId = T.RT_12
  },
  [100011105] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100001104",
    BattlePassTaskId = 100011105,
    BattlePassType = "Weekly",
    JumpUIId = 13,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_14
  },
  [100011106] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100001106",
    BattlePassTaskId = 100011106,
    BattlePassType = "Weekly",
    QuestReward = T.RT_13,
    Target = 10,
    TargetId = T.RT_6
  },
  [100011107] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100001108",
    BattlePassTaskId = 100011107,
    BattlePassType = "Weekly",
    JumpUIId = 22,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_17
  },
  [100011108] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100001109",
    BattlePassTaskId = 100011108,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 6,
    TargetId = T.RT_8
  },
  [100011109] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100001110",
    BattlePassTaskId = 100011109,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 12,
    TargetId = T.RT_8
  },
  [100011110] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100001111",
    BattlePassTaskId = 100011110,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 18,
    TargetId = T.RT_8
  },
  [100011111] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100003113",
    BattlePassTaskId = 100011111,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 10,
    TargetId = T.RT_25
  },
  [100011112] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100003114",
    BattlePassTaskId = 100011112,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_25
  },
  [100011113] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100003115",
    BattlePassTaskId = 100011113,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 60,
    TargetId = T.RT_25
  },
  [100011201] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100001201",
    BattlePassTaskId = 100011201,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_20
  },
  [100011202] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100003202",
    BattlePassTaskId = 100011202,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_26
  },
  [100011203] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100004203",
    BattlePassTaskId = 100011203,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_21,
    Target = 1,
    TargetId = T.RT_27
  },
  [100011204] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100005204",
    BattlePassTaskId = 100011204,
    BattlePassType = "Version",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 70,
    TargetId = T.RT_12
  },
  [100011205] = {
    BattlePassId = 100011,
    BattlePassTaskDes = "BattlePass_Task_Des_100001206",
    BattlePassTaskId = 100011205,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 8,
    TargetId = T.RT_28
  },
  [100012001] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100001001",
    BattlePassTaskId = 100012001,
    BattlePassType = "Daily",
    QuestReward = T.RT_1,
    Target = 1,
    TargetId = T.RT_28
  },
  [100012002] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100003002",
    BattlePassTaskId = 100012002,
    BattlePassType = "Daily",
    JumpUIId = 19,
    QuestReward = T.RT_24,
    Target = 10,
    TargetId = T.RT_12
  },
  [100012003] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100001003",
    BattlePassTaskId = 100012003,
    BattlePassType = "Daily",
    JumpUIId = 31,
    QuestReward = T.RT_3,
    Target = 200,
    TargetId = T.RT_4
  },
  [100012004] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100001004",
    BattlePassTaskId = 100012004,
    BattlePassType = "Daily",
    JumpUIId = 20,
    QuestReward = T.RT_3,
    Target = 3,
    TargetId = T.RT_5
  },
  [100012005] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100001005",
    BattlePassTaskId = 100012005,
    BattlePassType = "Daily",
    QuestReward = T.RT_3,
    Target = 1,
    TargetId = T.RT_6
  },
  [100012006] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100001006",
    BattlePassTaskId = 100012006,
    BattlePassType = "Daily",
    JumpUIId = 21,
    QuestReward = T.RT_7,
    Target = 1,
    TargetId = T.RT_8
  },
  [100012101] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100001101",
    BattlePassTaskId = 100012101,
    BattlePassType = "Weekly",
    JumpUIId = 20,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_5
  },
  [100012102] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100001102",
    BattlePassTaskId = 100012102,
    BattlePassType = "Weekly",
    QuestReward = T.RT_10,
    Target = 300000,
    TargetId = T.RT_11
  },
  [100012103] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100001103",
    BattlePassTaskId = 100012103,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_10,
    Target = 10,
    TargetId = T.RT_12
  },
  [100012104] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100003104",
    BattlePassTaskId = 100012104,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 50,
    TargetId = T.RT_12
  },
  [100012105] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100001104",
    BattlePassTaskId = 100012105,
    BattlePassType = "Weekly",
    JumpUIId = 13,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_14
  },
  [100012106] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100001106",
    BattlePassTaskId = 100012106,
    BattlePassType = "Weekly",
    QuestReward = T.RT_13,
    Target = 10,
    TargetId = T.RT_6
  },
  [100012107] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100001108",
    BattlePassTaskId = 100012107,
    BattlePassType = "Weekly",
    JumpUIId = 22,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_17
  },
  [100012108] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100001109",
    BattlePassTaskId = 100012108,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 6,
    TargetId = T.RT_8
  },
  [100012109] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100001110",
    BattlePassTaskId = 100012109,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 12,
    TargetId = T.RT_8
  },
  [100012110] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100001111",
    BattlePassTaskId = 100012110,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 18,
    TargetId = T.RT_8
  },
  [100012111] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100003113",
    BattlePassTaskId = 100012111,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 10,
    TargetId = T.RT_25
  },
  [100012112] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100003114",
    BattlePassTaskId = 100012112,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_25
  },
  [100012113] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100003115",
    BattlePassTaskId = 100012113,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 60,
    TargetId = T.RT_25
  },
  [100012201] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100001201",
    BattlePassTaskId = 100012201,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_20
  },
  [100012202] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100003202",
    BattlePassTaskId = 100012202,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_26
  },
  [100012203] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100004203",
    BattlePassTaskId = 100012203,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_21,
    Target = 1,
    TargetId = T.RT_27
  },
  [100012204] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100005204",
    BattlePassTaskId = 100012204,
    BattlePassType = "Version",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 70,
    TargetId = T.RT_12
  },
  [100012205] = {
    BattlePassId = 100012,
    BattlePassTaskDes = "BattlePass_Task_Des_100001206",
    BattlePassTaskId = 100012205,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 8,
    TargetId = T.RT_28
  },
  [100013001] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100001001",
    BattlePassTaskId = 100013001,
    BattlePassType = "Daily",
    QuestReward = T.RT_1,
    Target = 1,
    TargetId = T.RT_28
  },
  [100013002] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100003002",
    BattlePassTaskId = 100013002,
    BattlePassType = "Daily",
    JumpUIId = 19,
    QuestReward = T.RT_24,
    Target = 10,
    TargetId = T.RT_12
  },
  [100013003] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100001003",
    BattlePassTaskId = 100013003,
    BattlePassType = "Daily",
    JumpUIId = 31,
    QuestReward = T.RT_3,
    Target = 200,
    TargetId = T.RT_4
  },
  [100013004] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100001004",
    BattlePassTaskId = 100013004,
    BattlePassType = "Daily",
    JumpUIId = 20,
    QuestReward = T.RT_3,
    Target = 3,
    TargetId = T.RT_5
  },
  [100013005] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100001005",
    BattlePassTaskId = 100013005,
    BattlePassType = "Daily",
    QuestReward = T.RT_3,
    Target = 1,
    TargetId = T.RT_6
  },
  [100013006] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100001006",
    BattlePassTaskId = 100013006,
    BattlePassType = "Daily",
    JumpUIId = 21,
    QuestReward = T.RT_7,
    Target = 1,
    TargetId = T.RT_8
  },
  [100013101] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100001101",
    BattlePassTaskId = 100013101,
    BattlePassType = "Weekly",
    JumpUIId = 20,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_5
  },
  [100013102] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100001102",
    BattlePassTaskId = 100013102,
    BattlePassType = "Weekly",
    QuestReward = T.RT_10,
    Target = 300000,
    TargetId = T.RT_11
  },
  [100013103] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100001103",
    BattlePassTaskId = 100013103,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_10,
    Target = 10,
    TargetId = T.RT_12
  },
  [100013104] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100003104",
    BattlePassTaskId = 100013104,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 50,
    TargetId = T.RT_12
  },
  [100013105] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100001104",
    BattlePassTaskId = 100013105,
    BattlePassType = "Weekly",
    JumpUIId = 13,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_14
  },
  [100013106] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100001106",
    BattlePassTaskId = 100013106,
    BattlePassType = "Weekly",
    QuestReward = T.RT_13,
    Target = 10,
    TargetId = T.RT_6
  },
  [100013107] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100001108",
    BattlePassTaskId = 100013107,
    BattlePassType = "Weekly",
    JumpUIId = 22,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_17
  },
  [100013108] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100001109",
    BattlePassTaskId = 100013108,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 6,
    TargetId = T.RT_8
  },
  [100013109] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100001110",
    BattlePassTaskId = 100013109,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 12,
    TargetId = T.RT_8
  },
  [100013110] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100001111",
    BattlePassTaskId = 100013110,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 18,
    TargetId = T.RT_8
  },
  [100013111] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100003113",
    BattlePassTaskId = 100013111,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 10,
    TargetId = T.RT_25
  },
  [100013112] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100003114",
    BattlePassTaskId = 100013112,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_25
  },
  [100013113] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100003115",
    BattlePassTaskId = 100013113,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 60,
    TargetId = T.RT_25
  },
  [100013201] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100001201",
    BattlePassTaskId = 100013201,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_20
  },
  [100013202] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100003202",
    BattlePassTaskId = 100013202,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_26
  },
  [100013203] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100004203",
    BattlePassTaskId = 100013203,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_21,
    Target = 1,
    TargetId = T.RT_27
  },
  [100013204] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100005204",
    BattlePassTaskId = 100013204,
    BattlePassType = "Version",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 70,
    TargetId = T.RT_12
  },
  [100013205] = {
    BattlePassId = 100013,
    BattlePassTaskDes = "BattlePass_Task_Des_100001206",
    BattlePassTaskId = 100013205,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 8,
    TargetId = T.RT_28
  },
  [100014001] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100001001",
    BattlePassTaskId = 100014001,
    BattlePassType = "Daily",
    QuestReward = T.RT_1,
    Target = 1,
    TargetId = T.RT_28
  },
  [100014002] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100003002",
    BattlePassTaskId = 100014002,
    BattlePassType = "Daily",
    JumpUIId = 19,
    QuestReward = T.RT_24,
    Target = 10,
    TargetId = T.RT_12
  },
  [100014003] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100001003",
    BattlePassTaskId = 100014003,
    BattlePassType = "Daily",
    JumpUIId = 31,
    QuestReward = T.RT_3,
    Target = 200,
    TargetId = T.RT_4
  },
  [100014004] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100001004",
    BattlePassTaskId = 100014004,
    BattlePassType = "Daily",
    JumpUIId = 20,
    QuestReward = T.RT_3,
    Target = 3,
    TargetId = T.RT_5
  },
  [100014005] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100001005",
    BattlePassTaskId = 100014005,
    BattlePassType = "Daily",
    QuestReward = T.RT_3,
    Target = 1,
    TargetId = T.RT_6
  },
  [100014006] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100001006",
    BattlePassTaskId = 100014006,
    BattlePassType = "Daily",
    JumpUIId = 21,
    QuestReward = T.RT_7,
    Target = 1,
    TargetId = T.RT_8
  },
  [100014101] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100001101",
    BattlePassTaskId = 100014101,
    BattlePassType = "Weekly",
    JumpUIId = 20,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_5
  },
  [100014102] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100001102",
    BattlePassTaskId = 100014102,
    BattlePassType = "Weekly",
    QuestReward = T.RT_10,
    Target = 300000,
    TargetId = T.RT_11
  },
  [100014103] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100001103",
    BattlePassTaskId = 100014103,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_10,
    Target = 10,
    TargetId = T.RT_12
  },
  [100014104] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100003104",
    BattlePassTaskId = 100014104,
    BattlePassType = "Weekly",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 50,
    TargetId = T.RT_12
  },
  [100014105] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100001104",
    BattlePassTaskId = 100014105,
    BattlePassType = "Weekly",
    JumpUIId = 13,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_14
  },
  [100014106] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100001106",
    BattlePassTaskId = 100014106,
    BattlePassType = "Weekly",
    QuestReward = T.RT_13,
    Target = 10,
    TargetId = T.RT_6
  },
  [100014107] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100001108",
    BattlePassTaskId = 100014107,
    BattlePassType = "Weekly",
    JumpUIId = 22,
    QuestReward = T.RT_13,
    Target = 1,
    TargetId = T.RT_17
  },
  [100014108] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100001109",
    BattlePassTaskId = 100014108,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 6,
    TargetId = T.RT_8
  },
  [100014109] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100001110",
    BattlePassTaskId = 100014109,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 12,
    TargetId = T.RT_8
  },
  [100014110] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100001111",
    BattlePassTaskId = 100014110,
    BattlePassType = "Weekly",
    JumpUIId = 21,
    QuestReward = T.RT_18,
    Target = 18,
    TargetId = T.RT_8
  },
  [100014111] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100003113",
    BattlePassTaskId = 100014111,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 10,
    TargetId = T.RT_25
  },
  [100014112] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100003114",
    BattlePassTaskId = 100014112,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 30,
    TargetId = T.RT_25
  },
  [100014113] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100003115",
    BattlePassTaskId = 100014113,
    BattlePassType = "Weekly",
    JumpUIId = 70,
    QuestReward = T.RT_9,
    Target = 60,
    TargetId = T.RT_25
  },
  [100014201] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100001201",
    BattlePassTaskId = 100014201,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_20
  },
  [100014202] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100003202",
    BattlePassTaskId = 100014202,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_19,
    Target = 1,
    TargetId = T.RT_26
  },
  [100014203] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100004203",
    BattlePassTaskId = 100014203,
    BattlePassType = "Version",
    JumpUIId = 14,
    QuestReward = T.RT_21,
    Target = 1,
    TargetId = T.RT_27
  },
  [100014204] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100005204",
    BattlePassTaskId = 100014204,
    BattlePassType = "Version",
    JumpUIId = 19,
    QuestReward = T.RT_19,
    Target = 70,
    TargetId = T.RT_12
  },
  [100014205] = {
    BattlePassId = 100014,
    BattlePassTaskDes = "BattlePass_Task_Des_100001206",
    BattlePassTaskId = 100014205,
    BattlePassType = "Version",
    QuestReward = T.RT_19,
    Target = 8,
    TargetId = T.RT_28
  }
})
