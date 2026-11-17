local T = {}
T.RT_1 = {
  1010012,
  1010012,
  1010013,
  1010012,
  1010012,
  1010012,
  1010014
}
T.RT_2 = {
  1010041,
  1010042,
  1010043,
  1010044,
  1010045
}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DailyLogin", {
  [101001] = {
    EventId = 101001,
    EventReward = T.RT_1,
    LoginDuration = 7,
    RewardBannerBP = "/Game/UI/WBP/Activity/Widget/SevenDay/Saiqi/WBP_Activity_SevenDayItems.WBP_Activity_SevenDayItems"
  },
  [101002] = {
    EventId = 101002,
    EventReward = T.RT_1,
    LoginDuration = 7,
    RewardBannerBP = "/Game/UI/WBP/Activity/Widget/SevenDay/Baiheng/WBP_Activity_SevenDayItems.WBP_Activity_SevenDayItems"
  },
  [101003] = {
    EventId = 101003,
    EventReward = T.RT_1,
    LoginDuration = 7,
    RewardBannerBP = "/Game/UI/WBP/Activity/Widget/SevenDay/Baiheng/WBP_Activity_SevenDayItems.WBP_Activity_SevenDayItems"
  },
  [101004] = {
    EventId = 101004,
    EventReward = T.RT_2,
    LoginDuration = 5
  },
  [101005] = {
    EventId = 101005,
    EventReward = T.RT_1,
    LoginDuration = 7,
    RewardBannerBP = "/Game/UI/WBP/Activity/Widget/SevenDay/FeiNa/WBP_Activity_SevenDayItems.WBP_Activity_SevenDayItems"
  },
  [101006] = {
    EventId = 101006,
    EventReward = T.RT_1,
    LoginDuration = 7,
    RewardBannerBP = "/Game/UI/WBP/Activity/Widget/SevenDay/Zhiliu/WBP_Activity_SevenDayItems.WBP_Activity_SevenDayItems"
  },
  [101007] = {
    EventId = 101007,
    EventReward = T.RT_1,
    LoginDuration = 7,
    RewardBannerBP = "/Game/UI/WBP/Activity/Widget/SevenDay/Yuming/WBP_Activity_SevenDayItems.WBP_Activity_SevenDayItems"
  },
  [101008] = {
    EventId = 101008,
    EventReward = T.RT_2,
    LoginDuration = 5
  },
  [101009] = {
    EventId = 101009,
    EventReward = T.RT_2,
    LoginDuration = 5
  },
  [101010] = {
    EventId = 101010,
    EventReward = T.RT_1,
    LoginDuration = 7,
    RewardBannerBP = "/Game/UI/WBP/Activity/Widget/SevenDay/Suyi/WBP_Activity_SevenDayItems_Suyi.WBP_Activity_SevenDayItems_Suyi"
  },
  [101011] = {
    EventId = 101011,
    EventReward = T.RT_1,
    LoginDuration = 7,
    RewardBannerBP = "/Game/UI/WBP/Activity/Widget/SevenDay/Kami/WBP_Activity_SevenDayItems_Kami.WBP_Activity_SevenDayItems_Kami"
  },
  [101012] = {
    EventId = 101012,
    EventReward = T.RT_1,
    LoginDuration = 7,
    RewardBannerBP = "/Game/UI/WBP/Activity/Widget/SevenDay/Fuluo/WBP_Activity_SevenDayItems_Fuluo.WBP_Activity_SevenDayItems_Fuluo"
  },
  [101013] = {
    EventId = 101013,
    EventReward = T.RT_1,
    LoginDuration = 7,
    RewardBannerBP = "/Game/UI/WBP/Activity/Widget/SevenDay/Xier/WBP_Activity_SevenDayItems_Xier.WBP_Activity_SevenDayItems_Xier"
  },
  [101014] = {
    BigRewardDays = {
      {
        [2] = 10101402
      },
      {
        [3] = 10101403
      },
      {
        [4] = 10101404
      },
      {
        [7] = 10101407
      },
      {
        [9] = 10101409
      },
      {
        [11] = 10101411
      },
      {
        [13] = 10101413
      },
      {
        [14] = 10101414
      }
    },
    EventId = 101014,
    EventReward = {
      10101401,
      10101402,
      10101403,
      10101404,
      10101405,
      10101406,
      10101407,
      10101408,
      10101409,
      10101410,
      10101411,
      10101412,
      10101413,
      10101414
    },
    LoginDuration = 14,
    RewardBannerBP = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/14DaySign/WBP_Activity_14DaySign_Items.WBP_Activity_14DaySign_Items'"
  },
  [101015] = {
    EventId = 101015,
    EventReward = T.RT_2,
    LoginDuration = 5
  },
  [101016] = {
    EventId = 101016,
    EventReward = T.RT_2,
    LoginDuration = 5
  },
  [101017] = {
    EventId = 101017,
    EventReward = T.RT_1,
    LoginDuration = 7,
    RewardBannerBP = "/Game/UI/WBP/Activity/Widget/SevenDay/Eve/WBP_Activity_SevenDayItems_Eve.WBP_Activity_SevenDayItems_Eve"
  },
  [101018] = {
    EventId = 101018,
    EventReward = T.RT_1,
    LoginDuration = 7,
    RewardBannerBP = "/Game/UI/WBP/Activity/Widget/SevenDay/Falu/WBP_Activity_SevenDayItems_Falu.WBP_Activity_SevenDayItems_Falu"
  },
  [101019] = {
    EventId = 101019,
    EventReward = T.RT_2,
    LoginDuration = 5
  },
  [101020] = {
    EventId = 101020,
    EventReward = T.RT_1,
    LoginDuration = 7,
    RewardBannerBP = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/SevenDay/Splise/WBP_Activity_SevenDayItems_Splise.WBP_Activity_SevenDayItems_Splise'"
  },
  [101021] = {
    EventId = 101021,
    EventReward = T.RT_2,
    LoginDuration = 5,
    RewardBannerBP = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/WarmUp/Splise/WBP_Activity_WarmUp_Splise_Item.WBP_Activity_WarmUp_Splise_Item'"
  },
  [101022] = {
    EventId = 101022,
    EventReward = T.RT_1,
    LoginDuration = 7,
    RewardBannerBP = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/SevenDay/Kajia/WBP_Activity_SevenDayItems_Kajia.WBP_Activity_SevenDayItems_Kajia'"
  },
  [101023] = {
    EventId = 101023,
    EventReward = T.RT_2,
    LoginDuration = 5
  }
})
