local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("Access", {
  Abyss = {
    AccessKey = "Abyss",
    AccessRule = "Return",
    AccessText = "Abyss_entry",
    UIUnlockRuleId = "Abyss"
  },
  Convert = {
    AccessKey = "Convert",
    AccessText = "UI_Convert_Discription",
    UIUnlockRuleId = "Forging"
  },
  Convert_For_WP = {
    AccessKey = "Convert_For_WP",
    AccessText = "UI_Convert",
    UIUnlockRuleId = "Forging"
  },
  Dungeon = {
    AccessKey = "Dungeon",
    AccessRule = "Return",
    AccessText = "Access_Dungeon",
    UIUnlockRuleId = "Play"
  },
  Dungeon_ModTab_20 = {
    AccessKey = "Dungeon_ModTab_20",
    AccessParam = "UI_DungeonMod_Tab_20",
    AccessText = "UI_Dungeon_Tab_ModDungeon",
    UIUnlockRuleId = "ModDungeon"
  },
  Dungeon_ModTab_30 = {
    AccessKey = "Dungeon_ModTab_30",
    AccessParam = "UI_DungeonMod_Tab_30",
    AccessText = "UI_Dungeon_Tab_ModDungeon",
    UIUnlockRuleId = "ModDungeon"
  },
  Dungeon_ModTab_40 = {
    AccessKey = "Dungeon_ModTab_40",
    AccessParam = "UI_DungeonMod_Tab_40",
    AccessText = "UI_Dungeon_Tab_ModDungeon",
    UIUnlockRuleId = "ModDungeon"
  },
  Dungeon_ModTab_50 = {
    AccessKey = "Dungeon_ModTab_50",
    AccessParam = "UI_DungeonMod_Tab_50",
    AccessText = "UI_Dungeon_Tab_ModDungeon",
    UIUnlockRuleId = "ModDungeon"
  },
  Dungeon_ModTab_55 = {
    AccessKey = "Dungeon_ModTab_55",
    AccessParam = "UI_DungeonMod_Tab_55",
    AccessText = "UI_Dungeon_Tab_ModDungeon",
    UIUnlockRuleId = "ModDungeon"
  },
  Dungeon_ModTab_60 = {
    AccessKey = "Dungeon_ModTab_60",
    AccessParam = "UI_DungeonMod_Tab_60",
    AccessText = "UI_Dungeon_Tab_ModDungeon",
    UIUnlockRuleId = "ModDungeon"
  },
  Dungeon_ModTab_65 = {
    AccessKey = "Dungeon_ModTab_65",
    AccessParam = "UI_DungeonMod_Tab_65",
    AccessText = "UI_Dungeon_Tab_ModDungeon",
    UIUnlockRuleId = "ModDungeon"
  },
  Dungeon_ModTab_70 = {
    AccessKey = "Dungeon_ModTab_70",
    AccessParam = "UI_DungeonMod_Tab_70",
    AccessText = "UI_Dungeon_Tab_ModDungeon",
    UIUnlockRuleId = "ModDungeon"
  },
  Dungeon_ModTab_75 = {
    AccessKey = "Dungeon_ModTab_75",
    AccessParam = "UI_DungeonMod_Tab_75",
    AccessText = "UI_Dungeon_Tab_ModDungeon",
    UIUnlockRuleId = "ModDungeon"
  },
  Dungeon_ModTab_80 = {
    AccessKey = "Dungeon_ModTab_80",
    AccessParam = "UI_DungeonMod_Tab_80",
    AccessText = "UI_Dungeon_Tab_ModDungeon",
    UIUnlockRuleId = "ModDungeon"
  },
  Forging = {
    AccessKey = "Forging",
    AccessText = "MAIN_UI_FORGE02",
    UIUnlockRuleId = "Forging"
  },
  HardBoss = {
    AccessKey = "HardBoss",
    AccessRule = "Return",
    AccessText = "MAIN_UI_HARDBOSS",
    UIUnlockRuleId = "HardBoss"
  },
  Home = {
    AccessKey = "Home",
    AccessText = "UI_HOME_FORGING",
    UIUnlockRuleId = "Home"
  },
  ImpressionShop = {
    AccessKey = "ImpressionShop",
    AccessRule = "Return",
    AccessText = "Access_EggBai"
  },
  MonsterStrong = {
    AccessKey = "MonsterStrong",
    AccessRule = "Return",
    AccessText = "Access_Monster_HardNormal",
    UIUnlockRuleId = "ModDungeon"
  },
  SeasonAbyss = {
    AccessKey = "SeasonAbyss",
    AccessParam = "169",
    AccessRule = "InterfaceJump",
    AccessText = "Text_SeasonAbyss"
  },
  SeasonDepute = {
    AccessKey = "SeasonDepute",
    AccessParam = "164",
    AccessRule = "InterfaceJump",
    AccessText = "Text_SeasonDepute"
  },
  SeasonNestBoss = {
    AccessKey = "SeasonNestBoss",
    AccessParam = "165",
    AccessRule = "InterfaceJump",
    AccessText = "Text_SeasonNestBoss"
  },
  Shop_Abyss = {
    AccessKey = "Shop_Abyss",
    AccessParam = "AbyssShop",
    AccessRule = "Return",
    AccessText = "Abyss_ExchangeStore",
    UIUnlockRuleId = "Abyss"
  },
  Shop_ExploreBadge = {
    AccessKey = "Shop_ExploreBadge",
    AccessParam = "ExploreBadgeShop",
    AccessRule = "Return",
    AccessText = "UI_SHOP_ExploreBadge",
    UIUnlockRuleId = "Shop"
  },
  Shop_Fishing = {
    AccessKey = "Shop_Fishing",
    AccessParam = "FishingShop",
    AccessRule = "Return",
    AccessText = "UI_SHOP_Fishing",
    UIUnlockRuleId = "Shop"
  },
  Shop_Guild = {
    AccessKey = "Shop_Guild",
    AccessParam = "GuildShop",
    AccessRule = "Return",
    AccessText = "UI_GuildShop",
    UIUnlockRuleId = "OpenGuild"
  },
  Shop_HuaxuEvent = {
    AccessKey = "Shop_HuaxuEvent",
    AccessParam = "HuaxuEventShop",
    AccessRule = "Return",
    AccessText = "MAIN_UI_SHOP",
    UIUnlockRuleId = "Shop"
  },
  Shop_Main = {
    AccessKey = "Shop_Main",
    AccessParam = "Shop",
    AccessRule = "Return",
    AccessText = "MAIN_UI_SHOP",
    UIUnlockRuleId = "Shop"
  },
  Shop_Pack = {
    AccessKey = "Shop_Pack",
    AccessRule = "Return",
    AccessText = "MAIN_UI_SHOP",
    UIUnlockRuleId = "Shop"
  },
  Shop_Rouge = {
    AccessKey = "Shop_Rouge",
    AccessParam = "Rouge",
    AccessRule = "Return",
    AccessText = "Rouge_ExchangeShop",
    UIUnlockRuleId = "Rouge"
  },
  Shop_SoloTreasure = {
    AccessKey = "Shop_SoloTreasure",
    AccessParam = "SoloTreasureShop",
    AccessRule = "Return",
    AccessText = "UI_SoloTreasure_EventShop",
    UIUnlockRuleId = "Shop"
  },
  Text_Abyss = {
    AccessKey = "Text_Abyss",
    AccessParam = "14",
    AccessRule = "InterfaceJump",
    AccessText = "Abyss_entry"
  },
  Text_Achievement = {
    AccessKey = "Text_Achievement",
    AccessText = "MAIN_UI_ACHIEVEMENT"
  },
  Text_CBT2 = {
    AccessKey = "Text_CBT2",
    AccessText = "Access_CBT2"
  },
  Text_Collecting = {
    AccessKey = "Text_Collecting",
    AccessText = "Access_Collecting"
  },
  Text_Collecting_BHCZ = {
    AccessKey = "Text_Collecting_BHCZ",
    AccessText = "Access_Collecting_BHCZ"
  },
  Text_Collecting_CZDX = {
    AccessKey = "Text_Collecting_CZDX",
    AccessText = "Access_Collecting_CZDX"
  },
  Text_Collecting_EX01 = {
    AccessKey = "Text_Collecting_EX01",
    AccessText = "Access_Collecting_EX01"
  },
  Text_Collecting_East01 = {
    AccessKey = "Text_Collecting_East01",
    AccessText = "Access_Collecting_East01"
  },
  Text_Collecting_East02 = {
    AccessKey = "Text_Collecting_East02",
    AccessText = "Access_Collecting_East02"
  },
  Text_Collecting_East03 = {
    AccessKey = "Text_Collecting_East03",
    AccessText = "Access_Collecting_East03"
  },
  Text_Collecting_East04 = {
    AccessKey = "Text_Collecting_East04",
    AccessText = "Access_Collecting_East04"
  },
  Text_Collecting_East05 = {
    AccessKey = "Text_Collecting_East05",
    AccessText = "Access_Collecting_East05"
  },
  Text_Collecting_East06 = {
    AccessKey = "Text_Collecting_East06",
    AccessText = "Access_Collecting_East06"
  },
  Text_Collecting_East07 = {
    AccessKey = "Text_Collecting_East07",
    AccessText = "Access_Collecting_East07"
  },
  Text_Collecting_East08 = {
    AccessKey = "Text_Collecting_East08",
    AccessText = "Access_Collecting_East08"
  },
  Text_Collecting_East09 = {
    AccessKey = "Text_Collecting_East09",
    AccessText = "Access_Collecting_East09"
  },
  Text_Collecting_Icelake01 = {
    AccessKey = "Text_Collecting_Icelake01",
    AccessText = "Access_Collecting_Icelake01"
  },
  Text_Collecting_Icelake02 = {
    AccessKey = "Text_Collecting_Icelake02",
    AccessText = "Access_Collecting_Icelake02"
  },
  Text_Collecting_Icelake03 = {
    AccessKey = "Text_Collecting_Icelake03",
    AccessText = "Access_Collecting_Icelake03"
  },
  Text_Collecting_Icelake04 = {
    AccessKey = "Text_Collecting_Icelake04",
    AccessText = "Access_Collecting_Icelake04"
  },
  Text_Collecting_Kuangkeng = {
    AccessKey = "Text_Collecting_Kuangkeng",
    AccessText = "Access_Collecting_Kuangkeng"
  },
  Text_Collecting_Lxzs01 = {
    AccessKey = "Text_Collecting_Lxzs01",
    AccessText = "Access_Collecting_Lxzs01"
  },
  Text_Collecting_Lxzs02 = {
    AccessKey = "Text_Collecting_Lxzs02",
    AccessText = "Access_Collecting_Lxzs02"
  },
  Text_Collecting_Lxzx = {
    AccessKey = "Text_Collecting_Lxzx",
    AccessText = "Access_Collecting_Lxzx"
  },
  Text_Collecting_Prologue01 = {
    AccessKey = "Text_Collecting_Prologue01",
    AccessText = "Access_Collecting_Prologue01"
  },
  Text_Collecting_Prologue02 = {
    AccessKey = "Text_Collecting_Prologue02",
    AccessText = "Access_Collecting_Prologue02"
  },
  Text_Collecting_Prologue03 = {
    AccessKey = "Text_Collecting_Prologue03",
    AccessText = "Access_Collecting_Prologue03"
  },
  Text_Collecting_Sew = {
    AccessKey = "Text_Collecting_Sew",
    AccessText = "Access_Collecting_Sew"
  },
  Text_DAILYGOAL = {
    AccessKey = "Text_DAILYGOAL",
    AccessParam = "31",
    AccessRule = "InterfaceJump",
    AccessText = "MAIN_UI_DAILYGOAL"
  },
  Text_Dungeon = {
    AccessKey = "Text_Dungeon",
    AccessText = "UI_Dungeon_TabName"
  },
  Text_Event = {
    AccessKey = "Text_Event",
    AccessText = "MAIN_UI_GAMEEVENT"
  },
  Text_Fish = {
    AccessKey = "Text_Fish",
    AccessText = "UI_CONFIRM_FISHING"
  },
  Text_Gacha = {
    AccessKey = "Text_Gacha",
    AccessText = "MAIN_UI_GACHA",
    UIUnlockRuleId = "Gacha"
  },
  Text_HardMonster = {
    AccessKey = "Text_HardMonster",
    AccessText = "Access_Monster_HardNormal"
  },
  Text_Headicon = {
    AccessKey = "Text_Headicon",
    AccessText = "Text_Headicon"
  },
  Text_IronSurvival = {
    AccessKey = "Text_IronSurvival",
    AccessText = "Text_IronSurvival"
  },
  Text_IronSurvivalCoin = {
    AccessKey = "Text_IronSurvivalCoin",
    AccessText = "Text_IronSurvivalCoin"
  },
  Text_LevelReward = {
    AccessKey = "Text_LevelReward",
    AccessText = "UI_Player_Level_Reward"
  },
  Text_MONSTERCAMP_Diguo = {
    AccessKey = "Text_MONSTERCAMP_Diguo",
    AccessText = "Text_MONSTERCAMP_Diguo"
  },
  Text_MONSTERCAMP_Dongguo = {
    AccessKey = "Text_MONSTERCAMP_Dongguo",
    AccessText = "Text_MONSTERCAMP_Dongguo"
  },
  Text_MONSTERCAMP_Huishou = {
    AccessKey = "Text_MONSTERCAMP_Huishou",
    AccessText = "Text_MONSTERCAMP_Huishou"
  },
  Text_MONSTERCAMP_Jiaohui = {
    AccessKey = "Text_MONSTERCAMP_Jiaohui",
    AccessText = "Text_MONSTERCAMP_Jiaohui"
  },
  Text_MONSTERCAMP_Tongmeng = {
    AccessKey = "Text_MONSTERCAMP_Tongmeng",
    AccessText = "Text_MONSTERCAMP_Tongmeng"
  },
  ["Text_Mod_1.4Qiyuezhe"] = {
    AccessKey = "Text_Mod_1.4Qiyuezhe",
    AccessText = "Text_Mod_1.4Qiyuezhe"
  },
  Text_Monster = {
    AccessKey = "Text_Monster",
    AccessText = "Access_Monster_Normal"
  },
  Text_MountEvent = {
    AccessKey = "Text_MountEvent",
    AccessText = "Text_MountEvent"
  },
  Text_MountQuest01 = {
    AccessKey = "Text_MountQuest01",
    AccessText = "Text_MountQuest01"
  },
  Text_MountShop = {
    AccessKey = "Text_MountShop",
    AccessText = "Text_MountShop"
  },
  Text_Raid_DungeonReward = {
    AccessKey = "Text_Raid_DungeonReward",
    AccessText = "Access_RaidDungeon"
  },
  Text_Raid_Reward = {
    AccessKey = "Text_Raid_Reward",
    AccessText = "Access_RaidReward"
  },
  Text_ReputationTask = {
    AccessKey = "Text_ReputationTask",
    AccessText = "Text_ReputationTask"
  },
  Text_Rouge = {
    AccessKey = "Text_Rouge",
    AccessParam = "13",
    AccessRule = "InterfaceJump",
    AccessText = "MAIN_UI_ROUGE"
  },
  Text_SHOP_MAINTAB_GACHA = {
    AccessKey = "Text_SHOP_MAINTAB_GACHA",
    AccessText = "Text_SHOP_MAINTAB_GACHA"
  },
  Text_SeasonEquipBreakdown = {
    AccessKey = "Text_SeasonEquipBreakdown",
    AccessText = "Text_SeasonEquipBreakdown"
  },
  Text_SeasonQuest = {
    AccessKey = "Text_SeasonQuest",
    AccessText = "Text_SeasonQuest"
  },
  Text_SellWeapon = {
    AccessKey = "Text_SellWeapon",
    AccessText = "Text_SellWeapon"
  },
  Text_Shop_HuaxuExplore = {
    AccessKey = "Text_Shop_HuaxuExplore",
    AccessText = "Text_HuaxuExploreShop"
  },
  Text_SoldFish = {
    AccessKey = "Text_SoldFish",
    AccessText = "UI_TEXT_SOLDFISH"
  },
  Text_Task = {
    AccessKey = "Text_Task",
    AccessText = "MAIN_UI_QUEST"
  },
  Text_TopLevel = {
    AccessKey = "Text_TopLevel",
    AccessText = "Text_TopLevel"
  },
  Text_WeeklyDungeon = {
    AccessKey = "Text_WeeklyDungeon",
    AccessText = "Text_WeeklyDungeon"
  },
  Text_WeeklyDungeon_Pet = {
    AccessKey = "Text_WeeklyDungeon_Pet",
    AccessText = "Text_WeeklyDungeon_Pet"
  },
  Walnut = {
    AccessKey = "Walnut",
    AccessRule = "Return",
    AccessText = "MAIN_UI_WALNUTBAG",
    UIUnlockRuleId = "WalnutBag"
  }
})
