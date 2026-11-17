local T = {}
T.RT_1 = {210, 101}
T.RT_2 = {215}
T.RT_3 = {101}
T.RT_4 = {99, 100}
T.RT_5 = {7001001}
T.RT_6 = {111, 110}
T.RT_7 = {99}
T.RT_8 = {211}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("ShopTabSub", {
  [1101] = {
    MainTabId = 110,
    SubName = "UI_SHOP_MAINTAB_PAY",
    SubTabId = 1101,
    TabCoin = T.RT_4,
    TabType = "Pay"
  },
  [1208] = {
    MainTabId = 120,
    ReddotNode = "Shop_Skin_1",
    SubName = "UI_SHOP_SUBTAB_SKIN",
    SubTabId = 1208,
    TabCoin = T.RT_4,
    TabType = "Skin"
  },
  [1209] = {
    MainTabId = 120,
    ReddotNode = "Shop_Skin_2",
    SubName = "UI_Mount",
    SubTabId = 1209,
    TabCoin = T.RT_4,
    TabType = "Normal"
  },
  [1210] = {
    MainTabId = 120,
    ReddotNode = "Shop_Skin_3",
    SubName = "UI_SHOP_MAINTAB_ACCESSORY_Head",
    SubTabId = 1210,
    TabCoin = T.RT_4,
    TabType = "Skin"
  },
  [1211] = {
    MainTabId = 120,
    ReddotNode = "Shop_Skin_4",
    SubName = "UI_SHOP_MAINTAB_ACCESSORY_Body",
    SubTabId = 1211,
    TabCoin = T.RT_4,
    TabType = "Skin"
  },
  [1212] = {
    MainTabId = 120,
    ReddotNode = "Shop_Skin_6",
    SubName = "UI_SHOP_MAINTAB_ACCESSORY_WEAPON",
    SubTabId = 1212,
    TabCoin = T.RT_4,
    TabType = "Skin"
  },
  [1213] = {
    MainTabId = 120,
    ReddotNode = "Shop_Skin_5",
    SubName = "UI_SHOP_MAINTAB_ACCESSORY_EFFECT",
    SubTabId = 1213,
    TabCoin = T.RT_4,
    TabType = "Skin"
  },
  [1401] = {
    MainTabId = 140,
    ReddotNode = "Shop_Gacha_Higth",
    SubName = "UI_SHOP_SUBTAB_NAME_SPPrism",
    SubTabId = 1401,
    TabCoin = T.RT_6,
    TabType = "Normal"
  },
  [1402] = {
    MainTabId = 140,
    ReddotNode = "Shop_Gacha_Mid",
    SubName = "UI_SHOP_SUBTAB_NAME_ReSPPrism",
    SubTabId = 1402,
    TabCoin = T.RT_6,
    TabType = "Normal"
  },
  [1403] = {
    MainTabId = 140,
    ReddotNode = "Shop_Gacha_Low",
    SubName = "UI_SHOP_SUBTAB_NAME_Prism",
    SubTabId = 1403,
    TabCoin = {110},
    TabType = "Normal"
  },
  [1500] = {
    MainTabId = 150,
    ReddotNode = "Shop_Item_Yueshijingpei",
    SubName = "UI_SHOP_SUBTAB_NAME_YUESHIJINGPEI",
    SubTabId = 1500,
    TabCoin = T.RT_7,
    TabType = "Normal"
  },
  [1501] = {
    MainTabId = 150,
    ReddotNode = "Shop_Item_Yueshi",
    SubName = "UI_SHOP_SUBTAB_NAME_YUESHITAB",
    SubTabId = 1501,
    TabCoin = {100},
    TabType = "Normal"
  },
  [1502] = {
    MainTabId = 150,
    ReddotNode = "Shop_Item_CharPiece",
    SubName = "UI_SHOP_SUBTAB_NAME_CHARPIECE",
    SubTabId = 1502,
    TabCoin = T.RT_7,
    TabType = "Normal"
  },
  [1503] = {
    MainTabId = 150,
    ReddotNode = "Shop_Item_Weapon",
    SubName = "UI_SHOP_SUBTAB_NAME_WEAPON",
    SubTabId = 1503,
    TabCoin = T.RT_7,
    TabType = "Normal"
  },
  [1601] = {
    MainTabId = 160,
    ReddotNode = "Shop_Pack_Limit",
    SubName = "UI_SHOP_MAINTAB_PACK_LIMIT",
    SubTabId = 1601,
    TabCoin = T.RT_4,
    TabType = "Pack"
  },
  [1604] = {
    MainTabId = 160,
    ReddotNode = "Shop_Pack_Month",
    SubName = "UI_SHOP_MAINTAB_PACK_MONTH",
    SubTabId = 1604,
    TabCoin = T.RT_4,
    TabType = "Pack"
  },
  [1605] = {
    MainTabId = 160,
    ReddotNode = "Shop_Pack_Week",
    SubName = "UI_SHOP_MAINTAB_PACK_WEEK",
    SubTabId = 1605,
    TabCoin = T.RT_4,
    TabType = "Pack"
  },
  [1606] = {
    MainTabId = 160,
    ReddotNode = "Shop_Pack_Item",
    SubName = "UI_SHOP_MAINTAB_PACK_ITEM",
    SubTabId = 1606,
    TabCoin = T.RT_4,
    TabType = "Pack"
  },
  [1701] = {
    MainTabId = 170,
    SubName = "UI_SHOP_MAINTAB_BANNER",
    SubTabId = 1701,
    TabCoin = T.RT_4,
    TabType = "Banner"
  },
  [1801] = {
    ConditionId = "SecretLetterShopTab",
    MainTabId = 180,
    ReddotNode = "Shop_Walnut_1",
    SubName = "UI_Armory_Char",
    SubTabId = 1801,
    TabCoin = T.RT_8,
    TabType = "CharWalnut"
  },
  [1802] = {
    ConditionId = "SecretLetterShopTab",
    MainTabId = 180,
    ReddotNode = "Shop_Walnut_2",
    SubName = "UI_SHOP_SUBTAB_NAME_WEAPON",
    SubTabId = 1802,
    TabCoin = T.RT_8,
    TabType = "WeaponWalnut"
  },
  [1803] = {
    ConditionId = "SecretLetterShopTab",
    MainTabId = 180,
    ReddotNode = "Shop_Walnut_3",
    SubName = "UI_Armory_Mod",
    SubTabId = 1803,
    TabCoin = T.RT_8,
    TabType = "ModWalnut"
  },
  [2001] = {
    MainTabId = 200,
    SubName = "UI_SHOP_MAINTAB_COMPLEX_1",
    SubTabId = 2001,
    TabCoin = T.RT_4,
    TabType = "Complex"
  },
  [2002] = {
    ConditionId = "Rouge",
    MainTabId = 200,
    SubName = "UI_SHOP_MAINTAB_COMPLEX_2",
    SubTabId = 2002,
    TabCoin = T.RT_4,
    TabType = "Complex",
    UnlockHide = true
  },
  [2003] = {
    ConditionId = "RegionalShopTab",
    MainTabId = 200,
    SubName = "UI_SHOP_MAINTAB_COMPLEX_3",
    SubTabId = 2003,
    TabCoin = T.RT_4,
    TabType = "Complex",
    UnlockHide = true
  },
  [7010] = {
    MainTabId = 701,
    SubName = "UI_SHOP_TAB_ExploreBadge_Prologue",
    SubTabId = 7010,
    TabCoin = {29001},
    TabType = "Normal"
  },
  [7020] = {
    MainTabId = 702,
    SubName = "UI_SHOP_TAB_ExploreBadge_Chapter01",
    SubTabId = 7020,
    TabCoin = {29002},
    TabType = "Normal"
  },
  [7030] = {
    ConditionId = "LonzaFortressShopTab",
    MainTabId = 703,
    SubName = "UI_SHOP_TAB_ExploreBadge_EXChapter01",
    SubTabId = 7030,
    TabCoin = {29003},
    TabType = "Normal",
    UnlockHide = true
  },
  [7040] = {
    ConditionId = "YanjinduShopTab",
    MainTabId = 704,
    SubName = "UI_SHOP_TAB_ExploreBadge_East01",
    SubTabId = 7040,
    TabCoin = {29004},
    TabType = "Normal",
    UnlockHide = true
  },
  [7050] = {
    ConditionId = "HaoJingShopTab",
    MainTabId = 705,
    SubName = "UI_SHOP_TAB_ExploreBadge_East02",
    SubTabId = 7050,
    TabCoin = {29006},
    TabType = "Normal",
    UnlockHide = true
  },
  [7060] = {
    ConditionId = "FTShopTab",
    MainTabId = 706,
    SubName = "UI_SHOP_TAB_ExploreBadge_FT",
    SubTabId = 7060,
    TabCoin = {29007},
    TabType = "Normal",
    UnlockHide = true
  },
  [8010] = {
    MainTabId = 801,
    SubName = "UI_SHOP_SUBTAB_NAME_FISHING",
    SubTabId = 8010,
    TabCoin = T.RT_1,
    TabType = "Normal"
  },
  [8011] = {
    MainTabId = 801,
    SubName = "UI_SHOP_MAINTAB_ITEM",
    SubTabId = 8011,
    TabCoin = T.RT_1,
    TabType = "Normal"
  },
  [8020] = {
    ConditionId = "YanjinduShopTab",
    MainTabId = 802,
    SubName = "UI_SHOP_SUBTAB_NAME_FISHING",
    SubTabId = 8020,
    TabCoin = T.RT_1,
    TabType = "Normal",
    UnlockHide = true
  },
  [8021] = {
    ConditionId = "YanjinduShopTab",
    MainTabId = 802,
    SubName = "UI_SHOP_MAINTAB_ITEM",
    SubTabId = 8021,
    TabCoin = T.RT_1,
    TabType = "Normal",
    UnlockHide = true
  },
  [99010] = {
    MainTabId = 9901,
    SubName = "MAIN_UI_SHOP",
    SubTabId = 99010,
    TabCoin = T.RT_3,
    TabType = "Normal"
  },
  [100001] = {
    MainTabId = 10000,
    SubName = "Abyss_ExchangeStore",
    SubTabId = 100001,
    TabCoin = {214},
    TabType = "Normal"
  },
  [100011] = {
    MainTabId = 10001,
    SubName = "HuaxuEventShop",
    SubTabId = 100011,
    TabCoin = T.RT_1,
    TabType = "Normal"
  },
  [100021] = {
    MainTabId = 10002,
    SubName = "UI_SHOP_ROGUE_ITEM",
    SubTabId = 100021,
    TabCoin = T.RT_2,
    TabType = "Normal"
  },
  [100022] = {
    MainTabId = 10002,
    SubName = "UI_SHOP_MOD_MELEEUWEAPON",
    SubTabId = 100022,
    TabCoin = T.RT_2,
    TabType = "Normal"
  },
  [100023] = {
    MainTabId = 10002,
    SubName = "UI_SHOP_MOD_RANGEUWEAPON",
    SubTabId = 100023,
    TabCoin = T.RT_2,
    TabType = "Normal"
  },
  [100031] = {
    MainTabId = 10003,
    SubName = "UI_SHOP_MAINTAB_MOD",
    SubTabId = 100031,
    TabCoin = {216},
    TabType = "Normal"
  },
  [100032] = {
    MainTabId = 10003,
    SubName = "UI_Pet",
    SubTabId = 100032,
    TabCoin = {226, 227},
    TabType = "Normal"
  },
  [100041] = {
    MainTabId = 10004,
    SubName = "RaidDungeon_Shop_Name",
    SubTabId = 100041,
    TabCoin = {220},
    TabType = "Normal"
  },
  [100051] = {
    MainTabId = 10005,
    SubName = "HuaxuExploreShop",
    SubTabId = 100051,
    TabCoin = {29005},
    TabType = "Normal"
  },
  [100061] = {
    MainTabId = 10006,
    SubName = "UI_AutoChess_ShopName",
    SubTabId = 100061,
    TabCoin = {225},
    TabType = "Normal"
  },
  [100071] = {
    MainTabId = 10007,
    SubName = "UI_SoloTreasureShop",
    SubTabId = 100071,
    TabCoin = {6000004},
    TabType = "Normal"
  },
  [100081] = {
    MainTabId = 10008,
    SubName = "Event_FreeAppearance_tittle01",
    SubTabId = 100081,
    TabCoin = {223},
    TabType = "Normal"
  },
  [100091] = {
    MainTabId = 10009,
    SubName = "UI_GuildShop",
    SubTabId = 100091,
    TabCoin = {4006},
    TabType = "Normal"
  },
  [100101] = {
    MainTabId = 10010,
    SubName = "UI_AppearenceShop",
    SubTabId = 100101,
    TabCoin = {112},
    TabType = "Normal"
  },
  [100111] = {
    MainTabId = 10011,
    SubName = "RaceLotteryShop",
    SubTabId = 100111,
    TabCoin = {10302501},
    TabType = "Normal"
  },
  [100121] = {
    MainTabId = 10012,
    SubName = "UI_Play_TreasureHunt_Shop",
    SubTabId = 100121,
    TabCoin = {6000006},
    TabType = "Normal"
  },
  [100131] = {
    ConditionId = "IronMode",
    MainTabId = 10013,
    SubName = "UI_Play_IronModeShop1",
    SubTabId = 100131,
    TabCoin = {15039},
    TabType = "Normal"
  },
  [100132] = {
    ConditionId = "IronMode",
    MainTabId = 10013,
    SubName = "UI_Play_IronModeShop2",
    SubTabId = 100132,
    TabCoin = {15040},
    TabType = "Normal"
  },
  [100141] = {
    MainTabId = 10014,
    SubName = "UI_MonsterDuelShop",
    SubTabId = 100141,
    TabCoin = T.RT_3,
    TabType = "Normal"
  },
  [100151] = {
    MainTabId = 10015,
    SubName = "Event_FreeAppearance_tittle01",
    SubTabId = 100151,
    TabCoin = {224},
    TabType = "Normal"
  },
  [100161] = {
    MainTabId = 10016,
    SubName = "UI_DNASeasonQuest_Shop",
    SubTabId = 100161,
    TabCoin = T.RT_4,
    TabType = "Normal"
  },
  [100171] = {
    MainTabId = 10017,
    SubName = "UI_DNASeason_GemShop_1",
    SubTabId = 100171,
    TabCoin = T.RT_5,
    TabType = "Normal"
  },
  [100172] = {
    MainTabId = 10017,
    SubName = "UI_DNASeason_GemShop_2",
    SubTabId = 100172,
    TabCoin = T.RT_5,
    TabType = "Normal"
  },
  [100173] = {
    MainTabId = 10017,
    SubName = "UI_DNASeason_GemShop_3",
    SubTabId = 100173,
    TabCoin = T.RT_5,
    TabType = "Normal"
  },
  [100174] = {
    MainTabId = 10017,
    SubName = "UI_DNASeason_GemShop_4",
    SubTabId = 100174,
    TabCoin = T.RT_5,
    TabType = "Normal"
  },
  [100175] = {
    MainTabId = 10017,
    SubName = "UI_DNASeason_GemShop_5",
    SubTabId = 100175,
    TabCoin = T.RT_5,
    TabType = "Normal"
  },
  [100176] = {
    MainTabId = 10017,
    SubName = "UI_DNASeason_GemShop_6",
    SubTabId = 100176,
    TabCoin = T.RT_5,
    TabType = "Normal"
  },
  [900011] = {
    MainTabId = 90001,
    SubName = "UI_SHOP_SUBTAB_SKIN",
    SubTabId = 900011,
    TabCoin = T.RT_4,
    TabType = "Skin"
  },
  [900012] = {
    MainTabId = 90002,
    SubName = "UI_Mount",
    SubTabId = 900012,
    TabCoin = T.RT_4,
    TabType = "Skin"
  },
  [900013] = {
    MainTabId = 90003,
    SubName = "UI_SHOP_MAINTAB_ACCESSORY_Head",
    SubTabId = 900013,
    TabCoin = T.RT_4,
    TabType = "Skin"
  },
  [900014] = {
    MainTabId = 90004,
    SubName = "UI_SHOP_MAINTAB_ACCESSORY_Body",
    SubTabId = 900014,
    TabCoin = T.RT_4,
    TabType = "Skin"
  },
  [900015] = {
    MainTabId = 90005,
    SubName = "UI_SHOP_MAINTAB_ACCESSORY_WEAPON",
    SubTabId = 900015,
    TabCoin = T.RT_4,
    TabType = "Normal"
  },
  [900016] = {
    MainTabId = 90006,
    SubName = "UI_SHOP_MAINTAB_ACCESSORY_EFFECT",
    SubTabId = 900016,
    TabCoin = T.RT_4,
    TabType = "Skin"
  }
})
