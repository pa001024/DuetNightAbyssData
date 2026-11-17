local T = {}
T.RT_1 = {4220}
T.RT_2 = {4020}
T.RT_3 = {4480}
T.RT_4 = {4041}
T.RT_5 = {4170}
T.RT_6 = {8002}
T.RT_7 = {4030}
T.RT_8 = {3003}
T.RT_9 = {3002}
T.RT_10 = {3001, 125}
T.RT_11 = {4240}
T.RT_12 = {12010306}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("InterfaceJump", {
  [1] = {
    InterfaceJumpId = 1,
    JumpParameter1 = "AchievementSystem",
    JumpType = "MereJump",
    PortalUnlockCondition = {4070},
    PortalUnlockTips = "UI_Locked_Des_Achievement"
  },
  [3] = {
    InterfaceJumpId = 3,
    JumpParameter1 = "TaskPanel",
    JumpParameter3 = "100103",
    JumpType = "QuestChain",
    PortalUnlockCondition = {100102},
    PortalUnlockTips = "UI_Locked_Des_Quest"
  },
  [4] = {
    InterfaceJumpId = 4,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Attr",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [5] = {
    InterfaceJumpId = 5,
    JumpParameter1 = "GachaMain",
    JumpType = "MereJump",
    PortalUnlockCondition = {4040},
    PortalUnlockTips = "UI_Locked_Des_Gacha"
  },
  [6] = {
    InterfaceJumpId = 6,
    JumpParameter1 = "TaskPanel",
    JumpType = "QuestChain",
    PortalUnlockCondition = {100103},
    PortalUnlockTips = "UI_Locked_Des_Quest"
  },
  [8] = {
    InterfaceJumpId = 8,
    JumpParameter1 = "TaskPanel",
    JumpParameter3 = "200101",
    JumpType = "QuestChain",
    PortalUnlockCondition = {100201},
    PortalUnlockTips = "UI_Locked_Des_Quest"
  },
  [9] = {
    InterfaceJumpId = 9,
    JumpParameter1 = "TaskPanel",
    JumpParameter3 = "100202",
    JumpType = "QuestChain",
    PortalUnlockCondition = {200101},
    PortalUnlockTips = "UI_Locked_Des_Quest"
  },
  [10] = {
    InterfaceJumpId = 10,
    JumpParameter1 = "TaskPanel",
    JumpParameter3 = "100204",
    JumpType = "QuestChain",
    PortalUnlockCondition = {100203},
    PortalUnlockTips = "UI_Locked_Des_Quest"
  },
  [11] = {
    InterfaceJumpId = 11,
    JumpParameter1 = "TaskPanel",
    JumpParameter3 = "100208",
    JumpType = "QuestChain",
    PortalUnlockCondition = {100207},
    PortalUnlockTips = "UI_Locked_Des_Quest"
  },
  [13] = {
    InterfaceJumpId = 13,
    JumpParameter1 = "JumpToRougeMain",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_5,
    PortalUnlockTips = "UI_Locked_Des_Rouge"
  },
  [14] = {
    InterfaceJumpId = 14,
    JumpParameter1 = "JumpToAbyssMainNormal",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_6,
    PortalUnlockTips = "UI_Locked_Des_Abyss"
  },
  [15] = {
    InterfaceJumpId = 15,
    JumpParameter1 = "AnglingMain",
    JumpType = "MereJump"
  },
  [16] = {
    InterfaceJumpId = 16,
    JumpParameter1 = "AnglingMap",
    JumpType = "MereJump"
  },
  [17] = {
    InterfaceJumpId = 17,
    JumpParameter1 = "TaskPanel",
    JumpParameter3 = "110107",
    JumpType = "QuestChain",
    PortalUnlockCondition = {110105},
    PortalUnlockTips = "UI_Locked_Des_Quest"
  },
  [18] = {
    InterfaceJumpId = 18,
    JumpParameter1 = "ZhiliuEventTask",
    JumpType = "MereJump"
  },
  [19] = {
    InterfaceJumpId = 19,
    JumpParameter1 = "JumpToStyleOfPlaySubUI",
    JumpParameter2 = "NewDeputeRoot",
    JumpParameter3 = "Regular",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = {4110},
    PortalUnlockTips = "UI_Locked_Des_Comission"
  },
  [20] = {
    InterfaceJumpId = 20,
    JumpParameter1 = "JumpToStyleOfPlaySubUI",
    JumpParameter2 = "NewDeputeRoot",
    JumpParameter3 = "NightBook",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = {4360},
    PortalUnlockTips = "UI_Locked_Des_ModDungeon"
  },
  [21] = {
    InterfaceJumpId = 21,
    JumpParameter1 = "JumpToStyleOfPlaySubUI",
    JumpParameter2 = "NewDeputeRoot",
    JumpParameter3 = "Walnut",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = {4340},
    PortalUnlockTips = "UI_Locked_Des_WalnutBag"
  },
  [22] = {
    InterfaceJumpId = 22,
    JumpParameter1 = "JumpToStyleOfPlaySubUI",
    JumpParameter2 = "HardBossMain",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = {4120},
    PortalUnlockTips = "UI_Locked_Des_HardBoss"
  },
  [23] = {
    InterfaceJumpId = 23,
    JumpParameter1 = "JumpToTaskPanelByQuestChainId",
    JumpType = "SelfDefinedJump"
  },
  [24] = {
    InterfaceJumpId = 24,
    JumpParameter1 = "JumpToRegionMapByTeleportId",
    JumpParameter2 = "1012",
    JumpType = "SelfDefinedJump"
  },
  [25] = {
    InterfaceJumpId = 25,
    JumpParameter1 = "JumpToRegionMapByRegionPointId",
    JumpParameter2 = "2002",
    JumpType = "SelfDefinedJump"
  },
  [26] = {
    InterfaceJumpId = 26,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "160",
    JumpParameter3 = "1602",
    JumpParameter4 = "nil",
    JumpParameter5 = "Shop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_7,
    PortalUnlockTips = "UI_Locked_Des_Shop"
  },
  [27] = {
    InterfaceJumpId = 27,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "160",
    JumpParameter3 = "1602",
    JumpParameter4 = "160201",
    JumpParameter5 = "Shop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_7,
    PortalUnlockTips = "UI_Locked_Des_Shop"
  },
  [28] = {
    InterfaceJumpId = 28,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10000",
    JumpParameter3 = "100001",
    JumpParameter4 = "nil",
    JumpParameter5 = "AbyssShop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_6,
    PortalUnlockTips = "UI_Locked_Des_AbyssShop"
  },
  [29] = {
    InterfaceJumpId = 29,
    JumpParameter1 = "JumpToRegionMapByRegionPointId",
    JumpParameter2 = "2612",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = {101103},
    PortalUnlockTips = "UI_Locked_Des_ImpressionShop"
  },
  [30] = {
    InterfaceJumpId = 30,
    JumpParameter1 = "ForgeMain",
    JumpType = "MereJump",
    PortalUnlockCondition = {4080},
    PortalUnlockTips = "UI_Locked_Des_Forging"
  },
  [31] = {
    InterfaceJumpId = 31,
    JumpParameter1 = "JumpToStyleOfPlaySubUI",
    JumpParameter2 = "PlayTaskRoot",
    JumpParameter3 = "DailyMain",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = {4320},
    PortalUnlockTips = "UI_Locked_Des_DailyGoal"
  },
  [32] = {
    InterfaceJumpId = 32,
    JumpParameter1 = "JumpToStyleOfPlaySubUI",
    JumpParameter2 = "PlayTaskRoot",
    JumpParameter3 = "StarterQuest",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = {4370},
    PortalUnlockTips = "UI_Locked_Des_StarterQuest"
  },
  [33] = {
    InterfaceJumpId = 33,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "180",
    JumpParameter3 = "1801",
    JumpParameter4 = "nil",
    JumpParameter5 = "Shop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_7,
    PortalUnlockTips = "UI_Locked_Des_Shop"
  },
  [34] = {
    InterfaceJumpId = 34,
    JumpParameter1 = "LevelMapMain",
    JumpType = "MereJump",
    PortalUnlockCondition = {4330},
    PortalUnlockTips = "UI_Locked_Des_Dispatch"
  },
  [35] = {
    InterfaceJumpId = 35,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10001",
    JumpParameter3 = "100011",
    JumpParameter4 = "nil",
    JumpParameter5 = "ZhiLiuEntrust",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = {8001},
    PortalUnlockTips = "UI_Locked_Des_ZhiLiuShop"
  },
  [36] = {
    InterfaceJumpId = 36,
    JumpParameter1 = "JumpToRegionMapByRegionPointId",
    JumpParameter2 = "2817",
    JumpType = "SelfDefinedJump"
  },
  [37] = {
    InterfaceJumpId = 37,
    JumpParameter1 = "TaskPanel",
    JumpParameter3 = "100205",
    JumpType = "QuestChain",
    PortalUnlockCondition = {100204},
    PortalUnlockTips = "UI_Locked_Des_Quest"
  },
  [38] = {
    InterfaceJumpId = 38,
    JumpParameter1 = "JumpToDungeonPage",
    JumpParameter2 = "90201",
    JumpParameter3 = "1",
    JumpParameter4 = "nil",
    JumpParameter5 = "True",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_8,
    PortalUnlockTips = "UI_Locked_Des_CurrentComission"
  },
  [39] = {
    InterfaceJumpId = 39,
    JumpParameter1 = "JumpToDungeonPage",
    JumpParameter2 = "90601",
    JumpParameter3 = "1",
    JumpParameter4 = "nil",
    JumpParameter5 = "True",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_8,
    PortalUnlockTips = "UI_Locked_Des_CurrentComission"
  },
  [40] = {
    InterfaceJumpId = 40,
    JumpParameter1 = "JumpToDungeonPage",
    JumpParameter2 = "90801",
    JumpParameter3 = "1",
    JumpParameter4 = "nil",
    JumpParameter5 = "True",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_8,
    PortalUnlockTips = "UI_Locked_Des_CurrentComission"
  },
  [41] = {
    InterfaceJumpId = 41,
    JumpParameter1 = "JumpToDungeonPage",
    JumpParameter2 = "90401",
    JumpParameter3 = "1",
    JumpParameter4 = "nil",
    JumpParameter5 = "True",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_9,
    PortalUnlockTips = "UI_Locked_Des_CurrentComission"
  },
  [42] = {
    InterfaceJumpId = 42,
    JumpParameter1 = "JumpToDungeonPage",
    JumpParameter2 = "90501",
    JumpParameter3 = "1",
    JumpParameter4 = "nil",
    JumpParameter5 = "True",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_9,
    PortalUnlockTips = "UI_Locked_Des_CurrentComission"
  },
  [43] = {
    InterfaceJumpId = 43,
    JumpParameter1 = "JumpToDungeonPage",
    JumpParameter2 = "90902",
    JumpParameter3 = "1",
    JumpParameter4 = "nil",
    JumpParameter5 = "True",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_9,
    PortalUnlockTips = "UI_Locked_Des_CurrentComission"
  },
  [44] = {
    InterfaceJumpId = 44,
    JumpParameter1 = "JumpToDungeonPage",
    JumpParameter2 = "90307",
    JumpParameter3 = "1",
    JumpParameter4 = "nil",
    JumpParameter5 = "True",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_10,
    PortalUnlockTips = "UI_Locked_Des_CurrentComission"
  },
  [45] = {
    InterfaceJumpId = 45,
    JumpParameter1 = "JumpToDungeonPage",
    JumpParameter2 = "90106",
    JumpParameter3 = "1",
    JumpParameter4 = "nil",
    JumpParameter5 = "True",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_10,
    PortalUnlockTips = "UI_Locked_Des_CurrentComission"
  },
  [46] = {
    InterfaceJumpId = 46,
    JumpParameter1 = "JumpToDungeonPage",
    JumpParameter2 = "90702",
    JumpParameter3 = "1",
    JumpParameter4 = "nil",
    JumpParameter5 = "True",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_10,
    PortalUnlockTips = "UI_Locked_Des_CurrentComission"
  },
  [47] = {
    InterfaceJumpId = 47,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = {4160},
    PortalUnlockTips = "UI_Locked_Des_Mod"
  },
  [48] = {
    InterfaceJumpId = 48,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Skill",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [49] = {
    InterfaceJumpId = 49,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Attr",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [50] = {
    InterfaceJumpId = 50,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Pet",
    JumpParameter3 = "Attr",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = {4090},
    PortalUnlockTips = "UI_Locked_Des_Pet"
  },
  [51] = {
    InterfaceJumpId = 51,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Accessory",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [52] = {
    InterfaceJumpId = 52,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Attr",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [53] = {
    InterfaceJumpId = 53,
    JumpParameter1 = "ActivityFortTask",
    JumpType = "MereJump"
  },
  [54] = {
    InterfaceJumpId = 54,
    JumpParameter1 = "ActivityFeinaEventLevelSelect",
    JumpType = "MereJump"
  },
  [55] = {
    InterfaceJumpId = 55,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10002",
    JumpParameter3 = "100021",
    JumpParameter4 = "nil",
    JumpParameter5 = "Rouge",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_5,
    PortalUnlockTips = "UI_Locked_Des_Rouge"
  },
  [56] = {
    InterfaceJumpId = 56,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "BattleWheel",
    JumpParameter3 = "nil",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = {4140},
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [57] = {
    InterfaceJumpId = 57,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "150",
    JumpParameter3 = "1502",
    JumpParameter4 = "nil",
    JumpParameter5 = "Shop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_7,
    PortalUnlockTips = "UI_Locked_Des_Shop"
  },
  [58] = {
    InterfaceJumpId = 58,
    JumpParameter1 = "JumpToImprShopPage",
    JumpParameter2 = "1011",
    JumpType = "SelfDefinedJump"
  },
  [59] = {
    InterfaceJumpId = 59,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "801",
    JumpParameter3 = "8010",
    JumpParameter4 = "nil",
    JumpParameter5 = "FishingShop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = {82001},
    PortalUnlockTips = "UI_Locked_Des_Shop"
  },
  [60] = {
    InterfaceJumpId = 60,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "701",
    JumpParameter3 = "7010",
    JumpParameter4 = "nil",
    JumpParameter5 = "ExploreBadgeShop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = {10101001},
    PortalUnlockTips = "UI_Locked_Des_Shop"
  },
  [61] = {
    InterfaceJumpId = 61,
    JumpParameter1 = "JumpToRegionMapByTeleportId",
    JumpParameter2 = "1600",
    JumpType = "SelfDefinedJump"
  },
  [62] = {
    InterfaceJumpId = 62,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "150",
    JumpParameter3 = "1501",
    JumpParameter4 = "nil",
    JumpParameter5 = "Shop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_7
  },
  [63] = {
    InterfaceJumpId = 63,
    JumpParameter1 = "JumpToImprShopPage",
    JumpParameter2 = "1041",
    JumpType = "SelfDefinedJump"
  },
  [64] = {
    InterfaceJumpId = 64,
    JumpParameter1 = "ActivityTempleSoloTask",
    JumpType = "MereJump"
  },
  [65] = {
    InterfaceJumpId = 65,
    JumpParameter1 = "JumpToStyleOfPlaySubUI",
    JumpParameter2 = "NewDeputeRoot",
    JumpParameter3 = "WeeklySelectDungeon",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_11,
    PortalUnlockTips = "UI_Locked_Des_CurrentComission"
  },
  [66] = {
    InterfaceJumpId = 66,
    JumpParameter1 = "WalnutBagMain",
    JumpType = "MereJump"
  },
  [67] = {
    InterfaceJumpId = 67,
    JumpParameter1 = "TaskPanel",
    JumpParameter3 = "200103",
    JumpType = "QuestChain",
    PortalUnlockCondition = {100202},
    PortalUnlockTips = "UI_Locked_Des_Quest"
  },
  [68] = {
    InterfaceJumpId = 68,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "23",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [69] = {
    InterfaceJumpId = 69,
    JumpParameter1 = "GuildWarLevel",
    JumpType = "MereJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [70] = {
    InterfaceJumpId = 70,
    JumpParameter1 = "JumpToRegionMapByTeleportId",
    JumpParameter2 = "1011",
    JumpType = "SelfDefinedJump"
  },
  [71] = {
    InterfaceJumpId = 71,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10004",
    JumpParameter3 = "100041",
    JumpParameter4 = "nil",
    JumpParameter5 = "RaidShopSeason01",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [72] = {
    InterfaceJumpId = 72,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10005",
    JumpParameter3 = "100051",
    JumpParameter4 = "nil",
    JumpParameter5 = "HuaxuExploreShop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_12,
    PortalUnlockTips = "UI_Locked_Des_Shop"
  },
  [73] = {
    InterfaceJumpId = 73,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10003",
    JumpParameter3 = "100031",
    JumpParameter4 = "nil",
    JumpParameter5 = "WeeklyDungeonShop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_11,
    PortalUnlockTips = "UI_Locked_Des_Match"
  },
  [74] = {
    InterfaceJumpId = 74,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "16",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [75] = {
    InterfaceJumpId = 75,
    JumpParameter1 = "ActivityWuyoushengMain",
    JumpParameter2 = "110001",
    JumpType = "MereJump"
  },
  [76] = {
    InterfaceJumpId = 76,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "40",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [77] = {
    InterfaceJumpId = 77,
    JumpParameter1 = "JumpToAbyssMainFromActivity",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_6,
    PortalUnlockTips = "UI_Locked_Des_Abyss"
  },
  [78] = {
    InterfaceJumpId = 78,
    JumpParameter1 = "MountsMain",
    JumpType = "MereJump"
  },
  [79] = {
    InterfaceJumpId = 79,
    JumpParameter1 = "ActivityCamreaGame",
    JumpType = "MereJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [80] = {
    InterfaceJumpId = 80,
    JumpParameter1 = "BagGameMain",
    JumpType = "MereJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [81] = {
    InterfaceJumpId = 81,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10006",
    JumpParameter3 = "100061",
    JumpParameter4 = "nil",
    JumpParameter5 = "AutoChessShop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [82] = {
    InterfaceJumpId = 82,
    JumpParameter1 = "AutoChessMain",
    JumpType = "MereJump"
  },
  [83] = {
    InterfaceJumpId = 83,
    JumpParameter1 = "AprilFoolsDayMain",
    JumpType = "MereJump"
  },
  [84] = {
    InterfaceJumpId = 84,
    JumpParameter1 = "JumpToInviteCode",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [85] = {
    InterfaceJumpId = 85,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "110",
    JumpParameter3 = "1101",
    JumpParameter4 = "nil",
    JumpParameter5 = "Shop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_7,
    PortalUnlockTips = "UI_Locked_Des_Shop"
  },
  [86] = {
    InterfaceJumpId = 86,
    JumpParameter1 = "ActivitySoloTreasureMain",
    JumpParameter2 = "103014",
    JumpType = "MereJump"
  },
  [87] = {
    InterfaceJumpId = 87,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10007",
    JumpParameter3 = "100071",
    JumpParameter4 = "nil",
    JumpParameter5 = "SoloTreasureShop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [88] = {
    InterfaceJumpId = 88,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10008",
    JumpParameter3 = "100081",
    JumpParameter4 = "nil",
    JumpParameter5 = "AccessoryDropShop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [89] = {
    InterfaceJumpId = 89,
    JumpParameter1 = "SoloTreasureStoryLevel",
    JumpParameter2 = "103014",
    JumpParameter3 = "2",
    JumpType = "SelfDefinedJump"
  },
  [90] = {
    InterfaceJumpId = 90,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "71",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [91] = {
    InterfaceJumpId = 91,
    JumpParameter1 = "AsyncCombat",
    JumpType = "MereJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [92] = {
    InterfaceJumpId = 92,
    JumpParameter1 = "JumpToQuestChain",
    JumpParameter2 = "1",
    JumpParameter3 = "100208",
    JumpType = "SelfDefinedJump"
  },
  [93] = {
    InterfaceJumpId = 93,
    JumpParameter1 = "JumpToQuestChain",
    JumpParameter2 = "1",
    JumpParameter3 = "100205",
    JumpType = "SelfDefinedJump"
  },
  [94] = {
    InterfaceJumpId = 94,
    JumpParameter1 = "JumpToQuestChain",
    JumpParameter2 = "1",
    JumpParameter3 = "110107",
    JumpType = "SelfDefinedJump"
  },
  [95] = {
    InterfaceJumpId = 95,
    JumpParameter1 = "JumpToQuestChain",
    JumpParameter2 = "4",
    JumpParameter3 = "200314",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_12,
    PortalUnlockTips = "UI_Locked_Des_Quest"
  },
  [96] = {
    InterfaceJumpId = 96,
    JumpParameter1 = "ExperienceMain",
    JumpType = "MereJump"
  },
  [97] = {
    InterfaceJumpId = 97,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "10",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [98] = {
    InterfaceJumpId = 98,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "18",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [99] = {
    InterfaceJumpId = 99,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "17",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [100] = {
    InterfaceJumpId = 100,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "21",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [101] = {
    InterfaceJumpId = 101,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "82",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [102] = {
    InterfaceJumpId = 102,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10009",
    JumpParameter3 = "100091",
    JumpParameter4 = "nil",
    JumpParameter5 = "GuildShop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = {4191},
    PortalUnlockTips = "UI_Locked_Des_Shop"
  },
  [103] = {
    InterfaceJumpId = 103,
    JumpParameter1 = "ActivitySkinCollectTask",
    JumpType = "MereJump"
  },
  [104] = {
    InterfaceJumpId = 104,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "95",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [105] = {
    InterfaceJumpId = 105,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10010",
    JumpParameter3 = "100101",
    JumpParameter4 = "nil",
    JumpParameter5 = "AppearenceShop",
    JumpType = "SelfDefinedJump"
  },
  [106] = {
    InterfaceJumpId = 106,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "93",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [107] = {
    InterfaceJumpId = 107,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "85",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [108] = {
    InterfaceJumpId = 108,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "77",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [109] = {
    InterfaceJumpId = 109,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "92",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [110] = {
    InterfaceJumpId = 110,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "87",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [111] = {
    InterfaceJumpId = 111,
    JumpParameter1 = "BattlePassMain",
    JumpType = "MereJump"
  },
  [112] = {
    InterfaceJumpId = 112,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "160",
    JumpParameter3 = "1601",
    JumpParameter4 = "nil",
    JumpParameter5 = "Shop",
    JumpType = "SelfDefinedJump"
  },
  [113] = {
    InterfaceJumpId = 113,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "140",
    JumpParameter3 = "1401",
    JumpParameter4 = "nil",
    JumpParameter5 = "Shop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [114] = {
    InterfaceJumpId = 114,
    JumpParameter1 = "RacingChoosePet",
    JumpType = "MereJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [115] = {
    InterfaceJumpId = 115,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10011",
    JumpParameter3 = "100111",
    JumpParameter4 = "nil",
    JumpParameter5 = "RaceLotteryShop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [116] = {
    InterfaceJumpId = 116,
    JumpParameter1 = "AccessoryDropPhaseTwo",
    JumpParameter2 = "10302002",
    JumpParameter3 = "nil",
    JumpParameter4 = "nil",
    JumpParameter5 = "nil",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [117] = {
    InterfaceJumpId = 117,
    JumpParameter1 = "ActivityWeaponLevelMain",
    JumpType = "MereJump"
  },
  [118] = {
    InterfaceJumpId = 118,
    JumpParameter1 = "SoloTreasurePermanentMain",
    JumpType = "MereJump",
    PortalUnlockCondition = T.RT_3,
    PortalUnlockTips = "UI_Locked_Des_SoloTreasure"
  },
  [119] = {
    InterfaceJumpId = 119,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10012",
    JumpParameter3 = "100121",
    JumpParameter4 = "nil",
    JumpParameter5 = "SoloTreasurePermShop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_3,
    PortalUnlockTips = "UI_Locked_Des_SoloTreasure"
  },
  [120] = {
    InterfaceJumpId = 120,
    JumpParameter1 = "JumpToRegionMapByRegionPointId",
    JumpParameter2 = "2855",
    JumpType = "SelfDefinedJump"
  },
  [121] = {
    InterfaceJumpId = 121,
    JumpParameter1 = "JumpToGachaPage",
    JumpParameter2 = "3",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_4
  },
  [122] = {
    InterfaceJumpId = 122,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "107",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [123] = {
    InterfaceJumpId = 123,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10015",
    JumpParameter3 = "100151",
    JumpParameter4 = "nil",
    JumpParameter5 = "AccessoryDropShop2",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [124] = {
    InterfaceJumpId = 124,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "98",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [125] = {
    InterfaceJumpId = 125,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "105",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [126] = {
    InterfaceJumpId = 126,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "121002",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [127] = {
    InterfaceJumpId = 127,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "102",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [128] = {
    InterfaceJumpId = 128,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "99",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [129] = {
    InterfaceJumpId = 129,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "100",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [130] = {
    InterfaceJumpId = 130,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "106",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [131] = {
    InterfaceJumpId = 131,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "97",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [132] = {
    InterfaceJumpId = 132,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "111005",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [133] = {
    InterfaceJumpId = 133,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10013",
    JumpParameter3 = "100131",
    JumpParameter4 = "nil",
    JumpParameter5 = "IronModeShop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = {4431}
  },
  [134] = {
    InterfaceJumpId = 134,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10014",
    JumpParameter3 = "100141",
    JumpParameter4 = "nil",
    JumpParameter5 = "MonsterDuelShop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [135] = {
    InterfaceJumpId = 135,
    JumpParameter1 = "ActivityMoneyTree",
    JumpType = "MereJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [136] = {
    InterfaceJumpId = 136,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "117",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [137] = {
    InterfaceJumpId = 137,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "129",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [138] = {
    InterfaceJumpId = 138,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "52",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [139] = {
    InterfaceJumpId = 139,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "122",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [140] = {
    InterfaceJumpId = 140,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "128",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [141] = {
    InterfaceJumpId = 141,
    JumpParameter1 = "ModArchiveMain",
    JumpType = "MereJump",
    PortalUnlockCondition = {4350},
    PortalUnlockTips = "UI_Locked_Des_ModArchive"
  },
  [142] = {
    InterfaceJumpId = 142,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "124",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [143] = {
    InterfaceJumpId = 143,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "125",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [144] = {
    InterfaceJumpId = 144,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "121003",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [145] = {
    InterfaceJumpId = 145,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "116",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [146] = {
    InterfaceJumpId = 146,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "111006",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [147] = {
    InterfaceJumpId = 147,
    JumpParameter1 = "ActivityAccessoryDropTask",
    JumpType = "MereJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [148] = {
    InterfaceJumpId = 148,
    JumpParameter1 = "JumpToGachaPage",
    JumpParameter2 = "4",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_4
  },
  [149] = {
    InterfaceJumpId = 149,
    JumpParameter1 = "JumpToHardBossEvent",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [150] = {
    InterfaceJumpId = 150,
    JumpParameter1 = "ActivityWuyoushengMain",
    JumpParameter2 = "103037",
    JumpType = "MereJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [151] = {
    InterfaceJumpId = 151,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "146",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [152] = {
    InterfaceJumpId = 152,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "71",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [153] = {
    InterfaceJumpId = 153,
    JumpParameter1 = "JumpToGachaPage",
    JumpParameter2 = "5",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_4
  },
  [154] = {
    InterfaceJumpId = 154,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "133",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [155] = {
    InterfaceJumpId = 155,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "145",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [156] = {
    InterfaceJumpId = 156,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "132",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [157] = {
    InterfaceJumpId = 157,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "147",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [158] = {
    InterfaceJumpId = 158,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "134",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [159] = {
    InterfaceJumpId = 159,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "121004",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [160] = {
    InterfaceJumpId = 160,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "149",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [161] = {
    InterfaceJumpId = 161,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "148",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [162] = {
    InterfaceJumpId = 162,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "111007",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [163] = {
    InterfaceJumpId = 163,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "135",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [164] = {
    InterfaceJumpId = 164,
    JumpParameter1 = "DNASeasonDepute",
    JumpType = "MereJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [165] = {
    InterfaceJumpId = 165,
    JumpParameter1 = "NestBossPage",
    JumpType = "MereJump",
    PortalUnlockCondition = {30001},
    PortalUnlockTips = "UI_Unlock_Des_NestBoss"
  },
  [166] = {
    InterfaceJumpId = 166,
    JumpParameter1 = "DNASeasonQuest",
    JumpType = "MereJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [167] = {
    InterfaceJumpId = 167,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10017",
    JumpParameter3 = "100171",
    JumpParameter4 = "nil",
    JumpParameter5 = "DNASeasonActivityShop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [168] = {
    InterfaceJumpId = 168,
    JumpParameter1 = "JumpToShopPage",
    JumpParameter2 = "10016",
    JumpParameter3 = "100161",
    JumpParameter4 = "nil",
    JumpParameter5 = "DNASeasonQuestShop",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_Shop"
  },
  [169] = {
    InterfaceJumpId = 169,
    JumpParameter1 = "SeasonAbyss",
    JumpType = "MereJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [170] = {
    InterfaceJumpId = 170,
    JumpParameter1 = "DNASeasonBag",
    JumpType = "MereJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [171] = {
    InterfaceJumpId = 171,
    JumpParameter1 = "JumpToGachaPage",
    JumpParameter2 = "6",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_4
  },
  [172] = {
    InterfaceJumpId = 172,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "121006",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [173] = {
    InterfaceJumpId = 173,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "95",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [1101] = {
    InterfaceJumpId = 1101,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "1101",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [1103] = {
    InterfaceJumpId = 1103,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "1103",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [1501] = {
    InterfaceJumpId = 1501,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "1501",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [1502] = {
    InterfaceJumpId = 1502,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "1502",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [1503] = {
    InterfaceJumpId = 1503,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "1503",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [1601] = {
    InterfaceJumpId = 1601,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "1601",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [1801] = {
    InterfaceJumpId = 1801,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "1801",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [2101] = {
    InterfaceJumpId = 2101,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "2101",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [2301] = {
    InterfaceJumpId = 2301,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "2301",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [2401] = {
    InterfaceJumpId = 2401,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "2401",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [3101] = {
    InterfaceJumpId = 3101,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "3101",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [3102] = {
    InterfaceJumpId = 3102,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "3102",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [3103] = {
    InterfaceJumpId = 3103,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "3103",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [3201] = {
    InterfaceJumpId = 3201,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "3201",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [3301] = {
    InterfaceJumpId = 3301,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "3301",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [4101] = {
    InterfaceJumpId = 4101,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "4101",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [4102] = {
    InterfaceJumpId = 4102,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "4102",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [4201] = {
    InterfaceJumpId = 4201,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "4201",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [4202] = {
    InterfaceJumpId = 4202,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "4202",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [4301] = {
    InterfaceJumpId = 4301,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "4301",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [5101] = {
    InterfaceJumpId = 5101,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "5101",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [5102] = {
    InterfaceJumpId = 5102,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "5102",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [5301] = {
    InterfaceJumpId = 5301,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "5301",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [5401] = {
    InterfaceJumpId = 5401,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "5401",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10101] = {
    InterfaceJumpId = 10101,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10101",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10102] = {
    InterfaceJumpId = 10102,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10102",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10103] = {
    InterfaceJumpId = 10103,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10103",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10104] = {
    InterfaceJumpId = 10104,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10104",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10105] = {
    InterfaceJumpId = 10105,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10105",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10201] = {
    InterfaceJumpId = 10201,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10201",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10202] = {
    InterfaceJumpId = 10202,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10202",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10203] = {
    InterfaceJumpId = 10203,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10203",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10204] = {
    InterfaceJumpId = 10204,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10204",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10206] = {
    InterfaceJumpId = 10206,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10206",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10208] = {
    InterfaceJumpId = 10208,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10208",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10301] = {
    InterfaceJumpId = 10301,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10301",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10302] = {
    InterfaceJumpId = 10302,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10302",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10303] = {
    InterfaceJumpId = 10303,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10303",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10304] = {
    InterfaceJumpId = 10304,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10304",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10401] = {
    InterfaceJumpId = 10401,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10401",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10402] = {
    InterfaceJumpId = 10402,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10402",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10403] = {
    InterfaceJumpId = 10403,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10403",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10501] = {
    InterfaceJumpId = 10501,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10501",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10502] = {
    InterfaceJumpId = 10502,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10502",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10503] = {
    InterfaceJumpId = 10503,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10503",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10504] = {
    InterfaceJumpId = 10504,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10504",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10601] = {
    InterfaceJumpId = 10601,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10601",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10602] = {
    InterfaceJumpId = 10602,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10602",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [10603] = {
    InterfaceJumpId = 10603,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "MeeleWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "10603",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20101] = {
    InterfaceJumpId = 20101,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20101",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20102] = {
    InterfaceJumpId = 20102,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20102",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20103] = {
    InterfaceJumpId = 20103,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20103",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20201] = {
    InterfaceJumpId = 20201,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20201",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20203] = {
    InterfaceJumpId = 20203,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20203",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20205] = {
    InterfaceJumpId = 20205,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20205",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20301] = {
    InterfaceJumpId = 20301,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20301",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20302] = {
    InterfaceJumpId = 20302,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20302",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20303] = {
    InterfaceJumpId = 20303,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20303",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20304] = {
    InterfaceJumpId = 20304,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20304",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20305] = {
    InterfaceJumpId = 20305,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20305",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20401] = {
    InterfaceJumpId = 20401,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20401",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20402] = {
    InterfaceJumpId = 20402,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20402",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20403] = {
    InterfaceJumpId = 20403,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20403",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20405] = {
    InterfaceJumpId = 20405,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20405",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20501] = {
    InterfaceJumpId = 20501,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20501",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20502] = {
    InterfaceJumpId = 20502,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20502",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20503] = {
    InterfaceJumpId = 20503,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20503",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20504] = {
    InterfaceJumpId = 20504,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20504",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20506] = {
    InterfaceJumpId = 20506,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20506",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20507] = {
    InterfaceJumpId = 20507,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20507",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20509] = {
    InterfaceJumpId = 20509,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20509",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20510] = {
    InterfaceJumpId = 20510,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20510",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20601] = {
    InterfaceJumpId = 20601,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20601",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20602] = {
    InterfaceJumpId = 20602,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20602",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20603] = {
    InterfaceJumpId = 20603,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20603",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [20604] = {
    InterfaceJumpId = 20604,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "RangedWeapon",
    JumpParameter3 = "Mod",
    JumpParameter4 = "20604",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [160101] = {
    InterfaceJumpId = 160101,
    JumpParameter1 = "JumpToArmory",
    JumpParameter2 = "Character",
    JumpParameter3 = "Mod",
    JumpParameter4 = "160101",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_2,
    PortalUnlockTips = "UI_Locked_Des_Armory"
  },
  [160102] = {
    InterfaceJumpId = 160102,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "121006",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [160103] = {
    InterfaceJumpId = 160103,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "121007",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [160104] = {
    InterfaceJumpId = 160104,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "121008",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [160105] = {
    InterfaceJumpId = 160105,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "152",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [160106] = {
    InterfaceJumpId = 160106,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "151",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [160107] = {
    InterfaceJumpId = 160107,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "121005",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [160108] = {
    InterfaceJumpId = 160108,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "153",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [160109] = {
    InterfaceJumpId = 160109,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "160",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [160110] = {
    InterfaceJumpId = 160110,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "156",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [160111] = {
    InterfaceJumpId = 160111,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "161",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [160112] = {
    InterfaceJumpId = 160112,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "159",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  },
  [160113] = {
    InterfaceJumpId = 160113,
    JumpParameter1 = "JumpToEventPage",
    JumpParameter2 = "111008",
    JumpType = "SelfDefinedJump",
    PortalUnlockCondition = T.RT_1,
    PortalUnlockTips = "UI_Locked_Des_GameEvent"
  }
})
