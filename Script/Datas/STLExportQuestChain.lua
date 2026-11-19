local T = {}
T.RT_1 = {
  DeliverType = 1,
  Id = 100104,
  IsWhite = false,
  StartIndex = 1
}
T.RT_2 = {}
T.RT_3 = {
  DeliverType = 1,
  Id = 101107,
  IsWhite = false,
  StartIndex = 1
}
T.RT_4 = {
  DeliverType = 1,
  Id = 210101,
  IsWhite = false,
  StartIndex = 1
}
T.RT_5 = {
  DeliverType = 1,
  Id = 101101,
  IsWhite = false,
  StartIndex = 1
}
T.RT_6 = {
  DeliverType = 1,
  Id = 103201,
  IsWhite = false,
  StartIndex = 1
}
T.RT_7 = {
  DeliverType = 1,
  Id = 101901,
  IsWhite = false,
  StartIndex = 1
}
T.RT_8 = {
  DeliverType = 1,
  Id = 106301,
  IsWhite = false,
  StartIndex = 1
}
T.RT_9 = {
  DeliverType = 1,
  Id = 106001,
  IsWhite = false,
  StartIndex = 1
}
T.RT_10 = {
  DeliverType = 1,
  Id = 106101,
  IsWhite = false,
  StartIndex = 1
}
T.RT_11 = {
  DeliverType = 1,
  Id = 107001,
  IsWhite = false,
  StartIndex = 1
}
T.RT_12 = {
  DeliverType = 1,
  Id = 107001,
  IsWhite = false,
  StartIndex = 3
}
T.RT_13 = {Success = 11021406}
T.RT_14 = {
  DeliverType = 1,
  Id = 107101,
  IsWhite = false,
  StartIndex = 2
}
T.RT_15 = {
  IsBacktrack = false,
  IsMultiQuest = false,
  QuestDeatil = "Content_110221_01",
  SubRegionId = 0,
  SuccQuestDeliver = T.RT_12,
  nextQuestIds = T.RT_2
}
T.RT_16 = {
  IsBacktrack = false,
  IsMultiQuest = false,
  QuestDeatil = "Content_110221_01",
  SubRegionId = 0,
  nextQuestIds = T.RT_2
}
T.RT_17 = {
  DeliverType = 1,
  Id = 107101,
  IsWhite = false,
  StartIndex = 3
}
T.RT_18 = {
  DeliverType = 1,
  Id = 104301,
  IsWhite = false,
  StartIndex = 1
}
T.RT_19 = {
  DeliverType = 1,
  Id = 101105,
  IsWhite = false,
  StartIndex = 1
}
T.RT_20 = {
  DeliverType = 1,
  Id = 101101,
  IsWhite = false,
  StartIndex = 4
}
T.RT_21 = {
  DeliverType = 1,
  Id = 104501,
  IsWhite = false,
  StartIndex = 1
}
T.RT_22 = {
  DeliverType = 1,
  Id = 104506,
  IsWhite = false,
  StartIndex = 1
}
T.RT_23 = {
  DeliverType = 1,
  Id = 105501,
  IsWhite = false,
  StartIndex = 1
}
T.RT_24 = {
  DeliverType = 1,
  Id = 105601,
  IsWhite = false,
  StartIndex = 1
}
T.RT_25 = {
  DeliverType = 1,
  Id = 105201,
  IsWhite = false,
  StartIndex = 1
}
T.RT_26 = {
  DeliverType = 1,
  Id = 104504,
  IsWhite = false,
  StartIndex = 2
}
T.RT_27 = {
  DeliverType = 1,
  Id = 105301,
  IsWhite = false,
  StartIndex = 1
}
T.RT_28 = {
  DeliverType = 1,
  Id = 104503,
  IsWhite = false,
  StartIndex = 1
}
T.RT_29 = {Success = 20020905}
T.RT_30 = {
  IsBacktrack = false,
  IsMultiQuest = false,
  QuestDeatil = "Content_200227_1",
  SubRegionId = 101101,
  nextQuestIds = T.RT_2
}
T.RT_31 = {
  IsBacktrack = false,
  IsMultiQuest = false,
  QuestDeatil = "Content_200236_2",
  SubRegionId = 0,
  nextQuestIds = T.RT_2
}
T.RT_32 = {Success = 20040411}
T.RT_33 = {
  IsBacktrack = false,
  IsMultiQuest = false,
  QuestDeatil = "Content_200404_9",
  SubRegionId = 106301,
  nextQuestId = 20040411,
  nextQuestIds = T.RT_32
}
T.RT_34 = {Success = 20040505}
T.RT_35 = {Success = 20040814}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("STLExportQuestChain", {
  [100101] = {
    EndQuestId = 10010111,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100101,
    Quests = {
      [10010101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100101_0",
        SubRegionId = 100103,
        SuccQuestDeliver = T.RT_1,
        nextQuestId = 10010102,
        nextQuestIds = {Success = 10010102}
      },
      [10010102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100101_0",
        SubRegionId = 0,
        nextQuestId = 10010103,
        nextQuestIds = {Success = 10010103}
      },
      [10010103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100101_0",
        SubRegionId = 0,
        nextQuestId = 10010104,
        nextQuestIds = {Success = 10010104}
      },
      [10010104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100101_1",
        SubRegionId = 0,
        nextQuestId = 10010105,
        nextQuestIds = {Success = 10010105}
      },
      [10010105] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100101_5",
        SubRegionId = 100101,
        nextQuestId = 10010106,
        nextQuestIds = {Success = 10010106}
      },
      [10010106] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100101_5",
        SubRegionId = 0,
        nextQuestId = 10010107,
        nextQuestIds = {Success = 10010107}
      },
      [10010107] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100101_2",
        SubRegionId = 0,
        nextQuestId = 10010108,
        nextQuestIds = {Success = 10010108}
      },
      [10010108] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100101_4",
        SubRegionId = 100101,
        nextQuestId = 10010109,
        nextQuestIds = {Success = 10010109}
      },
      [10010109] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100101_6",
        SubRegionId = 100101,
        nextQuestId = 10010110,
        nextQuestIds = {Success = 10010110}
      },
      [10010110] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100101_7",
        SubRegionId = 100101,
        nextQuestId = 10010111,
        nextQuestIds = {Success = 10010111}
      },
      [10010111] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100101_7",
        SubRegionId = 100101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 10010101
  },
  [100102] = {
    EndQuestId = 10010213,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100102,
    Quests = {
      [10010201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100102_1",
        SubRegionId = 0,
        nextQuestId = 10010203,
        nextQuestIds = {Success = 10010203}
      },
      [10010203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100102_1",
        SubRegionId = 100101,
        nextQuestId = 10010204,
        nextQuestIds = {Success = 10010204}
      },
      [10010204] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100102_2",
        SubRegionId = 100101,
        nextQuestId = 10010205,
        nextQuestIds = {Success = 10010205}
      },
      [10010205] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100102_3",
        SubRegionId = 0,
        nextQuestId = 10010206,
        nextQuestIds = {Success = 10010206}
      },
      [10010206] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100102_4",
        SubRegionId = 100102,
        nextQuestId = 10010207,
        nextQuestIds = {Success = 10010207}
      },
      [10010207] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100102_5",
        SubRegionId = 100102,
        nextQuestId = 10010208,
        nextQuestIds = {Success = 10010208}
      },
      [10010208] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100102_5",
        SubRegionId = 100102,
        nextQuestId = 10010209,
        nextQuestIds = {Success = 10010209}
      },
      [10010209] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100102_5",
        SubRegionId = 100102,
        nextQuestId = 10010210,
        nextQuestIds = {Success = 10010210}
      },
      [10010210] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100102_5",
        SubRegionId = 100102,
        nextQuestId = 10010212,
        nextQuestIds = {Success = 10010212}
      },
      [10010212] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100102_5",
        SubRegionId = 100102,
        nextQuestId = 10010213,
        nextQuestIds = {Success = 10010213}
      },
      [10010213] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100102_6",
        SubRegionId = 100102,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 10010201
  },
  [100103] = {
    EndQuestId = 10010308,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100103,
    Quests = {
      [10010301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100103_1",
        SubRegionId = 0,
        nextQuestId = 10010302,
        nextQuestIds = {Success = 10010302}
      },
      [10010302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100103_2",
        SubRegionId = 100103,
        nextQuestId = 10010303,
        nextQuestIds = {Success = 10010303}
      },
      [10010303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100103_3",
        SubRegionId = 100103,
        nextQuestId = 10010304,
        nextQuestIds = {Success = 10010304}
      },
      [10010304] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100103_4",
        SubRegionId = 100103,
        nextQuestId = 10010305,
        nextQuestIds = {Success = 10010305}
      },
      [10010305] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100103_3",
        SubRegionId = 100103,
        nextQuestId = 10010306,
        nextQuestIds = {Success = 10010306}
      },
      [10010306] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100103_5",
        SubRegionId = 100103,
        nextQuestId = 10010310,
        nextQuestIds = {Success = 10010310}
      },
      [10010307] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100103_6",
        SubRegionId = 0,
        SuccQuestDeliver = T.RT_3,
        nextQuestId = 10010308,
        nextQuestIds = {Success = 10010308}
      },
      [10010308] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100103_6",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      },
      [10010310] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100103_5",
        SubRegionId = 0,
        nextQuestId = 10010307,
        nextQuestIds = {Success = 10010307}
      },
      [10010311] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100102_5",
        SubRegionId = 0,
        nextQuestId = 10010312,
        nextQuestIds = {Success = 10010312}
      },
      [10010312] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_100102_5",
        SubRegionId = 0,
        nextQuestId = 10010301,
        nextQuestIds = {Success = 10010301}
      }
    },
    StartQuestId = 10010311
  },
  [100201] = {
    EndQuestId = 10020112,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100201,
    Quests = {
      [10020101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020101",
        SubRegionId = 0,
        nextQuestId = 10020102,
        nextQuestIds = {Success = 10020102}
      },
      [10020102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020102",
        SubRegionId = 0,
        nextQuestId = 10020103,
        nextQuestIds = {Success = 10020103}
      },
      [10020103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020103",
        SubRegionId = 101103,
        nextQuestId = 10020104,
        nextQuestIds = {Success = 10020104}
      },
      [10020104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020104",
        SubRegionId = 101103,
        nextQuestId = 10020105,
        nextQuestIds = {Success = 10020105}
      },
      [10020105] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020105",
        SubRegionId = 0,
        nextQuestId = 10020106,
        nextQuestIds = {Success = 10020106}
      },
      [10020106] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020106",
        SubRegionId = 0,
        nextQuestId = 10020107,
        nextQuestIds = {Success = 10020107}
      },
      [10020107] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020107",
        SubRegionId = 0,
        nextQuestId = 10020108,
        nextQuestIds = {Success = 10020108}
      },
      [10020108] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020108",
        SubRegionId = 0,
        nextQuestId = 10020111,
        nextQuestIds = {Success = 10020111}
      },
      [10020111] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020111",
        SubRegionId = 0,
        nextQuestId = 10020112,
        nextQuestIds = {Success = 10020112}
      },
      [10020112] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020112",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 10020101
  },
  [100202] = {
    EndQuestId = 10020223,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100202,
    Quests = {
      [10020201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020201",
        SubRegionId = 0,
        nextQuestId = 10020202,
        nextQuestIds = {Success = 10020202}
      },
      [10020202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020202",
        SubRegionId = 0,
        nextQuestId = 10020203,
        nextQuestIds = {Success = 10020203}
      },
      [10020203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020203",
        SubRegionId = 0,
        nextQuestId = 10020204,
        nextQuestIds = {Success = 10020204}
      },
      [10020204] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020204",
        SubRegionId = 0,
        nextQuestId = 10020205,
        nextQuestIds = {Success = 10020205}
      },
      [10020205] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020205",
        SubRegionId = 0,
        nextQuestId = 10020206,
        nextQuestIds = {Success = 10020206}
      },
      [10020206] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020206",
        SubRegionId = 0,
        nextQuestId = 10020207,
        nextQuestIds = {Success = 10020207}
      },
      [10020207] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020207",
        SubRegionId = 0,
        nextQuestId = 10020208,
        nextQuestIds = {Success = 10020208}
      },
      [10020208] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020208",
        SubRegionId = 0,
        nextQuestId = 10020209,
        nextQuestIds = {Success = 10020209}
      },
      [10020209] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020209",
        SubRegionId = 0,
        nextQuestId = 10020210,
        nextQuestIds = {Success = 10020210}
      },
      [10020210] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020210",
        SubRegionId = 0,
        nextQuestId = 10020211,
        nextQuestIds = {Success = 10020211}
      },
      [10020211] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020211",
        SubRegionId = 0,
        nextQuestId = 10020215,
        nextQuestIds = {Success = 10020215}
      },
      [10020215] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020215",
        SubRegionId = 101702,
        SuccQuestDeliver = T.RT_3,
        nextQuestId = 10020221,
        nextQuestIds = {Success = 10020221}
      },
      [10020221] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020221",
        SubRegionId = 101107,
        nextQuestId = 10020222,
        nextQuestIds = {Success = 10020222}
      },
      [10020222] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020222",
        SubRegionId = 0,
        nextQuestId = 10020223,
        nextQuestIds = {Success = 10020223}
      },
      [10020223] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020223",
        SubRegionId = 101107,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 10020201
  },
  [100203] = {
    EndQuestId = 10020316,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100203,
    Quests = {
      [10020301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020301",
        SubRegionId = 0,
        nextQuestId = 10020302,
        nextQuestIds = {Success = 10020302}
      },
      [10020302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020302",
        SubRegionId = 0,
        nextQuestId = 10020303,
        nextQuestIds = {Success = 10020303}
      },
      [10020303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020303",
        SubRegionId = 0,
        nextQuestId = 10020304,
        nextQuestIds = {Success = 10020304}
      },
      [10020304] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020304",
        SubRegionId = 0,
        nextQuestId = 10020305,
        nextQuestIds = {Success = 10020305}
      },
      [10020305] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020305",
        SubRegionId = 101301,
        nextQuestId = 10020308,
        nextQuestIds = {Success = 10020308}
      },
      [10020308] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020305",
        SubRegionId = 101305,
        nextQuestId = 10020310,
        nextQuestIds = {Success = 10020310}
      },
      [10020310] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020310",
        SubRegionId = 0,
        nextQuestId = 10020311,
        nextQuestIds = {Success = 10020311}
      },
      [10020311] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020311",
        SubRegionId = 101303,
        nextQuestId = 10020312,
        nextQuestIds = {Success = 10020312}
      },
      [10020312] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020312",
        SubRegionId = 101304,
        nextQuestId = 10020313,
        nextQuestIds = {Success = 10020313}
      },
      [10020313] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020313",
        SubRegionId = 0,
        nextQuestId = 10020314,
        nextQuestIds = {Success = 10020314}
      },
      [10020314] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020314",
        SubRegionId = 101304,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 101103,
          IsWhite = false,
          StartIndex = 14
        },
        nextQuestId = 10020316,
        nextQuestIds = {Success = 10020316}
      },
      [10020316] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020316",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 10020301
  },
  [100204] = {
    EndQuestId = 10020412,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100204,
    Quests = {
      [10020401] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020401",
        SubRegionId = 0,
        nextQuestId = 10020402,
        nextQuestIds = {Success = 10020402}
      },
      [10020402] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020402",
        SubRegionId = 0,
        nextQuestId = 10020403,
        nextQuestIds = {Success = 10020403}
      },
      [10020403] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020403",
        SubRegionId = 0,
        nextQuestId = 10020404,
        nextQuestIds = {Success = 10020404}
      },
      [10020404] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020404",
        SubRegionId = 101101,
        nextQuestId = 10020405,
        nextQuestIds = {Success = 10020405}
      },
      [10020405] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020405",
        SubRegionId = 0,
        nextQuestId = 10020406,
        nextQuestIds = {Success = 10020406}
      },
      [10020406] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020406",
        SubRegionId = 0,
        nextQuestId = 10020407,
        nextQuestIds = {Success = 10020407}
      },
      [10020407] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020407",
        SubRegionId = 0,
        nextQuestId = 10020408,
        nextQuestIds = {Success = 10020408}
      },
      [10020408] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020408",
        SubRegionId = 0,
        nextQuestId = 10020409,
        nextQuestIds = {Success = 10020409}
      },
      [10020409] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020409",
        SubRegionId = 0,
        nextQuestId = 10020410,
        nextQuestIds = {Success = 10020410}
      },
      [10020410] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020410",
        SubRegionId = 0,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 101101,
          IsWhite = false,
          StartIndex = 8
        },
        nextQuestId = 10020412,
        nextQuestIds = {Success = 10020412}
      },
      [10020412] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020412",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 10020401
  },
  [100205] = {
    EndQuestId = 10020507,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100205,
    Quests = {
      [10020501] = {
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020501",
        TargetMode = {TargetCount = 1, TargetId = 10020301},
        nextQuestId = 10020502,
        nextQuestIds = {Success = 10020502}
      },
      [10020502] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020502",
        StartQuestDeliver = {
          DeliverType = 1,
          Id = 101103,
          IsWhite = false,
          StartIndex = 8
        },
        SubRegionId = 0,
        nextQuestId = 10020503,
        nextQuestIds = {Success = 10020503}
      },
      [10020503] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020503",
        SubRegionId = 0,
        nextQuestId = 10020504,
        nextQuestIds = {Success = 10020504}
      },
      [10020504] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020504",
        SubRegionId = 101103,
        nextQuestId = 10020505,
        nextQuestIds = {Success = 10020505}
      },
      [10020505] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020505",
        SubRegionId = 101103,
        nextQuestId = 10020506,
        nextQuestIds = {Success = 10020506}
      },
      [10020506] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020506",
        SubRegionId = 0,
        nextQuestId = 10020507,
        nextQuestIds = {Success = 10020507}
      },
      [10020507] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020507",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 10020501
  },
  [100206] = {
    EndQuestId = 10020615,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100206,
    Quests = {
      [10020602] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020603",
        SubRegionId = 0,
        nextQuestId = 10020603,
        nextQuestIds = {Success = 10020603}
      },
      [10020603] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020603",
        SubRegionId = 0,
        nextQuestId = 10020604,
        nextQuestIds = {Success = 10020604}
      },
      [10020604] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020604",
        SubRegionId = 0,
        nextQuestId = 10020605,
        nextQuestIds = {Success = 10020605}
      },
      [10020605] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020605",
        SubRegionId = 0,
        nextQuestId = 10020606,
        nextQuestIds = {Success = 10020606}
      },
      [10020606] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020606",
        SubRegionId = 0,
        nextQuestId = 10020607,
        nextQuestIds = {Success = 10020607}
      },
      [10020607] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestName_10020607",
        SubRegionId = 0,
        nextQuestId = 10020608,
        nextQuestIds = {Success = 10020608}
      },
      [10020608] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestName_10020608",
        SubRegionId = 101103,
        nextQuestId = 10020611,
        nextQuestIds = {Success = 10020611}
      },
      [10020611] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestName_10020611",
        SubRegionId = 101103,
        nextQuestId = 10020612,
        nextQuestIds = {Success = 10020612}
      },
      [10020612] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestName_10020612",
        SubRegionId = 0,
        nextQuestId = 10020613,
        nextQuestIds = {Success = 10020613}
      },
      [10020613] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestName_10020613",
        SubRegionId = 101103,
        nextQuestId = 10020615,
        nextQuestIds = {Success = 10020615}
      },
      [10020615] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestName_10020614",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      },
      [10020651] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020601",
        SubRegionId = 0,
        nextQuestId = 10020652,
        nextQuestIds = {Success = 10020652}
      },
      [10020652] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020602",
        SubRegionId = 101101,
        nextQuestId = 10020602,
        nextQuestIds = {Success = 10020602}
      }
    },
    StartQuestId = 10020651
  },
  [100207] = {
    EndQuestId = 10020709,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100207,
    Quests = {
      [10020701] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020701",
        SubRegionId = 101101,
        nextQuestId = 10020702,
        nextQuestIds = {Success = 10020702}
      },
      [10020702] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020702",
        SubRegionId = 0,
        nextQuestId = 10020703,
        nextQuestIds = {Success = 10020703}
      },
      [10020703] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020703",
        SubRegionId = 0,
        nextQuestId = 10020704,
        nextQuestIds = {Success = 10020704}
      },
      [10020704] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020704",
        SubRegionId = 0,
        nextQuestId = 10020705,
        nextQuestIds = {Success = 10020705}
      },
      [10020705] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020705",
        SubRegionId = 0,
        nextQuestId = 10020706,
        nextQuestIds = {Success = 10020706}
      },
      [10020706] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020706",
        SubRegionId = 101101,
        nextQuestId = 10020707,
        nextQuestIds = {Success = 10020707}
      },
      [10020707] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020707",
        SubRegionId = 101103,
        nextQuestId = 10020710,
        nextQuestIds = {Success = 10020710}
      },
      [10020708] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020708",
        SubRegionId = 101103,
        nextQuestId = 10020709,
        nextQuestIds = {Success = 10020709}
      },
      [10020709] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020709",
        SubRegionId = 0,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 101401,
          IsWhite = true,
          StartIndex = 1
        },
        nextQuestIds = T.RT_2
      },
      [10020710] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020706",
        SubRegionId = 101103,
        nextQuestId = 10020708,
        nextQuestIds = {Success = 10020708}
      }
    },
    StartQuestId = 10020701
  },
  [100208] = {
    EndQuestId = 10020810,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100208,
    Quests = {
      [10020801] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020801",
        SubRegionId = 0,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 101401,
          IsWhite = false,
          StartIndex = 2
        },
        nextQuestId = 10020802,
        nextQuestIds = {Success = 10020802}
      },
      [10020802] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020802",
        SubRegionId = 0,
        nextQuestId = 10020803,
        nextQuestIds = {Success = 10020803}
      },
      [10020803] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020803",
        SubRegionId = 0,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 101402,
          IsWhite = false,
          StartIndex = 2
        },
        nextQuestId = 10020804,
        nextQuestIds = {Success = 10020804}
      },
      [10020804] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020803",
        SubRegionId = 0,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 101103,
          IsWhite = false,
          StartIndex = 2
        },
        nextQuestId = 10020806,
        nextQuestIds = {Success = 10020806}
      },
      [10020806] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020804",
        SubRegionId = 0,
        nextQuestId = 10020807,
        nextQuestIds = {Success = 10020807}
      },
      [10020807] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020805",
        SubRegionId = 101103,
        nextQuestId = 10020808,
        nextQuestIds = {Success = 10020808}
      },
      [10020808] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020807",
        SubRegionId = 0,
        nextQuestId = 10020809,
        nextQuestIds = {Success = 10020809}
      },
      [10020809] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_1003plus01",
        SubRegionId = 0,
        SuccQuestDeliver = T.RT_1,
        nextQuestId = 10020810,
        nextQuestIds = {Success = 10020810}
      },
      [10020810] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10020809",
        StartQuestDeliver = T.RT_1,
        SubRegionId = 0,
        SuccQuestDeliver = T.RT_4,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 10020801
  },
  [100301] = {
    EndQuestId = 10030116,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100301,
    Quests = {
      [10030101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030101",
        SubRegionId = 210101,
        nextQuestId = 10030103,
        nextQuestIds = {Success = 10030103}
      },
      [10030103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030103",
        SubRegionId = 0,
        nextQuestId = 10030104,
        nextQuestIds = {Success = 10030104}
      },
      [10030104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030104",
        SubRegionId = 0,
        nextQuestId = 10030105,
        nextQuestIds = {Success = 10030105}
      },
      [10030105] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030105",
        SubRegionId = 0,
        nextQuestId = 10030106,
        nextQuestIds = {Success = 10030106}
      },
      [10030106] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_1003plus04",
        SubRegionId = 0,
        nextQuestId = 10030107,
        nextQuestIds = {Success = 10030107}
      },
      [10030107] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_1003plus04",
        SubRegionId = 0,
        nextQuestId = 10030198,
        nextQuestIds = {Success = 10030198}
      },
      [10030108] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030107",
        SubRegionId = 0,
        nextQuestId = 10030109,
        nextQuestIds = {Success = 10030109}
      },
      [10030109] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_1003plus05",
        SubRegionId = 0,
        nextQuestId = 10030110,
        nextQuestIds = {Success = 10030110}
      },
      [10030110] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030109",
        SubRegionId = 0,
        nextQuestId = 10030111,
        nextQuestIds = {Success = 10030111}
      },
      [10030111] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030110",
        SubRegionId = 0,
        nextQuestId = 10030112,
        nextQuestIds = {Success = 10030112}
      },
      [10030112] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030111",
        SubRegionId = 0,
        nextQuestId = 10030113,
        nextQuestIds = {Success = 10030113}
      },
      [10030113] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030112",
        SubRegionId = 0,
        nextQuestId = 10030114,
        nextQuestIds = {Success = 10030114}
      },
      [10030114] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030113",
        SubRegionId = 0,
        nextQuestId = 10030115,
        nextQuestIds = {Success = 10030115}
      },
      [10030115] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030114",
        SubRegionId = 0,
        nextQuestId = 10030116,
        nextQuestIds = {Success = 10030116}
      },
      [10030116] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_1003plus11",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      },
      [10030197] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_1003plus03",
        SubRegionId = 101101,
        nextQuestId = 10030108,
        nextQuestIds = {Success = 10030108}
      },
      [10030198] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_1003plus03",
        SubRegionId = 101101,
        nextQuestId = 10030197,
        nextQuestIds = {Success = 10030197}
      }
    },
    StartQuestId = 10030101
  },
  [100302] = {
    EndQuestId = 10030214,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100302,
    Quests = {
      [10030201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030201",
        SubRegionId = 0,
        nextQuestId = 10030202,
        nextQuestIds = {Success = 10030202}
      },
      [10030202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030202",
        SubRegionId = 0,
        nextQuestId = 10030203,
        nextQuestIds = {Success = 10030203}
      },
      [10030203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030203",
        SubRegionId = 0,
        nextQuestId = 10030205,
        nextQuestIds = {Success = 10030205}
      },
      [10030205] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030205",
        SubRegionId = 0,
        nextQuestId = 10030206,
        nextQuestIds = {Success = 10030206}
      },
      [10030206] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030206",
        SubRegionId = 101701,
        nextQuestId = 10030207,
        nextQuestIds = {Success = 10030207}
      },
      [10030207] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030207",
        SubRegionId = 0,
        nextQuestId = 10030208,
        nextQuestIds = {Success = 10030208}
      },
      [10030208] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030208",
        SubRegionId = 0,
        nextQuestId = 10030209,
        nextQuestIds = {Success = 10030209}
      },
      [10030209] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030208",
        SubRegionId = 0,
        nextQuestId = 10030214,
        nextQuestIds = {Success = 10030214}
      },
      [10030214] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030214",
        SubRegionId = 0,
        SuccQuestDeliver = T.RT_5,
        nextQuestIds = T.RT_2
      },
      [10030299] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_1003plus12",
        SubRegionId = 0,
        nextQuestId = 10030201,
        nextQuestIds = {Success = 10030201}
      }
    },
    StartQuestId = 10030299
  },
  [100303] = {
    EndQuestId = 10030301,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100303,
    Quests = {
      [10030301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030301",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      },
      [10030394] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030219",
        SubRegionId = 101108,
        nextQuestId = 10030301,
        nextQuestIds = {Success = 10030301}
      },
      [10030395] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030218",
        SubRegionId = 0,
        nextQuestId = 10030394,
        nextQuestIds = {Success = 10030394}
      },
      [10030396] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030217",
        SubRegionId = 0,
        nextQuestId = 10030395,
        nextQuestIds = {Success = 10030395}
      },
      [10030397] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030216",
        SubRegionId = 0,
        nextQuestId = 10030396,
        nextQuestIds = {Success = 10030396}
      },
      [10030398] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030215",
        SubRegionId = 101110,
        nextQuestId = 10030397,
        nextQuestIds = {Success = 10030397}
      },
      [10030399] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030215",
        SubRegionId = 101101,
        nextQuestId = 10030398,
        nextQuestIds = {Success = 10030398}
      }
    },
    StartQuestId = 10030399
  },
  [100304] = {
    EndQuestId = 10030405,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100304,
    Quests = {
      [10030401] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030401",
        SubRegionId = 101101,
        nextQuestId = 10030402,
        nextQuestIds = {Success = 10030402}
      },
      [10030402] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030402",
        SubRegionId = 0,
        nextQuestId = 10030403,
        nextQuestIds = {Success = 10030403}
      },
      [10030403] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030402",
        SubRegionId = 0,
        nextQuestId = 10030404,
        nextQuestIds = {Success = 10030404}
      },
      [10030404] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030404",
        SubRegionId = 0,
        nextQuestId = 10030405,
        nextQuestIds = {Success = 10030405}
      },
      [10030405] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_1003plus20",
        SubRegionId = 0,
        SuccQuestDeliver = T.RT_6,
        nextQuestIds = T.RT_2
      },
      [10030498] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030302",
        SubRegionId = 0,
        nextQuestId = 10030499,
        nextQuestIds = {Success = 10030499}
      },
      [10030499] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030303",
        SubRegionId = 0,
        SuccQuestDeliver = T.RT_5,
        nextQuestId = 10030401,
        nextQuestIds = {Success = 10030401}
      }
    },
    StartQuestId = 10030498
  },
  [100305] = {
    EndQuestId = 10030512,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100305,
    Quests = {
      [10030501] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030501",
        SubRegionId = 103201,
        nextQuestId = 10030502,
        nextQuestIds = {Success = 10030502}
      },
      [10030502] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030502",
        SubRegionId = 103201,
        nextQuestId = 10030503,
        nextQuestIds = {Success = 10030503}
      },
      [10030503] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030503",
        SubRegionId = 103201,
        nextQuestId = 10030504,
        nextQuestIds = {Success = 10030504}
      },
      [10030504] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030504",
        SubRegionId = 103201,
        nextQuestId = 10030505,
        nextQuestIds = {Success = 10030505}
      },
      [10030505] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030505",
        SubRegionId = 103201,
        nextQuestId = 10030506,
        nextQuestIds = {Success = 10030506}
      },
      [10030506] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030506",
        SubRegionId = 103201,
        nextQuestId = 10030507,
        nextQuestIds = {Success = 10030507}
      },
      [10030507] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030507",
        SubRegionId = 103201,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 101703,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 10030508,
        nextQuestIds = {Success = 10030508}
      },
      [10030508] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030508",
        SubRegionId = 101703,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 101103,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 10030509,
        nextQuestIds = {Success = 10030509}
      },
      [10030509] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030601",
        SubRegionId = 101103,
        nextQuestId = 10030510,
        nextQuestIds = {Success = 10030510}
      },
      [10030510] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_1003plus21",
        SubRegionId = 101101,
        SuccQuestDeliver = T.RT_7,
        nextQuestId = 10030511,
        nextQuestIds = {Success = 10030511}
      },
      [10030511] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_1003plus21",
        SubRegionId = 101901,
        nextQuestId = 10030512,
        nextQuestIds = {Success = 10030512}
      },
      [10030512] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_1003plus21",
        SubRegionId = 101901,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 10030501
  },
  [100306] = {
    EndQuestId = 10030601,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100306,
    Quests = {
      [10030601] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_1003plus21",
        SubRegionId = 101901,
        SuccQuestDeliver = T.RT_5,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 10030601
  },
  [100307] = {
    EndQuestId = 10030702,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100307,
    Quests = {
      [10030701] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030603",
        SubRegionId = 101101,
        nextQuestId = 10030702,
        nextQuestIds = {Success = 10030702}
      },
      [10030702] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_10030604",
        SubRegionId = 0,
        SuccQuestDeliver = T.RT_5,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 10030701
  },
  [100401] = {
    EndQuestId = 10040112,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100401,
    Quests = {
      [10040101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040101_01",
        SubRegionId = 101107,
        nextQuestId = 10040116,
        nextQuestIds = {Success = 10040116}
      },
      [10040103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040103_01",
        SubRegionId = 106001,
        nextQuestId = 10040104,
        nextQuestIds = {Success = 10040104}
      },
      [10040104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040105_01",
        SubRegionId = 106001,
        nextQuestId = 10040106,
        nextQuestIds = {Success = 10040106}
      },
      [10040106] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040108_01",
        SubRegionId = 106001,
        SuccQuestDeliver = T.RT_8,
        nextQuestId = 10040107,
        nextQuestIds = {Success = 10040107}
      },
      [10040107] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040109_01",
        SubRegionId = 106301,
        nextQuestId = 10040109,
        nextQuestIds = {Success = 10040109}
      },
      [10040109] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040109_01",
        SubRegionId = 106301,
        nextQuestId = 10040110,
        nextQuestIds = {Success = 10040110}
      },
      [10040110] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040109_01",
        SubRegionId = 106301,
        nextQuestId = 10040111,
        nextQuestIds = {Success = 10040111}
      },
      [10040111] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040109_01",
        SubRegionId = 106301,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 106001,
          IsWhite = false,
          StartIndex = 5
        },
        nextQuestId = 10040112,
        nextQuestIds = {Success = 10040112}
      },
      [10040112] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040109_01",
        SubRegionId = 106001,
        nextQuestIds = T.RT_2
      },
      [10040116] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040102_01",
        SubRegionId = 101101,
        nextQuestId = 10040103,
        nextQuestIds = {Success = 10040103}
      }
    },
    StartQuestId = 10040101
  },
  [100402] = {
    EndQuestId = 10040207,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100402,
    Quests = {
      [10040201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040201_01",
        SubRegionId = 106001,
        nextQuestId = 10040208,
        nextQuestIds = {Success = 10040208}
      },
      [10040202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040203_01",
        SubRegionId = 106001,
        nextQuestId = 10040209,
        nextQuestIds = {Success = 10040209}
      },
      [10040203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040205_01",
        SubRegionId = 106001,
        nextQuestId = 10040210,
        nextQuestIds = {Success = 10040210}
      },
      [10040204] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040207_01",
        SubRegionId = 106001,
        nextQuestId = 10040206,
        nextQuestIds = {Success = 10040206}
      },
      [10040205] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040210_01",
        SubRegionId = 106301,
        SuccQuestDeliver = T.RT_9,
        nextQuestId = 10040207,
        nextQuestIds = {Success = 10040207}
      },
      [10040206] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040210_01",
        SubRegionId = 106001,
        SuccQuestDeliver = T.RT_8,
        nextQuestId = 10040205,
        nextQuestIds = {Success = 10040205}
      },
      [10040207] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040210_01",
        SubRegionId = 106001,
        nextQuestIds = T.RT_2
      },
      [10040208] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040203_01",
        SubRegionId = 106001,
        nextQuestId = 10040202,
        nextQuestIds = {Success = 10040202}
      },
      [10040209] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040204_01",
        SubRegionId = 106001,
        nextQuestId = 10040214,
        nextQuestIds = {Success = 10040214}
      },
      [10040210] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040206_01",
        SubRegionId = 106001,
        nextQuestId = 10040213,
        nextQuestIds = {Success = 10040213}
      },
      [10040213] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040207_01",
        SubRegionId = 106001,
        nextQuestId = 10040204,
        nextQuestIds = {Success = 10040204}
      },
      [10040214] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040204_01",
        SubRegionId = 106001,
        nextQuestId = 10040203,
        nextQuestIds = {Success = 10040203}
      }
    },
    StartQuestId = 10040201
  },
  [100403] = {
    EndQuestId = 10040312,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100403,
    Quests = {
      [10040301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040301_01",
        SubRegionId = 106001,
        nextQuestId = 10040302,
        nextQuestIds = {Success = 10040302}
      },
      [10040302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040303_01",
        SubRegionId = 106001,
        nextQuestId = 10040303,
        nextQuestIds = {Success = 10040303}
      },
      [10040303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040303_02",
        SubRegionId = 106001,
        nextQuestId = 10040305,
        nextQuestIds = {Success = 10040305}
      },
      [10040304] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040305_01",
        SubRegionId = 106001,
        nextQuestId = 10040306,
        nextQuestIds = {Success = 10040306}
      },
      [10040305] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040305_01",
        SubRegionId = 106001,
        nextQuestId = 10040304,
        nextQuestIds = {Success = 10040304}
      },
      [10040306] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040305_01",
        SubRegionId = 106001,
        nextQuestId = 10040313,
        nextQuestIds = {Success = 10040313}
      },
      [10040307] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040307_02",
        SubRegionId = 106001,
        nextQuestId = 10040308,
        nextQuestIds = {Success = 10040308}
      },
      [10040308] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040307_01",
        SubRegionId = 106001,
        nextQuestId = 10040309,
        nextQuestIds = {Success = 10040309}
      },
      [10040309] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040308_01",
        SubRegionId = 106001,
        nextQuestId = 10040310,
        nextQuestIds = {Success = 10040310}
      },
      [10040310] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040309_01",
        SubRegionId = 106001,
        nextQuestId = 10040311,
        nextQuestIds = {Success = 10040311}
      },
      [10040311] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040311_01",
        SubRegionId = 106001,
        nextQuestId = 10040312,
        nextQuestIds = {Success = 10040312}
      },
      [10040312] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040312_01",
        SubRegionId = 106001,
        nextQuestIds = T.RT_2
      },
      [10040313] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040313_01",
        SubRegionId = 106001,
        nextQuestId = 10040307,
        nextQuestIds = {Success = 10040307}
      }
    },
    StartQuestId = 10040301
  },
  [100404] = {
    EndQuestId = 10040426,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100404,
    Quests = {
      [10040401] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040401_01",
        SubRegionId = 106001,
        SuccQuestDeliver = T.RT_10,
        nextQuestId = 10040402,
        nextQuestIds = {Success = 10040402}
      },
      [10040402] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040402_01",
        SubRegionId = 106101,
        nextQuestId = 10040403,
        nextQuestIds = {Success = 10040403}
      },
      [10040403] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040403_01",
        SubRegionId = 106101,
        nextQuestId = 10040422,
        nextQuestIds = {Success = 10040422}
      },
      [10040404] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040422_01",
        SubRegionId = 106101,
        nextQuestId = 10040423,
        nextQuestIds = {Success = 10040423}
      },
      [10040405] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040405_01",
        SubRegionId = 106101,
        nextQuestId = 10040406,
        nextQuestIds = {Success = 10040406}
      },
      [10040406] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040406_01",
        SubRegionId = 106101,
        nextQuestId = 10040424,
        nextQuestIds = {Success = 10040424}
      },
      [10040407] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040407_01",
        SubRegionId = 106101,
        nextQuestId = 10040408,
        nextQuestIds = {Success = 10040408}
      },
      [10040408] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040408_01",
        SubRegionId = 106101,
        nextQuestId = 10040409,
        nextQuestIds = {Success = 10040409}
      },
      [10040409] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040411_01",
        SubRegionId = 106101,
        nextQuestId = 10040410,
        nextQuestIds = {Success = 10040410}
      },
      [10040410] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040410_01",
        SubRegionId = 106101,
        nextQuestId = 10040411,
        nextQuestIds = {Success = 10040411}
      },
      [10040411] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040411_01",
        SubRegionId = 106101,
        nextQuestId = 10040413,
        nextQuestIds = {Success = 10040413}
      },
      [10040413] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040413_01",
        SubRegionId = 106101,
        nextQuestId = 10040414,
        nextQuestIds = {Success = 10040414}
      },
      [10040414] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040413_01",
        SubRegionId = 106101,
        nextQuestId = 10040415,
        nextQuestIds = {Success = 10040415}
      },
      [10040415] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040415_01",
        SubRegionId = 106101,
        nextQuestId = 10040416,
        nextQuestIds = {Success = 10040416}
      },
      [10040416] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040416_01",
        SubRegionId = 106101,
        nextQuestId = 10040417,
        nextQuestIds = {Success = 10040417}
      },
      [10040417] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040414_01",
        SubRegionId = 106101,
        nextQuestId = 10040418,
        nextQuestIds = {Success = 10040418}
      },
      [10040418] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040418_01",
        SubRegionId = 106101,
        nextQuestId = 10040419,
        nextQuestIds = {Success = 10040419}
      },
      [10040419] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040414_01",
        SubRegionId = 106101,
        nextQuestId = 10040420,
        nextQuestIds = {Success = 10040420}
      },
      [10040420] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040420_01",
        SubRegionId = 106101,
        nextQuestId = 10040421,
        nextQuestIds = {Success = 10040421}
      },
      [10040421] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040421_01",
        SubRegionId = 106101,
        nextQuestId = 10040428,
        nextQuestIds = {Success = 10040428}
      },
      [10040422] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040422_01",
        SubRegionId = 106101,
        nextQuestId = 10040404,
        nextQuestIds = {Success = 10040404}
      },
      [10040423] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040422_01",
        SubRegionId = 106101,
        nextQuestId = 10040405,
        nextQuestIds = {Success = 10040405}
      },
      [10040424] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040424_01",
        SubRegionId = 106101,
        nextQuestId = 10040407,
        nextQuestIds = {Success = 10040407}
      },
      [10040426] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040423_01",
        SubRegionId = 106101,
        nextQuestIds = T.RT_2
      },
      [10040427] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040423_01",
        SubRegionId = 106101,
        nextQuestId = 10040426,
        nextQuestIds = {Success = 10040426}
      },
      [10040428] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040423_01",
        SubRegionId = 106101,
        nextQuestId = 10040427,
        nextQuestIds = {Success = 10040427}
      }
    },
    StartQuestId = 10040401
  },
  [100405] = {
    EndQuestId = 10040510,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 100405,
    Quests = {
      [10040501] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040501_01",
        SubRegionId = 106101,
        nextQuestId = 10040502,
        nextQuestIds = {Success = 10040502}
      },
      [10040502] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040503_01",
        SubRegionId = 106101,
        nextQuestId = 10040503,
        nextQuestIds = {Success = 10040503}
      },
      [10040503] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040505_01",
        SubRegionId = 106101,
        nextQuestId = 10040504,
        nextQuestIds = {Success = 10040504}
      },
      [10040504] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040506_01",
        SubRegionId = 106101,
        nextQuestId = 10040514,
        nextQuestIds = {Success = 10040514}
      },
      [10040506] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040506_01",
        SubRegionId = 106101,
        nextQuestId = 10040512,
        nextQuestIds = {Success = 10040512}
      },
      [10040507] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040507_01",
        SubRegionId = 106101,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 106201,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 10040508,
        nextQuestIds = {Success = 10040508}
      },
      [10040508] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040507_01",
        SubRegionId = 106201,
        SuccQuestDeliver = T.RT_9,
        nextQuestId = 10040511,
        nextQuestIds = {Success = 10040511}
      },
      [10040509] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040507_01",
        SubRegionId = 106101,
        SuccQuestDeliver = T.RT_4,
        nextQuestId = 10040510,
        nextQuestIds = {Success = 10040510}
      },
      [10040510] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040507_01",
        SubRegionId = 210101,
        nextQuestIds = T.RT_2
      },
      [10040511] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040507_01",
        SubRegionId = 106001,
        SuccQuestDeliver = T.RT_10,
        nextQuestId = 10040509,
        nextQuestIds = {Success = 10040509}
      },
      [10040512] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040507_01",
        SubRegionId = 106101,
        nextQuestId = 10040507,
        nextQuestIds = {Success = 10040507}
      },
      [10040514] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_10040506_01",
        SubRegionId = 106101,
        nextQuestId = 10040506,
        nextQuestIds = {Success = 10040506}
      }
    },
    StartQuestId = 10040501
  },
  [110101] = {
    EndQuestId = 11010109,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110101,
    Quests = {
      [11010101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110101_2",
        SubRegionId = 100104,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 102101,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 11010104,
        nextQuestIds = {Success = 11010104}
      },
      [11010103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110101_1",
        SubRegionId = 210101,
        SuccQuestDeliver = T.RT_1,
        nextQuestId = 11010101,
        nextQuestIds = {Success = 11010101}
      },
      [11010104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110102_2",
        SubRegionId = 102101,
        nextQuestId = 11010106,
        nextQuestIds = {Success = 11010106}
      },
      [11010106] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110103_1",
        SubRegionId = 102101,
        nextQuestId = 11010107,
        nextQuestIds = {Success = 11010107}
      },
      [11010107] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110103_2",
        SubRegionId = 102101,
        nextQuestId = 11010108,
        nextQuestIds = {Success = 11010108}
      },
      [11010108] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110103_3",
        SubRegionId = 102101,
        nextQuestId = 11010109,
        nextQuestIds = {Success = 11010109}
      },
      [11010109] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110103_4",
        SubRegionId = 102101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 11010103
  },
  [110103] = {
    EndQuestId = 11010308,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110103,
    Quests = {
      [11010301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110104_1",
        SubRegionId = 102101,
        nextQuestId = 11010311,
        nextQuestIds = {Success = 11010311}
      },
      [11010303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110104_3",
        SubRegionId = 102101,
        nextQuestId = 11010312,
        nextQuestIds = {Success = 11010312}
      },
      [11010305] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110105_1",
        SubRegionId = 102101,
        nextQuestId = 11010306,
        nextQuestIds = {Success = 11010306}
      },
      [11010306] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110105_3",
        SubRegionId = 102101,
        nextQuestId = 11010309,
        nextQuestIds = {Success = 11010309}
      },
      [11010307] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110104_2",
        SubRegionId = 102101,
        nextQuestId = 11010303,
        nextQuestIds = {Success = 11010303}
      },
      [11010308] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110106_2",
        SubRegionId = 102101,
        nextQuestIds = T.RT_2
      },
      [11010309] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110106_1",
        SubRegionId = 102101,
        nextQuestId = 11010308,
        nextQuestIds = {Success = 11010308}
      },
      [11010311] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110104_1",
        SubRegionId = 102101,
        nextQuestId = 11010314,
        nextQuestIds = {Success = 11010314}
      },
      [11010312] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110104_3",
        SubRegionId = 102101,
        nextQuestId = 11010313,
        nextQuestIds = {Success = 11010313}
      },
      [11010313] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110104_3",
        SubRegionId = 102101,
        nextQuestId = 11010305,
        nextQuestIds = {Success = 11010305}
      },
      [11010314] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110104_2",
        SubRegionId = 102101,
        nextQuestId = 11010307,
        nextQuestIds = {Success = 11010307}
      }
    },
    StartQuestId = 11010301
  },
  [110105] = {
    EndQuestId = 11010516,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110105,
    Quests = {
      [11010501] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110106_3",
        SubRegionId = 102101,
        nextQuestId = 11010525,
        nextQuestIds = {Success = 11010525}
      },
      [11010502] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110107_1",
        SubRegionId = 102101,
        nextQuestId = 11010520,
        nextQuestIds = {Success = 11010520}
      },
      [11010505] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110106_5",
        SubRegionId = 102101,
        nextQuestId = 11010518,
        nextQuestIds = {Success = 11010518}
      },
      [11010507] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110108_1",
        SubRegionId = 102102,
        nextQuestId = 11010509,
        nextQuestIds = {Success = 11010509}
      },
      [11010509] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110108_3",
        SubRegionId = 102102,
        nextQuestId = 11010510,
        nextQuestIds = {Success = 11010510}
      },
      [11010510] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110108_4",
        SubRegionId = 102102,
        nextQuestId = 11010521,
        nextQuestIds = {Success = 11010521}
      },
      [11010511] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110109_1",
        SubRegionId = 102102,
        nextQuestId = 11010528,
        nextQuestIds = {Success = 11010528}
      },
      [11010512] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110109_2",
        SubRegionId = 102102,
        nextQuestId = 11010513,
        nextQuestIds = {Success = 11010513}
      },
      [11010513] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110110_1",
        SubRegionId = 102102,
        nextQuestId = 11010514,
        nextQuestIds = {Success = 11010514}
      },
      [11010514] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110110_2",
        SubRegionId = 102102,
        nextQuestId = 11010519,
        nextQuestIds = {Success = 11010519}
      },
      [11010515] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110110_3",
        SubRegionId = 102102,
        nextQuestId = 11010516,
        nextQuestIds = {Success = 11010516}
      },
      [11010516] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110110_4",
        SubRegionId = 102102,
        nextQuestIds = T.RT_2
      },
      [11010518] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110107_1",
        SubRegionId = 102101,
        nextQuestId = 11010524,
        nextQuestIds = {Success = 11010524}
      },
      [11010519] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110110_2",
        SubRegionId = 102102,
        nextQuestId = 11010515,
        nextQuestIds = {Success = 11010515}
      },
      [11010520] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110108_1",
        SubRegionId = 102101,
        nextQuestId = 11010507,
        nextQuestIds = {Success = 11010507}
      },
      [11010521] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110108_4",
        SubRegionId = 102102,
        nextQuestId = 11010522,
        nextQuestIds = {Success = 11010522}
      },
      [11010522] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110108_4",
        SubRegionId = 102102,
        nextQuestId = 11010523,
        nextQuestIds = {Success = 11010523}
      },
      [11010523] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110108_4",
        SubRegionId = 102102,
        nextQuestId = 11010526,
        nextQuestIds = {Success = 11010526}
      },
      [11010524] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110107_1",
        SubRegionId = 102101,
        nextQuestId = 11010502,
        nextQuestIds = {Success = 11010502}
      },
      [11010525] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110106_5",
        SubRegionId = 102101,
        nextQuestId = 11010505,
        nextQuestIds = {Success = 11010505}
      },
      [11010526] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110108_6",
        SubRegionId = 102102,
        nextQuestId = 11010511,
        nextQuestIds = {Success = 11010511}
      },
      [11010527] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110109_3",
        SubRegionId = 102102,
        nextQuestId = 11010529,
        nextQuestIds = {Success = 11010529}
      },
      [11010528] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110109_1",
        SubRegionId = 102102,
        nextQuestId = 11010527,
        nextQuestIds = {Success = 11010527}
      },
      [11010529] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110109_2",
        SubRegionId = 0,
        nextQuestId = 11010512,
        nextQuestIds = {Success = 11010512}
      }
    },
    StartQuestId = 11010501
  },
  [110107] = {
    EndQuestId = 11010706,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110107,
    Quests = {
      [11010702] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110110_6",
        SubRegionId = 102102,
        nextQuestId = 11010705,
        nextQuestIds = {Success = 11010705}
      },
      [11010704] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110111_1",
        SubRegionId = 102102,
        nextQuestId = 11010706,
        nextQuestIds = {Success = 11010706}
      },
      [11010705] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110110_8",
        SubRegionId = 102102,
        nextQuestId = 11010704,
        nextQuestIds = {Success = 11010704}
      },
      [11010706] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110111_3",
        SubRegionId = 102102,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 11010702
  },
  [110108] = {
    EndQuestId = 11010816,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110108,
    Quests = {
      [11010801] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110112_1",
        SubRegionId = 102103,
        nextQuestId = 11010802,
        nextQuestIds = {Success = 11010802}
      },
      [11010802] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110112_2",
        SubRegionId = 102103,
        nextQuestId = 11010804,
        nextQuestIds = {Success = 11010804}
      },
      [11010804] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110112_2",
        SubRegionId = 102103,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 102104,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 11010816,
        nextQuestIds = {Success = 11010816}
      },
      [11010808] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110111_6",
        SubRegionId = 102102,
        nextQuestId = 11010809,
        nextQuestIds = {Success = 11010809}
      },
      [11010809] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110111_6",
        SubRegionId = 102102,
        nextQuestId = 11010815,
        nextQuestIds = {Success = 11010815}
      },
      [11010810] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110111_6",
        SubRegionId = 102102,
        nextQuestId = 11010813,
        nextQuestIds = {Success = 11010813}
      },
      [11010812] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110111_7",
        SubRegionId = 102102,
        nextQuestId = 11010814,
        nextQuestIds = {Success = 11010814}
      },
      [11010813] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110111_7",
        SubRegionId = 102102,
        nextQuestId = 11010812,
        nextQuestIds = {Success = 11010812}
      },
      [11010814] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110111_7",
        SubRegionId = 102102,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 102103,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 11010801,
        nextQuestIds = {Success = 11010801}
      },
      [11010815] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110111_6",
        SubRegionId = 102102,
        nextQuestId = 11010810,
        nextQuestIds = {Success = 11010810}
      },
      [11010816] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110113_1",
        SubRegionId = 102104,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 11010808
  },
  [110109] = {
    EndQuestId = 11010909,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110109,
    Quests = {
      [11010902] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110113_2",
        SubRegionId = 102104,
        nextQuestId = 11010907,
        nextQuestIds = {Success = 11010907}
      },
      [11010903] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110113_3",
        SubRegionId = 102104,
        nextQuestId = 11010904,
        nextQuestIds = {Success = 11010904}
      },
      [11010904] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110113_4",
        SubRegionId = 102104,
        nextQuestId = 11010910,
        nextQuestIds = {Success = 11010910}
      },
      [11010905] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110113_4",
        SubRegionId = 102104,
        nextQuestId = 11010906,
        nextQuestIds = {Success = 11010906}
      },
      [11010906] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110113_4",
        SubRegionId = 102104,
        SuccQuestDeliver = T.RT_7,
        nextQuestId = 11010909,
        nextQuestIds = {Success = 11010909}
      },
      [11010907] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110113_2",
        SubRegionId = 102104,
        nextQuestId = 11010908,
        nextQuestIds = {Success = 11010908}
      },
      [11010908] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110113_2",
        SubRegionId = 102104,
        nextQuestId = 11010903,
        nextQuestIds = {Success = 11010903}
      },
      [11010909] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110113_4",
        SubRegionId = 101901,
        SuccQuestDeliver = T.RT_4,
        nextQuestIds = T.RT_2
      },
      [11010910] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110113_4",
        SubRegionId = 102104,
        nextQuestId = 11010905,
        nextQuestIds = {Success = 11010905}
      }
    },
    StartQuestId = 11010902
  },
  [110201] = {
    EndQuestId = 11020104,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110201,
    Quests = {
      [11020101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110201_01",
        SubRegionId = 210101,
        SuccQuestDeliver = T.RT_11,
        nextQuestId = 11020102,
        nextQuestIds = {Success = 11020102}
      },
      [11020102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110201_02",
        SubRegionId = 107001,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 107101,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 11020103,
        nextQuestIds = {Success = 11020103}
      },
      [11020103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110201_03",
        SubRegionId = 107101,
        nextQuestId = 11020104,
        nextQuestIds = {Success = 11020104}
      },
      [11020104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110201_04",
        SubRegionId = 107101,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 107201,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 11020101
  },
  [110202] = {
    EndQuestId = 11020202,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110202,
    Quests = {
      [11020201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110202_01",
        SubRegionId = 107201,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 107301,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 11020202,
        nextQuestIds = {Success = 11020202}
      },
      [11020202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110202_02",
        SubRegionId = 107301,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 107201,
          IsWhite = false,
          StartIndex = 3
        },
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 11020201
  },
  [110203] = {
    EndQuestId = 11020302,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110203,
    Quests = {
      [11020301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110203_01",
        SubRegionId = 107201,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 107001,
          IsWhite = false,
          StartIndex = 7
        },
        nextQuestId = 11020302,
        nextQuestIds = {Success = 11020302}
      },
      [11020302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110203_02",
        SubRegionId = 107001,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 11020301
  },
  [110211] = {
    EndQuestId = 11021101,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110211,
    Quests = {
      [11021101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110211_01",
        SubRegionId = 107001,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 11021101
  },
  [110212] = {
    EndQuestId = 11021201,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110212,
    Quests = {
      [11021201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110212_1",
        SubRegionId = 107001,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 11021201
  },
  [110213] = {
    EndQuestId = 11021302,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110213,
    Quests = {
      [11021301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110213_1",
        SubRegionId = 107001,
        nextQuestId = 11021302,
        nextQuestIds = {Success = 11021302}
      },
      [11021302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110213_2",
        SubRegionId = 107001,
        SuccQuestDeliver = T.RT_12,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 11021301
  },
  [110214] = {
    EndQuestId = 11021406,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110214,
    Quests = {
      [11021401] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110214_1",
        SubRegionId = 107001,
        nextQuestId = 11021402,
        nextQuestIds = {Success = 11021402}
      },
      [11021402] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110214_2",
        SubRegionId = 107001,
        nextQuestId = 11021403,
        nextQuestIds = {Success = 11021403}
      },
      [11021403] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_110214_8",
        SubRegionId = 0,
        nextQuestId = 11021404,
        nextQuestIds = {Distransport = 11021405, Transport = 11021404}
      },
      [11021404] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110214_8",
        SubRegionId = 0,
        SuccQuestDeliver = T.RT_12,
        nextQuestId = 11021406,
        nextQuestIds = T.RT_13
      },
      [11021405] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110214_8",
        SubRegionId = 0,
        nextQuestId = 11021406,
        nextQuestIds = T.RT_13
      },
      [11021406] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110214_8",
        SubRegionId = 107001,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 11021401
  },
  [110215] = {
    EndQuestId = 11021502,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110215,
    Quests = {
      [11021501] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110215_1",
        SubRegionId = 107001,
        nextQuestId = 11021502,
        nextQuestIds = {Success = 11021502}
      },
      [11021502] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110215_2",
        SubRegionId = 107001,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 11021501
  },
  [110220] = {
    EndQuestId = 11022002,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110220,
    Quests = {
      [11022001] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110220_0",
        SubRegionId = 107001,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 107501,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 11022002,
        nextQuestIds = {Success = 11022002}
      },
      [11022002] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110220_4",
        SubRegionId = 107501,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 11022001
  },
  [110221] = {
    EndQuestIds = {
      [11022104] = true,
      [11022105] = true
    },
    HavePreQuest = false,
    IsMultiEndQuest = true,
    QuestChainId = 110221,
    Quests = {
      [11022101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110221_01",
        SubRegionId = 107001,
        SuccQuestDeliver = T.RT_14,
        nextQuestId = 11022102,
        nextQuestIds = {Success = 11022102}
      },
      [11022102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110221_01",
        SubRegionId = 107101,
        nextQuestId = 11022103,
        nextQuestIds = {Success = 11022103}
      },
      [11022103] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_110221_01",
        SubRegionId = 0,
        nextQuestId = 11022104,
        nextQuestIds = {Distransport = 11022105, Transport = 11022104}
      },
      [11022104] = T.RT_15,
      [11022105] = T.RT_16
    },
    StartQuestId = 11022101
  },
  [110222] = {
    EndQuestIds = {
      [11022205] = true,
      [11022206] = true
    },
    HavePreQuest = false,
    IsMultiEndQuest = true,
    QuestChainId = 110222,
    Quests = {
      [11022201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110222_01",
        SubRegionId = 107201,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 107401,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 11022202,
        nextQuestIds = {Success = 11022202}
      },
      [11022202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110222_02",
        SubRegionId = 107401,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 107201,
          IsWhite = false,
          StartIndex = 2
        },
        nextQuestId = 11022203,
        nextQuestIds = {Success = 11022203}
      },
      [11022203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110222_03",
        SubRegionId = 0,
        nextQuestId = 11022204,
        nextQuestIds = {Success = 11022204}
      },
      [11022204] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_110221_01",
        SubRegionId = 0,
        nextQuestId = 11022205,
        nextQuestIds = {Distransport = 11022206, Transport = 11022205}
      },
      [11022205] = T.RT_15,
      [11022206] = T.RT_16
    },
    StartQuestId = 11022201
  },
  [110231] = {
    EndQuestId = 11023104,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110231,
    Quests = {
      [11023101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110231_0",
        SubRegionId = 107001,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 107701,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 11023102,
        nextQuestIds = {Success = 11023102}
      },
      [11023102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110231_8",
        SubRegionId = 107001,
        SuccQuestDeliver = T.RT_12,
        nextQuestId = 11023103,
        nextQuestIds = {Success = 11023103}
      },
      [11023103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110231_14",
        SubRegionId = 107001,
        SuccQuestDeliver = T.RT_14,
        nextQuestId = 11023104,
        nextQuestIds = {Success = 11023104}
      },
      [11023104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110231_18",
        SubRegionId = 107101,
        SuccQuestDeliver = T.RT_12,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 11023101
  },
  [110232] = {
    EndQuestId = 11023206,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110232,
    Quests = {
      [11023201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110232_1",
        SubRegionId = 107001,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 107601,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 11023202,
        nextQuestIds = {Success = 11023202}
      },
      [11023202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110232_4",
        SubRegionId = 107601,
        SuccQuestDeliver = T.RT_17,
        nextQuestId = 11023203,
        nextQuestIds = {Success = 11023203}
      },
      [11023203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110232_5",
        SubRegionId = 107101,
        nextQuestId = 11023204,
        nextQuestIds = {Success = 11023204}
      },
      [11023204] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110232_6",
        SubRegionId = 107101,
        nextQuestId = 11023205,
        nextQuestIds = {Success = 11023205}
      },
      [11023205] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110232_7",
        SubRegionId = 107101,
        SuccQuestDeliver = T.RT_11,
        nextQuestId = 11023206,
        nextQuestIds = {Success = 11023206}
      },
      [11023206] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110232_8",
        SubRegionId = 107001,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 11023201
  },
  [110233] = {
    EndQuestId = 11023304,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 110233,
    Quests = {
      [11023300] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110233_1",
        SubRegionId = 107001,
        nextQuestId = 11023301,
        nextQuestIds = {Success = 11023301}
      },
      [11023301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110233_1",
        SubRegionId = 107701,
        SuccQuestDeliver = T.RT_17,
        nextQuestId = 11023302,
        nextQuestIds = {Success = 11023302}
      },
      [11023302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110233_2",
        SubRegionId = 107101,
        nextQuestId = 11023303,
        nextQuestIds = {Success = 11023303}
      },
      [11023303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110233_3",
        SubRegionId = 107101,
        SuccQuestDeliver = T.RT_11,
        nextQuestId = 11023304,
        nextQuestIds = {Success = 11023304}
      },
      [11023304] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_110233_4",
        SubRegionId = 107001,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 11023300
  },
  [120001] = {
    EndQuestId = 12000104,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120001,
    Quests = {
      [12000101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120001_1",
        SubRegionId = 101107,
        nextQuestId = 12000102,
        nextQuestIds = {Success = 12000102}
      },
      [12000102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120001_2",
        SubRegionId = 101101,
        nextQuestId = 12000103,
        nextQuestIds = {Success = 12000103}
      },
      [12000103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120001_3",
        SubRegionId = 101101,
        nextQuestId = 12000104,
        nextQuestIds = {Success = 12000104}
      },
      [12000104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120001_4",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12000101
  },
  [120002] = {
    EndQuestId = 12000209,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120002,
    Quests = {
      [12000201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120002_1",
        SubRegionId = 101901,
        nextQuestId = 12000202,
        nextQuestIds = {Success = 12000202}
      },
      [12000202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120002_2",
        SubRegionId = 101901,
        nextQuestId = 12000203,
        nextQuestIds = {Success = 12000203}
      },
      [12000203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120002_3",
        SubRegionId = 101901,
        nextQuestId = 12000204,
        nextQuestIds = {Success = 12000204}
      },
      [12000204] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120002_4",
        SubRegionId = 101901,
        nextQuestId = 12000205,
        nextQuestIds = {Success = 12000205}
      },
      [12000205] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120002_5",
        SubRegionId = 101901,
        nextQuestId = 12000206,
        nextQuestIds = {Success = 12000206}
      },
      [12000206] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120002_6",
        SubRegionId = 101901,
        nextQuestId = 12000207,
        nextQuestIds = {Success = 12000207}
      },
      [12000207] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120002_7",
        SubRegionId = 101101,
        nextQuestId = 12000208,
        nextQuestIds = {Success = 12000208}
      },
      [12000208] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120002_8",
        SubRegionId = 101101,
        nextQuestId = 12000209,
        nextQuestIds = {Success = 12000209}
      },
      [12000209] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120002_9",
        SubRegionId = 101107,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12000201
  },
  [120003] = {
    EndQuestId = 12000308,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120003,
    Quests = {
      [12000301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120003_1",
        SubRegionId = 101107,
        SuccQuestDeliver = T.RT_4,
        nextQuestId = 12000302,
        nextQuestIds = {Success = 12000302}
      },
      [12000302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120003_2",
        SubRegionId = 210101,
        nextQuestId = 12000303,
        nextQuestIds = {Success = 12000303}
      },
      [12000303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120003_3",
        SubRegionId = 0,
        nextQuestId = 12000304,
        nextQuestIds = {Success = 12000304}
      },
      [12000304] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120003_4",
        SubRegionId = 0,
        nextQuestId = 12000305,
        nextQuestIds = {Success = 12000305}
      },
      [12000305] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120003_5",
        SubRegionId = 101101,
        nextQuestId = 12000306,
        nextQuestIds = {Success = 12000306}
      },
      [12000306] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120003_6",
        SubRegionId = 101101,
        nextQuestId = 12000307,
        nextQuestIds = {Success = 12000307}
      },
      [12000307] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120003_7",
        SubRegionId = 101101,
        nextQuestId = 12000308,
        nextQuestIds = {Success = 12000308}
      },
      [12000308] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120003_8",
        SubRegionId = 101101,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 104108,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12000301
  },
  [120101] = {
    EndQuestId = 12010112,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120101,
    Quests = {
      [12010101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120101_1",
        SubRegionId = 0,
        nextQuestId = 12010102,
        nextQuestIds = {Success = 12010102}
      },
      [12010102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120101_2",
        SubRegionId = 104108,
        nextQuestId = 12010103,
        nextQuestIds = {Success = 12010103}
      },
      [12010103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120101_3",
        SubRegionId = 104108,
        nextQuestId = 12010104,
        nextQuestIds = {Success = 12010104}
      },
      [12010104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120101_4",
        SubRegionId = 104108,
        nextQuestId = 12010105,
        nextQuestIds = {Success = 12010105}
      },
      [12010105] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120101_5",
        SubRegionId = 104108,
        nextQuestId = 12010106,
        nextQuestIds = {Success = 12010106}
      },
      [12010106] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120101_6",
        SubRegionId = 104108,
        nextQuestId = 12010107,
        nextQuestIds = {Success = 12010107}
      },
      [12010107] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120101_7",
        SubRegionId = 104108,
        nextQuestId = 12010108,
        nextQuestIds = {Success = 12010108}
      },
      [12010108] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120101_8",
        SubRegionId = 104108,
        nextQuestId = 12010109,
        nextQuestIds = {Success = 12010109}
      },
      [12010109] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120101_9",
        SubRegionId = 104108,
        nextQuestId = 12010110,
        nextQuestIds = {Success = 12010110}
      },
      [12010110] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120101_10",
        SubRegionId = 104108,
        nextQuestId = 12010111,
        nextQuestIds = {Success = 12010111}
      },
      [12010111] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120101_11",
        SubRegionId = 104108,
        nextQuestId = 12010112,
        nextQuestIds = {Success = 12010112}
      },
      [12010112] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120101_12",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12010101
  },
  [120102] = {
    EndQuestId = 12010214,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120102,
    Quests = {
      [12010201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120101_12",
        SubRegionId = 0,
        nextQuestId = 12010203,
        nextQuestIds = {Success = 12010203}
      },
      [12010203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120101_12",
        SubRegionId = 104110,
        nextQuestId = 12010204,
        nextQuestIds = {Success = 12010204}
      },
      [12010204] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120102_1_3",
        SubRegionId = 104110,
        nextQuestId = 12010205,
        nextQuestIds = {Success = 12010205}
      },
      [12010205] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120102_2",
        SubRegionId = 104110,
        nextQuestId = 12010206,
        nextQuestIds = {Success = 12010206}
      },
      [12010206] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120102_3",
        SubRegionId = 104110,
        nextQuestId = 12010250,
        nextQuestIds = {Success = 12010250}
      },
      [12010207] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120102_4",
        SubRegionId = 0,
        nextQuestId = 12010208,
        nextQuestIds = {Success = 12010208}
      },
      [12010208] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120102_5",
        SubRegionId = 104103,
        nextQuestId = 12010253,
        nextQuestIds = {Success = 12010253}
      },
      [12010209] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120102_6",
        SubRegionId = 104103,
        nextQuestId = 12010252,
        nextQuestIds = {Success = 12010252}
      },
      [12010210] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120102_7",
        SubRegionId = 104103,
        nextQuestId = 12010211,
        nextQuestIds = {Success = 12010211}
      },
      [12010211] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120102_9",
        SubRegionId = 104103,
        nextQuestId = 12010212,
        nextQuestIds = {Success = 12010212}
      },
      [12010212] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120102_10",
        SubRegionId = 104103,
        nextQuestId = 12010213,
        nextQuestIds = {Success = 12010213}
      },
      [12010213] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120102_11",
        SubRegionId = 104103,
        nextQuestId = 12010214,
        nextQuestIds = {Success = 12010214}
      },
      [12010214] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120102_11",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      },
      [12010250] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120102_4",
        SubRegionId = 104110,
        nextQuestId = 12010254,
        nextQuestIds = {Success = 12010254}
      },
      [12010251] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120102_7",
        SubRegionId = 104103,
        nextQuestId = 12010210,
        nextQuestIds = {Success = 12010210}
      },
      [12010252] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120102_6",
        SubRegionId = 104103,
        nextQuestId = 12010251,
        nextQuestIds = {Success = 12010251}
      },
      [12010253] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120102_5",
        SubRegionId = 104103,
        nextQuestId = 12010209,
        nextQuestIds = {Success = 12010209}
      },
      [12010254] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120102_4",
        SubRegionId = 104107,
        nextQuestId = 12010207,
        nextQuestIds = {Success = 12010207}
      }
    },
    StartQuestId = 12010201
  },
  [120103] = {
    EndQuestIds = {
      [12010317] = true,
      [12010318] = true
    },
    HavePreQuest = false,
    IsMultiEndQuest = true,
    QuestChainId = 120103,
    Quests = {
      [12010301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_1",
        SubRegionId = 104109,
        nextQuestId = 12010302,
        nextQuestIds = {Success = 12010302}
      },
      [12010302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_2",
        SubRegionId = 104109,
        nextQuestId = 12010303,
        nextQuestIds = {Success = 12010303}
      },
      [12010303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_3",
        SubRegionId = 104109,
        nextQuestId = 12010304,
        nextQuestIds = {Success = 12010304}
      },
      [12010304] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_4",
        SubRegionId = 104109,
        nextQuestId = 12010306,
        nextQuestIds = {Success = 12010306}
      },
      [12010306] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_5",
        SubRegionId = 0,
        nextQuestId = 12010307,
        nextQuestIds = {Success = 12010307}
      },
      [12010307] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_5_1",
        SubRegionId = 104109,
        nextQuestId = 12010308,
        nextQuestIds = {Success = 12010308}
      },
      [12010308] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_6",
        SubRegionId = 104109,
        nextQuestId = 12010322,
        nextQuestIds = {Success = 12010322}
      },
      [12010309] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_8",
        SubRegionId = 104105,
        nextQuestId = 12010351,
        nextQuestIds = {Success = 12010351}
      },
      [12010310] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_9",
        SubRegionId = 104105,
        nextQuestId = 12010311,
        nextQuestIds = {Success = 12010311}
      },
      [12010311] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_9",
        SubRegionId = 104105,
        nextQuestId = 12010312,
        nextQuestIds = {Success = 12010312}
      },
      [12010312] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_9",
        SubRegionId = 104105,
        nextQuestId = 12010313,
        nextQuestIds = {Success = 12010313}
      },
      [12010313] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_10",
        SubRegionId = 104107,
        nextQuestId = 12010314,
        nextQuestIds = {Success = 12010314}
      },
      [12010314] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_11_1",
        SubRegionId = 104110,
        nextQuestId = 12010320,
        nextQuestIds = {Success = 12010320}
      },
      [12010315] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_12",
        SubRegionId = 104110,
        nextQuestId = 12010316,
        nextQuestIds = {Success = 12010316}
      },
      [12010316] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_120103_13",
        SubRegionId = 104110,
        nextQuestId = 12010317,
        nextQuestIds = {
          ["扶疏"] = 12010317,
          ["虬先生"] = 12010318
        }
      },
      [12010317] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_14_1",
        SubRegionId = 104110,
        nextQuestIds = T.RT_2
      },
      [12010318] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_14_2",
        SubRegionId = 104110,
        nextQuestIds = T.RT_2
      },
      [12010320] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_11_2",
        SubRegionId = 104110,
        nextQuestId = 12010315,
        nextQuestIds = {Success = 12010315}
      },
      [12010322] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_7",
        SubRegionId = 104109,
        nextQuestId = 12010309,
        nextQuestIds = {Success = 12010309}
      },
      [12010351] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_8_1",
        SubRegionId = 104105,
        nextQuestId = 12010352,
        nextQuestIds = {Success = 12010352}
      },
      [12010352] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120103_8_5",
        SubRegionId = 104105,
        nextQuestId = 12010310,
        nextQuestIds = {Success = 12010310}
      }
    },
    StartQuestId = 12010301
  },
  [120104] = {
    EndQuestId = 12010420,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120104,
    Quests = {
      [12010401] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120104_1",
        SubRegionId = 104106,
        nextQuestId = 12010402,
        nextQuestIds = {Success = 12010402}
      },
      [12010402] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120104_2",
        SubRegionId = 104106,
        nextQuestId = 12010403,
        nextQuestIds = {Success = 12010403}
      },
      [12010403] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120104_2",
        SubRegionId = 104106,
        nextQuestId = 12010404,
        nextQuestIds = {Success = 12010404}
      },
      [12010404] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120104_4",
        SubRegionId = 104106,
        nextQuestId = 12010405,
        nextQuestIds = {Success = 12010405}
      },
      [12010405] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120104_5",
        SubRegionId = 104104,
        nextQuestId = 12010406,
        nextQuestIds = {Success = 12010406}
      },
      [12010406] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120104_6",
        SubRegionId = 104104,
        nextQuestId = 12010407,
        nextQuestIds = {Success = 12010407}
      },
      [12010407] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120104_7",
        SubRegionId = 104104,
        nextQuestId = 12010408,
        nextQuestIds = {Success = 12010408}
      },
      [12010408] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120104_8",
        SubRegionId = 104104,
        nextQuestId = 12010409,
        nextQuestIds = {Success = 12010409}
      },
      [12010409] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120104_9",
        SubRegionId = 104104,
        nextQuestId = 12010411,
        nextQuestIds = {Success = 12010411}
      },
      [12010411] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120104_11",
        SubRegionId = 104104,
        nextQuestId = 12010412,
        nextQuestIds = {Success = 12010412}
      },
      [12010412] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120104_12",
        SubRegionId = 104104,
        nextQuestId = 12010413,
        nextQuestIds = {Success = 12010413}
      },
      [12010413] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120104_13",
        SubRegionId = 104104,
        nextQuestId = 12010414,
        nextQuestIds = {Success = 12010414}
      },
      [12010414] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120104_14",
        SubRegionId = 104104,
        nextQuestId = 12010415,
        nextQuestIds = {Success = 12010415}
      },
      [12010415] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120104_15",
        SubRegionId = 104104,
        SuccQuestDeliver = T.RT_18,
        nextQuestId = 12010416,
        nextQuestIds = {Success = 12010416}
      },
      [12010416] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_Nai01_01_01",
        SubRegionId = 0,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 104401,
          IsWhite = true,
          StartIndex = 1
        },
        nextQuestId = 12010417,
        nextQuestIds = {Success = 12010417}
      },
      [12010417] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_Nai02_01_01",
        SubRegionId = 0,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 105001,
          IsWhite = true,
          StartIndex = 1
        },
        nextQuestId = 12010418,
        nextQuestIds = {Success = 12010418}
      },
      [12010418] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_Nai03_01_01",
        SubRegionId = 0,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 104104,
          IsWhite = true,
          StartIndex = 1
        },
        nextQuestId = 12010419,
        nextQuestIds = {Success = 12010419}
      },
      [12010419] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120104_17",
        SubRegionId = 0,
        nextQuestId = 12010420,
        nextQuestIds = {Success = 12010420}
      },
      [12010420] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120104_17",
        SubRegionId = 104104,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12010401
  },
  [120105] = {
    EndQuestId = 12010516,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120105,
    Quests = {
      [12010501] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120105_1",
        SubRegionId = 0,
        nextQuestId = 12010502,
        nextQuestIds = {Success = 12010502}
      },
      [12010502] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120105_2",
        SubRegionId = 104109,
        nextQuestId = 12010503,
        nextQuestIds = {Success = 12010503}
      },
      [12010503] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120105_2",
        SubRegionId = 104102,
        nextQuestId = 12010504,
        nextQuestIds = {Success = 12010504}
      },
      [12010504] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120105_3",
        SubRegionId = 104102,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 104201,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 12010517,
        nextQuestIds = {Success = 12010517}
      },
      [12010513] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120105_14",
        SubRegionId = 104102,
        nextQuestId = 12010514,
        nextQuestIds = {Success = 12010514}
      },
      [12010514] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120105_14",
        SubRegionId = 104102,
        nextQuestId = 12010515,
        nextQuestIds = {Success = 12010515}
      },
      [12010515] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120105_15",
        SubRegionId = 104102,
        nextQuestId = 12010516,
        nextQuestIds = {Success = 12010516}
      },
      [12010516] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120105_16",
        SubRegionId = 104102,
        nextQuestIds = T.RT_2
      },
      [12010517] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120105_20",
        SubRegionId = 0,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 104601,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 12010518,
        nextQuestIds = {Success = 12010518}
      },
      [12010518] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120105_20",
        SubRegionId = 0,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 104701,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 12010519,
        nextQuestIds = {Success = 12010519}
      },
      [12010519] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120105_20",
        SubRegionId = 0,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 104102,
          IsWhite = true,
          StartIndex = 1
        },
        nextQuestId = 12010513,
        nextQuestIds = {Success = 12010513}
      }
    },
    StartQuestId = 12010501
  },
  [120106] = {
    EndQuestId = 12010608,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120106,
    Quests = {
      [12010601] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120106_1",
        SubRegionId = 104110,
        nextQuestId = 12010602,
        nextQuestIds = {Success = 12010602}
      },
      [12010602] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120106_2",
        SubRegionId = 104105,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 105701,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 12010603,
        nextQuestIds = {Success = 12010603}
      },
      [12010603] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120106_2",
        SubRegionId = 105701,
        nextQuestId = 12010604,
        nextQuestIds = {Success = 12010604}
      },
      [12010604] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120106_3",
        SubRegionId = 105701,
        nextQuestId = 12010605,
        nextQuestIds = {Success = 12010605}
      },
      [12010605] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120106_3",
        SubRegionId = 105701,
        nextQuestId = 12010606,
        nextQuestIds = {Success = 12010606}
      },
      [12010606] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120106_6",
        SubRegionId = 105701,
        nextQuestId = 12010607,
        nextQuestIds = {Success = 12010607}
      },
      [12010607] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120106_7",
        SubRegionId = 105701,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 104105,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 12010608,
        nextQuestIds = {Success = 12010608}
      },
      [12010608] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120106_8",
        SubRegionId = 104105,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12010601
  },
  [120111] = {
    EndQuestId = 12011109,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120111,
    Quests = {
      [12011101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120111_0",
        SubRegionId = 101105,
        nextQuestId = 12011102,
        nextQuestIds = {Success = 12011102}
      },
      [12011102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120111_2",
        SubRegionId = 101101,
        nextQuestId = 12011103,
        nextQuestIds = {Success = 12011103}
      },
      [12011103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120111_3",
        SubRegionId = 101101,
        nextQuestId = 12011105,
        nextQuestIds = {Success = 12011105}
      },
      [12011105] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120111_5",
        SubRegionId = 101101,
        nextQuestId = 12011106,
        nextQuestIds = {Success = 12011106}
      },
      [12011106] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_120111_6",
        SubRegionId = 101101,
        nextQuestId = 12011107,
        nextQuestIds = {
          ["完成副本"] = 12011107,
          ["未完成副本"] = 12011110
        }
      },
      [12011107] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120111_7",
        SubRegionId = 101101,
        nextQuestId = 12011108,
        nextQuestIds = {Success = 12011108}
      },
      [12011108] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120111_8",
        SubRegionId = 101101,
        nextQuestId = 12011109,
        nextQuestIds = {Success = 12011109}
      },
      [12011109] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120111_9",
        SubRegionId = 101105,
        nextQuestIds = T.RT_2
      },
      [12011110] = {
        IsMultiQuest = false,
        QuestDeatil = "Content_120111_6",
        TargetMode = {TargetCount = 1, TargetId = 70151},
        nextQuestId = 12011107,
        nextQuestIds = {Success = 12011107}
      },
      [12011150] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120111_0",
        SubRegionId = 101105,
        nextQuestId = 12011101,
        nextQuestIds = {Success = 12011101}
      }
    },
    StartQuestId = 12011150
  },
  [120112] = {
    EndQuestId = 12011207,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120112,
    Quests = {
      [12011201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120112_0",
        SubRegionId = 101105,
        nextQuestId = 12011202,
        nextQuestIds = {Success = 12011202}
      },
      [12011202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120112_2",
        SubRegionId = 101101,
        nextQuestId = 12011203,
        nextQuestIds = {Success = 12011203}
      },
      [12011203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120112_3",
        SubRegionId = 101101,
        nextQuestId = 12011204,
        nextQuestIds = {Success = 12011204}
      },
      [12011204] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_120112_4",
        SubRegionId = 101101,
        nextQuestId = 12011205,
        nextQuestIds = {
          ["完成副本"] = 12011205,
          ["未完成副本"] = 12011210
        }
      },
      [12011205] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120112_5",
        SubRegionId = 101101,
        nextQuestId = 12011206,
        nextQuestIds = {Success = 12011206}
      },
      [12011206] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120112_6",
        SubRegionId = 101101,
        nextQuestId = 12011207,
        nextQuestIds = {Success = 12011207}
      },
      [12011207] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120112_7",
        SubRegionId = 101105,
        nextQuestIds = T.RT_2
      },
      [12011210] = {
        IsMultiQuest = false,
        QuestDeatil = "Content_120112_4",
        TargetMode = {TargetCount = 1, TargetId = 70152},
        nextQuestId = 12011205,
        nextQuestIds = {Success = 12011205}
      },
      [12011250] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120112_0",
        SubRegionId = 101105,
        nextQuestId = 12011201,
        nextQuestIds = {Success = 12011201}
      }
    },
    StartQuestId = 12011250
  },
  [120113] = {
    EndQuestId = 12011308,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120113,
    Quests = {
      [12011301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120113_0",
        SubRegionId = 101105,
        nextQuestId = 12011302,
        nextQuestIds = {Success = 12011302}
      },
      [12011302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120113_2",
        SubRegionId = 101101,
        nextQuestId = 12011303,
        nextQuestIds = {Success = 12011303}
      },
      [12011303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120113_3",
        SubRegionId = 101101,
        SuccQuestDeliver = T.RT_19,
        nextQuestId = 12011305,
        nextQuestIds = {Success = 12011305}
      },
      [12011305] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120113_5",
        SubRegionId = 101105,
        nextQuestId = 12011306,
        nextQuestIds = {Success = 12011306}
      },
      [12011306] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_120113_5",
        SubRegionId = 101105,
        nextQuestId = 12011308,
        nextQuestIds = {
          ["完成副本"] = 12011308,
          ["未完成副本"] = 12011307
        }
      },
      [12011307] = {
        IsMultiQuest = false,
        QuestDeatil = "Content_120113_5",
        TargetMode = {TargetCount = 1, TargetId = 70153},
        nextQuestId = 12011308,
        nextQuestIds = {Success = 12011308}
      },
      [12011308] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120113_5",
        SubRegionId = 101105,
        nextQuestIds = T.RT_2
      },
      [12011350] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120113_0",
        SubRegionId = 101105,
        nextQuestId = 12011301,
        nextQuestIds = {Success = 12011301}
      }
    },
    StartQuestId = 12011350
  },
  [120114] = {
    EndQuestId = 12011414,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120114,
    Quests = {
      [12011401] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120114_0",
        SubRegionId = 101105,
        nextQuestId = 12011403,
        nextQuestIds = {Success = 12011403}
      },
      [12011403] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120114_3",
        SubRegionId = 101101,
        SuccQuestDeliver = T.RT_19,
        nextQuestId = 12011404,
        nextQuestIds = {Success = 12011404}
      },
      [12011404] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120114_4",
        SubRegionId = 101105,
        SuccQuestDeliver = T.RT_20,
        nextQuestId = 12011405,
        nextQuestIds = {Success = 12011405}
      },
      [12011405] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120114_5",
        SubRegionId = 101101,
        nextQuestId = 12011406,
        nextQuestIds = {Success = 12011406}
      },
      [12011406] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120114_6",
        SubRegionId = 101103,
        nextQuestId = 12011407,
        nextQuestIds = {Success = 12011407}
      },
      [12011407] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120114_7",
        SubRegionId = 101103,
        nextQuestId = 12011408,
        nextQuestIds = {Success = 12011408}
      },
      [12011408] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120114_9",
        SubRegionId = 101103,
        nextQuestId = 12011409,
        nextQuestIds = {Success = 12011409}
      },
      [12011409] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120114_10_1",
        SubRegionId = 101103,
        nextQuestId = 12011410,
        nextQuestIds = {Success = 12011410}
      },
      [12011410] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120114_10_2",
        SubRegionId = 101101,
        nextQuestId = 12011411,
        nextQuestIds = {Success = 12011411}
      },
      [12011411] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120114_11",
        SubRegionId = 101105,
        SuccQuestDeliver = T.RT_20,
        nextQuestId = 12011415,
        nextQuestIds = {Success = 12011415}
      },
      [12011412] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120114_12",
        SubRegionId = 101105,
        nextQuestId = 12011413,
        nextQuestIds = {Success = 12011413}
      },
      [12011413] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_120114_13",
        SubRegionId = 101105,
        nextQuestId = 12011414,
        nextQuestIds = {
          ["完成副本"] = 12011414,
          ["未完成副本"] = 12011420
        }
      },
      [12011414] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120114_13",
        SubRegionId = 101105,
        nextQuestIds = T.RT_2
      },
      [12011415] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120114_11",
        SubRegionId = 101101,
        SuccQuestDeliver = T.RT_19,
        nextQuestId = 12011412,
        nextQuestIds = {Success = 12011412}
      },
      [12011420] = {
        IsMultiQuest = false,
        QuestDeatil = "Content_120114_13",
        TargetMode = {TargetCount = 1, TargetId = 70154},
        nextQuestId = 12011414,
        nextQuestIds = {Success = 12011414}
      },
      [12011450] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120114_0",
        SubRegionId = 101105,
        nextQuestId = 12011401,
        nextQuestIds = {Success = 12011401}
      }
    },
    StartQuestId = 12011450
  },
  [120201] = {
    EndQuestId = 12020112,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120201,
    Quests = {
      [12020101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120201_1",
        SubRegionId = 105602,
        SuccQuestDeliver = T.RT_21,
        nextQuestId = 12020102,
        nextQuestIds = {Success = 12020102}
      },
      [12020102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120201_2",
        SubRegionId = 104501,
        nextQuestId = 12020103,
        nextQuestIds = {Success = 12020103}
      },
      [12020103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120201_3",
        SubRegionId = 104501,
        nextQuestId = 12020104,
        nextQuestIds = {Success = 12020104}
      },
      [12020104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120201_4",
        SubRegionId = 104501,
        nextQuestId = 12020105,
        nextQuestIds = {Success = 12020105}
      },
      [12020105] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120201_5",
        SubRegionId = 104501,
        nextQuestId = 12020106,
        nextQuestIds = {Success = 12020106}
      },
      [12020106] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120201_6",
        SubRegionId = 104501,
        nextQuestId = 12020107,
        nextQuestIds = {Success = 12020107}
      },
      [12020107] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120201_7",
        SubRegionId = 104503,
        nextQuestId = 12020108,
        nextQuestIds = {Success = 12020108}
      },
      [12020108] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120201_8",
        SubRegionId = 104502,
        nextQuestId = 12020122,
        nextQuestIds = {Success = 12020122}
      },
      [12020109] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120201_9",
        SubRegionId = 104503,
        nextQuestId = 12020125,
        nextQuestIds = {Success = 12020125}
      },
      [12020110] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120201_10",
        SubRegionId = 104503,
        nextQuestId = 12020111,
        nextQuestIds = {Success = 12020111}
      },
      [12020111] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120201_11",
        SubRegionId = 104503,
        nextQuestId = 12020112,
        nextQuestIds = {Success = 12020112}
      },
      [12020112] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120201_12",
        SubRegionId = 104503,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 104505,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestIds = T.RT_2
      },
      [12020122] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120201_22",
        SubRegionId = 104502,
        nextQuestId = 12020109,
        nextQuestIds = {Success = 12020109}
      },
      [12020123] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120201_23",
        SubRegionId = 104503,
        nextQuestId = 12020124,
        nextQuestIds = {Success = 12020124}
      },
      [12020124] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120201_24",
        SubRegionId = 104503,
        nextQuestId = 12020110,
        nextQuestIds = {Success = 12020110}
      },
      [12020125] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120201_9",
        SubRegionId = 104503,
        nextQuestId = 12020123,
        nextQuestIds = {Success = 12020123}
      }
    },
    StartQuestId = 12020101
  },
  [120202] = {
    EndQuestId = 12020212,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120202,
    Quests = {
      [12020201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120202_1",
        SubRegionId = 104505,
        nextQuestId = 12020202,
        nextQuestIds = {Success = 12020202}
      },
      [12020202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120202_2",
        SubRegionId = 104503,
        nextQuestId = 12020203,
        nextQuestIds = {Success = 12020203}
      },
      [12020203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120202_3",
        SubRegionId = 104503,
        nextQuestId = 12020204,
        nextQuestIds = {Success = 12020204}
      },
      [12020204] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120202_4",
        SubRegionId = 104503,
        nextQuestId = 12020214,
        nextQuestIds = {Success = 12020214}
      },
      [12020205] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120202_5",
        SubRegionId = 105101,
        nextQuestId = 12020206,
        nextQuestIds = {Success = 12020206}
      },
      [12020206] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120202_6",
        SubRegionId = 105101,
        nextQuestId = 12020207,
        nextQuestIds = {Success = 12020207}
      },
      [12020207] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120202_7",
        SubRegionId = 105101,
        nextQuestId = 12020213,
        nextQuestIds = {Success = 12020213}
      },
      [12020208] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120202_8",
        SubRegionId = 105101,
        SuccQuestDeliver = T.RT_22,
        nextQuestId = 12020210,
        nextQuestIds = {Success = 12020210}
      },
      [12020210] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120202_10",
        SubRegionId = 104506,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 104503,
          IsWhite = false,
          StartIndex = 2
        },
        nextQuestId = 12020211,
        nextQuestIds = {Success = 12020211}
      },
      [12020211] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120202_11",
        SubRegionId = 104503,
        nextQuestId = 12020212,
        nextQuestIds = {Success = 12020212}
      },
      [12020212] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120202_12",
        SubRegionId = 104503,
        SuccQuestDeliver = T.RT_23,
        nextQuestIds = T.RT_2
      },
      [12020213] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120202_13",
        SubRegionId = 105101,
        nextQuestId = 12020208,
        nextQuestIds = {Success = 12020208}
      },
      [12020214] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120202_14",
        SubRegionId = 104503,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 105101,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 12020205,
        nextQuestIds = {Success = 12020205}
      }
    },
    StartQuestId = 12020201
  },
  [120203] = {
    EndQuestId = 12020321,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120203,
    Quests = {
      [12020301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_1",
        SubRegionId = 105501,
        nextQuestId = 12020302,
        nextQuestIds = {Success = 12020302}
      },
      [12020302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_2",
        SubRegionId = 105501,
        nextQuestId = 12020303,
        nextQuestIds = {Success = 12020303}
      },
      [12020303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_3",
        SubRegionId = 105501,
        nextQuestId = 12020304,
        nextQuestIds = {Success = 12020304}
      },
      [12020304] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_4",
        SubRegionId = 105501,
        SuccQuestDeliver = T.RT_24,
        nextQuestId = 12020305,
        nextQuestIds = {Success = 12020305}
      },
      [12020305] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_5",
        SubRegionId = 105601,
        SuccQuestDeliver = T.RT_23,
        nextQuestId = 12020306,
        nextQuestIds = {Success = 12020306}
      },
      [12020306] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_6",
        SubRegionId = 105501,
        nextQuestId = 12020307,
        nextQuestIds = {Success = 12020307}
      },
      [12020307] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_7",
        SubRegionId = 104505,
        nextQuestId = 12020308,
        nextQuestIds = {Success = 12020308}
      },
      [12020308] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_8",
        SubRegionId = 104505,
        nextQuestId = 12020323,
        nextQuestIds = {Success = 12020323}
      },
      [12020309] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_9",
        SubRegionId = 104505,
        SuccQuestDeliver = T.RT_25,
        nextQuestId = 12020310,
        nextQuestIds = {Success = 12020310}
      },
      [12020310] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_10",
        SubRegionId = 105201,
        nextQuestId = 12020311,
        nextQuestIds = {Success = 12020311}
      },
      [12020311] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_11",
        SubRegionId = 105201,
        nextQuestId = 12020312,
        nextQuestIds = {Success = 12020312}
      },
      [12020312] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_12",
        SubRegionId = 105201,
        nextQuestId = 12020313,
        nextQuestIds = {Success = 12020313}
      },
      [12020313] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_13",
        SubRegionId = 105201,
        nextQuestId = 12020314,
        nextQuestIds = {Success = 12020314}
      },
      [12020314] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_14",
        SubRegionId = 105201,
        nextQuestId = 12020315,
        nextQuestIds = {Success = 12020315}
      },
      [12020315] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_15",
        SubRegionId = 105201,
        nextQuestId = 12020316,
        nextQuestIds = {Success = 12020316}
      },
      [12020316] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_16",
        SubRegionId = 105201,
        nextQuestId = 12020317,
        nextQuestIds = {Success = 12020317}
      },
      [12020317] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_17",
        SubRegionId = 105201,
        nextQuestId = 12020318,
        nextQuestIds = {Success = 12020318}
      },
      [12020318] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_18",
        SubRegionId = 105201,
        nextQuestId = 12020319,
        nextQuestIds = {Success = 12020319}
      },
      [12020319] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_19",
        SubRegionId = 105201,
        nextQuestId = 12020320,
        nextQuestIds = {Success = 12020320}
      },
      [12020320] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_20",
        SubRegionId = 105201,
        nextQuestId = 12020321,
        nextQuestIds = {Success = 12020321}
      },
      [12020321] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_21",
        SubRegionId = 105201,
        nextQuestIds = T.RT_2
      },
      [12020322] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_22",
        SubRegionId = 104505,
        nextQuestId = 12020309,
        nextQuestIds = {Success = 12020309}
      },
      [12020323] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120203_23",
        SubRegionId = 104505,
        nextQuestId = 12020322,
        nextQuestIds = {Success = 12020322}
      }
    },
    StartQuestId = 12020301
  },
  [120204] = {
    EndQuestId = 12020414,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120204,
    Quests = {
      [12020401] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120204_1",
        SubRegionId = 105201,
        nextQuestId = 12020402,
        nextQuestIds = {Success = 12020402}
      },
      [12020402] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120204_2",
        SubRegionId = 105201,
        nextQuestId = 12020403,
        nextQuestIds = {Success = 12020403}
      },
      [12020403] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120204_3",
        SubRegionId = 105201,
        nextQuestId = 12020404,
        nextQuestIds = {Success = 12020404}
      },
      [12020404] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120204_4",
        SubRegionId = 105201,
        nextQuestId = 12020405,
        nextQuestIds = {Success = 12020405}
      },
      [12020405] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120204_5",
        SubRegionId = 105201,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 104801,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 12020406,
        nextQuestIds = {Success = 12020406}
      },
      [12020406] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120204_6",
        SubRegionId = 104801,
        nextQuestId = 12020407,
        nextQuestIds = {Success = 12020407}
      },
      [12020407] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120204_7",
        SubRegionId = 104801,
        SuccQuestDeliver = T.RT_25,
        nextQuestId = 12020409,
        nextQuestIds = {Success = 12020409}
      },
      [12020409] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120204_9",
        SubRegionId = 105201,
        nextQuestId = 12020410,
        nextQuestIds = {Success = 12020410}
      },
      [12020410] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120204_10",
        SubRegionId = 105201,
        nextQuestId = 12020411,
        nextQuestIds = {Success = 12020411}
      },
      [12020411] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120204_11",
        SubRegionId = 105201,
        nextQuestId = 12020412,
        nextQuestIds = {Success = 12020412}
      },
      [12020412] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120204_12",
        SubRegionId = 105201,
        SuccQuestDeliver = T.RT_24,
        nextQuestId = 12020413,
        nextQuestIds = {Success = 12020413}
      },
      [12020413] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120204_13",
        SubRegionId = 105601,
        SuccQuestDeliver = T.RT_22,
        nextQuestId = 12020414,
        nextQuestIds = {Success = 12020414}
      },
      [12020414] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120204_14",
        SubRegionId = 104506,
        SuccQuestDeliver = T.RT_25,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12020401
  },
  [120205] = {
    EndQuestId = 12020517,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120205,
    Quests = {
      [12020501] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120205_1",
        SubRegionId = 105201,
        nextQuestId = 12020502,
        nextQuestIds = {Success = 12020502}
      },
      [12020502] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120205_2",
        SubRegionId = 105201,
        nextQuestId = 12020503,
        nextQuestIds = {Success = 12020503}
      },
      [12020503] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120205_3",
        SubRegionId = 105201,
        nextQuestId = 12020505,
        nextQuestIds = {Success = 12020505}
      },
      [12020505] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120205_5",
        SubRegionId = 105201,
        nextQuestId = 12020506,
        nextQuestIds = {Success = 12020506}
      },
      [12020506] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120205_6",
        SubRegionId = 105201,
        SuccQuestDeliver = T.RT_26,
        nextQuestId = 12020507,
        nextQuestIds = {Success = 12020507}
      },
      [12020507] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120205_7",
        SubRegionId = 104504,
        nextQuestId = 12020508,
        nextQuestIds = {Success = 12020508}
      },
      [12020508] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120205_8",
        SubRegionId = 104504,
        nextQuestId = 12020509,
        nextQuestIds = {Success = 12020509}
      },
      [12020509] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120205_9",
        SubRegionId = 104504,
        nextQuestId = 12020510,
        nextQuestIds = {Success = 12020510}
      },
      [12020510] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120205_10",
        SubRegionId = 104504,
        nextQuestId = 12020511,
        nextQuestIds = {Success = 12020511}
      },
      [12020511] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120205_11",
        SubRegionId = 104504,
        SuccQuestDeliver = T.RT_24,
        nextQuestId = 12020512,
        nextQuestIds = {Success = 12020512}
      },
      [12020512] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120205_12",
        SubRegionId = 105601,
        SuccQuestDeliver = T.RT_27,
        nextQuestId = 12020513,
        nextQuestIds = {Success = 12020513}
      },
      [12020513] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120205_13",
        SubRegionId = 105301,
        nextQuestId = 12020516,
        nextQuestIds = {Success = 12020516}
      },
      [12020516] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120205_16",
        SubRegionId = 105301,
        SuccQuestDeliver = T.RT_28,
        nextQuestId = 12020517,
        nextQuestIds = {Success = 12020517}
      },
      [12020517] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120205_17",
        SubRegionId = 104503,
        SuccQuestDeliver = T.RT_26,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12020501
  },
  [120206] = {
    EndQuestId = 12020627,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120206,
    Quests = {
      [12020601] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_1",
        SubRegionId = 104504,
        SuccQuestDeliver = T.RT_21,
        nextQuestId = 12020602,
        nextQuestIds = {Success = 12020602}
      },
      [12020602] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_2",
        SubRegionId = 104501,
        nextQuestId = 12020603,
        nextQuestIds = {Success = 12020603}
      },
      [12020603] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_3",
        SubRegionId = 104501,
        nextQuestId = 12020605,
        nextQuestIds = {Success = 12020605}
      },
      [12020605] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_5",
        SubRegionId = 104501,
        nextQuestId = 12020606,
        nextQuestIds = {Success = 12020606}
      },
      [12020606] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_6",
        SubRegionId = 104503,
        nextQuestId = 12020607,
        nextQuestIds = {Success = 12020607}
      },
      [12020607] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_7",
        SubRegionId = 104503,
        nextQuestId = 12020608,
        nextQuestIds = {Success = 12020608}
      },
      [12020608] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_8",
        SubRegionId = 104503,
        nextQuestId = 12020610,
        nextQuestIds = {Success = 12020610}
      },
      [12020610] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_10",
        SubRegionId = 104503,
        nextQuestId = 12020611,
        nextQuestIds = {Success = 12020611}
      },
      [12020611] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_11",
        SubRegionId = 104503,
        SuccQuestDeliver = T.RT_22,
        nextQuestId = 12020612,
        nextQuestIds = {Success = 12020612}
      },
      [12020612] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_12",
        SubRegionId = 104506,
        SuccQuestDeliver = T.RT_27,
        nextQuestId = 12020613,
        nextQuestIds = {Success = 12020613}
      },
      [12020613] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_13",
        SubRegionId = 105301,
        nextQuestId = 12020614,
        nextQuestIds = {Success = 12020614}
      },
      [12020614] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_14",
        SubRegionId = 105301,
        nextQuestId = 12020615,
        nextQuestIds = {Success = 12020615}
      },
      [12020615] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_15",
        SubRegionId = 105301,
        SuccQuestDeliver = T.RT_28,
        nextQuestId = 12020617,
        nextQuestIds = {Success = 12020617}
      },
      [12020617] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_17",
        SubRegionId = 104503,
        SuccQuestDeliver = T.RT_27,
        nextQuestId = 12020619,
        nextQuestIds = {Success = 12020619}
      },
      [12020619] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_19",
        SubRegionId = 105301,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 105401,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 12020620,
        nextQuestIds = {Success = 12020620}
      },
      [12020620] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_20",
        SubRegionId = 105401,
        nextQuestId = 12020622,
        nextQuestIds = {Success = 12020622}
      },
      [12020622] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_22",
        SubRegionId = 105401,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 104506,
          IsWhite = true,
          StartIndex = 1
        },
        nextQuestId = 12020623,
        nextQuestIds = {Success = 12020623}
      },
      [12020623] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_23",
        SubRegionId = 104506,
        nextQuestId = 12020624,
        nextQuestIds = {Success = 12020624}
      },
      [12020624] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_24",
        SubRegionId = 104506,
        nextQuestId = 12020625,
        nextQuestIds = {Success = 12020625}
      },
      [12020625] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_25",
        SubRegionId = 104506,
        nextQuestId = 12020626,
        nextQuestIds = {Success = 12020626}
      },
      [12020626] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_26",
        SubRegionId = 104506,
        SuccQuestDeliver = T.RT_26,
        nextQuestId = 12020627,
        nextQuestIds = {Success = 12020627}
      },
      [12020627] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120206_27",
        SubRegionId = 104504,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12020601
  },
  [120301] = {
    EndQuestId = 12030105,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120301,
    Quests = {
      [12030101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120301_1",
        SubRegionId = 104501,
        nextQuestId = 12030102,
        nextQuestIds = {Success = 12030102}
      },
      [12030102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120301_2",
        SubRegionId = 104501,
        nextQuestId = 12030103,
        nextQuestIds = {Success = 12030103}
      },
      [12030103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120301_3",
        SubRegionId = 104501,
        nextQuestId = 12030104,
        nextQuestIds = {Success = 12030104}
      },
      [12030104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120301_4",
        SubRegionId = 104501,
        nextQuestId = 12030105,
        nextQuestIds = {Success = 12030105}
      },
      [12030105] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120301_5",
        SubRegionId = 104501,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12030101
  },
  [120302] = {
    EndQuestId = 12030205,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120302,
    Quests = {
      [12030201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120302_1",
        SubRegionId = 104503,
        nextQuestId = 12030202,
        nextQuestIds = {Success = 12030202}
      },
      [12030202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120302_2",
        SubRegionId = 104503,
        nextQuestId = 12030203,
        nextQuestIds = {Success = 12030203}
      },
      [12030203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120302_3",
        SubRegionId = 104501,
        nextQuestId = 12030204,
        nextQuestIds = {Success = 12030204}
      },
      [12030204] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120302_4",
        SubRegionId = 104501,
        nextQuestId = 12030205,
        nextQuestIds = {Success = 12030205}
      },
      [12030205] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120302_5",
        SubRegionId = 104501,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12030201
  },
  [120303] = {
    EndQuestId = 12030304,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120303,
    Quests = {
      [12030301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120303_1",
        SubRegionId = 104503,
        nextQuestId = 12030302,
        nextQuestIds = {Success = 12030302}
      },
      [12030302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120303_2",
        SubRegionId = 104503,
        nextQuestId = 12030303,
        nextQuestIds = {Success = 12030303}
      },
      [12030303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120303_3",
        SubRegionId = 104504,
        nextQuestId = 12030304,
        nextQuestIds = {Success = 12030304}
      },
      [12030304] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120303_4",
        SubRegionId = 104504,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12030301
  },
  [120304] = {
    EndQuestId = 12030403,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120304,
    Quests = {
      [12030401] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120304_1",
        SubRegionId = 104503,
        nextQuestId = 12030402,
        nextQuestIds = {Success = 12030402}
      },
      [12030402] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120304_2",
        SubRegionId = 104503,
        nextQuestId = 12030403,
        nextQuestIds = {Success = 12030403}
      },
      [12030403] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120304_3",
        SubRegionId = 104503,
        SuccQuestDeliver = T.RT_25,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12030401
  },
  [120305] = {
    EndQuestId = 12030504,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120305,
    Quests = {
      [12030502] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120305_2",
        SubRegionId = 105201,
        nextQuestId = 12030503,
        nextQuestIds = {Success = 12030503}
      },
      [12030503] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120305_3",
        SubRegionId = 105201,
        nextQuestId = 12030504,
        nextQuestIds = {Success = 12030504}
      },
      [12030504] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120305_6",
        SubRegionId = 105201,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12030502
  },
  [120306] = {
    EndQuestId = 12030604,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120306,
    Quests = {
      [12030601] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120306_1",
        SubRegionId = 104503,
        nextQuestId = 12030602,
        nextQuestIds = {Success = 12030602}
      },
      [12030602] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120306_2",
        SubRegionId = 104503,
        nextQuestId = 12030603,
        nextQuestIds = {Success = 12030603}
      },
      [12030603] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120306_3",
        SubRegionId = 104503,
        nextQuestId = 12030604,
        nextQuestIds = {Success = 12030604}
      },
      [12030604] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120306_4",
        SubRegionId = 104504,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12030601
  },
  [120307] = {
    EndQuestId = 12030707,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120307,
    Quests = {
      [12030701] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120307_1",
        SubRegionId = 104503,
        nextQuestId = 12030702,
        nextQuestIds = {Success = 12030702}
      },
      [12030702] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120307_2",
        SubRegionId = 104503,
        nextQuestId = 12030703,
        nextQuestIds = {Success = 12030703}
      },
      [12030703] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120307_3",
        SubRegionId = 104504,
        nextQuestId = 12030708,
        nextQuestIds = {Success = 12030708}
      },
      [12030704] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120307_4",
        SubRegionId = 104504,
        nextQuestId = 12030705,
        nextQuestIds = {Success = 12030705}
      },
      [12030705] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120307_5",
        SubRegionId = 104504,
        nextQuestId = 12030706,
        nextQuestIds = {Success = 12030706}
      },
      [12030706] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120307_8",
        SubRegionId = 104503,
        SuccQuestDeliver = T.RT_22,
        nextQuestId = 12030707,
        nextQuestIds = {Success = 12030707}
      },
      [12030707] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120307_6",
        SubRegionId = 104506,
        nextQuestIds = T.RT_2
      },
      [12030708] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120307_3",
        SubRegionId = 104504,
        nextQuestId = 12030704,
        nextQuestIds = {Success = 12030704}
      }
    },
    StartQuestId = 12030701
  },
  [120308] = {
    EndQuestId = 12030801,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120308,
    Quests = {
      [12030801] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content__120308_1",
        SubRegionId = 104108,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12030801
  },
  [120701] = {
    EndQuestId = 12070103,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120701,
    Quests = {
      [12070101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120701_1",
        SubRegionId = 101107,
        nextQuestId = 12070102,
        nextQuestIds = {Success = 12070102}
      },
      [12070102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120701_1",
        SubRegionId = 101107,
        nextQuestId = 12070103,
        nextQuestIds = {Success = 12070103}
      },
      [12070103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120701_2",
        SubRegionId = 101108,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12070101
  },
  [120702] = {
    EndQuestId = 12070204,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120702,
    Quests = {
      [12070201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120702_1",
        SubRegionId = 101101,
        nextQuestId = 12070202,
        nextQuestIds = {Success = 12070202}
      },
      [12070202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120702_2",
        SubRegionId = 106001,
        nextQuestId = 12070203,
        nextQuestIds = {Success = 12070203}
      },
      [12070203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120702_3",
        SubRegionId = 106301,
        nextQuestId = 12070204,
        nextQuestIds = {Success = 12070204}
      },
      [12070204] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120702_4",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12070201
  },
  [120703] = {
    EndQuestId = 12070303,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120703,
    Quests = {
      [12070301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120703_1",
        SubRegionId = 101107,
        nextQuestId = 12070311,
        nextQuestIds = {Success = 12070311}
      },
      [12070302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120703_5",
        SubRegionId = 106001,
        SuccQuestDeliver = T.RT_5,
        nextQuestId = 12070303,
        nextQuestIds = {Success = 12070303}
      },
      [12070303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120703_6",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      },
      [12070311] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120703_2",
        SubRegionId = 101101,
        nextQuestId = 12070321,
        nextQuestIds = {Success = 12070321}
      },
      [12070321] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120703_3",
        SubRegionId = 101103,
        nextQuestId = 12070331,
        nextQuestIds = {Success = 12070331}
      },
      [12070331] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120703_4",
        SubRegionId = 101101,
        nextQuestId = 12070302,
        nextQuestIds = {Success = 12070302}
      }
    },
    StartQuestId = 12070301
  },
  [120704] = {
    EndQuestId = 12070402,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120704,
    Quests = {
      [12070401] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120704_1",
        SubRegionId = 101107,
        nextQuestId = 12070411,
        nextQuestIds = {Success = 12070411}
      },
      [12070402] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120704_3",
        SubRegionId = 101701,
        nextQuestIds = T.RT_2
      },
      [12070411] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120704_2",
        SubRegionId = 101101,
        nextQuestId = 12070402,
        nextQuestIds = {Success = 12070402}
      }
    },
    StartQuestId = 12070401
  },
  [120705] = {
    EndQuestId = 12070503,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120705,
    Quests = {
      [12070501] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120705_1",
        SubRegionId = 101901,
        nextQuestId = 12070502,
        nextQuestIds = {Success = 12070502}
      },
      [12070502] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120705_2",
        SubRegionId = 101703,
        nextQuestId = 12070503,
        nextQuestIds = {Success = 12070503}
      },
      [12070503] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120705_3",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12070501
  },
  [120706] = {
    EndQuestId = 12070602,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120706,
    Quests = {
      [12070601] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120706_1",
        SubRegionId = 101901,
        SuccQuestDeliver = T.RT_5,
        nextQuestId = 12070602,
        nextQuestIds = {Success = 12070602}
      },
      [12070602] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120706_2",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 12070601
  },
  [120801] = {
    EndQuestId = 12080107,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 120801,
    Quests = {
      [12080100] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120801_01",
        SubRegionId = 106301,
        nextQuestId = 12080101,
        nextQuestIds = {Success = 12080101}
      },
      [12080101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120801_01",
        SubRegionId = 106301,
        SuccQuestDeliver = T.RT_9,
        nextQuestId = 12080102,
        nextQuestIds = {Success = 12080102}
      },
      [12080102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120801_02",
        SubRegionId = 106001,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 106301,
          IsWhite = false,
          StartIndex = 3
        },
        nextQuestId = 12080103,
        nextQuestIds = {Success = 12080103}
      },
      [12080103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120801_03",
        SubRegionId = 106301,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 103201,
          IsWhite = true,
          StartIndex = 1
        },
        nextQuestId = 12080108,
        nextQuestIds = {Success = 12080108}
      },
      [12080104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120801_04",
        SubRegionId = 106301,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 106001,
          IsWhite = false,
          StartIndex = 12
        },
        nextQuestId = 12080105,
        nextQuestIds = {Success = 12080105}
      },
      [12080105] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120801_05",
        SubRegionId = 106001,
        SuccQuestDeliver = T.RT_6,
        nextQuestId = 12080109,
        nextQuestIds = {Success = 12080109}
      },
      [12080106] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120801_06",
        SubRegionId = 106001,
        SuccQuestDeliver = T.RT_10,
        nextQuestId = 12080107,
        nextQuestIds = {Success = 12080107}
      },
      [12080107] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120801_07",
        SubRegionId = 106101,
        SuccQuestDeliver = T.RT_9,
        nextQuestIds = T.RT_2
      },
      [12080108] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120801_03",
        SubRegionId = 103201,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 106301,
          IsWhite = true,
          StartIndex = 4
        },
        nextQuestId = 12080104,
        nextQuestIds = {Success = 12080104}
      },
      [12080109] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120801_05g",
        SubRegionId = 103201,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 106001,
          IsWhite = true,
          StartIndex = 9
        },
        nextQuestId = 12080110,
        nextQuestIds = {Success = 12080110}
      },
      [12080110] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_120801_05g",
        SubRegionId = 106001,
        nextQuestId = 12080106,
        nextQuestIds = {Success = 12080106}
      }
    },
    StartQuestId = 12080100
  },
  [200101] = {
    EndQuestId = 20010105,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200101,
    Quests = {
      [20010101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200101_1",
        SubRegionId = 0,
        nextQuestId = 20010102,
        nextQuestIds = {Success = 20010102}
      },
      [20010102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200101_2",
        SubRegionId = 0,
        nextQuestId = 20010103,
        nextQuestIds = {Success = 20010103}
      },
      [20010103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200101_3",
        SubRegionId = 0,
        nextQuestId = 20010104,
        nextQuestIds = {Success = 20010104}
      },
      [20010104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200101_4",
        SubRegionId = 0,
        nextQuestId = 20010105,
        nextQuestIds = {Success = 20010105}
      },
      [20010105] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200101_4",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20010101
  },
  [200102] = {
    EndQuestId = 20010205,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200102,
    Quests = {
      [20010201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200102_1",
        SubRegionId = 0,
        nextQuestId = 20010202,
        nextQuestIds = {Success = 20010202}
      },
      [20010202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200102_2",
        SubRegionId = 0,
        nextQuestId = 20010203,
        nextQuestIds = {Success = 20010203}
      },
      [20010203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200102_3",
        SubRegionId = 0,
        nextQuestId = 20010204,
        nextQuestIds = {Success = 20010204}
      },
      [20010204] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200102_4",
        SubRegionId = 0,
        nextQuestId = 20010205,
        nextQuestIds = {Success = 20010205}
      },
      [20010205] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200102_5",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20010201
  },
  [200103] = {
    EndQuestId = 20010306,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200103,
    Quests = {
      [20010301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200103_1",
        SubRegionId = 210101,
        nextQuestId = 20010302,
        nextQuestIds = {Success = 20010302}
      },
      [20010302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200103_2",
        SubRegionId = 101103,
        nextQuestId = 20010303,
        nextQuestIds = {Success = 20010303}
      },
      [20010303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200103_3",
        SubRegionId = 101103,
        nextQuestId = 20010304,
        nextQuestIds = {Success = 20010304}
      },
      [20010304] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200103_4",
        SubRegionId = 101103,
        nextQuestId = 20010305,
        nextQuestIds = {Success = 20010305}
      },
      [20010305] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200103_5",
        SubRegionId = 101103,
        nextQuestId = 20010306,
        nextQuestIds = {Success = 20010306}
      },
      [20010306] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200103_5",
        SubRegionId = 101103,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20010301
  },
  [200104] = {
    EndQuestId = 20010408,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200104,
    Quests = {
      [20010401] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200104_1",
        SubRegionId = 101107,
        nextQuestId = 20010409,
        nextQuestIds = {Success = 20010409}
      },
      [20010402] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200104_3",
        SubRegionId = 101103,
        SuccQuestDeliver = T.RT_3,
        nextQuestId = 20010403,
        nextQuestIds = {Success = 20010403}
      },
      [20010403] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200104_3",
        SubRegionId = 101107,
        nextQuestId = 20010404,
        nextQuestIds = {Success = 20010404}
      },
      [20010404] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200104_4",
        SubRegionId = 101101,
        nextQuestId = 20010405,
        nextQuestIds = {Success = 20010405}
      },
      [20010405] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200104_5",
        SubRegionId = 101702,
        nextQuestId = 20010406,
        nextQuestIds = {Success = 20010406}
      },
      [20010406] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200104_6",
        SubRegionId = 101702,
        nextQuestId = 20010407,
        nextQuestIds = {Success = 20010407}
      },
      [20010407] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200104_7",
        SubRegionId = 101702,
        nextQuestId = 20010410,
        nextQuestIds = {Success = 20010410}
      },
      [20010408] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200104_8",
        SubRegionId = 101107,
        nextQuestIds = T.RT_2
      },
      [20010409] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200104_3",
        SubRegionId = 101103,
        nextQuestId = 20010402,
        nextQuestIds = {Success = 20010402}
      },
      [20010410] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200104_9",
        SubRegionId = 101702,
        nextQuestId = 20010415,
        nextQuestIds = {Success = 20010415}
      },
      [20010415] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200104_9",
        SubRegionId = 101702,
        SuccQuestDeliver = T.RT_3,
        nextQuestId = 20010408,
        nextQuestIds = {Success = 20010408}
      }
    },
    StartQuestId = 20010401
  },
  [200201] = {
    EndQuestIds = {
      [20020106] = true,
      [20020107] = true
    },
    HavePreQuest = true,
    IsMultiEndQuest = true,
    QuestChainId = 200201,
    Quests = {
      [20020100] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 101101,
        nextQuestId = 20020102,
        nextQuestIds = {Success = 20020102}
      },
      [20020102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200201_2",
        SubRegionId = 0,
        nextQuestId = 20020104,
        nextQuestIds = {Success = 20020104}
      },
      [20020104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200201_4",
        SubRegionId = 0,
        nextQuestId = 20020105,
        nextQuestIds = {Success = 20020105}
      },
      [20020105] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_200201_5",
        SubRegionId = 0,
        nextQuestId = 20020106,
        nextQuestIds = {
          ["【分支2.1】（隐瞒在矿坑中得到的日记）"] = 20020106,
          ["【分支2.2】（交出在矿坑中得到的日记）"] = 20020107
        }
      },
      [20020106] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200201_7",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      },
      [20020107] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200201_6",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20020100
  },
  [200203] = {
    EndQuestIds = {
      [20020309] = true,
      [20020310] = true
    },
    HavePreQuest = true,
    IsMultiEndQuest = true,
    QuestChainId = 200203,
    Quests = {
      [20020300] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 101101,
        nextQuestId = 20020312,
        nextQuestIds = {Success = 20020312}
      },
      [20020302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200203_2",
        SubRegionId = 101101,
        nextQuestId = 20020314,
        nextQuestIds = {Success = 20020314}
      },
      [20020303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200203_3",
        SubRegionId = 101103,
        nextQuestId = 20020305,
        nextQuestIds = {Success = 20020305}
      },
      [20020305] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200203_3_2",
        SubRegionId = 101103,
        nextQuestId = 20020306,
        nextQuestIds = {Success = 20020306}
      },
      [20020306] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_200203_4",
        SubRegionId = 0,
        nextQuestId = 20020319,
        nextQuestIds = {
          ["（不展示爱丽丝的日记）222"] = 20020319,
          ["（展示爱丽丝的日记）111"] = 20020320
        }
      },
      [20020309] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200203_6",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      },
      [20020310] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200203_5",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      },
      [20020312] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200203_12",
        SubRegionId = 101101,
        nextQuestId = 20020313,
        nextQuestIds = {Success = 20020313}
      },
      [20020313] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200203_13",
        SubRegionId = 101101,
        nextQuestId = 20020302,
        nextQuestIds = {Success = 20020302}
      },
      [20020314] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200203_14",
        SubRegionId = 101101,
        nextQuestId = 20020303,
        nextQuestIds = {Success = 20020303}
      },
      [20020319] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200203_5",
        SubRegionId = 101101,
        nextQuestId = 20020309,
        nextQuestIds = {Success = 20020309}
      },
      [20020320] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200203_5",
        SubRegionId = 101101,
        nextQuestId = 20020310,
        nextQuestIds = {Success = 20020310}
      }
    },
    StartQuestId = 20020300
  },
  [200204] = {
    EndQuestId = 20020405,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200204,
    Quests = {
      [20020400] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 101107,
        nextQuestId = 20020403,
        nextQuestIds = {Success = 20020403}
      },
      [20020403] = {
        IsMultiQuest = false,
        QuestDeatil = "Content_200204_3",
        TargetMode = {TargetCount = 1, TargetId = 20020401},
        nextQuestId = 20020404,
        nextQuestIds = {Success = 20020404}
      },
      [20020404] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200204_4",
        SubRegionId = 101107,
        nextQuestId = 20020405,
        nextQuestIds = {Success = 20020405}
      },
      [20020405] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200204_5",
        SubRegionId = 101107,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20020400
  },
  [200205] = {
    EndQuestId = 20020506,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200205,
    Quests = {
      [20020501] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 101101,
        nextQuestId = 20020503,
        nextQuestIds = {Success = 20020503}
      },
      [20020503] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200205_3",
        SubRegionId = 100101,
        nextQuestId = 20020504,
        nextQuestIds = {Success = 20020504}
      },
      [20020504] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200205_4",
        SubRegionId = 100101,
        nextQuestId = 20020505,
        nextQuestIds = {Success = 20020505}
      },
      [20020505] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200205_5",
        SubRegionId = 100101,
        nextQuestId = 20020507,
        nextQuestIds = {Success = 20020507}
      },
      [20020506] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200205_6",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      },
      [20020507] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200205_7",
        SubRegionId = 100101,
        nextQuestId = 20020508,
        nextQuestIds = {Success = 20020508}
      },
      [20020508] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200205_8",
        SubRegionId = 100101,
        nextQuestId = 20020512,
        nextQuestIds = {Success = 20020512}
      },
      [20020509] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200205_9",
        SubRegionId = 100101,
        nextQuestId = 20020510,
        nextQuestIds = {Success = 20020510}
      },
      [20020510] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200205_10",
        SubRegionId = 101101,
        nextQuestId = 20020506,
        nextQuestIds = {Success = 20020506}
      },
      [20020512] = {
        IsMultiQuest = false,
        QuestDeatil = "Content_200205_9",
        TargetMode = {TargetCount = 1, TargetId = 10119},
        nextQuestId = 20020509,
        nextQuestIds = {Success = 20020509}
      }
    },
    StartQuestId = 20020501
  },
  [200206] = {
    EndQuestId = 20020608,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200206,
    Quests = {
      [20020600] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 101107,
        nextQuestId = 20020603,
        nextQuestIds = {Success = 20020603}
      },
      [20020603] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200206_3",
        SubRegionId = 101107,
        nextQuestId = 20020605,
        nextQuestIds = {Success = 20020605}
      },
      [20020605] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200206_5",
        SubRegionId = 101101,
        nextQuestId = 20020609,
        nextQuestIds = {Success = 20020609}
      },
      [20020606] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200206_6",
        SubRegionId = 101101,
        nextQuestId = 20020607,
        nextQuestIds = {Success = 20020607}
      },
      [20020607] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200206_7",
        SubRegionId = 101101,
        nextQuestId = 20020608,
        nextQuestIds = {Success = 20020608}
      },
      [20020608] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200206_8",
        SubRegionId = 101107,
        nextQuestIds = T.RT_2
      },
      [20020609] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20020605_3",
        SubRegionId = 101101,
        nextQuestId = 20020606,
        nextQuestIds = {Success = 20020606}
      }
    },
    StartQuestId = 20020600
  },
  [200207] = {
    EndQuestId = 20020706,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200207,
    Quests = {
      [20020700] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 101101,
        nextQuestId = 20020702,
        nextQuestIds = {Success = 20020702}
      },
      [20020702] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200207_2",
        SubRegionId = 101101,
        nextQuestId = 20020703,
        nextQuestIds = {Success = 20020703}
      },
      [20020703] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200207_3",
        SubRegionId = 101101,
        nextQuestId = 20020704,
        nextQuestIds = {Success = 20020704}
      },
      [20020704] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200207_4",
        SubRegionId = 101101,
        nextQuestId = 20020705,
        nextQuestIds = {Success = 20020705}
      },
      [20020705] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200207_5",
        SubRegionId = 101305,
        nextQuestId = 20020707,
        nextQuestIds = {Success = 20020707}
      },
      [20020706] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200207_6",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      },
      [20020707] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200207_7",
        SubRegionId = 101305,
        nextQuestId = 20020706,
        nextQuestIds = {Success = 20020706}
      }
    },
    StartQuestId = 20020700
  },
  [200208] = {
    EndQuestId = 20020803,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200208,
    Quests = {
      [20020802] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200208_2",
        SubRegionId = 101106,
        nextQuestId = 20020803,
        nextQuestIds = {Success = 20020803}
      },
      [20020803] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200208_3",
        SubRegionId = 101106,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20020802
  },
  [200209] = {
    EndQuestId = 20020906,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200209,
    Quests = {
      [20020901] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200209_1",
        SubRegionId = 101101,
        nextQuestId = 20020902,
        nextQuestIds = {Success = 20020902}
      },
      [20020902] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_200209_2",
        SubRegionId = 101101,
        nextQuestId = 20020903,
        nextQuestIds = {
          ["选项12"] = 20020903,
          ["选项3"] = 20020904
        }
      },
      [20020903] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200209_3",
        SubRegionId = 101101,
        nextQuestId = 20020905,
        nextQuestIds = T.RT_29
      },
      [20020904] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200209_4",
        SubRegionId = 101101,
        nextQuestId = 20020905,
        nextQuestIds = T.RT_29
      },
      [20020905] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200209_5",
        SubRegionId = 101106,
        nextQuestId = 20020906,
        nextQuestIds = {Success = 20020906}
      },
      [20020906] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200209_6",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20020901
  },
  [200210] = {
    EndQuestId = 20021004,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200210,
    Quests = {
      [20021001] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200210_1",
        SubRegionId = 101702,
        nextQuestId = 20021002,
        nextQuestIds = {Success = 20021002}
      },
      [20021002] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200210_2",
        SubRegionId = 101103,
        nextQuestId = 20021003,
        nextQuestIds = {Success = 20021003}
      },
      [20021003] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200210_3",
        SubRegionId = 101103,
        nextQuestId = 20021004,
        nextQuestIds = {Success = 20021004}
      },
      [20021004] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200210_4",
        SubRegionId = 101103,
        nextQuestIds = T.RT_2
      },
      [20021007] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200210_7",
        SubRegionId = 101702,
        nextQuestId = 20021001,
        nextQuestIds = {Success = 20021001}
      }
    },
    StartQuestId = 20021007
  },
  [200211] = {
    EndQuestId = 20021105,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200211,
    Quests = {
      [20021100] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 101101,
        nextQuestId = 20021101,
        nextQuestIds = {Success = 20021101}
      },
      [20021101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200211_1",
        SubRegionId = 101101,
        nextQuestId = 20021102,
        nextQuestIds = {Success = 20021102}
      },
      [20021102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200211_2",
        SubRegionId = 101101,
        nextQuestId = 20021103,
        nextQuestIds = {Success = 20021103}
      },
      [20021103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200211_3",
        SubRegionId = 101101,
        nextQuestId = 20021104,
        nextQuestIds = {Success = 20021104}
      },
      [20021104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200211_4",
        SubRegionId = 101101,
        nextQuestId = 20021105,
        nextQuestIds = {Success = 20021105}
      },
      [20021105] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200211_5",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20021100
  },
  [200212] = {
    EndQuestIds = {
      [20021203] = true,
      [20021207] = true
    },
    HavePreQuest = true,
    IsMultiEndQuest = true,
    QuestChainId = 200212,
    Quests = {
      [20021200] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 101101,
        nextQuestId = 20021205,
        nextQuestIds = {Success = 20021205}
      },
      [20021202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200212_2",
        SubRegionId = 101101,
        nextQuestId = 20021203,
        nextQuestIds = {Success = 20021203}
      },
      [20021203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200212_3",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      },
      [20021205] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200212_6",
        SubRegionId = 101103,
        nextQuestId = 20021206,
        nextQuestIds = {Success = 20021206}
      },
      [20021206] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_200212_6",
        SubRegionId = 101103,
        nextQuestId = 20021207,
        nextQuestIds = {
          ["分支1"] = 20021207,
          ["分支2"] = 20021202
        }
      },
      [20021207] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200212_7",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20021200
  },
  [200213] = {
    EndQuestId = 20021304,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200213,
    Quests = {
      [20021300] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 101101,
        nextQuestId = 20021301,
        nextQuestIds = {Success = 20021301}
      },
      [20021301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200213_1",
        SubRegionId = 101101,
        nextQuestId = 20021302,
        nextQuestIds = {Success = 20021302}
      },
      [20021302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200213_2",
        SubRegionId = 0,
        nextQuestId = 20021303,
        nextQuestIds = {Success = 20021303}
      },
      [20021303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200213_3",
        SubRegionId = 101101,
        nextQuestId = 20021304,
        nextQuestIds = {Success = 20021304}
      },
      [20021304] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200213_4",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20021300
  },
  [200215] = {
    EndQuestId = 20021508,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200215,
    Quests = {
      [20021500] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 101103,
        nextQuestId = 20021501,
        nextQuestIds = {Success = 20021501}
      },
      [20021501] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200215_2",
        SubRegionId = 101103,
        nextQuestId = 20021510,
        nextQuestIds = {Success = 20021510}
      },
      [20021502] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200215_3",
        SubRegionId = 101103,
        nextQuestId = 20021503,
        nextQuestIds = {Success = 20021503}
      },
      [20021503] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200215_41",
        SubRegionId = 101103,
        nextQuestId = 20021504,
        nextQuestIds = {Success = 20021504}
      },
      [20021504] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200215_4",
        SubRegionId = 101103,
        nextQuestId = 20021509,
        nextQuestIds = {Success = 20021509}
      },
      [20021506] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200215_6",
        SubRegionId = 101103,
        nextQuestId = 20021507,
        nextQuestIds = {Success = 20021507}
      },
      [20021507] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200215_7",
        SubRegionId = 0,
        nextQuestId = 20021508,
        nextQuestIds = {Success = 20021508}
      },
      [20021508] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200215_8",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      },
      [20021509] = {
        IsMultiQuest = false,
        QuestDeatil = "Content_200215_2",
        TargetMode = {TargetCount = 1, TargetId = 10115},
        nextQuestId = 20021506,
        nextQuestIds = {Success = 20021506}
      },
      [20021510] = {
        IsMultiQuest = false,
        QuestDeatil = "Content_200215_1",
        TargetMode = {TargetCount = 1, TargetId = 10118},
        nextQuestId = 20021502,
        nextQuestIds = {Success = 20021502}
      }
    },
    StartQuestId = 20021500
  },
  [200216] = {
    EndQuestId = 20021604,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200216,
    Quests = {
      [20021601] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200216_1",
        SubRegionId = 101103,
        nextQuestId = 20021602,
        nextQuestIds = {Success = 20021602}
      },
      [20021602] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200216_2",
        SubRegionId = 101103,
        nextQuestId = 20021603,
        nextQuestIds = {Success = 20021603}
      },
      [20021603] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200216_3",
        SubRegionId = 101103,
        nextQuestId = 20021604,
        nextQuestIds = {Success = 20021604}
      },
      [20021604] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200216_4",
        SubRegionId = 101103,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20021601
  },
  [200219] = {
    EndQuestId = 20021906,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200219,
    Quests = {
      [20021901] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200219_1",
        SubRegionId = 101103,
        nextQuestId = 20021902,
        nextQuestIds = {Success = 20021902}
      },
      [20021902] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200219_2",
        SubRegionId = 101103,
        nextQuestId = 20021903,
        nextQuestIds = {Success = 20021903}
      },
      [20021903] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200219_3",
        SubRegionId = 101103,
        nextQuestId = 20021905,
        nextQuestIds = {Success = 20021905}
      },
      [20021904] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200219_4",
        SubRegionId = 101101,
        nextQuestId = 20021901,
        nextQuestIds = {Success = 20021901}
      },
      [20021905] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200219_5",
        SubRegionId = 101103,
        nextQuestId = 20021906,
        nextQuestIds = {Success = 20021906}
      },
      [20021906] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200219_3",
        SubRegionId = 101103,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20021904
  },
  [200220] = {
    EndQuestId = 20022009,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200220,
    Quests = {
      [20022002] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200220_2",
        SubRegionId = 101107,
        nextQuestId = 20022004,
        nextQuestIds = {Success = 20022004}
      },
      [20022004] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200220_4",
        SubRegionId = 101101,
        nextQuestId = 20022005,
        nextQuestIds = {Success = 20022005}
      },
      [20022005] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200220_5",
        SubRegionId = 101101,
        nextQuestId = 20022006,
        nextQuestIds = {Success = 20022006}
      },
      [20022006] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200220_6",
        SubRegionId = 101101,
        nextQuestId = 20022007,
        nextQuestIds = {Success = 20022007}
      },
      [20022007] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200220_7",
        SubRegionId = 101101,
        nextQuestId = 20022008,
        nextQuestIds = {Success = 20022008}
      },
      [20022008] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200220_8",
        SubRegionId = 101101,
        nextQuestId = 20022009,
        nextQuestIds = {Success = 20022009}
      },
      [20022009] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200220_9",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20022002
  },
  [200221] = {
    EndQuestId = 20022104,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200221,
    Quests = {
      [20022101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200221_1",
        SubRegionId = 0,
        nextQuestId = 20022102,
        nextQuestIds = {Success = 20022102}
      },
      [20022102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200221_2",
        SubRegionId = 0,
        nextQuestId = 20022103,
        nextQuestIds = {Success = 20022103}
      },
      [20022103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200221_3",
        SubRegionId = 0,
        nextQuestId = 20022104,
        nextQuestIds = {Success = 20022104}
      },
      [20022104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200221_4",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      },
      [20022105] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200221_5",
        SubRegionId = 0,
        nextQuestId = 20022101,
        nextQuestIds = {Success = 20022101}
      }
    },
    StartQuestId = 20022105
  },
  [200222] = {
    EndQuestId = 20022205,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200222,
    Quests = {
      [20022200] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 101101,
        nextQuestId = 20022202,
        nextQuestIds = {Success = 20022202}
      },
      [20022202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200222_1",
        SubRegionId = 101701,
        nextQuestId = 20022203,
        nextQuestIds = {Success = 20022203}
      },
      [20022203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200222_2",
        SubRegionId = 101701,
        nextQuestId = 20022204,
        nextQuestIds = {Success = 20022204}
      },
      [20022204] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200222_3",
        SubRegionId = 101701,
        nextQuestId = 20022205,
        nextQuestIds = {Success = 20022205}
      },
      [20022205] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200222_4",
        SubRegionId = 101701,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20022200
  },
  [200223] = {
    EndQuestId = 20022301,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200223,
    Quests = {
      [20022300] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 101101,
        nextQuestId = 20022301,
        nextQuestIds = {Success = 20022301}
      },
      [20022301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200223_1",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20022300
  },
  [200224] = {
    EndQuestId = 20022404,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200224,
    Quests = {
      [20022401] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200224_1",
        SubRegionId = 101101,
        nextQuestId = 20022402,
        nextQuestIds = {Success = 20022402}
      },
      [20022402] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200224_2",
        SubRegionId = 0,
        nextQuestId = 20022403,
        nextQuestIds = {Success = 20022403}
      },
      [20022403] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200224_3",
        SubRegionId = 101701,
        nextQuestId = 20022404,
        nextQuestIds = {Success = 20022404}
      },
      [20022404] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200224_5",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20022401
  },
  [200225] = {
    EndQuestId = 20022504,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200225,
    Quests = {
      [20022501] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200225_1",
        SubRegionId = 101101,
        nextQuestId = 20022502,
        nextQuestIds = {Success = 20022502}
      },
      [20022502] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200225_2",
        SubRegionId = 101101,
        nextQuestId = 20022503,
        nextQuestIds = {Success = 20022503}
      },
      [20022503] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200225_2",
        SubRegionId = 101101,
        nextQuestId = 20022504,
        nextQuestIds = {Success = 20022504}
      },
      [20022504] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200225_3",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20022501
  },
  [200227] = {
    EndQuestIds = {
      [20022702] = true,
      [20022703] = true
    },
    HavePreQuest = false,
    IsMultiEndQuest = true,
    QuestChainId = 200227,
    Quests = {
      [20022701] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_200227_1",
        SubRegionId = 101101,
        nextQuestId = 20022703,
        nextQuestIds = {
          ["选项1"] = 20022703,
          ["选项2"] = 20022702
        }
      },
      [20022702] = T.RT_30,
      [20022703] = T.RT_30
    },
    StartQuestId = 20022701
  },
  [200228] = {
    EndQuestId = 20022804,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200228,
    Quests = {
      [20022801] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200228_1",
        SubRegionId = 0,
        nextQuestId = 20022802,
        nextQuestIds = {Success = 20022802}
      },
      [20022802] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200228_2",
        SubRegionId = 0,
        nextQuestId = 20022803,
        nextQuestIds = {Success = 20022803}
      },
      [20022803] = {
        IsMultiQuest = false,
        QuestDeatil = "Content_200228_3",
        TargetMode = {TargetCount = 1, TargetId = 20022803},
        nextQuestId = 20022804,
        nextQuestIds = {Success = 20022804}
      },
      [20022804] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200228_3",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20022801
  },
  [200229] = {
    EndQuestId = 20022904,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200229,
    Quests = {
      [20022901] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200229_1",
        SubRegionId = 0,
        nextQuestId = 20022902,
        nextQuestIds = {Success = 20022902}
      },
      [20022902] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200229_2",
        SubRegionId = 0,
        nextQuestId = 20022903,
        nextQuestIds = {Success = 20022903}
      },
      [20022903] = {
        IsMultiQuest = false,
        QuestDeatil = "Content_200229_3",
        TargetMode = {TargetCount = 1, TargetId = 2000101},
        nextQuestId = 20022904,
        nextQuestIds = {Success = 20022904}
      },
      [20022904] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200229_3",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20022901
  },
  [200230] = {
    EndQuestId = 20023007,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200230,
    Quests = {
      [20023000] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 101101,
        nextQuestId = 20023001,
        nextQuestIds = {Success = 20023001}
      },
      [20023001] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200230_1",
        SubRegionId = 101101,
        nextQuestId = 20023002,
        nextQuestIds = {Success = 20023002}
      },
      [20023002] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200230_2",
        SubRegionId = 101101,
        nextQuestId = 20023003,
        nextQuestIds = {Success = 20023003}
      },
      [20023003] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200230_3",
        SubRegionId = 101101,
        nextQuestId = 20023004,
        nextQuestIds = {Success = 20023004}
      },
      [20023004] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200230_4",
        SubRegionId = 101101,
        nextQuestId = 20023006,
        nextQuestIds = {Success = 20023006}
      },
      [20023006] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200230_6",
        SubRegionId = 101101,
        nextQuestId = 20023007,
        nextQuestIds = {Success = 20023007}
      },
      [20023007] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200230_7",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20023000
  },
  [200231] = {
    EndQuestId = 20023108,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200231,
    Quests = {
      [20023100] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 101101,
        nextQuestId = 20023101,
        nextQuestIds = {Success = 20023101}
      },
      [20023101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200231_1",
        SubRegionId = 101101,
        nextQuestId = 20023102,
        nextQuestIds = {Success = 20023102}
      },
      [20023102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200231_2",
        SubRegionId = 101101,
        nextQuestId = 20023103,
        nextQuestIds = {Success = 20023103}
      },
      [20023103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200231_3",
        SubRegionId = 101103,
        nextQuestId = 20023105,
        nextQuestIds = {Success = 20023105}
      },
      [20023105] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200231_4",
        SubRegionId = 101301,
        nextQuestId = 20023108,
        nextQuestIds = {Success = 20023108}
      },
      [20023108] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200231_5",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20023100
  },
  [200232] = {
    EndQuestId = 20023205,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200232,
    Quests = {
      [20023201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200232_1",
        SubRegionId = 101101,
        nextQuestId = 20023202,
        nextQuestIds = {Success = 20023202}
      },
      [20023202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200232_2",
        SubRegionId = 101101,
        nextQuestId = 20023203,
        nextQuestIds = {Success = 20023203}
      },
      [20023203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200232_3",
        SubRegionId = 101103,
        nextQuestId = 20023204,
        nextQuestIds = {Success = 20023204}
      },
      [20023204] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200232_4",
        SubRegionId = 101107,
        nextQuestId = 20023205,
        nextQuestIds = {Success = 20023205}
      },
      [20023205] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200232_5",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20023201
  },
  [200233] = {
    EndQuestIds = {
      [20023305] = true,
      [20023306] = true
    },
    HavePreQuest = false,
    IsMultiEndQuest = true,
    QuestChainId = 200233,
    Quests = {
      [20023301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200233_1",
        SubRegionId = 101101,
        nextQuestId = 20023302,
        nextQuestIds = {Success = 20023302}
      },
      [20023302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200233_2",
        SubRegionId = 101103,
        nextQuestId = 20023304,
        nextQuestIds = {Success = 20023304}
      },
      [20023304] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_200233_4",
        SubRegionId = 101101,
        nextQuestId = 20023305,
        nextQuestIds = {
          ["不揭发"] = 20023305,
          ["揭发"] = 20023306
        }
      },
      [20023305] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200233_5",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      },
      [20023306] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200233_6",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20023301
  },
  [200234] = {
    EndQuestId = 20023402,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200234,
    Quests = {
      [20023401] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200234_1",
        SubRegionId = 101101,
        nextQuestId = 20023402,
        nextQuestIds = {Success = 20023402}
      },
      [20023402] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200234_2",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20023401
  },
  [200235] = {
    EndQuestId = 20023502,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200235,
    Quests = {
      [20023501] = {
        IsMultiQuest = false,
        QuestDeatil = "Content_200235_1",
        TargetMode = {TargetCount = 1, TargetId = 50906},
        nextQuestId = 20023502,
        nextQuestIds = {Success = 20023502}
      },
      [20023502] = {
        IsMultiQuest = false,
        QuestDeatil = "Content_200235_2",
        TargetMode = {TargetCount = 1, TargetId = 200235},
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20023501
  },
  [200236] = {
    EndQuestIds = {
      [20023602] = true,
      [20023604] = true
    },
    HavePreQuest = false,
    IsMultiEndQuest = true,
    QuestChainId = 200236,
    Quests = {
      [20023601] = {
        IsMultiQuest = false,
        QuestDeatil = "Content_200236_1",
        TargetMode = {TargetCount = 1, TargetId = 20023601},
        nextQuestId = 20023603,
        nextQuestIds = {Success = 20023603}
      },
      [20023602] = T.RT_31,
      [20023603] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_200236_1",
        SubRegionId = 0,
        nextQuestId = 20023604,
        nextQuestIds = {
          ["已合成"] = 20023604,
          ["未合成"] = 20023602
        }
      },
      [20023604] = T.RT_31
    },
    StartQuestId = 20023601
  },
  [200237] = {
    EndQuestId = 20023702,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200237,
    Quests = {
      [20023701] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200237_1",
        SubRegionId = 210101,
        nextQuestId = 20023702,
        nextQuestIds = {Success = 20023702}
      },
      [20023702] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200237_2",
        SubRegionId = 210101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20023701
  },
  [200238] = {
    EndQuestId = 20023801,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200238,
    Quests = {
      [20023800] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 210101,
        nextQuestId = 20023802,
        nextQuestIds = {Success = 20023802}
      },
      [20023801] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200238_1",
        SubRegionId = 210101,
        nextQuestIds = T.RT_2
      },
      [20023802] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200238_2",
        SubRegionId = 210101,
        nextQuestId = 20023801,
        nextQuestIds = {Success = 20023801}
      }
    },
    StartQuestId = 20023800
  },
  [200239] = {
    EndQuestId = 20023901,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200239,
    Quests = {
      [20023900] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 210101,
        nextQuestId = 20023902,
        nextQuestIds = {Success = 20023902}
      },
      [20023901] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200239_1",
        SubRegionId = 210101,
        nextQuestIds = T.RT_2
      },
      [20023902] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200239_2",
        SubRegionId = 210101,
        nextQuestId = 20023901,
        nextQuestIds = {Success = 20023901}
      }
    },
    StartQuestId = 20023900
  },
  [200240] = {
    EndQuestId = 20024001,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200240,
    Quests = {
      [20024000] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 210101,
        nextQuestId = 20024002,
        nextQuestIds = {Success = 20024002}
      },
      [20024001] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200240_1",
        SubRegionId = 210101,
        nextQuestIds = T.RT_2
      },
      [20024002] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200240_2",
        SubRegionId = 210101,
        nextQuestId = 20024001,
        nextQuestIds = {Success = 20024001}
      }
    },
    StartQuestId = 20024000
  },
  [200301] = {
    EndQuestId = 20030106,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200301,
    Quests = {
      [20030100] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200301_1",
        SubRegionId = 104109,
        nextQuestId = 20030101,
        nextQuestIds = {Success = 20030101}
      },
      [20030101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200301_4",
        SubRegionId = 104105,
        nextQuestId = 20030104,
        nextQuestIds = {Success = 20030104}
      },
      [20030103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200301_7",
        SubRegionId = 104105,
        nextQuestId = 20030106,
        nextQuestIds = {Success = 20030106}
      },
      [20030104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200301_6",
        SubRegionId = 104105,
        nextQuestId = 20030103,
        nextQuestIds = {Success = 20030103}
      },
      [20030106] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200301_3",
        SubRegionId = 104105,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20030100
  },
  [200302] = {
    EndQuestId = 20030204,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200302,
    Quests = {
      [20030200] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 104110,
        nextQuestId = 20030201,
        nextQuestIds = {Success = 20030201}
      },
      [20030201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200302_2",
        SubRegionId = 104107,
        nextQuestId = 20030202,
        nextQuestIds = {Success = 20030202}
      },
      [20030202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200302_2",
        SubRegionId = 104108,
        nextQuestId = 20030203,
        nextQuestIds = {Success = 20030203}
      },
      [20030203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200302_4",
        SubRegionId = 104108,
        nextQuestId = 20030204,
        nextQuestIds = {Success = 20030204}
      },
      [20030204] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200302_5",
        SubRegionId = 104108,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20030200
  },
  [200303] = {
    EndQuestId = 20030304,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200303,
    Quests = {
      [20030300] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 104109,
        nextQuestId = 20030301,
        nextQuestIds = {Success = 20030301}
      },
      [20030301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200303_1",
        SubRegionId = 104109,
        nextQuestId = 20030302,
        nextQuestIds = {Success = 20030302}
      },
      [20030302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200303_2",
        SubRegionId = 104105,
        nextQuestId = 20030303,
        nextQuestIds = {Success = 20030303}
      },
      [20030303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200303_4",
        SubRegionId = 104105,
        nextQuestId = 20030304,
        nextQuestIds = {Success = 20030304}
      },
      [20030304] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200303_5",
        SubRegionId = 104105,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20030300
  },
  [200304] = {
    EndQuestId = 20030409,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200304,
    Quests = {
      [20030400] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 104108,
        nextQuestId = 20030401,
        nextQuestIds = {Success = 20030401}
      },
      [20030401] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200304_2",
        SubRegionId = 104108,
        nextQuestId = 20030402,
        nextQuestIds = {Success = 20030402}
      },
      [20030402] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200304_3",
        SubRegionId = 104108,
        nextQuestId = 20030403,
        nextQuestIds = {Success = 20030403}
      },
      [20030403] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200304_4",
        SubRegionId = 104108,
        nextQuestId = 20030404,
        nextQuestIds = {Success = 20030404}
      },
      [20030404] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200304_5",
        SubRegionId = 104108,
        nextQuestId = 20030405,
        nextQuestIds = {Success = 20030405}
      },
      [20030405] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200304_6",
        SubRegionId = 104108,
        nextQuestId = 20030406,
        nextQuestIds = {Success = 20030406}
      },
      [20030406] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200304_7",
        SubRegionId = 104108,
        nextQuestId = 20030407,
        nextQuestIds = {Success = 20030407}
      },
      [20030407] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200304_8",
        SubRegionId = 104108,
        nextQuestId = 20030408,
        nextQuestIds = {Success = 20030408}
      },
      [20030408] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200304_9",
        SubRegionId = 104108,
        nextQuestId = 20030409,
        nextQuestIds = {Success = 20030409}
      },
      [20030409] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200304_10",
        SubRegionId = 104108,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20030400
  },
  [200305] = {
    EndQuestId = 20030508,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200305,
    Quests = {
      [20030500] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200305_1",
        SubRegionId = 104110,
        nextQuestId = 20030501,
        nextQuestIds = {Success = 20030501}
      },
      [20030501] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200305_2",
        SubRegionId = 104110,
        nextQuestId = 20030509,
        nextQuestIds = {Success = 20030509}
      },
      [20030502] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200305_3",
        SubRegionId = 104110,
        nextQuestId = 20030503,
        nextQuestIds = {Success = 20030503}
      },
      [20030503] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200305_4",
        SubRegionId = 104106,
        nextQuestId = 20030504,
        nextQuestIds = {Success = 20030504}
      },
      [20030504] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200305_5",
        SubRegionId = 104106,
        nextQuestId = 20030505,
        nextQuestIds = {Success = 20030505}
      },
      [20030505] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200305_6",
        SubRegionId = 104106,
        nextQuestId = 20030506,
        nextQuestIds = {Success = 20030506}
      },
      [20030506] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200305_7",
        SubRegionId = 104110,
        nextQuestId = 20030507,
        nextQuestIds = {Success = 20030507}
      },
      [20030507] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200305_8",
        SubRegionId = 104110,
        nextQuestId = 20030508,
        nextQuestIds = {Success = 20030508}
      },
      [20030508] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200305_9",
        SubRegionId = 104110,
        nextQuestIds = T.RT_2
      },
      [20030509] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200305_3",
        SubRegionId = 104110,
        nextQuestId = 20030502,
        nextQuestIds = {Success = 20030502}
      }
    },
    StartQuestId = 20030500
  },
  [200306] = {
    EndQuestId = 20030603,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200306,
    Quests = {
      [20030600] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 104107,
        nextQuestId = 20030601,
        nextQuestIds = {Success = 20030601}
      },
      [20030601] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200306_1",
        SubRegionId = 104107,
        nextQuestId = 20030602,
        nextQuestIds = {Success = 20030602}
      },
      [20030602] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200306_2",
        SubRegionId = 104107,
        nextQuestId = 20030603,
        nextQuestIds = {Success = 20030603}
      },
      [20030603] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200306_3",
        SubRegionId = 104107,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20030600
  },
  [200307] = {
    EndQuestId = 20030703,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200307,
    Quests = {
      [20030700] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 104107,
        nextQuestId = 20030701,
        nextQuestIds = {Success = 20030701}
      },
      [20030701] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200307_1",
        SubRegionId = 104107,
        nextQuestId = 20030702,
        nextQuestIds = {Success = 20030702}
      },
      [20030702] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200307_1",
        SubRegionId = 104107,
        nextQuestId = 20030703,
        nextQuestIds = {Success = 20030703}
      },
      [20030703] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200307_1",
        SubRegionId = 104107,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20030700
  },
  [200308] = {
    EndQuestId = 20030803,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200308,
    Quests = {
      [20030800] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 104108,
        nextQuestId = 20030801,
        nextQuestIds = {Success = 20030801}
      },
      [20030801] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200308_1",
        SubRegionId = 104110,
        nextQuestId = 20030802,
        nextQuestIds = {Success = 20030802}
      },
      [20030802] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200308_2",
        SubRegionId = 0,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 104110,
          IsWhite = false,
          StartIndex = 1
        },
        nextQuestId = 20030803,
        nextQuestIds = {Success = 20030803}
      },
      [20030803] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200308_4",
        SubRegionId = 104110,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20030800
  },
  [200309] = {
    EndQuestId = 20030905,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200309,
    Quests = {
      [20030901] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200309_1",
        SubRegionId = 104104,
        nextQuestId = 20030902,
        nextQuestIds = {Success = 20030902}
      },
      [20030902] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200309_2",
        SubRegionId = 104106,
        nextQuestId = 20030903,
        nextQuestIds = {Success = 20030903}
      },
      [20030903] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200309_3",
        SubRegionId = 104106,
        nextQuestId = 20030906,
        nextQuestIds = {Success = 20030906}
      },
      [20030904] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200309_4",
        SubRegionId = 104106,
        nextQuestId = 20030905,
        nextQuestIds = {Success = 20030905}
      },
      [20030905] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200309_5",
        SubRegionId = 104104,
        nextQuestIds = T.RT_2
      },
      [20030906] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200309_6",
        SubRegionId = 104106,
        nextQuestId = 20030904,
        nextQuestIds = {Success = 20030904}
      }
    },
    StartQuestId = 20030901
  },
  [200310] = {
    EndQuestId = 20031006,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200310,
    Quests = {
      [20031001] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 104107,
        nextQuestId = 20031003,
        nextQuestIds = {Success = 20031003}
      },
      [20031003] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200310_2",
        SubRegionId = 104107,
        nextQuestId = 20031004,
        nextQuestIds = {Success = 20031004}
      },
      [20031004] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200310_4",
        SubRegionId = 104107,
        nextQuestId = 20031005,
        nextQuestIds = {Success = 20031005}
      },
      [20031005] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200310_5",
        SubRegionId = 104107,
        nextQuestId = 20031006,
        nextQuestIds = {Success = 20031006}
      },
      [20031006] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200310_6",
        SubRegionId = 104110,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20031001
  },
  [200311] = {
    EndQuestId = 20031102,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200311,
    Quests = {
      [20031100] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200311_1",
        SubRegionId = 104110,
        nextQuestId = 20031101,
        nextQuestIds = {Success = 20031101}
      },
      [20031101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200311_1",
        SubRegionId = 104110,
        nextQuestId = 20031103,
        nextQuestIds = {Success = 20031103}
      },
      [20031102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200311_2",
        SubRegionId = 104110,
        nextQuestIds = T.RT_2
      },
      [20031103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200311_3",
        SubRegionId = 104108,
        nextQuestId = 20031102,
        nextQuestIds = {Success = 20031102}
      }
    },
    StartQuestId = 20031100
  },
  [200312] = {
    EndQuestId = 20031203,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200312,
    Quests = {
      [20031200] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200312_1",
        SubRegionId = 104110,
        nextQuestId = 20031201,
        nextQuestIds = {Success = 20031201}
      },
      [20031201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200312_1",
        SubRegionId = 104110,
        nextQuestId = 20031204,
        nextQuestIds = {Success = 20031204}
      },
      [20031202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200312_2",
        SubRegionId = 104110,
        nextQuestId = 20031203,
        nextQuestIds = {Success = 20031203}
      },
      [20031203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200312_3",
        SubRegionId = 104110,
        nextQuestIds = T.RT_2
      },
      [20031204] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200312_4",
        SubRegionId = 104110,
        nextQuestId = 20031202,
        nextQuestIds = {Success = 20031202}
      }
    },
    StartQuestId = 20031200
  },
  [200313] = {
    EndQuestId = 20031306,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200313,
    Quests = {
      [20031301] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 104108,
        nextQuestId = 20031302,
        nextQuestIds = {Success = 20031302}
      },
      [20031302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200313_2",
        SubRegionId = 104108,
        nextQuestId = 20031303,
        nextQuestIds = {Success = 20031303}
      },
      [20031303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200313_3",
        SubRegionId = 104107,
        nextQuestId = 20031304,
        nextQuestIds = {Success = 20031304}
      },
      [20031304] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200313_4",
        SubRegionId = 104107,
        nextQuestId = 20031305,
        nextQuestIds = {Success = 20031305}
      },
      [20031305] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200313_5",
        SubRegionId = 104110,
        nextQuestId = 20031306,
        nextQuestIds = {Success = 20031306}
      },
      [20031306] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200313_6",
        SubRegionId = 104107,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20031301
  },
  [200314] = {
    EndQuestId = 20031401,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200314,
    Quests = {
      [20031401] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200314_1",
        SubRegionId = 0,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20031401
  },
  [200315] = {
    EndQuestId = 20031505,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200315,
    Quests = {
      [20031500] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 104109,
        nextQuestId = 20031502,
        nextQuestIds = {Success = 20031502}
      },
      [20031502] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200315_2",
        SubRegionId = 104109,
        nextQuestId = 20031503,
        nextQuestIds = {Success = 20031503}
      },
      [20031503] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200315_3",
        SubRegionId = 104109,
        nextQuestId = 20031504,
        nextQuestIds = {Success = 20031504}
      },
      [20031504] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200315_4",
        SubRegionId = 104109,
        nextQuestId = 20031505,
        nextQuestIds = {Success = 20031505}
      },
      [20031505] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200315_5",
        SubRegionId = 104109,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20031500
  },
  [200317] = {
    EndQuestId = 20031711,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200317,
    Quests = {
      [20031700] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 104504,
        nextQuestId = 20031701,
        nextQuestIds = {Success = 20031701}
      },
      [20031701] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20031701_01",
        SubRegionId = 104504,
        nextQuestId = 20031702,
        nextQuestIds = {Success = 20031702}
      },
      [20031702] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20031702_01",
        SubRegionId = 104504,
        nextQuestId = 20031703,
        nextQuestIds = {Success = 20031703}
      },
      [20031703] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20031702_01",
        SubRegionId = 104504,
        nextQuestId = 20031704,
        nextQuestIds = {Success = 20031704}
      },
      [20031704] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20031704_01",
        SubRegionId = 104504,
        nextQuestId = 20031705,
        nextQuestIds = {Success = 20031705}
      },
      [20031705] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20031705_01",
        SubRegionId = 104504,
        nextQuestId = 20031706,
        nextQuestIds = {Success = 20031706}
      },
      [20031706] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20031705_02",
        SubRegionId = 104504,
        nextQuestId = 20031707,
        nextQuestIds = {Success = 20031707}
      },
      [20031707] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20031707_01",
        SubRegionId = 104504,
        nextQuestId = 20031708,
        nextQuestIds = {Success = 20031708}
      },
      [20031708] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20031708_01",
        SubRegionId = 104504,
        nextQuestId = 20031710,
        nextQuestIds = {Success = 20031710}
      },
      [20031710] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20031709_01",
        SubRegionId = 104504,
        nextQuestId = 20031711,
        nextQuestIds = {Success = 20031711}
      },
      [20031711] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20031711_01",
        SubRegionId = 104504,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20031700
  },
  [200318] = {
    EndQuestId = 20031808,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200318,
    Quests = {
      [20031801] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20031801",
        SubRegionId = 104501,
        nextQuestId = 20031803,
        nextQuestIds = {Success = 20031803}
      },
      [20031803] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20031803",
        SubRegionId = 104501,
        nextQuestId = 20031805,
        nextQuestIds = {Success = 20031805}
      },
      [20031805] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20031805",
        SubRegionId = 104501,
        nextQuestId = 20031806,
        nextQuestIds = {Success = 20031806}
      },
      [20031806] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20031806",
        SubRegionId = 104501,
        SuccQuestDeliver = T.RT_18,
        nextQuestId = 20031807,
        nextQuestIds = {Success = 20031807}
      },
      [20031807] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20031807_01",
        SubRegionId = 0,
        SuccQuestDeliver = {
          DeliverType = 1,
          Id = 104501,
          IsWhite = false,
          StartIndex = 3
        },
        nextQuestId = 20031808,
        nextQuestIds = {Success = 20031808}
      },
      [20031808] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_20031808",
        SubRegionId = 104501,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20031801
  },
  [200401] = {
    EndQuestId = 20040105,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200401,
    Quests = {
      [20040100] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 106001,
        nextQuestId = 20040102,
        nextQuestIds = {Success = 20040102}
      },
      [20040102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200401_2",
        SubRegionId = 106301,
        nextQuestId = 20040103,
        nextQuestIds = {Success = 20040103}
      },
      [20040103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200401_3",
        SubRegionId = 106301,
        nextQuestId = 20040104,
        nextQuestIds = {Success = 20040104}
      },
      [20040104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200401_4",
        SubRegionId = 106001,
        nextQuestId = 20040105,
        nextQuestIds = {Success = 20040105}
      },
      [20040105] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200401_5",
        SubRegionId = 106001,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20040100
  },
  [200402] = {
    EndQuestId = 20040209,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200402,
    Quests = {
      [20040200] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 106001,
        nextQuestId = 20040201,
        nextQuestIds = {Success = 20040201}
      },
      [20040201] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200402_1",
        SubRegionId = 106001,
        nextQuestId = 20040202,
        nextQuestIds = {Success = 20040202}
      },
      [20040202] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200402_2",
        SubRegionId = 106001,
        nextQuestId = 20040203,
        nextQuestIds = {Success = 20040203}
      },
      [20040203] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200402_3",
        SubRegionId = 106001,
        nextQuestId = 20040204,
        nextQuestIds = {Success = 20040204}
      },
      [20040204] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200402_4",
        SubRegionId = 106001,
        nextQuestId = 20040205,
        nextQuestIds = {Success = 20040205}
      },
      [20040205] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200402_5",
        SubRegionId = 106001,
        nextQuestId = 20040206,
        nextQuestIds = {Success = 20040206}
      },
      [20040206] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200402_6",
        SubRegionId = 106001,
        nextQuestId = 20040207,
        nextQuestIds = {Success = 20040207}
      },
      [20040207] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200402_7",
        SubRegionId = 106001,
        nextQuestId = 20040208,
        nextQuestIds = {Success = 20040208}
      },
      [20040208] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200402_8",
        SubRegionId = 106001,
        nextQuestId = 20040209,
        nextQuestIds = {Success = 20040209}
      },
      [20040209] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200402_9",
        SubRegionId = 106001,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20040200
  },
  [200403] = {
    EndQuestId = 20040306,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200403,
    Quests = {
      [20040300] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 106001,
        nextQuestId = 20040301,
        nextQuestIds = {Success = 20040301}
      },
      [20040301] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200403_1",
        SubRegionId = 106001,
        nextQuestId = 20040302,
        nextQuestIds = {Success = 20040302}
      },
      [20040302] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200403_2",
        SubRegionId = 106001,
        nextQuestId = 20040303,
        nextQuestIds = {Success = 20040303}
      },
      [20040303] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200403_3",
        SubRegionId = 106001,
        nextQuestId = 20040304,
        nextQuestIds = {Success = 20040304}
      },
      [20040304] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200403_4",
        SubRegionId = 106301,
        nextQuestId = 20040305,
        nextQuestIds = {Success = 20040305}
      },
      [20040305] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200403_5",
        SubRegionId = 106001,
        nextQuestId = 20040306,
        nextQuestIds = {Success = 20040306}
      },
      [20040306] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200403_6",
        SubRegionId = 106001,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20040300
  },
  [200404] = {
    EndQuestIds = {
      [20040416] = true,
      [20040417] = true
    },
    HavePreQuest = true,
    IsMultiEndQuest = true,
    QuestChainId = 200404,
    Quests = {
      [20040400] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 106301,
        nextQuestId = 20040401,
        nextQuestIds = {Success = 20040401}
      },
      [20040401] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200404_1",
        SubRegionId = 106301,
        nextQuestId = 20040402,
        nextQuestIds = {Success = 20040402}
      },
      [20040402] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200404_2",
        SubRegionId = 106301,
        nextQuestId = 20040403,
        nextQuestIds = {Success = 20040403}
      },
      [20040403] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200404_3",
        SubRegionId = 106301,
        SuccQuestDeliver = T.RT_8,
        nextQuestId = 20040404,
        nextQuestIds = {Success = 20040404}
      },
      [20040404] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200404_4",
        SubRegionId = 106301,
        nextQuestId = 20040405,
        nextQuestIds = {Success = 20040405}
      },
      [20040405] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200404_6",
        SubRegionId = 106301,
        nextQuestId = 20040406,
        nextQuestIds = {Success = 20040406}
      },
      [20040406] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200404_6",
        SubRegionId = 106301,
        nextQuestId = 20040407,
        nextQuestIds = {Success = 20040407}
      },
      [20040407] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200404_7",
        SubRegionId = 106301,
        nextQuestId = 20040408,
        nextQuestIds = {Success = 20040408}
      },
      [20040408] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_200404_8",
        SubRegionId = 106301,
        nextQuestId = 20040409,
        nextQuestIds = {easymode = 20040409, normalmode = 20040410}
      },
      [20040409] = T.RT_33,
      [20040410] = T.RT_33,
      [20040411] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200404_16",
        SubRegionId = 106301,
        nextQuestId = 20040412,
        nextQuestIds = {Success = 20040412}
      },
      [20040412] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200404_16",
        SubRegionId = 106301,
        nextQuestId = 20040413,
        nextQuestIds = {Success = 20040413}
      },
      [20040413] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200404_17",
        SubRegionId = 106301,
        nextQuestId = 20040414,
        nextQuestIds = {Success = 20040414}
      },
      [20040414] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_200404_17",
        SubRegionId = 106301,
        nextQuestId = 20040415,
        nextQuestIds = {betray = 20040417, help = 20040415}
      },
      [20040415] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200404_22",
        SubRegionId = 106301,
        nextQuestId = 20040418,
        nextQuestIds = {Success = 20040418}
      },
      [20040416] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200404_24",
        SubRegionId = 106301,
        nextQuestIds = T.RT_2
      },
      [20040417] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200404_21",
        SubRegionId = 106301,
        nextQuestIds = T.RT_2
      },
      [20040418] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200404_23",
        SubRegionId = 106301,
        nextQuestId = 20040419,
        nextQuestIds = {Success = 20040419}
      },
      [20040419] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200404_23",
        SubRegionId = 106301,
        nextQuestId = 20040416,
        nextQuestIds = {Success = 20040416}
      }
    },
    StartQuestId = 20040400
  },
  [200405] = {
    EndQuestId = 20040512,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200405,
    Quests = {
      [20040501] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200405_1",
        SubRegionId = 106301,
        nextQuestId = 20040502,
        nextQuestIds = {Success = 20040502}
      },
      [20040502] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Content_200405_2",
        SubRegionId = 106301,
        nextQuestId = 20040503,
        nextQuestIds = {
          ["【分支1】自己想办法"] = 20040503,
          ["【分支2】听听克罗格的主意"] = 20040504
        }
      },
      [20040503] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200405_3",
        SubRegionId = 106301,
        nextQuestId = 20040505,
        nextQuestIds = T.RT_34
      },
      [20040504] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200405_4",
        SubRegionId = 106301,
        nextQuestId = 20040505,
        nextQuestIds = T.RT_34
      },
      [20040505] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200405_5",
        SubRegionId = 106001,
        nextQuestId = 20040513,
        nextQuestIds = {Success = 20040513}
      },
      [20040506] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200405_6",
        SubRegionId = 106301,
        nextQuestId = 20040507,
        nextQuestIds = {Success = 20040507}
      },
      [20040507] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200405_7",
        SubRegionId = 106301,
        nextQuestId = 20040508,
        nextQuestIds = {Success = 20040508}
      },
      [20040508] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200405_8",
        SubRegionId = 106301,
        nextQuestId = 20040509,
        nextQuestIds = {Success = 20040509}
      },
      [20040509] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200405_9",
        SubRegionId = 106301,
        nextQuestId = 20040510,
        nextQuestIds = {Success = 20040510}
      },
      [20040510] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200405_10",
        SubRegionId = 106301,
        nextQuestId = 20040511,
        nextQuestIds = {Success = 20040511}
      },
      [20040511] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200405_11",
        SubRegionId = 106301,
        nextQuestId = 20040512,
        nextQuestIds = {Success = 20040512}
      },
      [20040512] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200405_12",
        SubRegionId = 106301,
        nextQuestIds = T.RT_2
      },
      [20040513] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_200405_13",
        SubRegionId = 106001,
        nextQuestId = 20040506,
        nextQuestIds = {Success = 20040506}
      }
    },
    StartQuestId = 20040501
  },
  [200406] = {
    EndQuestId = 20040616,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200406,
    Quests = {
      [20040601] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040601",
        SubRegionId = 106001,
        nextQuestId = 20040602,
        nextQuestIds = {Success = 20040602}
      },
      [20040602] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040602",
        SubRegionId = 106001,
        nextQuestId = 20040603,
        nextQuestIds = {Success = 20040603}
      },
      [20040603] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040603",
        SubRegionId = 106001,
        nextQuestId = 20040604,
        nextQuestIds = {Success = 20040604}
      },
      [20040604] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040604",
        SubRegionId = 106001,
        nextQuestId = 20040605,
        nextQuestIds = {Success = 20040605}
      },
      [20040605] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040605",
        SubRegionId = 106001,
        nextQuestId = 20040606,
        nextQuestIds = {Success = 20040606}
      },
      [20040606] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040606",
        SubRegionId = 106001,
        nextQuestId = 20040607,
        nextQuestIds = {Success = 20040607}
      },
      [20040607] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040607",
        SubRegionId = 106001,
        nextQuestId = 20040612,
        nextQuestIds = {Success = 20040612}
      },
      [20040612] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040612",
        SubRegionId = 106001,
        nextQuestId = 20040613,
        nextQuestIds = {Success = 20040613}
      },
      [20040613] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040613",
        SubRegionId = 106001,
        nextQuestId = 20040616,
        nextQuestIds = {Success = 20040616}
      },
      [20040616] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040615",
        SubRegionId = 106001,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20040601
  },
  [200407] = {
    EndQuestId = 20040705,
    HavePreQuest = true,
    IsMultiEndQuest = false,
    QuestChainId = 200407,
    Quests = {
      [20040700] = {
        IsMultiQuest = false,
        IsPreQuest = true,
        SubRegionId = 106001,
        nextQuestId = 20040701,
        nextQuestIds = {Success = 20040701}
      },
      [20040701] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040701",
        SubRegionId = 106001,
        nextQuestId = 20040702,
        nextQuestIds = {Success = 20040702}
      },
      [20040702] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040702",
        SubRegionId = 106001,
        nextQuestId = 20040703,
        nextQuestIds = {Success = 20040703}
      },
      [20040703] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040703",
        SubRegionId = 106001,
        nextQuestId = 20040704,
        nextQuestIds = {Success = 20040704}
      },
      [20040704] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040704",
        SubRegionId = 106001,
        nextQuestId = 20040705,
        nextQuestIds = {Success = 20040705}
      },
      [20040705] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040705",
        SubRegionId = 106001,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20040700
  },
  [200408] = {
    EndQuestId = 20040817,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 200408,
    Quests = {
      [20040801] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040801",
        SubRegionId = 106001,
        SuccQuestDeliver = T.RT_8,
        nextQuestId = 20040802,
        nextQuestIds = {Success = 20040802}
      },
      [20040802] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040802",
        SubRegionId = 106301,
        nextQuestId = 20040803,
        nextQuestIds = {Success = 20040803}
      },
      [20040803] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040803",
        SubRegionId = 106301,
        nextQuestId = 20040805,
        nextQuestIds = {Success = 20040805}
      },
      [20040805] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040805",
        SubRegionId = 106301,
        nextQuestId = 20040806,
        nextQuestIds = {Success = 20040806}
      },
      [20040806] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040806",
        SubRegionId = 106301,
        nextQuestId = 20040807,
        nextQuestIds = {Success = 20040807}
      },
      [20040807] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040807",
        SubRegionId = 106301,
        nextQuestId = 20040808,
        nextQuestIds = {Success = 20040808}
      },
      [20040808] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040808",
        SubRegionId = 106301,
        nextQuestId = 20040809,
        nextQuestIds = {Success = 20040809}
      },
      [20040809] = {
        IsBacktrack = false,
        IsMultiQuest = true,
        QuestDeatil = "Description_20040809",
        SubRegionId = 106001,
        nextQuestId = 20040810,
        nextQuestIds = {
          ["分支一：如果上文选择了放过罗连特，让艾森巴恩做好准备"] = 20040810,
          ["分支二：如果上文选择了不放过罗连特"] = 20040811
        }
      },
      [20040810] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040810",
        SubRegionId = 106001,
        nextQuestId = 20040812,
        nextQuestIds = {Success = 20040812}
      },
      [20040811] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040811",
        SubRegionId = 106001,
        nextQuestId = 20040813,
        nextQuestIds = {Success = 20040813}
      },
      [20040812] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040812",
        SubRegionId = 106001,
        nextQuestId = 20040814,
        nextQuestIds = T.RT_35
      },
      [20040813] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040813",
        SubRegionId = 106001,
        nextQuestId = 20040814,
        nextQuestIds = T.RT_35
      },
      [20040814] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040814",
        SubRegionId = 106001,
        nextQuestId = 20040816,
        nextQuestIds = {Success = 20040816}
      },
      [20040816] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040816",
        SubRegionId = 106001,
        SuccQuestDeliver = T.RT_8,
        nextQuestId = 20040817,
        nextQuestIds = {Success = 20040817}
      },
      [20040817] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Description_20040817",
        SubRegionId = 106301,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 20040801
  },
  [400101] = {
    EndQuestId = 4001011,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400101,
    Quests = {
      [4001011] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_400101",
        SubRegionId = 101103,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 4001011
  },
  [400102] = {
    EndQuestId = 4001021,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400102,
    Quests = {
      [4001021] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_400102",
        SubRegionId = 101103,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 4001021
  },
  [400103] = {
    EndQuestId = 4001031,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400103,
    Quests = {
      [4001031] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_400103",
        SubRegionId = 101103,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 4001031
  },
  [400104] = {
    EndQuestId = 4001041,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400104,
    Quests = {
      [4001041] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_400104",
        SubRegionId = 101103,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 4001041
  },
  [400105] = {
    EndQuestId = 4001051,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400105,
    Quests = {
      [4001051] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_400105",
        SubRegionId = 101103,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 4001051
  },
  [400106] = {
    EndQuestId = 4001061,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400106,
    Quests = {
      [4001061] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_400106",
        SubRegionId = 101103,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 4001061
  },
  [400107] = {
    EndQuestId = 4001071,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400107,
    Quests = {
      [4001071] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "QuestDesc_400107",
        SubRegionId = 101103,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 4001071
  },
  [400111] = {
    EndQuestId = 40011107,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400111,
    Quests = {
      [40011101] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400111_1",
        SubRegionId = 101107,
        nextQuestId = 40011102,
        nextQuestIds = {Success = 40011102}
      },
      [40011102] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400111_2",
        SubRegionId = 210101,
        nextQuestId = 40011103,
        nextQuestIds = {Success = 40011103}
      },
      [40011103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400111_3",
        SubRegionId = 101101,
        nextQuestId = 40011104,
        nextQuestIds = {Success = 40011104}
      },
      [40011104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400111_4",
        SubRegionId = 101103,
        nextQuestId = 40011105,
        nextQuestIds = {Success = 40011105}
      },
      [40011105] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400111_5",
        SubRegionId = 101103,
        nextQuestId = 40011106,
        nextQuestIds = {Success = 40011106}
      },
      [40011106] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400111_6",
        SubRegionId = 101101,
        nextQuestId = 40011107,
        nextQuestIds = {Success = 40011107}
      },
      [40011107] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400111_7",
        SubRegionId = 101901,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40011101
  },
  [400121] = {
    EndQuestId = 40012104,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400121,
    Quests = {
      [40012103] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400128_2",
        SubRegionId = 210101,
        nextQuestId = 40012104,
        nextQuestIds = {Success = 40012104}
      },
      [40012104] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400121_1",
        SubRegionId = 100101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40012103
  },
  [400122] = {
    EndQuestId = 40012200,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400122,
    Quests = {
      [40012200] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400122_1",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40012200
  },
  [400123] = {
    EndQuestId = 40012300,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400123,
    Quests = {
      [40012300] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400123_1",
        SubRegionId = 101103,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40012300
  },
  [400124] = {
    EndQuestId = 40012400,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400124,
    Quests = {
      [40012400] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400124_1",
        SubRegionId = 101703,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40012400
  },
  [400125] = {
    EndQuestId = 40012500,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400125,
    Quests = {
      [40012500] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400125_1",
        SubRegionId = 101901,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40012500
  },
  [400126] = {
    EndQuestId = 40012600,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400126,
    Quests = {
      [40012600] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400126_1",
        SubRegionId = 104110,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40012600
  },
  [400127] = {
    EndQuestId = 40012700,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400127,
    Quests = {
      [40012700] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400127_1",
        SubRegionId = 104506,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40012700
  },
  [400128] = {
    EndQuestId = 40012802,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400128,
    Quests = {
      [40012800] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400128_1",
        SubRegionId = 101101,
        nextQuestId = 40012801,
        nextQuestIds = {Success = 40012801}
      },
      [40012801] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400128_1",
        SubRegionId = 101101,
        nextQuestId = 40012802,
        nextQuestIds = {Success = 40012802}
      },
      [40012802] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400128_2",
        SubRegionId = 210101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40012800
  },
  [400129] = {
    EndQuestId = 40012900,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400129,
    Quests = {
      [40012900] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400129_1",
        SubRegionId = 101101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40012900
  },
  [400130] = {
    EndQuestId = 40013000,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400130,
    Quests = {
      [40013000] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400130_1",
        SubRegionId = 106001,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40013000
  },
  [400131] = {
    EndQuestId = 40013100,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400131,
    Quests = {
      [40013100] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400131_1",
        SubRegionId = 106001,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40013100
  },
  [400132] = {
    EndQuestId = 40013200,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400132,
    Quests = {
      [40013200] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400132_1",
        SubRegionId = 106301,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40013200
  },
  [400133] = {
    EndQuestId = 40013300,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400133,
    Quests = {
      [40013300] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400133_1",
        SubRegionId = 107101,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40013300
  },
  [400134] = {
    EndQuestId = 40013400,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400134,
    Quests = {
      [40013400] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400134_1",
        SubRegionId = 107001,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40013400
  },
  [400135] = {
    EndQuestId = 40013500,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400135,
    Quests = {
      [40013500] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400135_1",
        SubRegionId = 107001,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40013500
  },
  [400136] = {
    EndQuestId = 40013600,
    HavePreQuest = false,
    IsMultiEndQuest = false,
    QuestChainId = 400136,
    Quests = {
      [40013600] = {
        IsBacktrack = false,
        IsMultiQuest = false,
        QuestDeatil = "Content_400136_1",
        SubRegionId = 107201,
        nextQuestIds = T.RT_2
      }
    },
    StartQuestId = 40013600
  }
})
