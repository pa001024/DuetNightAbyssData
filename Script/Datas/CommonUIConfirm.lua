local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("CommonUIConfirm", {
  [98] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_98",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 98,
    TriggerInterAnim = "Interactive_02_Montage"
  },
  [99] = {
    ConfirmText = "UI_MECHANISM_101",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 99,
    InteractiveFailMsg = "UI_Mechanism_CannotEnterPaotai"
  },
  [100] = {
    ConfirmText = "UI_MECHANISM_100",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Box",
    Id = 100
  },
  [101] = {
    ConfirmText = "UI_MECHANISM_101",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 101
  },
  [102] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_102",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 102,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    TriggerInterAnim = "Interactive_01_Montage"
  },
  [103] = {
    ConfirmText = "UI_MECHANISM_103",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 103
  },
  [104] = {
    ConfirmText = "UI_MECHANISM_104",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 104,
    InteractiveAngle = 120,
    InteractiveRadius = 150
  },
  [105] = {
    ConfirmText = "UI_MECHANISM_105",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 105
  },
  [106] = {
    ConfirmText = "UI_MECHANISM_106",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 106
  },
  [107] = {
    ConfirmText = "UI_MECHANISM_107",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 107
  },
  [108] = {
    ConfirmText = "UI_MECHANISM_108",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Counterclockwise.T_Interactive_Counterclockwise",
    Id = 108,
    InteractivePriority = 1
  },
  [109] = {
    ConfirmText = "UI_MECHANISM_109",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Clockwise.T_Interactive_Clockwise",
    Id = 109,
    InteractivePriority = 2
  },
  [110] = {
    ConfirmText = "UI_MECHANISM_110",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 110
  },
  [111] = {
    ConfirmText = "UI_MECHANISM_111",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 111
  },
  [113] = {
    ConfirmText = "UI_MECHANISM_113",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Position",
    Id = 113
  },
  [114] = {
    ConfirmText = "UI_MECHANISM_114",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 114,
    InteractivePriority = 1
  },
  [115] = {
    ConfirmText = "UI_MECHANISM_115",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 115,
    InteractivePriority = 1
  },
  [116] = {
    ConfirmText = "UI_MECHANISM_116",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 116,
    InteractivePriority = 1
  },
  [117] = {
    ConfirmText = "UI_MECHANISM_117",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 117,
    InteractivePriority = 1
  },
  [118] = {
    ConfirmText = "UI_MECHANISM_118",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 118,
    InteractivePriority = 1
  },
  [119] = {
    ConfirmText = "UI_MECHANISM_119",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 119,
    InteractivePriority = 2
  },
  [120] = {
    ConfirmText = "UI_MECHANISM_103",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Piano.T_Interactive_Piano",
    Id = 120,
    InteractiveRadius = 250
  },
  [121] = {
    ConfirmText = "UI_MECHANISM_121",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Excavation",
    Id = 121
  },
  [122] = {
    ConfirmText = "UI_MECHANISM_122",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 122,
    InteractivePriority = 1
  },
  [123] = {
    ConfirmText = "Ul_Hammer_Interact_Machine",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 123,
    InteractivePriority = 1
  },
  [124] = {
    ConfirmText = "Ul_Hammer_Interact_Chest",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 124
  },
  [125] = {
    ConfirmText = "UI_MECHANISM_125",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 125,
    InteractiveRadius = 1000
  },
  [200] = {
    ConfirmText = "UI_DUNGEON_DES_TRAINING_11",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Training",
    Id = 200
  },
  [300] = {
    ConfirmText = "UI_MECHANISM_118004",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 300
  },
  [301] = {
    ConfirmText = "UI_MECHANISM_118005",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 301
  },
  [400] = {
    ConfirmText = "UI_MECHANISM_400",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 400
  },
  [401] = {
    ConfirmText = "UI_MECHANISM_401",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 401
  },
  [402] = {
    ConfirmText = "UI_MECHANISM_401",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 402,
    InteractiveCondition = 9,
    InteractiveFailMsg = "UI_Temple_CantGetBall"
  },
  [403] = {
    ConfirmText = "UI_MECHANISM_403",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 403
  },
  [900] = {
    AutoRotate = true,
    ConfirmText = "UI_ENERGYSUPPLY_100",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 900,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    TriggerInterAnim = "Interactive_01_Montage"
  },
  [901] = {
    ConfirmText = "INTERACTIVE_SEAT",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Sit",
    Id = 901,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    InteractiveTag = "Seating",
    InteractiveType = 4,
    TriggerInterAnim = "Interactive_Sit"
  },
  [902] = {
    ConfirmText = "INTERACTIVE_SEAT",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Sit",
    Id = 902,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    InteractiveTag = "Seating",
    InteractiveType = 4,
    TriggerInterAnim = "Interactive_Sit_01"
  },
  [903] = {
    ConfirmText = "UI_CONFIRM_BREAKCODE",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 903
  },
  [904] = {
    ConfirmText = "TARGET_DUNGEON_101",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 904
  },
  [905] = {
    ConfirmText = "DUNGEON_SABOTAGE_109",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 905
  },
  [906] = {
    ConfirmText = "DUNGEON_TRAINING_103",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 906
  },
  [907] = {
    ConfirmText = "TARGET_DUNGEON_100",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 907
  },
  [908] = {
    ConfirmText = "UI_MECHANISM_100",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Box",
    Id = 908,
    InteractiveCondition = 6,
    TalkTriggerId = 602005
  },
  [909] = {
    ConfirmText = "UI_MECHANISM_100",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Box",
    Id = 909,
    InteractiveCondition = 21,
    InteractiveFailMsg = "UI_INTERACTIVE_CONDITION_909",
    TalkTriggerId = 602005
  },
  [910] = {
    ConfirmText = "UI_MECHANISM_100",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Box",
    Id = 910,
    InteractiveCondition = 22,
    InteractiveFailMsg = "UI_INTERACTIVE_CONDITION_910",
    TalkTriggerId = 602005
  },
  [911] = {
    ConfirmText = "TARGET_DUNGEON_106",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Car",
    Id = 911,
    InteractiveCondition = 9,
    InteractiveFailMsg = "DUNGEON_HIJACK_102"
  },
  [912] = {
    ConfirmText = "TARGET_DUNGEON_106",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Car",
    Id = 912
  },
  [913] = {
    ConfirmText = "TARGET_DUNGEON_106",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Car",
    Id = 913,
    InteractiveCondition = 9,
    InteractiveFailMsg = "DUNGEON_HIJACK_101"
  },
  [914] = {
    AutoRotate = true,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 914,
    InteractiveAngle = 360,
    InteractiveRadius = 300,
    PlayerFaceAngle = 360,
    TriggerInterAnim = "Interactive_01_Montage"
  },
  [915] = {
    ConfirmText = "UI_Harvest_100",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 915,
    InteractiveAngle = 360,
    InteractiveRadius = 300,
    PlayerFaceAngle = 360
  },
  [916] = {
    ConfirmText = "UI_GESTURE_INTERACITVE",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Sit",
    Id = 916,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    InteractiveTag = "Seating",
    InteractiveType = 4,
    TriggerInterAnim = "Interactive_Sit"
  },
  [917] = {
    ConfirmText = "UI_PowerSeat",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Sit",
    Id = 917,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    InteractiveTag = "Seating",
    TriggerInterAnim = "Interactive_Sit"
  },
  [918] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_120",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 918
  },
  [919] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_12001",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 919,
    InteractivePriority = 5
  },
  [920] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_12002",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 920,
    InteractivePriority = 4
  },
  [921] = {
    ConfirmText = "TARGET_DUNGEON_Trial_100",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 921
  },
  [922] = {
    ConfirmText = "UI_MECHANISM_106124",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 922
  },
  [923] = {
    ConfirmText = "UI_MECHANISM_106125",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 923
  },
  [924] = {
    ConfirmText = "UI_MECHANISM_106126",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 924
  },
  [925] = {
    AutoRotate = true,
    ConfirmText = "UI_CONTINUOUSINTERACTIVE_100",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 925,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    TriggerInterAnim = "Interactive_01_Montage"
  },
  [926] = {
    ConfirmText = "UI_MECHANISM_926",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 926
  },
  [927] = {
    ConfirmText = "UI_MECHANISM_103",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 927,
    InteractiveAngle = 360,
    InteractiveRadius = 300,
    PlayerFaceAngle = 360
  },
  [928] = {
    ConfirmText = "UI_MECHANISM_928",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 928
  },
  [929] = {
    ConfirmText = "INTERACTIVE_SEAT",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Sit",
    Id = 929,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    InteractiveRadius = 150,
    InteractiveTag = "Seating",
    InteractiveType = 4,
    TriggerInterAnim = "Interactive_Sit_01"
  },
  [1003] = {
    ConfirmText = "UI_MECHANISM_104",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 1003,
    InteractiveRadius = 200
  },
  [1004] = {
    ConfirmText = "UI_MECHANISM_104",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 1004,
    InteractiveAngle = 180,
    InteractiveRadius = 150,
    PlayerFaceAngle = 180
  },
  [1005] = {
    ConfirmText = "UI_MECHANISM_103",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 1005,
    InteractiveAngle = 180,
    InteractiveRadius = 150,
    PlayerFaceAngle = 180
  },
  [1190] = {
    ConfirmText = "UI_MECHANISM_1190",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 1190
  },
  [10301] = {
    ConfirmText = "DROP_QUEST_FISHDOOR",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 10301,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10306] = {
    ConfirmText = "DROP_QUEST_GOTOTHEA",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 10306,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10410] = {
    ConfirmText = "UI_MECHANISM_10410",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10410
  },
  [10411] = {
    ConfirmText = "UI_MECHANISM_10411",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10411
  },
  [10412] = {
    ConfirmText = "UI_MECHANISM_10412",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10412
  },
  [10413] = {
    ConfirmText = "UI_MECHANISM_10413",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10413
  },
  [10414] = {
    ConfirmText = "UI_MECHANISM_10414",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10414
  },
  [10415] = {
    ConfirmText = "UI_MECHANISM_10415",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10415
  },
  [10416] = {
    ConfirmText = "UI_MECHANISM_10416",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10416
  },
  [10417] = {
    ConfirmText = "UI_MECHANISM_10417",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10417
  },
  [10418] = {
    ConfirmText = "UI_MECHANISM_10418",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10418
  },
  [10419] = {
    ConfirmText = "UI_MECHANISM_10419",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10419
  },
  [10420] = {
    ConfirmText = "UI_MECHANISM_10420",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10420
  },
  [10421] = {
    ConfirmText = "UI_MECHANISM_10421",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10421
  },
  [10422] = {
    ConfirmText = "UI_MECHANISM_10422",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10422
  },
  [10423] = {
    ConfirmText = "UI_MECHANISM_10423",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10423
  },
  [10424] = {
    ConfirmText = "UI_MECHANISM_10424",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10424
  },
  [10425] = {
    ConfirmText = "UI_MECHANISM_10425",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10425
  },
  [10426] = {
    ConfirmText = "UI_MECHANISM_10426",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10426
  },
  [10427] = {
    ConfirmText = "UI_MECHANISM_10427",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10427
  },
  [10428] = {
    ConfirmText = "UI_MECHANISM_10428",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10428
  },
  [10429] = {
    ConfirmText = "UI_MECHANISM_10429",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10429
  },
  [10430] = {
    ConfirmText = "UI_MECHANISM_10430",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10430
  },
  [10431] = {
    ConfirmText = "UI_MECHANISM_10431",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10431
  },
  [10432] = {
    ConfirmText = "UI_MECHANISM_10432",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10432
  },
  [10433] = {
    ConfirmText = "UI_MECHANISM_10433",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10433
  },
  [10434] = {
    ConfirmText = "UI_MECHANISM_10434",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10434
  },
  [10435] = {
    ConfirmText = "UI_MECHANISM_10435",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10435
  },
  [10436] = {
    ConfirmText = "UI_MECHANISM_10436",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10436
  },
  [10437] = {
    ConfirmText = "UI_MECHANISM_10437",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10437
  },
  [10438] = {
    ConfirmText = "UI_MECHANISM_10438",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10438
  },
  [10439] = {
    ConfirmText = "UI_MECHANISM_10439",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10439
  },
  [10440] = {
    ConfirmText = "UI_MECHANISM_10440",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10440
  },
  [10441] = {
    ConfirmText = "UI_MECHANISM_10441",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10441
  },
  [10442] = {
    ConfirmText = "UI_MECHANISM_10442",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10442
  },
  [10443] = {
    ConfirmText = "UI_MECHANISM_10443",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10443
  },
  [10444] = {
    ConfirmText = "UI_MECHANISM_10444",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10444
  },
  [10445] = {
    ConfirmText = "UI_MECHANISM_10445",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10445
  },
  [10446] = {
    ConfirmText = "UI_MECHANISM_10446",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10446
  },
  [10447] = {
    ConfirmText = "UI_MECHANISM_10447",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10447
  },
  [10448] = {
    ConfirmText = "UI_MECHANISM_10448",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10448
  },
  [10449] = {
    ConfirmText = "UI_MECHANISM_10449",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10449
  },
  [10450] = {
    ConfirmText = "UI_MECHANISM_10450",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10450
  },
  [10451] = {
    ConfirmText = "UI_MECHANISM_10451",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10451
  },
  [10452] = {
    ConfirmText = "DROP_QUEST_GUN",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 10452,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 300,
    PlayerFaceAngle = 360
  },
  [10453] = {
    ConfirmText = "DROP_QUEST_DIAOXIANG",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10453,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10454] = {
    ConfirmText = "DROP_QUEST_LEAVECAVE",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 10454,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10455] = {
    ConfirmText = "UI_WEAPON_NAME_10103",
    Icon = "/Game/UI/Texture/Dynamic/Image/Head/Weapon/T_Head_Sword_Zhuiyi.T_Head_Sword_Zhuiyi",
    Id = 10455,
    InteractivePriority = 2,
    InteractiveRadius = 100
  },
  [10456] = {
    ConfirmText = "UI_Observe_Storm",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10456,
    InteractivePriority = 2,
    InteractiveRadius = 100
  },
  [10457] = {
    ConfirmText = "DROP_QUEST_MUBEI",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 10457,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 300,
    PlayerFaceAngle = 360
  },
  [10458] = {
    ConfirmText = "UI_MECHANISM_10458",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10458,
    InteractivePriority = 2
  },
  [10459] = {
    ConfirmText = "UI_MECHANISM_10459",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10459,
    InteractivePriority = 2
  },
  [10460] = {
    ConfirmText = "UI_MECHANISM_10460",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10460,
    InteractivePriority = 2
  },
  [10463] = {
    ConfirmText = "UI_MECHANISM_10463",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10463,
    InteractivePriority = 2
  },
  [10464] = {
    ConfirmText = "DROP_QUEST_GOTOEX01",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 10464,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10465] = {
    ConfirmText = "DROP_QUEST_TRAVELINGEXPENSE",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 10465,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10466] = {
    ConfirmText = "DROP_QUEST_ToNight",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 10466,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10467] = {
    ConfirmText = "UI_BAG_Read",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Book",
    Id = 10467,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10468] = {
    ConfirmText = "DROP_QUEST_200209D",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 10468,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10469] = {
    ConfirmText = "DROP_QUEST_HERB",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 10469,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10470] = {
    ConfirmText = "DROP_QUEST_East00Sit",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Sit",
    Id = 10470,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10471] = {
    ConfirmText = "DROP_QUEST_PlaceBomb",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 10471,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10472] = {
    ConfirmText = "DROP_QUEST_PickUpBomb",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 10472,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10473] = {
    ConfirmText = "INTERACTIVE_SEAT",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Sit",
    Id = 10473,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 100
  },
  [10474] = {
    ConfirmText = "UI_Npc_Name_GotoFort",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10474,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 100
  },
  [10475] = {
    ConfirmText = "UI_MECHANISM_10475",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10475,
    InteractiveAngle = 120,
    InteractiveRadius = 150
  },
  [10501] = {
    ConfirmText = "DROP_QUEST_HIDEYUMING",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Excavation",
    Id = 10501,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10502] = {
    ConfirmText = "UI_Drop_Check",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10502,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10503] = {
    ConfirmText = "UI_PickupExplore1",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 10503,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10504] = {
    ConfirmText = "UI_Harvest_100",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 10504,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10505] = {
    ConfirmText = "UI_Quest_BattLeave",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 10505,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10506] = {
    ConfirmText = "DROP_QUEST_WANGYOUCAO",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 10506,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10550] = {
    ConfirmText = "DROP_QUEST_FeinaLeave",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 10550,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10551] = {
    ConfirmText = "DROP_QUEST_FeinaWindow",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10551,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10552] = {
    ConfirmText = "DROP_QUEST_FeinaMuban",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10552,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10553] = {
    ConfirmText = "DROP_QUEST_FeinaYingBi",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 10553,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10554] = {
    ConfirmText = "DROP_QUEST_FeinaFengxi",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10554,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10555] = {
    ConfirmText = "DROP_QUEST_FeinaMuxiang",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10555,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10556] = {
    ConfirmText = "DROP_QUEST_FeinaShuShu",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10556,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10557] = {
    ConfirmText = "DROP_QUEST_FeinaBack",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/GuidePoint/T_Gp_OutsidersHome",
    Id = 10557,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10558] = {
    ConfirmText = "DROP_QUEST_FeinaBook",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10558,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 150
  },
  [10559] = {
    ConfirmText = "DROP_QUEST_FeinaMagicBook",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10559,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 150
  },
  [10560] = {
    ConfirmText = "DROP_QUEST_FindAnimalSaiqi",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10560,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 150
  },
  [10561] = {
    ConfirmText = "DROP_QUEST_CheckRubishBin01",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10561,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 150
  },
  [10562] = {
    ConfirmText = "DROP_QUEST_CheckRubishBin02",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10562,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 150
  },
  [10563] = {
    ConfirmText = "DROP_QUEST_Check",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10563,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 150
  },
  [10564] = {
    ConfirmText = "DROP_QUEST_FeinaWait",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Sit",
    Id = 10564,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 150
  },
  [10565] = {
    ConfirmText = "UI_MECHANISM_39045",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave.T_Interactive_Leave",
    Id = 10565,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10566] = {
    ConfirmText = "UI_MECHANISM_39046",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 10566,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10567] = {
    ConfirmText = "UI_Npc_Name_FeinaSystem",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_TaskActivityMainLine",
    Id = 10567,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10600] = {
    ConfirmText = "DROP_QUEST_Batt01Leave",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 10600,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 400
  },
  [10601] = {
    ConfirmText = "DROP_QUEST_Batt02Leave",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 10601,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 400
  },
  [10602] = {
    ConfirmText = "DROP_QUEST_Batt03Leave",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 10602,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 400
  },
  [10603] = {
    ConfirmText = "DROP_QUEST_Cuoshi01",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 10603,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 300,
    PlayerFaceAngle = 360
  },
  [10604] = {
    ConfirmText = "DROP_QUEST_Cuoshi02",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 10604,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 300,
    PlayerFaceAngle = 360
  },
  [10605] = {
    ConfirmText = "DROP_QUEST_Cuoshi03",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10605,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10606] = {
    ConfirmText = "DROP_Quest_GotoStealth",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 10606,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10607] = {
    ConfirmText = "DROP_QUEST_Shangxiang",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 10607,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10610] = {
    ConfirmText = "DROP_QUEST_Sce_Xiangta",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10610,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10611] = {
    ConfirmText = "DROP_QUEST_Sce_Shibei",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10611,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10612] = {
    ConfirmText = "UI_MECHANISM_10612",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10612,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10613] = {
    ConfirmText = "UI_MECHANISM_10613",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10613,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10614] = {
    ConfirmText = "UI_MECHANISM_10614",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10614,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10615] = {
    ConfirmText = "UI_MECHANISM_10615",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10615,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10616] = {
    ConfirmText = "UI_MECHANISM_10616",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10616,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10617] = {
    ConfirmText = "UI_MECHANISM_10617",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10617,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10618] = {
    ConfirmText = "UI_MECHANISM_10618",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10618,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10619] = {
    ConfirmText = "UI_MECHANISM_10619",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10619,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10620] = {
    ConfirmText = "UI_MECHANISM_10620",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10620,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10621] = {
    ConfirmText = "UI_MECHANISM_10621",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10621,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10622] = {
    ConfirmText = "UI_MECHANISM_10622",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10622,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10623] = {
    ConfirmText = "UI_MECHANISM_10623",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10623,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10624] = {
    ConfirmText = "UI_MECHANISM_10624",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10624,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10625] = {
    ConfirmText = "UI_MECHANISM_10625",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10625,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10626] = {
    ConfirmText = "UI_MECHANISM_10626",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10626,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10627] = {
    ConfirmText = "UI_MECHANISM_10627",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10627,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10628] = {
    ConfirmText = "Name_400111",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_TaskActivityMainLine",
    Id = 10628,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10629] = {
    ConfirmText = "DROP_QUEST_TouTing",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10629,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10630] = {
    ConfirmText = "UI_SUBMIT_10630",
    Icon = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_SubmitItem.T_Interactive_SubmitItem'",
    Id = 10630,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10631] = {
    ConfirmText = "UI_MECHANISM_10631",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10631,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10632] = {
    ConfirmText = "UI_MECHANISM_10632",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10632,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10633] = {
    ConfirmText = "UI_MECHANISM_10633",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10633,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10634] = {
    ConfirmText = "UI_MECHANISM_10634",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10634,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10635] = {
    ConfirmText = "UI_MECHANISM_10635",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10635,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10636] = {
    ConfirmText = "UI_MECHANISM_10636",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10636,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10637] = {
    ConfirmText = "UI_MECHANISM_10637",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10637,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10638] = {
    ConfirmText = "UI_MECHANISM_10638",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10638,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10639] = {
    ConfirmText = "UI_MECHANISM_10639",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10639,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10640] = {
    ConfirmText = "UI_MECHANISM_10640",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10640,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10641] = {
    ConfirmText = "UI_MECHANISM_10641",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10641,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10642] = {
    ConfirmText = "UI_MECHANISM_10642",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10642,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10643] = {
    ConfirmText = "UI_MECHANISM_10643",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10643,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10644] = {
    ConfirmText = "UI_MECHANISM_10644",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10644,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10645] = {
    ConfirmText = "UI_MECHANISM_10645",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10645,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10646] = {
    ConfirmText = "UI_MECHANISM_10646",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10646,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10647] = {
    ConfirmText = "UI_MECHANISM_10647",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10647,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10648] = {
    ConfirmText = "UI_MECHANISM_10648",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10648,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10649] = {
    ConfirmText = "UI_MECHANISM_10649",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10649,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10650] = {
    ConfirmText = "UI_MECHANISM_10650",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10650,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10651] = {
    ConfirmText = "UI_MECHANISM_10651",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10651,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10652] = {
    ConfirmText = "UI_MECHANISM_10652",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10652,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10653] = {
    ConfirmText = "UI_MECHANISM_10653",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10653,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10654] = {
    ConfirmText = "UI_MECHANISM_10654",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10654,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10655] = {
    ConfirmText = "UI_MECHANISM_10655",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10655,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10656] = {
    ConfirmText = "UI_MECHANISM_10656",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10656,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10657] = {
    ConfirmText = "UI_MECHANISM_10657",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10657,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10658] = {
    ConfirmText = "UI_MECHANISM_10658",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10658,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10659] = {
    ConfirmText = "UI_MECHANISM_10659",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10659,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10660] = {
    ConfirmText = "UI_MECHANISM_10660",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10660,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10661] = {
    ConfirmText = "UI_MECHANISM_10661",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10661,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10662] = {
    ConfirmText = "UI_MECHANISM_10662",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10662,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10663] = {
    ConfirmText = "UI_MECHANISM_10663",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 10663,
    InteractiveAngle = 180,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [11301] = {
    ConfirmText = "UI_Drop_FAE1",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 11301,
    InteractiveRadius = 500
  },
  [11302] = {
    ConfirmText = "UI_Drop_FAE2",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 11302,
    InteractiveRadius = 500
  },
  [11303] = {
    ConfirmText = "UI_Drop_FAE3",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 11303,
    InteractiveRadius = 500
  },
  [11304] = {
    ConfirmText = "UI_Drop_FAE4",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 11304,
    InteractiveRadius = 500
  },
  [11305] = {
    ConfirmText = "UI_Drop_FAE5",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 11305,
    InteractiveRadius = 500
  },
  [20001] = {
    ConfirmText = "BATTLE_RECOVERY_LONGPRESSHELP",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Rescue",
    Id = 20001,
    InteractiveFailMsg = "BATTLE_RECOVERY_TEAMMATESTAYDEAD"
  },
  [20002] = {
    ConfirmText = "BATTLE_RECOVERY_LONGPRESSHELP",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Rescue",
    Id = 20002,
    InteractiveFailMsg = "BATTLE_RECOVERY_TEAMMATESTAYDEAD"
  },
  [40001] = {
    ConfirmText = "DROP_QuestPlay_ThroughGap",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 40001,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 150
  },
  [40002] = {
    ConfirmText = "DROP_QuestPlay_CheckTrace",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 40002,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [40003] = {
    ConfirmText = "DROP_QuestPlay_WaitUntilDawn",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Sit",
    Id = 40003,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [40004] = {
    ConfirmText = "DROP_QuestPlay_WaitUntilDay",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Sit",
    Id = 40004,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [40005] = {
    ConfirmText = "DROP_QuestPlay_WaitUntilDusk",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Sit",
    Id = 40005,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [40006] = {
    ConfirmText = "DROP_QuestPlay_WaitUntilNight",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Sit",
    Id = 40006,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [50000] = {
    ConfirmText = "Abyss_ExchangeStore",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_ZhiliuShop.T_Interactive_ZhiliuShop",
    Id = 50000,
    InteractiveRadius = 300
  },
  [50001] = {
    ConfirmText = "UI_CONFIRM_PLAY",
    HighLight = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_ZhiliuExchange.T_Interactive_ZhiliuExchange",
    Id = 50001,
    InteractiveRadius = 300
  },
  [50002] = {
    ConfirmText = "MAIN_UI_SHOP",
    HighLight = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_ZhiliuShop.T_Interactive_ZhiliuShop",
    Id = 50002,
    InteractiveRadius = 300
  },
  [50003] = {
    ConfirmText = "Abyss_entry",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Tab/T_Tab_Permanent",
    Id = 50003,
    InteractiveRadius = 300
  },
  [50004] = {
    ConfirmText = "UI_Interact_Theater_Sign",
    HighLight = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_TheaterOnline",
    Id = 50004,
    InteractivePriority = 4,
    InteractiveRadius = 500
  },
  [60000] = {
    ConfirmText = "UI_CONFIRM_OPENRLBSHOP",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Shop",
    Id = 60000,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 350,
    PlayerFaceAngle = 360
  },
  [60001] = {
    ConfirmText = "UI_CONFIRM_OPENRLTSHOP",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Shop",
    Id = 60001,
    InteractiveAngle = 360,
    InteractivePriority = 1,
    InteractiveRadius = 350,
    PlayerFaceAngle = 360
  },
  [60002] = {
    ConfirmText = "UI_EXPLORE_BOX_RLSUPPLY",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Box",
    Id = 60002,
    InteractivePriority = 4,
    InteractiveRadius = 400
  },
  [60003] = {
    ConfirmText = "UI_CONFIRM_SHOPTALK",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 60003,
    InteractiveAngle = 360,
    InteractivePriority = 3,
    InteractiveRadius = 350,
    PlayerFaceAngle = 360
  },
  [70000] = {
    ConfirmText = "UI_EXPLORE_BOX_1",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Box",
    Id = 70000
  },
  [70001] = {
    ConfirmText = "UI_EXPLORE_BOX_2",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Excavation",
    Id = 70001
  },
  [70002] = {
    ConfirmText = "UI_MECHANISM_100",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Key",
    Id = 70002,
    InteractiveCondition = 70000,
    InteractiveFailMsg = "UI_EXPLORE_KEY"
  },
  [70003] = {
    ConfirmText = "UI_MECHANISM_100",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Key",
    Id = 70003,
    InteractiveCondition = 70001,
    InteractiveFailMsg = "UI_EXPLORE_KEY",
    TalkTriggerId = 608001
  },
  [70004] = {
    ConfirmText = "UI_EXPLORE_BOX_1",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Box",
    Id = 70004,
    InteractiveAngle = 360,
    InteractiveRadius = 300
  },
  [70796] = {
    ConfirmText = "UI_Pan_Push",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 70796,
    IfSkipAnim = true,
    InteractiveRadius = 200
  },
  [70798] = {
    ConfirmText = "UI_Pan_Survey",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 70798,
    IfSkipAnim = true,
    InteractiveRadius = 200
  },
  [70799] = {
    ConfirmText = "UI_Pan_Survey",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 70799,
    IfSkipAnim = true,
    InteractiveRadius = 150
  },
  [70800] = {
    ConfirmText = "UI_Pan_Touch",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 70800,
    IfSkipAnim = true,
    InteractiveRadius = 200
  },
  [71001] = {
    ConfirmText = "UI_WuyouPuzzle",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 71001,
    InteractiveRadius = 200
  },
  [80001] = {
    ConfirmText = "UI_DynInteract_1",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 80001,
    InteractiveRadius = 250
  },
  [80002] = {
    ConfirmText = "UI_DynInteract_2",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 80002,
    InteractiveRadius = 400
  },
  [80003] = {
    ConfirmText = "UI_DynInteract_3",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 80003,
    InteractiveRadius = 300
  },
  [80004] = {
    ConfirmText = "UI_DynInteract_4",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 80004,
    InteractiveRadius = 300
  },
  [80005] = {
    ConfirmText = "UI_DynInteract_5",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 80005,
    InteractiveRadius = 300
  },
  [80006] = {
    ConfirmText = "UI_DynInteract_6",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 80006,
    InteractiveRadius = 300
  },
  [90000] = {
    ConfirmText = "HARDBOSS_OPENMECHANISM_1",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 90000
  },
  [90100] = {
    ConfirmText = "UI_MECHANISM_113",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Position",
    Id = 90100
  },
  [90200] = {
    ConfirmText = "UI_CONFIRM_90200",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 90200,
    InteractiveRadius = 350
  },
  [90201] = {
    ConfirmText = "UI_CONFIRM_90201",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 90201,
    InteractiveRadius = 350
  },
  [90202] = {
    ConfirmText = "UI_CONFIRM_90202",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 90202,
    InteractiveRadius = 350
  },
  [90203] = {
    ConfirmText = "UI_CONFIRM_90203",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 90203,
    InteractiveRadius = 350
  },
  [90204] = {
    ConfirmText = "UI_CONFIRM_90204",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 90204,
    InteractiveRadius = 350
  },
  [90205] = {
    ConfirmText = "UI_CONFIRM_90205",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 90205,
    InteractiveRadius = 350
  },
  [90206] = {
    ConfirmText = "UI_CONFIRM_90206",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 90206,
    InteractiveRadius = 350
  },
  [90301] = {
    ConfirmText = "UI_DUNGEON_DES_TRAINING_1",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 90301,
    InteractiveAngle = 360,
    InteractiveRadius = 400,
    PlayerFaceAngle = 360
  },
  [91501] = {
    ConfirmText = "RESOURCE_NAME_4010001",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91501,
    InteractiveRadius = 300
  },
  [91502] = {
    ConfirmText = "RESOURCE_NAME_4010002",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91502,
    InteractiveRadius = 300
  },
  [91503] = {
    ConfirmText = "RESOURCE_NAME_4010003",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91503,
    InteractiveRadius = 300
  },
  [91504] = {
    ConfirmText = "RESOURCE_NAME_4010004",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91504,
    InteractiveRadius = 300
  },
  [91505] = {
    ConfirmText = "RESOURCE_NAME_4020005",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91505,
    InteractiveRadius = 300
  },
  [91506] = {
    ConfirmText = "RESOURCE_NAME_4010006",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91506,
    InteractiveRadius = 300
  },
  [91507] = {
    ConfirmText = "RESOURCE_NAME_4010007",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91507,
    InteractiveRadius = 300
  },
  [91508] = {
    ConfirmText = "RESOURCE_NAME_4010008",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91508,
    InteractiveRadius = 300
  },
  [91509] = {
    ConfirmText = "RESOURCE_NAME_4020002",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91509,
    InteractiveRadius = 300
  },
  [91510] = {
    ConfirmText = "RESOURCE_NAME_4020003",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91510,
    InteractiveRadius = 300
  },
  [91511] = {
    ConfirmText = "RESOURCE_NAME_4020004",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91511,
    InteractiveRadius = 300
  },
  [91512] = {
    ConfirmText = "RESOURCE_NAME_4010005",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91512,
    InteractiveRadius = 300
  },
  [91513] = {
    ConfirmText = "RESOURCE_NAME_4020001",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91513,
    InteractiveRadius = 300
  },
  [91514] = {
    ConfirmText = "RESOURCE_NAME_4010009",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91514,
    InteractiveRadius = 300
  },
  [91515] = {
    ConfirmText = "RESOURCE_NAME_4010010",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91515,
    InteractiveRadius = 300
  },
  [91516] = {
    ConfirmText = "RESOURCE_NAME_4010011",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91516,
    InteractiveRadius = 300
  },
  [91517] = {
    ConfirmText = "RESOURCE_NAME_4010012",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91517,
    InteractiveRadius = 300
  },
  [91518] = {
    ConfirmText = "RESOURCE_NAME_4010013",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91518,
    InteractiveRadius = 300
  },
  [91519] = {
    ConfirmText = "RESOURCE_NAME_4010014",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91519,
    InteractiveRadius = 300
  },
  [91520] = {
    ConfirmText = "RESOURCE_NAME_4010015",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91520,
    InteractiveRadius = 300
  },
  [91521] = {
    ConfirmText = "RESOURCE_NAME_4020006",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91521,
    InteractiveRadius = 300
  },
  [91522] = {
    ConfirmText = "RESOURCE_NAME_4010016",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91522,
    InteractiveRadius = 300
  },
  [91523] = {
    ConfirmText = "RESOURCE_NAME_4010017",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91523,
    InteractiveRadius = 300
  },
  [91524] = {
    ConfirmText = "RESOURCE_NAME_4010018",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91524,
    InteractiveRadius = 300
  },
  [91525] = {
    ConfirmText = "RESOURCE_NAME_4010019",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91525,
    InteractiveRadius = 300
  },
  [91526] = {
    ConfirmText = "RESOURCE_NAME_4010020",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 91526,
    InteractiveRadius = 300
  },
  [92501] = {
    AutoRotate = true,
    ConfirmText = "UI_CONTINUOUSINTERACTIVE_101",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 92501,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    TriggerInterAnim = "Interactive_01_Montage"
  },
  [92502] = {
    AutoRotate = true,
    ConfirmText = "UI_Npc_Name_GotoFort",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 92502,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    TriggerInterAnim = "Interactive_01_Montage"
  },
  [93001] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_93001",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 93001,
    InteractiveRadius = 150
  },
  [93002] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_93002",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 93002,
    InteractiveRadius = 150
  },
  [93003] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_93003",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 93003,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    InteractiveRadius = 300
  },
  [93004] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_93004",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 93004,
    InteractiveRadius = 300
  },
  [93005] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_93005",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 93005,
    InteractiveRadius = 150
  },
  [93006] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_93006",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 93006,
    InteractiveRadius = 300
  },
  [93007] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_93007",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 93007,
    InteractiveRadius = 200
  },
  [93008] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_93008",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 93008,
    InteractiveRadius = 150
  },
  [93010] = {
    AutoRotate = true,
    ConfirmText = "UI_CONTINUOUSINTERACTIVE_93010",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 93010,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    InteractiveRadius = 200,
    TriggerInterAnim = "Interactive_01_Montage"
  },
  [93011] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_93011",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 93011,
    InteractiveRadius = 150
  },
  [99999] = {
    ConfirmText = "UI_CONFIRM_PETCAPTURE",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 99999,
    InteractivePriority = 3,
    InteractiveRadius = 200
  },
  [100001] = {
    ConfirmText = "UI_CONFIRM_OPENMAP",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Position",
    Id = 100001,
    InteractivePriority = 3,
    InteractiveRadius = 300
  },
  [100002] = {
    ConfirmText = "UI_CONFIRM_OPENSHOP",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Shop",
    Id = 100002,
    InteractiveFailMsg = "UI_Unlock_Des_Shop",
    InteractivePriority = 3,
    InteractiveRadius = 300
  },
  [100003] = {
    ConfirmText = "UI_FORGING_START",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Forging",
    Id = 100003,
    InteractivePriority = 3,
    InteractiveRadius = 300
  },
  [100004] = {
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 100004,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [100005] = {
    ConfirmText = "UI_PickupExplore1",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 100005,
    InteractiveRadius = 300
  },
  [100006] = {
    ConfirmText = "UI_MECHANISM_105",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 100006
  },
  [100007] = {
    ConfirmText = "UI_MECHANISM_107",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 100007
  },
  [100008] = {
    ConfirmText = "UI_MECHANISM_106",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 100008
  },
  [100009] = {
    ConfirmText = "UI_Interact_Test",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 100009,
    InteractiveRadius = 1500
  },
  [100010] = {
    ConfirmText = "MAIN_UI_GACHA",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Gacha",
    Id = 100010,
    InteractivePriority = 3,
    InteractiveRadius = 300
  },
  [100011] = {
    ConfirmText = "NpcBiography_UI_Probe",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Check",
    Id = 100011,
    InteractivePriority = 1,
    InteractiveRadius = 300
  },
  [100012] = {
    ConfirmText = "NpcBiography_UI_Probe",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Lock",
    Id = 100012,
    InteractivePriority = 1,
    InteractiveRadius = 300
  },
  [100013] = {
    ConfirmText = "MAIN_UI_ACHIEVEMENT",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Achievement",
    Id = 100013,
    InteractivePriority = 3,
    InteractiveRadius = 2000
  },
  [100014] = {
    ConfirmText = "UI_CONFIRM_PLAY",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Play",
    Id = 100014,
    InteractivePriority = 3,
    InteractiveRadius = 300
  },
  [100015] = {
    ConfirmText = "UI_PickupExplore2",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 100015,
    InteractiveRadius = 300
  },
  [100016] = {
    ConfirmText = "UI_Carhorn",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 100016,
    InteractiveRadius = 300
  },
  [100017] = {
    ConfirmText = "UI_PickupExplore3",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Box",
    Id = 100017
  },
  [100018] = {
    ConfirmText = "UI_PickupExplore2",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100018,
    InteractivePriority = 1,
    InteractiveRadius = 300
  },
  [100019] = {
    ConfirmText = "UI_Drop_Check",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100019,
    InteractivePriority = 1,
    InteractiveRadius = 300
  },
  [100020] = {
    ConfirmText = "DROP_QUEST_LOCKEDDOOR",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100020,
    InteractivePriority = 1,
    InteractiveRadius = 300
  },
  [100021] = {
    ConfirmText = "DROP_QUEST_DIG",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Excavation",
    Id = 100021,
    InteractivePriority = 1,
    InteractiveRadius = 300
  },
  [100022] = {
    ConfirmText = "MAIN_UI_WIKI",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Wiki.T_Interactive_Wiki",
    Id = 100022,
    InteractiveRadius = 330
  },
  [100023] = {
    ConfirmText = "UI_CONFIRM_ExploreBadgeShop",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Shop",
    Id = 100023,
    InteractiveFailMsg = "UI_Locked_Des_ExploreBadgeShop",
    InteractivePriority = 3,
    InteractiveRadius = 300
  },
  [100024] = {
    ConfirmText = "UI_CONFIRM_FISHING",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Angling",
    Id = 100024,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    InteractivePriority = 3,
    InteractiveRadius = 300
  },
  [100025] = {
    ConfirmText = "UI_Drop_Check",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100025,
    InteractiveRadius = 300
  },
  [100026] = {
    ConfirmText = "UI_PickupExplore4",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 100026,
    InteractiveRadius = 300
  },
  [100027] = {
    ConfirmText = "UI_Npc_DreamAware",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 100027,
    InteractiveRadius = 100
  },
  [100028] = {
    ConfirmText = "UI_Npc_DreamDafu",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 100028,
    InteractiveRadius = 100
  },
  [100029] = {
    ConfirmText = "UI_Npc_DreamMaerke",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 100029,
    InteractiveRadius = 100
  },
  [100030] = {
    ConfirmText = "UI_Npc_DreamLaiang",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 100030,
    InteractiveRadius = 100
  },
  [100031] = {
    ConfirmText = "DROP_QUEST_HAVEAREST",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 100031,
    InteractivePriority = 5,
    InteractiveRadius = 250,
    QuestInteractiveType = 2
  },
  [100032] = {
    ConfirmText = "UI_Interact_Player",
    Icon = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey.T_Interactive_Survey'",
    Id = 100032,
    InteractivePriority = 9,
    InteractiveRadius = 300
  },
  [100033] = {
    ConfirmText = "UI_Interact_Detective",
    Icon = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Reasoning_Nanzhu.T_Interactive_Reasoning_Nanzhu'",
    IconFemale = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Reasoning_Nvzhu.T_Interactive_Reasoning_Nvzhu'",
    Id = 100033,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    InteractivePriority = 2,
    InteractiveRadius = 300,
    QuestInteractiveType = 2,
    UseItemIcon = true
  },
  [100034] = {
    ConfirmText = "UI_MECHANISM_104",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100034,
    InteractiveRadius = 200
  },
  [100035] = {
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 100035,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    InteractivePriority = 2,
    InteractiveRadius = 180
  },
  [100036] = {
    ConfirmText = "UI_Quest_WaitDafu",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 100036,
    InteractiveRadius = 100
  },
  [100037] = {
    ConfirmText = "UI_Drop_Check",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100037,
    InteractiveRadius = 100
  },
  [100038] = {
    ConfirmText = "UI_Npc_Name_TpSew",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100038,
    InteractiveAngle = 360,
    InteractiveRadius = 200,
    QuestInteractiveType = 1
  },
  [100039] = {
    ConfirmText = "TARGET_DUNGEON_101",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100039,
    InteractiveRadius = 100,
    QuestInteractiveType = 1
  },
  [100040] = {
    ConfirmText = "UI_Interact_Theater_Donate",
    HighLight = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_NoticeBoard",
    Id = 100040,
    InteractiveCondition = 8029,
    InteractivePriority = 3,
    InteractiveRadius = 300
  },
  [100041] = {
    ConfirmText = "UI_Drop_Xuedongzuo",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100041,
    InteractiveRadius = 500
  },
  [100042] = {
    ConfirmText = "UI_Drop_Zuodongzuo",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100042,
    InteractiveRadius = 500
  },
  [100043] = {
    ConfirmText = "UI_Drop_ZuoXia",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100043,
    InteractiveRadius = 500
  },
  [100044] = {
    ConfirmText = "UI_Drop_KongxiangdangA",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100044,
    InteractiveRadius = 500
  },
  [100045] = {
    ConfirmText = "UI_Drop_KongxiangdangB",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100045,
    InteractiveRadius = 500
  },
  [100046] = {
    ConfirmText = "UI_Drop_KongxiangdangC",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100046,
    InteractiveRadius = 500
  },
  [100047] = {
    ConfirmText = "UI_Drop_Naxianglu",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100047,
    InteractiveRadius = 500
  },
  [100048] = {
    ConfirmText = "UI_Drop_XiangnangA",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100048,
    InteractiveRadius = 500
  },
  [100049] = {
    ConfirmText = "UI_Drop_XiangnangB",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100049,
    InteractiveRadius = 500
  },
  [100050] = {
    ConfirmText = "UI_Drop_XiangnangC",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100050,
    InteractiveRadius = 500
  },
  [100051] = {
    ConfirmText = "UI_Drop_DengCiri",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100051,
    InteractiveRadius = 500
  },
  [100052] = {
    ConfirmText = "UI_Drop_Knock",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100052,
    InteractiveRadius = 100
  },
  [100053] = {
    ConfirmText = "UI_Drop_Touxi",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Training",
    Id = 100053,
    InteractiveAngle = 180,
    InteractiveRadius = 100
  },
  [100054] = {
    ConfirmText = "UI_Drop_Wait",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100054,
    InteractiveRadius = 100
  },
  [100055] = {
    ConfirmText = "UI_Drop_BuyPear",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100055,
    InteractiveRadius = 200
  },
  [100056] = {
    ConfirmText = "UI_MECHANISM_104",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100056,
    InteractiveRadius = 1000
  },
  [100057] = {
    ConfirmText = "UI_Drop_Rukou",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100057,
    InteractiveRadius = 500
  },
  [100058] = {
    ConfirmText = "UI_Drop_Jiqir",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100058,
    InteractiveRadius = 500
  },
  [100059] = {
    ConfirmText = "UI_Drop_Caiyao",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100059,
    InteractiveRadius = 500
  },
  [100060] = {
    ConfirmText = "UI_Drop_Duoyix",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100060,
    InteractiveRadius = 500
  },
  [100061] = {
    ConfirmText = "UI_Drop_Zouta",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100061,
    InteractiveRadius = 500
  },
  [100062] = {
    ConfirmText = "UI_Drop_SuyiKz",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100062,
    InteractiveRadius = 500
  },
  [100063] = {
    ConfirmText = "UI_Drop_KTJL",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100063,
    InteractiveRadius = 500
  },
  [100064] = {
    ConfirmText = "UI_Drop_Sheniao",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100064,
    InteractiveRadius = 500
  },
  [100065] = {
    ConfirmText = "UI_Drop_Tuimen",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100065,
    InteractiveRadius = 500
  },
  [100066] = {
    ConfirmText = "DROP_QUEST_BackYYG",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100066,
    InteractiveRadius = 500
  },
  [100067] = {
    ConfirmText = "UI_Drop_DengCiri",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100067,
    InteractiveRadius = 500
  },
  [100068] = {
    ConfirmText = "UI_Drop_ZhuiZong",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100068,
    InteractiveRadius = 300
  },
  [100069] = {
    ConfirmText = "UI_Drop_JuqueBoss",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100069,
    InteractiveRadius = 300
  },
  [100070] = {
    ConfirmText = "UI_CMNpc_Name_Album",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100070,
    InteractiveRadius = 200
  },
  [100071] = {
    ConfirmText = "UI_Drop_Jiguanniao",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100071,
    InteractiveRadius = 300
  },
  [100072] = {
    ConfirmText = "UI_Drop_JinruZ",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100072,
    InteractiveRadius = 500
  },
  [100073] = {
    ConfirmText = "DROP_QUEST_Taihao",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100073,
    InteractiveRadius = 500
  },
  [100074] = {
    ConfirmText = "Description_120205_12",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100074,
    InteractiveRadius = 500
  },
  [100075] = {
    ConfirmText = "UI_Drop_DengCiri",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100075,
    InteractiveRadius = 500
  },
  [100076] = {
    ConfirmText = "UI_Drop_DengCiri",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100076,
    InteractiveRadius = 500
  },
  [100077] = {
    ConfirmText = "UI_Drop_DengCiri",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100077,
    InteractiveRadius = 500
  },
  [100078] = {
    ConfirmText = "UI_Drop_DengCiri",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100078,
    InteractiveRadius = 500
  },
  [100079] = {
    ConfirmText = "UI_Drop_DengCiri",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100079,
    InteractiveRadius = 500
  },
  [100080] = {
    ConfirmText = "UI_Drop_DengCiri",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100080,
    InteractiveRadius = 500
  },
  [100081] = {
    ConfirmText = "UI_Drop_DengCiri",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100081,
    InteractiveRadius = 500
  },
  [100082] = {
    ConfirmText = "UI_Interact_Race_Lottery",
    HighLight = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_NoticeBoard",
    Id = 100082,
    InteractivePriority = 3,
    InteractiveRadius = 300
  },
  [100100] = {
    ConfirmText = "UI_Drop_OpenDoorTrain",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 100100,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100101] = {
    ConfirmText = "UI_Drop_PickupYanliao",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 100101,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100102] = {
    ConfirmText = "UI_Drop_TurnInYanliao",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_SubmitItem",
    Id = 100102,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100103] = {
    ConfirmText = "UI_Interactive_HoldingResearch",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100103,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100104] = {
    ConfirmText = "UI_Interactive_Research",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100104,
    InteractiveRadius = 150
  },
  [100105] = {
    ConfirmText = "DROP_QuestPlay_20040201",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100105,
    InteractiveRadius = 500
  },
  [100106] = {
    ConfirmText = "DROP_QuestPlay_20040202",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100106,
    InteractiveRadius = 500
  },
  [100107] = {
    ConfirmText = "UI_Drop_TakeClamp",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 100107,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100108] = {
    ConfirmText = "UI_Interactive_CleanClamp",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 100108,
    InteractiveRadius = 150,
    QuestInteractiveType = 1,
    TriggerInterAnim = "Operate_Normal_Montage"
  },
  [100109] = {
    ConfirmText = "UI_Interactive_OpenSafeBox",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 100109,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100110] = {
    ConfirmText = "UI_Interactive_SetPainkiller",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_SubmitItem",
    Id = 100110,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100111] = {
    ConfirmText = "UI_Interactive_SetPainkiller",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_SubmitItem",
    Id = 100111,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100112] = {
    ConfirmText = "UI_Interactive_SetPainkiller",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_SubmitItem",
    Id = 100112,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100113] = {
    ConfirmText = "UI_Drop_TakePainkiller",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 100113,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100114] = {
    ConfirmText = "UI_Drop_TurninZhixueqian",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_SubmitItem",
    Id = 100114,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100115] = {
    ConfirmText = "UI_Drop_JumpToZL",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 100115,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100116] = {
    ConfirmText = "UI_CMNpc_Name_Investigate",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100116,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100117] = {
    ConfirmText = "UI_CMNpc_Name_Investigate",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100117,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100118] = {
    ConfirmText = "UI_Interactive_Eavesdrop",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100118,
    InteractiveRadius = 250,
    QuestInteractiveType = 1
  },
  [100119] = {
    ConfirmText = "UI_Interactive_Eavesdrop",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100119,
    InteractiveRadius = 250,
    QuestInteractiveType = 1
  },
  [100120] = {
    ConfirmText = "UI_Drop_JumpToTrain",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 100120,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100121] = {
    ConfirmText = "UI_CMNpc_Name_Investigate",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100121,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100122] = {
    ConfirmText = "UI_CMNpc_Name_Investigate",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100122,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100123] = {
    ConfirmText = "UI_CMNpc_Name_Investigate",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100123,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100124] = {
    ConfirmText = "UI_Interactive_WipeGlass",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100124,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100125] = {
    ConfirmText = "UI_Interactive_GotoBHCZ",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 100125,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100126] = {
    ConfirmText = "UI_Interactive_GotoGZYT",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 100126,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100127] = {
    ConfirmText = "UI_Interactive_GotoCXQ",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 100127,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100128] = {
    ConfirmText = "UI_Interactive_GotoCKYT",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 100128,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100129] = {
    ConfirmText = "UI_Interactive_ZhengshiShenfen",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_SubmitItem",
    Id = 100129,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100130] = {
    ConfirmText = "UI_Interactive_REGotoYWS",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 100130,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100131] = {
    ConfirmText = "UI_Interactive_REZZZ",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 100131,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100132] = {
    ConfirmText = "UI_Interactive_HidePuren",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 100132,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100133] = {
    ConfirmText = "UI_Interactive_Fanzhao",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 100133,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100134] = {
    ConfirmText = "UI_CMNpc_Name_Investigate",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100134,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100135] = {
    ConfirmText = "UI_Interactive_SubmitProp",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100135,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100136] = {
    ConfirmText = "UI_Interactive_Bow",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100136,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100137] = {
    ConfirmText = "DROP_QuestPlay_20040202",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100137,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100138] = {
    ConfirmText = "DROP_QuestPlay_11021501",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 100138,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100139] = {
    ConfirmText = "DROP_QuestPlay_11023101",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100139,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100140] = {
    ConfirmText = "DROP_QuestPlay_11023102",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Sit",
    Id = 100140,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100141] = {
    ConfirmText = "DROP_QuestPlay_11023103",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 100141,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100142] = {
    ConfirmText = "DROP_QuestPlay_11023104",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Fix",
    Id = 100142,
    InteractiveRadius = 800,
    QuestInteractiveType = 1
  },
  [100143] = {
    ConfirmText = "DROP_QuestPlay_11023105",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 100143,
    InteractiveRadius = 800,
    QuestInteractiveType = 1
  },
  [100144] = {
    ConfirmText = "DROP_QuestPlay_11023106",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 100144,
    InteractiveRadius = 800,
    QuestInteractiveType = 1
  },
  [100145] = {
    ConfirmText = "DROP_QuestPlay_11023107",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 100145,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100146] = {
    ConfirmText = "DROP_QUEST_EntranceEX02",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Key",
    Id = 100146,
    InteractiveAngle = 120,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [100147] = {
    ConfirmText = "DROP_QUEST_ObservePattenEX02",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Check",
    Id = 100147,
    InteractiveAngle = 180,
    InteractiveRadius = 250,
    QuestInteractiveType = 1
  },
  [100148] = {
    ConfirmText = "DROP_QUEST_EntranceEX02_1",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Key",
    Id = 100148,
    InteractiveAngle = 120,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [100149] = {
    ConfirmText = "DROP_QUEST_EntranceEX02_2",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Key",
    Id = 100149,
    InteractiveAngle = 120,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [100150] = {
    ConfirmText = "DROP_QUEST_Observegun",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Key",
    Id = 100150,
    InteractiveAngle = 120,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [100151] = {
    ConfirmText = "DROP_QUEST_ObservePatten_Ground",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Check",
    Id = 100151,
    InteractiveAngle = 180,
    InteractiveRadius = 250,
    QuestInteractiveType = 1
  },
  [100152] = {
    ConfirmText = "DROP_QUEST_EntranceEX02_3",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Key",
    Id = 100152,
    InteractiveAngle = 120,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [100153] = {
    ConfirmText = "DROP_QUEST_Watchfaluxi",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Check",
    Id = 100153,
    InteractiveAngle = 120,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100154] = {
    ConfirmText = "DROP_QUEST_Pickup",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 100154,
    InteractiveAngle = 360,
    InteractiveRadius = 200,
    QuestInteractiveType = 1
  },
  [100155] = {
    ConfirmText = "DROP_QUEST_Sitdown",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 100155,
    InteractiveAngle = 45,
    InteractiveRadius = 150,
    PlayerFaceAngle = 45,
    QuestInteractiveType = 1
  },
  [100156] = {
    ConfirmText = "DROP_QUEST_TalkToEve",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 100156,
    InteractiveAngle = 180,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100157] = {
    ConfirmText = "DROP_QUEST_Transportjoystick",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 100157,
    InteractiveAngle = 120,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [100158] = {
    ConfirmText = "DROP_QuestPlay_11021301",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 100158,
    InteractiveAngle = 360,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [100159] = {
    ConfirmText = "DROP_QUEST_EntranceEX02_4",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Key",
    Id = 100159,
    InteractiveAngle = 120,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [100160] = {
    ConfirmText = "DROP_QuestPlay_11023201",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 100160,
    InteractiveAngle = 120,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [100161] = {
    ConfirmText = "DROP_QuestPlay_11023202",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Check",
    Id = 100161,
    InteractiveAngle = 120,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [100162] = {
    ConfirmText = "DROP_QUEST_watchshuzhi",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Check",
    Id = 100162,
    InteractiveAngle = 120,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [100163] = {
    ConfirmText = "DROP_QUEST_watchshiti",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Check",
    Id = 100163,
    InteractiveAngle = 120,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [100164] = {
    ConfirmText = "DROP_QUEST_watchluoshi",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Check",
    Id = 100164,
    InteractiveAngle = 120,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [100165] = {
    ConfirmText = "DROP_QUEST_ObservePatten_Ground2",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Check",
    Id = 100165,
    InteractiveAngle = 180,
    InteractiveRadius = 250,
    QuestInteractiveType = 1
  },
  [100166] = {
    ConfirmText = "DROP_QuestPlay_11023108",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Check",
    Id = 100166,
    InteractiveAngle = 180,
    InteractiveRadius = 250,
    QuestInteractiveType = 1
  },
  [100167] = {
    ConfirmText = "DROP_QUEST_ObservePatten_shanjiao",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Check",
    Id = 100167,
    InteractiveRadius = 250,
    QuestInteractiveType = 1
  },
  [100168] = {
    ConfirmText = "DROP_QUEST_ObservePatten_shanding",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Check",
    Id = 100168,
    InteractiveRadius = 250,
    QuestInteractiveType = 1
  },
  [100169] = {
    ConfirmText = "DROP_QUEST_thinkpatten",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Check",
    Id = 100169,
    InteractiveRadius = 250,
    QuestInteractiveType = 1
  },
  [100170] = {
    ConfirmText = "EX02_thinkpatten_Observe",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Check",
    Id = 100170,
    InteractiveRadius = 250,
    QuestInteractiveType = 1
  },
  [100171] = {
    ConfirmText = "DROP_QuestPlay_11023109",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 100171,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [100172] = {
    ConfirmText = "Quest_1301_Backtoquest01",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_TaskActivityMainLine",
    Id = 100172,
    InteractiveAngle = 360,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [100173] = {
    ConfirmText = "DROP_QuestPlay_11023203",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Leave",
    Id = 100173,
    InteractiveRadius = 250,
    QuestInteractiveType = 1
  },
  [100174] = {
    ConfirmText = "UI_MECHANISM_ZZJ_ENTER",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 100174,
    InteractiveAngle = 360,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [118001] = {
    ConfirmText = "UI_PickupExplore1",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 118001,
    InteractiveRadius = 150
  },
  [118002] = {
    ConfirmText = "UI_EXPLORE_BOX_1",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Box",
    Id = 118002,
    InteractiveRadius = 150
  },
  [118003] = {
    ConfirmText = "UI_MECHANISM_118003",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 118003
  },
  [118006] = {
    ConfirmText = "UI_MECHANISM_118006",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 118006
  },
  [118007] = {
    ConfirmText = "UI_MECHANISM_118007",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_GachaMachine",
    Id = 118007,
    InteractiveRadius = 600
  },
  [118008] = {
    ConfirmText = "UI_MECHANISM_118008",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Key",
    Id = 118008,
    InteractiveFailMsg = "UI_Extraction_TM_18",
    InteractiveRadius = 400
  },
  [118009] = {
    ConfirmText = "UI_MECHANISM_118009",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 118009,
    InteractiveRadius = 300
  },
  [118010] = {
    ConfirmText = "UI_MECHANISM_118010",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 118010,
    InteractiveRadius = 300
  },
  [118011] = {
    ConfirmText = "UI_MECHANISM_118011",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 118011,
    InteractiveRadius = 300
  },
  [118012] = {
    ConfirmText = "UI_MECHANISM_118012",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 118012,
    InteractiveRadius = 300
  },
  [118013] = {
    ConfirmText = "UI_MECHANISM_118013",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 118013,
    InteractiveRadius = 300
  },
  [118014] = {
    ConfirmText = "UI_MECHANISM_118014",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 118014,
    InteractiveRadius = 300
  },
  [118015] = {
    ConfirmText = "UI_MECHANISM_118015",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 118015,
    InteractiveRadius = 300
  },
  [118016] = {
    ConfirmText = "UI_MECHANISM_118016",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 118016,
    InteractiveRadius = 300
  },
  [118017] = {
    ConfirmText = "UI_MECHANISM_118017",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 118017,
    InteractiveRadius = 150
  },
  [118018] = {
    ConfirmText = "UI_Extraction_TM_7",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Sacrifice",
    Id = 118018,
    InteractiveFailMsg = "UI_Extraction_TM_8",
    InteractiveRadius = 300
  },
  [118019] = {
    AutoRotate = true,
    ConfirmText = "UI_Extraction_TM_37",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Fix",
    Id = 118019,
    InteractiveRadius = 200,
    TriggerInterAnim = "Interactive_01_Montage"
  },
  [118020] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_118015",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 118020,
    InteractiveRadius = 200
  },
  [118021] = {
    ConfirmText = "UI_MECHANISM_118021",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 118021,
    InteractiveRadius = 150
  },
  [118022] = {
    ConfirmText = "UI_MECHANISM_118022",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 118022,
    InteractiveRadius = 150
  },
  [118023] = {
    ConfirmText = "UI_MECHANISM_118023",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 118023,
    InteractiveRadius = 150
  },
  [118024] = {
    ConfirmText = "UI_MECHANISM_118024",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Pick",
    Id = 118024,
    InteractiveRadius = 150
  },
  [118025] = {
    ConfirmText = "UI_MECHANISM_118025",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Key",
    Id = 118025,
    InteractiveFailMsg = "UI_Extraction_TM_18",
    InteractiveRadius = 400
  },
  [118026] = {
    ConfirmText = "UI_MECHANISM_118026",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Key",
    Id = 118026,
    InteractiveFailMsg = "UI_Extraction_TM_18",
    InteractiveRadius = 400
  },
  [118027] = {
    ConfirmText = "UI_Extraction_TM_32",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_AcceptTask",
    Id = 118027
  },
  [119001] = {
    ConfirmText = "UI_Interactive_ChahuXier",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 119001,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    InteractiveRadius = 150,
    TriggerInterAnim = "Interactive_MakeTea_Montage"
  },
  [119002] = {
    ConfirmText = "UI_Interactive_ChabeiXier",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 119002,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    TriggerInterAnim = "Interactive_MakeTea_Montage"
  },
  [119003] = {
    ConfirmText = "UI_Interactive_ZhadanFuluo",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 119003,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    TriggerInterAnim = "Interactive_01_Montage"
  },
  [119004] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_LightSwitchInter",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 119004,
    InteractiveRadius = 400
  },
  [119005] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_ClockInter",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 119005,
    InteractiveRadius = 400
  },
  [119006] = {
    AutoRotate = true,
    ConfirmText = "UI_MECHANISM_CleanAsh",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 119006,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    InteractiveRadius = 400,
    TriggerInterAnim = "Interactive_01_Montage"
  },
  [119007] = {
    ConfirmText = "UI_MECHANISM_FixGlass",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Mechanism",
    Id = 119007,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    InteractiveRadius = 200,
    TriggerInterAnim = "Interactive_01_Montage"
  },
  [120701] = {
    ConfirmText = "UI_Drop_120701",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 120701,
    InteractiveRadius = 200
  },
  [120702] = {
    ConfirmText = "UI_Drop_120702",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 120702,
    InteractiveRadius = 200
  },
  [120703] = {
    ConfirmText = "UI_Drop_120703",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 120703,
    InteractiveRadius = 200
  },
  [120704] = {
    ConfirmText = "UI_Drop_120704",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 120704,
    InteractiveRadius = 200
  },
  [120705] = {
    ConfirmText = "UI_Drop_120705",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 120705,
    InteractiveRadius = 200
  },
  [120706] = {
    ConfirmText = "UI_Drop_120706",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 120706,
    InteractiveRadius = 200
  },
  [120707] = {
    ConfirmText = "UI_Drop_120707",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 120707,
    InteractiveRadius = 200
  },
  [120708] = {
    ConfirmText = "UI_Drop_120708",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 120708,
    InteractiveRadius = 200
  },
  [120709] = {
    ConfirmText = "UI_Drop_120709",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 120709,
    InteractiveRadius = 200
  },
  [120710] = {
    ConfirmText = "UI_Drop_120710",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 120710,
    InteractiveRadius = 200
  },
  [120711] = {
    ConfirmText = "UI_Drop_120711",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 120711,
    InteractiveRadius = 200
  },
  [120712] = {
    ConfirmText = "UI_Drop_120712",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 120712,
    InteractiveRadius = 200
  },
  [120713] = {
    ConfirmText = "UI_Drop_120713",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 120713,
    InteractiveRadius = 200
  },
  [120714] = {
    ConfirmText = "UI_Drop_120714",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 120714,
    InteractiveRadius = 200
  },
  [1030601] = {
    ConfirmText = "DROP_QUEST_THEAACTOR",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 1030601,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [1030602] = {
    ConfirmText = "DROP_QUEST_BODY01",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 1030602,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [1030603] = {
    ConfirmText = "DROP_QUEST_BODY02",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Talk",
    Id = 1030603,
    InteractiveAngle = 120,
    InteractivePriority = 2,
    InteractiveRadius = 300
  },
  [10002401] = {
    ConfirmText = "UI_CONFIRM_FISHING",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Angling",
    Id = 10002401,
    InteractiveFailMsg = "UI_INTERACTIVE_FAILMSG",
    InteractivePriority = 3,
    InteractiveRadius = 150
  },
  [12080101] = {
    ConfirmText = "DROP_QUEST_12080101_ENTERSTATION",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 12080101,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [12080102] = {
    ConfirmText = "DROP_QUEST_12080102_XUNZHAOKanuo",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 12080102,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [12080104] = {
    ConfirmText = "DROP_QUEST_12080104_xunzhaoekanuo",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 12080104,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [12080105] = {
    ConfirmText = "DROP_QUEST_12080105_xunzhaoekanuo02",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 12080105,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [12080106] = {
    ConfirmText = "DROP_QUEST_12080106_observe",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 12080106,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [12080107] = {
    ConfirmText = "DROP_QUEST_12080107_Boss",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 12080107,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [12080108] = {
    ConfirmText = "DROP_QUEST_12080108_Punish",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 12080108,
    InteractiveRadius = 300,
    QuestInteractiveType = 1
  },
  [12080109] = {
    ConfirmText = "DROP_QUEST_12080108_Knock",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 12080109,
    InteractiveRadius = 80,
    QuestInteractiveType = 1
  },
  [12080111] = {
    ConfirmText = "DROP_QUEST_12080106_Transform",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 12080111,
    InteractiveRadius = 150,
    QuestInteractiveType = 1
  },
  [20040507] = {
    ConfirmText = "UI_Drop_Trytofind01",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 20040507,
    InteractiveRadius = 200
  },
  [20040508] = {
    ConfirmText = "UI_Drop_Trytofind02",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 20040508,
    InteractiveRadius = 200
  },
  [20040509] = {
    ConfirmText = "UI_Drop_LookaboutXiu",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Interactive/T_Interactive_Survey",
    Id = 20040509,
    InteractiveRadius = 200
  }
})
