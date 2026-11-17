local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("Shop", {
  AbyssShop = {
    MainTabId = {10000},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_Abyss.WBP_Shop_BG_Abyss'",
    ShopName = "Abyss_ExchangeStore",
    ShopUIName = "ShopActivity",
    SystemName = "AbyssShop"
  },
  AccessoryDropShop = {
    MainTabId = {10008},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_Normal.WBP_Shop_BG_Normal'",
    ShopName = "Event_FreeAppearance_tittle01",
    ShopUIName = "ShopActivity",
    SystemName = "AccessoryDropShop"
  },
  AccessoryDropShop2 = {
    MainTabId = {10015},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_AccessoryDrop2.WBP_Shop_BG_AccessoryDrop2'",
    ShopName = "Event_FreeAppearance_tittle01",
    ShopUIName = "ShopActivity",
    SystemName = "AccessoryDropShop2"
  },
  AppearenceShop = {
    MainTabId = {10010},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_Appearence.WBP_Shop_BG_Appearence'",
    ShopName = "UI_AppearenceShop",
    ShopUIName = "ShopActivity",
    SystemName = "AppearenceShop"
  },
  AutoChessShop = {
    MainTabId = {10006},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/AutoChess/WBP_Activity_AutoChess_OverViewBG.WBP_Activity_AutoChess_OverViewBG'",
    ShopName = "UI_AutoChess_ShopName",
    ShopUIName = "ShopActivity",
    SystemName = "AutoChessShop"
  },
  DNASeasonActivityShop = {
    MainTabId = {10017},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_Normal.WBP_Shop_BG_Normal'",
    ShopName = "UI_DNASeasonActivity_Shop",
    ShopUIName = "ShopActivity",
    SystemName = "DNASeasonActivityShop"
  },
  DNASeasonQuestShop = {
    MainTabId = {10016},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Season/Widget/01/WBP_Season_01_ShopBG.WBP_Season_01_ShopBG'",
    ShopName = "UI_DNASeasonQuest_Shop",
    ShopUIName = "ShopActivity",
    SystemName = "DNASeasonQuestShop"
  },
  ExploreBadgeShop = {
    MainTabId = {
      701,
      702,
      703,
      704,
      705,
      706
    },
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_Area.WBP_Shop_BG_Area'",
    ShopName = "UI_SHOP_ExploreBadge",
    ShopUIName = "ShopActivity",
    SpawnNPCId = 920005,
    SystemName = "ExploreBadgeShop"
  },
  FishingShop = {
    MainTabId = {801, 802},
    PlaySystemUIBGM = "event:/bgm/cbt03/0082_system_fishing",
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_Fishing.WBP_Shop_BG_Fishing'",
    ShopName = "UI_SHOP_Fishing",
    ShopUIName = "ShopActivity",
    SpawnNPCId = 900010,
    SystemName = "FishingShop"
  },
  GiftShop = {
    MainTabId = {
      90001,
      90003,
      90004,
      90005,
      90006
    },
    PlaySystemUIBGM = "event:/bgm/1_0/0083_system_shop_normal",
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_Normal.WBP_Shop_BG_Normal'",
    ShopName = "MAIN_UI_SHOP",
    ShopUIName = "ShopMain",
    SystemName = "GiftShop"
  },
  GuildShop = {
    MainTabId = {10009},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_Guild.WBP_Shop_BG_Guild'",
    ShopName = "UI_GuildShop",
    ShopUIName = "ShopActivity",
    SystemName = "GuildShop"
  },
  HuaxuEventShop = {
    MainTabId = {10001},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_Abyss.WBP_Shop_BG_Abyss'",
    ShopName = "HuaxuEventShop",
    ShopUIName = "ShopActivity",
    SystemName = "HuaxuEventShop"
  },
  HuaxuExploreShop = {
    MainTabId = {10005},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_Dongguo.WBP_Shop_BG_Dongguo'",
    ShopName = "HuaxuExploreShop",
    ShopUIName = "ShopActivity",
    SystemName = "HuaxuExploreShop"
  },
  IronModeShop = {
    MainTabId = {10013},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_Iron.WBP_Shop_BG_Iron'",
    ShopName = "UI_Play_IronModeShop",
    ShopUIName = "ShopActivity",
    SystemName = "IronModeShop"
  },
  MonsterDuelShop = {
    MainTabId = {10014},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/AutoChess/WBP_Activity_AutoChess_OverViewBG.WBP_Activity_AutoChess_OverViewBG'",
    ShopName = "UI_MonsterDuelShop",
    ShopUIName = "ShopActivity",
    SystemName = "MonsterDuelShop"
  },
  RaceLotteryShop = {
    MainTabId = {10011},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_Normal.WBP_Shop_BG_Normal'",
    ShopName = "RaceLotteryShop",
    ShopUIName = "ShopActivity",
    SystemName = "RaceLotteryShop"
  },
  RaidShopSeason01 = {
    MainTabId = {10004},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/Shop/ShopBG/WBP_Activity_Shop_BG_GuildWar.WBP_Activity_Shop_BG_GuildWar'",
    ShopName = "RaidDungeon_Shop_Name",
    ShopUIName = "ShopActivity",
    SystemName = "RaidShopSeason01"
  },
  Rouge = {
    MainTabId = {10002},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_Rouge.WBP_Shop_BG_Rouge'",
    ShopName = "Rouge_ExchangeShop",
    ShopUIName = "ShopActivity",
    SystemName = "Rouge"
  },
  Shop = {
    MainTabId = {
      170,
      160,
      150,
      180,
      140,
      120,
      110,
      200
    },
    PlaySystemUIBGM = "event:/bgm/1_0/0083_system_shop_normal",
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_Normal.WBP_Shop_BG_Normal'",
    ShopName = "MAIN_UI_SHOP",
    ShopUIName = "ShopMain",
    SpawnNPCId = 900002,
    SystemName = "Shop"
  },
  SoloTreasurePermShop = {
    MainTabId = {10012},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_SoloTreasure_Permanent.WBP_Shop_BG_SoloTreasure_Permanent'",
    ShopName = "UI_Play_TreasureHunt_Shop",
    ShopUIName = "ShopActivity",
    SystemName = "SoloTreasurePermShop"
  },
  SoloTreasureShop = {
    MainTabId = {10007},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_SoloTreasure.WBP_Shop_BG_SoloTreasure'",
    ShopName = "UI_SoloTreasureShop",
    ShopUIName = "ShopActivity",
    SystemName = "SoloTreasureShop"
  },
  WeeklyDungeonShop = {
    MainTabId = {10003},
    ShopBgBPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/BG/WBP_Shop_BG_Mod.WBP_Shop_BG_Mod'",
    ShopName = "WeeklyDungeonShop",
    ShopUIName = "ShopActivity",
    SystemName = "WeeklyDungeonShop"
  }
})
