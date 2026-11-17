local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("EventPortal", {
  [102001] = {
    EventId = 102001,
    JumpUnlockCondition = 120100,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030077
  },
  [102002] = {
    EventId = 102002,
    JumpUnlockCondition = 120206,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 102002
  },
  [102003] = {
    EventId = 102003,
    JumpUnlockCondition = 102003,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 102003
  },
  [102004] = {
    EventId = 102004,
    JumpUnlockCondition = 10200401,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 102004
  },
  [102005] = {
    EventId = 102005,
    JumpUnlockCondition = 1004051207,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 102005
  },
  [102006] = {
    EventId = 102006,
    EventShop = 167,
    JumpUIId = 166,
    JumpUnlockTips = "EventPortal_UnlockTips_Common"
  },
  [102007] = {
    EventId = 102007,
    JumpUnlockCondition = 120801,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 102007
  },
  [103001] = {
    EventId = 103001,
    JumpUIId = 13,
    JumpUnlockCondition = 4170,
    JumpUnlockTips = "EventPortal_UnlockTips_103001",
    RewardPreview = 1030011
  },
  [103002] = {
    EventId = 103002,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030021,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [103003] = {
    EventId = 103003,
    JumpFinishCondition = 6009,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 37,
    JumpUnlockCondition = 100204,
    JumpUnlockTips = "EventPortal_UnlockTips_103003",
    RewardPreview = 50510
  },
  [103004] = {
    EventId = 103004,
    JumpFinishCondition = 6010,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 17,
    JumpUnlockCondition = 110105,
    JumpUnlockTips = "EventPortal_UnlockTips_103004",
    RewardPreview = 50518
  },
  [103005] = {
    EventId = 103005,
    JumpUIId = 36,
    JumpUnlockCondition = 8001,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030051
  },
  [103006] = {
    EventId = 103006,
    IsUseTabJumpBtn = false,
    JumpUIId = 36,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030071,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/JJGame/WBP_Activity_JJGame_TaskEntryBtn.WBP_Activity_JJGame_TaskEntryBtn"
  },
  [103007] = {
    EventId = 103007,
    JumpUIId = 53,
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/Fort/WBP_Activity_Jump_Fort_TaskProgress.WBP_Activity_Jump_Fort_TaskProgress",
    RewardPreview = 1030078
  },
  [103010] = {
    EventId = 103010,
    JumpUIId = 54,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    PermanentRewardPreview = 1030063,
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/FeinaEvent/WBP_Activity_FeinaEvent_LTReward_RText.WBP_Activity_FeinaEvent_LTReward_RText",
    RewardPreview = 1030062
  },
  [103011] = {
    EventId = 103011,
    JumpUIId = 61,
    JumpUnlockCondition = 8029,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030100,
    ShowBtnMore = 1,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/TheaterOnline/WBP_Activity_Theater_TaskEntryBtn.WBP_Activity_Theater_TaskEntryBtn",
    TaskId = 1
  },
  [103012] = {
    EventId = 103012,
    JumpFinishCondition = 6019,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 13,
    JumpUnlockCondition = 4170,
    JumpUnlockTips = "EventPortal_UnlockTips_103012",
    RewardPreview = 103012
  },
  [103013] = {
    EventId = 103013,
    JumpFinishCondition = 6020,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 67,
    JumpUnlockCondition = 100202,
    JumpUnlockTips = "EventPortal_UnlockTips_103013",
    RewardPreview = 50577
  },
  [103014] = {
    EventId = 103014,
    JumpUIId = 86,
    JumpUnlockCondition = 103014,
    JumpUnlockTips = "EventPortal_UnlockTips_103014",
    PermanentRewardBPPath = "/Game/UI/WBP/Activity/Widget/SoloTreasure/WBP_Activity_SoloTreasure_Reward_Permanent.WBP_Activity_SoloTreasure_Reward_Permanent",
    PermanentRewardPreview = 10301402,
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/SoloTreasure/WBP_Activity_SoloTreasure_Reward.WBP_Activity_SoloTreasure_Reward",
    RewardPreview = 10301401,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/SoloTreasure/WBP_Activity_SoloTreasure_TaskProgress.WBP_Activity_SoloTreasure_TaskProgress"
  },
  [103015] = {
    EventId = 103015,
    JumpUIId = 80,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/BagGame/WBP_Activity_BagGame_Arward.WBP_Activity_BagGame_Arward",
    RewardPreview = 103015
  },
  [103016] = {
    EventId = 103016,
    EventShop = 81,
    JumpUIId = 82,
    JumpUnlockCondition = 325,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/AutoChess/WBP_Activity_AutoChess_Entrance.WBP_Activity_AutoChess_Entrance",
    RewardPreview = 1030110
  },
  [103017] = {
    EventId = 103017,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 79,
    JumpUnlockCondition = 40012101,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 103017,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/CameraGame/WBP_Activity_CameraGame_TaskEntryBtn.WBP_Activity_CameraGame_TaskEntryBtn"
  },
  [103018] = {
    EventId = 103018,
    JumpUIId = 83,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/Fool/WBP_Activity_Fool_RewardText.WBP_Activity_Fool_RewardText",
    RewardPreview = 1030106,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Fool/WBP_Activity_Fool_RewardEntry.WBP_Activity_Fool_RewardEntry"
  },
  [103019] = {
    EventId = 103019,
    JumpUIId = 84,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030112,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/InviteCode/WBP_Activity_InviteCode_Content.WBP_Activity_InviteCode_Content"
  },
  [103020] = {
    EventId = 103020,
    EventShop = 88,
    JumpUIId = 19,
    JumpUnlockCondition = 4320,
    JumpUnlockTips = "UI_Locked_Des_Play",
    RewardPreview = 10302001,
    ShowBtnMore = 1
  },
  [103023] = {
    EventId = 103023,
    JumpUIId = 84,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030112,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/InviteCode/WBP_Activity_InviteCode_Content.WBP_Activity_InviteCode_Content"
  },
  [103024] = {
    EventId = 103024,
    JumpUIId = 103,
    JumpUnlockTips = "EventPortal_UnlockTips_Common"
  },
  [103025] = {
    EventId = 103025,
    JumpUIId = 114,
    JumpUnlockCondition = 100404,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/Racing/Entry/WBP_Activity_Racing_EntryBtnGroup.WBP_Activity_Racing_EntryBtnGroup'",
    RewardPreview = 103025,
    SubBPPath2 = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/Racing/Entry/WBP_Activity_Racing_DetailPanel.WBP_Activity_Racing_DetailPanel'"
  },
  [103026] = {
    EventId = 103026,
    JumpUIId = 117,
    JumpUnlockCondition = 150,
    JumpUnlockTips = "Condition_Toast_PlayerLv_50",
    RewardBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/Weapon/WBP_Activity_Weapon_BtnReward.WBP_Activity_Weapon_BtnReward'",
    RewardPreview = 103026
  },
  [103027] = {
    EventId = 103027,
    JumpUIId = 118,
    JumpUnlockCondition = 120307,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 103027
  },
  [103029] = {EventId = 103029, JumpUIId = 135},
  [103030] = {
    EventId = 103030,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 79,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 103030,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/CameraGame/WBP_Activity_CameraGame_TaskEntryBtn.WBP_Activity_CameraGame_TaskEntryBtn"
  },
  [103031] = {
    EventId = 103031,
    JumpUIId = 118,
    JumpUnlockCondition = 120307,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 103031
  },
  [103032] = {
    EventId = 103032,
    JumpUIId = 80,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/BagGame/WBP_Activity_BagGame_Arward.WBP_Activity_BagGame_Arward",
    RewardPreview = 103032
  },
  [103036] = {
    EventId = 103036,
    JumpUIId = 149,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 103036,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/HardBoss/WBP_Activity_HardBoss_RemainTimes.WBP_Activity_HardBoss_RemainTimes"
  },
  [103037] = {
    EventId = 103037,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 150,
    JumpUnlockCondition = 4221,
    JumpUnlockTips = "EventPortal_UnlockTips_110001",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/Wuyousheng/WBP_Activity_Wuyousheng_RewardText",
    RewardPreview = 103037
  },
  [103038] = {
    EventId = 103038,
    JumpUIId = 118,
    JumpUnlockCondition = 120307,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 103038
  },
  [103039] = {
    EventId = 103039,
    JumpUIId = 118,
    JumpUnlockCondition = 120307,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 103039
  },
  [108001] = {
    EventId = 108001,
    JumpUIId = 64,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/Temple/Solo/WBP_Activity_Temple_Solo_Reward.WBP_Activity_Temple_Solo_Reward",
    RewardPreview = 1030079
  },
  [108002] = {
    EventId = 108002,
    JumpUIId = 64,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/Temple/Solo/WBP_Activity_Temple_Solo_Reward.WBP_Activity_Temple_Solo_Reward",
    RewardPreview = 108002
  },
  [110001] = {
    EventId = 110001,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 75,
    JumpUnlockCondition = 4221,
    JumpUnlockTips = "EventPortal_UnlockTips_110001",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/Wuyousheng/WBP_Activity_Wuyousheng_RewardText",
    RewardPreview = 110001
  },
  [111001] = {
    EventId = 111001,
    EventShop = 71,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 69,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/GuildWar/WBP_Activity_GuildWar_Entrance.WBP_Activity_GuildWar_Entrance",
    RewardPreview = 1030083,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/GuildWar/WBP_Activity_GuildWar_JumpBoard.WBP_Activity_GuildWar_JumpBoard"
  },
  [111002] = {
    EventId = 111002,
    EventShop = 71,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 69,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/GuildWar/WBP_Activity_GuildWar_Entrance.WBP_Activity_GuildWar_Entrance",
    RewardPreview = 1030083,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/GuildWar/WBP_Activity_GuildWar_JumpBoard.WBP_Activity_GuildWar_JumpBoard"
  },
  [111003] = {
    EventId = 111003,
    EventShop = 71,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 69,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/GuildWar/WBP_Activity_GuildWar_Entrance.WBP_Activity_GuildWar_Entrance",
    RewardPreview = 1030083,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/GuildWar/WBP_Activity_GuildWar_JumpBoard.WBP_Activity_GuildWar_JumpBoard"
  },
  [111004] = {
    EventId = 111004,
    EventShop = 71,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 69,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/GuildWar/WBP_Activity_GuildWar_Entrance.WBP_Activity_GuildWar_Entrance",
    RewardPreview = 1030083,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/GuildWar/WBP_Activity_GuildWar_JumpBoard.WBP_Activity_GuildWar_JumpBoard"
  },
  [111005] = {
    EventId = 111005,
    EventShop = 71,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 69,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/GuildWar/WBP_Activity_GuildWar_Entrance.WBP_Activity_GuildWar_Entrance",
    RewardPreview = 1030083,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/GuildWar/WBP_Activity_GuildWar_JumpBoard.WBP_Activity_GuildWar_JumpBoard"
  },
  [111006] = {
    EventId = 111006,
    EventShop = 71,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 69,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/GuildWar/WBP_Activity_GuildWar_Entrance.WBP_Activity_GuildWar_Entrance",
    RewardPreview = 1030083,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/GuildWar/WBP_Activity_GuildWar_JumpBoard.WBP_Activity_GuildWar_JumpBoard"
  },
  [111007] = {
    EventId = 111007,
    EventShop = 71,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 69,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/GuildWar/WBP_Activity_GuildWar_Entrance.WBP_Activity_GuildWar_Entrance",
    RewardPreview = 1030083,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/GuildWar/WBP_Activity_GuildWar_JumpBoard.WBP_Activity_GuildWar_JumpBoard"
  },
  [111008] = {
    EventId = 111008,
    EventShop = 71,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 69,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/GuildWar/WBP_Activity_GuildWar_Entrance.WBP_Activity_GuildWar_Entrance",
    RewardPreview = 1030083,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/GuildWar/WBP_Activity_GuildWar_JumpBoard.WBP_Activity_GuildWar_JumpBoard"
  },
  [121001] = {
    EventId = 121001,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 91,
    JumpUnlockTips = "EventPortal_UnlockTips_Common"
  },
  [121002] = {
    EventId = 121002,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 91,
    JumpUnlockTips = "EventPortal_UnlockTips_Common"
  },
  [121003] = {
    EventId = 121003,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 91,
    JumpUnlockTips = "EventPortal_UnlockTips_Common"
  },
  [121004] = {
    EventId = 121004,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 91,
    JumpUnlockTips = "EventPortal_UnlockTips_Common"
  },
  [121005] = {
    EventId = 121005,
    JumpFinishDes = "UI_EventPortalFinish",
    JumpUIId = 91,
    JumpUnlockTips = "EventPortal_UnlockTips_Common"
  },
  [1020012] = {
    EventId = 1020012,
    JumpUnlockCondition = 120106,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1020012
  },
  [1030022] = {
    EventId = 1030022,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030022,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [1030023] = {
    EventId = 1030023,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030023,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [1030024] = {
    EventId = 1030024,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030024,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [1030025] = {
    EventId = 1030025,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030025,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [1030026] = {
    EventId = 1030026,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030026,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [1030027] = {
    EventId = 1030027,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030027,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [1030028] = {
    EventId = 1030028,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030028,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [1030029] = {
    EventId = 1030029,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030029,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [1030030] = {
    EventId = 1030030,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030030,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [1030032] = {
    EventId = 1030032,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030032,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [1030033] = {
    EventId = 1030033,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030033,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [1030034] = {
    EventId = 1030034,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030034,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [1030035] = {
    EventId = 1030035,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030035,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [1030036] = {
    EventId = 1030036,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030036,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [1030037] = {
    EventId = 1030037,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030037,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [1030038] = {
    EventId = 1030038,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030038,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [1030039] = {
    EventId = 1030039,
    EventShop = 28,
    JumpUIId = 77,
    JumpUnlockCondition = 8002,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030039,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/Abyss/WBP_Activity_Abyss_Progress.WBP_Activity_Abyss_Progress"
  },
  [10300601] = {
    EventId = 10300601,
    IsUseTabJumpBtn = false,
    JumpUIId = 36,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030071,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/JJGame/WBP_Activity_JJGame_TaskEntryBtn.WBP_Activity_JJGame_TaskEntryBtn"
  },
  [10300602] = {
    EventId = 10300602,
    IsUseTabJumpBtn = false,
    JumpUIId = 36,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030071,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/JJGame/WBP_Activity_JJGame_TaskEntryBtn.WBP_Activity_JJGame_TaskEntryBtn"
  },
  [10300603] = {
    EventId = 10300603,
    IsUseTabJumpBtn = false,
    JumpUIId = 36,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030071,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/JJGame/WBP_Activity_JJGame_TaskEntryBtn.WBP_Activity_JJGame_TaskEntryBtn"
  },
  [10300604] = {
    EventId = 10300604,
    IsUseTabJumpBtn = false,
    JumpUIId = 36,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030071,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/JJGame/WBP_Activity_JJGame_TaskEntryBtn.WBP_Activity_JJGame_TaskEntryBtn"
  },
  [10301101] = {
    EventId = 10301101,
    JumpUIId = 61,
    JumpUnlockCondition = 100401,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 1030100,
    ShowBtnMore = 1,
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/TheaterOnline/WBP_Activity_Theater_TaskEntryBtn.WBP_Activity_Theater_TaskEntryBtn",
    TaskId = 1
  },
  [10301601] = {
    EventId = 10301601,
    EventShop = 81,
    JumpUIId = 82,
    JumpUnlockCondition = 325,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardBPPath = "/Game/UI/WBP/Activity/Widget/AutoChess/WBP_Activity_AutoChess_Entrance.WBP_Activity_AutoChess_Entrance",
    RewardPreview = 10301601
  },
  [10302001] = {
    EventId = 10302001,
    EventShop = 88,
    JumpUIId = 19,
    JumpUnlockCondition = 4320,
    JumpUnlockTips = "UI_Locked_Des_Play",
    RewardPreview = 10302002,
    ShowBtnMore = 1
  },
  [10302002] = {
    EventId = 10302002,
    EventShop = 123,
    JumpUIId = 116,
    RewardPreview = 10302003,
    ShowBtnMore = 1
  },
  [10302003] = {
    EventId = 10302003,
    EventShop = 88,
    JumpUIId = 19,
    JumpUnlockCondition = 4320,
    JumpUnlockTips = "UI_Locked_Des_Play",
    RewardPreview = 10302004,
    ShowBtnMore = 1
  },
  [10302004] = {
    EventId = 10302004,
    JumpUIId = 147,
    JumpUnlockTips = "UI_Locked_Des_Play",
    RewardPreview = 10302005,
    ShowBtnMore = 1
  },
  [10302005] = {
    EventId = 10302005,
    EventShop = 88,
    JumpUIId = 19,
    JumpUnlockCondition = 4320,
    JumpUnlockTips = "UI_Locked_Des_Play",
    RewardPreview = 10302006,
    ShowBtnMore = 1
  },
  [10302402] = {
    EventId = 10302402,
    JumpUIId = 103,
    JumpUnlockTips = "EventPortal_UnlockTips_Common"
  },
  [10302403] = {
    EventId = 10302403,
    JumpUIId = 103,
    JumpUnlockTips = "EventPortal_UnlockTips_Common"
  },
  [10302404] = {
    EventId = 10302404,
    JumpUIId = 103,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    RewardPreview = 10302404
  },
  [103009001] = {
    EventId = 103009001,
    JumpUIId = 20,
    JumpUnlockCondition = 4360,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/DoubleMod/WBP_Activity_DoubleMod_Content.WBP_Activity_DoubleMod_Content"
  },
  [103009002] = {
    EventId = 103009002,
    JumpUIId = 20,
    JumpUnlockCondition = 4360,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/DoubleMod/WBP_Activity_DoubleMod_Content.WBP_Activity_DoubleMod_Content"
  },
  [103009003] = {
    EventId = 103009003,
    JumpUIId = 20,
    JumpUnlockCondition = 4360,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/DoubleMod/WBP_Activity_DoubleMod_Content.WBP_Activity_DoubleMod_Content"
  },
  [103009004] = {
    EventId = 103009004,
    JumpUIId = 20,
    JumpUnlockCondition = 4360,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/DoubleMod/WBP_Activity_DoubleMod_Content.WBP_Activity_DoubleMod_Content"
  },
  [103009005] = {
    EventId = 103009005,
    JumpUIId = 20,
    JumpUnlockCondition = 4360,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/DoubleMod/WBP_Activity_DoubleMod_Content.WBP_Activity_DoubleMod_Content"
  },
  [103009006] = {
    EventId = 103009006,
    JumpUIId = 20,
    JumpUnlockCondition = 4360,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/DoubleMod/WBP_Activity_DoubleMod_Content.WBP_Activity_DoubleMod_Content"
  },
  [103009007] = {
    EventId = 103009007,
    JumpUIId = 20,
    JumpUnlockCondition = 4360,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/DoubleMod/WBP_Activity_DoubleMod_Content.WBP_Activity_DoubleMod_Content"
  },
  [103009008] = {
    EventId = 103009008,
    JumpUIId = 20,
    JumpUnlockCondition = 4360,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/DoubleMod/WBP_Activity_DoubleMod_Content.WBP_Activity_DoubleMod_Content"
  },
  [103009009] = {
    EventId = 103009009,
    JumpUIId = 20,
    JumpUnlockCondition = 4360,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/DoubleMod/WBP_Activity_DoubleMod_Content.WBP_Activity_DoubleMod_Content"
  },
  [103009010] = {
    EventId = 103009010,
    JumpUIId = 20,
    JumpUnlockCondition = 4360,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/DoubleMod/WBP_Activity_DoubleMod_Content.WBP_Activity_DoubleMod_Content"
  },
  [103009011] = {
    EventId = 103009011,
    JumpUIId = 20,
    JumpUnlockCondition = 4360,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/DoubleMod/WBP_Activity_DoubleMod_Content.WBP_Activity_DoubleMod_Content"
  },
  [103009012] = {
    EventId = 103009012,
    JumpUIId = 20,
    JumpUnlockCondition = 4360,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/DoubleMod/WBP_Activity_DoubleMod_Content.WBP_Activity_DoubleMod_Content"
  },
  [103009013] = {
    EventId = 103009013,
    JumpUIId = 20,
    JumpUnlockCondition = 4360,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/DoubleMod/WBP_Activity_DoubleMod_Content.WBP_Activity_DoubleMod_Content"
  },
  [103009014] = {
    EventId = 103009014,
    JumpUIId = 20,
    JumpUnlockCondition = 4360,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/DoubleMod/WBP_Activity_DoubleMod_Content.WBP_Activity_DoubleMod_Content"
  },
  [103009015] = {
    EventId = 103009015,
    JumpUIId = 20,
    JumpUnlockCondition = 4360,
    JumpUnlockTips = "EventPortal_UnlockTips_Common",
    SubBPPath2 = "/Game/UI/WBP/Activity/Widget/DoubleMod/WBP_Activity_DoubleMod_Content.WBP_Activity_DoubleMod_Content"
  }
})
