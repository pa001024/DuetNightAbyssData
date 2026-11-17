local T = {}
T.RT_1 = {
  2,
  3,
  4
}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonTier", {
  [1] = {
    MonsterLevel = 100,
    Name = "UI_DNASeasonTier_Name_1",
    NameTier = "Ⅰ",
    TierId = 1,
    TierLevel = 1,
    Tips = "UI_DNASeasonTier_Tips_1"
  },
  [2] = {
    MonsterLevel = 115,
    Name = "UI_DNASeasonTier_Name_1",
    NameTier = "Ⅱ",
    TierId = 2,
    TierLevel = 1,
    Tips = "UI_DNASeasonTier_Tips_1_2"
  },
  [3] = {
    MonsterLevel = 130,
    Name = "UI_DNASeasonTier_Name_2",
    NameTier = "Ⅰ",
    TierId = 3,
    TierLevel = 2,
    Tips = "UI_DNASeasonTier_Tips_2",
    UnlockCondition = 29002,
    UnlockConditionText = "UI_Unlock_Des_RiftLayers_6"
  },
  [4] = {
    MonsterLevel = 145,
    Name = "UI_DNASeasonTier_Name_2",
    NameTier = "Ⅱ",
    TierId = 4,
    TierLevel = 2,
    Tips = "UI_DNASeasonTier_Tips_2_2",
    UnlockCondition = 29003,
    UnlockConditionText = "UI_Unlock_Des_RiftLayers_9"
  },
  [5] = {
    MonsterLevel = 165,
    Name = "UI_DNASeasonTier_Name_3",
    NameTier = "Ⅰ",
    TierId = 5,
    TierLevel = 3,
    Tips = "UI_DNASeasonTier_Tips_3",
    UnlockCondition = 29004,
    UnlockConditionText = "UI_Unlock_Des_RiftLayers_12"
  },
  [6] = {
    MonsterLevel = 180,
    Name = "UI_DNASeasonTier_Name_3",
    NameTier = "Ⅱ",
    TierId = 6,
    TierLevel = 3,
    Tips = "UI_DNASeasonTier_Tips_3_2",
    UnlockCondition = 29005,
    UnlockConditionText = "UI_Unlock_Des_RiftLayers_16"
  },
  [7] = {
    DropBonusId = T.RT_1,
    DropBonusRate = {
      3000,
      4000,
      2000
    },
    MonsterLevel = 200,
    Name = "UI_DNASeasonTier_Name_4",
    NameTier = "Ⅰ",
    TierId = 7,
    TierLevel = 4,
    Tips = "UI_DNASeasonTier_Tips_4",
    UnlockCondition = 29006,
    UnlockConditionText = "UI_Unlock_Des_RiftLayers_20"
  },
  [8] = {
    DropBonusId = T.RT_1,
    DropBonusRate = {
      6000,
      8000,
      4000
    },
    MonsterLevel = 208,
    Name = "UI_DNASeasonTier_Name_4",
    NameTier = "Ⅱ",
    TierId = 8,
    TierLevel = 4,
    Tips = "UI_DNASeasonTier_Tips_5",
    UnlockCondition = 29007,
    UnlockConditionText = "UI_Unlock_Des_RiftLayers_24"
  },
  [9] = {
    DropBonusId = T.RT_1,
    DropBonusRate = {
      9000,
      12000,
      6000
    },
    MonsterLevel = 216,
    Name = "UI_DNASeasonTier_Name_4",
    NameTier = "Ⅲ",
    TierId = 9,
    TierLevel = 4,
    Tips = "UI_DNASeasonTier_Tips_6",
    UnlockCondition = 29008,
    UnlockConditionText = "UI_Unlock_Des_RiftLayers_26"
  },
  [10] = {
    DropBonusId = T.RT_1,
    DropBonusRate = {
      12000,
      16000,
      8000
    },
    MonsterLevel = 224,
    Name = "UI_DNASeasonTier_Name_4",
    NameTier = "Ⅳ",
    TierId = 10,
    TierLevel = 4,
    Tips = "UI_DNASeasonTier_Tips_7",
    UnlockCondition = 29009,
    UnlockConditionText = "UI_Unlock_Des_RiftLayers_28"
  },
  [11] = {
    DropBonusId = T.RT_1,
    DropBonusRate = {
      15000,
      20000,
      10000
    },
    MonsterLevel = 232,
    Name = "UI_DNASeasonTier_Name_4",
    NameTier = "Ⅴ",
    TierId = 11,
    TierLevel = 4,
    Tips = "UI_DNASeasonTier_Tips_8",
    UnlockCondition = 29010,
    UnlockConditionText = "UI_Unlock_Des_RiftLayers_30"
  },
  [12] = {
    DropBonusId = T.RT_1,
    DropBonusRate = {
      18000,
      24000,
      12000
    },
    MonsterLevel = 240,
    Name = "UI_DNASeasonTier_Name_4",
    NameTier = "Ⅵ",
    TierId = 12,
    TierLevel = 4,
    Tips = "UI_DNASeasonTier_Tips_9",
    UnlockCondition = 29011,
    UnlockConditionText = "UI_Unlock_Des_RiftLayers_32"
  },
  [13] = {
    DropBonusId = T.RT_1,
    DropBonusRate = {
      21000,
      28000,
      14000
    },
    MonsterLevel = 256,
    Name = "UI_DNASeasonTier_Name_4",
    NameTier = "Ⅶ",
    TierId = 13,
    TierLevel = 4,
    Tips = "UI_DNASeasonTier_Tips_10",
    UnlockCondition = 29012,
    UnlockConditionText = "UI_Unlock_Des_RiftLayers_34"
  },
  [14] = {
    DropBonusId = T.RT_1,
    DropBonusRate = {
      24000,
      32000,
      16000
    },
    MonsterLevel = 272,
    Name = "UI_DNASeasonTier_Name_4",
    NameTier = "Ⅷ",
    TierId = 14,
    TierLevel = 4,
    Tips = "UI_DNASeasonTier_Tips_11",
    UnlockCondition = 29013,
    UnlockConditionText = "UI_Unlock_Des_RiftLayers_36"
  },
  [15] = {
    DropBonusId = T.RT_1,
    DropBonusRate = {
      27000,
      36000,
      18000
    },
    MonsterLevel = 288,
    Name = "UI_DNASeasonTier_Name_4",
    NameTier = "Ⅸ",
    TierId = 15,
    TierLevel = 4,
    Tips = "UI_DNASeasonTier_Tips_12",
    UnlockCondition = 29014,
    UnlockConditionText = "UI_Unlock_Des_RiftLayers_38"
  },
  [16] = {
    DropBonusId = T.RT_1,
    DropBonusRate = {
      30000,
      40000,
      20000
    },
    MonsterLevel = 304,
    Name = "UI_DNASeasonTier_Name_4",
    NameTier = "Ⅹ",
    TierId = 16,
    TierLevel = 4,
    Tips = "UI_DNASeasonTier_Tips_13",
    UnlockCondition = 29015,
    UnlockConditionText = "UI_Unlock_Des_RiftLayers_40"
  }
})
