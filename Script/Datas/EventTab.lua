local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("EventTab", {
  [1] = {
    EventId = {103001},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_RougeJump.T_Activity_Tab_Head_RougeJump",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Rouge.T_Activity_Tab_Sign_Rouge",
    EventTabId = 1,
    EventTabName = "Event_Tab_103001",
    ReddotNode = "Acti_Rouge",
    Sequence = 50
  },
  [2] = {
    EventId = {101001},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SevenDaySaiqi.T_Activity_Tab_Head_SevenDaySaiqi",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SevenDaySaiqi.T_Activity_Tab_Sign_SevenDaySaiqi",
    EventTabId = 2,
    EventTabName = "Event_Tab_101001",
    ReddotNode = "Acti_SignInSaiqi",
    Sequence = 100
  },
  [4] = {
    EventId = {103002},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 4,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss01",
    Sequence = 55
  },
  [6] = {
    EventId = {103003},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Aote.T_Activity_Tab_Head_TryOut_Aote",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Aote.T_Activity_Tab_Sign_TryOut_Aote",
    EventTabId = 6,
    EventTabName = "Event_Tab_103003",
    ReddotNode = "Acti_GiveAoge",
    Sequence = 70
  },
  [7] = {
    EventId = {103004},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Dafu.T_Activity_Tab_Head_TryOut_Dafu",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Dafu.T_Activity_Tab_Sign_TryOut_Dafu",
    EventTabId = 7,
    EventTabName = "Event_Tab_103004",
    ReddotNode = "Acti_GiveDafunie",
    Sequence = 65
  },
  [8] = {
    EventId = {105001},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_RechargeRebate.T_Activity_Tab_Head_RechargeRebate",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_RechargeRebate.T_Activity_Tab_Head_RechargeRebate",
    EventTabId = 8,
    EventTabName = "Event_Tab_105001",
    Sequence = 65
  },
  [9] = {
    EventId = {103005},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_ZhiLiu.T_Activity_Tab_Head_ZhiLiu",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Zhiliu.T_Activity_Tab_Sign_Zhiliu",
    EventTabId = 9,
    EventTabName = "Event_Tab_103005",
    ReddotNode = "Acti_ZhiliuEvent",
    Sequence = 93
  },
  [10] = {
    EventId = {106001},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TrainingLevel.T_Activity_Tab_Head_TrainingLevel",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TrainingLevel.T_Activity_Tab_Sign_TrainingLevel",
    EventTabId = 10,
    EventTabName = "Event_Tab_106001",
    ReddotNode = "Acti_ChallengeLevel",
    Sequence = 81
  },
  [11] = {
    EventId = {
      105102011,
      105102012,
      105102013
    },
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Saiqi01.T_Activity_Tab_Head_TryOut_Saiqi01",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Saiqi01.T_Activity_Tab_Sign_TryOut_Saiqi01",
    EventTabId = 11,
    EventTabName = "Event_Tab_105102011",
    ReddotNode = "Acti_TrailSkin01",
    Sequence = 85
  },
  [12] = {
    EventId = {103006},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_JJGame.T_Activity_Tab_Head_JJGame",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_JJGame.T_Activity_Tab_Sign_JJGame",
    EventTabId = 12,
    EventTabName = "Event_Tab_103006",
    Sequence = 91
  },
  [13] = {
    EventId = {105101013},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Baiheng.T_Activity_Tab_Head_TryOut_Baiheng",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Baiheng.T_Activity_Tab_Sign_TryOut_Baiheng",
    EventTabId = 13,
    EventTabName = "Event_Tab_CharTrialEvent",
    ReddotNode = "Acti_TrailFuShuChar",
    Sequence = 94
  },
  [14] = {
    EventId = {105101014},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Feina.T_Activity_Tab_Head_TryOut_Feina",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Feina.T_Activity_Tab_Sign_TryOut_Feina",
    EventTabId = 14,
    EventTabName = "Event_Tab_CharTrialEvent",
    ReddotNode = "Acti_TrailFeinaChar",
    Sequence = 85
  },
  [15] = {
    EventId = {101002},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SevenDayBaiheng.T_Activity_Tab_Head_SevenDayBaiheng",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SevenDayBaiheng.T_Activity_Tab_Sign_SevenDayBaiheng",
    EventTabId = 15,
    EventTabName = "Event_Tab_101002",
    ReddotNode = "Acti_SignInFuShu",
    Sequence = 100
  },
  [16] = {
    EventId = {103007},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Fort.T_Activity_Tab_Head_Fort",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Fort.T_Activity_Tab_Sign_Fort",
    EventTabId = 16,
    EventTabName = "Event_Tab_103007",
    ReddotNode = "Acti_PaoTaiTab",
    Sequence = 92
  },
  [17] = {
    EventId = {103008},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SevenDaySign.T_Activity_Tab_Head_SevenDaySign",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_CommunityFollow.T_Activity_Tab_Sign_CommunityFollow",
    EventTabId = 17,
    EventTabName = "Event_Tab_103008",
    ReddotNode = "Acti_Community",
    Sequence = 45
  },
  [18] = {
    EventId = {107001},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TenTimesRewards.T_Activity_Tab_Head_TenTimesRewards",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TenTimesRewards.T_Activity_Tab_Sign_TenTimesRewards",
    EventTabId = 18,
    EventTabName = "Event_Tab_107001",
    ReddotNode = "Acti_BetaAward",
    Sequence = 98
  },
  [19] = {
    EventId = {103009001},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_DoubleMod.T_Activity_Tab_Head_DoubleMod",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_DoubleMod.T_Activity_Tab_Sign_DoubleMod",
    EventTabId = 19,
    EventTabName = "Event_Tab_103009001",
    ReddotNode = "Acti_DobuleMod",
    Sequence = 91
  },
  [21] = {
    EventId = {107002},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_LoginReward.T_Activity_Tab_Head_LoginReward",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_LoginReward.T_Activity_Tab_Sign_LoginReward",
    EventTabId = 21,
    EventTabName = "Event_Tab_107002",
    ReddotNode = "Acti_MultiDeviceLogin",
    Sequence = 40
  },
  [22] = {
    EventId = {102001},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_East_Season01.T_Activity_Tab_Head_East_Season01",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_East_Season01.T_Activity_Tab_Sign_East_Season01",
    EventTabId = 22,
    EventTabName = "Event_Tab_102001",
    ReddotNode = "Acti_DongGuo",
    Sequence = 82
  },
  [23] = {
    EventId = {108001},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Temple_Solo.T_Activity_Tab_Head_Temple_Solo",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Temple_Solo.T_Activity_Tab_Sign_Temple_Solo",
    EventTabId = 23,
    EventTabName = "Event_Tab_108001",
    ReddotNode = "Acti_TempleTab",
    Sequence = 91
  },
  [24] = {
    EventId = {103010},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_FeinaEvent.T_Activity_Tab_Head_FeinaEvent",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_FeinaEvent.T_Activity_Tab_Sign_FeinaEvent",
    EventTabId = 24,
    EventTabName = "Event_Tab_103010",
    ReddotNode = "Acti_FeinaEvent",
    Sequence = 95
  },
  [25] = {
    EventId = {103011},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Theater.T_Activity_Tab_Head_Theater",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Theater.T_Activity_Tab_Sign_Theater",
    EventTabId = 25,
    EventTabName = "Event_Tab_103011",
    ReddotNode = "Acti_Theater",
    Sequence = 89
  },
  [26] = {
    EventId = {101003},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SevenDayFeiNa.T_Activity_Tab_Head_SevenDayFeiNa",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SevenDayFeiNa.T_Activity_Tab_Sign_SevenDayFeiNa",
    EventTabId = 26,
    EventTabName = "Event_Tab_101003",
    ReddotNode = "Acti_SignInFeina",
    Sequence = 100
  },
  [27] = {
    EventId = {103012},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Baonu.T_Activity_Tab_Head_TryOut_Baonu",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Baonu.T_Activity_Tab_Sign_TryOut_Baonu",
    EventTabId = 27,
    EventTabName = "Event_Tab_103012",
    ReddotNode = "Acti_GiveBaonu",
    Sequence = 60
  },
  [28] = {
    EventId = {1030022},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 28,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 55
  },
  [29] = {
    EventId = {103013},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Songlu.T_Activity_Tab_Head_TryOut_Songlu",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Songlu.T_Activity_Tab_Sign_TryOut_Songlu",
    EventTabId = 29,
    EventTabName = "Event_Tab_103013",
    ReddotNode = "Acti_GiveSonglu",
    Sequence = 75
  },
  [30] = {
    EventId = {107003},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_CoopOnline.T_Activity_Tab_Head_CoopOnline",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_CoopOnline.T_Activity_Tab_Sign_CoopOnline",
    EventTabId = 30,
    EventTabName = "Event_Tab_107003",
    ReddotNode = "Acti_RegionOnline",
    Sequence = 80
  },
  [31] = {
    EventId = {109001},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SpecialPage.T_Activity_Tab_Head_SpecialPage",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SpecialPage.T_Activity_Tab_Sign_SpecialPage",
    EventTabId = 31,
    EventTabName = "Event_Tab_109001",
    ReddotNode = "Acti_WebJumpEvent01",
    Sequence = 83
  },
  [32] = {
    EventId = {111001},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_GuildWar.T_Activity_Tab_Head_GuildWar",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_GuildWar.T_Activity_Tab_Sign_GuildWar",
    EventTabId = 32,
    EventTabName = "Event_Raid_Title",
    ReddotNode = "Acti_SoloRaid",
    Sequence = 93
  },
  [33] = {
    EventId = {101004},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Warmup.T_Activity_Tab_Head_Warmup",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Warmup.T_Activity_Tab_Sign_Warmup",
    EventTabId = 33,
    EventTabName = "Event_Tab_101004",
    ReddotNode = "Acti_SignInYure",
    Sequence = 90
  },
  [34] = {
    EventId = {1020012},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_East_Season02.T_Activity_Tab_Head_East_Season02",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_East_Season02.T_Activity_Tab_Sign_East_Season02",
    EventTabId = 34,
    EventTabName = "Event_Tab_1020012",
    ReddotNode = "Acti_DongGuo02",
    Sequence = 1306
  },
  [35] = {
    EventId = {105102014},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Baiheng01.T_Activity_Tab_Head_TryOut_Baiheng01",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Baiheng01.T_Activity_Tab_Sign_TryOut_Baiheng01",
    EventTabId = 35,
    EventTabName = "Event_Tab_105102014",
    ReddotNode = "Acti_TrailFuShuSkin01",
    Sequence = 95
  },
  [36] = {
    EventId = {101005},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SevenDayKezhou.T_Activity_Tab_Head_SevenDayKezhou",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SevenDayKezhou.T_Activity_Tab_Sign_SevenDayKezhou",
    EventTabId = 36,
    EventTabName = "Event_Tab_101005",
    ReddotNode = "Acti_SignInKezhou",
    Sequence = 100
  },
  [37] = {
    EventId = {105101015},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Kezhou.T_Activity_Tab_Head_TryOut_Kezhou",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Kezhou.T_Activity_Tab_Sign_TryOut_Kezhou",
    EventTabId = 37,
    EventTabName = "Event_Tab_CharTrialEvent",
    ReddotNode = "Acti_TrailKezhouChar",
    Sequence = 94
  },
  [38] = {
    EventId = {1030023},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 38,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 55
  },
  [39] = {
    EventId = {1030024},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 39,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 55
  },
  [40] = {
    EventId = {110001},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_WuyoushengEvent",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_WuyoushengEvent",
    EventTabId = 40,
    EventTabName = "Event_Tab_110001",
    ReddotNode = "Acti_WuyoushengTab",
    Sequence = 89
  },
  [41] = {
    EventId = {103015},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_BagGame.T_Activity_Tab_Head_BagGame",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_BagGame.T_Activity_Tab_Sign_BagGame",
    EventTabId = 41,
    EventTabName = "Event_Tab_103015",
    ReddotNode = "Acti_BagGame",
    Sequence = 1309
  },
  [42] = {
    EventId = {103017},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Camera.T_Activity_Tab_Head_Camera",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Camera.T_Activity_Tab_Sign_Camera",
    EventTabId = 42,
    EventTabName = "Event_Title_103017",
    ReddotNode = "Acti_CameraGame",
    Sequence = 1305
  },
  [43] = {
    EventId = {103016},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_AutoChess.T_Activity_Tab_Head_AutoChess",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_AutoChess.T_Activity_Tab_Sign_AutoChess",
    EventTabId = 43,
    EventTabName = "Event_Tab_103016",
    ReddotNode = "Acti_AutoChess",
    Sequence = 86
  },
  [44] = {
    EventId = {105102015},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Zhiliu01",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Zhiliu01",
    EventTabId = 44,
    EventTabName = "Event_Tab_ZhiliuSkinTrialEvent",
    ReddotNode = "Acti_TrailZhiliuSkin01",
    Sequence = 95
  },
  [45] = {
    EventId = {105101016},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_ZhiLiu.T_Activity_Tab_Head_ZhiLiu",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Zhiliu.T_Activity_Tab_Sign_Zhiliu",
    EventTabId = 45,
    EventTabName = "Event_Tab_CharTrialEvent",
    ReddotNode = "Acti_TrailZhiliuChar",
    Sequence = 94
  },
  [46] = {
    EventId = {105101017},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Yuming",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Yuming",
    EventTabId = 46,
    EventTabName = "Event_Tab_CharTrialEvent",
    ReddotNode = "Acti_TrailYumingChar",
    Sequence = 94
  },
  [47] = {
    EventId = {101006},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SevenDayZhiliu",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SevenDayZhiliu",
    EventTabId = 47,
    EventTabName = "Event_Tab_101006",
    ReddotNode = "Acti_SignInZhiliu",
    Sequence = 100
  },
  [48] = {
    EventId = {101007},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SevenDayYuming",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SevenDayYuming",
    EventTabId = 48,
    EventTabName = "Event_Tab_101007",
    ReddotNode = "Acti_SignInYuming",
    Sequence = 100
  },
  [49] = {
    EventId = {10300601},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_JJGame.T_Activity_Tab_Head_JJGame",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_JJGame.T_Activity_Tab_Sign_JJGame",
    EventTabId = 49,
    EventTabName = "Event_Tab_103006",
    ReddotNode = "Acti_MidTerm",
    Sequence = 90
  },
  [50] = {
    EventId = {103018},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Fool.T_Activity_Tab_Head_Fool",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Fool.T_Activity_Tab_Sign_Fool",
    EventTabId = 50,
    EventTabName = "Event_Tab_103018",
    ReddotNode = "Acti_AprilFoolDayTab",
    Sequence = 92
  },
  [51] = {
    EventId = {112001},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_OnlineTime.T_Activity_Tab_Head_OnlineTime",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_OnlineTime.T_Activity_Tab_Sign_OnlineTime",
    EventTabId = 51,
    EventTabName = "Event_Tab_112001",
    ReddotNode = "Acti_OnlineTime",
    Sequence = 87
  },
  [52] = {
    EventId = {113001},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Recharge106.T_Activity_Tab_Head_Recharge106",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Recharge106.T_Activity_Tab_Sign_Recharge106",
    EventTabId = 52,
    EventTabName = "Event_Tab_113001",
    ReddotNode = "Acti_TotalRecharge",
    Sequence = 1690
  },
  [53] = {
    EventId = {114001},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Return.T_Activity_Tab_Head_Return",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Return.T_Activity_Tab_Sign_Return",
    EventTabId = 53,
    EventTabName = "Event_Tab_114001",
    ReddotNode = "Acti_ComeBackTab",
    Sequence = 99999
  },
  [54] = {
    EventId = {103019},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_InviteCode.T_Activity_Tab_Head_InviteCode",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_InviteCode.T_Activity_Tab_Sign_InviteCode",
    EventTabId = 54,
    EventTabName = "Event_Tab_103019",
    Sequence = 85
  },
  [55] = {
    EventId = {1030025},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 55,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 55
  },
  [56] = {
    EventId = {1030026},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 56,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 55
  },
  [57] = {
    EventId = {101008},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Warmup_Suyi.T_Activity_Tab_Head_Warmup_Suyi",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Warmup_Suyi.T_Activity_Tab_Sign_Warmup_Suyi",
    EventTabId = 57,
    EventTabName = "Event_Tab_101008",
    ReddotNode = "Acti_SignInYure",
    Sequence = 84
  },
  [58] = {
    EventId = {103009002},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_DoubleMod.T_Activity_Tab_Head_DoubleMod",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_DoubleMod.T_Activity_Tab_Sign_DoubleMod",
    EventTabId = 58,
    EventTabName = "Event_Tab_103009001",
    ReddotNode = "Acti_DobuleMod",
    Sequence = 88
  },
  [59] = {
    EventId = {103009003},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_DoubleMod.T_Activity_Tab_Head_DoubleMod",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_DoubleMod.T_Activity_Tab_Sign_DoubleMod",
    EventTabId = 59,
    EventTabName = "Event_Tab_103009001",
    ReddotNode = "Acti_DobuleMod",
    Sequence = 88
  },
  [60] = {
    EventId = {103014},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SoloTreasure.T_Activity_Tab_Head_SoloTreasure",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SoloTreasure.T_Activity_Tab_Sign_SoloTreasure",
    EventTabId = 60,
    EventTabName = "Event_Tab_103014",
    ReddotNode = "Acti_SoloTreasureTab",
    Sequence = 1312
  },
  [61] = {
    EventId = {103020},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_AccessoryDrop.T_Activity_Tab_Head_AccessoryDrop",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_AccessoryDrop.T_Activity_Tab_Sign_AccessoryDrop",
    EventTabId = 61,
    EventTabName = "Event_Title_103020",
    ReddotNode = "Acti_AccessoryDrop01",
    Sequence = 1303
  },
  [62] = {
    EventId = {105102016},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Suyi01",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Suyi01",
    EventTabId = 62,
    EventTabName = "Event_Tab_SuyiSkinTrialEvent",
    ReddotNode = "Acti_TrailSuyiSkin01",
    Sequence = 1317
  },
  [63] = {
    EventId = {105101018},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Suyi.T_Activity_Tab_Head_TryOut_Suyi",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Suyi.T_Activity_Tab_Sign_TryOut_Suyi",
    EventTabId = 63,
    EventTabName = "Event_Tab_CharTrialEvent",
    ReddotNode = "Acti_TrailSuyiChar",
    Sequence = 1316
  },
  [64] = {
    EventId = {105101019},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Kami",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Kami",
    EventTabId = 64,
    EventTabName = "Event_Tab_CharTrialEvent",
    ReddotNode = "Acti_TrailKamiChar",
    Sequence = 1314
  },
  [65] = {
    EventId = {112002},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_OnlineTime.T_Activity_Tab_Head_OnlineTime",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_OnlineTime.T_Activity_Tab_Sign_OnlineTime",
    EventTabId = 65,
    EventTabName = "Event_Tab_112001",
    ReddotNode = "Acti_OnlineTime",
    Sequence = 1311
  },
  [66] = {
    EventId = {101009},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Warmup_Fuluo.T_Activity_Tab_Head_Warmup_Fuluo",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Warmup_Fuluo.T_Activity_Tab_Sign_Warmup_Fuluo",
    EventTabId = 66,
    EventTabName = "Event_Tab_101009",
    ReddotNode = "Acti_SignInYure",
    Sequence = 1308
  },
  [67] = {
    EventId = {103009004},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_DoubleMod.T_Activity_Tab_Head_DoubleMod",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_DoubleMod.T_Activity_Tab_Sign_DoubleMod",
    EventTabId = 67,
    EventTabName = "Event_Tab_103009001",
    ReddotNode = "Acti_DoubleMod130",
    Sequence = 1304
  },
  [68] = {
    EventId = {103009005},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_DoubleMod.T_Activity_Tab_Head_DoubleMod",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_DoubleMod.T_Activity_Tab_Sign_DoubleMod",
    EventTabId = 68,
    EventTabName = "Event_Tab_103009001",
    ReddotNode = "Acti_DoubleMod135",
    Sequence = 1310
  },
  [69] = {
    EventId = {101010},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SevenDaySuyi.T_Activity_Tab_Head_SevenDaySuyi",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SevenDaySuyi.T_Activity_Tab_Sign_SevenDaySuyi",
    EventTabId = 69,
    EventTabName = "Event_Tab_101010",
    ReddotNode = "Acti_SignInSuyi",
    Sequence = 1319
  },
  [70] = {
    EventId = {101011},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SevenDayKami.T_Activity_Tab_Head_SevenDayKami",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SevenDayKami.T_Activity_Tab_Sign_SevenDayKami",
    EventTabId = 70,
    EventTabName = "Event_Tab_101011",
    ReddotNode = "Acti_SignInKami",
    Sequence = 1318
  },
  [71] = {
    EventId = {103021},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_LimitedPrizePool.T_Activity_Tab_Head_LimitedPrizePool",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_LimitedPrizePool.T_Activity_Tab_Sign_LimitedPrizePool",
    EventTabId = 71,
    EventTabName = "Event_Title_103021",
    ReddotNode = "Acti_LimitedPrize_103021",
    Sequence = 1789
  },
  [72] = {
    EventId = {109002},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SpecialPage_Fuluo.T_Activity_Tab_Head_SpecialPage_Fuluo'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SpecialPage_Fuluo.T_Activity_Tab_Sign_SpecialPage_Fuluo'",
    EventTabId = 72,
    EventTabName = "Event_Tab_109002",
    ReddotNode = "Acti_WebJumpEvent01",
    Sequence = 1307
  },
  [73] = {
    EventId = {1030027},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 73,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 1302
  },
  [74] = {
    EventId = {1030028},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 74,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 1301
  },
  [75] = {
    EventId = {101012},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SevenDayFuluo.T_Activity_Tab_Head_SevenDayFuluo",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SevenDayFuluo.T_Activity_Tab_Sign_SevenDayFuluo",
    EventTabId = 75,
    EventTabName = "Event_Tab_101012",
    ReddotNode = "Acti_SignInFuluo",
    Sequence = 1419
  },
  [76] = {
    EventId = {101013},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SevenDayXier.T_Activity_Tab_Head_SevenDayXier",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SevenDayXier.T_Activity_Tab_Sign_SevenDayXier",
    EventTabId = 76,
    EventTabName = "Event_Tab_101013",
    ReddotNode = "Acti_SignInXier",
    Sequence = 1419
  },
  [77] = {
    EventId = {10300602},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_JJGame.T_Activity_Tab_Head_JJGame",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_JJGame.T_Activity_Tab_Sign_JJGame",
    EventTabId = 77,
    EventTabName = "Event_Tab_103006",
    ReddotNode = "Acti_JJGame",
    Sequence = 1410
  },
  [78] = {
    EventId = {105101020},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Fuluo",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Fuluo",
    EventTabId = 78,
    EventTabName = "Event_Tab_CharTrialEvent",
    ReddotNode = "Acti_TrailFuluoChar",
    Sequence = 1416
  },
  [79] = {
    EventId = {105101021},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Xier",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Xier",
    EventTabId = 79,
    EventTabName = "Event_Tab_CharTrialEvent",
    ReddotNode = "Acti_TrailXierChar",
    Sequence = 1414
  },
  [80] = {
    EventId = {105102022},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Fuluo01",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Fuluo01",
    EventTabId = 80,
    EventTabName = "Event_Tab_FuluoSkinTrialEvent",
    ReddotNode = "Acti_TrailFuluoSkin01",
    Sequence = 1417
  },
  [81] = {
    EventId = {103022},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Permanent_01.T_Activity_Tab_Head_Permanent_01'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Permanent_01.T_Activity_Tab_Sign_Permanent_01'",
    EventTabId = 81,
    EventTabName = "Event_Tab_103022",
    ReddotNode = "Acti_PermanentReward",
    Sequence = 9998
  },
  [82] = {
    EventId = {101014},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_14DaySign.T_Activity_Tab_Head_14DaySign'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_14DaySign.T_Activity_Tab_Sign_14DaySign'",
    EventTabId = 82,
    EventTabName = "Event_Tab_101014",
    ReddotNode = "Acti_SignIn14",
    Sequence = 9997
  },
  [83] = {
    EventId = {1030029},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 83,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 1402
  },
  [84] = {
    EventId = {1030030},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 84,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 1401
  },
  [85] = {
    EventId = {10301101},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Theater.T_Activity_Tab_Head_Theater",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Theater.T_Activity_Tab_Sign_Theater",
    EventTabId = 85,
    EventTabName = "Event_Tab_10301101",
    ReddotNode = "Acti_Theater",
    Sequence = 1401
  },
  [86] = {
    EventId = {105102023},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Shuimu02",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Shuimu02",
    EventTabId = 86,
    EventTabName = "Event_Tab_shuimuhunshaSkinTrialEvent",
    ReddotNode = "Acti_TrailShuimuSkin02",
    Sequence = 1418
  },
  [87] = {
    EventId = {112003},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_OnlineTime.T_Activity_Tab_Head_OnlineTime",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_OnlineTime.T_Activity_Tab_Sign_OnlineTime",
    EventTabId = 87,
    EventTabName = "Event_Tab_112001",
    ReddotNode = "Acti_OnlineTime",
    Sequence = 1411
  },
  [88] = {
    EventId = {109003},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SpecialPage_Eve.T_Activity_Tab_Head_SpecialPage_Eve'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SpecialPage_Eve.T_Activity_Tab_Sign_SpecialPage_Eve'",
    EventTabId = 88,
    EventTabName = "Event_Tab_109003",
    ReddotNode = "Acti_WebJumpEvent01",
    Sequence = 1407
  },
  [89] = {
    EventId = {101015},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_WarmUp_Eve.T_Activity_Tab_Head_WarmUp_Eve",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_WarmUp_Eve.T_Activity_Tab_Sign_WarmUp_Eve",
    EventTabId = 89,
    EventTabName = "Event_Tab_101015",
    ReddotNode = "Acti_SignInYure",
    Sequence = 1408
  },
  [90] = {
    EventId = {103009006},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_DoubleMod.T_Activity_Tab_Head_DoubleMod",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_DoubleMod.T_Activity_Tab_Sign_DoubleMod",
    EventTabId = 90,
    EventTabName = "Event_Tab_103009001",
    ReddotNode = "Acti_DoubleMod140",
    Sequence = 1404
  },
  [91] = {
    EventId = {103009007},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_DoubleMod.T_Activity_Tab_Head_DoubleMod",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_DoubleMod.T_Activity_Tab_Sign_DoubleMod",
    EventTabId = 91,
    EventTabName = "Event_Tab_103009001",
    ReddotNode = "Acti_DoubleMod145",
    Sequence = 1410
  },
  [92] = {
    EventId = {102002},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_WorldExplore_V14_Season01",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_WorldExplore_V14_Season01",
    EventTabId = 92,
    EventTabName = "Event_Tab_102002",
    ReddotNode = "Acti_Chezhan",
    Sequence = 1406
  },
  [93] = {
    EventId = {10302001},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_AccessoryDrop.T_Activity_Tab_Head_AccessoryDrop",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_AccessoryDrop.T_Activity_Tab_Sign_AccessoryDrop",
    EventTabId = 93,
    EventTabName = "Event_Title_103020",
    ReddotNode = "Acti_AccessoryDrop02",
    Sequence = 1403
  },
  [94] = {
    EventId = {103023},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_InviteCode.T_Activity_Tab_Head_InviteCode",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_InviteCode.T_Activity_Tab_Sign_InviteCode",
    EventTabId = 94,
    EventTabName = "Event_Tab_103019",
    Sequence = 1485
  },
  [95] = {
    EventId = {10302101},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_LimitedPrizePool_Nun.T_Activity_Tab_Head_LimitedPrizePool_Nun'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_LimitedPrizePool_Nun.T_Activity_Tab_Sign_LimitedPrizePool_Nun'",
    EventTabId = 95,
    EventTabName = "Event_Title_10302101",
    ReddotNode = "Acti_LimitedPrize_10302101",
    Sequence = 1889
  },
  [96] = {
    EventId = {103024},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SkinCollect.T_Activity_Tab_Head_SkinCollect",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SkinCollect.T_Activity_Tab_Sign_SkinCollect",
    EventTabId = 96,
    EventTabName = "Event_Title_103024",
    ReddotNode = "Acti_SkinCollectTab",
    Sequence = 1416
  },
  [97] = {
    EventId = {103025},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Racing",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Racing",
    EventTabId = 97,
    EventTabName = "Event_Title_103025",
    ReddotNode = "Acti_Racing",
    Sequence = 1516
  },
  [98] = {
    EventId = {10301601},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_AutoChess.T_Activity_Tab_Head_AutoChess",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_AutoChess.T_Activity_Tab_Sign_AutoChess",
    EventTabId = 98,
    EventTabName = "Event_Tab_103016",
    ReddotNode = "Acti_AutoChess",
    Sequence = 86
  },
  [99] = {
    EventId = {103026},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Weapon.T_Activity_Tab_Head_Weapon'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Weapon.T_Activity_Tab_Sign_TryOut_Weapon'",
    EventTabId = 99,
    EventTabName = "Event_Tab_103026",
    ReddotNode = "Acti_WeaponVerifyTab",
    Sequence = 99
  },
  [100] = {
    EventId = {10302002},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_AccessoryDrop_PhaseTwo.T_Activity_Tab_Head_AccessoryDrop_PhaseTwo'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_AccessoryDrop_PhaseTwo.T_Activity_Tab_Sign_AccessoryDrop_PhaseTwo'",
    EventTabId = 100,
    EventTabName = "Event_Title_10302002",
    ReddotNode = "Acti_AccessoryDrop03",
    Sequence = 1403
  },
  [101] = {
    EventId = {103027},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Permanent_SoloTreasure.T_Activity_Tab_Head_Permanent_SoloTreasure'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Permanent_SoloTreasure.T_Activity_Tab_Sign_Permanent_SoloTreasure'",
    EventTabId = 101,
    EventTabName = "UI_Play_TreasureHunt_Title",
    ReddotNode = "SoloTreasure_Permanent_ActivityTab",
    Sequence = 1502
  },
  [102] = {
    EventId = {112004},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_OnlineTime.T_Activity_Tab_Head_OnlineTime",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_OnlineTime.T_Activity_Tab_Sign_OnlineTime",
    EventTabId = 102,
    EventTabName = "Event_Tab_112001",
    ReddotNode = "Acti_OnlineTime",
    Sequence = 1511
  },
  [103] = {
    EventId = {1030032},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 103,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 1502
  },
  [104] = {
    EventId = {1030033},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 104,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 1501
  },
  [105] = {
    EventId = {103009008},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_DoubleMod.T_Activity_Tab_Head_DoubleMod",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_DoubleMod.T_Activity_Tab_Sign_DoubleMod",
    EventTabId = 105,
    EventTabName = "Event_Tab_103009001",
    ReddotNode = "Acti_DoubleMod150",
    Sequence = 1504
  },
  [106] = {
    EventId = {103009009},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_DoubleMod.T_Activity_Tab_Head_DoubleMod",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_DoubleMod.T_Activity_Tab_Sign_DoubleMod",
    EventTabId = 106,
    EventTabName = "Event_Tab_103009001",
    ReddotNode = "Acti_DoubleMod155",
    Sequence = 1510
  },
  [107] = {
    EventId = {10302102},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_LimitedPrizePool_Succubus.T_Activity_Tab_Head_LimitedPrizePool_Succubus'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_LimitedPrizePool_Succubus.T_Activity_Tab_Sign_LimitedPrizePool_Succubus'",
    EventTabId = 107,
    EventTabName = "Event_Title_10302102",
    ReddotNode = "Acti_LimitedPrize_10302102",
    Sequence = 1515
  },
  [108] = {
    EventId = {101016},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Warmup_Falu.T_Activity_Tab_Head_Warmup_Falu",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_WarmUp_Falu.T_Activity_Tab_Sign_WarmUp_Falu",
    EventTabId = 108,
    EventTabName = "Event_Title_101016",
    ReddotNode = "Acti_SignInYure",
    Sequence = 1508
  },
  [109] = {
    EventId = {109004},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SpecialPage_Eve.T_Activity_Tab_Head_SpecialPage_Eve'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SpecialPage_Eve.T_Activity_Tab_Sign_SpecialPage_Eve'",
    EventTabId = 109,
    EventTabName = "Event_Title_109004",
    ReddotNode = "Acti_WebJumpEvent01",
    Sequence = 1507
  },
  [110] = {
    EventId = {102003},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_WorldExplore_V15.T_Activity_Tab_Head_WorldExplore_V15'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_WorldExplore_V15.T_Activity_Tab_Sign_WorldExplore_V15'",
    EventTabId = 110,
    EventTabName = "Event_Title_102003",
    ReddotNode = "Acti_Chezhan15",
    Sequence = 1506
  },
  [111] = {
    EventId = {101017},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SevenDayEve.T_Activity_Tab_Head_SevenDayEve",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SevenDayEve.T_Activity_Tab_Sign_SevenDayEve",
    EventTabId = 111,
    EventTabName = "Event_Title_101017",
    ReddotNode = "Acti_SignInEve",
    Sequence = 1419
  },
  [113] = {
    EventId = {105101022},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Eve.T_Activity_Tab_Head_TryOut_Eve",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Eve.T_Activity_Tab_Sign_TryOut_Eve",
    EventTabId = 113,
    EventTabName = "Event_Tab_CharTrialEvent",
    ReddotNode = "Acti_TrailEveChar",
    Sequence = 1514
  },
  [114] = {
    EventId = {105102024},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Eve01.T_Activity_Tab_Head_TryOut_Eve01",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Eve01.T_Activity_Tab_Sign_TryOut_Eve01",
    EventTabId = 114,
    EventTabName = "SkinTrialEvent_Title_Eve",
    ReddotNode = "Acti_TraiEveSkin01",
    Sequence = 1515
  },
  [115] = {
    EventId = {103029},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_MoneyTree.T_Activity_Tab_Head_MoneyTree",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_MoneyTree.T_Activity_Tab_Sign_MoneyTree",
    EventTabId = 115,
    EventTabName = "Event_Title_103029",
    ReddotNode = "Acti_MoneyTree",
    Sequence = 1687
  },
  [116] = {
    EventId = {112005},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_OnlineTime.T_Activity_Tab_Head_OnlineTime",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_OnlineTime.T_Activity_Tab_Sign_OnlineTime",
    EventTabId = 116,
    EventTabName = "Event_Tab_112001",
    ReddotNode = "Acti_OnlineTime",
    Sequence = 1686
  },
  [117] = {
    EventId = {10302103},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_LimitedPrizePool_Doll.T_Activity_Tab_Head_LimitedPrizePool_Doll'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_LimitedPrizePool_Doll.T_Activity_Tab_Sign_LimitedPrizePool_Doll'",
    EventTabId = 117,
    EventTabName = "Event_Title_10302103",
    ReddotNode = "Acti_LimitedPrize_10302103",
    Sequence = 1689
  },
  [118] = {
    EventId = {102004},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_WorldExplore_V16.T_Activity_Tab_Head_WorldExplore_V16'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_WorldExplore_V16.T_Activity_Tab_Sign_WorldExplore_V16'",
    EventTabId = 118,
    EventTabName = "Event_Title_102004",
    ReddotNode = "Acti_Leyuan",
    Sequence = 1686
  },
  [119] = {
    EventId = {101018},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Falu.T_Activity_Tab_Head_TryOut_Falu",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Falu.T_Activity_Tab_Sign_TryOut_Falu",
    EventTabId = 119,
    EventTabName = "Event_Title_101018",
    ReddotNode = "Acti_SignInFalu",
    Sequence = 1689
  },
  [120] = {
    EventId = {101019},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Warmup_1_7.T_Activity_Tab_Head_Warmup_1_7",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_WarmUp_1_7.T_Activity_Tab_Sign_WarmUp_1_7",
    EventTabId = 120,
    EventTabName = "Event_Title_101019",
    ReddotNode = "Acti_SignInYure",
    Sequence = 1688
  },
  [121] = {
    EventId = {105101023},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Falu.T_Activity_Tab_Head_TryOut_Falu",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Falu.T_Activity_Tab_Sign_TryOut_Falu",
    EventTabId = 121,
    EventTabName = "Event_Tab_CharTrialEvent",
    ReddotNode = "Acti_TrailFaluChar",
    Sequence = 1670
  },
  [122] = {
    EventId = {103030},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Camera.T_Activity_Tab_Head_Camera",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Camera.T_Activity_Tab_Sign_Camera",
    EventTabId = 122,
    EventTabName = "Event_Title_103017",
    ReddotNode = "Acti_CameraGame",
    Sequence = 1685
  },
  [123] = {
    EventId = {105102025},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Falu01.T_Activity_Tab_Head_TryOut_Falu01",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Falu01.T_Activity_Tab_Sign_TryOut_Falu01",
    EventTabId = 123,
    EventTabName = "SkinTrialEvent_Title_Falu",
    ReddotNode = "Acti_TraiFaluSkin01",
    Sequence = 1685
  },
  [124] = {
    EventId = {103009010},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_DoubleMod.T_Activity_Tab_Head_DoubleMod",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_DoubleMod.T_Activity_Tab_Sign_DoubleMod",
    EventTabId = 124,
    EventTabName = "Event_Tab_103009001",
    ReddotNode = "Acti_DoubleMod160",
    Sequence = 1686
  },
  [125] = {
    EventId = {103009011},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_DoubleMod.T_Activity_Tab_Head_DoubleMod",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_DoubleMod.T_Activity_Tab_Sign_DoubleMod",
    EventTabId = 125,
    EventTabName = "Event_Tab_103009001",
    ReddotNode = "Acti_DoubleMod165",
    Sequence = 1686
  },
  [126] = {
    EventId = {103031},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Permanent_SoloTreasure.T_Activity_Tab_Head_Permanent_SoloTreasure'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Permanent_SoloTreasure.T_Activity_Tab_Sign_Permanent_SoloTreasure'",
    EventTabId = 126,
    EventTabName = "UI_Play_TreasureHunt_Title",
    ReddotNode = "SoloTreasure_Permanent_ActivityTab",
    Sequence = 1670
  },
  [127] = {
    EventId = {103032},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_BagGame.T_Activity_Tab_Head_BagGame",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_BagGame.T_Activity_Tab_Sign_BagGame",
    EventTabId = 127,
    EventTabName = "Event_Tab_103015",
    ReddotNode = "Acti_BagGame",
    Sequence = 1686
  },
  [128] = {
    EventId = {10302402},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SkinCollect_1_6.T_Activity_Tab_Head_SkinCollect_1_6'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SkinCollect_1_6.T_Activity_Tab_Sign_SkinCollect_1_6'",
    EventTabId = 128,
    EventTabName = "Event_Title_103024",
    ReddotNode = "Acti_SkinCollectTab",
    Sequence = 1688
  },
  [129] = {
    EventId = {10302003},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_AccessoryDrop.T_Activity_Tab_Head_AccessoryDrop",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_AccessoryDrop.T_Activity_Tab_Sign_AccessoryDrop",
    EventTabId = 129,
    EventTabName = "Event_Title_103020",
    ReddotNode = "Acti_AccessoryDrop04",
    Sequence = 1685
  },
  [130] = {
    EventId = {1030034},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 130,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 1675
  },
  [131] = {
    EventId = {1030035},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 131,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 1675
  },
  [132] = {
    EventId = {107004},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Anniversary.T_Activity_Tab_Head_Anniversary'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Anniversary.T_Activity_Tab_Sign_Anniversary'",
    EventTabId = 132,
    EventTabName = "Event_Title_107004",
    ReddotNode = "Acti_AnniversaryEntranceTab",
    Sequence = 1798
  },
  [133] = {
    EventId = {10302004},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_AccessoryDrop_PhaseTwo.T_Activity_Tab_Head_AccessoryDrop_PhaseTwo'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_AccessoryDrop_PhaseTwo.T_Activity_Tab_Sign_AccessoryDrop_PhaseTwo'",
    EventTabId = 133,
    EventTabName = "Event_Title_10302002",
    ReddotNode = "Acti_AccessoryDrop05",
    Sequence = 1780
  },
  [134] = {
    EventId = {112006},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_OnlineTime.T_Activity_Tab_Head_OnlineTime",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_OnlineTime.T_Activity_Tab_Sign_OnlineTime",
    EventTabId = 134,
    EventTabName = "Event_Tab_112001",
    ReddotNode = "Acti_OnlineTime",
    Sequence = 1786
  },
  [135] = {
    EventId = {103036},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_HardBoss.T_Activity_Tab_Head_HardBoss'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_HardBoss.T_Activity_Tab_Sign_HardBoss'",
    EventTabId = 135,
    EventTabName = "Event_Tab_103036",
    Sequence = 1786
  },
  [136] = {
    EventId = {101020},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SevenDaySplise.T_Activity_Tab_Head_SevenDaySplise'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SevenDaySplise.T_Activity_Tab_Sign_SevenDaySplise'",
    EventTabId = 136,
    EventTabName = "Event_Title_101020",
    ReddotNode = "Acti_SignInSplise",
    Sequence = 1788
  },
  [137] = {
    EventId = {1030036},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 137,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 1775
  },
  [138] = {
    EventId = {1030037},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 138,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 1775
  },
  [139] = {
    EventId = {103037},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_WuyoushengEvent",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_WuyoushengEvent",
    EventTabId = 139,
    EventTabName = "Event_Tab_110001",
    ReddotNode = "Acti_WuyoushengTab",
    Sequence = 1785
  },
  [140] = {
    EventId = {105101024},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Splise.T_Activity_Tab_Head_TryOut_Splise",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Splise.T_Activity_Tab_Sign_TryOut_Splise",
    EventTabId = 140,
    EventTabName = "Event_Tab_CharTrialEvent",
    ReddotNode = "Acti_TrailSpliseChar",
    Sequence = 1789
  },
  [141] = {
    EventId = {102005},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_WorldExplore_V17.T_Activity_Tab_Head_WorldExplore_V17'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_WorldExplore_V17.T_Activity_Tab_Sign_WorldExplore_V17'",
    EventTabId = 141,
    EventTabName = "Event_Title_102005",
    ReddotNode = "Acti_LiseQuest",
    Sequence = 1786
  },
  [142] = {
    EventId = {101021},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SevenDayKajia.T_Activity_Tab_Head_SevenDayKajia'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SevenDayKajia.T_Activity_Tab_Sign_SevenDayKajia'",
    EventTabId = 142,
    EventTabName = "Event_Title_101021",
    ReddotNode = "Acti_SignInYure",
    Sequence = 1788
  },
  [143] = {
    EventId = {103038},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Permanent_SoloTreasure.T_Activity_Tab_Head_Permanent_SoloTreasure'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Permanent_SoloTreasure.T_Activity_Tab_Sign_Permanent_SoloTreasure'",
    EventTabId = 143,
    EventTabName = "UI_Play_TreasureHunt_Title",
    ReddotNode = "SoloTreasure_Permanent_ActivityTab",
    Sequence = 1770
  },
  [144] = {
    EventId = {105102026},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_SpLise01",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_SpLise01",
    EventTabId = 144,
    EventTabName = "SkinTrialEvent_Title_SpLise",
    ReddotNode = "Acti_TrailSpLiseSkin01",
    Sequence = 1789
  },
  [145] = {
    EventId = {10302403},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SkinCollect_1_6.T_Activity_Tab_Head_SkinCollect_1_6'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SkinCollect_1_6.T_Activity_Tab_Sign_SkinCollect_1_6'",
    EventTabId = 145,
    EventTabName = "Event_Title_103024",
    ReddotNode = "Acti_SkinCollectTab",
    Sequence = 1788
  },
  [146] = {
    EventId = {10302104},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_LimitedPrizePool_Halloween.T_Activity_Tab_Head_LimitedPrizePool_Halloween'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_LimitedPrizePool_Halloween.T_Activity_Tab_Sign_LimitedPrizePool_Halloween'",
    EventTabId = 146,
    EventTabName = "Event_Title_10302104",
    ReddotNode = "Acti_LimitedPrize_10302104",
    Sequence = 1790
  },
  [147] = {
    EventId = {103009012},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_DoubleMod.T_Activity_Tab_Head_DoubleMod",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_DoubleMod.T_Activity_Tab_Sign_DoubleMod",
    EventTabId = 147,
    EventTabName = "Event_Tab_103009001",
    ReddotNode = "Acti_DoubleMod170",
    Sequence = 1786
  },
  [148] = {
    EventId = {103009013},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_DoubleMod.T_Activity_Tab_Head_DoubleMod",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_DoubleMod.T_Activity_Tab_Sign_DoubleMod",
    EventTabId = 148,
    EventTabName = "Event_Tab_103009001",
    ReddotNode = "Acti_DoubleMod175",
    Sequence = 1786
  },
  [149] = {
    EventId = {10300603},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_JJGame.T_Activity_Tab_Head_JJGame",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_JJGame.T_Activity_Tab_Sign_JJGame",
    EventTabId = 149,
    EventTabName = "Event_Tab_103006",
    ReddotNode = "Acti_JJGame",
    Sequence = 1780
  },
  [150] = {
    EventId = {103039},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Permanent_SoloTreasure.T_Activity_Tab_Head_Permanent_SoloTreasure'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Permanent_SoloTreasure.T_Activity_Tab_Sign_Permanent_SoloTreasure'",
    EventTabId = 150,
    EventTabName = "UI_Play_TreasureHunt_Title",
    ReddotNode = "SoloTreasure_Permanent_ActivityTab",
    Sequence = 1870
  },
  [151] = {
    EventId = {102007},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_WorldExplore_V15.T_Activity_Tab_Head_WorldExplore_V15'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_WorldExplore_V15.T_Activity_Tab_Sign_WorldExplore_V15'",
    EventTabId = 151,
    EventTabName = "Event_Title_102007",
    ReddotNode = "Acti_KajiaQuest",
    Sequence = 1886
  },
  [152] = {
    EventId = {102006},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Season_01.T_Activity_Tab_Head_Season_01'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Season_01.T_Activity_Tab_Sign_Season_01'",
    EventTabId = 152,
    EventTabName = "Event_Title_102006",
    ReddotNode = "Acti_DNASeasonTab",
    Sequence = 1898
  },
  [153] = {
    EventId = {108002},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Temple_Solo.T_Activity_Tab_Head_Temple_Solo",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Temple_Solo.T_Activity_Tab_Sign_Temple_Solo",
    EventTabId = 153,
    EventTabName = "Event_Tab_108001",
    ReddotNode = "Acti_TempleTab",
    Sequence = 1885
  },
  [154] = {
    EventId = {101022},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Warmup_Splise.T_Activity_Tab_Head_Warmup_Splise",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_WarmUp_Splise.T_Activity_Tab_Sign_WarmUp_Splise",
    EventTabId = 154,
    EventTabName = "Event_Title_101022",
    ReddotNode = "Acti_SignInKajia",
    Sequence = 1888
  },
  [155] = {
    EventId = {105102027},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_TryOut_Kajia01.T_Activity_Tab_Head_TryOut_Kajia01'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Kajia01.T_Activity_Tab_Sign_TryOut_Kajia01'",
    EventTabId = 155,
    EventTabName = "SkinTrialEvent_Title_Kajia",
    ReddotNode = "Acti_TrailKajiaSkin01",
    Sequence = 1889
  },
  [156] = {
    EventId = {112007},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_OnlineTime.T_Activity_Tab_Head_OnlineTime",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_OnlineTime.T_Activity_Tab_Sign_OnlineTime",
    EventTabId = 156,
    EventTabName = "Event_Tab_112001",
    ReddotNode = "Acti_OnlineTime",
    Sequence = 1886
  },
  [157] = {
    EventId = {1030038},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 157,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 1875
  },
  [158] = {
    EventId = {1030039},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Abyss.T_Activity_Tab_Head_Abyss",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Abyss.T_Activity_Tab_Sign_Abyss",
    EventTabId = 158,
    EventTabName = "Abyss_entry",
    ReddotNode = "Acti_Abyss02",
    Sequence = 1875
  },
  [159] = {
    EventId = {10300604},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_JJGame.T_Activity_Tab_Head_JJGame",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_JJGame.T_Activity_Tab_Sign_JJGame",
    EventTabId = 159,
    EventTabName = "Event_Tab_103006",
    ReddotNode = "Acti_JJGame",
    Sequence = 1880
  },
  [160] = {
    EventId = {103009014},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_DoubleMod.T_Activity_Tab_Head_DoubleMod",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_DoubleMod.T_Activity_Tab_Sign_DoubleMod",
    EventTabId = 160,
    EventTabName = "Event_Tab_103009001",
    ReddotNode = "Acti_DoubleMod180",
    Sequence = 1886
  },
  [161] = {
    EventId = {103009015},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_DoubleMod.T_Activity_Tab_Head_DoubleMod",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_DoubleMod.T_Activity_Tab_Sign_DoubleMod",
    EventTabId = 161,
    EventTabName = "Event_Tab_103009001",
    ReddotNode = "Acti_DoubleMod185",
    Sequence = 1886
  },
  [162] = {
    EventId = {101023},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Warmup_Lilikou.T_Activity_Tab_Head_Warmup_Lilikou'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_Warmup_Lilikou.T_Activity_Tab_Sign_Warmup_Lilikou'",
    EventTabId = 162,
    EventTabName = "Event_Title_101023",
    ReddotNode = "Acti_SignInYure",
    Sequence = 1888
  },
  [111002] = {
    EventId = {111002},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_GuildWar.T_Activity_Tab_Head_GuildWar",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_GuildWar.T_Activity_Tab_Sign_GuildWar",
    EventTabId = 111002,
    EventTabName = "Event_Raid_Title",
    ReddotNode = "Acti_SoloRaid",
    Sequence = 93
  },
  [111003] = {
    EventId = {111003},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_GuildWar.T_Activity_Tab_Head_GuildWar",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_GuildWar.T_Activity_Tab_Sign_GuildWar",
    EventTabId = 111003,
    EventTabName = "Event_Raid_Title",
    ReddotNode = "Acti_SoloRaid",
    Sequence = 1313
  },
  [111004] = {
    EventId = {111004},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_GuildWar.T_Activity_Tab_Head_GuildWar",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_GuildWar.T_Activity_Tab_Sign_GuildWar",
    EventTabId = 111004,
    EventTabName = "Event_Raid_Title",
    ReddotNode = "Acti_SoloRaid",
    Sequence = 1413
  },
  [111005] = {
    EventId = {111005},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_GuildWar.T_Activity_Tab_Head_GuildWar",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_GuildWar.T_Activity_Tab_Sign_GuildWar",
    EventTabId = 111005,
    EventTabName = "Event_Raid_Title",
    ReddotNode = "Acti_SoloRaid",
    Sequence = 1513
  },
  [111006] = {
    EventId = {111006},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_GuildWar.T_Activity_Tab_Head_GuildWar",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_GuildWar.T_Activity_Tab_Sign_GuildWar",
    EventTabId = 111006,
    EventTabName = "Event_Raid_Title",
    ReddotNode = "Acti_SoloRaid",
    Sequence = 1688
  },
  [111007] = {
    EventId = {111007},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_GuildWar02.T_Activity_Tab_Head_GuildWar02",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_GuildWar02.T_Activity_Tab_Sign_GuildWar02",
    EventTabId = 111007,
    EventTabName = "Event_Raid_Title",
    ReddotNode = "Acti_SoloRaid",
    Sequence = 1613
  },
  [111008] = {
    EventId = {111008},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_GuildWar02.T_Activity_Tab_Head_GuildWar02",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_GuildWar02.T_Activity_Tab_Sign_GuildWar02",
    EventTabId = 111008,
    EventTabName = "Event_Raid_Title",
    ReddotNode = "Acti_SoloRaid",
    Sequence = 1888
  },
  [121001] = {
    EventId = {121001},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Coop.T_Activity_Tab_Head_Coop",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Coop.T_Activity_Tab_Sign_TryOut_Coop",
    EventTabId = 121001,
    EventTabName = "UI_AsyncCombat_CombatRoom",
    ReddotNode = "Acti_AsyncCombatTab",
    Sequence = 1415
  },
  [121002] = {
    EventId = {121002},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Coop.T_Activity_Tab_Head_Coop",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Coop.T_Activity_Tab_Sign_TryOut_Coop",
    EventTabId = 121002,
    EventTabName = "UI_AsyncCombat_CombatRoom",
    ReddotNode = "Acti_AsyncCombatTab",
    Sequence = 1415
  },
  [121003] = {
    EventId = {121003},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Coop.T_Activity_Tab_Head_Coop",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Coop.T_Activity_Tab_Sign_TryOut_Coop",
    EventTabId = 121003,
    EventTabName = "UI_AsyncCombat_CombatRoom",
    ReddotNode = "Acti_AsyncCombatTab",
    Sequence = 1684
  },
  [121004] = {
    EventId = {121004},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Coop.T_Activity_Tab_Head_Coop",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Coop.T_Activity_Tab_Sign_TryOut_Coop",
    EventTabId = 121004,
    EventTabName = "UI_AsyncCombat_CombatRoom",
    ReddotNode = "Acti_AsyncCombatTab",
    Sequence = 1784
  },
  [121005] = {
    EventId = {121005},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_Coop.T_Activity_Tab_Head_Coop",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_TryOut_Coop.T_Activity_Tab_Sign_TryOut_Coop",
    EventTabId = 121005,
    EventTabName = "UI_AsyncCombat_CombatRoom",
    ReddotNode = "Acti_AsyncCombatTab",
    Sequence = 1884
  },
  [121006] = {
    EventId = {10302105},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_LimitedPrizePool_NineTails.T_Activity_Tab_Head_LimitedPrizePool_NineTails'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_LimitedPrizePool_NineTails.T_Activity_Tab_Sign_LimitedPrizePool_NineTails'",
    EventTabId = 121006,
    EventTabName = "Event_Title_10302105",
    ReddotNode = "Acti_LimitedPrize_10302105",
    Sequence = 1890
  },
  [121007] = {
    EventId = {10302005},
    EventTabBg = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_AccessoryDrop.T_Activity_Tab_Head_AccessoryDrop",
    EventTabIcon = "/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_AccessoryDrop.T_Activity_Tab_Sign_AccessoryDrop",
    EventTabId = 121007,
    EventTabName = "Event_Title_103020",
    ReddotNode = "Acti_AccessoryDrop_10302005",
    Sequence = 1880
  },
  [121008] = {
    EventId = {10302404},
    EventTabBg = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Head_SkinCollect_1_6.T_Activity_Tab_Head_SkinCollect_1_6'",
    EventTabIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Activity/T_Activity_Tab_Sign_SkinCollect_1_6.T_Activity_Tab_Sign_SkinCollect_1_6'",
    EventTabId = 121008,
    EventTabName = "Event_Title_10302404",
    ReddotNode = "Acti_SkinCollectTab",
    Sequence = 1888
  }
})
