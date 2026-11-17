local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("ReddotNode", {
  AbyssEntry1 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AbyssEntry1",
    Type = 0
  },
  AbyssEntry2 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AbyssEntry2",
    Type = 0
  },
  AbyssMain = {
    Childs = {
      "AbyssReward"
    },
    Name = "AbyssMain"
  },
  AbyssReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AbyssReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  AchieveMain = {
    Name = "AchieveMain"
  },
  Acti_Abyss01 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_Abyss01",
    NodeModuleName = "Activity.Abyss",
    Type = 0
  },
  Acti_Abyss02 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_Abyss02",
    NodeModuleName = "Activity.Abyss",
    Type = 0
  },
  Acti_AccessoryDrop01 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_AccessoryDrop01",
    NodeModuleName = "Activity.AccessoryDrop",
    Type = 1
  },
  Acti_AccessoryDrop02 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_AccessoryDrop02",
    NodeModuleName = "Activity.AccessoryDrop",
    Type = 1
  },
  Acti_AccessoryDrop03 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_AccessoryDrop03",
    NodeModuleName = "Activity.AccessoryDrop",
    Type = 1
  },
  Acti_AccessoryDrop04 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_AccessoryDrop04",
    NodeModuleName = "Activity.AccessoryDrop",
    Type = 1
  },
  Acti_AccessoryDrop05 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_AccessoryDrop05",
    NodeModuleName = "Activity.AccessoryDrop",
    Type = 1
  },
  Acti_AccessoryDrop_10302005 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_AccessoryDrop_10302005",
    NodeModuleName = "Activity.AccessoryDrop",
    Type = 1
  },
  Acti_AnniversaryEntrance = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_AnniversaryEntrance",
    NodeModuleName = "Activity.ConditionReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  Acti_AnniversaryEntranceTab = {
    Childs = {
      "Acti_AnniversaryEntrance"
    },
    Name = "Acti_AnniversaryEntranceTab",
    bInvokeEveryTime = true
  },
  Acti_AprilFoolDay = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_AprilFoolDay",
    NodeModuleName = "Activity.ActivityBase",
    Type = 1
  },
  Acti_AprilFoolDayTab = {
    Childs = {
      "Acti_AprilFoolDay",
      "AprilFoolDayReward",
      "AprilFoolDayTransformResource",
      "AprilFoolDayRewardNew"
    },
    Name = "Acti_AprilFoolDayTab",
    bInvokeEveryTime = true
  },
  Acti_AsyncCombat = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_AsyncCombat",
    NodeModuleName = "Activity.ActivityBase",
    Type = 1
  },
  Acti_AsyncCombatTab = {
    Childs = {
      "Acti_AsyncCombat",
      "AsyncCombatReward",
      "AsyncCombatNew",
      "AsyncCombatStoppageNew"
    },
    Name = "Acti_AsyncCombatTab",
    bInvokeEveryTime = true
  },
  Acti_AutoChess = {
    Childs = {
      "Acti_AutoChessActivity",
      "AutoChessReward",
      "AutoChessLinear"
    },
    Name = "Acti_AutoChess",
    bInvokeEveryTime = true
  },
  Acti_AutoChessActivity = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_AutoChessActivity",
    NodeModuleName = "Activity.ActivityBase",
    Type = 1
  },
  Acti_BagGame = {
    Childs = {
      "BagGameAward",
      "BagGameNew"
    },
    Name = "Acti_BagGame",
    bInvokeEveryTime = true
  },
  Acti_BetaAward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_BetaAward",
    NodeModuleName = "Activity.ConditionReward",
    Type = 0
  },
  Acti_CameraGame = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_CameraGame",
    NodeModuleName = "Activity.CameraGame",
    Type = 0,
    bInvokeEveryTime = true
  },
  Acti_ChallengeLevel = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_ChallengeLevel",
    NodeModuleName = "Activity.ChallengeLevel",
    Type = 0
  },
  Acti_Chezhan = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_Chezhan",
    NodeModuleName = "Activity.QuestEvent",
    Type = 0
  },
  Acti_Chezhan15 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_Chezhan15",
    NodeModuleName = "Activity.QuestEvent",
    Type = 0
  },
  Acti_ComeBackTab = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_ComeBackTab",
    NodeModuleName = "Activity.ComeBack",
    Type = 0
  },
  Acti_Community = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_Community",
    NodeModuleName = "Activity.Community",
    Type = 0
  },
  Acti_DNASeason = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_DNASeason",
    NodeModuleName = "Activity.DNASeason",
    Type = 1
  },
  Acti_DNASeasonTab = {
    Childs = {
      "Acti_DNASeason",
      "DNASeasonQuestEntry",
      "DNASeasonTalentActivate"
    },
    Name = "Acti_DNASeasonTab",
    bInvokeEveryTime = true
  },
  Acti_DobuleMod = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_DobuleMod",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_DongGuo = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_DongGuo",
    NodeModuleName = "Activity.QuestEvent",
    Type = 0
  },
  Acti_DongGuo02 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_DongGuo02",
    NodeModuleName = "Activity.QuestEvent",
    Type = 0
  },
  Acti_DoubleMod130 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_DoubleMod130",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_DoubleMod135 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_DoubleMod135",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_DoubleMod140 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_DoubleMod140",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_DoubleMod145 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_DoubleMod145",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_DoubleMod150 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_DoubleMod150",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_DoubleMod155 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_DoubleMod155",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_DoubleMod160 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_DoubleMod160",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_DoubleMod165 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_DoubleMod165",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_DoubleMod170 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_DoubleMod170",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_DoubleMod175 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_DoubleMod175",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_DoubleMod180 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_DoubleMod180",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_DoubleMod185 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_DoubleMod185",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_FeinaEvent = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_FeinaEvent",
    NodeModuleName = "Activity.FeinaEvent",
    Type = 0
  },
  Acti_GiveAoge = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_GiveAoge",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_GiveBaonu = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_GiveBaonu",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_GiveDafunie = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_GiveDafunie",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_GiveSonglu = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_GiveSonglu",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_JJGame = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_JJGame",
    NodeModuleName = "Activity.JJGame",
    Type = 0,
    bInvokeEveryTime = true
  },
  Acti_KajiaQuest = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_KajiaQuest",
    NodeModuleName = "Activity.QuestEvent",
    Type = 0
  },
  Acti_Leyuan = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_Leyuan",
    NodeModuleName = "Activity.QuestEvent",
    Type = 0
  },
  Acti_LimitedPrize = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_LimitedPrize",
    NodeModuleName = "Activity.ActivityBase",
    Type = 1
  },
  Acti_LimitedPrizeTab = {
    Childs = {
      "Acti_LimitedPrize",
      "LimitedPrizeRewardSelect"
    },
    Name = "Acti_LimitedPrizeTab",
    bInvokeEveryTime = true
  },
  Acti_LimitedPrize_103021 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_LimitedPrize_103021",
    NodeModuleName = "Activity.LimitedPrize",
    Type = 1,
    bInvokeEveryTime = true
  },
  Acti_LimitedPrize_10302101 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_LimitedPrize_10302101",
    NodeModuleName = "Activity.LimitedPrize",
    Type = 1,
    bInvokeEveryTime = true
  },
  Acti_LimitedPrize_10302102 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_LimitedPrize_10302102",
    NodeModuleName = "Activity.LimitedPrize",
    Type = 1,
    bInvokeEveryTime = true
  },
  Acti_LimitedPrize_10302103 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_LimitedPrize_10302103",
    NodeModuleName = "Activity.LimitedPrize",
    Type = 1,
    bInvokeEveryTime = true
  },
  Acti_LimitedPrize_10302104 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_LimitedPrize_10302104",
    NodeModuleName = "Activity.LimitedPrize",
    Type = 1,
    bInvokeEveryTime = true
  },
  Acti_LimitedPrize_10302105 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_LimitedPrize_10302105",
    NodeModuleName = "Activity.LimitedPrize",
    Type = 1,
    bInvokeEveryTime = true
  },
  Acti_LiseQuest = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_LiseQuest",
    NodeModuleName = "Activity.QuestEvent",
    Type = 0
  },
  Acti_MidTerm = {
    Childs = {
      "Acti_JJGame",
      "JJGameTask_Normal_Reddot",
      "JJGameTask_Challenge_Reddot",
      "JJGameTask_Normal_New",
      "JJGameTask_Challenge_New"
    },
    Name = "Acti_MidTerm",
    bInvokeEveryTime = true
  },
  Acti_MoneyTree = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_MoneyTree",
    NodeModuleName = "Activity.MoneyTree",
    Type = 0
  },
  Acti_MultiDeviceLogin = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_MultiDeviceLogin",
    NodeModuleName = "Activity.ConditionReward",
    Type = 0
  },
  Acti_OnlineTime = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_OnlineTime",
    NodeModuleName = "Activity.AccumulateTarget",
    Type = 0
  },
  Acti_PaoTai = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_PaoTai",
    NodeModuleName = "Activity.PaoTai",
    Type = 1
  },
  Acti_PaoTaiTab = {
    Childs = {
      "Acti_PaoTai",
      "PaotaiEventReward",
      "PaotaiEventNewLevel"
    },
    Name = "Acti_PaoTaiTab",
    bInvokeEveryTime = true
  },
  Acti_PermanentReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_PermanentReward",
    NodeModuleName = "Activity.ActivityBase",
    Type = 1
  },
  Acti_Racing = {
    Childs = {
      "RacingTaskReward",
      "Acti_RacingActivity",
      "RacingChoosePet",
      "RacingWatchAndGetReward"
    },
    Name = "Acti_Racing",
    bInvokeEveryTime = true
  },
  Acti_RacingActivity = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_RacingActivity",
    NodeModuleName = "Racing.Activity",
    Type = 1
  },
  Acti_RegionOnline = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_RegionOnline",
    NodeModuleName = "Activity.ConditionReward",
    Type = 0
  },
  Acti_Rouge = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_Rouge",
    NodeModuleName = "Activity.Rouge",
    Type = 0
  },
  Acti_SignIn14 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SignIn14",
    NodeModuleName = "Activity.DailySignIn",
    Type = 0
  },
  Acti_SignInEve = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SignInEve",
    NodeModuleName = "Activity.DailySignIn",
    Type = 0
  },
  Acti_SignInFalu = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SignInFalu",
    NodeModuleName = "Activity.DailySignIn",
    Type = 0
  },
  Acti_SignInFeina = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SignInFeina",
    NodeModuleName = "Activity.DailySignIn",
    Type = 0
  },
  Acti_SignInFuShu = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SignInFuShu",
    NodeModuleName = "Activity.DailySignIn",
    Type = 0
  },
  Acti_SignInFuluo = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SignInFuluo",
    NodeModuleName = "Activity.DailySignIn",
    Type = 0
  },
  Acti_SignInKajia = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SignInKajia",
    NodeModuleName = "Activity.DailySignIn",
    Type = 0
  },
  Acti_SignInKami = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SignInKami",
    NodeModuleName = "Activity.DailySignIn",
    Type = 0
  },
  Acti_SignInKezhou = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SignInKezhou",
    NodeModuleName = "Activity.DailySignIn",
    Type = 0
  },
  Acti_SignInSaiqi = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SignInSaiqi",
    NodeModuleName = "Activity.DailySignIn",
    Type = 0
  },
  Acti_SignInSplise = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SignInSplise",
    NodeModuleName = "Activity.DailySignIn",
    Type = 0
  },
  Acti_SignInSuyi = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SignInSuyi",
    NodeModuleName = "Activity.DailySignIn",
    Type = 0
  },
  Acti_SignInXier = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SignInXier",
    NodeModuleName = "Activity.DailySignIn",
    Type = 0
  },
  Acti_SignInYuming = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SignInYuming",
    NodeModuleName = "Activity.DailySignIn",
    Type = 0
  },
  Acti_SignInYure = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SignInYure",
    NodeModuleName = "Activity.DailySignIn",
    Type = 0
  },
  Acti_SignInZhiliu = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SignInZhiliu",
    NodeModuleName = "Activity.DailySignIn",
    Type = 0
  },
  Acti_SkinCollect = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SkinCollect",
    NodeModuleName = "Activity.SkinCollect",
    Type = 0
  },
  Acti_SkinCollectTab = {
    Childs = {
      "Acti_SkinCollect"
    },
    Name = "Acti_SkinCollectTab",
    bInvokeEveryTime = true
  },
  Acti_SoloRaid = {
    Childs = {
      "RaidReward",
      "Acti_SoloRaidSub"
    },
    Name = "Acti_SoloRaid"
  },
  Acti_SoloRaidSub = {
    CacheType = -1,
    IsLeaf = true,
    Name = "Acti_SoloRaidSub",
    NodeModuleName = "Activity.GuildWar",
    Type = 0,
    bInvokeEveryTime = true
  },
  Acti_SoloTreasureTab = {
    Childs = {
      "SoloTreasure_LimitReward",
      "SoloTreasure_PermanentReward",
      "SoloTreasure_Shop",
      "SoloTreasure_LevelListView",
      "Acti_SolotreasureConfirmBtn"
    },
    Name = "Acti_SoloTreasureTab",
    bInvokeEveryTime = true
  },
  Acti_SolotreasureConfirmBtn = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_SolotreasureConfirmBtn",
    NodeModuleName = "Activity.ActivityBase",
    Type = 1,
    bInvokeEveryTime = true
  },
  Acti_Temple = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_Temple",
    NodeModuleName = "Activity.ActivityBase",
    Type = 0
  },
  Acti_TempleTab = {
    Childs = {
      "Acti_Temple",
      "TempleSoloEventReward",
      "TempleSoloNewLevel"
    },
    Name = "Acti_TempleTab",
    bInvokeEveryTime = true
  },
  Acti_Theater = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_Theater",
    NodeModuleName = "Activity.Theater",
    Type = 0
  },
  Acti_TotalRecharge = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TotalRecharge",
    NodeModuleName = "Activity.TotalRecharge",
    Type = 0
  },
  Acti_TraiEveSkin01 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TraiEveSkin01",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TraiFaluSkin01 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TraiFaluSkin01",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailEveChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailEveChar",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailFaluChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailFaluChar",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailFeinaChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailFeinaChar",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailFuShuChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailFuShuChar",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailFuShuSkin01 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailFuShuSkin01",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailFuluoChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailFuluoChar",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailFuluoSkin01 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailFuluoSkin01",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailKajiaSkin01 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailKajiaSkin01",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailKamiChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailKamiChar",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailKezhouChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailKezhouChar",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailSaiqiSkin01 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailSaiqiSkin01",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailShuimuSkin01 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailShuimuSkin01",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailShuimuSkin02 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailShuimuSkin02",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailSkin01 = {
    Childs = {
      "Acti_TrailSaiqiSkin01",
      "Acti_TrailSongluSkin01",
      "Acti_TrailShuimuSkin01"
    },
    Name = "Acti_TrailSkin01",
    bInvokeEveryTime = true
  },
  Acti_TrailSongluSkin01 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailSongluSkin01",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailSpLiseSkin01 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailSpLiseSkin01",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailSpliseChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailSpliseChar",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailSuyiChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailSuyiChar",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailSuyiSkin01 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailSuyiSkin01",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailXierChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailXierChar",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailYumingChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailYumingChar",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailZhiliuChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailZhiliuChar",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_TrailZhiliuSkin01 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_TrailZhiliuSkin01",
    NodeModuleName = "Activity.TrialChar",
    Type = 1
  },
  Acti_WeaponVerifyReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_WeaponVerifyReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  Acti_WeaponVerifyTab = {
    Childs = {
      "Acti_WeaponVerifyReward"
    },
    Name = "Acti_WeaponVerifyTab",
    bInvokeEveryTime = true
  },
  Acti_WebJumpEvent01 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_WebJumpEvent01",
    NodeModuleName = "Activity.WebJumpEvent",
    Type = 0
  },
  Acti_Wuyousheng = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_Wuyousheng",
    NodeModuleName = "Activity.Wuyousheng",
    Type = 0
  },
  Acti_WuyoushengTab = {
    Childs = {
      "Acti_Wuyousheng",
      "WuyoushengReward",
      "WuyoushengLevel"
    },
    Name = "Acti_WuyoushengTab",
    bInvokeEveryTime = true
  },
  Acti_ZhiliuEvent = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Acti_ZhiliuEvent",
    NodeModuleName = "Activity.ZhiliuEvent",
    Type = 0
  },
  ActivityAnnouncement = {
    CacheType = 0,
    IsLeaf = true,
    Name = "ActivityAnnouncement",
    Type = 1,
    bInvokeEveryTime = true
  },
  ActivityHub = {
    Name = "ActivityHub",
    bInvokeEveryTime = true
  },
  AnglingMap = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AnglingMap",
    Type = 0
  },
  AnnouncementDirty = {
    CacheType = 0,
    IsLeaf = true,
    Name = "AnnouncementDirty",
    Type = 1,
    bInvokeEveryTime = true
  },
  AnnouncementItems = {
    Childs = {
      "SystemAnnouncement",
      "ActivityAnnouncement",
      "NewsAnnouncement",
      "AnnouncementDirty"
    },
    Name = "AnnouncementItems"
  },
  AppearanceArchiveNew = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AppearanceArchiveNew",
    Type = 1,
    bInvokeEveryTime = true
  },
  AppearanceArchiveReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AppearanceArchiveReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  AppearanceEntrance = {
    Childs = {
      "AppearanceArchiveReward",
      "AppearanceFenghuaReward"
    },
    Name = "AppearanceEntrance",
    bInvokeEveryTime = true
  },
  AppearanceFenghuaReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AppearanceFenghuaReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  AppearanceMain = {
    Childs = {
      "AppearanceEntrance",
      "NewCharAppearance",
      "CharSkinLevelUp",
      "NewMeleeAppearance",
      "NewRangedAppearance",
      "WeaponAccessory"
    },
    Name = "AppearanceMain",
    bInvokeEveryTime = true
  },
  AprilFoolDayReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AprilFoolDayReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  AprilFoolDayRewardNew = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AprilFoolDayRewardNew",
    NodeModuleName = "AprilFoolDay",
    Type = 1,
    bInvokeEveryTime = true
  },
  AprilFoolDayTransformResource = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AprilFoolDayTransformResource",
    NodeModuleName = "AprilFoolDay",
    Type = 0,
    bInvokeEveryTime = true
  },
  Archive = {
    Childs = {
      "ArchiveReward"
    },
    Name = "Archive"
  },
  ArchiveNewChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ArchiveNewChar",
    Type = 0,
    bInvokeEveryTime = true
  },
  ArchiveNewMelee = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ArchiveNewMelee",
    Type = 0,
    bInvokeEveryTime = true
  },
  ArchiveNewMonster = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ArchiveNewMonster",
    Type = 0,
    bInvokeEveryTime = true
  },
  ArchiveNewRanged = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ArchiveNewRanged",
    Type = 0,
    bInvokeEveryTime = true
  },
  ArchiveNewReadBook = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ArchiveNewReadBook",
    Type = 0,
    bInvokeEveryTime = true
  },
  ArchiveNewResource = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ArchiveNewResource",
    Type = 0,
    bInvokeEveryTime = true
  },
  ArchiveReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ArchiveReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  ArmoryBattleItem = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ArmoryBattleItem",
    Type = 1
  },
  ArmoryMainMenu = {
    Childs = {
      "NewChar",
      "PromoteChar",
      "UnlockableChar",
      "ArmoryReward",
      "NewReleasedChar",
      "NewUltraGradeChar",
      "MeleeHyperWeaponForgeReward",
      "RangedHyperWeaponForgeReward",
      "PetIsShow"
    },
    Name = "ArmoryMainMenu",
    bInvokeEveryTime = true
  },
  ArmoryReward = {
    Childs = {
      "CharReward",
      "MeleeReward",
      "RangedReward"
    },
    Name = "ArmoryReward"
  },
  AsyncCombatNew = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AsyncCombatNew",
    NodeModuleName = "AsyncCombat",
    Type = 1,
    bInvokeEveryTime = true
  },
  AsyncCombatReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AsyncCombatReward",
    NodeModuleName = "AsyncCombat",
    Type = 0,
    bInvokeEveryTime = true
  },
  AsyncCombatStoppageNew = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AsyncCombatStoppageNew",
    NodeModuleName = "AsyncCombat",
    Type = 1,
    bInvokeEveryTime = true
  },
  AutoChessEquip = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AutoChessEquip",
    NodeModuleName = "AutoChess.Equip",
    Type = 1
  },
  AutoChessLinear = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AutoChessLinear",
    Type = 1,
    bInvokeEveryTime = true
  },
  AutoChessMonster = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AutoChessMonster",
    NodeModuleName = "AutoChess.Monster",
    Type = 1
  },
  AutoChessReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "AutoChessReward",
    NodeModuleName = "AutoChess.Reward",
    Type = 0,
    bInvokeEveryTime = true
  },
  BagGameAward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "BagGameAward",
    NodeModuleName = "Activity.BagGame",
    Type = 0,
    bInvokeEveryTime = true
  },
  BagGameNew = {
    CacheType = 1,
    IsLeaf = true,
    Name = "BagGameNew",
    NodeModuleName = "Activity.BagGame",
    Type = 1,
    bInvokeEveryTime = true
  },
  BattleMainMenu = {
    Childs = {
      "EscNameCard",
      "EscPortrait",
      "ExperienceMain",
      "ArmoryMainMenu",
      "Shop",
      "Gacha",
      "ForgeEntry",
      "AchieveMain",
      "Play",
      "Quest",
      "NormalMail",
      "AnnouncementItems",
      "NewGuideNote",
      "NewFriendRequest",
      "BattlePassMain",
      "ActivityHub",
      "Map",
      "Entertainment",
      "WikiReward",
      "WalnutBagItems",
      "Archive",
      "ModArchive",
      "Setting_Root",
      "Mounts_Root",
      "Fame",
      "MonthCheck",
      "GuildHub",
      "AppearanceMain",
      "CutSceneReview",
      "PersonalInfoCustomizeEntry"
    },
    Name = "BattleMainMenu",
    NodeModuleName = "BattleMainMenu"
  },
  BattlePassMain = {
    Childs = {
      "BattlePassNewVision",
      "BattlePassReward",
      "BattlePassMission",
      "BattlePassPetSelection"
    },
    Name = "BattlePassMain"
  },
  BattlePassMission = {
    CacheType = 1,
    IsLeaf = true,
    Name = "BattlePassMission",
    Type = 0,
    bInvokeEveryTime = true
  },
  BattlePassNewVision = {
    CacheType = 1,
    IsLeaf = true,
    Name = "BattlePassNewVision",
    Type = 0
  },
  BattlePassPetSelection = {
    CacheType = 1,
    IsLeaf = true,
    Name = "BattlePassPetSelection",
    Type = 0
  },
  BattlePassReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "BattlePassReward",
    Type = 0
  },
  CharReward = {
    CacheType = -1,
    IsLeaf = true,
    Name = "CharReward",
    Type = 0
  },
  CharSkinLevelUp = {
    Name = "CharSkinLevelUp"
  },
  ChatMainMenu = {
    Name = "ChatMainMenu"
  },
  ComeBackReward = {
    CacheType = -1,
    IsLeaf = true,
    Name = "ComeBackReward",
    Type = 0
  },
  ComeBackSignIn = {
    CacheType = -1,
    IsLeaf = true,
    Name = "ComeBackSignIn",
    Type = 0,
    bInvokeEveryTime = true
  },
  ComeBackTask = {
    Childs = {
      "ComeBackTaskQuest",
      "ComeBackTaskReward",
      "ComeBackTaskNew"
    },
    Name = "ComeBackTask"
  },
  ComeBackTaskNew = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ComeBackTaskNew",
    Type = 1,
    bInvokeEveryTime = true
  },
  ComeBackTaskQuest = {
    CacheType = -1,
    IsLeaf = true,
    Name = "ComeBackTaskQuest",
    Type = 0
  },
  ComeBackTaskReward = {
    CacheType = -1,
    IsLeaf = true,
    Name = "ComeBackTaskReward",
    Type = 0
  },
  CutSceneReview = {
    CacheType = 1,
    IsLeaf = true,
    Name = "CutSceneReview",
    Type = 1,
    bInvokeEveryTime = true
  },
  DNASeasonQuestEntry = {
    Childs = {
      "DNASeasonQuestNew",
      "DNASeasonQuestReward"
    },
    Name = "DNASeasonQuestEntry"
  },
  DNASeasonQuestNew = {
    CacheType = 1,
    IsLeaf = true,
    Name = "DNASeasonQuestNew",
    Type = 1
  },
  DNASeasonQuestReward = {
    CacheType = -1,
    IsLeaf = true,
    Name = "DNASeasonQuestReward",
    Type = 0
  },
  DNASeasonQuestUpgrade = {
    CacheType = -1,
    IsLeaf = true,
    Name = "DNASeasonQuestUpgrade",
    Type = 0
  },
  DNASeasonTalentActivate = {
    CacheType = -1,
    IsLeaf = true,
    Name = "DNASeasonTalentActivate",
    Type = 0,
    bInvokeEveryTime = true
  },
  DailyMain = {
    CacheType = -1,
    IsLeaf = true,
    Name = "DailyMain",
    Type = 0
  },
  DayAndNight = {
    CacheType = 1,
    IsLeaf = true,
    Name = "DayAndNight",
    Type = 1
  },
  DetectiveAnswer = {
    CacheType = 1,
    IsLeaf = true,
    Name = "DetectiveAnswer",
    Type = 1
  },
  DetectiveQuestion = {
    CacheType = 1,
    IsLeaf = true,
    Name = "DetectiveQuestion",
    Type = 1
  },
  Dispatch = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Dispatch",
    Type = 0
  },
  EditBtn = {
    Childs = {
      "EscPortrait",
      "TitleBtn",
      "EscNameCard"
    },
    Name = "EditBtn"
  },
  Entertainment = {
    Childs = {
      "Entertainment_Char"
    },
    Name = "Entertainment",
    NodeModuleName = "CheckEscShowCond"
  },
  Entertainment_Char = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Entertainment_Char",
    Type = 0
  },
  EntrustFameTask = {
    CacheType = 1,
    IsLeaf = true,
    Name = "EntrustFameTask",
    Type = 0
  },
  EscNameCard = {
    Childs = {
      "NameCard_Esc",
      "NameCard_PersonalInfo",
      "NameCard_Friend"
    },
    Name = "EscNameCard"
  },
  EscPortrait = {
    Childs = {
      "Portrait",
      "PortraitFrame"
    },
    Name = "EscPortrait"
  },
  ExperienceFameTask = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ExperienceFameTask",
    Type = 0
  },
  ExperienceItem = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ExperienceItem",
    NodeModuleName = "Experience",
    RuleId = "PlayerLevel",
    Type = 0,
    bInvokeEveryTime = true
  },
  ExperienceMain = {
    Childs = {
      "ExperienceItem"
    },
    Name = "ExperienceMain"
  },
  Fame = {
    Childs = {
      "FameMain",
      "RecurringFameTask",
      "EntrustFameTask",
      "ExperienceFameTask",
      "MountLicense_Item"
    },
    Name = "Fame"
  },
  FameMain = {
    CacheType = 1,
    IsLeaf = true,
    Name = "FameMain",
    Type = 0
  },
  FeinaEventReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "FeinaEventReward",
    Type = 0
  },
  ForgeEntry = {Name = "ForgeEntry"},
  Gacha = {
    Childs = {
      "Gacha_Normal",
      "Gacha_Special",
      "Gacha_Special_2",
      "Gacha_Special_3",
      "Gacha_Special_4",
      "Gacha_Special_5",
      "Gacha_Special_6",
      "Gacha_Special_7",
      "Gacha_Special_8",
      "Gacha_Special_9",
      "Gacha_New",
      "Gacha_ReSpecial_1",
      "Gacha_ReSpecial_2",
      "Gacha_ReSpecial_3",
      "Gacha_ReSpecial_4",
      "Gacha_ReSpecial_5"
    },
    Name = "Gacha"
  },
  Gacha_New = {
    CacheType = 0,
    IsLeaf = true,
    Name = "Gacha_New",
    NodeModuleName = "Gacha",
    Type = 1
  },
  Gacha_Normal = {
    CacheType = 0,
    IsLeaf = true,
    Name = "Gacha_Normal",
    NodeModuleName = "Gacha",
    Type = 0
  },
  Gacha_ReSpecial_1 = {
    CacheType = 0,
    IsLeaf = true,
    Name = "Gacha_ReSpecial_1",
    NodeModuleName = "Gacha",
    Type = 0
  },
  Gacha_ReSpecial_2 = {
    CacheType = 0,
    IsLeaf = true,
    Name = "Gacha_ReSpecial_2",
    NodeModuleName = "Gacha",
    Type = 0
  },
  Gacha_ReSpecial_3 = {
    CacheType = 0,
    IsLeaf = true,
    Name = "Gacha_ReSpecial_3",
    NodeModuleName = "Gacha",
    Type = 0
  },
  Gacha_ReSpecial_4 = {
    CacheType = 0,
    IsLeaf = true,
    Name = "Gacha_ReSpecial_4",
    NodeModuleName = "Gacha",
    Type = 0
  },
  Gacha_ReSpecial_5 = {
    CacheType = 0,
    IsLeaf = true,
    Name = "Gacha_ReSpecial_5",
    NodeModuleName = "Gacha",
    Type = 0
  },
  Gacha_Special = {
    CacheType = 0,
    IsLeaf = true,
    Name = "Gacha_Special",
    NodeModuleName = "Gacha",
    Type = 0
  },
  Gacha_Special_2 = {
    CacheType = 0,
    IsLeaf = true,
    Name = "Gacha_Special_2",
    NodeModuleName = "Gacha",
    Type = 0
  },
  Gacha_Special_3 = {
    CacheType = 0,
    IsLeaf = true,
    Name = "Gacha_Special_3",
    NodeModuleName = "Gacha",
    Type = 0
  },
  Gacha_Special_4 = {
    CacheType = 0,
    IsLeaf = true,
    Name = "Gacha_Special_4",
    NodeModuleName = "Gacha",
    Type = 0
  },
  Gacha_Special_5 = {
    CacheType = 0,
    IsLeaf = true,
    Name = "Gacha_Special_5",
    NodeModuleName = "Gacha",
    Type = 0
  },
  Gacha_Special_6 = {
    CacheType = 0,
    IsLeaf = true,
    Name = "Gacha_Special_6",
    NodeModuleName = "Gacha",
    Type = 0
  },
  Gacha_Special_7 = {
    CacheType = 0,
    IsLeaf = true,
    Name = "Gacha_Special_7",
    NodeModuleName = "Gacha",
    Type = 0
  },
  Gacha_Special_8 = {
    CacheType = 0,
    IsLeaf = true,
    Name = "Gacha_Special_8",
    NodeModuleName = "Gacha",
    Type = 0
  },
  Gacha_Special_9 = {
    CacheType = 0,
    IsLeaf = true,
    Name = "Gacha_Special_9",
    NodeModuleName = "Gacha",
    Type = 0
  },
  GuildBossHub = {
    Childs = {
      "GuildBossPersonPointReward",
      "GuildBossProgressReward"
    },
    Name = "GuildBossHub"
  },
  GuildBossPersonPointReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "GuildBossPersonPointReward",
    RuleId = "OpenGuild",
    Type = 0
  },
  GuildBossProgressReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "GuildBossProgressReward",
    NodeModuleName = "GuildBossReward",
    RuleId = "OpenGuild",
    Type = 0
  },
  GuildDailyTask = {
    CacheType = -1,
    IsLeaf = true,
    Name = "GuildDailyTask",
    NodeModuleName = "GuildTask",
    RuleId = "OpenGuild",
    Type = 0
  },
  GuildEditSign = {
    CacheType = 1,
    IsLeaf = true,
    Name = "GuildEditSign",
    Type = 1,
    bInvokeEveryTime = true
  },
  GuildHub = {
    Childs = {
      "GuildTaskHub",
      "GuildNewRequest",
      "GuildBossHub",
      "GuildEditSign"
    },
    Name = "GuildHub"
  },
  GuildNewRequest = {
    CacheType = -1,
    IsLeaf = true,
    Name = "GuildNewRequest",
    NodeModuleName = "GuildRequest",
    RuleId = "OpenGuild",
    Type = 0
  },
  GuildTaskHub = {
    Childs = {
      "GuildWeekActivity",
      "GuildWeekTask",
      "GuildDailyTask"
    },
    Name = "GuildTaskHub"
  },
  GuildWeekActivity = {
    CacheType = -1,
    IsLeaf = true,
    Name = "GuildWeekActivity",
    NodeModuleName = "GuildActivity",
    RuleId = "OpenGuild",
    Type = 0
  },
  GuildWeekTask = {
    CacheType = -1,
    IsLeaf = true,
    Name = "GuildWeekTask",
    NodeModuleName = "GuildTask",
    RuleId = "OpenGuild",
    Type = 0
  },
  HardBossItem = {
    CacheType = 1,
    IsLeaf = true,
    Name = "HardBossItem",
    Type = 1
  },
  HardBossMain = {
    CacheType = 1,
    IsLeaf = true,
    Name = "HardBossMain",
    Type = 0
  },
  JJGameTask_Challenge_New = {
    CacheType = 1,
    IsLeaf = true,
    Name = "JJGameTask_Challenge_New",
    Type = 1,
    bInvokeEveryTime = true
  },
  JJGameTask_Challenge_Reddot = {
    CacheType = 1,
    IsLeaf = true,
    Name = "JJGameTask_Challenge_Reddot",
    Type = 0,
    bInvokeEveryTime = true
  },
  JJGameTask_Normal_New = {
    CacheType = 1,
    IsLeaf = true,
    Name = "JJGameTask_Normal_New",
    Type = 1,
    bInvokeEveryTime = true
  },
  JJGameTask_Normal_Reddot = {
    CacheType = 1,
    IsLeaf = true,
    Name = "JJGameTask_Normal_Reddot",
    Type = 0,
    bInvokeEveryTime = true
  },
  LimitedPrizeRewardSelect = {
    CacheType = 1,
    IsLeaf = true,
    Name = "LimitedPrizeRewardSelect",
    NodeModuleName = "LimitedPrize",
    Type = 0,
    bInvokeEveryTime = true
  },
  Map = {
    Childs = {"Dispatch"},
    Name = "Map"
  },
  MeleeHyperWeaponForgeReward = {
    CacheType = -1,
    IsLeaf = true,
    Name = "MeleeHyperWeaponForgeReward",
    Type = 0
  },
  MeleeReward = {
    CacheType = -1,
    IsLeaf = true,
    Name = "MeleeReward",
    Type = 0
  },
  ModArchive = {
    Childs = {
      "ModArchive_Task",
      "ModArchive_Archive"
    },
    Name = "ModArchive"
  },
  ModArchive_Archive = {
    Childs = {
      "ModArchive_Archive_Char",
      "ModArchive_Archive_Melee",
      "ModArchive_Archive_Range",
      "ModArchive_Archive_MeleeUltra",
      "ModArchive_Archive_RangeUltra",
      "ModArchive_Archive_Reward"
    },
    Name = "ModArchive_Archive"
  },
  ModArchive_Archive_Char = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ModArchive_Archive_Char",
    NodeModuleName = "ModArchive",
    Type = 1
  },
  ModArchive_Archive_Melee = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ModArchive_Archive_Melee",
    NodeModuleName = "ModArchive",
    Type = 1
  },
  ModArchive_Archive_MeleeUltra = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ModArchive_Archive_MeleeUltra",
    NodeModuleName = "ModArchive",
    Type = 1
  },
  ModArchive_Archive_Range = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ModArchive_Archive_Range",
    NodeModuleName = "ModArchive",
    Type = 1
  },
  ModArchive_Archive_RangeUltra = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ModArchive_Archive_RangeUltra",
    NodeModuleName = "ModArchive",
    Type = 1
  },
  ModArchive_Archive_Reward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ModArchive_Archive_Reward",
    NodeModuleName = "ModArchive",
    Type = 0
  },
  ModArchive_Task = {
    CacheType = 1,
    IsLeaf = true,
    Name = "ModArchive_Task",
    NodeModuleName = "ModArchive",
    Type = 1
  },
  MonthCheck = {
    CacheType = 1,
    IsLeaf = true,
    Name = "MonthCheck",
    Type = 0
  },
  MountLicense_Item = {
    CacheType = -1,
    IsLeaf = true,
    Name = "MountLicense_Item",
    Type = 0
  },
  Mount_Item = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Mount_Item",
    Type = 1
  },
  Mounts_Root = {
    Childs = {
      "Mount_Item",
      "MountLicense_Item"
    },
    Name = "Mounts_Root"
  },
  NameCard_Esc = {
    CacheType = 1,
    IsLeaf = true,
    Name = "NameCard_Esc",
    Type = 1,
    bInvokeEveryTime = true
  },
  NameCard_Friend = {
    CacheType = 1,
    IsLeaf = true,
    Name = "NameCard_Friend",
    Type = 1,
    bInvokeEveryTime = true
  },
  NameCard_PersonalInfo = {
    CacheType = 1,
    IsLeaf = true,
    Name = "NameCard_PersonalInfo",
    Type = 1,
    bInvokeEveryTime = true
  },
  NewChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "NewChar",
    Type = 1
  },
  NewCharAppearance = {
    Name = "NewCharAppearance"
  },
  NewFriendRequest = {
    CacheType = 1,
    IsLeaf = true,
    Name = "NewFriendRequest",
    Type = 0
  },
  NewGuideNote = {
    CacheType = 1,
    IsLeaf = true,
    Name = "NewGuideNote",
    Type = 1
  },
  NewMeleeAppearance = {
    Name = "NewMeleeAppearance"
  },
  NewRangedAppearance = {
    Name = "NewRangedAppearance"
  },
  NewReleasedChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "NewReleasedChar",
    Type = 1
  },
  NewUltraGradeChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "NewUltraGradeChar",
    Type = 1
  },
  NewsAnnouncement = {
    CacheType = 0,
    IsLeaf = true,
    Name = "NewsAnnouncement",
    Type = 1,
    bInvokeEveryTime = true
  },
  NormalMail = {
    CacheType = -1,
    IsLeaf = true,
    Name = "NormalMail",
    Type = 3,
    bInvokeEveryTime = true
  },
  OnlineActionBtn = {
    CacheType = -1,
    IsLeaf = true,
    Name = "OnlineActionBtn",
    Type = 1
  },
  PaotaiEventNewBuff = {
    CacheType = 1,
    IsLeaf = true,
    Name = "PaotaiEventNewBuff",
    Type = 1,
    bInvokeEveryTime = true
  },
  PaotaiEventNewLevel = {
    CacheType = 1,
    IsLeaf = true,
    Name = "PaotaiEventNewLevel",
    Type = 1,
    bInvokeEveryTime = true
  },
  PaotaiEventReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "PaotaiEventReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  Permanent_SoloTreasureMain = {
    Childs = {
      "SoloTreasure_Permanent_Reward",
      "SoloTreasure_Permanent_Illustrated",
      "SoloTreasure_Permanent_LevelListView",
      "SoloTreasure_Permanent_Shop"
    },
    Name = "Permanent_SoloTreasureMain",
    bInvokeEveryTime = true
  },
  PersonalInfoCustomizeEntry = {
    Childs = {
      "PersonalInfoScene"
    },
    Name = "PersonalInfoCustomizeEntry"
  },
  PersonalInfoScene = {
    CacheType = 1,
    IsLeaf = true,
    Name = "PersonalInfoScene",
    Type = 1,
    bInvokeEveryTime = true
  },
  PetIsShow = {
    CacheType = 1,
    IsLeaf = true,
    Name = "PetIsShow",
    Type = 1,
    bInvokeEveryTime = true
  },
  Play = {
    Childs = {
      "HardBossMain",
      "PlayCommon",
      "PlayTaskRoot"
    },
    Name = "Play"
  },
  PlayCommon = {
    Childs = {
      "RougeMain",
      "AbyssMain",
      "SoloTreasurePlaySubtabMain"
    },
    Name = "PlayCommon"
  },
  PlayTaskRoot = {
    Childs = {
      "StarterQuest",
      "DailyMain"
    },
    Name = "PlayTaskRoot"
  },
  Portrait = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Portrait",
    Type = 1,
    bInvokeEveryTime = true
  },
  PortraitFrame = {
    CacheType = 1,
    IsLeaf = true,
    Name = "PortraitFrame",
    Type = 1,
    bInvokeEveryTime = true
  },
  PromoteChar = {
    CacheType = 1,
    IsLeaf = true,
    Name = "PromoteChar",
    Type = 0
  },
  Quest = {
    Childs = {
      "UI_QUEST_SUBTAB_NAME_ALL",
      "UI_QUEST_SUBTAB_NAME_MAIN",
      "UI_QUEST_SUBTAB_NAME_Activity",
      "UI_QUEST_SUBTAB_NAME_LimitedtimeActivity",
      "UI_QUEST_SUBTAB_NAME_SpecialSlide",
      "UI_QUEST_SUBTAB_NAME_SIDE",
      "StringBoard"
    },
    Name = "Quest"
  },
  RacingChoosePet = {
    CacheType = 1,
    IsLeaf = true,
    Name = "RacingChoosePet",
    Type = 1,
    bInvokeEveryTime = true
  },
  RacingTaskReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "RacingTaskReward",
    NodeModuleName = "Racing.TaskReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  RacingWatchAndGetReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "RacingWatchAndGetReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  RaidReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "RaidReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  RangedHyperWeaponForgeReward = {
    CacheType = -1,
    IsLeaf = true,
    Name = "RangedHyperWeaponForgeReward",
    Type = 0
  },
  RangedReward = {
    CacheType = -1,
    IsLeaf = true,
    Name = "RangedReward",
    Type = 0
  },
  RecurringFameTask = {
    CacheType = 1,
    IsLeaf = true,
    Name = "RecurringFameTask",
    Type = 0
  },
  RougeArchiveBlessing = {
    CacheType = 1,
    IsLeaf = true,
    Name = "RougeArchiveBlessing",
    Type = 1
  },
  RougeArchiveEvent = {
    CacheType = 1,
    IsLeaf = true,
    Name = "RougeArchiveEvent",
    Type = 1
  },
  RougeArchiveMain = {
    Childs = {
      "RougeArchiveReward"
    },
    Name = "RougeArchiveMain"
  },
  RougeArchiveNew = {
    Childs = {
      "RougeArchiveTreasure",
      "RougeArchiveBlessing",
      "RougeArchiveStory",
      "RougeArchiveEvent"
    },
    Name = "RougeArchiveNew"
  },
  RougeArchiveReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "RougeArchiveReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  RougeArchiveStory = {
    CacheType = 1,
    IsLeaf = true,
    Name = "RougeArchiveStory",
    Type = 1
  },
  RougeArchiveTreasure = {
    CacheType = 1,
    IsLeaf = true,
    Name = "RougeArchiveTreasure",
    Type = 1
  },
  RougeLikeReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "RougeLikeReward",
    Type = 0
  },
  RougeMain = {
    Childs = {
      "RougeLikeReward",
      "RougeArchiveMain"
    },
    Name = "RougeMain"
  },
  Setting_Control = {
    Childs = {
      "Setting_Control_LayOutBtn",
      "Setting_Control_SettingBtn"
    },
    Name = "Setting_Control"
  },
  Setting_Control_AddBtn = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Setting_Control_AddBtn",
    Type = 1
  },
  Setting_Control_AutoFoldBtn = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Setting_Control_AutoFoldBtn",
    Type = 1
  },
  Setting_Control_CustomLayoutBtn = {
    Childs = {
      "Setting_Control_TrailBtn",
      "Setting_Control_AddBtn"
    },
    Name = "Setting_Control_CustomLayoutBtn"
  },
  Setting_Control_LayOutBtn = {
    Childs = {
      "Setting_Layout",
      "Setting_Control_CustomLayoutBtn",
      "Setting_Control_AutoFoldBtn"
    },
    Name = "Setting_Control_LayOutBtn"
  },
  Setting_Control_SettingBtn = {
    Childs = {
      "Setting_Control_Setting_SaveBulletJumpCamAdjustBtn",
      "Setting_Control_Setting_SaveAutoBulletJumpCamBtn",
      "Setting_Control_Setting_MoveModelBtn"
    },
    Name = "Setting_Control_SettingBtn"
  },
  Setting_Control_Setting_MoveModelBtn = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Setting_Control_Setting_MoveModelBtn",
    Type = 1
  },
  Setting_Control_Setting_SaveAutoBulletJumpCamBtn = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Setting_Control_Setting_SaveAutoBulletJumpCamBtn",
    Type = 1
  },
  Setting_Control_Setting_SaveBulletJumpCamAdjustBtn = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Setting_Control_Setting_SaveBulletJumpCamAdjustBtn",
    Type = 1
  },
  Setting_Control_TrailBtn = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Setting_Control_TrailBtn",
    Type = 1
  },
  Setting_Layout = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Setting_Layout",
    Type = 1
  },
  Setting_Root = {
    Childs = {
      "Setting_Control",
      "Setting_Tab_Other"
    },
    Name = "Setting_Root"
  },
  Setting_SecPassword = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Setting_SecPassword",
    Type = 1
  },
  Setting_Service = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Setting_Service",
    Type = 0
  },
  Setting_Tab_Other = {
    Childs = {
      "Setting_Service",
      "Setting_SecPassword"
    },
    Name = "Setting_Tab_Other"
  },
  Shop = {
    Childs = {
      "Shop_Item",
      "Shop_Skin",
      "Shop_Gacha",
      "Shop_Pack",
      "Shop_Walnut"
    },
    Name = "Shop"
  },
  Shop_Gacha = {
    Childs = {
      "Shop_Gacha_Higth",
      "Shop_Gacha_Low",
      "Shop_Gacha_Mid"
    },
    Name = "Shop_Gacha"
  },
  Shop_Gacha_Higth = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Gacha_Higth",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Gacha_Low = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Gacha_Low",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Gacha_Mid = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Gacha_Mid",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Item = {
    Childs = {
      "Shop_Item_Yueshi",
      "Shop_Item_Yueshijingpei",
      "Shop_Item_CharPiece",
      "Shop_Item_Weapon"
    },
    Name = "Shop_Item"
  },
  Shop_Item_CharPiece = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Item_CharPiece",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Item_Weapon = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Item_Weapon",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Item_Yueshi = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Item_Yueshi",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Item_Yueshijingpei = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Item_Yueshijingpei",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Pack = {
    Childs = {
      "Shop_Pack_Limit",
      "Shop_Pack_Skin",
      "Shop_Pack_Item",
      "Shop_Pack_Month",
      "Shop_Pack_Week"
    },
    Name = "Shop_Pack"
  },
  Shop_Pack_Item = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Pack_Item",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Pack_Limit = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Pack_Limit",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Pack_Month = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Pack_Month",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Pack_Skin = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Pack_Skin",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Pack_Week = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Pack_Week",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Skin = {
    Childs = {
      "Shop_Skin_Head",
      "Shop_Skin_Face",
      "Shop_Skin_Waist",
      "Shop_Skin_Back",
      "Shop_Skin_Weapon",
      "Shop_Skin_Suit",
      "Shop_Skin_Effect",
      "Shop_Skin_1",
      "Shop_Skin_2",
      "Shop_Skin_3",
      "Shop_Skin_4",
      "Shop_Skin_5",
      "Shop_Skin_6"
    },
    Name = "Shop_Skin"
  },
  Shop_Skin_1 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Skin_1",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Skin_2 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Skin_2",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Skin_3 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Skin_3",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Skin_4 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Skin_4",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Skin_5 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Skin_5",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Skin_6 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Skin_6",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Skin_Back = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Skin_Back",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Skin_Effect = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Skin_Effect",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Skin_Face = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Skin_Face",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Skin_Head = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Skin_Head",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Skin_Suit = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Skin_Suit",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Skin_Waist = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Skin_Waist",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Skin_Weapon = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Skin_Weapon",
    NodeModuleName = "Shop",
    Type = 1
  },
  Shop_Walnut = {
    Childs = {
      "Shop_Walnut_3",
      "Shop_Walnut_1",
      "Shop_Walnut_2"
    },
    Name = "Shop_Walnut"
  },
  Shop_Walnut_1 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Walnut_1",
    NodeModuleName = "Shop",
    RuleId = "SecretLetterShopTab",
    Type = 1
  },
  Shop_Walnut_2 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Walnut_2",
    NodeModuleName = "Shop",
    RuleId = "SecretLetterShopTab",
    Type = 1
  },
  Shop_Walnut_3 = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Shop_Walnut_3",
    NodeModuleName = "Shop",
    RuleId = "SecretLetterShopTab",
    Type = 1
  },
  SoloTreasurePlaySubtabMain = {
    Childs = {
      "Permanent_SoloTreasureMain",
      "SoloTreasurePlaySubtabNew"
    },
    Name = "SoloTreasurePlaySubtabMain",
    bInvokeEveryTime = true
  },
  SoloTreasurePlaySubtabNew = {
    CacheType = 1,
    IsLeaf = true,
    Name = "SoloTreasurePlaySubtabNew",
    RuleId = "SoloTreasurePerm",
    Type = 1,
    bInvokeEveryTime = true
  },
  SoloTreasureReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "SoloTreasureReward",
    NodeModuleName = "SoloTreasure.Reward",
    Type = 0,
    bInvokeEveryTime = true
  },
  SoloTreasureRewardLimit = {
    CacheType = 1,
    IsLeaf = true,
    Name = "SoloTreasureRewardLimit",
    NodeModuleName = "SoloTreasure.LimitReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  SoloTreasure_LevelListView = {
    CacheType = 1,
    IsLeaf = true,
    Name = "SoloTreasure_LevelListView",
    Type = 1,
    bInvokeEveryTime = true
  },
  SoloTreasure_LimitReward = {
    Childs = {
      "SoloTreasure_LimitReward_New",
      "SoloTreasureRewardLimit"
    },
    Name = "SoloTreasure_LimitReward",
    bInvokeEveryTime = true
  },
  SoloTreasure_LimitReward_New = {
    CacheType = 1,
    IsLeaf = true,
    Name = "SoloTreasure_LimitReward_New",
    Type = 1,
    bInvokeEveryTime = true
  },
  SoloTreasure_PermanentReward = {
    Childs = {
      "SoloTreasure_PermanentReward_New",
      "SoloTreasureReward"
    },
    Name = "SoloTreasure_PermanentReward"
  },
  SoloTreasure_PermanentReward_New = {
    CacheType = 1,
    IsLeaf = true,
    Name = "SoloTreasure_PermanentReward_New",
    Type = 1,
    bInvokeEveryTime = true
  },
  SoloTreasure_Permanent_ActivityContent = {
    CacheType = -1,
    IsLeaf = true,
    Name = "SoloTreasure_Permanent_ActivityContent",
    NodeModuleName = "SoloTreasure.ActivityContent",
    Type = 0,
    bInvokeEveryTime = true
  },
  SoloTreasure_Permanent_ActivityTab = {
    Childs = {
      "SoloTreasure_Permanent_TabNew",
      "SoloTreasure_Permanent_ActivityContent"
    },
    Name = "SoloTreasure_Permanent_ActivityTab",
    bInvokeEveryTime = true
  },
  SoloTreasure_Permanent_Illustrated = {
    CacheType = 1,
    IsLeaf = true,
    Name = "SoloTreasure_Permanent_Illustrated",
    Type = 0,
    bInvokeEveryTime = true
  },
  SoloTreasure_Permanent_LevelListView = {
    CacheType = 1,
    IsLeaf = true,
    Name = "SoloTreasure_Permanent_LevelListView",
    Type = 1,
    bInvokeEveryTime = true
  },
  SoloTreasure_Permanent_Reward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "SoloTreasure_Permanent_Reward",
    Type = 0,
    bInvokeEveryTime = true
  },
  SoloTreasure_Permanent_Shop = {
    Childs = {
      "SoloTreasure_Permanent_Shop_New"
    },
    Name = "SoloTreasure_Permanent_Shop"
  },
  SoloTreasure_Permanent_Shop_New = {
    CacheType = 1,
    IsLeaf = true,
    Name = "SoloTreasure_Permanent_Shop_New",
    Type = 1,
    bInvokeEveryTime = true
  },
  SoloTreasure_Permanent_TabNew = {
    CacheType = 1,
    IsLeaf = true,
    Name = "SoloTreasure_Permanent_TabNew",
    NodeModuleName = "Activity.ActivityBase",
    Type = 1,
    bInvokeEveryTime = true
  },
  SoloTreasure_Shop = {
    Childs = {
      "SoloTreasure_Shop_New"
    },
    Name = "SoloTreasure_Shop"
  },
  SoloTreasure_Shop_New = {
    CacheType = 1,
    IsLeaf = true,
    Name = "SoloTreasure_Shop_New",
    Type = 1,
    bInvokeEveryTime = true
  },
  StarterQuest = {
    CacheType = -1,
    IsLeaf = true,
    Name = "StarterQuest",
    Type = 0
  },
  StringBoard = {
    Childs = {
      "StringBoard_BoardNew",
      "StringBoard_LineNew",
      "StringBoard_ProgressReward"
    },
    Name = "StringBoard",
    NodeModuleName = "StringBoard"
  },
  StringBoard_BoardNew = {
    CacheType = 1,
    IsLeaf = true,
    Name = "StringBoard_BoardNew",
    NodeModuleName = "StringBoard",
    Type = 1,
    bInvokeEveryTime = true
  },
  StringBoard_LineNew = {
    CacheType = 1,
    IsLeaf = true,
    Name = "StringBoard_LineNew",
    NodeModuleName = "StringBoard",
    Type = 1,
    bInvokeEveryTime = true
  },
  StringBoard_ProgressReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "StringBoard_ProgressReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  SystemAnnouncement = {
    CacheType = 0,
    IsLeaf = true,
    Name = "SystemAnnouncement",
    Type = 1,
    bInvokeEveryTime = true
  },
  TempleSoloEventReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "TempleSoloEventReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  TempleSoloNewLevel = {
    CacheType = 1,
    IsLeaf = true,
    Name = "TempleSoloNewLevel",
    NodeModuleName = "Activity.IActivityBase",
    Type = 1,
    bInvokeEveryTime = true
  },
  TheaterEventReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "TheaterEventReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  Title = {
    CacheType = 1,
    IsLeaf = true,
    Name = "Title",
    Type = 1
  },
  TitleBtn = {
    CacheType = 1,
    IsLeaf = true,
    Name = "TitleBtn",
    Type = 1
  },
  TitleFrame = {
    CacheType = 1,
    IsLeaf = true,
    Name = "TitleFrame",
    Type = 1
  },
  TitleFrameTab = {
    Childs = {"TitleFrame"},
    Name = "TitleFrameTab"
  },
  TitleTab = {
    Childs = {"Title"},
    Name = "TitleTab"
  },
  UI_QUEST_SUBTAB_NAME_ALL = {
    Childs = {
      "UI_QUEST_SUBTAB_NAME_MAIN",
      "UI_QUEST_SUBTAB_NAME_Activity",
      "UI_QUEST_SUBTAB_NAME_LimitedtimeActivity",
      "UI_QUEST_SUBTAB_NAME_SpecialSlide",
      "UI_QUEST_SUBTAB_NAME_SIDE"
    },
    Name = "UI_QUEST_SUBTAB_NAME_ALL"
  },
  UI_QUEST_SUBTAB_NAME_Activity = {
    CacheType = 1,
    IsLeaf = true,
    Name = "UI_QUEST_SUBTAB_NAME_Activity",
    NodeModuleName = "Quest",
    Type = 1
  },
  UI_QUEST_SUBTAB_NAME_LimitedtimeActivity = {
    CacheType = 1,
    IsLeaf = true,
    Name = "UI_QUEST_SUBTAB_NAME_LimitedtimeActivity",
    NodeModuleName = "Quest",
    Type = 1
  },
  UI_QUEST_SUBTAB_NAME_MAIN = {
    CacheType = 1,
    IsLeaf = true,
    Name = "UI_QUEST_SUBTAB_NAME_MAIN",
    NodeModuleName = "Quest",
    Type = 1
  },
  UI_QUEST_SUBTAB_NAME_SIDE = {
    CacheType = 1,
    IsLeaf = true,
    Name = "UI_QUEST_SUBTAB_NAME_SIDE",
    NodeModuleName = "Quest",
    Type = 1
  },
  UI_QUEST_SUBTAB_NAME_SpecialSlide = {
    CacheType = 1,
    IsLeaf = true,
    Name = "UI_QUEST_SUBTAB_NAME_SpecialSlide",
    NodeModuleName = "Quest",
    Type = 1
  },
  UnlockableChar = {
    CacheType = -1,
    IsLeaf = true,
    Name = "UnlockableChar",
    Type = 0
  },
  WalnutBagItems = {
    CacheType = 1,
    IsLeaf = true,
    Name = "WalnutBagItems",
    Type = 1
  },
  WeaponAccessory = {
    CacheType = 1,
    IsLeaf = true,
    Name = "WeaponAccessory",
    Type = 1
  },
  WikiEntrance = {
    Childs = {"WikiItems"},
    Name = "WikiEntrance"
  },
  WikiItems = {
    CacheType = 1,
    IsLeaf = true,
    Name = "WikiItems",
    Type = 1
  },
  WikiReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "WikiReward",
    Type = 0
  },
  WuyoushengLevel = {
    CacheType = 1,
    IsLeaf = true,
    Name = "WuyoushengLevel",
    NodeModuleName = "Activity.ActivityBase",
    Type = 1,
    bInvokeEveryTime = true
  },
  WuyoushengReward = {
    CacheType = 1,
    IsLeaf = true,
    Name = "WuyoushengReward",
    Type = 0,
    bInvokeEveryTime = true
  },
  WuyoushengTryoutItem = {
    CacheType = 1,
    IsLeaf = true,
    Name = "WuyoushengTryoutItem",
    Type = 0,
    bInvokeEveryTime = true
  }
})
