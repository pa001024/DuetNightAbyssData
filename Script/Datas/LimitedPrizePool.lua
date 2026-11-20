local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("LimitedPrizePool", {
  [103021] = {
    BigPrizeBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/WBP_LimitedPrizePool_SelectPrize_P.WBP_LimitedPrizePool_SelectPrize_P'",
    BigPrizeMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/WBP_LimitedPrizePool_SelectPrize_M.WBP_LimitedPrizePool_SelectPrize_M'",
    EventId = 103021,
    ExtraItem = {
      [1] = {
        9,
        1006,
        1
      },
      [2] = {
        4,
        21019,
        1
      },
      [3] = {
        4,
        40037,
        1
      },
      [4] = {
        4,
        10101,
        1
      }
    },
    HistoryBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/LimitedPrizePool/History/WBP_LimitedPrizePool_DetailHistoryContent.WBP_LimitedPrizePool_DetailHistoryContent'",
    LimitedPrizePoolId = {1001, 1002},
    ProcessBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/WBP_LimitedPrizePool_Gacha_P.WBP_LimitedPrizePool_Gacha_P'",
    ProcessMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/WBP_LimitedPrizePool_Gacha_M.WBP_LimitedPrizePool_Gacha_M'",
    ResultBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/WBP_LimitedPrizePool_GetReward_P.WBP_LimitedPrizePool_GetReward_P'",
    ResultMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/WBP_LimitedPrizePool_GetReward_M.WBP_LimitedPrizePool_GetReward_M'",
    RoundBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/LimitedPrizePool/WBP_LimitedPrizePool_RewardSwitchTip.WBP_LimitedPrizePool_RewardSwitchTip'"
  },
  [10302101] = {
    BigPrizeBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/Nun/WBP_LimitedPrizePool_SelectPrize_Nun_P.WBP_LimitedPrizePool_SelectPrize_Nun_P'",
    BigPrizeMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/Nun/WBP_LimitedPrizePool_SelectPrize_Nun_M.WBP_LimitedPrizePool_SelectPrize_Nun_M'",
    EventId = 10302101,
    ExtraItem = {
      [1] = {
        9,
        1008,
        1
      },
      [2] = {
        4,
        21022,
        1
      },
      [3] = {
        4,
        13038,
        1
      },
      [4] = {
        4,
        20085,
        1
      }
    },
    HistoryBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/LimitedPrizePool/Nun/History/WBP_LimitedPrizePool_DetailHistoryContent_Nun.WBP_LimitedPrizePool_DetailHistoryContent_Nun'",
    LimitedPrizePoolId = {1003, 1004},
    ProcessBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/Nun/WBP_LimitedPrizePool_Gacha_Nun_P.WBP_LimitedPrizePool_Gacha_Nun_P'",
    ProcessMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/Nun/WBP_LimitedPrizePool_Gacha_Nun_M.WBP_LimitedPrizePool_Gacha_Nun_M'",
    ResultBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/Nun/WBP_LimitedPrizePool_GetReward_Nun_P.WBP_LimitedPrizePool_GetReward_Nun_P'",
    ResultMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/Nun/WBP_LimitedPrizePool_GetReward_Nun_M.WBP_LimitedPrizePool_GetReward_Nun_M'",
    RoundBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/LimitedPrizePool/Nun/WBP_LimitedPrizePool_RewardSwitchTip_Nun.WBP_LimitedPrizePool_RewardSwitchTip_Nun'"
  },
  [10302102] = {
    BigPrizeBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/Succubus/WBP_LimitedPrizePool_SelectPrize_Succubus_P.WBP_LimitedPrizePool_SelectPrize_Succubus_P'",
    BigPrizeMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/Succubus/WBP_LimitedPrizePool_SelectPrize_Succubus_M.WBP_LimitedPrizePool_SelectPrize_Succubus_M'",
    BigPrizeSoundEffects = "event:/ui/activity/limit_gift_pool_sub_page_in_lingren",
    BigPrizeVideoPath = "FileMediaSource'/Game/Asset/UIVideo/SystemShow/Activity/Activity_LimitedPrizePool_BG01.Activity_LimitedPrizePool_BG01'",
    EventId = 10302102,
    HistoryBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/LimitedPrizePool/Succubus/History/WBP_LimitedPrizePool_DetailHistoryContent_Succubus.WBP_LimitedPrizePool_DetailHistoryContent_Succubus'",
    LimitedPrizePoolId = {1005, 1006},
    ProcessBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/Succubus/WBP_LimitedPrizePool_Gacha_Succubus_P.WBP_LimitedPrizePool_Gacha_Succubus_P'",
    ProcessMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/Succubus/WBP_LimitedPrizePool_Gacha_Succubus_M.WBP_LimitedPrizePool_Gacha_Succubus_M'",
    ProcessSoundEffects = "event:/ui/activity/limit_gift_pool_gacha_show_lingren",
    ResultBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/Succubus/WBP_LimitedPrizePool_GetReward_Succubus_P.WBP_LimitedPrizePool_GetReward_Succubus_P'",
    ResultMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/Succubus/WBP_LimitedPrizePool_GetReward_Succubus_M.WBP_LimitedPrizePool_GetReward_Succubus_M'",
    RoundBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/LimitedPrizePool/Succubus/WBP_LimitedPrizePool_RewardSwitchTip_Succubus.WBP_LimitedPrizePool_RewardSwitchTip_Succubus'"
  },
  [10302103] = {
    BigPrizeBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/Doll/WBP_LimitedPrizePool_SelectPrize_Doll_P.WBP_LimitedPrizePool_SelectPrize_Doll_P'",
    BigPrizeMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/Doll/WBP_LimitedPrizePool_SelectPrize_Doll_M.WBP_LimitedPrizePool_SelectPrize_Doll_M'",
    BigPrizeSoundEffects = "event:/ui/common/limit_gift_pool_sub_page_in_muou",
    BigPrizeVideoPath = "FileMediaSource'/Game/Asset/UIVideo/SystemShow/Activity/Activity_LimitedPrizePool_BG02.Activity_LimitedPrizePool_BG02'",
    EventId = 10302103,
    ExtraItem = {
      [2] = {
        4,
        80059,
        1
      },
      [3] = {
        4,
        13059,
        1
      },
      [4] = {
        4,
        10161,
        1
      }
    },
    HistoryBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/LimitedPrizePool/Doll/History/WBP_LimitedPrizePool_DetailHistoryContent_Doll.WBP_LimitedPrizePool_DetailHistoryContent_Doll'",
    LimitedPrizePoolId = {1007, 1008},
    ProcessBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/Doll/WBP_LimitedPrizePool_Gacha_Doll_P.WBP_LimitedPrizePool_Gacha_Doll_P'",
    ProcessMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/Doll/WBP_LimitedPrizePool_Gacha_Doll_M.WBP_LimitedPrizePool_Gacha_Doll_M'",
    ProcessSoundEffects = "event:/ui/common/limit_gift_pool_gacha_show_muou",
    ResultBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/Doll/WBP_LimitedPrizePool_GetReward_Doll_P.WBP_LimitedPrizePool_GetReward_Doll_P'",
    ResultMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/Doll/WBP_LimitedPrizePool_GetReward_Doll_M.WBP_LimitedPrizePool_GetReward_Doll_M'",
    RoundBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/LimitedPrizePool/Doll/WBP_LimitedPrizePool_RewardSwitchTip_Doll.WBP_LimitedPrizePool_RewardSwitchTip_Doll'"
  },
  [10302104] = {
    BigPrizeBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/Halloween/WBP_LimitedPrizePool_SelectPrize_Halloween_P.WBP_LimitedPrizePool_SelectPrize_Halloween_P'",
    BigPrizeMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/Halloween/WBP_LimitedPrizePool_SelectPrize_Halloween_M.WBP_LimitedPrizePool_SelectPrize_Halloween_M'",
    BigPrizeSoundEffects = "event:/ui/activity/limit_gift_pool_sub_page_in",
    BigPrizeVideoPath = "FileMediaSource'/Game/Asset/UIVideo/SystemShow/Activity/Video_LimitedPrizePool_BG03.Video_LimitedPrizePool_BG03'",
    EventId = 10302104,
    ExtraItem = {
      [1] = {
        9,
        1005,
        1
      },
      [2] = {
        4,
        21016,
        1
      },
      [3] = {
        4,
        40096,
        1
      },
      [4] = {
        4,
        20112,
        1
      }
    },
    HistoryBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/LimitedPrizePool/Halloween/History/WBP_LimitedPrizePool_DetailHistoryContent_Halloween.WBP_LimitedPrizePool_DetailHistoryContent_Halloween'",
    LimitedPrizePoolId = {1009, 1010},
    ProcessBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/Halloween/WBP_LimitedPrizePool_Gacha_Halloween_P.WBP_LimitedPrizePool_Gacha_Halloween_P'",
    ProcessMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/Halloween/WBP_LimitedPrizePool_Gacha_Halloween_M.WBP_LimitedPrizePool_Gacha_Halloween_M'",
    ProcessSoundEffects = "event:/ui/activity/limit_gift_pool_gacha_show_lingren",
    ResultBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/Halloween/WBP_LimitedPrizePool_GetReward_Halloween_P.WBP_LimitedPrizePool_GetReward_Halloween_P'",
    ResultMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/Halloween/WBP_LimitedPrizePool_GetReward_Halloween_M.WBP_LimitedPrizePool_GetReward_Halloween_M'",
    RoundBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/LimitedPrizePool/Halloween/WBP_LimitedPrizePool_RewardSwitchTip_Halloween.WBP_LimitedPrizePool_RewardSwitchTip_Halloween'"
  },
  [10302105] = {
    BigPrizeBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/NineTails/WBP_LimitedPrizePool_SelectPrize_NineTails_P.WBP_LimitedPrizePool_SelectPrize_NineTails_P'",
    BigPrizeMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/NineTails/WBP_LimitedPrizePool_SelectPrize_NineTails_M.WBP_LimitedPrizePool_SelectPrize_NineTails_M'",
    BigPrizeSoundEffects = "event:/ui/activity/limit_gift_pool_sub_page_in_jiuweihu",
    BigPrizeVideoPath = "FileMediaSource'/Game/Asset/UIVideo/SystemShow/Activity/Activity_LimitedPrizePool_BG04.Activity_LimitedPrizePool_BG04'",
    EventId = 10302105,
    ExtraItem = {
      [1] = {
        9,
        1007,
        1
      },
      [2] = {
        4,
        13064,
        1
      },
      [3] = {
        4,
        20119,
        1
      },
      [4] = {
        4,
        10172,
        1
      }
    },
    HistoryBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/LimitedPrizePool/NineTails/History/WBP_LimitedPrizePool_DetailHistoryContent_NineTails.WBP_LimitedPrizePool_DetailHistoryContent_NineTails'",
    LimitedPrizePoolId = {1011, 1012},
    ProcessBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/NineTails/WBP_LimitedPrizePool_Gacha_NineTails_P.WBP_LimitedPrizePool_Gacha_NineTails_P'",
    ProcessMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/NineTails/WBP_LimitedPrizePool_Gacha_NineTails_M.WBP_LimitedPrizePool_Gacha_NineTails_M'",
    ProcessSoundEffects = "event:/ui/activity/limit_gift_pool_gacha_show_jiuweihu",
    ResultBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/PC/LimitedPrizePool/NineTails/WBP_LimitedPrizePool_GetReward_NineTails_P.WBP_LimitedPrizePool_GetReward_NineTails_P'",
    ResultMobileBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Mobile/LimitedPrizePool/NineTails/WBP_LimitedPrizePool_GetReward_NineTails_M.WBP_LimitedPrizePool_GetReward_NineTails_M'",
    RoundBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/LimitedPrizePool/NineTails/WBP_LimitedPrizePool_RewardSwitchTip_NineTails.WBP_LimitedPrizePool_RewardSwitchTip_NineTails'"
  }
})
