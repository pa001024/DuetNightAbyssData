local T = {}
T.RT_1 = {
  [1] = 1,
  [2] = 2,
  [3] = 3,
  [4] = 4,
  [5] = 5
}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DailyPack", {
  [9001] = {
    BannerCharId = 2401,
    BannerId = 116,
    BuyReward = 12108,
    DailyPackId = 9001,
    GoodsId = "com.hero.dna.Pay_DailyCharaShards_fushu",
    LoginRequire = T.RT_1,
    MainRewardCount = 20,
    MainRewardId = 1001101,
    Name = "DailyPack_Name_1",
    Reward = {
      [1] = 12109,
      [2] = 12109,
      [3] = 12109,
      [4] = 12109,
      [5] = 12109
    },
    RewardMailId = 10037,
    RewardPeriod = 5
  },
  [9002] = {
    BannerCharId = 1503,
    BannerId = 125,
    BuyReward = 12117,
    DailyPackId = 9002,
    GoodsId = "com.hero.dna.Pay_DailyCharaShards_kezhou",
    LoginRequire = T.RT_1,
    MainRewardCount = 20,
    MainRewardId = 1001101,
    Name = "DailyPack_Name_1",
    Reward = {
      [1] = 12118,
      [2] = 12118,
      [3] = 12118,
      [4] = 12118,
      [5] = 12118
    },
    RewardMailId = 10037,
    RewardPeriod = 5
  },
  [9003] = {
    BannerCharId = 4102,
    BannerId = 218,
    BuyReward = 12138,
    DailyPackId = 9003,
    GoodsId = "com.hero.dna.Pay_DailyCharaShards_zhiliu",
    LoginRequire = T.RT_1,
    MainRewardCount = 20,
    MainRewardId = 1001101,
    Name = "DailyPack_Name_1",
    Reward = {
      [1] = 12139,
      [2] = 12139,
      [3] = 12139,
      [4] = 12139,
      [5] = 12139
    },
    RewardMailId = 10037,
    RewardPeriod = 5
  },
  [9004] = {
    BannerCharId = 4201,
    BannerId = 255,
    BuyReward = 12140,
    DailyPackId = 9004,
    GoodsId = "com.hero.dna.Pay_DailyCharaShards_yuming",
    LoginRequire = T.RT_1,
    MainRewardCount = 20,
    MainRewardId = 1001101,
    Name = "DailyPack_Name_1",
    Reward = {
      [1] = 12141,
      [2] = 12141,
      [3] = 12141,
      [4] = 12141,
      [5] = 12141
    },
    RewardMailId = 10037,
    RewardPeriod = 5
  },
  [9005] = {
    BannerCharId = 1504,
    BannerId = 306,
    BuyReward = 12165,
    DailyPackId = 9005,
    GoodsId = "com.hero.dna.Pay_DailyCharaShards_suyi",
    LoginRequire = T.RT_1,
    MainRewardCount = 1,
    MainRewardId = 12165,
    Name = "DailyPack_Name_1",
    Reward = {
      [1] = 12166,
      [2] = 12166,
      [3] = 12166,
      [4] = 12166,
      [5] = 12166
    },
    RewardMailId = 10037,
    RewardPeriod = 5
  },
  [9006] = {
    BannerCharId = 3202,
    BannerId = 356,
    BuyReward = 12165,
    DailyPackId = 9006,
    GoodsId = "com.hero.dna.Pay_DailyCharaShards_kamila",
    LoginRequire = T.RT_1,
    MainRewardCount = 1,
    MainRewardId = 12165,
    Name = "DailyPack_Name_1",
    Reward = {
      [1] = 12167,
      [2] = 12167,
      [3] = 12167,
      [4] = 12167,
      [5] = 12167
    },
    RewardMailId = 10037,
    RewardPeriod = 5
  },
  [9007] = {
    BannerCharId = 1102,
    BannerId = 407,
    BuyReward = 12165,
    DailyPackId = 9007,
    GoodsId = "com.hero.dna.Pay_DailyCharaShards_fuluola",
    LoginRequire = T.RT_1,
    MainRewardCount = 1,
    MainRewardId = 12165,
    Name = "DailyPack_Name_1",
    Reward = {
      [1] = 12195,
      [2] = 12195,
      [3] = 12195,
      [4] = 12195,
      [5] = 12195
    },
    RewardMailId = 10037,
    RewardPeriod = 5
  },
  [9008] = {
    BannerCharId = 3102,
    BannerId = 456,
    BuyReward = 12165,
    DailyPackId = 9008,
    GoodsId = "com.hero.dna.Pay_DailyCharaShards_xiertan",
    LoginRequire = T.RT_1,
    MainRewardCount = 1,
    MainRewardId = 12165,
    Name = "DailyPack_Name_1",
    Reward = {
      [1] = 12196,
      [2] = 12196,
      [3] = 12196,
      [4] = 12196,
      [5] = 12196
    },
    RewardMailId = 10037,
    RewardPeriod = 5
  },
  [9009] = {
    BannerCharId = 2102,
    BannerId = 508,
    BuyReward = 12165,
    DailyPackId = 9009,
    GoodsId = "com.hero.dna.Pay_DailyCharaShards_yiwei",
    LoginRequire = T.RT_1,
    MainRewardCount = 1,
    MainRewardId = 12165,
    Name = "DailyPack_Name_1",
    Reward = {
      [1] = 12207,
      [2] = 12207,
      [3] = 12207,
      [4] = 12207,
      [5] = 12207
    },
    RewardMailId = 10037,
    RewardPeriod = 5
  },
  [9010] = {
    BannerCharId = 3104,
    BannerId = 607,
    BuyReward = 12165,
    DailyPackId = 9010,
    GoodsId = "com.hero.dna.Pay_DailyCharaShards_faluxi",
    LoginRequire = T.RT_1,
    MainRewardCount = 1,
    MainRewardId = 12165,
    Name = "DailyPack_Name_1",
    Reward = {
      [1] = 12232,
      [2] = 12232,
      [3] = 12232,
      [4] = 12232,
      [5] = 12232
    },
    RewardMailId = 10037,
    RewardPeriod = 5
  },
  [9011] = {
    BannerCharId = 4103,
    BannerId = 708,
    BuyReward = 12165,
    DailyPackId = 9011,
    GoodsId = "com.hero.dna.Pay_DailyCharaShards_lise_sp",
    LoginRequire = T.RT_1,
    MainRewardCount = 1,
    MainRewardId = 12252,
    Name = "DailyPack_Name_1",
    Reward = {
      [1] = 12252,
      [2] = 12252,
      [3] = 12252,
      [4] = 12252,
      [5] = 12252
    },
    RewardMailId = 10037,
    RewardPeriod = 5
  },
  [9012] = {
    BannerCharId = 3203,
    BannerId = 808,
    BuyReward = 12165,
    DailyPackId = 9012,
    GoodsId = "com.hero.dna.Pay_DailyCharaShards_kajia",
    LoginRequire = T.RT_1,
    MainRewardCount = 1,
    MainRewardId = 12267,
    Name = "DailyPack_Name_1",
    Reward = {
      [1] = 12267,
      [2] = 12267,
      [3] = 12267,
      [4] = 12267,
      [5] = 12267
    },
    RewardMailId = 10037,
    RewardPeriod = 5
  }
})
