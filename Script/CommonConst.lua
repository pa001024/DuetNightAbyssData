local CommonConst = {
  CONN_TYPE_NORMAL = 1,
  CONN_TYPE_REQUEST_AVATAR = 2,
  ConnectServerRequestType = {
    NEW_CONNECTION = 0,
    RE_CONNECTION = 1,
    BIND_AVATAR = 2,
    DS_NEW_CONNECTION = 3
  },
  ConnectServerReplyType = {
    BUSY = 0,
    CONNECTED = 1,
    RECONNECT_SUCCEEDED = 2,
    RECONNECT_FAILED = 3,
    FORBIDDEN = 4,
    MAX_CONNECTION = 5
  },
  KickAvatarType = {
    KICK_AVATAR_RELAY = 1,
    KICK_AVATAR_FORCE_GM = 2,
    KICK_AVATAR_NONSTOP = 3,
    KICK_AVATAR_BAN = 4,
    KICK_AVATAR_ANTI_DULGENCE = 5,
    KICK_AVATAR_REGISTER_REAL_NAME = 6,
    KICK_AVATAR_FORCE_PATCH = 7,
    KICK_AVATAR_LOADMETAFROMDB_FAIL = 8,
    KICK_AVATAR_CHECK_SCRIPT = 9
  },
  CLIENT_LOSE_DESTROY_DELAY_TIME = 300,
  DEFAULT_SAVE_TIME = 900,
  ConnectTimeout = 5,
  ONLINE_MATCH_TIME = 10,
  ONLINE_TEAM_VOTE_TIME = 10,
  AddCollectorTime = 0.5,
  UpdateCollectorTime = 0.5,
  DeadCollectorTime = 0.5,
  FoolsDayPhotoType = {
    Large = "Large",
    Small = "Small",
    Pixel = "Pixel"
  },
  RewardReason = {
    MonsterDead = "MonsterDead",
    Chest = "Chest",
    BreakableItem = "BreakableItem",
    MonsterAnim = "MonsterAnim",
    PickUp = "PickUp",
    Repeated = "Repeated"
  },
  DropUseEffectType = {
    GetRandomEquip = "GetRandomEquip"
  },
  DSType = {
    Root = 0,
    Child = 1,
    Leaf = 2
  },
  DSRunningStatus = {
    Init = 0,
    Patching = 1,
    Preloading = 2,
    Running = 3,
    Destroyed = 4
  },
  WeaponType = {
    MeleeWeapon = "Melee",
    RangedWeapon = "Ranged",
    UltraWeapon = "Ultra"
  },
  OnlineShowWeapon = {Melee = "Melee", Ranged = "Ranged"},
  ItemType = {
    HeadFrame = "HeadFrame",
    Resource = "Resource",
    Material = "Material",
    GetThenUse = "GetThenUse"
  },
  SkillType = {
    WeaponPassive = "WeaponPassive"
  },
  DungeonNetMode = {
    Standalone = 1,
    DedicatedServer = 2,
    ListenServer = 3
  },
  H5RwardOpenDay = {
    2025,
    10,
    30,
    12,
    0,
    0
  },
  H5RwardCloseDay = {
    2025,
    11,
    28,
    5,
    0,
    0
  },
  ServerControlGameLevelType = {IronSurvival = true},
  DungeonUINameMap = {
    Survival = "DungenonSurviveFloat",
    SurvivalPro = "DungenonSurviveFloat",
    SurvivalMini = "DungenonSurviveFloat",
    SurvivalMiniPro = "DungenonSurviveFloat",
    IronSurvival = "DungenonSurviveFloat",
    Defence = "DungenonDefenseFloat",
    DefenceMove = "DungenonDefenseFloat",
    DefencePro = "DungenonDefenseProFloat",
    Capture = "DungeonCaptureFloat",
    Training = "Disable",
    Hijack = "DungeonHijackFloat",
    Sabotage = "DungeonSabotageFloat",
    SabotagePro = "Disable",
    Exterminate = "DungeonExterminateFloat",
    ExtermPro = "DungeonExterminateFloat",
    Excavation = "DungenonExcavation",
    Rescue = "DungeonRescueFloat",
    Temple = "DungeonTempleFloat",
    Party = "DungeonTempleFloat",
    Synthesis = "DungenonDefenseFloat",
    Rouge = "Rouge_BattleProgress",
    Abyss = "Abyss_BattleProgress",
    Trial = "Trial_BattleProgress",
    MultiDestroy = "RegionMultiDestroyProgress",
    CoDefence = "RegionCoDefenceProgress",
    HardBossDg = "Disable",
    HardBossEvent = "Disable",
    NestBoss = "Disable",
    SoloRaid = "WidgetUI",
    MonsterRush = "WidgetUI",
    AutoChess = "Disable",
    SoloTreasure = "SoloTreasureCountDownTip",
    SynthesisII = "DungenonDefenseFloat",
    WeaponVerify = "DungeonTempleFloat",
    Rift = "WidgetUI"
  },
  DungeonEMWidgetUINameMap = {
    SoloRaid = "SoloRaidScore",
    MonsterRush = {
      "WuyoushengProgressHud",
      "WuyoushengTopContent"
    },
    Rift = "DungeonRiftHud"
  },
  DungeonType = {
    Survival = "Survival",
    Defence = "Defence",
    Excavation = "Excavation",
    Capture = "Capture",
    Temple = "Temple",
    Training = "Training",
    Rouge = "Rouge",
    Trial = "Trial",
    Abyss = "Abyss",
    Party = "Party",
    Paotai = "Paotai",
    FeiNa = "FeinaEvent",
    MonsterRush = "MonsterRush",
    HardBossDg = "HardBossDg",
    HardBossEvent = "HardBossEvent",
    SoloRaid = "SoloRaid",
    AutoChess = "AutoChess",
    SoloTreasure = "SoloTreasure",
    AsyncCombat = "AsyncCombat",
    WeaponVerify = "WeaponVerify",
    Rift = "Rift",
    NestBoss = "NestBoss"
  },
  DoorGuideDisabledDungeonTypes = {Rift = true},
  DNARiftFloorType = {Material = 1, Ranking = 2},
  DNARiftMonsterTag = {
    Strong = "Mon.Strong",
    Elite = "Mon.Elite",
    Advanced = "Mon.Advanced"
  },
  DNARiftChallengeType = {Survival = 1, Speed = 2},
  DNARiftChallengeState = {
    Pending = 0,
    Success = 1,
    Failed = 2
  },
  SeasonDungeonResultSource = {
    Client = "Client",
    DedicatedServer = "DedicatedServer",
    Server = "Server"
  },
  SeasonDungeonEndReason = {
    Success = "Success",
    Failure = "Failure",
    Exit = "Exit"
  },
  DNASeasonPlayType = {
    Commission = 1,
    Rift = 2,
    NestBoss = 3
  },
  HardBossEventType = {Reward = "Reward", Challenge = "Challenge"},
  HardBossEventPeriodRewardType = {Day = "Day", Week = "Week"},
  SubRegionType = {Field = "field", Home = "home"},
  BlockLevelUpInfoDungeonType = {
    Temple = true,
    Party = true,
    SoloTreasure = true,
    MonsterRush = true,
    HardBossDg = true
  },
  AvatarStatus = {
    Normal = 1,
    InBigWorld = 2,
    Matching = 3,
    EnterSingleDungeon = 4,
    InSingleDungeon = 5,
    EnterBigWorld = 6,
    InMultiDungeon = 7,
    InHardBoss = 8,
    EnterRougeLike = 9,
    InRougeLike = 10,
    EnterMultiDungeon = 11,
    DynamicEvent = 12,
    InExploreChanllenge = 13,
    InTeam = 14,
    InSpecialQuest = 15,
    InRegionOnline = 16,
    InTheaterPerform = 17,
    InTeamHall = 18
  },
  CommonStatus = {UnLock = 0, Lock = 1},
  AllType = {
    Char = 1,
    Weapon = 2,
    Resource = 3,
    Mod = 4
  },
  GuildSeatType = {
    Character = 1,
    Weapon = 2,
    Action = 3
  },
  GuildSeatPlanMaxCount = 3,
  GuildSeatActionRarity = 6,
  GuildMemberInfoQueryMaxCount = 50,
  GuildSeatCreateType = {Score = 1, Occupy = 2},
  ActorType = {
    Player = 1,
    Monster = 2,
    CombatItemBase = 3
  },
  DataType = {
    Weapon = "Weapon",
    Char = "Char",
    Mod = "Mod",
    Resource = "Resource",
    Skin = "Skin",
    WeaponSkin = "WeaponSkin",
    Hair = "Hair",
    CharAccessory = "CharAccessory",
    WeaponAccessory = "WeaponAccessory",
    Pet = "Pet",
    IronTicket = "IronTicket"
  },
  RegionDataType = {
    [0] = "Mistake",
    [1] = "Common",
    [2] = "Quest",
    [3] = "Rarely",
    [5] = "CommonDaily",
    [6] = "CommonTriduum",
    [7] = "CommonWeekly",
    [8] = "CommonQuest"
  },
  AvatarOnlineStatus = {
    NotInOnline = 0,
    EnteringOnline = 1,
    InOnline = 2,
    LeavingOnline = 3
  },
  FeiNaState = {
    Doing = 0,
    Complete = 1,
    GetReward = 2
  },
  ExploreState = {
    InActive = 0,
    Doing = 1,
    ChallageComplete = 2,
    SpecialActive = 3,
    Complete = 4
  },
  SystemGuideState = {UnFinished = 0, Finished = 1},
  ShopRefreshBeginTime = {
    2023,
    1,
    1,
    5,
    0,
    0
  },
  ShopBannerPCPath = "/Game/UI/WBP/Shop/PC/Banner/",
  ShopBannerMobilePath = "/Game/UI/WBP/Shop/Mobile/Banner/",
  ShopOncePurchaseLimit = 10000000,
  ShoppingCartSystemName = "Shop",
  ShoppingCartPayGoodsId = "com.hero.dna.Pay_ShoppingCartTotal",
  ShoppingCartSdkGoodsId = "999999999",
  ShoppingCartAmountScale = 100,
  ShoppingCartCurrency = {China = "CNY", Global = "USD"},
  ShoppingCartOrderStatus = {
    Pending = 0,
    Processing = 1,
    Success = 2,
    Failed = 3,
    Canceled = 4,
    RefundPending = 5
  },
  PlatinumItemId = 100,
  ExpItemId = 101,
  CharExpItemId = 102,
  MeleeWeaponExpItemId = 103,
  RangedWeaponExpItemId = 104,
  PlayerExpId = 105,
  Coins = {
    Coin1 = 100,
    Coin2 = 101,
    Coin3 = 102,
    Coin4 = 99
  },
  GuildFundsCoin = 4005,
  PhysicalStrengthId = 103,
  CoinsList = {
    100,
    101,
    102,
    99
  },
  MonthlyCard = 121,
  ResourceSType = {
    Fish = "Fish",
    Event = "Event",
    Coin = "Coin",
    Read = "Read",
    PhantomItem = "PhantomItem",
    BattleItem = "BattleItem"
  },
  CorrectReason = {3001, 4001},
  ResUseEffectType = {
    SelectCharacter = "SelectCharacter",
    SelectWeapon = "SelectWeapon",
    SelectPet = "SelectPet",
    SelectResource = "SelectResource",
    ResourcePack = "ResourcePack",
    RandomSelectPack = "RandomSelectPack",
    SelectSkin = "SelectSkin",
    SelectGeneralSkin = "SelectGeneralSkin",
    SelectWeaponSkin = "SelectWeaponSkin",
    SelectCharAccessory = "SelectCharAccessory",
    SelectWeaponAccessory = "SelectWeaponAccessory",
    SelectGestureItem = "SelectGestureItem",
    ChangeName = "ChangeName",
    ChangeGuildName = "ChangeGuildName"
  },
  OptRewardType = {
    Char = "Char",
    Weapon = "Weapon",
    Pet = "Pet",
    Resource = "Resource",
    Skin = "Skin",
    GeneralSkin = "GeneralSkin",
    WeaponSkin = "WeaponSkin",
    CharAccessory = "CharAccessory",
    WeaponAccessory = "WeaponAccessory"
  },
  RougeLikeRoomType = {
    Combat = 1,
    EliteCombat = 2,
    Event = 3,
    Rest = 4,
    Boss = 5
  },
  RougeLikeAwardType = {
    AutoRandomOne = 1,
    ManualRandomThree = 2,
    SpecifyOne = 3
  },
  RougeLikeEventType = {
    DialogueAward = "DialogueAward",
    Battle = "Battle",
    Game = "Game"
  },
  RougeLikeManualType = {
    Blessing = 100002,
    Treasure = 100001,
    Event = 100003,
    StoryEvent = 100004
  },
  RougeLikeStoryEventMoment = {
    PassRoom = 0,
    Win = 1,
    Lose = 2,
    NewStart = 3
  },
  ActionPoint = 103,
  RagdollStateHitFly = 1,
  RagdollStateGrab = 2,
  RagdollStateDead = 3,
  ROLE_Authority = 3,
  ROLE_AutonomousProxy = 2,
  ROLE_SimulatedProxy = 1,
  BOSS_BLOOD_PART_MAX = 5,
  GACHA_PROBABILITY_BASE = 10000,
  GachaRegionId = 101101,
  GachaOneResult = 1,
  GachaTenResults = 10,
  GachaCharType = 0,
  GachaWeaponType = 1,
  GachaRarityMax = 5,
  GachaSelectCount = 6,
  GachaVideoRarity5 = "/Game/Asset/UIVideo/Video_ChouKa_jin.Video_ChouKa_jin",
  GachaVideoRarity4 = "/Game/Asset/UIVideo/Video_ChouKa_zi.Video_ChouKa_zi",
  GachaVideoRarity3 = "/Game/Asset/UIVideo/Video_ChouKa_lan.Video_ChouKa_lan",
  GachaVideoRarity5_Mobile = "/Game/Asset/UIVideo/Video_ChouKa_jin_Mobile.Video_ChouKa_jin_Mobile",
  GachaVideoRarity4_Mobile = "/Game/Asset/UIVideo/Video_ChouKa_zi_Mobile.Video_ChouKa_zi_Mobile",
  GachaVideoRarity3_Mobile = "/Game/Asset/UIVideo/Video_ChouKa_lan_Mobile.Video_ChouKa_lan_Mobile",
  GachaVideoMaleRarity6_PC = "/Game/Asset/UIVideo/Gacha/Gacha_S_Movie_PC.Gacha_S_Movie_PC",
  GachaVideoMaleRarity5_PC = "/Game/Asset/UIVideo/Gacha/Gacha_S_Movie_PC.Gacha_S_Movie_PC",
  GachaVideoMaleRarity4_PC = "/Game/Asset/UIVideo/Gacha/Gacha_R_Movie_PC.Gacha_R_Movie_PC",
  GachaVideoMaleRarity3_PC = "/Game/Asset/UIVideo/Gacha/Gacha_N_Movie_PC.Gacha_N_Movie_PC",
  GachaVideoFemaleRarity6_PC = "/Game/Asset/UIVideo/Gacha/Gacha_S_Movie_PC.Gacha_S_Movie_PC",
  GachaVideoFemaleRarity5_PC = "/Game/Asset/UIVideo/Gacha/Gacha_S_Movie_PC.Gacha_S_Movie_PC",
  GachaVideoFemaleRarity4_PC = "/Game/Asset/UIVideo/Gacha/Gacha_R_Movie_PC.Gacha_R_Movie_PC",
  GachaVideoFemaleRarity3_PC = "/Game/Asset/UIVideo/Gacha/Gacha_N_Movie_PC.Gacha_N_Movie_PC",
  GachaVideoMaleRarity6_Mobile = "/Game/Asset/UIVideo/Gacha/Gacha_S_Movie_Mobile.Gacha_S_Movie_Mobile",
  GachaVideoMaleRarity5_Mobile = "/Game/Asset/UIVideo/Gacha/Gacha_S_Movie_Mobile.Gacha_S_Movie_Mobile",
  GachaVideoMaleRarity4_Mobile = "/Game/Asset/UIVideo/Gacha/Gacha_R_Movie_Mobile.Gacha_R_Movie_Mobile",
  GachaVideoMaleRarity3_Mobile = "/Game/Asset/UIVideo/Gacha/Gacha_N_Movie_Mobile.Gacha_N_Movie_Mobile",
  GachaVideoFemaleRarity6_Mobile = "/Game/Asset/UIVideo/Gacha/Gacha_S_Movie_Mobile.Gacha_S_Movie_Mobile",
  GachaVideoFemaleRarity5_Mobile = "/Game/Asset/UIVideo/Gacha/Gacha_S_Movie_Mobile.Gacha_S_Movie_Mobile",
  GachaVideoFemaleRarity4_Mobile = "/Game/Asset/UIVideo/Gacha/Gacha_R_Movie_Mobile.Gacha_R_Movie_Mobile",
  GachaVideoFemaleRarity3_Mobile = "/Game/Asset/UIVideo/Gacha/Gacha_N_Movie_Mobile.Gacha_N_Movie_Mobile",
  GuideGachaVoice = "voice/$Locale$/story/1002/100127/1910D59A",
  GachaBackgroundAddrPC = "/Game/UI/WBP/Get/Widget/Avatar/",
  GachaBackgroundAddrMobile = "/Game/UI/WBP/Get/Widget/Avatar/",
  GachaJumpToShopMainTabId = 110,
  Sex = {Male = 0, Female = 1},
  RaidDungeonType = {Pre = 1, Formal = 2},
  DynamicQuest_Probability_Head = 1,
  DynamicQuest_Probability_Tail = 100,
  DefaultNotExistQuestChainId = 0,
  ChangeCharQuestChainId = 100201,
  SignBoardUnset = -1,
  SignBoardThird = 3,
  PartySaiQi = 5301,
  Community = {JJJCN = 1, JJJAboard = 4},
  BuffType = {
    Buff = 1,
    Debuff = 2,
    Weakness = 100
  },
  AvatarBuffPermanent = -1,
  NET_PING_TIME = 5,
  NET_DELAY_TIPS_INTERVAL = 2,
  NET_DELAY_TIMEOUT_TIME = 100,
  NET_DELAY_CHECK_INTERVAL = 4,
  NET_Player_UPDATE_INFO = 5,
  TargetTypeRougeLikeFinish = 9001,
  TargetTypeRougeLikeTalentBranch = 9002,
  TargetTypeRougeLikeGetBlessing = 9003,
  TargetTypeRougeLikeGetTreasure = 9004,
  TargetTypeRougeLikeEnterRoom = 9005,
  TargetTypeRougeLikeGetToken = 9006,
  TargetTypeRougeLikeCurrentToken = 9007,
  TargetTypeRougeLikeToken = 9008,
  TargetTypeRougeLikeContract = 9009,
  TargetTypeAvatarLevel = 10001,
  TargetTypeTotalLoginDays = 10002,
  TargetTypeConsecutiveLoginDays = 10003,
  TargetTypeConsumeActionPoint = 10004,
  TargetTypeLoginDay = 10005,
  TargetTypeConsecutiveLoginDayTargetCounter = 10006,
  TargetTypeAccumulatedNumberOfFriendsAdded = 10801,
  TargetTypeGetReource = 10101,
  TargetTypeCostResource = 10102,
  TargetTypeGetResourceSTypeRarity = 10103,
  TargetTypeGetResourceForAutoUseWhenAdd = 10104,
  TargetTypeCostResourceForBattleItem = 10105,
  TargetTypeMosterAll = 10201,
  TargetTypeMosterId = 10202,
  TargetTypeModAll = 10301,
  TargetTypeModId = 10302,
  TargetTypeModType = 10303,
  TargetTypeCharModNum = 10304,
  TargetTypeWeaponTagModNum = 10305,
  TargetTypeModRarityLevel = 10306,
  TargetTypeModCountRarityLevel = 10307,
  TargetTypeWeaponAll = 10401,
  TargetTypeWeaponLevel = 10402,
  TargetTypeWeaponEnchance = 10403,
  TargetTypeWeaponRarityModSlotPolarity = 10404,
  TargetTypeWeaponModSlotPolarity = 10405,
  TargetTypeWeaponRarityGrade = 10406,
  TargetTypeWeaponGrade = 10407,
  TargetTypeRarityWeaponHyperCardLevel = 10408,
  TargetTypeWeaponHyperCardLevel = 10409,
  TargetTypeMechanismId = 10501,
  TargetTypeDungeonId = 10502,
  TargetTypeDungeonIdAndTime = 10503,
  TargetTypeDungeonIdAndProgress = 10504,
  TargetTypeExploreId = 10505,
  TargetTypeExploreIdInTime = 10507,
  TargetTypeDungeonIdFirst = 10509,
  TargetTypeDungeonsCharId = 10511,
  TargetTypeDungeonCharId = 10512,
  TargetTypeDungeonTime = 10513,
  TargetTypeDungeonTypeTime = 10514,
  TargetTypeMultiDungeonTime = 10515,
  TargetTypeDynamicEventTime = 10516,
  TargetTypeTempleTime = 10517,
  TargetTypeSpecialTemple = 10518,
  TargetTypeCreatorIdAndStateId = 10520,
  TargetTypeModDungeon = 10523,
  TargetTypeDungeonsCharAttr = 10524,
  TargetTypeDungeonAchieveSabotageNoRapidTrap = 90513,
  TargetTypeDungeonAchieveSurvivalMiniProPotionTable = 90514,
  TargetTypeDungeonAchieveRescueNoCountdown = 90515,
  TargetTypeDungeonAchieveRescueFirstCrack = 90516,
  TargetTypeDungeonAchieveRescueLastSeconds = 90517,
  TargetTypeDungeonAchieveRescueKillAllPatrol = 90518,
  TargetTypeDungeonAchieveHijackNoTeslaExplode = 90519,
  TargetTypeDungeonAchieveDefenceNoCoreDamage = 90520,
  TargetTypeDungeonAchieveDefenceEndlessNoCoreDamage = 90521,
  TargetTypeDungeonAchieveSurvivalNoSerum = 90522,
  TargetTypeDungeonAchieveRescueFourthCrack = 90523,
  TargetTypeDungeonAchieveSabotageTopReward = 90524,
  TargetTypeDungeonAchieveSabotageWinNoBossKill = 90525,
  TargetTypeDungeonAchieveSabotageWinAllBossKill = 90526,
  TargetTypeDungeonAchieveWinNoKill = 90527,
  TargetTypeCharLevel = 10601,
  TargetTypeCharEnchance = 10602,
  TargetTypeCharId = 10603,
  TargetTypeCharAllModSlotPolarity = 10604,
  TargetTypeCharIdModSlotPolarity = 10605,
  TargetTypeCharRarityGrade = 10606,
  TargetTypeCharIdGrade = 10607,
  TargetTypeCharIdRarity = 10608,
  TargetTypeCharSkillLevel = 10609,
  TargetTypeQuestChainId = 10701,
  TargetTypeCompleteQuestId = 10702,
  TargetTypeQuestChainType = 10703,
  TargetTypeQuestOnlyCondition = 10704,
  TargetTypeDrawGacha = 11001,
  TargetTypeTheaterPerformReward = 10803,
  TargetTypeTheaterPerformHighReward = 10804,
  TargetTypeTheaterDonateResource = 10805,
  TargetTypeBlueTypeCount = 10901,
  TargetTypeImpressionCheckCount = 12001,
  TargetTypeImpressionValue = 12002,
  TargetTypeCharAccessoryCount = 13001,
  TargetTypeGetCharSkin = 13002,
  TargetTypeGetWeaponSkin = 13003,
  TargetTypeAllImpressionValue = 12003,
  TargetTypeImpressionShop = 12004,
  TargetTypeTalkTriggerComplete = 12005,
  TargetDispatchCompleteCount = 10519,
  TargetDispatchCompleteGrade = 10521,
  TargetPetCaptureSuccessDungeon = 10522,
  TargetTypeFishInFishingSpot = 10525,
  TargetPetCaptureSuccessCount = 14001,
  TargetPetBreakCount = 14002,
  TargetPetBreaknumCount = 14003,
  TargetGetWeapon = 14008,
  TargetTypePassAbyssTypeTimes = 15001,
  TargetTypeWikiEntryUnlockCount = 16001,
  TargetTypeStarterQuestPhaseFinish = 18001,
  TargetTypePartyTopicUnlockCount = 17001,
  TargetTypeCompletePartyTopic = 17002,
  TargetTypeCompleteNpcTalkRepeat = 17003,
  TargetTypeCompleteNpcTalkNoRepeat = 17004,
  TargetTypeTryPetCaptureCreatorId = 14004,
  TargetTypeZhiliuCompleteCount = 22003,
  TargetTypeWalnutType = 19001,
  TargetTypeWalnutId = 19002,
  TargetTypeChangeColor = 20001,
  TargetTakePhotoCount = 21001,
  TargetTakePhotoCountAtPhotoSpot = 21002,
  TargetTypeTempleStarsGet = 22001,
  TargetTypeWYSStarsGet = 22002,
  TargetTypeCommonQuestFinish = 22004,
  TargetTypeDNASeasonCommonQuestFinish = 22020,
  TargetTypeCollectFeiNaCount = 22005,
  TargetTypeMidTermScoreGet = 22006,
  TargetTypeAutoChessRankLevel = 22013,
  TargetTypeAutoChessPassRandomMission = 22014,
  TargetTypeAutoChessCostSum = 22015,
  TargetTypeAutoChessPerCostLess = 22016,
  TargetTypeAutoChessPerCostMore = 22017,
  TargetTypeAutoChessUnlockEquip = 22018,
  TargetTypeAutoChessUnlockCard = 22019,
  TargetTypeOnlineDruation = 10802,
  TargetTypePassHardBoss = 23001,
  TargetTypeFoolsDayTransformUnlockCount = 22007,
  TargetTypeFoolsDayUseTransformCount = 22008,
  TargetTypeFoolsDayUploadPhotoCount = 22009,
  TargetTypeFoolsDayLikeCount = 22010,
  TargetTypeFoolsDayMiniGameCount = 22011,
  TargetTypeFoolsDayCompleteMiniGameCount = 22012,
  TargetTypeGuildUseRegionOnlineItem = 22201,
  TargetTypeGuildChannelChat = 22202,
  TargetTypeGuildMemberChat = 22203,
  TargetTypeGuildWeeklyDungeon = 22204,
  TargetTypeGuildMultiDungeon = 22205,
  TargetTypeGuildRegionOnlineDuration = 22206,
  TargetTypeVisitGuildRegionOnline = 22207,
  TargetTypeWeeklyScoreMax = 23002,
  TargetTypeDNASeasonTopLevel = 24001,
  TargetTypeDNASeasonEquipRarityCount = 24002,
  TargetTypeDNASeasonEquipBreakdown = 24003,
  TargetTypeDNASeasonEquipInlay = 24004,
  TargetTypeDNASeasonRiftPass = 24005,
  TargetTypeDNASeasonEquipTemper = 24006,
  TargetTypeDNASeasonEquipEnchant = 24007,
  TargetTypeDNASeasonEquipMasterwork = 24008,
  TargetTypeDNASeasonNestBossChest = 24009,
  MaxGradeLevel = 6,
  MailMaxDueTime = 9999,
  GMMailTimeLimit = 30,
  MailTabMaxRedNums = 99,
  AbyssEventId = 103002,
  FeinaEventId = 103010,
  TheaterEventId = 103011,
  ZhiliuEventId = 103005,
  RaidEventId = 111001,
  AutoChessEventId = 10301601,
  SoloTreasureEventId = 103014,
  TargetCheckAll = {
    9001,
    9002,
    9003,
    9004,
    9005,
    10103,
    10105,
    10305,
    10307,
    24002,
    10501,
    10512,
    10606,
    11001,
    10513,
    10514,
    10515,
    10516,
    10517,
    10518,
    10901,
    13001,
    12003,
    10519,
    10520,
    10525,
    14003,
    18001,
    19001,
    19002,
    23001,
    22005,
    10704,
    10802,
    21002,
    22013,
    22206,
    22207,
    24004,
    24009
  },
  TargetCheckFirst = {
    10001,
    10002,
    10003,
    10101,
    10102,
    10104,
    10202,
    10302,
    10303,
    10304,
    10402,
    10403,
    10404,
    10405,
    10502,
    10505,
    10509,
    10511,
    10601,
    10602,
    10603,
    10605,
    10607,
    10608,
    10609,
    10701,
    10702,
    10703,
    12001,
    12005,
    10521,
    14004,
    20001,
    22004,
    22020,
    12004,
    10805,
    17002,
    17003,
    17004,
    13002,
    13003,
    14008,
    22204,
    22205,
    10524,
    24003,
    24006,
    24007
  },
  TargetCheckFisrtAndLess = {10503, 10507},
  TargetCheckFisrtAndMore = {
    9009,
    10306,
    10406,
    10407,
    10504,
    22002,
    10408,
    10409,
    24001,
    24005,
    24008
  },
  TargetCheckLastAndMore = {
    12002,
    15001,
    22001
  },
  TargetCheckLess = {22016},
  TargetCheckMore = {22017},
  SystemLanguages = {
    Default = "TextMapContent",
    CN = "TextMapContent",
    EN = "ContentEN",
    JP = "ContentJP",
    KR = "ContentKR",
    TC = "ContentTC",
    FR = "ContentFR"
  },
  SystemLanguage = "TextMapContent",
  SystemVoices = {
    Default = "CN",
    CN = "CN",
    EN = "EN",
    JP = "JP",
    KR = "KR"
  },
  SystemVoice = "CN",
  ASC = 1,
  DESC = 2,
  ArmoryVoice = nil,
  SECOND_IN_MINUTE = 60,
  SECOND_IN_HOUR = 3600,
  SECOND_IN_DAY = 86400,
  SECOND_IN_WEEKDAY = 604800,
  MINUTE_IN_HOUR = 60,
  GAME_REFRESH_HMS = {
    5,
    0,
    0
  },
  SALOG_TIME = 8,
  DungeonExitRule = {OVERLAP_EXIT = 1, ALL_EXIT = 2},
  RateIndex = {
    Default = 1,
    GlobalATK = 2,
    ExcelWeapon = 3
  },
  SuitType = {
    GameModeSuit = "GameModeSuit",
    PlayerCharacterSuit = "PlayerCharacterSuit",
    QuestSuit = "QuestSuit"
  },
  GameModeSuit = {DropRule = "DropRule"},
  PlayerCharacterSuit = {
    DisableSkill = "DisableSkill",
    SwitchRole = "SwitchRole",
    SwitchStoryMode = "SwitchStoryMode",
    HideUIInScreen = "HideUIInScreen",
    MonsterFirstSeenGuide = "MonsterFirstSeenGuide",
    BGM = "BGM",
    ContinuedGuide = "ContinuedGuide",
    NpcHideShowTag = "NpcHideShowTag",
    BGMParams = "BGMParams",
    NpcExpression = "NpcExpression"
  },
  SuitFunctionName = {
    UpdateSuitKey2Value = "UpdateSuitKey2Value",
    UpdateSuitKey2Table = "UpdateSuitKey2Table",
    UpdateSuitTable2Value = "UpdateSuitTable2Value",
    UpdateSuitTable2Table = "UpdateSuitTable2Table"
  },
  QuestSuit = {
    BGM = "BGM",
    CustomBGM = "CustomBGM",
    BGMParams = "BGMParams",
    HideUIInScreen = "HideUIInScreen",
    ContinuedGuide = "ContinuedGuide",
    SwitchStoryMode = "SwitchStoryMode"
  },
  DefaultTag = {
    HideUIInScreen = "ShowOrHideUINode",
    ContinuedGuide = "ShowOrHideUINode",
    SwitchStoryMode = "SwitchStoryModeNode"
  },
  BGMSoundType = {
    SOUND_BGM = 0,
    SOUND_NOISE = 1,
    SOUND_SNAPSHOT = 2
  },
  ImpressionType = {
    Benefit = "Benefit",
    Morality = "Morality",
    Wisdom = "Wisdom",
    Empathy = "Empathy",
    Chaos = "Chaos"
  },
  ImpressionState = {
    Failer = 0,
    Success = 1,
    Complete = 2
  },
  ResourceUseEffectDrop = {
    AddHPValue = 1001,
    AddSPValue = 1002,
    AddAmmo = 1003
  },
  EnterRegionType = {
    GM = "GM",
    Recover = "Recover",
    SelectMap = "SelectMap",
    Deliver = "Deliver",
    FirstRegion = "FirstRegion",
    Sojourns = "Sojourns"
  },
  HOME_BASE_REGIONID = 210101,
  HOME_BASE_START_INDEX = 1,
  DropProjectileSe = {
    [0] = "event:/ui/common/dropItem_normal_open",
    [1] = "event:/ui/common/dropItem_purple_open",
    [2] = "event:/ui/common/dropItem_gold_open"
  },
  DropIdleSe = {
    [0] = "event:/ui/common/dropItem_normal_drop",
    [1] = "event:/ui/common/dropItem_purple_drop",
    [2] = "event:/ui/common/dropItem_gold_drop"
  },
  DropFlyingSe = {
    [0] = "event:/ui/common/dropItem_whoosh",
    [1] = "event:/ui/common/dropItem_whoosh",
    [2] = "event:/ui/common/dropItem_whoosh"
  },
  DropPickupSe = {
    [0] = "event:/ui/common/dropItem_normal_pick",
    [1] = "event:/ui/common/dropItem_purple_pick",
    [2] = "event:/ui/common/dropItem_gold_pick"
  },
  CannotAsyncEventPath = {
    [0] = "event:/cine",
    [1] = "event:/sfx/common/story"
  },
  NoNeedCacheEventPath = {
    [0] = "event:/bgm",
    [1] = "event:/cine",
    [2] = "event:/voice/ch/inv",
    [3] = "event:/voice/ch/story",
    [4] = "event:/voice/en/inv",
    [5] = "event:/voice/en/story",
    [6] = "event:/voice/jp/inv",
    [7] = "event:/voice/jp/story",
    [8] = "event:/voice/kr/inv",
    [9] = "event:/voice/kr/story",
    [10] = "event:/sfx/common/story"
  },
  AddRegionDataType = {
    Normal = "Normal",
    Static = "Static",
    Random = "Random"
  },
  ArmoryType = {
    Char = "Char",
    Skill = "Skill",
    Weapon = "Weapon",
    HyperWeapon = "HyperWeapon",
    Trace = "Trace",
    Grade = "Grade",
    Mod = "Mod",
    Pet = "Pet",
    Mount = "Mount",
    GeaturePart = "GeaturePart"
  },
  ArmoryTag = {
    Char = "Char",
    Skill = "Skill",
    Melee = "Melee",
    Ranged = "Ranged",
    Trace = "Trace",
    Grade = "Grade",
    HyperGrade = "HyperGrade",
    Condemn = "Condemn",
    Prominent = "Prominent",
    UWeapon = "UWeapon",
    Appearance = "Appearance",
    Files = "Files",
    Pet = "Pet",
    Color = "Color"
  },
  EPreviewSceneType = {
    PreviewArmory = 1,
    PersonInfo = 2,
    BattlePass = 3,
    PreviewCommon = 4,
    PreviewMVP = 5,
    PreviewSoloTreasure = 6
  },
  PreviewScenePaths = {
    "/Game/UI/LevelMap/Armory_BGSkySphere.Armory_BGSkySphere",
    "/Game/UI/LevelMap/Map_Preview.Map_Preview'",
    "/Game/UI/LevelMap/Map_BattleOrder.Map_BattleOrder",
    "/Game/UI/LevelMap/UI_Background_Art.UI_Background_Art",
    "/Game/UI/LevelMap/MVPShow_BGSkySphere.MVPShow_BGSkySphere",
    "/Game/UI/LevelMap/Map_Huaxu_Haojing_Poi.Map_Huaxu_Haojing_Poi"
  },
  NonePolarity = -1,
  ModSlotUnequipped = "",
  CharAccessoryTypes = {
    Back = "Back",
    Head = "Head",
    Waist = "Waist",
    Face = "Face",
    Fx = "Fx",
    FX_Body = "FX_Body",
    FX_Footprint = "FX_Footprint",
    FX_Teleport = "FX_Teleport",
    FX_Dead = "FX_Dead",
    FX_PlungingATK = "FX_PlungingATK",
    FX_HelixLeap = "FX_HelixLeap",
    Hat = "Hat",
    MVP = "MVP",
    Tail = "Tail"
  },
  NewCharAccessoryTypes = {
    Back = 1,
    Head = 2,
    Waist = 3,
    Face = 4,
    Fx = 5,
    FX_Footprint = 6,
    FX_Body = 7,
    FX_Teleport = 8,
    FX_Dead = 9,
    FX_PlungingATK = 10,
    FX_HelixLeap = 11,
    Hat = 12,
    Tail = 13,
    MVP = 14
  },
  WeaponAccessoryTypes = {
    Accessory = "Accessory",
    RunAttack = "RunAttack",
    HeavyAttack = "HeavyAttack",
    FallAttack = "FallAttack",
    SlideAttack = "SlideAttack"
  },
  WeaponAccessoryTypeIndex = {
    Accessory = 1,
    RunAttack = 2,
    HeavyAttack = 3,
    FallAttack = 4,
    SlideAttack = 5
  },
  MountAccessoryType = {Head = "Head", Waist = "Waist"},
  MountAccessoryTypeIndex = {Head = 1, Waist = 2},
  ActionAccessoryTypes = {
    FX_Dead = "FX_Dead",
    FX_Teleport = "FX_Teleport",
    FX_PlungingATK = "FX_PlungingATK",
    FX_HelixLeap = "FX_HelixLeap",
    MVP = "MVP"
  },
  RobberMonsterDungeonType = {
    Sabotage = "Sabotage",
    Excavation = "Excavation",
    Survival = "Survival",
    Capture = "Capture"
  },
  RobberMonsterId = 9500001,
  OverallPerformanceCustom = -1,
  OverallPerformanceHigh = 3,
  AntiAliasingClose = 0,
  FullscreenMode = 0,
  WindowMode = 2,
  ScreenScale = 9,
  DefaultScreenScale = 16,
  DefaultWindowResolution = {X = 1600, Y = 900},
  ResolutionTable = {
    [1] = {
      {2048, 1536},
      {1920, 1440},
      {1600, 1200},
      {1440, 1080},
      {1280, 960},
      {1152, 864},
      {1024, 768},
      {800, 600}
    },
    [2] = {
      {3840, 2160},
      {2560, 1440},
      {1920, 1080},
      {1600, 900},
      {1366, 768},
      {1280, 720}
    },
    [3] = {
      {3440, 1440},
      {2560, 1080},
      {1792, 768}
    },
    [4] = {
      {3680, 1440},
      {1840, 720}
    }
  },
  SpecialHideNoWhere = 0,
  SpecialHideAboard = 1,
  SpecialHideCN = 2,
  SpecialHideAnyWhere = 99,
  MaxFPS = 9999,
  DefaultMobileHudPlan = 2,
  SensorHeight = 20.25,
  FocusMethod = 0,
  UnsetState = -1,
  PartySaiQi = 5301,
  ArchiveType = {
    Char = "Char",
    Weapon = "Weapon",
    Resource = "Resource",
    Monster = "Monster"
  },
  ArchiveType2ArchiveId = {
    Char = 1001,
    MeleeWeapon = 1002,
    RangedWeapon = 1003,
    NormalResource = 1004,
    ReadResource = 1005,
    Monster = 1006
  },
  AppearanceCollectType = {
    Skin = "Skin",
    CharAccessory = "CharAccessory",
    Hair = "Hair",
    WeaponSkin = "WeaponSkin",
    WeaponAccessory = "WeaponAccessory",
    Mount = "Mount",
    Resource = "Resource",
    Weapon = "Weapon"
  },
  AppearanceCollectTypeEnum = {
    Skin = 1,
    CharAccessory = 2,
    Hair = 3,
    WeaponSkin = 4,
    WeaponAccessory = 5,
    Mount = 6,
    Resource = 7,
    Weapon = 8
  },
  AppearanceScoreFixDbCleared = {
    First = "FixAppearanceScoreDbClearedV2",
    Second = "FixAppearanceScoreSecondDbClearedV2",
    Third = "FixAppearanceScoreThirdDbClearedV2"
  },
  AppearanceScoreIndex = {
    Skin = "Skin",
    CharAccessory = "CharAccessory",
    WeaponSkin = "WeaponSkin",
    WeaponAccessory = "WeaponAccessory",
    Mount = "Mount",
    Resource = "Resource",
    Weapon = "Weapon",
    SkinDye = "SkinDye",
    WeaponSkinDye = "WeaponSkinDye",
    HairDye = "HairDye",
    WeaponDye = "WeaponDye",
    Total = "Total"
  },
  ItemArchiveTypeList = {1, 2},
  ArchiveInfo_Weapon = {MaxEnhanceLevel = 1, MaxGradeLevel = 2},
  FishSizeScale = 10,
  FishSystemNoParam = -1,
  RareFishLevel = 4,
  FishingLureEffect = {
    Hook = "AccelerateHook",
    Variant = "AddVariationProb",
    Weight = "AddRareFishProb",
    Guaranteed = "GuaranteedAutoCatch"
  },
  ArmoryEnterId = 1,
  CommonSetId = 26,
  GachaEnterId = 5,
  AbyssTeamNoChar = "",
  AbyssTeamNoPet = -1,
  AbyssTeamDataType = {
    "Char",
    "MeleeWeapon",
    "RangedWeapon",
    "Phantom1",
    "PhantomWeapon1",
    "Phantom2",
    "PhantomWeapon2",
    "Pet"
  },
  DefaultNoHeadFrame = -1,
  CharSkillTreeCount = 3,
  FilterRewardRarity = 3,
  DungeonWinMode = {
    Endless = 1,
    Single = 2,
    Disable = 3
  },
  DungeonUnCostItems = {
    ActionPoint = 1,
    Ticket = 2,
    Walnut = 3,
    DoubleDrop = 4,
    EliteRush = 5
  },
  WalnutUser = {
    Depute = "Depute",
    Dungeon = "Dungeon",
    Settlement = "Settlement"
  },
  ClientStatus = {
    None = 0,
    InRegion = 1,
    InDungeon = 2
  },
  SyncReason = {
    Normal = "Normal",
    InElevator = "InElevator",
    DSOnline = "DSOnline"
  },
  DailyTaskState = {
    Doing = 1,
    Complete = 2,
    GetReward = 3
  },
  DynamicQuestState = {
    inactive = 0,
    active = 1,
    doing = 2,
    success = 3,
    fail = 4,
    dispatch = 5
  },
  DispatchState = {
    Unlock = 0,
    CanDispatch = 1,
    Doing = 2,
    Perfect = 3,
    Success = 4,
    Qualified = 5,
    Disqualified = 6,
    Failer = 7,
    Cooling = 8
  },
  ExeModeType = {GM = "GM", Normal = "Normal"},
  DispatchRewardIndex = {
    Perfect = 0,
    Success = 1,
    Qualified = 2,
    Disqualified = 3
  },
  DispatchEffect = {
    Workaholic = "Workaholic",
    Rigorous = "Rigorous",
    Skilled = "Skilled",
    Lucky = "Lucky"
  },
  DraftState = {
    ToBeProduced = 0,
    Doing = 1,
    Complete = 2
  },
  DraftResourceType = {
    Weapon = "Weapon",
    Mod = "Mod",
    IronTicket = "IronTicket"
  },
  SkinType = {
    Char = 0,
    Weapon = 1,
    Mount = 2,
    Hair = 3
  },
  QuestState = {
    Start = 1,
    Success = 2,
    Failer = 3
  },
  QuestCompleteType = {
    Normal = "Normal",
    GM = "GM",
    TargetTrigger = "TargetTrigger"
  },
  SpecialQuestState = {
    NoneStart = 0,
    Doing = 1,
    Success = 2,
    Failer = 3
  },
  QuestVariableTimeType = {Start = "Start", Success = "Success"},
  ActivityVariableTimeType = {
    Start = "SetEventStartVariable",
    End = "SetEventEndVariable"
  },
  ServerEventType = {MoneyTree = "MoneyTree"},
  StoryVariableOverrideSourceType = {CutSceneReview = 1},
  QuestChainState = {
    lock = 0,
    unlock = 1,
    doing = 2,
    finish = 3,
    preQuest = 4,
    stop = 5
  },
  QuestChapterState = {
    NoneStart = 0,
    Lock = 1,
    Doing = 2,
    Finish = 3
  },
  QuestBacktrackState = {
    NoneStart = 0,
    Doing = 1,
    Finish = 2
  },
  QuestBacktrackNodeState = {
    NoneStart = 0,
    Doing = 1,
    Finish = 2
  },
  QuestBacktrackLineState = {Unlocked = 0, Locked = 1},
  QuestBacktrackNodeProgress = {
    Locked = 0,
    Unlocked = 1,
    Finished = 2
  },
  QuestEndType = {False = 0, True = 1},
  EventReviewState = {
    WaitExplore = 0,
    Exploring = 1,
    Explored = 2
  },
  DefaultNoReviewChainSequenceId = -1,
  ClueContentState = {
    Locked = 0,
    Unlocked = 1,
    CrossedOut = 2
  },
  ClueState = {
    Locked = 0,
    Exploring = 1,
    Finished = 2
  },
  RecurringTaskState = {
    NotAccept = 0,
    Doing = 1,
    AlreadyClaimed = 2,
    CanClaim = 3
  },
  EntrustFameTaskState = {ReadyClaim = 0, AlreadyClaimed = 2},
  FameRewardState = {
    NotClaimable = 0,
    ReadyClaim = 1,
    AlreadyClaimed = 2
  },
  RegionFameState = {
    Normal = 0,
    MaxLevel = 1,
    WeeklyFameLimit = 2,
    DoingOtherRegionFameTask = 3
  },
  MESSAGE_TYPE_SELF = 0,
  MESSAGE_TYPE_WORLD = 1,
  MESSAGE_TYPE_SYSTEM = 2,
  MESSAGE_TYPE_PRIVATE = 3,
  MESSAGE_TYPE_LEAGUE = 4,
  MESSAGE_TYPE_TEAM = 5,
  MESSAGE_TYPE_GUILD = 6,
  MAX_MESSAGE_COUNT = 50,
  ChatChannel = {
    Name = 0,
    TeamUp = 1,
    Help = 2,
    InTeam = 3,
    Friend = 4,
    RegionOnline = 5,
    SettlementOnline = 6,
    Signature = 7,
    InGuild = 8,
    GuildRecruitment = 9,
    GuildName = 10
  },
  INIT_WORLD_CHANNEL_COUNT = 1,
  MAX_WORLD_CHANNEL_MEMBER = 200,
  INIT_WORLD_CHANNEL_NUM = 50,
  MAX_WORLD_CHANNEL_NUM = 99,
  MAX_WORLD_HISTORY_CHANNEL = 5,
  CHAT_INTERVAL = 0.5,
  MAX_QUICK_MESSAGE_COUNT = 8,
  MAX_EMOTION_COUNT = 10,
  ReportType = {
    "UI_COMMONPOP_TEXT_100090_3",
    "UI_COMMONPOP_TEXT_100090_4",
    "UI_COMMONPOP_TEXT_100090_5",
    "UI_COMMONPOP_TEXT_100090_6",
    "UI_COMMONPOP_TEXT_100090_7",
    "UI_COMMONPOP_TEXT_100090_8",
    "UI_COMMONPOP_TEXT_100090_9",
    "UI_COMMONPOP_TEXT_100090_10",
    "UI_COMMONPOP_TEXT_100090_12",
    "UI_COMMONPOP_TEXT_100090_13"
  },
  AvatarInfoProps = {
    "Account",
    "Eid",
    "Uid",
    "Nickname",
    "Hostnum",
    "Level",
    "HeadIconId",
    "LastLogoutTime",
    "LastLoginTime",
    "Signature",
    "CurrentRegionId",
    "ChannelId",
    "IsOnline",
    "HeadFrameId",
    "TitleBefore",
    "TitleAfter",
    "TitleFrame",
    "GuildId",
    "GuildSimpleInfo",
    "GuildActivityLevel",
    "AvatarStatus",
    "TeamHallId"
  },
  RMN2GiftQuota = 10,
  GIFT_MAIL_CONTENT_MAX_LEN = 500,
  GiftMinFriendDuration = 1209600,
  FriendShortInfoProps = {
    "Account",
    "Eid",
    "Uid",
    "Nickname",
    "Hostnum",
    "Level",
    "HeadIconId",
    "LastLogoutTime",
    "LastLoginTime",
    "Signature",
    "CurrentRegionId",
    "Friends",
    "Blacklist",
    "ChannelId",
    "PersonalInfo"
  },
  FriendDetailInfoProps = {
    "Account",
    "Eid",
    "Uid",
    "Nickname",
    "Hostnum",
    "Level",
    "HeadIconId",
    "LastLogoutTime",
    "LastLoginTime",
    "Signature",
    "CurrentRegionId",
    "ChannelId",
    "Friends",
    "Blacklist"
  },
  ImpressionCheckType = {
    Normal = 0,
    Success = 1,
    Failed = 2
  },
  GMRegionTargetType = {AllData = 1, AllQuestData = 2},
  QuestChainType = {
    Main = 1,
    Daily = 2,
    Branch = 3,
    ActiveBranch = 5,
    MainActive = 6
  },
  QuestTypeName = {
    [1] = "UI_QUEST_SUBTAB_NAME_MAIN",
    [3] = "UI_QUEST_SUBTAB_NAME_SIDE",
    [4] = "UI_QUEST_SUBTAB_NAME_SpecialSlide",
    [5] = "UI_QUEST_SUBTAB_NAME_LimitedtimeActivity",
    [6] = "UI_QUEST_SUBTAB_NAME_Activity"
  },
  ActionPointReason = {
    Auto = "auto",
    Purchase = "purchase",
    Item = "item",
    Dungeon = "dungeon"
  },
  TeamOrientation = {
    Public = 1,
    OnlyFriend = 2,
    RefuseAll = 3
  },
  LeaveTeamReason = {
    OffLine = 1,
    Willing = 2,
    Kick = 3
  },
  NpcPetState = {
    None = 0,
    Active = 1,
    InteractiveSuccess = 2,
    InteractiveFail = 3
  },
  SagLogType = {
    Track = "track",
    Monitor = "monitor",
    Set = "user_set",
    SetOnce = "user_setOnce",
    Add = "user_add",
    Unset = "user_unset",
    Append = "user_append",
    UniqAppend = "user_uniqAppend",
    Del = "user_del"
  },
  SagLogUserType = {
    Account = 1,
    Char = 2,
    AccountAndChar = 3,
    Device = 4,
    AccountAndDevice = 5,
    CharAndDevice = 6,
    AccountCharAndDevice = 7
  },
  WarningLogLength = 12000,
  SaLogClickTrack = {
    "user_login",
    "create_role",
    "role_login",
    "role_logout",
    "charge_info"
  },
  SaLogCloudAppMsgTrack = {
    "user_login",
    "create_role",
    "role_login",
    "role_logout",
    "charge_info",
    "role_online_time"
  },
  SaLogTrackProperties = {
    "#channel_id",
    "#app_channel_id",
    "#img_channel_id",
    "#oaid",
    "#gaid",
    "#ads_json",
    "#sdk_version",
    "#os",
    "#user_agent",
    "#device_key",
    "#android_id",
    "#idfa",
    "#idfv",
    "#app_version",
    "#system_version",
    "#manufacturer",
    "#bundle_id",
    "#session_id",
    "#device_model",
    "#app_version_code",
    "#brand",
    "#odid",
    "#aaid"
  },
  SaLogUserProperties = {
    "#user_ip",
    "#click_id",
    "#img_channel_id",
    "#channel_id",
    "#app_channel_id",
    "#oaid",
    "#gaid",
    "#ads_json",
    "#sdk_version",
    "#os",
    "#user_agent",
    "#device_key",
    "#wegame_distribute_id",
    "#android_id",
    "#idfa",
    "#idfv",
    "#app_version",
    "#system_version",
    "#manufacturer",
    "#bundle_id",
    "#session_id",
    "#device_model",
    "#app_version_code",
    "#brand",
    "#cloud_app_msg",
    "#odid",
    "#aaid"
  },
  SaLogTrackNeedWeGame = {
    "user_login",
    "role_login",
    "role_logout",
    "create_role",
    "charge_info",
    "charge_deliver"
  },
  SaLogReportOnlineTime = 2,
  PetAutoLockBreakNum = 3,
  PetAutoLockRarity = 5,
  PetEntryAutoLockRarity = 5,
  ResourceType = {
    Mod = "Mod",
    Weapon = "Weapon",
    Resource = "Resource",
    Char = "Char",
    IronTicket = "IronTicket"
  },
  BagResourceType = {
    Weapon = 1,
    Mod = 2,
    Resource = 3,
    QuestResource = 4,
    ReadResource = 5
  },
  BattlePassTaskType = {
    Daily = "Daily",
    Weekly = "Weekly",
    Version = "Version"
  },
  PetNameLenghtLimit = 14,
  PetType = {Normal = 1, Consumable = 2},
  DynamicQuestPetToBeCapturedMaxCount = 100,
  LauncherSwitchConf = {
    [1] = "拦截公告开关"
  },
  BattlePassPayType = {
    RANK2 = 1,
    RANK3 = 2,
    RANK2_UPGRADE_RANK3 = 3
  },
  MoneyTreePayType = {Single = 1, All = 2},
  MoneyTreeRewardClaimStatus = {
    FreeOnly = 0,
    DoubleOnly = 1,
    FreeAndDouble = 2
  },
  MoneyTreeRewardReason = {
    Free = "free",
    AllUnlockAuto = "all_unlock_auto",
    SingleDouble = "single_double",
    AllUnlockToday = "all_unlock_today"
  },
  MoneyTreeChargeItemType = {
    SingleDouble = "MoneyTreeSingleDouble",
    AllDouble = "MoneyTreeAllDouble"
  },
  QueryPayRetType = {
    Normal = 0,
    First = 1,
    Limit = 2
  },
  WhitelistType = {
    Internal = "内部白名单",
    Player = "玩家白名单"
  },
  CHANNEL_OS = {
    IOS = "ios",
    ANDROID = "android",
    WINDOWS = "windows"
  },
  DEVICE_TYPE = {MOBILE = "mobile", PC = "pc"},
  CLIENT_DEVICE_TYPE = {
    MOBILE = "Mobile",
    PC = "PC",
    OTHER = "Other"
  },
  CHANNEL_PROVIDER = {OFFICAL = "hero", BILI = "bilibili"},
  IMG_CHANNEL_PROVIDER = {
    TapTap = "TapTap",
    HaoYouKuaiBao = "HaoYouKuaiBao",
    Lenovo = "Lenovo"
  },
  CHANNEL_REGION = {CHINA = "china", GLOBAL = "global"},
  CDKType = {
    Reusable = "Reusable",
    NonReusable = "NonReusable"
  },
  CrashSightNum = {
    [101] = {PC = 1, MB = 1},
    [102] = {PC = 1, MB = 1}
  },
  MonthlyCardValidDay = 30,
  DayTime = 86400,
  OnlineClientMessageType = {
    Move = true,
    Action = true,
    StopAction = true,
    Hide = true,
    SwitchShowWeapon = true,
    SwitchOnlineState = true,
    UseGouSuo = true
  },
  RegionOnlineServerMessageType = {
    GuildBadgeDisplayChange = "GuildBadgeDisplayChange"
  },
  OnlineClientItemMessageType = {
    OnDeadRegionOnlineItem = "OnDeadRegionOnlineItem",
    OnChangeRegionOnlineItemState = "OnChangeRegionOnlineItemState",
    OnLeaveRegionOnlineItem = "OnLeaveRegionOnlineItem",
    OnUseRegionOnlineItem = "OnUseRegionOnlineItem",
    OnDeadRegionOnlineMount = "OnDeadRegionOnlineMount",
    OnUseCreateMount = "OnUseCreateMount",
    OnChangeRegionOnlineMount = "OnChangeRegionOnlineMount"
  },
  OnlineState = {
    Normal = 1,
    UseWheel = 2,
    UseDelivery = 3,
    UseFish = 4
  },
  HandleOnlineStateFunc = {
    [1] = "HandleOnlineStateNormal",
    [2] = "HandleOnlineStateUseWheel",
    [3] = "HandleOnlineStateDelivery",
    [4] = "HandleOnlineStateFish"
  },
  OnlineItemType = {GouSuo = "GouSuo"},
  MidTermTaskType = {
    DailyHigh = 1,
    DailyLow = 2,
    Cycle = 3,
    Achv = 4
  },
  RewardRateType = {Bonus = "Bonus", Exp = "Exp"},
  PersonalInfoVisibleType = {
    All = 1,
    FriendOnly = 2,
    Self = 3
  },
  DefaultPersonalInfoScene = {101, 102},
  DefaultPersonalInfoGesture = {1001, 1002},
  PersonalInfoEpsilon = 1.0E-6,
  DeliveryAnchorMechanismUnitId = 90100,
  MechanismPointType = {StaticCreator = 1, ManualItem = 2},
  AutoChess = {
    CubeState = {
      CanPutin = "CanPutin",
      CanChange = "CanChange",
      Hover = "Hover",
      UnHover = "UnHover",
      Forbid = "Forbid",
      InitEffect = "InitEffect",
      Xuanzhong = "Xuanzhong",
      BanEnemy = "BanEnemy"
    },
    DeployState = {Place = 1, Move = 2},
    InputMode = "WBP_AutoChessBattlePage_Deploying",
    GamepadFocusState = {
      Focus1 = 1,
      Focus2 = 2,
      Focus3 = 3
    },
    BoardWidth = 6,
    BoardHeight = 4,
    MaxChessNum = 24,
    GamepadMoveMinDeltaTime = 0.3,
    JoystickThreshold = 0.5
  },
  TeamHallVisibleType = {
    Public = 1,
    Friend = 2,
    Guild = 3
  },
  DisplayAppearanceSourceType = {Default = 1, PersonalInfoCustom = 2}
}
CommonConst.IndependentModMultiplier = {"Normal"}
CommonConst.CONFIG = {
  expire_time = 10800,
  check_interval = 600,
  hash_algorithm = "sha1",
  max_log_size = 1024,
  collision_check = false,
  max_data_length = 10000
}
CommonConst.SVONKeepDataWorld = {
  [0] = "Chapter01_Won",
  [1] = "Ailixian_Paotai01",
  [2] = "Huaxu_Haojing_Reb"
}
CommonConst.CheckTimeAccelerationInterval = 30
CommonConst.TimeAccelerationWarningInterval = 300
CommonConst.WeaponTypes = {
  Ultra = 1,
  Polearm = 1,
  Claymore = 1,
  Broadsword = 1,
  Katana = 1,
  Crossbow = 1,
  Funnel = 1,
  Cannon = 1,
  Sword = 1,
  Dualblade = 1,
  Swordwhip = 1,
  Scythe = 1,
  Machinegun = 1,
  Bow = 1,
  Pistol = 1,
  Shotgun = 1
}
CommonConst.RougeLikeEventType2ManualType = {
  [1] = CommonConst.RougeLikeManualType.Event,
  [2] = CommonConst.RougeLikeManualType.StoryEvent
}
CommonConst.SERVER_AREA_TO_TIMEZONE = {
  China = 8,
  HMT = 8,
  Asian = 8,
  America = -5,
  Europe = 1,
  SEA = 8
}
CommonConst.UnrestrictedPayMoney2CoinNum = {TWD = 1.818, USD = 59.46181704}
CommonConst.WeaponCardLevelResourceId = 1006
CommonConst.TemplePassNeedStar = 1
CommonConst.WysPassNeedStar = 1
CommonConst.RegionMapTrackingType = {
  TeleportPoint = 1,
  RegionPoint = 2,
  MarkPoint = 3,
  MiniDispatchPoint = 4,
  SpecialSideQuest = 5,
  SoloTreasure = 6
}
CommonConst.WebJumpState = {
  Zero = 0,
  Jumped = 1,
  Rewarded = 2
}
CommonConst.MonitorCheatType = {
  Damage = 1,
  Time = 2,
  AdvResGet = 3,
  OverResGet = 4,
  Attr = 5,
  CRCError = 6,
  GatheringMonster = 7,
  Mouse = 8,
  Keyboard = 9,
  Raid = 11,
  DungeonReward = 12,
  UnreleasedChar = 13,
  MonsterLevel = 14
}
CommonConst.MonitorReportPeriod = 1
CommonConst.MonitorCheatPeriod = {
  [CommonConst.MonitorCheatType.Time] = 1440
}
CommonConst.MonitorTimeCheatSecond = 5
CommonConst.MonitorTimeCheckTimes = 15
CommonConst.WarningCollectionPeriod = 60
CommonConst.ClientLogCollectionPeriod = 1
CommonConst.CheatKey = {
  MaxDamage = "MaxDamage",
  DamageLog = "DamageLog",
  TotalRecharge = "TotalRecharge",
  TimeCheat = "TimeCheat",
  TimeCheck = "TimeCheck",
  TimeCheckStart = "TimeCheckStart",
  ExpRate = "ExpRate",
  AdvGet = "AdvGet",
  OverGet = "OverGet",
  OverGetTag = "OverGetTag",
  Attr = "Attr"
}
CommonConst.RaidState = {
  Zero = 0,
  PreRaid = 1,
  Raid = 2,
  Rest = 3
}
CommonConst.RaidSeasonType = {Score = 1, Floor = 2}
CommonConst.RaidSeasonFloorRankScoreFactor = 100000
CommonConst.RaidSeasonFloorRankMaxPassTime = 60000
CommonConst.PreRaidRankRefreshPercent = 1
CommonConst.PreRaidRankRefreshCheckMin = 100000
CommonConst.TheaterPerformGameState = {
  End = 0,
  Start = 1,
  Performing = 2,
  Settle = 3
}
CommonConst.RankType = {
  AccessoryRank = "AccessoryRank",
  RiftSoloRank = "RiftSoloRank",
  RiftRoleRank = "RiftRoleRank",
  RiftTeamRank = "RiftTeamRank"
}
CommonConst.RiftRankType = {
  Solo = 1,
  Role = 2,
  Team = 3
}
CommonConst.RiftRankRewardType = {Period = 1}
CommonConst.RankSortOrder = {Desc = 1, Asc = 2}
CommonConst.RaidRankType = {PreRaidRank = 1, RaidRank = 2}
CommonConst.CommonQuestType = {
  Normal = 1,
  Daily = 2,
  Weekly = 3
}
CommonConst.TheaterDonationRefreshCD = 3
CommonConst.PlayerTag = {
  New = 1,
  Active = 2,
  ComeBack = 3
}
CommonConst.DailyProgressNeed = 200
CommonConst.ForbidDungeonRewardCD = 3600
CommonConst.ForbidDungeonRewardCount = 30
CommonConst.RegionOnlineState = {
  NotExist = -1,
  Normal = 1,
  Busy = 2,
  Full = 3
}
CommonConst.WeaponSubType = {Normal = "Normal", Hyper = "Hyper"}
CommonConst.SynthesisIIHostageUnitId = 7017051
CommonConst.AsyncCombatRoomPermission = {
  Public = 1,
  FriendVisible = 2,
  GuildVisible = 3,
  InviteOnly = 4
}
CommonConst.AsyncCombatRewardState = {
  CannotClaim = 0,
  CanClaim = 1,
  Claimed = 2
}
CommonConst.AsyncCombatExtraRoomState = {Open = 1, Close = 2}
CommonConst.DungeonSyncMsg = {
  RiftProgressUpdate = "RiftProgressUpdate",
  AsyncCombatBossDamage = "AsyncCombatBossDamage",
  AsyncCombatQueryState = "AsyncCombatQueryState",
  AsyncCombatBossDead = "AsyncCombatBossDead",
  AsyncCombatBattleStateUpdate = "AsyncCombatBattleStateUpdate",
  AsyncCombatRoomStateUpdate = "AsyncCombatRoomStateUpdate",
  AsyncCombatRoomPass = "AsyncCombatRoomPass",
  AsyncCombatRoomClose = "AsyncCombatRoomClose",
  AsyncCombatExtraRoomClose = "AsyncCombatExtraRoomClose"
}
CommonConst.PersonalInfoBgType = {
  PersonalInfo = 1,
  Esc = 2,
  Friend = 3
}
CommonConst.DefaultNoBackground = -1
CommonConst.CustomDisplayGroupType = {
  Char = 101,
  Pet = 102,
  Item = 103
}
CommonConst.GestureTagType = {Pose = "Pose", Gesture = "Gesture"}
CommonConst.AutoChessBuffType = {Daily = 1, Challenge = 2}
CommonConst.AsyncCombatCheatCheckDungeons = {
  [40604] = true
}
CommonConst.AsyncCombatCheatAutoBan = 1
CommonConst.AsyncCombatSysRoomOpen = true
CommonConst.MirrorWorldState = {RealWorld = 0, MirrorWorld = 1}
CommonConst.MirrorSwitchFailReason = {
  Success = 0,
  NotInArea = 1,
  Switching = 2,
  AreaInvalid = 3
}
CommonConst.MirrorSwitchFailToast = {
  [CommonConst.MirrorSwitchFailReason.NotInArea] = "MirrorWorld_Toast_NotInArea",
  [CommonConst.MirrorSwitchFailReason.Switching] = "MirrorWorld_Toast_Switching",
  [CommonConst.MirrorSwitchFailReason.AreaInvalid] = "MirrorWorld_Toast_AreaInvalid"
}
CommonConst.DNASeasonDefaultTierId = 1
CommonConst.DNASeasonNestBossChestDuration = 15
CommonConst.DNASeasonDefaultTopStage = 1
CommonConst.DNASeasonDefaultTopLevel = 1
CommonConst.DNASeasonTopStageMax = 3
CommonConst.DNASeasonTopLevelMax = 100
CommonConst.DNASeasonTalentGrowType = "DNASeasonTalent"
CommonConst.DNASeasonTalentType = {
  Normal = 1,
  Low = 2,
  Middle = 3,
  Advanced = 4
}
CommonConst.DNASeasonItemContainerType = {
  Equip = 1,
  Bag = 2,
  Stash = 3,
  Max = 3
}
CommonConst.DNASeasonEquipSlotType = {
  Head = 1,
  Chest = 2,
  Hand = 3,
  Foot = 4,
  Belt = 5,
  Necklace = 6,
  Ring = 7,
  Amulet = 8,
  CrystalBall = 9,
  MagicBook = 10,
  Shield = 11
}
CommonConst.DNASeasonEquipSlotIndex = {
  MainHead = 1,
  MainChest = 2,
  MainHand = 3,
  MainFoot = 4,
  MainBelt = 5,
  MainNecklace = 6,
  MainRing1 = 7,
  MainRing2 = 8,
  Assist1Amulet = 9,
  Assist1CrystalBall = 10,
  Assist1MagicBook = 11,
  Assist1Shield = 12,
  Assist2Amulet = 13,
  Assist2CrystalBall = 14,
  Assist2MagicBook = 15,
  Assist2Shield = 16,
  Max = 16
}
CommonConst.DNASeasonEquipRule = {
  [CommonConst.DNASeasonEquipSlotType.Head] = {
    CommonConst.DNASeasonEquipSlotIndex.MainHead
  },
  [CommonConst.DNASeasonEquipSlotType.Chest] = {
    CommonConst.DNASeasonEquipSlotIndex.MainChest
  },
  [CommonConst.DNASeasonEquipSlotType.Hand] = {
    CommonConst.DNASeasonEquipSlotIndex.MainHand
  },
  [CommonConst.DNASeasonEquipSlotType.Foot] = {
    CommonConst.DNASeasonEquipSlotIndex.MainFoot
  },
  [CommonConst.DNASeasonEquipSlotType.Belt] = {
    CommonConst.DNASeasonEquipSlotIndex.MainBelt
  },
  [CommonConst.DNASeasonEquipSlotType.Necklace] = {
    CommonConst.DNASeasonEquipSlotIndex.MainNecklace
  },
  [CommonConst.DNASeasonEquipSlotType.Ring] = {
    CommonConst.DNASeasonEquipSlotIndex.MainRing1,
    CommonConst.DNASeasonEquipSlotIndex.MainRing2
  },
  [CommonConst.DNASeasonEquipSlotType.Amulet] = {
    CommonConst.DNASeasonEquipSlotIndex.Assist1Amulet,
    CommonConst.DNASeasonEquipSlotIndex.Assist2Amulet
  },
  [CommonConst.DNASeasonEquipSlotType.CrystalBall] = {
    CommonConst.DNASeasonEquipSlotIndex.Assist1CrystalBall,
    CommonConst.DNASeasonEquipSlotIndex.Assist2CrystalBall
  },
  [CommonConst.DNASeasonEquipSlotType.MagicBook] = {
    CommonConst.DNASeasonEquipSlotIndex.Assist1MagicBook,
    CommonConst.DNASeasonEquipSlotIndex.Assist2MagicBook
  },
  [CommonConst.DNASeasonEquipSlotType.Shield] = {
    CommonConst.DNASeasonEquipSlotIndex.Assist1Shield,
    CommonConst.DNASeasonEquipSlotIndex.Assist2Shield
  }
}
CommonConst.DNASeasonEquipCraftType = {
  Masterwork = 1,
  FinalMasterwork = 2,
  Tempering = 3,
  Enchant = 4,
  CreateSocket = 5,
  EquipInlay = 6,
  UnEquipInlay = 7
}
return CommonConst
