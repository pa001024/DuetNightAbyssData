local GMCommandExtensions = require("BluePrints.Client.GMCommands.GMCommandLoader")
local GM_Command = {}

function GM_Command:Initialize(Initializer)
  self:Init_Command()
  self.NewCommands = {}
  for k, v in pairs(self.Commands) do
    self.NewCommands[string.upper(k)] = v
  end
  for k, v in pairs(self.NewCommands) do
    self.Commands[k] = v
  end
end

function GM_Command:AutoExecuteGM()
  local EMCache = require("EMCache.EMCache")
  if EMCache:Get("GM_MockAllSystemCondition", true) then
    self:MockAllSystemCondition()
  end
end

function GM_Command:Init_Command()
  self.Commands = {
    Copymode = "Copymode",
    R = "ReloadAll",
    Hotfix = "Hotfix",
    GA = "GetAvatar",
    GSA = "GetServerAvatar",
    CM = "CreateMonster",
    CMSM = "CreateMonsterSpawnMonster",
    CTM = "CreateTestMonster",
    CP = "CreatePhantom",
    CMS = "CreateMechanismSummon",
    CN = "CreateNpc",
    CPet = "CreatePet",
    TriggerLoadedEvent = "TriggerLoadedEvent",
    MonsterForceLOD = "MonsterForceLOD",
    LowQuality = "LowQuality",
    ShowFlag = "ShowFlag",
    QualityLevel = "QualityLevel",
    OpenUI = "OpenUI",
    OSB = "OpenDNASeasonBag",
    CSB = "CloseDNASeasonBag",
    OpenAppearanceRank = "OpenAppearanceRank",
    OpenAppearanceImport = "OpenAppearanceImport",
    OAIP = "OpenAppearanceImport",
    OpenAppearanceCollectTask = "OpenAppearanceCollectTask",
    OGC = "OpenGuildChat",
    OpenGuildChat = "OpenGuildChat",
    GuildBadgeVisible = "SetGuildBadgeVisible",
    HideUI = "HideUI",
    CloseUI = "CloseUI",
    CloseAllUI = "CloseAllUI",
    CloseCurrentUI = "CloseCurrentUI",
    CloseTopUI = "CloseCurrentUI",
    closetopui = "CloseCurrentUI",
    ShowGuideUI = "ShowGuideUI",
    FallAttackPoint = "FallAttackPoint",
    FallAttackPointPos = "FallAttackPointPos",
    SwitchKawaiiDebug = "SwitchKawaiiDebug",
    HeadScale = "HeadScale",
    UpperArmScale = "UpperArmScale",
    LowerArmScale = "LowerArmScale",
    HandScale = "HandScale",
    Debug = "Debug",
    PrintCNPCInfo = "PrintCNPCInfo",
    AiDebugLog = "AiDebugLog",
    UpdateVLM = "UpdateVLM",
    GlobalTimeDilation = "GlobalTimeDilation",
    SetGlobalGravityDirection = "SetGlobalGravityDirection",
    TakePhotoAddWaterMark = "TakePhotoAddWaterMark",
    SetWeather = "SetWeather",
    EnterDungeon = "EnterDungeon",
    ExitBattle = "ExitBattle",
    PlayerEnd = "PlayerEnd",
    DungeonObjectFinish = "DungeonObjectFinish",
    InitGM = "InitGameMode",
    RequireAndEnterDS = "RequireAndEnterDS",
    ExitDS = "ExitDS",
    EnterLocalDS = "EnterLocalDS",
    EnterLocalDungeon = "EnterLocalDungeon",
    EnterNewDS = "EnterNewDS",
    TestEnterDS = "TestEnterDS",
    DSLog = "DSLog",
    KickPlayer = "KickPlayer",
    KickSelf = "KickSelf",
    BlockEntrance = "BlockEntrance",
    UseMinimumLoad = "UseMinimumLoad",
    GameModeEnable = "GameModeEnable",
    DSC = "DedicatedServerCommand",
    DungeonDoubleCost = "DungeonDoubleCost",
    Tel = "Tel",
    FreezeWorldComposition = "FreezeWorldComposition",
    PrintLoadedLevels = "PrintLoadedLevels",
    BreakableItemNavEnableInLower = "BreakableItemNavEnableInLower",
    PrintActorSCLoc = "PrintActorSCLoc",
    TestServerRandomCreator = "TestServerRandomCreator",
    MoneyTreeTestRandom = "MoneyTreeTestRandom",
    EnterIronSurvivalDungeon = "EnterIronSurvivalDungeon",
    Recovery = "RecoverySelf",
    RecoverPlayer = "RecoverPlayer",
    KM = "KillMonster",
    RTL = "ResetTrollyLoc",
    DMS = "DebugMonsterSpawn",
    DPMS = "DebugPrintMonsterSpawn",
    GAM = "GuideAllMonster",
    RSS = "RequestSnapShotInfo",
    RMC = "RequestMonsterCacheInfo",
    RSC = "RequestStaticCreatorInfo",
    NPCRotate = "NPCRotate",
    NPCRotate90 = "NPCRotate90",
    NPCTalkAgree = "NPCTalkAgree",
    NPCAgree = "NPCAgree",
    NPCTalk03 = "NPCTalk03",
    YXD = "YXDTEST",
    THY = "THYTEST",
    JTY = "JTYTEST",
    CYH = "CYHTEST",
    LJL = "LJLTEST",
    HTY = "HTYTEST",
    LHQ = "LHQTEST",
    LJH = "LJHTEST",
    AYF = "AYFTEST",
    LGC = "LGCTEST",
    YLY = "YLYTEST",
    TestEMSetActor = "TestEMSetActor",
    TestSuperCycle = "TestSuperCycle",
    TestUnLuaSetMapType = "TestUnLuaSetMapType",
    PetRaceLottery = "PetRaceLottery",
    DungeonEventTest = "DungeonEventTest",
    WVActivate = "WVActivate",
    WVDeactivate = "WVDeactivate",
    WVDeactivateAll = "WVDeactivateAll",
    SwitchSurvivalValueChange = "SwitchSurvivalValueChange",
    PrintLevelDebugInfo = "PrintLevelDebugInfo",
    PrintPlayerInfoOnScreen = "PrintPlayerInfoOnScreen",
    PrintGameModeInfoOnScreen = "PrintGameModeInfoOnScreen",
    ChangeMonsterPhysicsAsset = "ChangeMonsterPhysicsAsset",
    TeleportPlayer = "TeleportPlayer",
    PrintGetCover = "PrintGetCover",
    PrintUpdateCover = "PrintUpdateCover",
    TrainingCreateMonster = "TrainingCreateMonster",
    TrainingSetMonsterAI = "TrainingSetMonsterAI",
    TrainingRemoveMonster = "TrainingRemoveMonster",
    TrainingClearCreateInfo = "TrainingClearCreateInfo",
    CNPCCache = "PrintCustomNPCCacheInfo",
    StartVote = "StartVote",
    SpawnPet = "SpawnPet",
    PostCustomEvent = "PostCustomEvent",
    SetFeinaStar = "SetFeinaStar",
    EnterAbyss = "EnterAbyss",
    EnterAbyssNew = "EnterAbyssNew",
    AbyssPassRoom = "AbyssPassRoom",
    padt = "PrintAllDailyTask",
    MonsterMaxHp = "MonsterMaxHp",
    HMC = "HideMonsterCapsule",
    HM = "HideMonster",
    ShowCapsule = "ShowCapsule",
    GetMonster = "GetMonster",
    StopAI = "StopAI",
    StartAI = "StartAI",
    MoveTo = "MoveTo",
    Target = "Target",
    TargetAll = "TargetAll",
    TargetGuardMech = "TargetGuardMech",
    MoveDebug = "MoveDebug",
    PerMonsterDebug = "PerMonsterDebug",
    StopMonsterSkill = "StopMonsterSkill",
    BTTest = "BTTest",
    ChangeCL = "ChangeCrossLevel",
    DrawCL = "DrawCrossLevel",
    ReuseSkill = "ReuseSkill",
    SetMonsterCrouch = "SetMonsterCrouch",
    GetBlackboardValue = "GetBlackboardValue",
    MonsterTimeDilation = "MonsterTimeDilation",
    ControlAllMonsterBTTickEnable = "ControlAllMonsterBTTickEnable",
    TestTriggerAbyssOnEnd = "TestTriggerAbyssOnEnd",
    TestGraphTask = "TestGraphTask",
    AttributeDebugger = "AttributeDebugger",
    ForbidDamage = "ForbidDamage",
    ForbidPlay = "ForbidPlay",
    TestBattle = "TestBattle",
    DamageSyncProfile = "DamageSyncProfile",
    DSP = "DamageSyncProfile",
    ComboCountSyncProfile = "ComboCountSyncProfile",
    CSP = "ComboCountSyncProfile",
    Attr = "GetOrSetPlayerAttr",
    WeaponAttr = "GetOrSetPlayerWeaponAttr",
    PinAttr = "PinAttr",
    MaxBullet = "MaxBullet",
    MaxMagazineBullet = "MaxMagazineBullet",
    MaxAttack = "MaxAttack",
    MaxDefence = "MaxDefence",
    MaxSp = "MaxSp",
    AddSp = "AddSp",
    MaxHp = "MaxHp",
    MaxTriggerProbability = "MaxTriggerProbability",
    SetNickname = "SetNickname",
    SetSex = "SetSex",
    AddHp = "AddHp",
    MaxES = "MaxES",
    TestGuildWarRanking = "TestGuildWarRanking",
    TestCoopRank = "TestCoopRank",
    AddES = "AddES",
    God = "God",
    DefCoreGod = "DefCoreGod",
    UnlimitFire = "UnlimitFire",
    GAW = "GetAllWeapons",
    GAC = "GetAllChars",
    IsCrit = "IsCrit",
    IsFloat = "IsFloat",
    CharacterTag = "CharacterTag",
    CalcAttrOpt = "CalcAttrOpt",
    SetLockHpRate = "SetLockHpRate",
    SetLockHpValue = "SetLockHpValue",
    AddMod = "AddMod",
    DebugMod = "DebugMod",
    TestEvent = "TestEvent",
    ShowDamageDetails = "ShowDamageDetails",
    DSShowDetails = "DSShowDetails",
    ShowRealAttr = "ShowRealAttr",
    StatDamage = "StatDamage",
    Buff = "Printbuff",
    BuffDebug = "BuffDebug",
    AddBuff = "AddBuff",
    RemoveBuff = "RemoveBuff",
    AddMonsterBuff = "AddMonsterBuff",
    AddMonsterBuffDuration = "AddMonsterBuffDuration",
    RemoveMonsterBuff = "RemoveMonsterBuff",
    IMBL = "IncreaseMonsterBuffLayer",
    RMBL = "ReduceMonsterBuffLayer",
    AddGP = "AddGP",
    RemoveAllGP = "RemoveAllGP",
    PrintGP = "PrintGP",
    PrintMarks = "PrintMarks",
    MSPDT = "MonsterSpawnPointDistributeLogicTest",
    StartXibiBoss = "StartXibiBoss",
    UnlockHardBoss = "UnlockHardBoss",
    UnlockAllReview = "UnlockAllReview",
    UnlockAllCluePage = "UnlockAllCluePage",
    SetAllClueContentFinalState = "SetAllClueContentFinalState",
    UnlockRegionTeleport = "UnlockRegionTeleport",
    UnlockRegionDelivery = "UnlockRegionDelivery",
    AddRougeLikeCurrency = "AddRougeLikeCurrency",
    GetRougeLikeCurrency = "GetRougeLikeCurrency",
    RGPassRoom = "RougeLikePassRoom",
    StartQuestChain = "StartQuestChain",
    SuccQuestChain = "SuccQuestChain",
    CleanQuestChain = "CleanQuestChain",
    CleanAllQuest = "CleanAllQuest",
    StartQuest = "StartQuest",
    SuccQuest = "SuccQuest",
    FailQuest = "FailQuest",
    IsQuestChainLock = "IsQuestChainLock",
    IsQuestChainUnlock = "IsQuestChainUnlock",
    ShowUseCountSkill = "ShowUseCountSkill",
    ShowCacheUseCountSkill = "ShowCacheUseCountSkill",
    SCRQ = "SkipCurrentRunningQuest",
    PrintCurrentTaskGuideInfo = "PrintCurrentTaskGuideInfo",
    SetTaskGuidePointDebugMode = "SetTaskGuidePointDebugMode",
    ChangeToNewModel = "ChangeToNewModel",
    bn = "GetOrSetRangedWeaponBulletNum",
    ChangeWeapon = "ChangeWeapon",
    rct = "RandomCreateTest",
    ChangeMod = "ChangeMod",
    TakeOffMod = "TakeOffMod",
    ChangeModSuit = "ChangeModSuit",
    ModLevelUp = "ModLevelUp",
    WLU = "WeaponLevelUp",
    WB = "WeaponBreak",
    CLU = "CharLevelUp",
    CGLU = "CharGradeLevelUp",
    CB = "CharBreak",
    clearmonsterdes = "ClearFirstMonsterRecords",
    UnlockMonsterGallery = "UnlockMonsterGallery",
    clearmonguide = "ClearMonGuide",
    RL = "ResetLoc",
    CCCV = "ChangeCharCornerVisibility",
    UWGL = "UpWeaponGradeLevel",
    ChangeWeaponColor = "ChangeWeaponColor",
    CleanWeaponColor = "CleanWeaponColor",
    ForgeRPCTest = "ForgeRPCTest",
    NOCD = "NoCDForSkill",
    UpdateMonCd = "UpdateMonCd",
    FireDanmaku = "FireDanmaku",
    PrintSkill = "PrintCurrentSkillID",
    PrintMonsterSkill = "PrintMonsterSkill",
    CTN = "CutToughnessValue",
    PlayLightHit = "PlayLightHit",
    PlayLightHitRanged = "PlayLightHitRanged",
    PlayHeavyHit = "PlayHeavyHit",
    PlayHitFly = "PlayHitFly",
    PlayHitFly_Force = "PlayHitFly_Force",
    TakeRecorderCapture = "TakeRecorderCapture",
    UseDungeonLevelBounds = "UseDungeonLevelBounds",
    EnemyVisionDebug = "EnemyVisionDebug",
    TargetLocDebug = "TargetLocDebug",
    TestStory = "TestStory",
    TestStory1 = "TestStory1",
    RunStory = "RunStoryline",
    StopStory = "StopStoryline",
    PrintStorylineInfo = "PrintStorylineInfo",
    PrintQuestChainsNeedRestart = "PrintQuestChainsNeedRestart",
    PST = "PrintSignBoardTalk",
    PrintSignBoardTalk = "PrintSignBoardTalk",
    DSBTL = "DisableSignBoardTalkLimit",
    DisableSignBoardTalkLimit = "DisableSignBoardTalkLimit",
    PGT = "PlayGossipTalk",
    PlayGossipTalk = "PlayGossipTalk",
    RemoveAllImpression = "RemoveAllImpression",
    CIS = "CompleteImpressionSystem",
    PlayTalk = "PlayTalk",
    PT = "PlayTalk",
    ScanForDuplicatedTalk = "ScanForDuplicatedTalk",
    ST = "ScanForDuplicatedTalk",
    ForceSetStorySkipable = "ForceSetStorySkipable",
    NPCLookAtDebug = "ShowLookAtDebug",
    StartNPCLookAt = "StartLookAt",
    LookAtBySlerp = "LookAtBySlerp",
    NPCMoveTo = "NPCMoveTo",
    TestSTLNode = "TestSTLNode",
    TIP = "TestImpression",
    FinishImpressionTalk = "FinishImpressionTalk",
    ImpressionCheckByEnumId = "ImpressionCheckByEnumId",
    ImpressionAddByEnumId = "ImpressionAddByEnumId",
    CompleteDialogueByText = "CompleteDialogueByText",
    MAULookAt = "MAULookAt",
    QuitMAU = "QuitMAU",
    UseSkill = "UseSkill",
    Focus = "Focus",
    SetSpeed = "SetSpeed",
    CCSpeed = "ChangeCreatureSpeed",
    ShowSkillCreature = "ShowSkillCreature",
    ShowRayCreature = "ShowRayCreature",
    AnimCacheEnableState = "AnimCacheEnableState",
    EnableOnlineAnimCache = "EnableOnlineAnimCache",
    GDTAI = "GDTAI",
    GDTEMBT = "GDTEMBT",
    GDTAnimCache = "GDTAnimCache",
    GetDrop = "GetDrop",
    DS = "DisconnectServer",
    CS = "ConnectServer",
    LS = "ListenServer",
    NetMode = "NetMode",
    Re0 = "Reconnect",
    TestNetworkFailure = "TestNetworkFailure",
    TestCrash = "TestCrash",
    ForbidEntityMessage = "ForbidEntityMessage",
    smgi = "ShowOrHideMonsterGuideIcon",
    CMBS = "CreateMonstersBatches",
    ScanLevel = "ScanLevel",
    ShowPreloadFX = "ShowPreloadFX",
    DebugAchvUI = "DebugAchvUI",
    SpeedUp = "SpeedUp",
    EnableJetJump = "EnableJetJump",
    EnableJetRush = "EnableJetRush",
    EnableSplineMove = "EnableSplineMove",
    EnableSplatoonMove = "EnableSplatoonMove",
    EnableAutoAttack = "EnableAutoAttack",
    EnableAutoShoot = "EnableAutoShoot",
    DisableAutoAttackOrShoot = "DisableAutoAttackOrShoot",
    PlayAllNiagaraArround = "PlayAllNiagaraArround",
    DestroyAllMonster = "DestroyAllMonster",
    DSVersion = "DSVersion",
    MGC = "ManualGC",
    sctime = "SetClientTime",
    EnableBuffMesh = "EnableBuffMesh",
    SwitchRWS = "SwitchRWS",
    pcmv = "PrintCharModVolume",
    ChangeSpeed = "ChangeSpeed",
    SetWalk = "SetWalk",
    GetSceneSoundPause = "GetSceneSoundPause",
    SetBGMVolume = "SetBGMVolume",
    SetAudioListenerOpenDebug = "SetAudioListenerOpenDebug",
    SetEMPreviewMute = "SetEMPreviewMute",
    SetBGMOpenDebug = "SetBGMOpenDebug",
    PrintBGMInfo = "PrintBGMInfo",
    GetAllBusVolume = "GetAllBusVolume",
    GetAllBusPauseState = "GetAllBusPauseState",
    ReloadAllBank = "ReloadAllBank",
    SetDrawDebugEnabled = "SetDrawDebugEnabled",
    SetSoundPointCompDebugEnabled = "SetSoundPointCompDebugEnabled",
    SetSoundSplineDrawDebug = "SetSoundSplineDrawDebug",
    SetReverbDebug = "SetReverLogicOpenbDebug",
    PrintHeadPhonePlugIn = "PrintHeadPhonePlugIn",
    SetAudioManagerTestRegionId = "SetAudioManagerTestRegionId",
    SimulateBGMEnterNewRegion = "SimulateBGMEnterNewRegion",
    SetLineSoundDebug = "SetLineSoundDebug",
    SectorSoundDebug = "SectorSoundDebug",
    CircularSoundDebug = "CircularSoundDebug",
    PrintEventsMap = "PrintEventsMap",
    PrintAUAForbidTag = "PrintAUAForbidTag",
    PrintCurAuActionCount = "PrintCurAuActionCount",
    MechanismStateDebug = "MechanismStateDebug",
    TrainMove = "TrainMove",
    TrainHide = "TrainHide",
    TrainShow = "TrainShow",
    TrainDestroy = "TrainDestroy",
    TrainCarriage = "TrainCarriage",
    TrainSpawn = "TrainSpawn",
    TrainState = "TrainState",
    TrainManualItem = "TrainManualItem",
    ListManualCombat = "ListManualCombat",
    DbgTrainInit = "DbgTrainInit",
    StartSpecialQuest = "StartSpecialQuest",
    SuccessSpecialQuest = "SuccessSpecialQuest",
    FailerSpecialQuest = "FailerSpecialQuest",
    PrintDynamicEventInfo = "PrintDynamicEventInfo",
    ForceStartDynQuest = "ForceStartDynQuest",
    CADC = "CompleteAllDispatchCondion",
    ChangeToMaster = "ChangeToMaster",
    ChangeBackToHero = "ChangeBackToHero",
    ChangeSkinModel = "ChangeSkinModel",
    ChangeCharAcc = "ChangeCharAcc",
    ChangeWeaponAcc = "ChangeWeaponAcc",
    ActiveExplores = "ActiveExploreStaticCreator",
    TestRealtimeContentValidate = "TestRealtimeContentValidate",
    TestUploadChat = "TestUploadChat",
    TestUploadReport = "TestUploadReport",
    TestUploadBanLog = "TestUploadBanLog",
    TestDrawGacha = "TestDrawGacha",
    ShowGachaParams = "ShowGachaParams",
    GachaSelfSelect = "GachaSelfSelect",
    TestDrawSkinGacha = "TestDrawSkinGacha",
    FSG = "FinishSystemGuide",
    PSI = "PurchaseShopItem",
    SPSUI = "ShowPurchaseShopUI",
    UnLoadChangeUI = "UnLoadChangeUI",
    SBP = "StartBlueProduct",
    CBP = "CompleteBlueProduct",
    CTime = "ShowClientTime",
    STime = "ShowServerTime",
    RaidInfo = "ShowRaidSeasonInfo",
    EnterRaidFloor = "EnterRaidFloor",
    EnterRiftFloor = "EnterRiftFloor",
    StartBattle = "StartBattle",
    LoadSmallObj = "LoadSmallObjects",
    SetPlayerDilation = "SetPlayerDilation",
    Mem = "Mem",
    CleanLuaTable = "CleanLuaTable",
    ShowAvatarStatus = "ShowAvatarStatus",
    CheckCondition = "CheckCondition",
    ServerCheckCondition = "ServerCheckCondition",
    CheckTalkTriggerCondition = "CheckTalkTriggerCondition",
    StatMonster = "StatMonster",
    StatMonsterMem = "StatMonsterMem",
    StatFX = "StatFX",
    StatLevel = "StatLevel",
    StatRecordLevel = "StatRecordLevel",
    GenerateStripMesh = "GenerateStripMesh",
    UWAUpLoad = "UWAUpLoad",
    PreviewPopup = "PreviewPopup",
    ShowPopup = "ShowPopup",
    ShowRecoverUI = "ShowRecoverUI",
    TestGetCharWeapon = "TestGetCharWeapon",
    DisableCheckBox = "DisableCheckBox",
    EnableCheckBox = "EnableCheckBox",
    TouchSpeedPitch = "TouchSpeedPitch",
    TouchSpeedYaw = "TouchSpeedYaw",
    TouchLimitPitch = "TouchLimitPitch",
    TouchLimitYaw = "TouchLimitYaw",
    SetInvincible = "SetInvincible",
    SetSuperArmorOn = "SetSuperArmorOn",
    SetSuperArmorOff = "SetSuperArmorOff",
    ClearPhantoms = "ClearPhantoms",
    KillAllPhantoms = "KillAllPhantoms",
    CompleteCondition = "CompleteCondition",
    CompleteSystemCondition = "CompleteSystemCondition",
    CompleteSystemConditionWithoutGuide = "CompleteSystemConditionWithoutGuide",
    CompleteSystemConditionWithoutGuideAndBlockQuest = "CompleteSystemConditionWithoutGuideAndBlockQuest",
    ShowSystemUnlock = "ShowSystemUnlock",
    FakeUIUnlockConditionComplete = "FakeUIUnlockConditionComplete",
    MockAllSystemCondition = "MockAllSystemCondition",
    MockSystemCondition = "MockSystemCondition",
    UnLockAllDungeonSelectLevels = "UnLockAllDungeonSelectLevels",
    UnLockAllDungeonLevels = "UnLockAllDungeonLevels",
    PlaySequence = "PlaySequence",
    FSMDebug = "FSMDebug",
    SystemGuideSwitch = "SystemGuideSwitch",
    SuccessAllSystemGuide = "SuccessAllSystemGuide",
    SwitchCullModifier = "SwitchCullModifier",
    I18Time = "I18Time",
    GBFS = "GuideBookFinishSomething",
    EchoAvatar = "EchoAvatar",
    PrintGuideBook = "PrintGuideBook",
    GuideBookGetReward = "GuideBookGetReward",
    ResetEMCache = "ResetEMCache",
    TestWarningToast = "TestWarningToast",
    TestCombineWarningToast = "TestCombineWarningToast",
    StartAutoTest = "StartAutoTest",
    ABTS = "AutoBattleTestServer",
    ABTC = "AutoBattleTestClient",
    StopABT = "StopAutoBattleTest",
    ChangeBuffLastTime = "ChangeBuffLastTime",
    ReduceBuffLayer = "ReduceBuffLayer",
    TestTrackingQuest = "TestTrackingQuest",
    EnterRougeLike = "EnterRougeLike",
    UpgradeAward = "UpgradeAward",
    RogueShopTest = "RogueShopTest",
    RougeDetailsTest = "RougeDetailsTest",
    ShowRougeManual = "ShowRougeManual",
    ShowGetItemsTip = "ShowGetItemsTip",
    ShowUpgradeTip = "ShowUpgradeTip",
    DisableBattleWheel = "DisableBattleWheel",
    EnableBattleWheel = "EnableBattleWheel",
    FillBattleWheel = "FillBattleWheel",
    PrintBattleWheel = "PrintBattleWheel",
    AddPet = "AddPet",
    RemovePet = "RemovePet",
    AddPetAffix = "AddPetAffix",
    RemovePetAffix = "RemovePetAffix",
    GetAllMount = "GetAllMount",
    PrintPlayers = "PrintPlayers",
    PrintTeammates = "PrintTeammates",
    ShowCountdownToast = "ShowCountdownToast",
    AddCountdownTime = "AddCountdownTime",
    EnableChatCheck = "EnableChatCheck",
    ChatToOtherPlayer = "ChatToOtherPlayer",
    ForceUseSkill = "ForceUseSkill",
    ShowHudReward = "ShowHudReward",
    CInitTeamTest = "CInitTeamTest",
    CAddTeammateTest = "CAddTeammateTest",
    CDelTeammateTest = "CDelTeammateTest",
    CTeamInviteTest = "CTeamInviteTest",
    CTestTeamBloodBar = "CTestTeamBloodBar",
    CTestDelBloodBar = "CTestDelBloodBar",
    FXTest = "FXPriorityTest",
    FXTestChar = "FXPriorityTest_Char",
    FXTestOne = "FXPriorityTest_One",
    PrintAllFXPath = "PrintAllFXPath",
    ClearFXTest = "ClearFXTest",
    LevelFXTest = "LevelFXTest",
    PrintAllAssetPath = "PrintAllAssetPath",
    PrintAllPreloadCacheInfo = "PrintAllPreloadCacheInfo",
    UseDebug = "UseDebug",
    obj = "obj",
    EnableShowLevelLoadingInfo = "EnableShowLevelLoadingInfo",
    PUA = "PlayUMGAnimation",
    UAT = "UMGAnimationsTime",
    cdk = "GMUseCDK",
    EMPWA = "EMPlayWidgetAnimation",
    HideAllUI = "HideAllUI",
    UseMobileUnitBudget = "UseMobileUnitBudget",
    DebugTickUnitBudget = "DebugTickUnitBudget",
    OpenMonsterDebug = "OpenMonsterDebug",
    EnableSkillPrediction = "EnableSkillPrediction",
    ForceSimPredictionFailed = "ForceSimPredictionFailed",
    PrintPredictionDebugInfo = "PrintPredictionDebugInfo",
    CrashTest = "CrashTest",
    SetGamepad = "SetGamepad",
    History = "PrintBattleHistory",
    TractedMonsterToPlayer = "TractedMonsterToPlayer",
    TestTractedPlayer = "TestTractedPlayer",
    SkipAngling = "SkipAngling",
    SSRPlaySequence = "SSRPlaySequence",
    NewDeputeTest = "NewDeputeTest",
    DetectiveMinigame = "DetectiveMinigame",
    DetectiveReasoningAni = "DetectiveReasoningAni",
    DRA = "DetectiveReasoningAni",
    StartFlow = "StartFlow",
    StopFlow = "StopFlow",
    OpenWalnutRewardDialog = "OpenWalnutRewardDialog",
    CreateSquad = "CreateSquad",
    QuitGame = "QuitGame",
    SyncTest = "SyncTest",
    GM_SkipMonthCardPay = "GM_SkipMonthCardPay",
    GM_ShowLoginPopup = "GM_ShowLoginPopup",
    GetWorldRegionEidByCreatorId = "GetWorldRegionEidByCreatorId",
    GetWorldRegionEidByManualItemId = "GetWorldRegionEidByManualItemId",
    GetWorldRegionEidByRandomRuleId = "GetWorldRegionEidByRandomRuleId",
    ShowUI = "ShowUI",
    EnablePropEffect = "EnablePropEffect",
    ShowSequenceTime = "ShowSequenceTime",
    CommonActivitySettlement = "CommonActivitySettlement",
    ToggleNewSettlementCamera = "ToggleNewSettlementCamera",
    EnterPaotai = "EnterPaotai",
    EnterEventDungeon = "EnterEventDungeon",
    PrintLevelbound = "PrintLevelbound",
    ShowScenarioPerformanceData = "ShowScenarioPerformanceData",
    ShowScenarioDataOnTick = "ShowScenarioDataOnTick",
    ShowBattleError = "ShowBattleError",
    ShowUIError = "ShowUIError",
    ShowPersonalInfoPage = "ShowPersonalInfoPage",
    VerifyArrayTest = "VerifyArrayTest",
    FloatVerifyArrayTest = "FloatVerifyArrayTest",
    EnableRegionPlayerRandomRoleId = "EnableRegionPlayerRandomRoleId",
    EnableRegionPlayerOnlyShowHeadUI = "EnableRegionPlayerOnlyShowHeadUI",
    URB = "UseResourceBattle",
    AFD = "ApplyAFDTransform",
    CAFD = "CancelAFDTransform",
    NPCSubSystemOnline = "NPCSubSystemOnline",
    NPCSubSystemChangeId = "NPCSubSystemChangeOnlineRegionId",
    ReadyForRegonOnline = "ReadyForRegonOnline",
    RandomChar = "RandomChar",
    ShowGlobalVersion = "ShowGlobalVersion",
    HideGlobalVersion = "HideGlobalVersion",
    OpenOnlineActionView = "OpenOnlineActionView",
    TeamHallRecruitment = "TeamHallRecruitment",
    QueryTeamHallList = "QueryTeamHallList",
    PrintTeamHallRecruitmentState = "PrintTeamHallRecruitmentState",
    SwitchMobileHUDLayout = "SwitchMobileHUDLayout",
    OpenMultiChallenge = "OpenMultiChallenge",
    ChangeDSMonsterFramingNodeConfig = "ChangeDSMonsterFramingNodeConfig",
    HideStoryUI = "HideStoryUI",
    HideEntertainmentUI = "HideEntertainmentUI",
    GetAllOptPackages = "GetAllOptPackages",
    GetMultiOptRewards = "GetMultiOptRewards",
    Eids = "ShowEids",
    ActorSnapShot = "ActorSnapShot",
    CreateAutoChessMonster = "CreateAutoChessMonster",
    RemoveAutoChessMonster = "RemoveAutoChessMonster",
    AutoChessUI = "OpenAutoChessUI",
    AutoChessBuffDetail = "OpenAutoChessBuffDetailUI",
    AutoChessDeputeMonsterInfo = "OpenAutoChessDeputeMonsterInfoUI",
    OpenFameMainUI = "OpenFameMainUI",
    ReputationExpAdd = "ReputationExpAdd",
    CreateNewTreasureItemToPocket = "CreateNewTreasureItemToPocket",
    SoloTreasureBag = "SoloTreasureBag",
    OpenUIAndAddSoloTreaureScore = "OpenUIAndAddSoloTreaureScore",
    OpenUIMainSoloTreasure = "OpenUIMainSoloTreasure",
    OpenUISoloTreasurePermanentIllustrated = "OpenUISoloTreasurePermanentIllustrated",
    OpenUISoloTreasurePermanentLimitReward = "OpenUISoloTreasurePermanentLimitReward",
    OpenUISoloTreasurePermanentLevel = "OpenUISoloTreasurePermanentLevel",
    PermanentSoloTreasureDebugReset = "PermanentSoloTreasureDebugReset",
    OpenReturnWelcomeBanner = "OpenReturnWelcomeBanner",
    OpenSecPassWordUI = "OpenSecPassWordUI",
    VerifySecPassword = "VerifySecPassword",
    ShowWaterMark = "ShowWaterMark",
    ExportAllAssetPathFromModelData = "ExportAllAssetPathFromModelData",
    SetLOD = "SetLOD",
    ExportHairAnimSequence = "ExportHairAnimSequence",
    TestPlay = "TestPlay",
    TestCoopCreate = "TestCoopCreate",
    GP = "GP",
    GenerateNpcLocation = "GenerateNpcLocation",
    ShowNetPrint = "ShowNetPrint",
    TestRaceInGame = "TestRaceInGame",
    GuildInit = "GuildInit",
    GuildResource = "GuildResource",
    StartSlideFromPoint = "StartSlideFromPoint",
    LaunchAFKWidget = "LaunchAFKWidget",
    AFK = "LaunchAFKWidget",
    SendAFKChatCount = "SendAFKChatCount",
    SimulatePickup = "SimulatePickup",
    QuestReviewMock = "QuestReviewMock",
    SeasonAbyssSettlementMock = "SeasonAbyssSettlementMock",
    TDS = "TestDelegateSig"
  }
  for CommandName, FunctionName in pairs(GMCommandExtensions.Commands) do
    local UpperCommandName = string.upper(CommandName)
    for ExistingCommandName in pairs(self.Commands) do
      assert(string.upper(ExistingCommandName) ~= UpperCommandName, string.format("GM指令冲突: %s", CommandName))
    end
    self.Commands[CommandName] = FunctionName
  end
end

function GM_Command:GuildResource()
  local Avatar = self:GetClientAvatar()
  ScreenPrint(Avatar.GuildInfo.GuildHomeData.Fund)
end

function GM_Command:GuildInit()
  local function SuccessCallback(...)
    DebugPrint("lxc: WBP_Battle_C:OnGuildConstructionBtnClicked 进入建造模式")
    
    local ErrCode, RelatedData, BuildLock = ...
    if not ErrCode then
      DebugPrint("lxc: WBP_Battle_C:OnGuildConstructionBtnClicked no ErrCode")
      return
    end
    if not RelatedData then
      DebugPrint("lxc: WBP_Battle_C:OnGuildConstructionBtnClicked no data")
      return
    end
    if not BuildLock then
      DebugPrint("lxc: WBP_Battle_C:OnGuildConstructionBtnClicked no BuildLock")
      return
    end
    local bCanEnterBuild = RelatedData.PermissionSummary.CanEnterBuild
    DebugPrint("lxc: WBP_Battle_C:OnGuildConstructionBtnClicked ErrorCode:" .. ErrCode)
    DebugPrint("lxc: WBP_Battle_C:OnGuildConstructionBtnClicked bCanEnterBuild:" .. tostring(bCanEnterBuild))
    DebugPrint(string.format("lxc: WBP_Battle_C:OnGuildConstructionBtnClicked IsLocked: %s, IsSelf: %s", tostring(BuildLock.IsLocked), tostring(BuildLock.IsSelf)))
    if not ErrorCode:Check(ErrCode) then
      return
    end
    if not bCanEnterBuild then
      UIManager(self):ShowUITip(UIConst.Tip_CommonToast, "UI_NoEditPermission_2")
      return
    end
    if BuildLock.IsLocked and not BuildLock.IsSelf then
      UIManager(self):ShowUITip(UIConst.Tip_CommonToast, string.format(GText("UI_GuildConstructing"), BuildLock.HolderName))
      return
    end
    local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
    if not GameMode.GuildConstructManager then
      GameMode:InitGuildConstruct()
    end
    GameMode:EnterGuildConstructModifyMode()
  end
  
  local Avatar = self:GetClientAvatar()
  Avatar:GuildHomeEnterBuild(SuccessCallback)
end

function GM_Command:OpenUIMainSoloTreasure(Mode)
  local EventId = 103014
  UIManager(self):LoadUINew("ActivitySoloTreasureMain", EventId, Mode)
end

function GM_Command:OpenUISoloTreasurePermanentIllustrated(Mode)
  UIManager(self):LoadUINew("SoloTreasurePermanentIllustrated", Mode)
end

function GM_Command:OpenUISoloTreasurePermanentLimitReward()
  local SoloTreasurePermanentDataModel = require("BluePrints.UI.UI_PC.SoloTreasure.SoloTreasurePermanentDataModel")
  SoloTreasurePermanentDataModel:OpenReward()
  DebugPrint("cjh @ OpenUISoloTreasurePermanentLimitReward")
end

function GM_Command:OpenUISoloTreasurePermanentLevel()
  UIManager(self):LoadUINew("SoloTreasurePermanentMain")
end

function GM_Command:PermanentSoloTreasureDebugReset()
  local PermanentSoloTreasureDataModel = require("BluePrints.UI.WBP.Activity.Widget.SoloTreasure.PermanentSoloTreasureDataModel")
  PermanentSoloTreasureDataModel:PermanentSoloTreasureDataModelDebugReset()
end

function GM_Command:OpenAutoChessDeputeMonsterInfoUI(MissionID)
  local MissionID = tonumber(MissionID)
  UIManager(self):LoadUINew("AutoChessDeputeMonsterInfoUI", MissionID)
end

function GM_Command:OpenAutoChessBuffDetailUI(MissionID)
  local MissionID = tonumber(MissionID)
  UIManager(self):LoadUINew("AutoChessBuffDetail", MissionID)
end

function GM_Command:OpenUIAndAddSoloTreaureScore(AddScore)
  local UI = UIManager(GWorld.GameInstance):LoadUINew("SoloTreasureCountDownTip")
  local RealScore = tonumber(AddScore)
  if type(RealScore) == "number" then
    EventManager:FireEvent(EventID.OnUpdateGameScore, RealScore)
  end
end

function GM_Command:LGCTEST(UUid)
  local InventoryController = require("BluePrints.UI.WBP.SoloTreasure.Widget.Inventory.InventoryController")
  local TreasureDatas = InventoryController:GetTreasureDatasById(10111)
  local MainWidget = InventoryController.MainWidget
  MainWidget:BlockAllUIInput(false)
end

function GM_Command:WVActivate(EntryId)
  if not EntryId then
    print("[WeaponVerify] 请输入词条ID，例如：WVActivate 1")
    return
  end
  EntryId = tonumber(EntryId)
  local EntryData = DataMgr.WeaponVerifyEntry[EntryId]
  if not EntryData then
    print("[WeaponVerify] 词条不存在，ID=" .. tostring(EntryId))
    return
  end
  local Battle = Battle(self.Player)
  if not IsValid(Battle) then
    print("[WeaponVerify] 请先进入战斗场景")
    return
  end
  local GpIds = EntryData.GlobalPassives or {}
  print("[WeaponVerify] 激活词条 " .. EntryId .. "，包含全局被动：" .. table.concat(GpIds, ", "))
  for _, GpId in ipairs(GpIds) do
    Battle:AddGlobalPassive(GpId, nil)
  end
  Battle:PrintCurrentGlobalPassives()
end

function GM_Command:WVDeactivate(EntryId)
  if not EntryId then
    print("[WeaponVerify] 请输入词条ID，例如：WVDeactivate 1")
    return
  end
  EntryId = tonumber(EntryId)
  local EntryData = DataMgr.WeaponVerifyEntry[EntryId]
  if not EntryData then
    print("[WeaponVerify] 词条不存在，ID=" .. tostring(EntryId))
    return
  end
  local Battle = Battle(self.Player)
  if not IsValid(Battle) then
    print("[WeaponVerify] 请先进入战斗场景")
    return
  end
  local GpIds = EntryData.GlobalPassives or {}
  print("[WeaponVerify] 取消词条 " .. EntryId .. "，移除全局被动：" .. table.concat(GpIds, ", "))
  for _, GpId in ipairs(GpIds) do
    Battle:RemoveGlobalPassive(GpId, nil)
  end
  Battle:PrintCurrentGlobalPassives()
end

function GM_Command:WVDeactivateAll()
  local Battle = Battle(self.Player)
  if not IsValid(Battle) then
    print("[WeaponVerify] 请先进入战斗场景")
    return
  end
  local Count = 0
  for _, EntryData in pairs(DataMgr.WeaponVerifyEntry) do
    local GlobalPassives = EntryData.GlobalPassives or {}
    for _, GpId in ipairs(GlobalPassives) do
      Battle:RemoveGlobalPassive(GpId, nil)
    end
    if #GlobalPassives > 0 then
      Count = Count + 1
    end
  end
  print("[WeaponVerify] 已尝试移除所有词条，共 " .. Count .. " 条")
  Battle:PrintCurrentGlobalPassives()
end

function GM_Command:GMUseCDK(CDK)
  local Avatar = self:GetClientAvatar()
  Avatar:UseCDK(CDK)
end

function GM_Command:ShowScenarioDataOnTick()
  local GameInstance = GWorld.GameInstance
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  UE4.UKismetSystemLibrary.ExecuteConsoleCommand(Player, "stat unit", nil)
  UE4.UKismetSystemLibrary.ExecuteConsoleCommand(Player, "DumpMeshLODData", nil)
  if Player:IsExistTimer("DataOnTick") then
    Player:RemoveTimer("DataOnTick")
    URuntimeCommonFunctionLibrary.RemoveOnScreenDebugMessage(28)
  else
    Player:AddTimer(0.5, self.ShowScenarioPerformanceData, true, 0.1, "DataOnTick", true)
    self:ShowScenarioPerformanceData()
  end
end

function GM_Command:ShowScenarioPerformanceData()
  local GameInstance = GWorld.GameInstance
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  local LODDataArr = URuntimeCommonFunctionLibrary.GetStaticMeshTrianglesTopTen(Player:GetWorld()):ToTable()
  local BigSpace = string.rep(" ", 100)
  local SmallSpace = string.rep(" ", 10)
  local Message = "" .. BigSpace
  for Index, StaticMeshLODData in ipairs(LODDataArr) do
    Message = Message .. "StaticMeshName: " .. StaticMeshLODData.ActorName .. SmallSpace .. "StaticMeshNum: " .. StaticMeshLODData.ActorNum
    Message = Message .. "\n" .. BigSpace
    for i = 1, StaticMeshLODData.LODNum do
      if StaticMeshLODData.CurLODIndex and StaticMeshLODData.CurLODIndex >= 0 and StaticMeshLODData.CurLODIndex + 1 == i then
        Message = Message .. "->->-> LOD" .. i - 1 .. "(Triangles: " .. StaticMeshLODData.NumTriangles[i] / StaticMeshLODData.ActorNum .. ", Vertices: " .. StaticMeshLODData.NumVertices[i] / StaticMeshLODData.ActorNum .. ")" .. "<-<-<-" .. SmallSpace
      else
        Message = Message .. " LOD" .. i - 1 .. "(Triangles: " .. StaticMeshLODData.NumTriangles[i] / StaticMeshLODData.ActorNum .. ", Vertices: " .. StaticMeshLODData.NumVertices[i] / StaticMeshLODData.ActorNum .. ")" .. SmallSpace
      end
    end
    Message = Message .. [[


]] .. BigSpace
  end
  URuntimeCommonFunctionLibrary.AddOnScreenDebugMessage(28, 3600, FColor(255, 255, 255), Message, false, FVector2D(1, 1))
end

function GM_Command:UseDebug(bOn)
  if nil == bOn then
    bOn = "1"
  end
  local LuaPanda = require("LuaPanda")
  if "1" == bOn then
    LuaPanda.reGetSock()
    LuaPanda.start()
  else
    LuaPanda.stopAttach()
  end
end

function GM_Command:CTestDelBloodBar(Eid)
  local UIMgr = UIManager(self:GetGameInstance())
  Eid = tonumber(Eid)
  local BattleView = UIMgr:GetUIObj("BattleMain")
  BattleView.VB_PlayerBar:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  BattleView:RemoveBattleTeamBloodBar(Eid)
end

function GM_Command:CTestTeamBloodBar(Eid)
  Eid = tonumber(Eid)
  local UIMgr = UIManager(self:GetGameInstance())
  local BattleView = UIMgr:GetUIObj("BattleMain")
  BattleView.VB_PlayerBar:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  BattleView:AddBattleTeamBloodBar(Eid, true, true)
end

function GM_Command:CTeamInviteTest()
  local InviteInfo = {
    Uid = 23333,
    HeadIconId = TeamController:GetAvatar().HeadIconId,
    IsOnline = true,
    Nickname = "test2",
    Level = 3
  }
  TeamController:RecvTeamBeInvited(InviteInfo)
end

function GM_Command:CInitTeamTest()
  local FakeTeam = {
    TeamId = 2,
    LeaderId = TeamController:GetAvatar().Uid,
    Hostnum = 101,
    Members = {
      {
        Uid = 23333,
        HeadIconId = TeamController:GetAvatar().HeadIconId,
        IsOnline = true,
        Nickname = "test2"
      },
      TeamController:GetAvatar(),
      {
        Uid = 23335,
        HeadIconId = TeamController:GetAvatar().HeadIconId,
        IsOnline = true,
        Nickname = "test2"
      },
      {
        Uid = 23336,
        HeadIconId = TeamController:GetAvatar().HeadIconId,
        IsOnline = true,
        Nickname = "test2"
      }
    }
  }
  TeamController:RecvTeamOnInit(FakeTeam)
end

function GM_Command:CAddTeammateTest(Uid)
  local FakeMember = {
    Uid = tonumber(Uid),
    HeadIconId = TeamController:GetAvatar().HeadIconId,
    IsOnline = true,
    Nickname = "test2"
  }
  TeamController:RecvTeamOnAddPlayer(FakeMember)
end

function GM_Command:CDelTeammateTest(Uid)
  if "0" ~= Uid then
    TeamController:RecvTeamOnDelPlayer(tonumber(Uid), CommonConst.LeaveTeamReason.Willing)
  else
    TeamController:RecvTeamOnDelPlayer(23333, CommonConst.LeaveTeamReason.Willing)
    local FakeMember = {
      Uid = 23336,
      HeadIconId = TeamController:GetAvatar().HeadIconId,
      IsOnline = true,
      Nickname = "test2"
    }
    TeamController:RecvTeamOnAddPlayer(FakeMember)
    TeamController:RecvTeamOnDelPlayer(23335, CommonConst.LeaveTeamReason.Willing)
    FakeMember = {
      Uid = 23337,
      HeadIconId = TeamController:GetAvatar().HeadIconId,
      IsOnline = true,
      Nickname = "test2"
    }
    TeamController:RecvTeamOnAddPlayer(FakeMember)
    FakeMember = {
      Uid = 23338,
      HeadIconId = TeamController:GetAvatar().HeadIconId,
      IsOnline = true,
      Nickname = "test2",
      TeamController:RecvTeamOnAddPlayer(FakeMember)
    }
  end
end

function GM_Command:EnableChatCheck(bOn)
  bOn = tonumber(bOn)
  ChatCommon.IgnoreSensitiveCheck = 0 == bOn
end

function GM_Command:ChatToOtherPlayer(Uid, Count, Content)
  Count = Count or 60
  for i = 1, tonumber(Count) do
    Content = Content or "2333"
    GWorld:GetAvatar():ChatToPlayer(tonumber(Uid), Content .. i)
  end
end

function GM_Command:ResetEMCache(Key, CacheType)
  local EMCache = require("EMCache.EMCache")
  if not Key or "" == Key then
    EMCache:Reset()
    return
  end
  CacheType = string.lower(CacheType or "")
  local bResetCommon = "user" ~= CacheType
  local bResetUser = "common" ~= CacheType
  if bResetCommon then
    EMCache:Remove(Key, false)
    EMCache:SaveCommon()
  end
  if bResetUser then
    EMCache:Remove(Key, true)
    EMCache:SaveUser()
  end
end

function GM_Command:ShowNetPrint()
  if not self.Player or not self.Player.RPCComponent then
    return
  end
  local bEnable = not GM_Command.bShowNetworkDebugPrint and true
  GM_Command.bShowNetworkDebugPrint = bEnable
  self.Player.RPCComponent:ServerRegisterNetworkDebugPrint(bEnable)
  DebugPrint("ShowNetPrint bEnable", bEnable)
end

function GM_Command:ExecuteGM(WorldContextObject, FunctionName, Args, IsClient, IsDedicatedServer)
  if IsDedicatedServer then
    self:DedicatedServerGM(WorldContextObject, FunctionName, Args)
  elseif IsClient then
    self:ClientGM(WorldContextObject, FunctionName, Args)
  else
    self:ServerGM(FunctionName, Args)
  end
end

function GM_Command:DedicatedServerGM(WorldContextObject, FunctionName, Args)
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(WorldContextObject)
  assert(GameInstance, "找不到GameInstance")
  self.Player = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  local _Battle = Battle(self.Player)
  assert(_Battle, "没找到Battle")
  assert(not IsStandAlone(self.Player), "不能在单机情况下使用DSGM")
  local EffectResults = require("BluePrints.Combat.BattleLogic.EffectResults")
  local Result = EffectResults.Result()
  Result:Add(FunctionName, Args)
  Result = Result:ToEffectStruct()
  self.Player:GMServerBattleCommand(Result)
end

function GM_Command:ClientGM(WorldContextObject, FunctionName, Args)
  local function SplitArgs(_Args)
    if type(_Args) == "string" then
      local ReturnArgs = {}
      
      for Arg in string.gmatch(_Args, "%S+") do
        table.insert(ReturnArgs, Arg)
      end
      return ReturnArgs
    end
    return _Args
  end
  
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(WorldContextObject) or GWorld.GameInstance
  assert(GameInstance, "找不到GameInstance")
  self.Player = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  local Result
  local GMIntegrationData = DataMgr.GMIntegration[FunctionName]
  if GMIntegrationData then
    for _, Command in pairs(GMIntegrationData.GMCommands) do
      UE4.UKismetSystemLibrary.ExecuteConsoleCommand(GameInstance, Command)
    end
  else
    local RealFunctionName = self.Commands[string.upper(FunctionName)]
    if RealFunctionName then
      local Func = self[RealFunctionName]
      assert(Func, "错误的函数名:" .. RealFunctionName)
      FunctionName = RealFunctionName
      if Args then
        FunctionName = FunctionName .. " " .. tostring(Args)
      end
      Result = Func(self, table.unpack(SplitArgs(Args)))
    else
      if Args then
        FunctionName = FunctionName .. " " .. Args
      end
      local LocalFunctionStr = [[
                local A = self.Avatar
                local P = self.Player
                local W = self.Player:GetCurrentWeapon()
                local B = Battle(self.Player)
                local GameMode = UE4.UGameplayStatics.GetGameMode(P)
                local GameState = UE4.UGameplayStatics.GetGameState(P)
                local GameInstance = UE4.UGameplayStatics.GetGameInstance(P)
                local UIManager = GameInstance:GetGameUIManager()
                local E = function(eid)
                    return B:GetEntity(eid)
                end
                local ObjectId = function (obj_str)
                    return CommonUtils.Str2ObjId("ObjectId(\""..obj_str.."\")")
                end
            ]]
      local ExecStr = "return function(self) " .. LocalFunctionStr .. "return " .. FunctionName .. " end"
      local Func = load(ExecStr)
      if not Func then
        ExecStr = "return function(self) " .. LocalFunctionStr .. FunctionName .. " end"
        Func = load(ExecStr)
      end
      assert(Func, "错误的代码:" .. ExecStr)
      local RealFunc = Func()
      Result = RealFunc(self)
    end
  end
  if nil == Result then
    Result = "nil"
  end
  PrintTable({FunctionName = FunctionName, Result = Result}, 1, "GM指令执行结果")
end

function GM_Command:ServerGM(FunctionName, Args)
  DebugPrint(string.format("ServerGM, %s, %s", FunctionName, Args))
  local args = {}
  for arg in string.gmatch(Args, "%S+") do
    table.insert(args, arg)
  end
  self:Server_Command(FunctionName, args)
end

function GM_Command:ServerBattleCommand(FunctionName, ...)
  local battle = Battle(self.Player)
  assert(battle, "没找到battle")
  local func = battle["GM_" .. FunctionName]
  assert(func, "没找到函数:GM_" .. FunctionName)
  local Args = (...)
  if type(Args) ~= "table" then
    Args = {
      ...
    }
  end
  if IsStandAlone(self.Player) then
    func(battle, table.unpack(Args))
    return
  end
  local EffectResults = require("BluePrints.Combat.BattleLogic.EffectResults")
  local Result = EffectResults.Result()
  Result:Add(FunctionName, Args)
  Result = Result:ToEffectStruct()
  self.Player:GMServerBattleCommand(Result)
end

function GM_Command:DedicatedServerCommand(Func, ...)
  local MyPlayerController = UE4.UGameplayStatics.GetPlayerController(self:GetGameInstance(), 0)
  assert(MyPlayerController, "非法PlayerController")
  local Args = {
    ...
  }
  local msgpack = require("msgpack_core")
  local ArgsStr = msgpack.pack(Args)
  local ArgsMessage = FMessage()
  ArgsMessage:SetBytes(ArgsStr, #ArgsStr)
  if IsStandAlone(self.Player) then
    local LocalFunc = MyPlayerController["GM_" .. Func]
    assert(LocalFunc, "没找到函数:GM_" .. Func)
    LocalFunc(MyPlayerController, ArgsMessage)
    return
  end
  MyPlayerController:GMDedicatedServerCommand(Func, ArgsMessage)
end

function GM_Command:Server_Command(FunctionName, Args)
  local Avatar = self:GetClientAvatar()
  if nil == Avatar then
    ScreenPrint("can not find avatar")
    return
  end
  
  local function callback(Ret, ...)
    DebugPrint("ServerGM Callback", FunctionName, Ret)
    local t = {
      ...
    }
    DebugPrintTable(t, 5)
    if Ret == ErrorCode.RET_FAIL then
      return
    end
    if "scl" == FunctionName then
      self:ClientGM("attr", "Level " .. table.unpack(Args))
    end
    EventManager:FireEvent(EventID.ServerGMSucceed, FunctionName)
  end
  
  Avatar:CallServer("DoGmCommand", callback, FunctionName, table.unpack(Args))
end

function GM_Command:MoneyTreeTestRandom(EventId, ClaimIndex, Count)
  self:Server_Command("MoneyTreeTestRandom", {
    EventId,
    ClaimIndex,
    Count
  })
end

function GM_Command:ReloadAll(...)
  UUnLuaFunctionLibrary.HotReload()
end

function GM_Command:Hotfix(...)
  local HotfixData = require("Datas.HotfixData")
  assert(HotfixData.index, "需要填写HotfixData.index")
  assert(HotfixData.script, "需要填写HotfixData.script")
  local UnLuaHotReload = require("UnLuaHotReload")
  require("HotFix").ExecHotFix(HotfixData.index, HotfixData.script, true)
  GWorld.HotfixDataIndex = HotfixData.index
  if not IsStandAlone(self.Player) then
    self:ServerBattleCommand("Hotfix")
  end
end

function GM_Command:GetAvatar(...)
  local Args = {
    ...
  }
  local length = #Args
  local avatar = self:GetClientAvatar()
  if not avatar then
    return
  end
  local client_attr = avatar:GetClientAttrs()
  local result = client_attr
  if length > 0 then
    for i = 1, length do
      result = result[Args[i]]
    end
  end
  PrintTable({result = result}, 10)
end

function GM_Command:GetServerAvatar(...)
  local avatar = self:GetClientAvatar()
  if not avatar then
    return
  end
  avatar:GetServerAvatar(...)
end

function GM_Command:LowQuality()
  local GameInstance = self:GetGameInstance()
  assert(GameInstance, "找不到GameInstance")
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  local Controller = Player:GetController()
  Controller:ShowFlags("DynamicShadows", false)
  Controller:ShowFlags("VolumetricFog", false)
  Controller:ShowFlags("PointLights", false)
  Controller:ShowFlags("InstancedFoliage", false)
  Controller:ShowFlags("InstancedGrass", false)
  Player.CharacterFashion:HideHairCapture()
end

function GM_Command:ShowFlag(Name, bShow)
  local GameInstance = self:GetGameInstance()
  assert(GameInstance, "找不到GameInstance")
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  local Controller = Player:GetController()
  if "1" == bShow then
    Controller:ShowFlags(Name, true)
  elseif "0" == bShow then
    Controller:ShowFlags(Name, false)
  end
end

function GM_Command:SetGuildBadgeVisible(Visible)
  if "0" ~= Visible and "1" ~= Visible then
    return "参数错误：GuildBadgeVisible <0|1>"
  end
  local Avatar = self:GetClientAvatar()
  if not Avatar then
    return "找不到Avatar"
  end
  Avatar:SetShowGuildBadge(function(ErrCode)
    DebugPrint("SetGuildBadgeVisible", Visible, ErrCode)
  end, "1" == Visible)
  return "已请求设置公会标志显隐，等待服务器同步"
end

function GM_Command:QualityLevel(Level)
  local GameInstance = self:GetGameInstance()
  UEMGameInstance.SetOverallScalabilityLevel(Level and tonumber(Level) or -1)
  Const.ScalabilityUpdateTime = Const.ScalabilityUpdateTime + 1
end

function GM_Command:OpenDNASeasonBag()
  return require("Test.DNASeasonBag.GMPreview"):Open(self:GetGameInstance())
end

function GM_Command:CloseDNASeasonBag()
  return require("Test.DNASeasonBag.GMPreview"):Close()
end

function GM_Command:OpenUI(UIName, ...)
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  local SystemUIConfig = DataMgr.SystemUI[UIName]
  if nil ~= SystemUIConfig then
    return UIManager:LoadUINew(UIName, ...)
  end
  local UIConfig = UIConst.AllUIConfig[UIName]
  if nil == UIConfig then
    ScreenPrint(string.format("Not find UIConfig Which Name is %s", UIName))
    return
  end
  return UIManager:LoadUI(UIConfig.resource, UIName, UIConfig.zorder)
end

function GM_Command:QuestReviewMock(QuestId)
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance and GameInstance:GetGameUIManager()
  if not UIManager then
    ScreenPrint("[QuestReviewMock] 找不到 UIManager，无法打开界面")
    return
  end
  local Ok, CreateMockData = pcall(require, "Test.UI.QuestReviewMockData")
  if not Ok then
    ScreenPrint("[QuestReviewMock] 加载假数据失败（测试数据不随发行包走）：" .. tostring(CreateMockData))
    return
  end
  local Chapters = CreateMockData()
  local TargetQuestId = tonumber(QuestId)
  if 0 == TargetQuestId then
    TargetQuestId = nil
  end
  UIManager:LoadUINew("QuestReviewRoot", Chapters, TargetQuestId)
  ScreenPrint(string.format("[QuestReviewMock] 已用假数据打开回溯界面：%d 个章节，一次性定位任务：%s", #Chapters, TargetQuestId and tostring(TargetQuestId) or "无"))
end

function GM_Command:SeasonAbyssSettlementMock(Index)
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance and GameInstance:GetGameUIManager()
  if not UIManager then
    ScreenPrint("[SeasonAbyssSettlementMock] 找不到 UIManager，无法打开界面")
    return
  end
  local Ok, CreateMock = pcall(require, "Test.UI.SeasonAbyssSettlementMockData")
  if not Ok then
    ScreenPrint("[SeasonAbyssSettlementMock] 加载假数据失败（测试数据不随发行包走）：" .. tostring(CreateMock))
    return
  end
  local Cases = CreateMock()
  local Idx = "list" == Index and 0 or tonumber(Index) or 1
  if 0 == Idx then
    ScreenPrint(string.format("[SeasonAbyssSettlementMock] 共 %d 个用例：", #Cases))
    for i, Case in ipairs(Cases) do
      ScreenPrint(string.format("  %d. %s —— %s", i, Case.Name, Case.Desc or ""))
    end
    ScreenPrint("用法：gm SeasonAbyssSettlementMock [序号|list]")
    return
  end
  local Case = Cases[Idx]
  if not Case then
    ScreenPrint(string.format("[SeasonAbyssSettlementMock] 用例 %s 不存在（共 %d 个）", tostring(Idx), #Cases))
    return
  end
  local Widget = UIManager:LoadUINew("SeasonAbyssSettlement", Case.Data)
  if not Widget then
    ScreenPrint("[SeasonAbyssSettlementMock] 界面没打开：检查 SystemUI 表的 SeasonAbyssSettlement 与蓝图路径是否一致")
    return
  end
  Widget:BindEventOnExit(self, function()
    ScreenPrint("[SeasonAbyssSettlementMock] 收到退出回调")
  end)
  Widget:BindEventOnRetry(self, function(_, Req)
    ScreenPrint(string.format("[SeasonAbyssSettlementMock] 再次挑战：Floor=%s FloorId=%s", tostring(Req and Req.Floor), tostring(Req and Req.FloorId)))
  end)
  Widget:BindEventOnGotoFloor(self, function(_, Req)
    ScreenPrint(string.format("[SeasonAbyssSettlementMock] 前往：Floor=%s FloorId=%s Index=%s", tostring(Req and Req.Floor), tostring(Req and Req.FloorId), tostring(Req and Req.Index)))
  end)
  Widget:BindEventOnQuickJumpChanged(self, function(_, bChecked)
    ScreenPrint("[SeasonAbyssSettlementMock] 快速前往勾选：" .. tostring(bChecked))
  end)
  Widget:BindEventOnFloorSelected(self, function(_, Item, FloorIndex)
    ScreenPrint(string.format("[SeasonAbyssSettlementMock] 选中层：Floor=%s Index=%s", tostring(Item and Item.Floor), tostring(FloorIndex)))
  end)
  Widget:BindEventOnClosed(self, function()
    ScreenPrint("[SeasonAbyssSettlementMock] 界面已关闭")
  end)
  if Case.Ranking then
    Widget:SetRankData(Case.Ranking)
  end
  ScreenPrint(string.format("[SeasonAbyssSettlementMock] 已打开用例 %d：%s", Idx, Case.Name))
end

local function BuildAppearanceRankMockData()
  local Avatar = GWorld:GetAvatar()
  local BaseUid = Avatar and Avatar.Uid or 10000001
  local MockHeadIconStart = 10001
  local MockHeadFrameStart = 10001
  local SelfRankInfo = {
    Rank = 3,
    Uid = BaseUid,
    Nickname = Avatar and Avatar.Nickname or "PlayerSelf",
    Level = Avatar and Avatar.Level or 60,
    Score = 9520,
    HeadIconId = Avatar and Avatar.HeadIconId or 1001001,
    HeadFrameId = Avatar and Avatar.HeadFrameId or 1002001,
    TitleBefore = Avatar and Avatar.TitleBefore or -1,
    TitleAfter = Avatar and Avatar.TitleAfter or -1,
    TitleFrame = Avatar and Avatar.TitleFrame or 10001,
    BanState = 0
  }
  local TopNInfo = {}
  for i = 1, 10 do
    TopNInfo[i] = {
      Uid = BaseUid + i,
      Nickname = string.format("RankUser_%02d", i),
      Level = 20 + i,
      Score = 12000 - i * 230,
      HeadIconId = MockHeadIconStart + i - 1,
      HeadFrameId = MockHeadFrameStart + i - 1,
      TitleBefore = -1,
      TitleAfter = -1,
      TitleFrame = 10001,
      BanState = 0
    }
  end
  TopNInfo[3] = {
    Uid = SelfRankInfo.Uid,
    Nickname = SelfRankInfo.Nickname,
    Level = SelfRankInfo.Level,
    Score = SelfRankInfo.Score,
    HeadIconId = SelfRankInfo.HeadIconId,
    HeadFrameId = SelfRankInfo.HeadFrameId,
    TitleBefore = SelfRankInfo.TitleBefore,
    TitleAfter = SelfRankInfo.TitleAfter,
    TitleFrame = SelfRankInfo.TitleFrame,
    BanState = 0
  }
  return SelfRankInfo, TopNInfo
end

local function SafeGTextForGM(TextKey)
  if not TextKey or "" == TextKey then
    return ""
  end
  local Ok, Result = pcall(GText, TextKey)
  if Ok and Result then
    return Result
  end
  return TextKey
end

local function BuildAppearanceImportSharerInfo(Avatar)
  return {
    Nickname = Avatar and Avatar.Nickname or "",
    Level = Avatar and Avatar.Level or 0,
    HeadIconId = Avatar and Avatar.HeadIconId or 0,
    HeadFrameId = Avatar and Avatar.HeadFrameId or 0,
    TitleBefore = Avatar and Avatar.TitleBefore or nil,
    TitleAfter = Avatar and Avatar.TitleAfter or nil,
    TitleFrame = Avatar and Avatar.TitleFrame or nil
  }
end

local function ResolveAppearanceImportTargetChar(Avatar, CharUuidOrAppearanceIndex)
  if not Avatar or not Avatar.Chars then
    return nil, nil
  end
  local TargetCharUuid = CharUuidOrAppearanceIndex
  local TargetAppearanceIndex
  if CharUuidOrAppearanceIndex and tonumber(CharUuidOrAppearanceIndex) then
    TargetCharUuid = nil
    TargetAppearanceIndex = tonumber(CharUuidOrAppearanceIndex)
  end
  local Char
  if TargetCharUuid and Avatar.Chars[TargetCharUuid] then
    Char = Avatar.Chars[TargetCharUuid]
  end
  if not Char and Avatar.CurrentChar and Avatar.Chars[Avatar.CurrentChar] then
    Char = Avatar.Chars[Avatar.CurrentChar]
  end
  if not Char then
    for _, Value in pairs(Avatar.Chars) do
      Char = Value
      break
    end
  end
  return Char, TargetAppearanceIndex
end

local function BuildAppearanceImportPlanInfo(Char, Avatar, AppearanceIndex)
  if not Char or not Avatar then
    return nil, nil
  end
  local TargetAppearanceIndex = tonumber(AppearanceIndex) or Char.CurrentAppearanceIndex or 1
  local AppearanceSuit = Char.AppearanceSuits and Char.AppearanceSuits[TargetAppearanceIndex]
  if not AppearanceSuit then
    return nil, nil
  end
  local CharData = DataMgr.Char[Char.CharId]
  local TargetName = CharData and SafeGTextForGM(CharData.CharName) or ""
  local PlanNameKey = AppearanceSuit.AppearanceName
  if not PlanNameKey or "" == PlanNameKey then
    PlanNameKey = "UI_Squad_Appearance_TITLE" .. tostring(TargetAppearanceIndex)
  end
  local PlanName = SafeGTextForGM(PlanNameKey)
  return {
    Version = 1,
    ShareType = "CharAppearancePlan",
    TargetType = "Char",
    TargetId = Char.CharId,
    TargetName = TargetName,
    PlanIndex = TargetAppearanceIndex,
    PlanName = PlanName,
    DisplayText = string.format("%s - %s", TargetName, PlanName),
    AppearanceInfo = Char:DumpAppearanceSuit(Avatar, TargetAppearanceIndex),
    SharerInfo = BuildAppearanceImportSharerInfo(Avatar)
  }, TargetAppearanceIndex
end

function GM_Command:OpenAppearanceRank(Mode)
  local AppearanceRankModel = require("BluePrints.UI.WBP.Appearance.AppearanceRankModel")
  local ModeText = tostring(Mode or "0")
  if "1" == ModeText then
    local SelfRankInfo, TopNInfo = BuildAppearanceRankMockData()
    AppearanceRankModel:LoadUI(SelfRankInfo, TopNInfo)
    return
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  AppearanceRankModel:Open()
end

function GM_Command:OpenAppearanceCollectTask(EventId)
  local DefaultEventId = 103024
  local RealEventId = tonumber(EventId) or DefaultEventId
  return self:OpenUI("ActivitySkinCollectTask", RealEventId)
end

function GM_Command:OpenAppearanceImport(CharUuidOrAppearanceIndex, AppearanceIndex)
  local Avatar = self:GetClientAvatar()
  if not Avatar then
    ScreenPrint("打开外观导入失败：未找到 Avatar")
    return
  end
  local Char, DefaultAppearanceIndex = ResolveAppearanceImportTargetChar(Avatar, CharUuidOrAppearanceIndex)
  if not Char then
    ScreenPrint("打开外观导入失败：未找到目标角色")
    return
  end
  local AppearancePlanInfo, FinalAppearanceIndex = BuildAppearanceImportPlanInfo(Char, Avatar, tonumber(AppearanceIndex) or DefaultAppearanceIndex)
  if not AppearancePlanInfo or not AppearancePlanInfo.AppearanceInfo then
    ScreenPrint("打开外观导入失败：未找到可用的外观方案")
    return
  end
  local AppearanceShareModel = require("BluePrints.UI.WBP.Appearance.AppearanceShareModel")
  local CommunityCode = AppearanceShareModel.GenerateAppearanceCommunityCode(AppearancePlanInfo)
  if not CommunityCode or "" == CommunityCode then
    ScreenPrint("打开外观导入失败：生成分享码失败")
    return
  end
  ULowEntryExtendedStandardLibrary.ClipboardSet(CommunityCode)
  local GameInstance = self:GetGameInstance()
  if not GameInstance then
    ScreenPrint("打开外观导入失败：未找到 GameInstance")
    return
  end
  local UIManager = GameInstance:GetGameUIManager()
  if not UIManager then
    ScreenPrint("打开外观导入失败：未找到 UIManager")
    return
  end
  local UI = UIManager:LoadUINew("AppearanceImport", {
    CharUuid = Char.Uuid,
    AppearanceIndex = FinalAppearanceIndex,
    AppearancePlanInfo = AppearancePlanInfo,
    SourceText = CommunityCode
  })
  if not UI then
    ScreenPrint("打开外观导入失败：加载界面失败")
    return
  end
  DebugPrint("GM", WarningTag, string.format("打开外观导入成功：CharId=%s, PlanIndex=%s", tostring(Char.CharId), tostring(FinalAppearanceIndex)))
end

function GM_Command:OpenGuildChat(Uid)
  local ChatController = require("BluePrints.UI.WBP.Chat.ChatController")
  local TargetUid = tonumber(Uid)
  if not TargetUid then
    DebugPrint("GM", WarningTag, "OpenGuildChat: 需要 Uid 参数")
    return
  end
  ChatController:OpenView(nil)
  ChatController:SelectGuildMemberToChat(TargetUid, nil)
end

function GM_Command:OpenAppearanceImport(CharUuidOrAppearanceIndex, AppearanceIndex)
  local Avatar = self:GetClientAvatar()
  if not Avatar then
    ScreenPrint("打开外观导入失败：未找到玩家 Avatar")
    return
  end
  local CurrentCharUuid = Avatar.CurrentChar
  local Char = CurrentCharUuid and Avatar.Chars and Avatar.Chars[CurrentCharUuid] or nil
  if not Char then
    ScreenPrint("打开外观导入失败：未找到当前出战角色")
    return
  end
  local FinalAppearanceIndex = 1
  local AppearancePlanInfo = BuildAppearanceImportPlanInfo(Char, Avatar, FinalAppearanceIndex)
  if not AppearancePlanInfo or not AppearancePlanInfo.AppearanceInfo then
    ScreenPrint("打开外观导入失败：当前出战角色的方案一不存在")
    return
  end
  local AppearanceShareModel = require("BluePrints.UI.WBP.Appearance.AppearanceShareModel")
  local CommunityCode = AppearanceShareModel.GenerateAppearanceCommunityCode(AppearancePlanInfo)
  if not CommunityCode or "" == CommunityCode then
    ScreenPrint("打开外观导入失败：方案一分享码生成失败")
    return
  end
  ULowEntryExtendedStandardLibrary.ClipboardSet(CommunityCode)
  local GameInstance = self:GetGameInstance()
  if not GameInstance then
    ScreenPrint("打开外观导入失败：未找到 GameInstance")
    return
  end
  local UIManager = GameInstance:GetGameUIManager()
  if not UIManager then
    ScreenPrint("打开外观导入失败：未找到 UIManager")
    return
  end
  local UI = UIManager:LoadUINew("AppearanceImport", {
    CharUuid = Char.Uuid,
    AppearanceIndex = FinalAppearanceIndex,
    AppearancePlanInfo = AppearancePlanInfo,
    SourceText = CommunityCode
  })
  if not UI then
    ScreenPrint("打开外观导入失败：AppearanceImport 界面加载失败")
    return
  end
  DebugPrint("GM", WarningTag, string.format("OpenAppearanceImport success: CharId=%s, PlanIndex=%s", tostring(Char.CharId), tostring(FinalAppearanceIndex)))
end

function GM_Command:HideUI(UIName, IsShow, HideTag)
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  local UIWidget = UIManager:GetUIObj(UIName, true)
  if nil == UIWidget then
    ScreenPrint(string.format("Not find UIWidget Which Name is %s", UIName))
    return
  end
  if "1" == IsShow then
    if type(UIWidget.Show) == "function" then
      UIWidget:Show(HideTag)
    else
      UIWidget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  elseif "function" == type(UIWidget.Hide) then
    UIWidget:Hide(HideTag)
  else
    UIWidget:SetVisibility(ESlateVisibility.Collapsed)
  end
end

function GM_Command:CloseUI(UIName)
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  local UIWidget = UIManager:GetUIObj(UIName)
  if nil == UIWidget then
    ScreenPrint(string.format("Not find UIWidget Which Name is %s", UIName))
    return
  end
  if type(UIWidget.Close) == "function" then
    UIWidget:Close()
  end
end

function GM_Command:CloseAllUI()
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  if UIManager and UIManager.CloseAllUI_EX then
    UIManager:CloseAllUI_EX({}, "GM")
  end
end

function GM_Command:CloseCurrentUI()
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  if UIManager and UIManager.GetTopUIModeUI then
    local TopUI = UIManager:GetTopUIModeUI()
    if TopUI and TopUI.Close then
      TopUI:Close()
    end
  end
end

function GM_Command:CloseTopUI()
  return self:CloseCurrentUI()
end

function GM_Command:ShowGuideUI(GuideId)
  local GameInstance = self:GetGameInstance()
  UE4.UUIStateAsyncActionBase.ShowGuideUI(GameInstance, tonumber(GuideId))
end

function GM_Command:CreateNpc(UnitId, Num, Level)
  self:ServerBattleCommand("CreateNpc", UnitId, Num, Level, "StaticCreator")
end

function GM_Command:CreatePet(UnitId, Num, Level)
  self:ServerBattleCommand("CreatePet", UnitId, Num, Level, "StaticCreator")
end

function GM_Command:CreateMonster(UnitId, Num, Level, ForcedLOD)
  self:ServerBattleCommand("CreateMonster", self.Player.Eid, UnitId, Num, Level, "StaticCreator", ForcedLOD)
end

function GM_Command:CreateMonsterSpawnMonster(UnitId, Num, Level)
  self:ServerBattleCommand("CreateMonster", self.Player.Eid, UnitId, Num, Level, "MonsterSpawn")
end

function GM_Command:CreateTestMonster(UnitId, Num)
  self:ServerBattleCommand("CreateTestMonster", self.Player.Eid, UnitId, Num)
end

function GM_Command:GuideBookFinishSomething(Type, Id)
  local Avatar = GWorld:GetAvatar()
  print(_G.LogTag, "GMGuideBookFinishSomething", Type, Id)
  if tonumber(Id) ~= nil then
    Id = tonumber(Id)
  end
  Avatar:GuideBookFinishSomething(Type, Id)
end

function GM_Command:EchoAvatar(Index)
  local Avatar = GWorld:GetAvatar()
  Avatar:EchoAvatar(Index)
end

function GM_Command:CreatePhantom(RoleId, Num, BTIndex, Level, WeaponId, SkillPhantomLevel, SkillPhantomGrade, SkipInitWaitCheck)
  if not RoleId or 0 == RoleId then
    RoleId = self.Player.CurrentRoleId
  end
  if SkipInitWaitCheck and "0" == SkipInitWaitCheck then
    SkipInitWaitCheck = false
  else
    SkipInitWaitCheck = true
  end
  if WeaponId and not DataMgr.Weapon[tonumber(WeaponId)] then
    DebugPrint(string.format("武器表中不存在该武器ID:%s", tostring(WeaponId)))
    return
  end
  if not SkillPhantomLevel or not SkillPhantomGrade then
    self:ServerBattleCommand("CreatePhantom", self.Player.Eid, RoleId, Num, BTIndex, Level, false, false, WeaponId)
    return
  else
    Const.DefaultPhantomSkillLevel = tonumber(SkillPhantomLevel)
    Const.DefaultPhantomSkillGrade = tonumber(SkillPhantomGrade)
    self:ServerBattleCommand("CreatePhantom", self.Player.Eid, RoleId, Num, BTIndex, Level, SkipInitWaitCheck, SkipInitWaitCheck, WeaponId)
  end
  Const.DefaultPhantomSkillLevel = 1
  Const.DefaultPhantomSkillGrade = 0
end

function GM_Command:ClearPhantoms()
  local Avatar = GWorld:GetAvatar()
  self:ServerBattleCommand("ClearPhantoms", self.Player.Eid)
end

function GM_Command:KillAllPhantoms()
  self:ServerBattleCommand("KillAllPhantoms")
end

function GM_Command:CreateMechanismSummon(UnitId, Num)
  if not UnitId or 0 == UnitId then
    ScreenPrint(string.format("CreateMechanismSummon Error,UnitId:%s", tostring(UnitId)))
    return
  end
  self:ServerBattleCommand("CreateMechanismSummon", self.Player.Eid, UnitId, Num)
end

function GM_Command:KillMonster(Eid)
  self:ServerBattleCommand("KillMonster", self.Player.Eid, Eid)
end

function GM_Command:RecoverySelf()
  self:ServerBattleCommand("RecoverySelf", self.Player.Eid)
end

function GM_Command:RecoverPlayer(TargetEid, IsBegin, OverrideSpeed)
  self:ServerBattleCommand("RecoverPlayer", self.Player.Eid, TargetEid, IsBegin, OverrideSpeed)
end

function GM_Command:HideMonsterCapsule(IsEnable)
  local NewHidden = false
  if nil ~= IsEnable and string.lower(IsEnable) == "true" then
    NewHidden = true
  end
  local Entities = Battle(self.Player):GetAllEntities()
  for eid, ent in pairs(Entities) do
    if ent and ent.IsMonster and ent:IsMonster() then
      ent.CapsuleComponent:SetHiddenInGame(NewHidden, false)
    end
  end
  ScreenPrint(string.format("HideMonsterCapsule %s", NewHidden))
end

function GM_Command:HideMonster(IsEnable)
  local NewHidden = false
  if nil ~= IsEnable and string.lower(IsEnable) == "true" then
    NewHidden = true
  end
  local Entities = Battle(self.Player):GetAllEntities()
  for eid, ent in pairs(Entities) do
    if ent and ent.IsMonster and ent:IsMonster() then
      ent:SetActorHideTag("GMHideMonster", NewHidden)
    end
  end
end

function GM_Command:StartQuestChain(QuestChainId)
  if not QuestChainId then
    ScreenPrint(string.format("QuestChainId %s is invalid", QuestChainId))
    return
  end
  QuestChainId = tonumber(QuestChainId)
  local avatar = GWorld:GetAvatar()
  if avatar then
    avatar:GMStartQuestChain(QuestChainId)
  end
end

function GM_Command:FallAttackPoint(ActorName)
  local GameInstance = self:GetGameInstance()
  local PlayerCharacter = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  local FallAttackObject = PlayerCharacter:GetOrAddFallAttackObject()
  if nil == ActorName then
    FallAttackObject.bFallAttackPoint = false
    FallAttackObject.FallAttackPoint = FVector(0, 0, 0)
    ScreenPrint(string.format("FallAttackPoint is closed"))
    return
  end
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  local TargetPoint = GameState:GetTargetPoint(ActorName)
  if not TargetPoint then
    ScreenPrint(string.format("FallAttackPoint Setting Failed", ActorName))
    return
  end
  if TargetPoint.IsActive then
    FallAttackObject.bFallAttackPoint = true
    FallAttackObject.FallAttackPoint = TargetPoint:K2_GetActorLocation()
    print("FallAttackPoint is open at", FallAttackObject.FallAttackPoint)
  end
end

function GM_Command:SwitchKawaiiDebug(Enabled)
  if not self.Player then
    return
  end
  if not self.Player.PlayerAnimInstance then
    return
  end
  Enabled = tonumber(Enabled)
  Enabled = 1 == Enabled
  self.Player.PlayerAnimInstance.ArtDebugSwitch = Enabled
end

function GM_Command:FallAttackPointPos(X, Y, Z)
  local GameInstance = self:GetGameInstance()
  local PlayerCharacter = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  local FallAttackObject = PlayerCharacter:GetOrAddFallAttackObject()
  if nil == X and nil == Y and nil == Z then
    FallAttackObject.bFallAttackPoint = false
    FallAttackObject.FallAttackPoint = FVector(0, 0, 0)
    ScreenPrint(string.format("FallAttackPoint is closed"))
    return
  end
  if nil == Y then
    Y = "0"
  end
  if nil == Z then
    Z = "0"
  end
  print("FallAttackPoint is open at", X, Y, Z)
  X = tonumber(X)
  Y = tonumber(Y)
  Z = tonumber(Z)
  FallAttackObject.bFallAttackPoint = true
  FallAttackObject.FallAttackPoint = FVector(X, Y, Z)
  print("FallAttackPoint is open at", FallAttackObject.FallAttackPoint)
end

function GM_Command:SuccQuestChain(QuestChainId)
  if not QuestChainId then
    ScreenPrint(string.format("QuestChainId %s is invalid", QuestChainId))
    return
  end
  QuestChainId = tonumber(QuestChainId)
  local avatar = GWorld:GetAvatar()
  if avatar then
    avatar:GMSuccQuestChain(QuestChainId)
  end
  self:StopStoryline(QuestChainId)
end

function GM_Command:CleanQuestChain(QuestChainId)
  if not QuestChainId then
    return
  end
  QuestChainId = tonumber(QuestChainId)
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar:GMCleanQuestChain(QuestChainId)
  end
  self:StopStoryline(QuestChainId)
end

function GM_Command:CleanAllQuest()
  local avatar = GWorld:GetAvatar()
  avatar:GMCleanAllQuest()
end

function GM_Command:ChangeToNewModel(RoleId)
  if not RoleId then
    return
  end
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    ScreenPrint("连接服务器情况下，请在军械库更换角色")
    return
  end
  RoleId = tonumber(RoleId)
  if self.Player.ChangeRole then
    self.Player:ChangeRole(RoleId)
  end
end

function GM_Command:ChangeWeapon(WeaponId)
  if not WeaponId then
    ScreenPrint("需要传入武器编号才可以进行武器更换哦~")
    return
  end
  if self.Player then
    self.Player:ChangeToNewWeapon(tonumber(WeaponId))
    EventManager:FireEvent(EventID.OnSwitchWeapon)
  end
end

function GM_Command:GetOrSetRangedWeaponBulletNum(BulletNum)
  if nil == BulletNum then
    ScreenPrint(string.format("当前远程武器剩余子弹数量: %s", self.Player.RangedWeapon:GetAttr("BulletNum")))
  else
    BulletNum = tonumber(BulletNum)
    self.Player.RangedWeapon:SetAttr("BulletNum", BulletNum)
  end
end

function GM_Command:SetSuperArmorOn()
  self:ServerBattleCommand("SetSuperArmorOn", self.Player.Eid)
end

function GM_Command:SetSuperArmorOff()
  self:ServerBattleCommand("SetSuperArmorOff", self.Player.Eid)
end

function GM_Command:ForbidDamage()
  local Current = false
  if self.Player then
    Current = require("EMLuaConst").bForbidDamage
  end
  self:ServerBattleCommand("ForbidDamage", not Current)
end

function GM_Command:ForbidPlay()
  local Current = false
  if self.Player then
    Current = require("EMLuaConst").bForbidPlay
  end
  self:ServerBattleCommand("ForbidPlay", not Current)
end

function GM_Command:TestBattle(Eid)
  self:ServerBattleCommand("TestBattle", Eid)
end

function GM_Command:DamageSyncProfile(Enable, DamageCount, MaxDamage, HealInterval, MonsterToPlayerDamageCount, MonsterToPlayerMaxDamage)
  Enable = tonumber(Enable) or 1
  DamageCount = tonumber(DamageCount) or 1000
  MaxDamage = tonumber(MaxDamage) or 100
  HealInterval = tonumber(HealInterval) or 3
  MonsterToPlayerDamageCount = tonumber(MonsterToPlayerDamageCount) or 0
  MonsterToPlayerMaxDamage = tonumber(MonsterToPlayerMaxDamage) or 100
  self:ServerBattleCommand("DamageSyncProfile", self.Player.Eid, Enable, DamageCount, MaxDamage, HealInterval, MonsterToPlayerDamageCount, MonsterToPlayerMaxDamage)
end

function GM_Command:ComboCountSyncProfile(ResultCount)
  self:ServerBattleCommand("ComboCountSyncProfile", self.Player.Eid, tonumber(ResultCount) or 1000)
end

function GM_Command:AttributeDebugger()
  local WorldContext = not self.Player and GWorld and GWorld.GameInstance
  if not WorldContext then
    ScreenPrint("打开属性调试器失败：找不到 WorldContext")
    return
  end
  UE4.UKismetSystemLibrary.ExecuteConsoleCommand(WorldContext, "em.AttributeDebugger", nil)
end

function GM_Command:GetOrSetPlayerAttr(AttrName, Value)
  if not AttrName then
    ScreenPrint(string.format("至少需要传入属性名才可进行查询操作"))
  else
    self:ServerBattleCommand("GetOrSetPlayerAttr", self.Player.Eid, AttrName, Value)
  end
end

function GM_Command:GetOrSetPlayerWeaponAttr(WeaponId, AttrName, Value)
  if not WeaponId or not AttrName then
    ScreenPrint(string.format("至少需要传入武器编号和属性名才可进行查询操作"))
  else
    self:ServerBattleCommand("GetOrSetPlayerWeaponAttr", self.Player.Eid, WeaponId, AttrName, Value)
  end
end

function GM_Command:RandomCreateTest(RandomId, test_count)
  local RandomId = RandomId or 1
  local test_count = test_count or 1000000
  local Result = {}
  local UnitInfo = {}
  local WeightSum = 0
  local UnitInfoWeight = {}
  for _, Info in pairs(DataMgr.RandomCreator[RandomId].RandomInfos) do
    UnitInfo[Info.UnitId] = 0
    UnitInfoWeight[Info.UnitId] = Info.Weight
    WeightSum = WeightSum + Info.Weight
  end
  
  local function randUnit(totalWeight)
    for UnitId, Weight in pairs(UnitInfoWeight) do
      local RandomNumber = math.random(1, totalWeight)
      if Weight >= RandomNumber then
        return UnitId
      else
        totalWeight = totalWeight - Weight
      end
    end
  end
  
  for i = 1, test_count do
    local UnitId = randUnit(WeightSum)
    if nil == Result[UnitId] then
      rawset(Result, UnitId, 1)
    else
      local cur_count = rawget(Result, UnitId)
      cur_count = cur_count + 1
      rawset(Result, UnitId, cur_count)
    end
  end
  for UnitId, count in pairs(Result) do
    rawset(Result, UnitId, count / test_count)
  end
  PrintTable(Result)
end

function GM_Command:MaxBullet()
  self:ServerBattleCommand("MaxBullet", self.Player.Eid)
  Battle(self.Player):GM_MaxBullet(self.Player.Eid)
end

function GM_Command:MaxMagazineBullet()
  self:ServerBattleCommand("MaxMagazineBullet", self.Player.Eid)
end

function GM_Command:MaxAttack()
  self:ServerBattleCommand("MaxAttack", self.Player.Eid)
end

function GM_Command:MaxDefence()
  self:ServerBattleCommand("MaxDefence", self.Player.Eid)
end

function GM_Command:MaxSp()
  self:ServerBattleCommand("MaxSp", self.Player.Eid)
end

function GM_Command:AddSp(Value)
  self:ServerBattleCommand("AddSp", self.Player.Eid, tonumber(Value))
end

function GM_Command:MaxHp()
  self:ServerBattleCommand("MaxHp", self.Player.Eid)
end

function GM_Command:AddHp(Value)
  self:ServerBattleCommand("AddHp", self.Player.Eid, tonumber(Value))
end

function GM_Command:MaxES()
  self:ServerBattleCommand("MaxES", self.Player.Eid)
end

function GM_Command:AddES(Value)
  self:ServerBattleCommand("AddES", self.Player.Eid, tonumber(Value))
end

function GM_Command:God()
  self:MaxBullet()
  self:MaxAttack()
  self:MaxDefence()
  self:MaxSp()
  self:MaxHp()
  self:MaxES()
  self:NoCDForSkill()
  self:MaxTriggerProbability()
end

function GM_Command:MaxTriggerProbability()
  if Battle(self.Player).IsFullTriggerProbability then
    Battle(self.Player).IsFullTriggerProbability = false
  else
    Battle(self.Player).IsFullTriggerProbability = true
  end
end

function GM_Command:AddMod(ModId, ModLevel, ApplicationType)
  ModLevel = ModLevel or 0
  ApplicationType = ApplicationType or 1
  ModId = tonumber(ModId)
  assert(DataMgr.Mod[ModId], "找不到编号为【" .. tostring(ModId) .. "】的Mod")
  ApplicationType = tonumber(ApplicationType)
  assert(ApplicationType >= 1 and ApplicationType <= 4, "请填写1~4之间的Type,1=角色，2=近战武器，3=远程武器, 4=显赫武器")
  self:ServerBattleCommand("AddMod", tonumber(ModId), self.Player.Eid, ModLevel, ApplicationType)
end

function GM_Command:DebugMod(bOn)
  bOn = tonumber(bOn)
  ModCommon.DebugMode = 1 == bOn
end

function GM_Command:DefCoreGod()
  local GameState = UE.UGameplayStatics.GetGameState(self.Player)
  if not GameState then
    return
  end
  local DefCoreEid = GameState.DefBaseMap:Keys():ToTable()[1]
  self:ServerBattleCommand("MaxHp", DefCoreEid)
  self:ServerBattleCommand("MaxDefence", DefCoreEid)
  self:ServerBattleCommand("MaxES", DefCoreEid)
end

function GM_Command:UnlimitFire()
  self:MaxBullet()
  self:MaxMagazineBullet()
end

function GM_Command:NoCDForSkill()
  for SkillId, Skill in pairs(self.Player.Skills) do
    Skill:ResetSkillCd()
  end
  Battle(self.Player):GM_NoCDForSkill(self.Player.Eid)
  self:ServerBattleCommand("NoCDForSkill", self.Player.Eid)
end

function GM_Command:UpdateMonCd()
  Battle(self.Player):GM_UpdateMonSkillCd()
  self:ServerBattleCommand("UpdateMonSkillCd")
end

function GM_Command:FireDanmaku(DanmakuTemplateId, Duration)
  DanmakuTemplateId = tonumber(DanmakuTemplateId)
  Duration = tonumber(Duration)
  assert(DataMgr.DanmakuTemplate[DanmakuTemplateId], "弹幕模板编号不存在")
  self:ServerBattleCommand("FireDanmaku", self.Player.Eid, DanmakuTemplateId, Duration, "")
end

function GM_Command:MonsterMaxHp()
  self:ServerBattleCommand("MonsterMaxHp")
end

function GM_Command:DebugMonsterSpawn()
  local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
  GameMode.DebugMonsterSpawn = not GameMode.DebugMonsterSpawn
end

function GM_Command:DebugPrintMonsterSpawn()
  local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
  GameMode.DebugPrintMonsterSpawn = not GameMode.DebugPrintMonsterSpawn
end

function GM_Command:GuideAllMonster()
  local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
  for i, j in pairs(GameMode.EMGameState.MonsterMap) do
    if IsValid(j) and not j:IsDead() then
      GameMode.EMGameState:AddGuideEid(i)
    end
  end
end

function GM_Command:PrintLevelDebugInfo()
  local FinalMsgTable = {}
  local LongSpace = "================="
  local ShortSpace = "====="
  if IsStandAlone(GWorld.GameInstance) then
    table.insert(FinalMsgTable, LongSpace .. " PrintLevelDebugInfo " .. LongSpace .. "\n")
    table.insert(FinalMsgTable, ShortSpace .. " PrintGameStateInfo " .. ShortSpace .. "\n")
    self:FillGameStateInfo(FinalMsgTable)
    table.insert(FinalMsgTable, ShortSpace .. " PrintGameModeInfo " .. ShortSpace .. "\n")
    self:FillGameModeInfo(FinalMsgTable)
    table.insert(FinalMsgTable, ShortSpace .. " PrintPlayerInfo " .. ShortSpace .. "\n")
    self:FillPlayerInfo(FinalMsgTable)
    table.insert(FinalMsgTable, LongSpace .. LongSpace .. LongSpace .. "\n")
  else
    self:DedicatedServerCommand("PrintLevelDebugInfo")
    table.insert(FinalMsgTable, LongSpace .. " PrintLevelDebugInfo  Client " .. LongSpace .. "\n")
    table.insert(FinalMsgTable, ShortSpace .. " PrintGameStateInfo Client " .. ShortSpace .. "\n")
    self:FillGameStateInfo(FinalMsgTable)
    table.insert(FinalMsgTable, ShortSpace .. " PrintPlayerInfo Client " .. ShortSpace .. "\n")
    self:FillPlayerInfo(FinalMsgTable)
    table.insert(FinalMsgTable, LongSpace .. LongSpace .. LongSpace .. "\n")
  end
  local FinalMsg = table.concat(FinalMsgTable)
  DebugPrint(FinalMsg)
  UUIFunctionLibrary.ClipboardCopy(FinalMsg)
end

function GM_Command:FillGameStateInfo(FinalMsgTable)
  local GameState = UE.UGameplayStatics.GetGameState(self.Player)
  table.insert(FinalMsgTable, "DungeonId\t" .. tostring(GameState.DungeonId) .. "\n")
  table.insert(FinalMsgTable, "GameModeType\t" .. GameState.GameModeType .. "\n")
  table.insert(FinalMsgTable, "GameModeState\t" .. EGameModeState:GetNameByValue(GameState.GameModeState) .. "\n")
  table.insert(FinalMsgTable, "DungeonUIState\t" .. EDungeonUIState:GetNameByValue(GameState.DungeonUIState) .. "\n")
  table.insert(FinalMsgTable, "GameModeLevel\t" .. tostring(GameState.GameModeLevel) .. "\n")
  table.insert(FinalMsgTable, "DungeonProgress\t" .. tostring(GameState.DungeonProgress) .. "\n")
  table.insert(FinalMsgTable, "InDungeon\t" .. tostring(GameState:IsInDungeon()) .. "\n")
  table.insert(FinalMsgTable, "InCommonAlert\t" .. tostring(GameState.InCommonAlert) .. "\n")
  local EventString = ""
  for i = 1, GameState.DungeonEvent:Num() do
    local Event = GameState.DungeonEvent:GetValueByIdx(i - 1)
    EventString = EventString .. Event .. ", "
  end
  table.insert(FinalMsgTable, "DungeonEvent\t" .. EventString .. "\n")
  local GuideEidString = ""
  for i = 1, GameState.GuideEids.Items:Num() do
    local Eid = GameState.GuideEids.Items:GetRef(i).IntProperty
    GuideEidString = GuideEidString .. Eid .. ", "
  end
  table.insert(FinalMsgTable, "GuideEids\t" .. GuideEidString .. "\n")
  local PlayerState = self.Player.PlayerState
  local PlayerEidString = ""
  for Index = 1, PlayerState.PlayerGuideEids.Items:Num() do
    local Eid = PlayerState.PlayerGuideEids.Items:GetRef(Index).IntProperty
    PlayerEidString = PlayerEidString .. Eid .. ", "
  end
  table.insert(FinalMsgTable, "PlayerGuideEids\t" .. PlayerEidString .. "\n")
end

function GM_Command:FillGameModeInfo(FinalMsgTable)
  local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
  local MonsterSpawnString = ""
  for Id, _ in pairs(GameMode.MonsterSpawnMap) do
    MonsterSpawnString = MonsterSpawnString .. Id .. ", "
  end
  table.insert(FinalMsgTable, "MonsterSpawnMap\t" .. MonsterSpawnString .. "\n")
  table.insert(FinalMsgTable, "SubGameModeInfo\t LevelName\t IsActive\n")
  for LevelName, SubGameMode in pairs(GameMode.SubGameModeInfo) do
    table.insert(FinalMsgTable, "...............\t " .. LevelName .. "\t " .. tostring(SubGameMode.IsActive) .. "\n")
  end
  GameMode:TriggerDungeonComponentFun("Print" .. GameMode.EMGameState.GameModeType .. "DebugInfo", FinalMsgTable)
  local LevelName = GameMode:GetActorLevelName(self.Player)
  table.insert(FinalMsgTable, "Player_LevelName\t" .. LevelName .. "\n")
end

function GM_Command:FillPlayerInfo(FinalMsgTable)
  local GameState = UE.UGameplayStatics.GetGameState(self.Player)
  if GameState:IsInDungeon() then
    try({
      exec = function()
        self:FillScanLevelInfo(FinalMsgTable)
      end
    })
  end
  local PlayerLocation = self.Player:K2_GetActorLocation()
  table.insert(FinalMsgTable, "Player Location XYZ \t" .. PlayerLocation.X .. " " .. PlayerLocation.Y .. " " .. PlayerLocation.Z .. "\n")
  local FrameRate = 1 / UE4.UGameplayStatics.GetWorldDeltaSeconds(self.Player)
  table.insert(FinalMsgTable, "FrameRate \t" .. tostring(FrameRate) .. "\n")
  local PlayerState = self.Player.PlayerState
  local PlayerPing = PlayerState:GetPlayerPing()
  table.insert(FinalMsgTable, "PlayerPing \t" .. tostring(PlayerPing) .. "\n")
  local VersionText = UE.AHotUpdateGameMode.GetTotalVersionNumber()
  if "" == VersionText then
    VersionText = "编辑器状态，未获取到版本号"
  end
  table.insert(FinalMsgTable, "Game Version \t" .. VersionText .. "\n")
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    local Hostnum = Avatar.Hostnum
    table.insert(FinalMsgTable, "Avatar Hostnum \t" .. tostring(Hostnum) .. "\n")
  end
end

function GM_Command:FillScanLevelInfo(FinalMsgTable)
  local Level_shortname = UE4.URuntimeCommonFunctionLibrary.GetLevelLoadJsonName(self.Player)
  
  local function JsonLoads(shortname)
    local pro_path = UE4.UKismetSystemLibrary.GetProjectContentDirectory()
    local path = pro_path .. "Script/Datas/Houdini_data/" .. shortname .. ".json"
    local info = UE4.URuntimeCommonFunctionLibrary.LoadFile(path)
    local json = require("rapidjson")
    local res = json.decode(info)
    return res
  end
  
  local level_ids = self.Player.CurrentLevelId
  table.insert(FinalMsgTable, "当前玩家进的拼接关卡 \t" .. Level_shortname .. "\n")
  local LevelData = JsonLoads(Level_shortname)
  for _, point in pairs(LevelData.points) do
    for i = 1, level_ids:Length() do
      local cur_id = level_ids:Get(i)
      if tostring(point.id) == cur_id then
        local cur_artLevel = point.art_path
        if "" == cur_artLevel then
          cur_artLevel = string.gsub(point.struct, "Data_Design", "Data_Art", 1)
        end
        table.insert(FinalMsgTable, "所在的美术关卡 \t" .. cur_artLevel .. "\t关卡id\t" .. cur_id .. "\n")
      end
    end
  end
  return
end

function GM_Command:PrintPlayerInfoOnScreen()
  local ct = {}
  Battle(GWorld.GameInstance):FillBattleLog(ct)
  local Message = "---------------玩家信息-------------\n"
  for _, value in ipairs(ct) do
    Message = Message .. value
  end
  local AllPlayer = {}
  if IsDedicatedServer(GWorld.GameInstance) then
    local GameMode = UE4.UGameplayStatics.GetGameMode(GWorld.GameInstance)
    AllPlayer = GameMode:GetAllPlayer()
  else
    local Player = UE4.UGameplayStatics.GetPlayerCharacter(GWorld.GameInstance, 0)
    table.insert(AllPlayer, Player)
  end
  local GameState = UE.UGameplayStatics.GetGameState(GWorld.GameInstance)
  for _, Player in pairs(AllPlayer) do
    if GameState:IsInDungeon() then
    end
    local PlayerLocation = Player:K2_GetActorLocation()
    Message = Message .. "玩家位置" .. tostring(PlayerLocation) .. "\n"
    local FrameRate = 1 / UE4.UGameplayStatics.GetWorldDeltaSeconds(Player)
    Message = Message .. "帧率" .. FrameRate .. "\n"
    local PlayerState = Player.PlayerState
    local PlayerPing = PlayerState:GetPlayerPing()
    Message = Message .. "延迟" .. PlayerPing .. "\n"
  end
  URuntimeCommonFunctionLibrary.AddOnScreenDebugMessage(-1, 5, FColor(255, 255, 255), Message, false, FVector2D(1, 1))
  DebugPrint(Message)
end

function GM_Command:PrintGameModeInfoOnScreen()
  local Message = "-------GameModeInfo----------\n"
  Message = Message .. "环境：联机"
  if IsStandAlone(GWorld.GameInstance) then
    Message = Message .. "环境：单机\n"
  end
  local GameState = UE.UGameplayStatics.GetGameState(GWorld.GameInstance)
  Message = Message .. "DungeonId: " .. GameState.DungeonId .. "\n"
  Message = Message .. "GameModeType: " .. GameState.GameModeType .. "\n"
  Message = Message .. "GameModeState: " .. EGameModeState:GetNameByValue(GameState.GameModeState) .. "\n"
  Message = Message .. "DungeonUIState: " .. EDungeonUIState:GetNameByValue(GameState.DungeonUIState) .. "\n"
  Message = Message .. "GameModeLevel: " .. GameState.GameModeLevel .. "\n"
  Message = Message .. "DungeonProgress: " .. GameState.DungeonProgress .. "\n"
  Message = Message .. "InDungeon: " .. tostring(GameState:IsInDungeon()) .. "\n"
  Message = Message .. "InCommonAlert: " .. tostring(GameState.InCommonAlert) .. "\n"
  local EventString = ""
  for i = 1, GameState.DungeonEvent:Num() do
    local Event = GameState.DungeonEvent:GetValueByIdx(i - 1)
    EventString = EventString .. Event .. ", "
  end
  Message = Message .. "DungeonEvent: " .. EventString .. "\n"
  URuntimeCommonFunctionLibrary.AddOnScreenDebugMessage(-1, 5, FColor(255, 255, 255), Message, false, FVector2D(1, 1))
  DebugPrint(Message)
end

function GM_Command:RequestSnapShotInfo()
  self.Player.RPCComponent:RequestSnapShotInfo()
end

function GM_Command:RequestMonsterCacheInfo()
  self.Player.RPCComponent:RequestMonsterCacheInfo()
end

function GM_Command:RequestStaticCreatorInfo()
  self.Player.RPCComponent:RequestStaticCreatorInfo()
end

function GM_Command:PrintActorSCLoc(Eid)
  local Eid = tonumber(Eid)
  local Actor = Battle(self.Player):GetEntity(Eid)
  if not Actor then
    return
  end
  local ActorName = Actor:GetName()
  self.Player:AddTimer(0.1, function()
    local Loc = Actor:K2_GetActorLocation()
    local Rot = Actor:K2_GetActorRotation()
    DebugPrint("PrintActorSCLoc Actor Eid:", Eid, "Name:", ActorName, " Loc:", Loc, "Rot:", Rot)
  end, true)
  self:DedicatedServerCommand("PrintActorSCLoc", Eid)
end

function GM_Command:LJLTEST(arg)
  local ClickCounts = tonumber(arg)
  self.Player:AddTimer(0.1, function()
    GWorld.GameInstance.MeteorMechanism:OnReceiveClick()
    ClickCounts = ClickCounts - 1
    if ClickCounts <= 0 then
      self.Player:RemoveTimer("ljltest")
    end
  end, true, 0, "ljltest", true)
end

function GM_Command:YXDTEST(type)
  local WorldCompositionSubSystem = UE4.USubsystemBlueprintLibrary.GetWorldSubsystem(self.Player, UE4.UWorldCompositionSubSystem)
  if not WorldCompositionSubSystem then
    return
  end
  if "clear" == type then
    local CustomLocations = WorldCompositionSubSystem:GetCustomStreamingLocations()
    if CustomLocations then
      print("========== CustomStreamingLocations Data ==========")
      for i = 1, CustomLocations:Length() do
        local Location = CustomLocations:Get(i)
        if Location then
          print(string.format("  [%d] Location: X=%.2f, Y=%.2f, Z=%.2f", i, Location.X, Location.Y, Location.Z))
        end
      end
      print("================================================")
    else
      print("CustomStreamingLocations is nil or empty")
    end
    WorldCompositionSubSystem:ClearCustomStreamingLocations()
    print("CustomStreamingLocations cleared")
  else
    local Key = "GM_TestLocation"
    local Location = FVector(-196.26416, -1296.751343, -3750.818848)
    local Location1 = FVector(-35094.207031, 5853, -6153)
    WorldCompositionSubSystem:AddCustomStreamingLocation(Key, Location)
    WorldCompositionSubSystem:AddCustomStreamingLocation("3123213", Location1)
    print(string.format("Added CustomStreamingLocation: Key=%s, X=10000, Y=20000, Z=0", Key))
  end
end

function GM_Command:TestEMSetActor(Type)
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GWorld.GameInstance, 0)
  if not IsValid(Player) then
    print("TestEMSetActor: no valid player character")
    return
  end
  Type = tonumber(Type) or 1
  if 1 == Type then
    local OldLoc = Player:K2_EMGetActorLocation()
    local NewLoc = {
      X = OldLoc.X,
      Y = OldLoc.Y,
      Z = OldLoc.Z + 100
    }
    Player:K2_EMSetActorLocation(NewLoc)
    local CurLoc = Player:K2_EMGetActorLocation()
    print(string.format("TestEMSetActor Loc: expect Z=%.2f, actual Z=%.2f", NewLoc.Z, CurLoc.Z))
    local OldRot = Player:K2_EMGetActorRotation()
    local NewRot = {
      Pitch = 0,
      Yaw = OldRot.Yaw + 90,
      Roll = 0
    }
    Player:K2_EMSetActorRotation(NewRot)
    local CurRot = Player:K2_EMGetActorRotation()
    print(string.format("TestEMSetActor Rot: expect Yaw=%.2f, actual Yaw=%.2f", NewRot.Yaw, CurRot.Yaw))
    return
  end
  local OldLoc = Player:K2_EMGetActorLocation()
  local CaseTable = {
    [2] = function()
      Player:K2_EMSetActorLocation({
        X = OldLoc.X,
        Y = OldLoc.Y
      })
    end,
    [3] = function()
      Player:K2_EMSetActorRotation({Pitch = 0, Roll = 0})
    end,
    [4] = function()
      Player:K2_EMSetActorRotation({
        Pitch = 0,
        Yaw = "abc",
        Roll = 0
      })
    end
  }
  local Case = CaseTable[Type]
  if not Case then
    print("TestEMSetActor: unknown type " .. tostring(Type))
    return
  end
  local Ok, Err = pcall(Case)
  if Ok then
    print(string.format("TestEMSetActor case %d: FAILED, no error raised", Type))
  else
    print(string.format("TestEMSetActor case %d: got expected error: %s", Type, tostring(Err)))
  end
end

function GM_Command:TestSuperCycle(Type)
  local Candidates = {
    {
      Name = "IsQuestChainFinished",
      Call = function(Wrapper, Obj)
        return Wrapper(Obj, 0)
      end
    },
    {
      Name = "CheckFirstMonster",
      Call = function(Wrapper, Obj)
        return Wrapper(Obj, 0, false)
      end
    },
    {
      Name = "CheckStrongGuideFirstMonster",
      Call = function(Wrapper, Obj)
        return Wrapper(Obj, 0, false)
      end
    }
  }
  local Candidate = Candidates[tonumber(Type) or 1]
  if not Candidate then
    print("TestSuperCycle: unknown type " .. tostring(Type) .. ", valid range 1-" .. #Candidates)
    return
  end
  local ClassTbl = getmetatable(self)
  local FName = Candidate.Name
  if not ClassTbl or type(rawget(ClassTbl, FName)) ~= "function" then
    print("TestSuperCycle: class table or lua function not found: " .. FName)
    return
  end
  local SavedFunc = rawget(ClassTbl, FName)
  local SavedSuper = rawget(ClassTbl, "Super")
  
  local function Restore()
    rawset(ClassTbl, "Super", SavedSuper)
    rawset(ClassTbl, FName, SavedFunc)
    rawset(self, FName, nil)
  end
  
  rawset(ClassTbl, FName, nil)
  local Wrapper = self[FName]
  rawset(ClassTbl, FName, nil)
  if type(Wrapper) ~= "function" then
    Restore()
    print("TestSuperCycle: " .. FName .. " is not a UFunction on avatar, try another type")
    return
  end
  
  local function ClearFailed()
    UE4.UKismetSystemLibrary.ExecuteConsoleCommand(GWorld.GameInstance, "lua.clearfailedfuncs", nil)
  end
  
  ClearFailed()
  rawset(ClassTbl, "Super", ClassTbl)
  print("========== TestSuperCycle: invoking " .. FName .. " with cyclic Super chain ==========")
  local Ok, Err = pcall(Candidate.Call, Wrapper, self)
  Restore()
  ClearFailed()
  if not Ok then
    print("TestSuperCycle: invoke error: " .. tostring(Err))
    return
  end
  print("TestSuperCycle: invoke returned, no dead loop")
  print("预期日志: Error LogUnLua: FFunctionRegistry: cyclic Super chain detected when resolving '" .. FName .. "' ...")
  print("若未看到该 Error 且函数正常执行，说明该函数此前已被成功缓存，请换 gm TestSuperCycle 2/3 或重开一局再测")
  local VerifyOk, VerifyErr = pcall(Candidate.Call, Wrapper, self)
  if VerifyOk then
    print("TestSuperCycle: 恢复验证通过，" .. FName .. " 可正常调用")
  else
    print("TestSuperCycle: 恢复验证调用异常: " .. tostring(VerifyErr))
  end
end

function GM_Command:TestUnLuaSetMapType()
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  if not IsValid(GameState) then
    print("TestUnLuaSetMapType: no valid game state")
    return
  end
  GameState.CustomNpcSet = UE4.TSet(UE4.ACustomNPC)
  if 0 ~= GameState.CustomNpcSet:Num() then
    print("TestUnLuaSetMapType: FAILED, valid TSet assignment broken")
    return
  end
  GameState.CustomNpcSet = UE4.FVector(0, 0, 0)
  if 0 ~= GameState.CustomNpcSet:Num() then
    print("TestUnLuaSetMapType: FAILED, TSet property was modified by wrong-type userdata")
    return
  end
  print("TestUnLuaSetMapType: OK，进程存活且属性未被修改（修复前此处崩溃，请同时确认日志有 UnLua Warning）")
  local OldNum = GameState.DefBaseMap:Length()
  GameState.DefBaseMap = UE4.FVector(0, 0, 0)
  if GameState.DefBaseMap:Length() ~= OldNum then
    print("TestUnLuaSetMapType: FAILED, TMap property was modified by wrong-type userdata")
    return
  end
  print("TestUnLuaSetMapType: OK，进程存活且属性未被修改（修复前此处崩溃，请同时确认日志有 UnLua Warning）")
end

function GM_Command:YLYTEST(type, StaticCreatorId, Speed, TransTime, Arg5)
  local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
  if "1" == type then
    UIManager(GWorld.GameInstance):LoadUINew("SoloTreasureEvacuation")
  elseif "2" == type then
    UIManager(GWorld.GameInstance):LoadUINew("SoloTreasureHudTips01", {
      [1] = 88101
    })
  elseif "3" == type then
    UIManager(GWorld.GameInstance):LoadUINew("CoopSettlement")
  elseif "4" == type then
    DebugPrint("yly gm StaticCreatorId", StaticCreatorId)
    GameMode:TriggerMechanism(tonumber(StaticCreatorId), 1800011)
  elseif "5" == type then
    local TargetSpeed = tonumber(Speed) or 0
    local TransitionTime = tonumber(TransTime) or 0
    DebugPrint("yly gm SetRollerCoasterSpeed", StaticCreatorId, "Speed =", TargetSpeed, "Time =", TransitionTime)
    GameMode:SetRollerCoasterSpeed(tonumber(StaticCreatorId), TargetSpeed, TransitionTime)
  elseif "6" == type then
    local MechanismId = tonumber(StaticCreatorId)
    local FollowComponentId = tonumber(Speed) or 1
    local bSpawn = "1" == tostring(TransTime)
    DebugPrint("yly gm SetMechanismFollowNpc", MechanismId, "FollowComponentId =", FollowComponentId, "bSpawn =", bSpawn)
    GameMode:SetMechanismFollowNpc(MechanismId, FollowComponentId, bSpawn)
  elseif "7" == type then
    local Shelf = GameMode.EMGameState:GetMechanismActorById(tonumber(StaticCreatorId))
    if IsValid(Shelf) and Shelf.OnLingQinTrigger then
      local bForward = 0 ~= (tonumber(Speed) or 1)
      DebugPrint("yly gm OnLingQinTrigger", StaticCreatorId, "bForward =", bForward)
      Shelf:OnLingQinTrigger(bForward)
    else
      DebugPrint("yly gm OnLingQinTrigger: Shelf not found, Id =", StaticCreatorId)
    end
  elseif "8" == type then
    local Shelf = GameMode.EMGameState:GetMechanismActorById(tonumber(StaticCreatorId))
    if IsValid(Shelf) then
      if 0 ~= (tonumber(Speed) or 1) then
        Shelf:MoveNext()
      else
        Shelf:MovePrev()
      end
    end
  elseif "10" == type then
    self:RollerCoasterLookAtTest(StaticCreatorId, Speed, TransTime, Arg5)
  elseif "11" == type then
    self:RollerCoasterCameraMonitor(StaticCreatorId)
  elseif "12" == type then
    self:RollerCoasterLookAtTestClear()
  elseif "13" == type then
    self:RollerCoasterInstructionTest(StaticCreatorId)
  elseif "14" == type then
    self:RollerCoasterHudStateDump()
  elseif "15" == type then
    self:RollerCoasterHudHideTest()
  end
end

function GM_Command:RollerCoasterLookAtTest(YawOffset, PitchOffset, Duration, Distance)
  YawOffset = tonumber(YawOffset) or 30
  PitchOffset = tonumber(PitchOffset) or 0
  Duration = tonumber(Duration) or 5
  Distance = tonumber(Distance) or 1500
  local Player = self.Player
  if not IsValid(Player) then
    DebugPrint("yly gm LookAtTest: 玩家无效")
    return
  end
  if Duration <= 0 then
    DebugPrint("yly gm LookAtTest: Duration 必须大于 0，否则组件不会置接管标志位")
    return
  end
  local CartRot = Player:K2_GetActorRotation()
  local TargetRot = FRotator(CartRot.Pitch + PitchOffset, CartRot.Yaw + YawOffset, 0)
  local EyeLoc = Player:K2_GetActorLocation() + FVector(0, 0, 80)
  local TargetLoc = EyeLoc + UE4.UKismetMathLibrary.GetForwardVector(TargetRot) * Distance
  self:RollerCoasterDestroyLookAtTarget()
  local TargetClass = ANewTargetPoint and ANewTargetPoint.StaticClass()
  if not TargetClass then
    DebugPrint("yly gm LookAtTest: 找不到 ANewTargetPoint 类")
    return
  end
  local Target = GWorld.GameInstance:GetWorld():SpawnActor(TargetClass, UE4.FTransform(FRotator(0, 0, 0), TargetLoc), UE4.ESpawnActorCollisionHandlingMethod.AlwaysSpawn, nil, nil, nil)
  if not IsValid(Target) then
    DebugPrint("yly gm LookAtTest: 目标点生成失败")
    return
  end
  self.YLYLookAtTarget = Target
  local Action = UE4.UAsyncCameraLookToTargetAction.CameraLookToActor(GWorld.GameInstance, Target, Duration, UE4.EEasingFunc.SinusoidalInOut, true)
  if IsValid(Action) then
    self.YLYLookAtActionRef = Ref(Action)
    Action.OnEnd:Add(GWorld.GameInstance, function()
      Action.OnEnd:Clear()
      self.YLYLookAtActionRef = nil
      DebugPrint("yly gm LookAtTest: OnEnd 已回调（剧情节点会在这里推进下一个节点）")
    end)
  else
    DebugPrint("yly gm LookAtTest: Action 创建失败")
  end
  DebugPrint(string.format("yly gm LookAtTest: 车头 Yaw=%.1f Pitch=%.1f，目标偏移 Yaw=%.1f Pitch=%.1f，时长=%.1fs，距离=%.0f", CartRot.Yaw, CartRot.Pitch, YawOffset, PitchOffset, Duration, Distance))
end

function GM_Command:RollerCoasterCameraMonitor(CoasterId)
  local Player = self.Player
  if not IsValid(Player) then
    return
  end
  if Player:IsExistTimer("YLYCoasterCamera") then
    Player:RemoveTimer("YLYCoasterCamera")
    DebugPrint("yly gm 相机监控: 已关闭")
    return
  end
  CoasterId = tonumber(CoasterId)
  local GameMode = UE4.UGameplayStatics.GetGameMode(Player)
  Player:AddTimer(0.1, function()
    local Controller = Player:GetController()
    if not IsValid(Controller) then
      return
    end
    local CameraManager = Controller.PlayerCameraManager
    local Comp = Player.CameraRotationComponent
    if not IsValid(CameraManager) or not IsValid(Comp) then
      return
    end
    local CtrlRot = Controller:GetControlRotation()
    local CartRot = Player:K2_GetActorRotation()
    local bClamping = CameraManager.ViewYawMax - CameraManager.ViewYawMin < 350
    local SpringArm = Player.CharSpringArmComponent
    local ArmLength = IsValid(SpringArm) and SpringArm.BaseTargetArmLength or -1
    local TakeoverState = "未传Id"
    if CoasterId and IsValid(GameMode) then
      local Coaster = GameMode.EMGameState:GetMechanismActorById(CoasterId)
      if IsValid(Coaster) then
        TakeoverState = tostring(Coaster.CameraTakeoverState)
      else
        TakeoverState = "过山车未找到"
      end
    end
    DebugPrint(string.format("yly 相机监控 夹取=%s 让位状态=%s LookAt=%s 自动旋转=%s | Yaw窗口[%.1f, %.1f] Pitch窗口[%.1f, %.1f] | 车头 Y=%.1f P=%.1f | 镜头 Y=%.1f P=%.1f | 相对 Y=%.1f P=%.1f | 臂长=%.1f", bClamping and "ON" or "OFF", TakeoverState, tostring(Comp.IsCameraLookingToTarget), tostring(Comp:GetIsControllerAutoRotating()), CameraManager.ViewYawMin, CameraManager.ViewYawMax, CameraManager.ViewPitchMin, CameraManager.ViewPitchMax, CartRot.Yaw, CartRot.Pitch, CtrlRot.Yaw, CtrlRot.Pitch, UE4.UKismetMathLibrary.NormalizeAxis(CtrlRot.Yaw - CartRot.Yaw), UE4.UKismetMathLibrary.NormalizeAxis(CtrlRot.Pitch - CartRot.Pitch), ArmLength))
  end, true, 0, "YLYCoasterCamera")
  DebugPrint("yly gm 相机监控: 已开启（再执行一次 gm yly 11 关闭）")
end

function GM_Command:RollerCoasterLookAtTestClear()
  local Player = self.Player
  if IsValid(Player) then
    local Comp = Player.CameraRotationComponent
    if IsValid(Comp) and Comp.IsCameraLookingToTarget then
      Comp:StopCameraLookToTarget()
    end
    if Player:IsExistTimer("YLYCoasterCamera") then
      Player:RemoveTimer("YLYCoasterCamera")
    end
  end
  self.YLYLookAtActionRef = nil
  self:RollerCoasterDestroyLookAtTarget()
  DebugPrint("yly gm LookAtTest: 已清理")
end

function GM_Command:RollerCoasterDestroyLookAtTarget()
  if self.YLYLookAtTarget and IsValid(self.YLYLookAtTarget) then
    self.YLYLookAtTarget:K2_DestroyActor()
  end
  self.YLYLookAtTarget = nil
end

local YLYCoasterHudNames = {
  "Pos_Instruction",
  "Char_Skill"
}
local YLYCoasterHudTestTag = "YLYHudTest"

local function YLYGetBattleMain()
  local UIMgr = UIManager(GWorld.GameInstance)
  local BattleMain = UIMgr and UIMgr:GetUIObj("BattleMain")
  if not BattleMain then
    DebugPrint("yly gm: BattleMain 未加载，先进战斗场景")
  end
  return BattleMain
end

local function YLYVisibilityName(Visibility)
  local Op = UIConst.VisibilityOp
  if Visibility == Op.Collapsed then
    return "Collapsed(不可见)"
  elseif Visibility == Op.Hidden then
    return "Hidden(不可见)"
  elseif Visibility == Op.Visible then
    return "Visible(可见)"
  elseif Visibility == Op.SelfHitTestInvisible then
    return "SelfHitTestInvisible(可见)"
  elseif Visibility == Op.HitTestInvisible then
    return "HitTestInvisible(可见)"
  end
  return tostring(Visibility)
end

function GM_Command:RollerCoasterInstructionTest(ActionName)
  local BattleMain = YLYGetBattleMain()
  if not BattleMain or not BattleMain.ShowInstructionInfo then
    return
  end
  local Actions = {
    "SpiralLeap",
    "Dodge",
    "Skill1",
    "Skill2",
    "Skill2Attack"
  }
  if ActionName and "" ~= ActionName then
    Actions = {ActionName}
  end
  local bShow = not self.YLYInstructionShown
  for _, Name in ipairs(Actions) do
    BattleMain:ShowInstructionInfo(Name, not bShow, "YLYInstructionTest")
  end
  self.YLYInstructionShown = bShow
  DebugPrint("yly gm 按键提示: 强制显示 =", bShow, "条目 =", table.concat(Actions, ","))
  self:RollerCoasterHudStateDump()
end

function GM_Command:RollerCoasterHudStateDump()
  local BattleMain = YLYGetBattleMain()
  if not BattleMain then
    return
  end
  for _, Name in ipairs(YLYCoasterHudNames) do
    local UIObj = BattleMain[Name]
    if not UIObj and BattleMain.GetUIObjBytUIPath then
      UIObj = BattleMain:GetUIObjBytUIPath(Name)
    end
    if not IsValid(UIObj) then
      DebugPrint(string.format("yly gm HUD状态 %s: 控件不存在", Name))
    else
      local TagList = {}
      local Tags = BattleMain.SystemHideTags and BattleMain.SystemHideTags[Name]
      if Tags then
        for Tag, _ in pairs(Tags) do
          table.insert(TagList, tostring(Tag))
        end
      end
      DebugPrint(string.format("yly gm HUD状态 %s: 可见性 = %s, 隐藏Tag = [%s]", Name, YLYVisibilityName(UIObj:GetVisibility()), table.concat(TagList, ",")))
    end
  end
end

function GM_Command:RollerCoasterHudHideTest()
  local BattleMain = YLYGetBattleMain()
  if not BattleMain or not BattleMain.HideSubSystem then
    return
  end
  local bHide = not self.YLYHudHidden
  for _, Name in ipairs(YLYCoasterHudNames) do
    BattleMain:HideSubSystem(Name, YLYCoasterHudTestTag, bHide)
  end
  self.YLYHudHidden = bHide
  DebugPrint("yly gm HUD隐藏测试: bHide =", bHide)
  self:RollerCoasterHudStateDump()
end

function GM_Command:THYTEST(type, TaskId, Arg)
  DebugPrint("THY  THYTEST ")
  local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
  local Avatar = GWorld:GetAvatar()
  if not GameMode then
    return
  end
  if "1" == type then
    GameMode:ShowTrialTask(TaskId)
  elseif "2" == type then
    Avatar:EnterCharTrial(nil, 900002, 105101011)
  elseif "3" == type then
    DebugPrint("thy    GameMode.GameState.GameModeType", GameMode.GameState.GameModeType)
  elseif "4" == type then
    DebugPrint("thy   RoomIndex", GWorld.RougeLikeManager.RoomIndex)
    DebugPrint("thy   IsCurRougeLikeRoomClear", GWorld.RougeLikeManager:IsCurRougeLikeRoomClear())
    DebugPrint("thy   GetCurRougeLikeRoomType", GWorld.RougeLikeManager:GetCurRougeLikeRoomType())
  elseif "5" == type then
    DebugPrint("thy     gm", TaskId, Arg)
    local EventName = TaskId .. "#" .. Arg
    DebugPrint("thy     EventName", EventName)
    GameMode:PostCustomEvent(EventName)
  elseif "6" == type then
    GameMode:ResetRegionSpecialQuest()
  elseif "7" == type then
    GameMode:UpdateProgressToTarget(TaskId)
  elseif "8" == type then
    UIManager(GWorld.GameInstance):LoadUINew("RegionCoDefenceProgress")
  elseif "9" == type then
    UIManager(GWorld.GameInstance):LoadUINew("TiaoPin")
  elseif "10" == type then
    local Obj = UIManager(GWorld.GameInstance):GetUIObj("TiaoPin")
    Obj:PrintBindMessage()
  elseif "11" == type then
    DebugPrint("thy   IsInRegion", GameMode:IsInRegion())
  end
end

function GM_Command:ForgeRPCTest()
  local function Callback(Ret)
    DebugPrint("ForgeRPCTest, Ret is :", Ret)
    
    ErrorCode:Check(Ret)
  end
  
  local TestFunctions = {}
  local Avatar = GWorld:GetAvatar()
  table.insert(TestFunctions, function()
    DebugPrint("Tianyi@ 批量铸造测试， ProduceNum = 99999999999")
    local DraftId = 1001
    local SelectParam = {}
    local ProduceNum = 99999999999
    Avatar:CallServer("StartProduct", Callback, DraftId, ProduceNum, SelectParam)
  end)
  table.insert(TestFunctions, function()
    DebugPrint("Tianyi@ 批量铸造测试， ProduceNum = -1")
    local DraftId = 1001
    local SelectParam = {}
    local ProduceNum = -1
    Avatar:CallServer("StartProduct", Callback, DraftId, ProduceNum, SelectParam)
  end)
  table.insert(TestFunctions, function()
    DebugPrint("Tianyi@ 饰品批量铸造测试， DraftId = 340003")
    local DraftId = 340003
    local SelectParam = {}
    local ProduceNum = 3
    Avatar:CallServer("StartProduct", Callback, DraftId, ProduceNum, SelectParam)
  end)
  table.insert(TestFunctions, function()
    DebugPrint("Tianyi@ 武器批量铸造测试， DraftId = 920604")
    local DraftId = 920604
    local SelectParam = {}
    local ProduceNum = 333333
    Avatar:CallServer("StartProduct", Callback, DraftId, ProduceNum, SelectParam)
  end)
  table.insert(TestFunctions, function()
    DebugPrint("Tianyi@ 武器加速铸造测试 DraftId = 920604")
    local DraftId = 920604
    Avatar:CallServer("AccelerateProduct", Callback, DraftId)
  end)
  table.insert(TestFunctions, function()
    DebugPrint("Tianyi@ 武器取消铸造测试 DraftId = 920604")
    local DraftId = 920604
    Avatar:CallServer("CancelProduct", Callback, DraftId)
  end)
  for i = 1, #TestFunctions do
    self.Player:AddTimer((i - 1) * 1.0, function()
      local TestFunction = TestFunctions[i]
      TestFunction()
    end)
  end
end

function GM_Command:JTYTEST(Value)
  PageJumpUtils:JumpToForgeCompendiumPathByDraftId(1001)
end

function GM_Command:CYHTEST(Value)
  local Avatar = GWorld:GetAvatar()
  if Avatar.FreshmenGift:IsFreshmenGiftRewardGot() then
    return
  end
  local Params = {}
  
  function Params.CloseChoosePageFun()
  end
  
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  UIManager:LoadUINew("StoryOptionalAvatar", Params)
end

function GM_Command:HTYTEST(type, Id)
  if "1" == type then
    local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
    GameMode:OpenGuideIconDungeon("Mechanism", 11201)
    GameMode:OpenGuideIconDungeon("Mechanism", 10613)
  elseif "2" == type then
    local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
    GameMode:CloseGuideIconDungeon("Mechanism", 11201)
    GameMode:CloseGuideIconDungeon("Mechanism", 10613)
  elseif "3" == type then
    UIManager(self):LoadUINew("GuideBook_Tips", 1001)
  elseif "4" == type then
    local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
    local UnitIdArray = TArray(0)
    UnitIdArray:Add(-1)
    GameMode:TriggerCreateMonsterSpawn(UnitIdArray, false)
  elseif "PrintPlayArray" == type then
    local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
    local PlayerArray = GameState.PlayerArray
    for Index, PlayerState in pairs(PlayerArray) do
      DebugPrint("PLAYER ARRAY INFO: ", Index, PlayerState.Eid)
    end
  elseif "5" == type then
    local WorldCompositionSubSystem = UE4.USubsystemBlueprintLibrary.GetWorldSubsystem(self.Player, UE4.UWorldCompositionSubSystem)
    if WorldCompositionSubSystem then
      WorldCompositionSubSystem:LoadOrUnloadLevelDynamically("Prologue_Main_01_Art_Breakable", true)
      self.Player:AddTimer(0.2, function()
        WorldCompositionSubSystem:LoadOrUnloadLevelDynamically("Prologue_Main_01_Art_Breakable", false)
      end, false, 0)
      self.Player:AddTimer(0.4, function()
        WorldCompositionSubSystem:LoadOrUnloadLevelDynamically("Prologue_Main_01_Art_Breakable", true)
      end, false, 0)
      self.Player:AddTimer(0.6, function()
        WorldCompositionSubSystem:LoadOrUnloadLevelDynamically("Prologue_Main_01_Art_Breakable", false)
      end, false, 0)
      self.Player:AddTimer(0.8, function()
        WorldCompositionSubSystem:LoadOrUnloadLevelDynamically("Prologue_Main_01_Art_Breakable", true)
      end, false, 0)
      self.Player:AddTimer(1, function()
        WorldCompositionSubSystem:LoadOrUnloadLevelDynamically("Prologue_Main_01_Art_Breakable", false)
      end, false, 0)
      self.Player:AddTimer(1.2, function()
        WorldCompositionSubSystem:LoadOrUnloadLevelDynamically("Prologue_Main_01_Art_Breakable", true)
      end, false, 0)
      self.Player:AddTimer(1.4, function()
        WorldCompositionSubSystem:LoadOrUnloadLevelDynamically("Prologue_Main_01_Art_Breakable", false)
      end, false, 0)
    end
  elseif "6" == type then
    local WorldCompositionSubSystem = UE4.USubsystemBlueprintLibrary.GetWorldSubsystem(self.Player, UE4.UWorldCompositionSubSystem)
    if WorldCompositionSubSystem then
      WorldCompositionSubSystem:LoadOrUnloadLevelDynamically("Prologue_Main_01_Art_Breakable", true)
    end
  elseif "7" == type then
    local WorldCompositionSubSystem = UE4.USubsystemBlueprintLibrary.GetWorldSubsystem(self.Player, UE4.UWorldCompositionSubSystem)
    if WorldCompositionSubSystem then
      WorldCompositionSubSystem:LoadOrUnloadLevelDynamically("Prologue_Main_01_Art_Breakable", false)
    end
  end
end

function GM_Command:DungeonEventTest(oper, str)
  if not IsStandAlone(GWorld.GameInstance) then
    self:DedicatedServerCommand("DungeonEventTest", oper, str)
  else
    local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
    if "add" == oper or "Add" == oper then
      GameMode:AddDungeonEvent(str)
      return
    end
    if "remove" == oper or "Remove" == oper then
      GameMode:RemoveDungeonEvent(str)
      return
    end
  end
end

function GM_Command:Printbuff(Eid)
  local Entity
  if not Eid then
    Entity = self.Player
  else
    Eid = tonumber(Eid)
    Entity = Battle(self.Player):GetEntity(Eid)
  end
  Entity.BuffManager:DebugPrint()
end

function GM_Command:BuffDebug(Eid)
  local Entity
  if not Eid then
    Entity = self.Player
  else
    Eid = tonumber(Eid)
    Entity = Battle(self.Player):GetEntity(Eid)
  end
  local Panel = UIManager(self.Player):LoadUI(UIConst.BUFFDEBUGPANEL, "BuffDebugPanel", UIConst.ZORDER_ABOVE_ALL, Entity)
  Panel:SetEntity(Entity)
end

function GM_Command:AddBuff(BuffId, LastTime, Value)
  BuffId = tonumber(BuffId)
  assert(BuffId, "BuffId要填数字")
  assert(DataMgr.Buff[BuffId], "找不到[" .. tostring(BuffId) .. "]对应的Buff")
  LastTime = tonumber(LastTime)
  assert(LastTime and 0 ~= LastTime, "LastTime要填数字且不能为0")
  Value = Value and tonumber(Value)
  self:ServerBattleCommand("AddBuff", self.Player.Eid, BuffId, tonumber(LastTime), Value)
end

function GM_Command:AddGP(GlobalPassiveId, Level)
  GlobalPassiveId = tonumber(GlobalPassiveId)
  Level = tonumber(Level)
  Battle(self.Player):AddGlobalPassive(GlobalPassiveId, self.Player, Level)
end

function GM_Command:RemoveAllGP()
  Battle(self.Player):RemoveAllGlobalPassives()
end

function GM_Command:PrintGP()
  Battle(self.Player):PrintCurrentGlobalPassives()
end

function GM_Command:PrintMarks(Eid)
  local Entity = self.Player
  if Eid then
    Entity = Battle(self.Player):GetEntity(tonumber(Eid))
  end
  Battle(self):PrintMarksFromTarget(Entity)
end

function GM_Command:RemoveBuff(BuffId)
  BuffId = tonumber(BuffId)
  assert(BuffId, "BuffId要填数字")
  assert(DataMgr.Buff[BuffId], "找不到[" .. tostring(BuffId) .. "]对应的Buff")
  self:ServerBattleCommand("RemoveBuff", self.Player.Eid, BuffId)
end

function GM_Command:AddMonsterBuff(BuffId, Value)
  self:AddMonsterBuffDuration(BuffId, -1, Value)
end

function GM_Command:AddMonsterBuffDuration(BuffId, LastTime, Value)
  BuffId = tonumber(BuffId)
  assert(BuffId, "BuffId要填数字")
  assert(DataMgr.Buff[BuffId], "找不到[" .. tostring(BuffId) .. "]对应的Buff")
  Value = Value and tonumber(Value)
  LastTime = tonumber(LastTime)
  self:ServerBattleCommand("AddMonsterBuff", BuffId, LastTime, Value)
end

function GM_Command:RemoveMonsterBuff(BuffId)
  BuffId = tonumber(BuffId)
  assert(BuffId, "BuffId要填数字")
  assert(DataMgr.Buff[BuffId], "找不到[" .. tostring(BuffId) .. "]对应的Buff")
  self:ServerBattleCommand("RemoveMonsterBuff", BuffId)
end

function GM_Command:IncreaseMonsterBuffLayer(BuffId, Layer)
  BuffId = tonumber(BuffId)
  Layer = tonumber(Layer) or 1
  assert(BuffId, "BuffId要填数字")
  assert(DataMgr.Buff[BuffId], "找不到[" .. tostring(BuffId) .. "]对应的Buff")
  assert(Layer > 0, "增加层数必须大于0")
  self:ServerBattleCommand("IncreaseMonsterBuffLayer", BuffId, Layer)
end

function GM_Command:ReduceMonsterBuffLayer(BuffId, Layer)
  BuffId = tonumber(BuffId)
  Layer = tonumber(Layer) or 1
  assert(BuffId, "BuffId要填数字")
  assert(DataMgr.Buff[BuffId], "找不到[" .. tostring(BuffId) .. "]对应的Buff")
  assert(Layer > 0, "减少层数必须大于0")
  self:ServerBattleCommand("ReduceMonsterBuffLayer", BuffId, Layer)
end

function GM_Command:StartXibiBoss()
  local function NodeCallback(...)
    self:SuccQuestChain(100102)
    
    self:StartQuest(10010306)
  end
  
  self:SuccessAllSystemGuide()
  local RegionId = 100103
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  Avatar:AddRegionSkipCallback(RegionId, self, NodeCallback)
  self:SkipRegion(1, RegionId, 1)
end

function GM_Command:UnlockHardBoss(bAll)
  print(_G.LogTag, "UnlockHardBoss", bAll)
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  
  local function FillCondition(Info)
    local ConditionList = {}
    for _, InnerInfo in pairs(Info) do
      local Condition = InnerInfo.UnlockCondition
      if Condition then
        if type(Condition) == "table" then
          for i = 1, #Condition do
            GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "sgm CompleteCondition " .. tostring(Condition[i]))
          end
        else
          GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "sgm CompleteCondition " .. tostring(Condition))
        end
      end
    end
    return ConditionList
  end
  
  FillCondition(DataMgr.HardBossMain)
  if bAll then
    FillCondition(DataMgr.HardBossDifficulty)
  end
  if not Const.UnlockRegionTeleport then
    Const.UnlockRegionTeleport = true
  end
  self:CompleteSystemCondition()
  SystemGuideManager:GMEnforceFinishAllSysGuide()
end

function GM_Command:UnlockAllReview()
  print(_G.LogTag, "UnlockAllReview")
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  local CommonConst = require("CommonConst")
  local GameInstance = self:GetGameInstance()
  
  local function CompleteConditionId(ConditionId)
    if not ConditionId then
      return
    end
    if type(ConditionId) == "table" then
      for i = 1, #ConditionId do
        CompleteConditionId(ConditionId[i])
      end
      return
    end
    GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm CompleteCondition " .. tostring(ConditionId))
  end
  
  local ConditionSet = {}
  
  local function CollectCondition(ConditionId)
    if not ConditionId then
      return
    end
    if type(ConditionId) == "table" then
      for i = 1, #ConditionId do
        CollectCondition(ConditionId[i])
      end
      return
    end
    ConditionSet[ConditionId] = true
  end
  
  for _, ReviewConfig in pairs(DataMgr.Review or {}) do
    CollectCondition(ReviewConfig.UnlockCondition)
    CollectCondition(ReviewConfig.FinishCondition)
  end
  for _, ChainConfig in pairs(DataMgr.ReviewChain or {}) do
    CollectCondition(ChainConfig.FirstShowCondition)
  end
  for ConditionId, _ in pairs(ConditionSet) do
    CompleteConditionId(ConditionId)
  end
  local Avatar = GWorld:GetAvatar()
  if Avatar and Avatar.EventReviewPages then
    for ReviewId, _ in pairs(DataMgr.Review or {}) do
      local Review = Avatar.EventReviewPages:GetEventReview(ReviewId)
      if Review then
        Review:TrySetState(CommonConst.EventReviewState.Explored)
      end
    end
  end
  local StringBoardReddotHelper = require("BluePrints.UI.InvestigationWall.StringBoardReddotHelper")
  StringBoardReddotHelper.RequestSyncAllNews()
end

function GM_Command:UnlockAllCluePage()
  print(_G.LogTag, "UnlockAllCluePage")
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  local GameInstance = self:GetGameInstance()
  
  local function CompleteConditionId(ConditionId)
    if not ConditionId then
      return
    end
    if type(ConditionId) == "table" then
      for i = 1, #ConditionId do
        CompleteConditionId(ConditionId[i])
      end
      return
    end
    GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm CompleteCondition " .. tostring(ConditionId))
  end
  
  local ConditionSet = {}
  
  local function CollectCondition(ConditionId)
    if not ConditionId then
      return
    end
    if type(ConditionId) == "table" then
      for i = 1, #ConditionId do
        CollectCondition(ConditionId[i])
      end
      return
    end
    ConditionSet[ConditionId] = true
  end
  
  for _, CluePageConfig in pairs(DataMgr.CluePage or {}) do
    CollectCondition(CluePageConfig.UnlockConditionID)
  end
  for ConditionId, _ in pairs(ConditionSet) do
    CompleteConditionId(ConditionId)
  end
  local StringBoardReddotHelper = require("BluePrints.UI.InvestigationWall.StringBoardReddotHelper")
  StringBoardReddotHelper.RequestSyncAllNews()
end

function GM_Command:SetAllClueContentFinalState()
  print(_G.LogTag, "SetAllClueContentFinalState")
  local CommonConst = require("CommonConst")
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  local GameInstance = self:GetGameInstance()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  
  local function GetFinalState(ClueContentId)
    local ContentConfig = DataMgr.ClueContent and DataMgr.ClueContent[ClueContentId]
    return ContentConfig and ContentConfig.FinalState or CommonConst.ClueContentState.Unlocked
  end
  
  local DialogueIdSet = {}
  local ResourceIdSet = {}
  local MechPairSet = {}
  local TriggerData = DataMgr.ClueContentTrigger or {}
  for DialogueId, TriggerGroup in pairs(TriggerData.Dialogue or {}) do
    for _, TriggerEntry in pairs(TriggerGroup) do
      local ClueContentId = TriggerEntry and TriggerEntry.ClueContentId
      if ClueContentId and TriggerEntry.State == GetFinalState(ClueContentId) then
        DialogueIdSet[DialogueId] = true
      end
    end
  end
  for ResourceId, TriggerGroup in pairs(TriggerData.Resource or {}) do
    for _, TriggerEntry in pairs(TriggerGroup) do
      local ClueContentId = TriggerEntry and TriggerEntry.ClueContentId
      if ClueContentId and TriggerEntry.State == GetFinalState(ClueContentId) then
        ResourceIdSet[ResourceId] = true
      end
    end
  end
  for CreatorId, StateGroup in pairs(TriggerData.MechState or {}) do
    for StateId, TriggerGroup in pairs(StateGroup or {}) do
      for _, TriggerEntry in pairs(TriggerGroup) do
        local ClueContentId = TriggerEntry and TriggerEntry.ClueContentId
        if ClueContentId and TriggerEntry.State == GetFinalState(ClueContentId) then
          local MechKey = tostring(CreatorId) .. "_" .. tostring(StateId)
          MechPairSet[MechKey] = {CreatorId, StateId}
        end
      end
    end
  end
  if Avatar.CompletedDialogue then
    for DialogueId, _ in pairs(DialogueIdSet) do
      Avatar:CompletedDialogue(DialogueId)
    end
  end
  for ResourceId, _ in pairs(ResourceIdSet) do
    GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm ar " .. tostring(ResourceId) .. " 1")
  end
  for _, MechPair in pairs(MechPairSet) do
    self:Server_Command("OnMechStateChanged_Clue", MechPair)
  end
  local StringBoardReddotHelper = require("BluePrints.UI.InvestigationWall.StringBoardReddotHelper")
  StringBoardReddotHelper.RequestSyncAllNews()
end

function GM_Command:UnlockRegionTeleport(bEnabled)
  Const.UnlockRegionTeleport = "1" == bEnabled
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  local Struct = GameState.MechanismMap:FindRef("TeleportMechanism")
  if not Struct then
    return
  end
  for i, v in pairs(Struct.Array:ToTable()) do
    v:GMUnlock()
  end
end

function GM_Command:UnlockRegionDelivery(bEnabled)
  _G.UnlockRegionDelivery = "1" == bEnabled
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  local Struct = GameState.MechanismMap:FindRef("Delivery")
  if not Struct then
    return
  end
  for i, v in pairs(Struct.Array:ToTable()) do
    v:GMUnlock()
  end
end

function GM_Command:AddRougeLikeToken(Count, SeasonId)
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  local Cmd = "sgm AddRougeLikeToken " .. Count
  if SeasonId then
    Cmd = Cmd .. " " .. SeasonId
  end
  GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), Cmd)
end

function GM_Command:GetRougeLikeToken()
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    print(_G.LogTag, "GetRougeLikeCurrency", Avatar:GetCurrentRougeLikeToken())
  end
end

function GM_Command:RougeLikePassRoom(Value)
  local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
  for i, MonsterSpawn in pairs(GameMode.MonsterSpawnMap) do
    MonsterSpawn:ClearMonsterSpawnInfo()
    if IsValid(GameMode.MonsterSpawnMap:Find(MonsterSpawn.UnitSpawnId)) then
      GameMode.MonsterSpawnMap:Remove(MonsterSpawn.UnitSpawnId)
    end
    MonsterSpawn:K2_DestroyActor()
  end
  self:ServerBattleCommand("KillMonster", self.Player.Eid)
  GameMode:TriggerRougeLikeEnd(true)
end

function GM_Command:Debug()
  _G.DrawDebugTest = not _G.DrawDebugTest
  Battle(self.Player).DrawDebugTest = _G.DrawDebugTest
  if self.Player and self.Player.RPCComponent then
    self.Player.RPCComponent:ServerSetBattleDrawDebugTest(_G.DrawDebugTest)
  end
end

function GM_Command:AiDebugLog()
  local bNew = not UE4.UEMLuaConst.GetAIDebugLog()
  UE4.UEMLuaConst.SetAIDebugLog(bNew)
  if self.Player and self.Player.RPCComponent then
    self.Player.RPCComponent:ServerSetAIDebugLog(bNew)
  end
  DebugPrint("AIDebugLog =", tostring(bNew))
end

function GM_Command:ResetLoc()
  if IsStandAlone(self.Player) then
    local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
    GameMode:SetPlayerSafeLoction(self.Player.Eid)
  else
    self.Player.RPCComponent:RequestSetPlayerSafeLoction(self.Player.Eid)
  end
end

function GM_Command:ChangeCharCornerVisibility(IsVisible)
  if "true" == IsVisible or "1" == IsVisible then
    IsVisible = true
  elseif "false" == IsVisible or "0" == IsVisible then
    IsVisible = false
  end
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    local Char = Avatar.Chars[Avatar.CurrentChar]
    local CharUuid = Char.Uuid
    Avatar:ChangeCharCornerVisibility(CharUuid, IsVisible)
  end
end

function GM_Command:Tel()
  self.Player:TeleportToCloestTeleportPoint()
end

function GM_Command:UpWeaponGradeLevel(WeaponUuid, CurrentGradeLevel, Uuid1, Uuid2, Uuid3, Uuid4, Uuid5)
  local GL = tonumber(CurrentGradeLevel)
  local Avatar = GWorld:GetAvatar()
  local Uuids = {}
  if Uuid1 then
    table.insert(Uuids, CommonUtils.Str2ObjId(Uuid1))
  end
  if Uuid2 then
    table.insert(Uuids, CommonUtils.Str2ObjId(Uuid2))
  end
  if Uuid3 then
    table.insert(Uuids, CommonUtils.Str2ObjId(Uuid3))
  end
  if Uuid4 then
    table.insert(Uuids, CommonUtils.Str2ObjId(Uuid4))
  end
  if Uuid5 then
    table.insert(Uuids, CommonUtils.Str2ObjId(Uuid5))
  end
  if Avatar then
    local Uuid = CommonUtils.Str2ObjId(WeaponUuid)
    Avatar:UpWeaponGradeLevel(Uuid, GL, Uuids)
  end
end

function GM_Command:ChangeWeaponColor(WeaponUuid, Part1, Color1, Part2, Color2, Part3, Color3, Part4, Color4)
  local Avatar = GWorld:GetAvatar()
  local NewColorWithPart = {}
  if Part1 and Color1 then
    NewColorWithPart[tonumber(Part1)] = tonumber(Color1)
  end
  if Part2 and Color2 then
    NewColorWithPart[tonumber(Part2)] = tonumber(Color2)
  end
  if Part3 and Color3 then
    NewColorWithPart[tonumber(Part3)] = tonumber(Color3)
  end
  if Part4 and Color4 then
    NewColorWithPart[tonumber(Part4)] = tonumber(Color4)
  end
  if Avatar then
    local Uuid = CommonUtils.Str2ObjId(WeaponUuid)
    Avatar:ChangeWeaponColors(Uuid, NewColorWithPart)
  end
end

function GM_Command:CleanWeaponColor(WeaponUuid)
  local Avatar = GWorld:GetAvatar()
  local NewColorWithPart = {
    [1] = -1,
    [2] = -1,
    [3] = -1,
    [4] = -1
  }
  if Avatar then
    local Uuid = CommonUtils.Str2ObjId(WeaponUuid)
    Avatar:ChangeWeaponColors(Uuid, NewColorWithPart)
  end
end

function GM_Command:ChangeMod(Tag, Uuid, ModSuitIndex, ModSlotId, ModUuid)
  if not (Tag and Uuid and ModSuitIndex and ModSlotId) or not ModUuid then
    return
  end
  Uuid = CommonUtils.Str2ObjId(Uuid)
  ModSuitIndex = tonumber(ModSuitIndex)
  ModSlotId = tonumber(ModSlotId)
  ModUuid = CommonUtils.Str2ObjId(ModUuid)
  local avatar = self:GetClientAvatar()
  if string.lower(Tag) == "char" then
    avatar:ChangeCharMod(nil, Uuid, ModSuitIndex, ModSlotId, ModUuid)
  elseif string.lower(Tag) == "weapon" then
    avatar:ChangeWeaponMod(nil, Uuid, ModSuitIndex, ModSlotId, ModUuid)
  end
end

function GM_Command:TakeOffMod(Tag, Uuid, ModSuitIndex, ModSlotId)
  if not (Tag and Uuid and ModSuitIndex) or not ModSlotId then
    return
  end
  Uuid = CommonUtils.Str2ObjId(Uuid)
  ModSuitIndex = tonumber(ModSuitIndex)
  ModSlotId = tonumber(ModSlotId)
  local avatar = self:GetClientAvatar()
  if string.lower(Tag) == "char" then
    avatar:TakeOffCharMod(nil, Uuid, ModSuitIndex, ModSlotId)
  elseif string.lower(Tag) == "weapon" then
    avatar:TakeOffWeaponMod(nil, Uuid, ModSuitIndex, ModSlotId)
  end
end

function GM_Command:ChangeModSuit(Tag, Uuid, TargetModSuitIndex)
  if not (Tag and Uuid) or not TargetModSuitIndex then
    return
  end
  Uuid = CommonUtils.Str2ObjId(Uuid)
  TargetModSuitIndex = tonumber(TargetModSuitIndex)
  local avatar = self:GetClientAvatar()
  if string.lower(Tag) == "char" then
    avatar:ChangeCharModSuit(nil, Uuid, TargetModSuitIndex)
  elseif string.lower(Tag) == "weapon" then
    avatar:ChangeWeaponModSuit(nil, Uuid, TargetModSuitIndex)
  end
end

function GM_Command:ModLevelUp(ModUuid, CurrentLevel, TargetLevel, InActive)
  if not (ModUuid and CurrentLevel and TargetLevel) or not InActive then
    return
  end
  ModUuid = CommonUtils.Str2ObjId(ModUuid)
  CurrentLevel = tonumber(CurrentLevel)
  TargetLevel = tonumber(TargetLevel)
  InActive = "true" == InActive
  local avatar = self:GetClientAvatar()
  avatar:ModLevelUp(nil, ModUuid, CurrentLevel, TargetLevel, InActive)
end

function GM_Command:GetAllWeapons()
  local avatar = self:GetClientAvatar()
  if not avatar then
    return
  end
  local Weapon = avatar.Weapons
  local result = {}
  for key, value in pairs(Weapon) do
    result[CommonUtils.ObjId2Str(key)] = {
      value.WeaponId,
      value.Level,
      value.MaxLevel,
      value.EnhanceLevel
    }
  end
  PrintTable({result = result}, 10)
end

function GM_Command:WeaponLevelUp(WeaponUuid, CurrentLevel, TargetLevel)
  if not (WeaponUuid and CurrentLevel) or not TargetLevel then
    return
  end
  WeaponUuid = CommonUtils.Str2ObjId(WeaponUuid)
  CurrentLevel = tonumber(CurrentLevel)
  TargetLevel = tonumber(TargetLevel)
  local avatar = self:GetClientAvatar()
  if not avatar then
    return
  end
  avatar:WeaponLevelUp(WeaponUuid, CurrentLevel, TargetLevel)
end

function GM_Command:WeaponBreak(WeaponUuid, TargetBreakLevel)
  if not WeaponUuid or not TargetBreakLevel then
    return
  end
  WeaponUuid = CommonUtils.Str2ObjId(WeaponUuid)
  TargetBreakLevel = tonumber(TargetBreakLevel)
  local avatar = self:GetClientAvatar()
  if not avatar then
    return
  end
  avatar:WeaponBreakLevelUp(WeaponUuid, TargetBreakLevel)
end

function GM_Command:GetAllChars()
  local avatar = self:GetClientAvatar()
  if not avatar then
    return
  end
  local Char = avatar.Chars
  local result = {}
  for key, value in pairs(Char) do
    result[CommonUtils.ObjId2Str(key)] = {
      value.CharId,
      value.Level,
      value.MaxLevel,
      value.EnhanceLevel
    }
  end
  PrintTable({result = result}, 10)
end

function GM_Command:CharLevelUp(CharUuid, CurrentLevel, TargetLevel)
  if not (CharUuid and CurrentLevel) or not TargetLevel then
    return
  end
  CharUuid = CommonUtils.Str2ObjId(CharUuid)
  CurrentLevel = tonumber(CurrentLevel)
  TargetLevel = tonumber(TargetLevel)
  local avatar = self:GetClientAvatar()
  if not avatar then
    return
  end
  avatar:CharLevelUp(CharUuid, CurrentLevel, TargetLevel)
end

function GM_Command:CharGradeLevelUp()
  local Avatar = self:GetClientAvatar()
  local Char = Avatar.Chars[Avatar.CurrentChar]
  if not Avatar then
    return
  end
  local CharUuid = Char.Uuid
  local CurrentGradeLevel = tonumber(Char.GradeLevel)
  Avatar:UpCharGradeLevel(CharUuid, CurrentGradeLevel)
end

function GM_Command:CharBreak(CharUuid, TargetBreakLevel)
  if not CharUuid or not TargetBreakLevel then
    return
  end
  CharUuid = CommonUtils.Str2ObjId(CharUuid)
  TargetBreakLevel = tonumber(TargetBreakLevel)
  local avatar = self:GetClientAvatar()
  if not avatar then
    return
  end
  avatar:CharBreakLevelUp(CharUuid, TargetBreakLevel)
end

function GM_Command:GetMonster(...)
  local Entities = Battle(self.Player):GetAllEntities()
  local NearestMonster
  local NearestDis = 9999999
  local PlayerLocation = self.Player:K2_GetActorLocation()
  for eid, ent in pairs(Entities) do
    if ent and ent.IsMonster and ent:IsMonster() then
      local EntLocation = ent:K2_GetActorLocation()
      local Dis = UE4.UKismetMathLibrary.Vector_Distance(PlayerLocation, EntLocation)
      if NearestDis > Dis then
        NearestDis = Dis
        NearestMonster = ent
      end
    end
  end
  if NearestMonster then
    self.Monster = NearestMonster
    local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
    if GameState then
      GameState.DebugMonster = NearestMonster
    end
    print(_G.LogTag, "Get NearestMonster, Eid:", self.Monster.Eid)
  end
end

function GM_Command:GlobalTimeDilation(val)
  UE4.UGameplayStatics.SetGlobalTimeDilation(self.Player, tonumber(val))
end

function GM_Command:SetGlobalGravityDirection(X, Y, Z)
  local GravityX = tonumber(X)
  local GravityY = tonumber(Y)
  local GravityZ = tonumber(Z)
  if not (GravityX and GravityY) or not GravityZ then
    return
  end
  local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
  if not GameMode then
    return
  end
  local GravityDirection = UE4.FVector(GravityX, GravityY, GravityZ)
  GameMode:SetGlobalGravityDirection(GravityDirection)
end

function GM_Command:TakePhotoAddWaterMark(bEnable)
  Const.bTakePhotoAddWatermark = tonumber(bEnable) > 0
end

function GM_Command:MonsterTimeDilation(val)
  if self:HasTargetMonster() == false or not val then
    return
  end
  if 0 == val then
    self.Player:RemoveTimer("MonsterTimeDilationTimer", true)
    self.Monster.CustomTimeDilation = 1
  else
    self.Player:AddTimer(0.01, function()
      self.Monster.CustomTimeDilation = tonumber(val)
    end, true, 0, "MonsterTimeDilationTimer", true)
  end
end

function GM_Command:SetMonsterCrouch(val)
  if self:HasTargetMonster() == false or not val then
    return
  end
  local IsCrouch = tonumber(val) > 0 and true or false
  self:ServerBattleCommand("SetMonsterCrouch", self.Monster.Eid, IsCrouch)
end

function GM_Command:GetBlackboardValue(type, name)
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  for Index, Character in pairs(GameState.MonsterMap) do
    local BBComponent = Character:GetOwnBlackBoardComponent()
    local BBFunction = BBComponent["GetValueAs" .. type]
    if nil ~= BBFunction then
      local Result = BBFunction(BBComponent, name)
      DebugPrint("Monster Eid =", Character.Eid, ", BBValue =", Result)
    else
      DebugPrint("TypeError type =", type)
    end
  end
end

function GM_Command:StopAI(...)
  if self:HasTargetMonster() == false then
    return
  end
  self.Monster:StopBT("GM")
end

function GM_Command:StartAI(...)
  if self:HasTargetMonster() == false then
    return
  end
  self.Monster:StartBT()
end

function GM_Command:Target(...)
  if self:HasTargetMonster() == false then
    return
  end
  self.Monster:BBSetTarget(Battle(self.Player):GetCharacter(self.Player.Eid))
end

function GM_Command:TargetGuardMech(eid)
  if self:HasTargetMonster() == false then
    return
  end
  local Entity = Battle(self.Player):GetEntity(tonumber(eid))
  if not Entity then
    GWorld.logger.error("yly@  找不到GuardMech")
    return
  end
  self.Monster:BBSetTarget(Entity)
end

function GM_Command:TargetAll(...)
  local ents = Battle(self.Player):GetAllEntities()
  for eid, ent in pairs(ents) do
    if ent and ent.IsMonster and ent:IsMonster() then
      ent:BBSetTarget(Battle(self.Player):GetCharacter(self.Player.Eid))
    end
  end
end

function GM_Command:MoveTo(...)
  if self:HasTargetMonster() == false then
    return
  end
  local AICtrl = self.Monster:GetController()
  local Movement = self.Monster:GetMovementComponent()
  Movement:SetAvoidanceEnabled(true)
  AICtrl:MoveToLocation(self.Player:K2_GetActorLocation(), 1, true, true, false, true, nil, true)
end

function GM_Command:ReuseSkill(UnitId, SkillIndex)
  self:ServerBattleCommand("ReuseSkill", UnitId, SkillIndex, self.Player.Eid)
end

function GM_Command:MonsterForceLOD(UnitId, ForceLodIndex)
  local Entities = Battle(self.Player):GetAllEntities()
  for eid, ent in pairs(Entities) do
    if ent and pairs(Entities) and ent and ent.IsMonster and ent.UnitId == tonumber(UnitId) then
      ent.Mesh:SetForcedLOD(tonumber(ForceLodIndex))
    end
  end
end

function GM_Command:HasTargetMonster()
  local bHas = true
  if self.Monster == nil then
    bHas = false
  end
  if nil == Battle(self.Player):GetEntity(self.Monster.Eid) then
    self.Monster = nil
    bHas = false
  end
  if false == bHas then
    print(_G.LogTag, "No Target Monster")
  end
  return bHas
end

function GM_Command:TakeRecorderCapture(Capturing)
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  local isSet = "1" == Capturing
  GMFunctionLibrary.SetTakeRecorderCapture(self.Player, isSet)
end

function GM_Command:UseDungeonLevelBounds(IsEnable)
  _G.UseDungeonLevelBounds = "1" == IsEnable
end

function GM_Command:UseMinimumLoad(IsEnable)
  _G.UseMinimumLoad = "0" ~= IsEnable
end

function GM_Command:GameModeEnable(IsEnable)
  self:GetGameInstance().IsGameModeEnable = "false" ~= IsEnable
  DebugPrint("GM_GameMode逻辑设置是否启用", self:GetGameInstance().IsGameModeEnable)
end

function GM_Command:MoveDebug(val)
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  if GameState then
    val = tonumber(val)
    if val > 0 then
      GameState.MonsterMoveDebug = true
    else
      GameState.MonsterMoveDebug = false
    end
  end
end

function GM_Command:StopMonsterSkill(val)
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  if GameState then
    val = tonumber(val)
    if val > 0 then
      GameState.MonsterStopSkillDebug = true
    else
      GameState.MonsterStopSkillDebug = false
    end
  end
end

function GM_Command:BTTest(val)
  local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
  if not GameMode then
    return
  end
  val = tonumber(val)
  if val > 0 then
    GameMode.DebugTestBT = true
  else
    GameMode.DebugTestBT = false
  end
end

function GM_Command:ChangeCrossLevel(val)
  val = tonumber(val)
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  for i, v in pairs(GameState.MonsterMap) do
    local Controller = v:GetController()
    if Controller then
      Controller.CrossLevelEnable = val > 0
    end
  end
end

function GM_Command:DrawCrossLevel(val)
  val = tonumber(val)
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  for i, v in pairs(GameState.MonsterMap) do
    local Controller = v:GetController()
    if Controller then
      Controller.DrawCrossLevel = val > 0
    end
  end
end

function GM_Command:TestStory(path, QuestId, NodeId)
  self:RunStoryline("test_czc.story")
end

function GM_Command:TestStory1(path, QuestId, NodeId)
  self:RunStoryline("test_czc1.story")
end

function GM_Command:RunStoryline(path)
  GWorld.StoryMgr:RunStory(path)
end

function GM_Command:StopStoryline(QuestChainId)
  local QuestChainInfo = DataMgr.QuestChain[QuestChainId]
  if nil == QuestChainInfo then
    UIManager(GWorld.GameInstance):ShowError(6001)
    return
  end
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar:StopQuestChainProxyStoryline(QuestChainId)
  end
end

function GM_Command:RemoveAllImpression()
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    local function Callback(Ret)
      self.logger.debug("ZJT_ GMRemoveAllmpressionRegionData ", Ret)
    end
    
    Avatar:CallServer("GMRemoveAllmpressionRegionData", Callback)
  end
end

function GM_Command:TestImpression()
end

function GM_Command:FinishImpressionTalk(TalkTriggerId)
  TalkTriggerId = tonumber(TalkTriggerId)
  local ErrorCode = ""
  
  local function printError()
    DebugPrint("GM_Command:FinishImpressionTalk@", ErrorCode)
    local UIManager = GWorld.GameInstance:GetGameUIManager()
    UIManager:ShowUITip(UIConst.Tip_CommonToast, ErrorCode, 3)
  end
  
  if not TalkTriggerId then
    ErrorCode = "TalkTriggerId为空"
    printError()
    return
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    ErrorCode = "Avatar不存在"
    printError()
    return
  end
  if Avatar.ImpressionTalkTriggers[TalkTriggerId] then
    ErrorCode = "对应的对话已完成，无法重复完成"
    printError()
    return
  end
  local ImpressionController = require("BluePrints.Story.Talk.Controller.ImpressionController")
  ImpressionController:SetTalkTriggerComplete(TalkTriggerId)
end

function GM_Command:ImpressionCheckByEnumId(DialogueChain, CurrentDialogueId, TalkTriggerId, RegionId)
  local Avatar = GWorld:GetAvatar()
  local ErrorCode = ""
  
  local function printError()
    DebugPrint("GM_Command:ImpressionCheckByEnumId@", ErrorCode)
    local UIManager = GWorld.GameInstance:GetGameUIManager()
    UIManager:ShowUITip(UIConst.Tip_CommonToast, ErrorCode, 3)
  end
  
  if not Avatar then
    ErrorCode = "Avatar不存在"
    printError()
  end
  DialogueChain = DialogueChain or {741148230}
  CurrentDialogueId = CurrentDialogueId or 7411482301
  TalkTriggerId = TalkTriggerId or 74114730
  RegionId = RegionId or 1011
  local ImpressionModel = require("BluePrints.Story.Talk.Model.ImpressionModel")
  if ImpressionModel:IsImpressionCheckSuccess(CurrentDialogueId) then
    ErrorCode = "对应的选项已被记录，无法重复选择"
    printError()
  end
  local ImpressionController = require("BluePrints.Story.Talk.Controller.ImpressionController")
  ImpressionController:TryRequestCheck(DialogueChain, CurrentDialogueId, TalkTriggerId, RegionId)
end

function GM_Command:ImpressionAddByEnumId(DialogueChain, CurrentDialogueId)
  local Avatar = GWorld:GetAvatar()
  local ErrorCode = ""
  
  local function printError()
    DebugPrint("GM_Command:ImpressionAddByEnumId@", ErrorCode)
    local UIManager = GWorld.GameInstance:GetGameUIManager()
    UIManager:ShowUITip(UIConst.Tip_CommonToast, ErrorCode, 3)
  end
  
  if not Avatar then
    ErrorCode = "Avatar不存在"
    printError()
    return
  end
  DialogueChain = DialogueChain or {741148229}
  CurrentDialogueId = CurrentDialogueId or 7411482291
  local ImpressionModel = require("BluePrints.Story.Talk.Model.ImpressionModel")
  if ImpressionModel:IsImpressionCheckSuccess(CurrentDialogueId) then
    ErrorCode = "对应的选项已被记录，无法重复选择"
    printError()
    return
  end
  local ImpressionController = require("BluePrints.Story.Talk.Controller.ImpressionController")
  ImpressionController:TryRequestPlus(DialogueChain, CurrentDialogueId)
end

function GM_Command:CompleteDialogueByText(Text)
  local Avatar = GWorld:GetAvatar()
  if nil == Avatar then
    DebugPrint(_G.ErrorTag, "Complete dialogue by text failed, Avatar is nil.")
    return
  end
  string.gsub(Text, "DialogueHasRead:%[(%d+)%]", function(DialogueId)
    DialogueId = tonumber(DialogueId)
    if DataMgr.DialogueId2WikiTextIds[DialogueId] == nil then
      DebugPrint(_G.ErrorTag, string.format("Complete dialogue by text failed, dialogue id %d not exist in dialogue id to wiki text ids data.", DialogueId))
      return
    end
    Avatar:CompletedDialogue(DialogueId)
  end)
end

function GM_Command:ForceSetStorySkipable(bSet)
  local TS = TalkSubsystem()
  if TS then
    TS:ForceSetStorySkipable(bSet)
    return true
  end
end

function GM_Command:PlayTalk(FindKey, bIncludeFilterFiles)
  bIncludeFilterFiles = string.lower(tostring(bIncludeFilterFiles))
  if "false" == bIncludeFilterFiles then
    bIncludeFilterFiles = false
  else
    bIncludeFilterFiles = true
  end
  local pro_path = UE4.UKismetSystemLibrary.GetProjectContentDirectory()
  local Path = pro_path .. "../Tools/storycreator/talk_nodes.json"
  local a, Info
  if not UBlueprintPathsLibrary.FileExists(Path) then
    local JsonText = self:SerializeTalkNodeData()
    a, Info = URuntimeCommonFunctionLibrary.ParseTalkNodesJson(GWorld.GameInstance, JsonText, FindKey, bIncludeFilterFiles)
  else
    a, Info = URuntimeCommonFunctionLibrary.ParseTalkNodesByPath(GWorld.GameInstance, Path, FindKey, bIncludeFilterFiles)
  end
  if Info and "" ~= Info then
    local JsonLib = require("rapidjson")
    local TalkNodeInfo = JsonLib.decode(Info)
    TalkNodeInfo.props = TalkNodeInfo.props or {}
    if TalkNodeInfo.props.IsNpcNode then
      local NpcId = TalkNodeInfo.props.NpcId
      if NpcId then
        self:CreateNpc(NpcId)
      end
    end
    local StorylineUtils = require("StoryCreator.StoryLogic.StorylineUtils")
    local TalkNode = StorylineUtils.CreateQuestNode("TalkNode", {
      FinishNode = function(self, OutPortNames, Result)
      end
    })
    TalkNode:BuildNode(TalkNodeInfo.nodeId, {
      key = TalkNodeInfo.nodeId,
      type = "TalkNode",
      name = "TalkNode_Temp",
      propsData = TalkNodeInfo.props
    }, {})
    TalkNode.GuideUIEnable = false
    TalkNode:Execute(function()
      TalkNode:Finish()
      DebugPrint("PlayTalk执行结束")
    end)
  else
    local TalkAsyncAction = UE4.UPlayTalkAsyncAction.PlayTalk(GWorld.GameInstance, tonumber(FindKey), nil)
    if IsValid(TalkAsyncAction) then
      TalkAsyncAction:Activate()
    end
  end
end

function GM_Command:SerializeTalkNodeData()
  local Info = {}
  
  local function ToSubFilePath(Str)
    Str = string.gsub(Str, "[/\\]", ".")
    if string.sub(Str, -6) == ".story" then
      Str = string.sub(Str, 1, string.len(Str) - 6)
    end
    return Str
  end
  
  local function safe_require(module_path)
    local status, result = pcall(require, module_path)
    if status then
      return result
    else
      return nil
    end
  end
  
  local FolderPath = "../../Content/Script/StoryCreator/StoryFiles/"
  
  local function GetTalkNodeDada(DataTable, PropertyName)
    for _, v in pairs(DataTable) do
      if v[PropertyName] then
        local FileName = v[PropertyName]
        local res = safe_require("StoryCreator.StoryFiles." .. ToSubFilePath(FileName))
        local storyNodes = res and res.storyNodeData or {}
        for _, storyNode in pairs(storyNodes) do
          local questNodes = storyNode.questNodeData.nodeData
          for k, v in pairs(questNodes) do
            if v.type == "TalkNode" then
              local NodeInfo = {}
              NodeInfo.filePath = FolderPath .. string.gsub(FileName, ".story", ".lua")
              NodeInfo.nodeId = k
              NodeInfo.props = v.propsData
              Info[k] = NodeInfo
            end
          end
        end
      end
    end
  end
  
  GetTalkNodeDada(DataMgr.DynQuest, "StoryPath")
  GetTalkNodeDada(DataMgr.QuestChain, "StoryPath")
  GetTalkNodeDada(DataMgr.TalkTrigger, "StoryLinePath")
  GetTalkNodeDada(DataMgr.PartyTopic, "PartyTopicTalkId")
  GetTalkNodeDada(DataMgr.SpecialQuestConfig, "StoryPath")
  local json = require("rapidjson")
  return json.encode(Info)
end

function GM_Command:ScanForDuplicatedTalk(bIncludeFilterFiles)
  DebugPrint("lhr@ScanForDuplicatedTalk")
  bIncludeFilterFiles = not not bIncludeFilterFiles
  local pro_path = UE4.UKismetSystemLibrary.GetProjectContentDirectory()
  local Path = pro_path .. "../Tools/storycreator/talk_nodes.json"
  local Message = URuntimeCommonFunctionLibrary.ScanForDuplicatedTalk(GWorld.GameInstance, Path, bIncludeFilterFiles)
  local TimeUtils = require("Utils.TimeUtils")
  local TimeStr = TimeUtils.TimeToYMDHMSStr(TimeUtils.RealTime(), false, "_", "_")
  local FilePath = UEMPathFunctionLibrary.GetProjectSavedDirectory() .. "Talk/" .. "DuplicatedTalkData_" .. tostring(TimeStr) .. ".txt"
  UE.URuntimeCommonFunctionLibrary.SaveFile(FilePath, Message)
end

function GM_Command:CreateSTLNode(NodeType, Args)
  local QuestNodeCoreInfo = DataMgr.QuestNodeCore[NodeType]
  local RealArgs = {}
  if QuestNodeCoreInfo and QuestNodeCoreInfo.TestArgs then
    for k, v in pairs(QuestNodeCoreInfo.TestArgs) do
      RealArgs[k] = v
    end
  end
  if Args then
    local LuaStr = "return " .. tostring(Args)
    local load_fun = _G.loadstring or load
    Args = load_fun(LuaStr)()
    for k, v in pairs(Args) do
      RealArgs[k] = v
    end
  end
  RealArgs.Type = NodeType
  PrintTable({NodeType = NodeType, RealArgs = RealArgs}, 10)
  local StorylineUtils = require("StoryCreator.StoryLogic.StorylineUtils")
  local NodeCore = StorylineUtils.GMCreateQuestNode(NodeType, RealArgs)
  return NodeCore
end

function GM_Command:TestSTLNode(NodeType, Args, Res)
  local NodeCore = self:CreateSTLNode(NodeType, Args)
  local Callback
  local OldFinish = NodeCore.Finish
  if Res then
    local RealRes = string.lower(Res)
    if "success" == RealRes then
      function Callback(...)
        OldFinish(NodeCore)
        
        NodeCore:ClearWhenQuestSuccess()
      end
    elseif "fail" == RealRes then
      function Callback(...)
        OldFinish(NodeCore)
        
        NodeCore:ClearWhenQuestFail()
      end
    end
  end
  if Callback then
    NodeCore.Finish = Callback
  end
  NodeCore:Start()
end

function GM_Command:ShowCapsule(bShow)
  bShow = bShow or 0
  local NewHidden = true
  if "0" ~= bShow then
    NewHidden = false
  end
  self:HideMonsterCapsule(bShow)
  self.Player.CapsuleComponent:SetHiddenInGame(NewHidden, false)
  self.Player.CapsuleComponent:SetVisibility(not NewHidden, false)
  local Entities = Battle(self.Player):GetAllEntities()
  for eid, ent in pairs(Entities) do
    if ent and ent.IsMonster and ent:IsMonster() then
      ent.CapsuleComponent:SetHiddenInGame(NewHidden, false)
      ent.CapsuleComponent:SetVisibility(not NewHidden, false)
    end
  end
  UCharacterFunctionLibrary.SetNewCharacterCapsuleVisibility(NewHidden)
end

function GM_Command:MAULookAt(Eid)
  local MAUtils = require("Utils.MonsterAnimationUtils")
  MAUtils:LookAtMonster(Eid)
end

function GM_Command:QuitMAU()
  local MAUtils = require("Utils.MonsterAnimationUtils")
  MAUtils:QuitMAUtil()
end

function GM_Command:UseSkill(Eid, SkillId)
  local MAUtils = require("Utils.MonsterAnimationUtils")
  MAUtils:UseSkill(Eid, SkillId)
end

function GM_Command:Focus(IsFocus)
  local MAUtils = require("Utils.MonsterAnimationUtils")
  MAUtils:Focus(tonumber(IsFocus))
end

function GM_Command:SetSpeed(Value)
  local MAUtils = require("Utils.MonsterAnimationUtils")
  MAUtils:SetSpeed(tonumber(Value))
end

function GM_Command:HeadScale(Eid, Scale)
  local B = Battle(self.Player)
  local Entity = B:GetEntity(tonumber(Eid))
  if Entity.EMAnimInstance then
    Entity.EMAnimInstance.HeadScale = Scale
  end
end

function GM_Command:UpperArmScale(Scale)
  self.Player.PlayerAnimInstance.UpperArmScale = Scale
end

function GM_Command:LowerArmScale(Scale)
  self.Player.PlayerAnimInstance.LowerArmScale = Scale
end

function GM_Command:HandScale(Scale)
  self.Player.PlayerAnimInstance.TargetHandScale = Scale
end

function GM_Command:UpdateVLM()
  local EnvirSystemActors = TArray(AActor)
  local BPClass = LoadClass("/Game/Asset/Scene/common/LightFog/BP_PlaneFog.BP_PlaneFog")
  local Mat = LoadObject("/Game/Asset/Scene/common/4Materials/BaseMaterials/M_FogBillbord.M_FogBillbord")
  print("UpdateVLM", Mat)
  UE4.UGameplayStatics.GetAllActorsOfClass(self.Player, BPClass, EnvirSystemActors)
  local ActorTab = EnvirSystemActors:ToTable()
  for i, v in pairs(ActorTab) do
    v.Plane:CreateDynamicMaterialInstance(0, Mat)
    print("BP_PlaneFog", v:GetName())
  end
end

function GM_Command:ChangeCreatureSpeed(Speed)
  Const.SkillCreatureSpeed = Speed
  require("EMLuaConst").SkillCreatureSpeed = Const.SkillCreatureSpeed
  self:ServerBattleCommand("ChangeCreatureSpeed", Speed)
end

function GM_Command:ShowSkillCreature()
  UE4.URuntimeCommonFunctionLibrary.ShowSkillCreature()
end

function GM_Command:ShowRayCreature()
  Const.IsShowRayCreature = not Const.IsShowRayCreature
  require("EMLuaConst").IsShowRayCreature = Const.IsShowRayCreature
end

function GM_Command:PrintCNPCInfo()
  local NPCCreateSubSystem = UE4.USubsystemBlueprintLibrary.GetWorldSubsystem(self.Player, UE4.UNPCCreateSubSystem)
  if not NPCCreateSubSystem then
    DebugPrint("PrintCNPCInfo: NPCCreateSubSystem not found")
    return
  end
  NPCCreateSubSystem:PrintAllCustomNpcInfoInGame()
end

function GM_Command:SetWeather(WeatherName)
  local EnvirSystemActors = TArray(AActor)
  local BPClass = LoadClass("/Game/Asset/Scene/common/EnvirSystem/EnvirSystemActor.EnvirSystemActor")
  UE4.UGameplayStatics.GetAllActorsOfClass(self.Player, BPClass, EnvirSystemActors)
  local ActorTab = EnvirSystemActors:ToTable()
  for i, v in pairs(ActorTab) do
    v.WeatherDebug = WeatherName
    print("EnvirSystemActor", v, "Weather", WeatherName)
  end
  AudioManager(self.Player):SetWeathorParam(WeatherName)
end

function GM_Command:AnimCacheEnableState(IsEnable)
  UE4.URuntimeCommonFunctionLibrary.EnableGlobalAnimCache(self.Player, tonumber(IsEnable) > 0)
end

function GM_Command:EnableOnlineAnimCache(IsEnable)
  require("EMLuaConst").bEnableDSAnimCache = tonumber(IsEnable) > 0
end

local GDTAIFlag = 1

function GM_Command:GDTAI()
  GDTAIFlag = 1 - GDTAIFlag
  UE4.UKismetSystemLibrary.ExecuteConsoleCommand(self.Player, "gdt.EnableCategoryName AI " .. tostring(GDTAIFlag), nil)
end

local GDTEMBT = 1

function GM_Command:GDTEMBT()
  GDTEMBT = 1 - GDTEMBT
  UE4.UKismetSystemLibrary.ExecuteConsoleCommand(self.Player, "gdt.EnableCategoryName EMBT " .. tostring(GDTEMBT), nil)
end

local GDTAnimCache = 0

function GM_Command:GDTAnimCache()
  GDTAnimCache = 1 - GDTAnimCache
  UE4.UKismetSystemLibrary.ExecuteConsoleCommand(self.Player, "gdt.EnableCategoryName AnimCache " .. tostring(GDTAnimCache), nil)
end

function GM_Command:DisconnectServer()
  local Avatar = self:GetClientAvatar()
  if Avatar then
    Avatar:DisconnectServer()
  end
end

function GM_Command:ExitBattle(IsWin)
  IsWin = tonumber(IsWin)
  IsWin = 1 == IsWin and true or false
  if IsStandAlone(self:GetGameInstance()) then
    local avatar = self:GetClientAvatar()
    if avatar then
      avatar:ExitBattle(IsWin)
    end
  elseif IsWin then
    self:DedicatedServerCommand("DungeonWin")
  else
    self:DedicatedServerCommand("DungeonFailed")
  end
end

function GM_Command:PlayerEnd(IsWin)
  IsWin = tonumber(IsWin)
  IsWin = 1 == IsWin and true or false
  if IsStandAlone(self:GetGameInstance()) then
    local avatar = self:GetClientAvatar()
    if avatar then
      avatar:ExitBattle(IsWin)
    end
  elseif IsWin then
    self:DedicatedServerCommand("PlayerWin")
  else
    self:DedicatedServerCommand("PlayerFailed")
  end
end

function GM_Command:DungeonObjectFinish(IsWin)
  IsWin = tonumber(IsWin)
  IsWin = 1 == IsWin and true or false
  local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
  GameMode:NotifyServerGameEnd(IsWin, "GMFinish")
end

function GM_Command:SetInvincible(Eid)
  local GameInstance = self:GetGameInstance()
  local PlayerCharacter = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  local Monster = Battle(PlayerCharacter):GetEntity(tonumber(Eid))
  Monster:SetInvincible(true, "GM")
end

function GM_Command:GetDrop(DropId, Count)
  DropId = tonumber(DropId)
  Count = tonumber(Count)
  local GameInstance = self:GetGameInstance()
  local ScenceManager = GameInstance:GetSceneManager()
  local GameMode = UE4.UGameplayStatics.GetGameMode(GameInstance)
  local DropInfo = DataMgr.Drop[DropId]
  local PlayerCharacter = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  local Rotation = PlayerCharacter:K2_GetActorRotation()
  local SpawnLocation = PlayerCharacter:K2_GetActorLocation() + FVector(400, 0, 0)
  if not DropInfo or Count <= 0 then
    print(_G.LogTag, "ZJT_ DropInfo Battle DropCount ", not DropInfo, not ScenceManager:IsDungeonScene(), Count)
    return
  end
  local Avatar = self:GetClientAvatar()
  if Avatar and not Avatar:IsInDungeon() and not Avatar:CheckCurrentSubRegion() then
    print(_G.LogTag, "ZJT_ Avatar not Avatar:IsInDungeon() ", Avatar, Avatar:IsInDungeon())
    return
  end
  local Transform = UE4.UKismetMathLibrary.MakeTransform(SpawnLocation, Rotation, UE4.FVector(1, 1, 1))
  local RewardBox = require("BluePrints.Client.CustomTypes.SimpleRewardBox")
  local Drops = {}
  local DropCountTable = {}
  local NormalTag = RewardBox:GetTag("Normal")
  DropCountTable[tostring(NormalTag)] = Count
  Drops[DropId] = DropCountTable
  self.Player = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  if IsStandAlone(self.Player) then
    GameMode:HandleRewardDrop(Drops, CommonConst.RewardReason.REASON_GM_SPAWN, Transform, {}, nil)
  elseif IsClient(self.Player) then
    self.Player.RPCComponent:GMServerGetDrop(DropId, Count)
  end
end

function GM_Command:PerMonsterDebug(bShow)
  local bHide = false
  if "0" == bShow then
    bHide = true
  end
  local Entities = Battle(self.Player):GetAllEntities()
  local CompArray
  for eid, ent in pairs(Entities) do
    if ent and ent.IsMonster and ent:IsMonster() then
      CompArray = ent:K2_GetComponentsByClass(UCharDebugWidgetComponent:StaticClass())
      for i = 1, CompArray:Length() do
        CompArray[i]:SetHiddenInGame(bHide)
      end
    end
  end
  CompArray = self.Player:K2_GetComponentsByClass(UCharDebugWidgetComponent:StaticClass())
  for i = 1, CompArray:Length() do
    CompArray[i]:SetHiddenInGame(bHide)
  end
end

function GM_Command:ShowOrHideMonsterGuideIcon(isShow)
  local isShow = tonumber(isShow) or 0
  isShow = 0 ~= isShow
  local UnitLabels = TArray(FUnitLabel)
  local label = FUnitLabel()
  label.UnitId = 0
  label.UnitType = "Monster"
  UnitLabels:Add(label)
  local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
  if not GameMode then
    return
  end
  local GameInstance = UE4.UGameplayStatics.GetGameInstance(self.Player)
  if not GameInstance then
    return
  end
  local UIManager = GameInstance:GetGameUIManager()
  local ResourceMgr = GameInstance:GetSceneManager()
  if nil == UIManager then
    return
  end
  
  local function ShowOrHide(isShow)
    ResourceMgr.IsSceneGuideShow = isShow
    local num = isShow and 1.0 or 0.0
    for k, v in pairs(ResourceMgr.CurSceneGuideEids) do
      local GuideIcon = UIManager:GetUIObj(k)
      if nil ~= GuideIcon then
        GuideIcon:SetRenderOpacity(num)
      end
    end
  end
  
  if isShow then
    GameMode:ShowGuideIcon(UnitLabels)
  end
  ShowOrHide(isShow)
end

function GM_Command:ScanLevel()
  local Level_shortname = UE4.URuntimeCommonFunctionLibrary.GetLevelLoadJsonName(self.Player)
  
  local function JsonLoads(shortname)
    local pro_path = UE4.UKismetSystemLibrary.GetProjectContentDirectory()
    local path = pro_path .. "Script/Datas/Houdini_data/" .. shortname .. ".json"
    local info = UE4.URuntimeCommonFunctionLibrary.LoadFile(path)
    local json = require("rapidjson")
    local res = json.decode(info)
    return res
  end
  
  local level_ids = self.Player.CurrentLevelId
  local LevelInfo = string.format("当前玩家进的拼接关卡: %s", Level_shortname)
  local LevelData = JsonLoads(Level_shortname)
  for _, point in pairs(LevelData.points) do
    for i = 1, level_ids:Length() do
      local cur_id = level_ids:Get(i)
      if tostring(point.id) == cur_id then
        local cur_artLevel = point.art_path
        if "" == cur_artLevel then
          cur_artLevel = string.gsub(point.struct, "Data_Design", "Data_Art", 1)
        end
        LevelInfo = LevelInfo .. string.format("，所在的美术关卡是: %s， 关卡id是： %s", cur_artLevel, cur_id)
      end
    end
  end
  return LevelInfo
end

function GM_Command:DebugAchvUI(AchvId)
  local UIManager = self:GetGameInstance():GetGameUIManager()
  AchvId = tonumber(AchvId)
  if not AchvId then
    print(LogTag, "必要参数缺失~")
    return
  end
  local Achv = DataMgr.Achievement[AchvId]
  if not Achv or not Achv.TargetProgress then
    return
  end
  local CurrentCount = Achv.TargetProgress
  local index = 1
  if Achv.TargetProgressRenew then
    index = #Achv.TargetProgressRenew + 1
  end
  local UI = UIManager:GetUIObjAsync("AchievementPanel", function(UIObj)
    if UIObj then
      UIObj:AddQuene(AchvId, CurrentCount, Achv.TargetProgress, index)
    end
  end)
  if not UI and not UIManager:GetUIObjIsAsyncLoading("AchievementPanel") then
    if Achv.CompletionValue then
      CurrentCount = Achv.CompletionValue
    end
    UI = UIManager:LoadUIAsync("AchievementPanel", function()
    end, AchvId, CurrentCount, Achv.TargetProgress, index)
  end
end

function GM_Command:EnableJetRush(IsJet, LimitYaw, LimiPitch)
  local IsJet = tonumber(IsJet)
  if not IsJet then
    return
  end
  LimitYaw = tonumber(LimitYaw) or 100
  LimiPitch = tonumber(LimiPitch) or 100
  local Player = self.Player
  if 1 == IsJet then
    Player:StartJetRush(LimitYaw, LimiPitch)
  else
    Player:EndJetRush()
  end
end

function GM_Command:EnableAutoAttack(TargetFilterKey, ExtraEffectId)
  local Player = self.Player or UE4.UGameplayStatics.GetPlayerCharacter(self:GetGameInstance(), 0)
  if not IsValid(Player) then
    ScreenPrint("EnableAutoAttack Error: Player not found")
    return
  end
  if not Player.SetAutoAttackEnabled then
    ScreenPrint("EnableAutoAttack Error: AutoCombatInputComponent missing")
    return
  end
  if TargetFilterKey and "" ~= TargetFilterKey or nil ~= ExtraEffectId then
    ScreenPrint("EnableAutoAttack Warning: TargetFilter params are ignored in current version")
  end
  Player:SetAutoAttackEnabled(true)
  ScreenPrint("EnableAutoAttack Success")
end

function GM_Command:DisableAutoAttackOrShoot()
  local Player = self.Player or UE4.UGameplayStatics.GetPlayerCharacter(self:GetGameInstance(), 0)
  if not IsValid(Player) then
    ScreenPrint("DisableAutoAttackOrShoot Error: Player not found")
    return
  end
  if not Player.SetAutoAttackEnabled or not Player.SetAutoShootEnabled then
    ScreenPrint("DisableAutoAttackOrShoot Error: AutoCombatInputComponent missing")
    return
  end
  Player:SetAutoAttackEnabled(false)
  Player:SetAutoShootEnabled(false)
  ScreenPrint("DisableAutoAttackOrShoot Success")
end

function GM_Command:EnableAutoShoot()
  local Player = self.Player or UE4.UGameplayStatics.GetPlayerCharacter(self:GetGameInstance(), 0)
  if not IsValid(Player) then
    ScreenPrint("EnableAutoShoot Error: Player not found")
    return
  end
  if not Player.SetAutoShootEnabled then
    ScreenPrint("EnableAutoShoot Error: AutoCombatInputComponent missing")
    return
  end
  Player:SetAutoShootEnabled(true)
  ScreenPrint("EnableAutoShoot Success")
end

function GM_Command:EnableBuffMesh(bOn)
  local bOn = tonumber(bOn)
  if not bOn then
    return
  end
  local Player = self.Player
  if 1 == bOn then
    Player:EnableRimLightModel(true)
  else
    Player:EnableRimLightModel(false)
  end
end

function GM_Command:EnableJetJump(IsJet)
  local IsJet = tonumber(IsJet)
  if not IsJet then
    return
  end
  local Player = self.Player
  if 1 == IsJet then
    Player.bJetJump = true
  else
    Player.bJetJump = false
  end
end

function GM_Command:EnableSplineMove(IsMove, CanReverse, ShouldReachTargetPoint)
  local IsMove = tonumber(IsMove)
  if not IsMove then
    return
  end
  local bCanReverse = tonumber(CanReverse) or 0
  local bShouldReachTargetPoint = tonumber(ShouldReachTargetPoint) or 0
  local CanMoveReverse = 1 == bCanReverse
  local CanReachTargetPoint = 1 == bShouldReachTargetPoint
  local Player = self.Player
  local Splines = UE4.UGameplayStatics.GetAllActorsOfClass(Player, ACinemaMoveSpline:StaticClass())
  if 0 == Splines:Length() then
    print(_G.LogTag, "没有找到CinemaMoveSpline")
    return
  end
  local Spline = Splines[1]
  Player:SetWalkType(2)
  Player:SetPlayerMaxMovingSpeed(0.16)
  if 1 == IsMove then
    Player:StartMoveAlongSpline(Spline.SplineComponent, Spline.SplineComponent:K2_GetComponentLocation(), CanMoveReverse, CanReachTargetPoint)
  else
    Player:EndMoveAlongSpline()
  end
end

function GM_Command:StartSlideFromPoint(StartPointName)
  if not (IsValid(self.Player) and StartPointName) or "" == StartPointName then
    DebugPrint("StartSlideFromPoint 参数无效，用法：gm StartSlideFromPoint <StartPointName>")
    return false
  end
  local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
  if not IsValid(GameMode) or not GameMode.StartSlideFromPoint then
    DebugPrint("StartSlideFromPoint GameMode 接口无效")
    return false
  end
  local IsSuccess = GameMode:StartSlideFromPoint(StartPointName)
  DebugPrint("StartSlideFromPoint", StartPointName, IsSuccess)
  return true == IsSuccess
end

function GM_Command:EnableSplatoonMove(IsMove)
  local IsMove = tonumber(IsMove)
  if not IsMove then
    return
  end
  local Player = self.Player
  if 1 == IsMove then
    Player:StartSplatoonMove()
  else
    Player:EndSplatoonMove()
  end
end

function GM_Command:SpeedUp(Rate)
  Rate = tonumber(Rate)
  if not Rate then
    return
  end
  if not self.Player.CurrentSpeedRate then
    self.Player.CurrentSpeedRate = 1
  end
  local MaxSpeed = DataMgr.PlayerRotationRates.NormalWalkSpeed.ParamentValue[1]
  local MaxCrouch = DataMgr.PlayerRotationRates.CrouchWalkSpeed.ParamentValue[1]
  self.Player.PlayerSlideAtttirbute.NormalWalkSpeed = MaxSpeed * Rate
  self.Player.PlayerSlideAtttirbute.CrouchWalkSpeed = MaxCrouch * Rate
  local Movementcomp = self.Player:GetMovementComponent()
  local CurrentMaxFlySpeed = Movementcomp.MaxFlySpeed / self.Player.CurrentSpeedRate
  Movementcomp.MaxFlySpeed = CurrentMaxFlySpeed * Rate
  self.Player.CurrentSpeedRate = Rate
end

function GM_Command:SetWalk(IsWalk, WalkType)
  local _IsWalk = tonumber(IsWalk)
  local _WalkType = tonumber(WalkType)
  if not _IsWalk then
    return
  end
  local Player = self.Player
  if not Player.PlayerAnimInstance then
    return
  end
  if 1 == _IsWalk then
    Player.PlayerAnimInstance.IsWalking = true
  else
    Player.PlayerAnimInstance.IsWalking = false
  end
  Player.PlayerAnimInstance.WalkType = _WalkType or 0
end

function GM_Command:ChangeSpeed(Rate)
  Rate = tonumber(Rate)
  if not Rate then
    return
  end
  self.Player:SetPlayerMaxMovingSpeed(Rate)
end

function GM_Command:ShowPreloadFX()
  local FXPreloadGameInstanceSubsystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self.Player, UFXPreloadGameInstanceSubsystem)
  if not FXPreloadGameInstanceSubsystem then
    return
  end
  local Msg = [[

CommonNiagara:
]]
  local CommonNiagaras = FXPreloadGameInstanceSubsystem.CommonNiagaraSystems:ToArray()
  for i = 1, CommonNiagaras:Length() do
    Msg = Msg .. UKismetSystemLibrary.GetObjectName(CommonNiagaras:GetRef(i)) .. ","
  end
  Msg = Msg .. [[

PlayerNiagara
]]
  local CharacterNiagaras = FXPreloadGameInstanceSubsystem.CharacterNiagaraSystems:ToArray()
  for i = 1, CharacterNiagaras:Length() do
    Msg = Msg .. UKismetSystemLibrary.GetObjectName(CharacterNiagaras:GetRef(i)) .. ","
  end
  DebugPrint(Msg)
end

function GM_Command:GetSceneSoundPause(SoundType)
  print(_G.LogTag, "GetSceneSoundPause 的输出值是", SoundType, AudioManager(self.Player):GetSceneSoundPause(tonumber(SoundType)))
end

function GM_Command:EnterDungeon(DungeonId, SquadId)
  DungeonId = tonumber(DungeonId)
  SquadId = tonumber(SquadId)
  if not DungeonId then
    return
  end
  local avatar = self:GetClientAvatar()
  if avatar then
    avatar:EnterDungeon(DungeonId, nil, function(retCode)
      if 0 == retCode then
        return
      end
      UIManager(self):ShowUITip("CommonToastMain", DataMgr.ErrorCode[retCode].ErrorCodeContent)
    end, nil, SquadId)
  end
end

function GM_Command:EnterIronSurvivalDungeon(DungeonId, IronTicket)
  DungeonId = tonumber(DungeonId)
  IronTicket = tonumber(IronTicket)
  if not DungeonId or not IronTicket then
    return
  end
  local avatar = self:GetClientAvatar()
  if avatar then
    avatar:EnterDungeon(DungeonId, nil, function(retCode)
      if 0 == retCode then
        return
      end
      UIManager(self):ShowUITip("CommonToastMain", DataMgr.ErrorCode[retCode].ErrorCodeContent)
    end, nil, nil, {IronTicketId = IronTicket})
  end
end

function GM_Command:EnterEventDungeon(DungeonId, EventId, ...)
  DungeonId = tonumber(DungeonId)
  EventId = tonumber(EventId)
  if not DungeonId or not EventId then
    return
  end
  local DungeonInfo = DataMgr.Dungeon[DungeonId]
  if not DungeonInfo then
    return
  end
  local avatar = self:GetClientAvatar()
  if not avatar then
    return
  end
  local t = {
    ...
  }
  local k, v
  local CustomParams = {}
  for i = 1, #t do
    if 1 == i % 2 then
      k = t[i]
    else
      v = t[i]
      v = tonumber(v) or v
      CustomParams[k] = v
    end
  end
  avatar:EnterEventDungeon(nil, DungeonId, nil, EventId, CustomParams)
end

function GM_Command:EnterPaotai(DungeonId, PaotaiId)
  DungeonId = tonumber(DungeonId)
  PaotaiId = tonumber(PaotaiId)
  if not DungeonId or not PaotaiId then
    return
  end
  local avatar = self:GetClientAvatar()
  if avatar then
    avatar:EnterDungeon(DungeonId, nil, nil, nil, nil, {PaotaiId = PaotaiId})
  end
end

function GM_Command:EnterLocalDungeon(DungeonId)
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "sgm EnterLocalDungeon " .. DungeonId)
end

function GM_Command:EnterNewDS(DungeonId, DSVersion)
  DSVersion = DSVersion or ""
  if not DungeonId then
    return
  end
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "sgm EnterMultiDungeon " .. DungeonId .. " " .. DSVersion)
end

function GM_Command:TestEnterDS(Ip, Port)
  Ip = Ip or "127.0.0.1"
  Port = Port or 17777
  local PlayerController = UE4.UGameplayStatics.GetPlayerController(self.GameInstance, 0)
  PlayerController:ClientTravel(Ip .. ":" .. tostring(Port) .. "?TestRegion", false, false)
end

function GM_Command:DSLog()
  local avatar = self:GetClientAvatar()
  if avatar then
    avatar:GetDSLogPath()
  end
end

function GM_Command:SetNickname(nickname)
  local nickname_arg = tostring(nickname)
  local avatar = self:GetClientAvatar()
  if avatar then
    avatar:SetAvatarNickname(nickname_arg)
  end
end

function GM_Command:SetSex(name, newSex, exsex)
  local newSex_str = tostring(newSex)
  local avatar = self:GetClientAvatar()
  if avatar then
    avatar:AvatarCreateRole(name, tonumber(newSex), function()
      DebugPrint("AvatarCreateRole Callback")
      AudioManager(self):SetVoiceGender()
    end)
    avatar:SetWeitaInfo(name, tonumber(exsex), function()
      DebugPrint("SetWeitaInfo Callback")
      AudioManager(self):SetVoiceGender()
    end)
  end
end

function GM_Command:SetBGMVolume(Volume)
  local bus_name = "bus:/bgm"
  local bus = UE4.UFMODBlueprintStatics.FindAssetByName(bus_name)
  UE4.UFMODBlueprintStatics.BusSetVolume(bus:Cast(UE4.UFMODBus), tonumber(Volume))
end

function GM_Command:SetAudioListenerOpenDebug(bOpen)
  if self.Player and self.Player.AudioListener then
    if "true" == bOpen then
      self.Player.AudioListener.OpenDebug = true
    elseif "false" == bOpen then
      self.Player.AudioListener.OpenDebug = false
    end
  end
end

function GM_Command:SetEMPreviewMute(bMute)
  if "true" == bMute then
    AudioManager(self.Player):SetCinePreviewSoundMute(true)
  elseif "false" == bMute then
    AudioManager(self.Player):SetCinePreviewSoundMute(false)
  end
end

function GM_Command:StartSpecialQuest(SpecialQuestId)
  assert(SpecialQuestId, "一定要传入参数:SpecialQuestId")
  SpecialQuestId = tonumber(SpecialQuestId)
  local ClientEventUtils = require("BluePrints.Common.ClientEvent.ClientEventUtils")
  ClientEventUtils:StartSpecialQuestEvent(SpecialQuestId)
end

function GM_Command:SuccessSpecialQuest()
  local ClientEventUtils = require("BluePrints.Common.ClientEvent.ClientEventUtils")
  local CurrentEvent = ClientEventUtils:GetCurrentEvent()
  assert(CurrentEvent, "客户端不存在特殊任务")
  assert(CurrentEvent.Type == "SpecialQuest", "客户端不存在特殊任务")
  CurrentEvent:TryFinishEvent(true)
end

function GM_Command:FailerSpecialQuest()
  local ClientEventUtils = require("BluePrints.Common.ClientEvent.ClientEventUtils")
  local CurrentEvent = ClientEventUtils:GetCurrentEvent()
  assert(CurrentEvent, "客户端不存在特殊任务")
  assert(CurrentEvent.Type == "SpecialQuest", "客户端不存在特殊任务")
  CurrentEvent:TryFinishEvent(false)
end

function GM_Command:ChangeToMaster()
  if self.Player then
    self.Player:ChangeToMaster(true)
  end
end

function GM_Command:ChangeBackToHero()
  if self.Player then
    self.Player:ChangeBackToHero()
  end
end

function GM_Command:ChangeSkinModel(SkinId)
  SkinId = SkinId or 0
  SkinId = tonumber(SkinId)
  if self.Player then
    self.Player:ChangeSkinModel(SkinId)
    self.Player:SetCharDefaultPart()
    local CharacterFashion = self.Player.CharacterFashion
    CharacterFashion.AppearanceSuitInfo.SkinId = SkinId
    CharacterFashion.AppearanceSuitInfo.SkinLevel = CharacterFashion.AppearanceSuitInfo.SkinLevel or 1
    if CharacterFashion then
      self.Player:InitAppearanceSuit(CharacterFashion.AppearanceSuitInfo)
    end
  end
end

function GM_Command:ChangeCharAcc(AccessoryId, AccessoryType)
  AccessoryId = tonumber(AccessoryId)
  if self.Player.CharacterFashion then
    if not AccessoryType then
      local Data = DataMgr.CharAccessory[AccessoryId]
      AccessoryType = Data and Data.AccessoryType
    end
    self.Player.CharacterFashion:ChangeAccessory(AccessoryId, AccessoryType)
  end
end

function GM_Command:ChangeWeaponAcc(AccessoryId, AccessoryType)
  local Data = DataMgr.WeaponAccessory[AccessoryId]
  AccessoryType = AccessoryType or Data and Data.StanceFXType
  AccessoryId = tonumber(AccessoryId)
  if self.Player.UsingWeapon then
    self.Player.UsingWeapon:ChangeAccessory(AccessoryId, AccessoryType)
  elseif self.Player.MeleeWeapon then
    self.Player.MeleeWeapon:ChangeAccessory(AccessoryId, AccessoryType)
  elseif self.Player.RangedWeapon then
    self.Player.RangedWeapon:ChangeAccessory(AccessoryId, AccessoryType)
  end
end

function GM_Command:ActiveExploreStaticCreator()
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  for Id, ExploreGroup in pairs(GameState.ExploreGroupMap) do
    print(_G.LogTag, "LXZ ActiveExploreStaticCreator", Id)
    ExploreGroup:ActiveExploreGroupGM()
  end
end

function GM_Command:PrintRegionTypeData(QuestRegionDatas, Type)
  PrintTable({Type = QuestRegionDatas}, 10)
end

function GM_Command:InitGameMode(DungeonId)
  local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
  if not GameMode then
    return
  end
  GameMode:GMInitGameModeInfo(tonumber(DungeonId))
end

function GM_Command:TestRealtimeContentValidate(ChatContent)
  HeroUSDKSubsystem():RequestRealTimeContentValidate(ChatContent, {
    self,
    function(self, ResponseData)
      DebugPrint("TestRealtimeContentValidateResponse", ResponseData.Code, ResponseData.Msg, ResponseData.Data)
    end
  }, {
    self,
    function(self)
      DebugPrint("TestRealtimeContentValidateResponseFail")
    end
  })
end

function GM_Command:TestUploadChat(...)
  local ChatContents = {
    ...
  }
  HeroUSDKSubsystem():RequestUploadChatData_Lua(ChatContents, self, function(self, ResponseData)
    DebugPrint("TestUploadChatResponse", ResponseData.Code, ResponseData.Msg, ResponseData.Data)
  end)
end

function GM_Command:TestUploadReport()
  local ReportData = {
    {
      FromServerId = 1,
      FromRoleId = 2,
      FromRoleName = "TestName",
      Text = "TestText",
      Remark = "TestRemark",
      Reason = "TestReason"
    }
  }
  HeroUSDKSubsystem():RequestUploadReportData_Lua(ReportData, self, function(self, ResponseData)
    DebugPrint("TestUploadReportResponse", ResponseData.Code, ResponseData.Msg, ResponseData.Data)
  end)
end

function GM_Command:TestUploadBanLog()
  local LogData = {
    {
      BanType = 1,
      BanReason = "Reason1",
      BanBeginTime = 1,
      BanEndTime = 2
    },
    {
      BanType = 2,
      BanReason = "Reason2",
      BanBeginTime = 1,
      BanEndTime = 2
    }
  }
  HeroUSDKSubsystem():RequestUploadBanLog_Lua(LogData, self, function(self, ResponseData)
    DebugPrint("TestUploadBanLogResponse", ResponseData.Code, ResponseData.Msg, ResponseData.Data)
  end)
end

function GM_Command:UnLoadChangeUI()
  local GameInstance = self:GetGameInstance()
  GameInstance:CloseLoadingUI()
end

function GM_Command:PrintQuestData()
  local Avatar = GWorld:GetAvatar()
  for QuestId, QuestData in pairs(Avatar.QuestUpdateDatas) do
    print(_G.LogTag, "ZJT_ 打印之前待提交任务数据缓存 PrintQuestData QuestId ", QuestId)
    for WorldRegionEid, RegionBaseData in pairs(QuestData) do
      print(_G.LogTag, "ZJT_ PrintQuestData QuestData eid ", WorldRegionEid, RegionBaseData.Eid, RegionBaseData.QuestId, RegionBaseData.Id, RegionBaseData.SubRegionId, RegionBaseData.LevelName, RegionBaseData.CreatorId)
    end
  end
end

function GM_Command:PrintSignBoardTalk()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    DebugPrint("[SignBoardTalk] PrintSignBoardTalk: Avatar nil")
    return
  end
  local IndividualLimit = DataMgr.GlobalConstant.IndividualLongIdleTalkTimes.ConstantValue
  local TotalLimit = DataMgr.GlobalConstant.LongIdleTalkTimes.ConstantValue
  DebugPrint("[SignBoardTalk] === SignBoard Talk Limit Dump ===")
  DebugPrint("[SignBoardTalk] [Config] IndividualLongIdleTalkTimes(单NPC上限) =", IndividualLimit, "LongIdleTalkTimes(总上限) =", TotalLimit)
  DebugPrint("[SignBoardTalk] [Total] TotalSignBoardNpcDailyTalkCount =", Avatar.TotalSignBoardNpcDailyTalkCount, "/", TotalLimit)
  if not Avatar.SignBoardNpc then
    DebugPrint("[SignBoardTalk] Avatar.SignBoardNpc nil, skip per-NPC dump")
    return
  end
  for Pos, NpcId in pairs(Avatar.SignBoardNpc) do
    local NpcInfo = DataMgr.Npc[NpcId]
    local CharId = NpcInfo and NpcInfo.CharId
    local CommonChar = CharId and Avatar.CommonChars and Avatar.CommonChars[CharId]
    local Count = CommonChar and CommonChar.DailySignBoardNpcTalkCount or 0
    DebugPrint("[SignBoardTalk] [NPC] Pos =", Pos, "NpcId =", NpcId, "CharId =", CharId, "DailyCount =", Count, "/", IndividualLimit)
  end
end

function GM_Command:DisableSignBoardTalkLimit()
  local GMVariable = require("BluePrints.UI.GMInterface.GMVariable")
  GMVariable.DisableSignBoardTalkLimit = not GMVariable.DisableSignBoardTalkLimit
  DebugPrint("[SignBoardTalk] DisableSignBoardTalkLimit = " .. tostring(GMVariable.DisableSignBoardTalkLimit))
end

function GM_Command:PlayGossipTalk(NpcGossipId)
  local NpcGossipIdText = NpcGossipId
  NpcGossipId = tonumber(NpcGossipId)
  if not NpcGossipId then
    return "NpcGossipId 非法:" .. tostring(NpcGossipIdText)
  end
  local SignBoardBubbleTalkModel = require("BluePrints.UI.WBP.SignBoardBubble.SignBoardBubbleTalkModel")
  local TalkTriggerId = SignBoardBubbleTalkModel:GetTalkTriggerId(NpcGossipId)
  if not TalkTriggerId then
    return string.format("NpcGossipTrigger[%d] 不存在或未配置 RelatedTalks", NpcGossipId)
  end
  local TalkAsyncAction = UE4.UPlayTalkAsyncAction.PlayTalk(GWorld.GameInstance, TalkTriggerId, nil)
  if not IsValid(TalkAsyncAction) then
    return "播放失败：TalkSubsystem 无效"
  end
  local RelatedNPCIds = TArray(0)
  local NpcIdText = {}
  for _, NpcId in pairs(SignBoardBubbleTalkModel:GetNpcCombination(NpcGossipId) or {}) do
    RelatedNPCIds:Add(NpcId)
    table.insert(NpcIdText, NpcId)
  end
  TalkAsyncAction.RelatedNPCIds = RelatedNPCIds
  TalkAsyncAction:Activate()
  return string.format("PlayGossipTalk: NpcGossipId=%d RelatedTalks=%d NpcCombination=%s", NpcGossipId, TalkTriggerId, table.concat(NpcIdText, ","))
end

function GM_Command:RequireAndEnterDS(DungeonId, Reason)
  local Avatar = GWorld:GetAvatar()
  
  local function callback(ret)
    if ErrorCode:Check(ret) then
      Avatar:ConnectAndEnterDS()
    end
  end
  
  Avatar:RequireDS(tonumber(DungeonId), Reason, callback)
end

function GM_Command:LoadSmallObjects()
  URuntimeCommonFunctionLibrary.LoadStreamingLevel(self.Player)
end

function GM_Command:ExitDS()
  local Avatar = GWorld:GetAvatar()
  Avatar:ExitDS()
end

function GM_Command:EnterLocalDS()
  local Avatar = GWorld:GetAvatar()
  self:GetGameInstance():ConnectDedicatedServer_Lua("127.0.0.1", 17777, Avatar.Account, Avatar.Eid)
end

function GM_Command:StartBlueProduct(DraftId)
  local Avatar = GWorld:GetAvatar()
  Avatar:StartProduct(DraftId)
end

function GM_Command:CompleteBlueProduct(DraftId)
  local Avatar = GWorld:GetAvatar()
  Avatar:CompleteProduct(DraftId)
end

function GM_Command:AccelerateBlueProduct(DraftId)
  local Avatar = GWorld:GetAvatar()
  Avatar:AccelerateProduct(DraftId)
end

function GM_Command:KickPlayer(AvatarEid)
  local Avatar = GWorld:GetAvatar()
  Avatar:KickPlayer(AvatarEid)
end

function GM_Command:KickSelf(Reason)
  GM_Command:DedicatedServerCommand("KickSelf", Reason)
end

function GM_Command:ShowClientTime()
  local TimeUtils = require("Utils.TimeUtils")
  DebugPrint("Current Time is", TimeUtils.TimeToStr())
end

function GM_Command:ShowServerTime()
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar:GetServerTime()
  end
end

function GM_Command:ShowRaidSeasonInfo()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  print("=========== RaidSeasonInfo ===========")
  local CurrentRaidSeasonId = Avatar.CurrentRaidSeasonId
  local RaidSeasons = Avatar.RaidSeasons[CurrentRaidSeasonId]
  print("CurrentRaidSeasonId =", CurrentRaidSeasonId)
  if not RaidSeasons then
    print("RaidSeasons is nil")
    return
  end
  print("RaidSeasonId =", RaidSeasons.RaidSeasonId)
  print("MaxPreRaidScore =", RaidSeasons.MaxPreRaidScore)
  print("MaxRaidScore =", RaidSeasons.MaxRaidScore)
  print("PreRaidGroupId =", RaidSeasons.PreRaidGroupId)
  print("RaidGroupId =", RaidSeasons.RaidGroupId)
  print("PreRaidRewardGot =", RaidSeasons.PreRaidRewardGot)
  print("BanState =", RaidSeasons.BanState)
  print("FinalRank =", RaidSeasons.FinalRank)
  print("PreRaidFloor =", RaidSeasons.PreRaidFloor)
  print("PreRaidFloorPassTime =", RaidSeasons.PreRaidFloorPassTime)
  print("PreRaidUnlockFloor =", RaidSeasons.PreRaidUnlockFloor)
  print("RaidFloor =", RaidSeasons.RaidFloor)
  print("RaidFloorPassTime =", RaidSeasons.RaidFloorPassTime)
  print("RaidUnlockFloor =", RaidSeasons.RaidUnlockFloor)
  print("RaidRankRewardGot =", RaidSeasons.RaidRankRewardGot)
  print("EventId =", RaidSeasons.EventId)
  print("PreRaidRank =", RaidSeasons.PreRaidRank)
  print("PreRaidTime =", RaidSeasons.PreRaidTime)
  print("RaidTime =", RaidSeasons.RaidTime)
  print("RaidRankCount =", RaidSeasons.RaidRankCount)
  print("=====================================")
end

function GM_Command:EnterRaidFloor(arg)
  local FloorId = tonumber(arg)
  local Avatar = GWorld:GetAvatar()
  local RaidFloorInfo = DataMgr.RaidFloor[FloorId]
  local RaidSeasonInfo = DataMgr.RaidSeason[RaidFloorInfo.RaidSeason]
  Avatar:EnterEventDungeon(nil, RaidFloorInfo.DungeonId, nil, RaidSeasonInfo.EventId, {FloorId = FloorId})
end

function GM_Command:EnterRiftFloor(arg)
  local FloorId = tonumber(arg)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    DebugPrint("GM_Command:EnterRiftFloor Avatar is nil")
    return
  end
  if not FloorId or not DataMgr.RiftFloor[FloorId] then
    DebugPrint("GM_Command:EnterRiftFloor invalid FloorId:", tostring(arg))
    return
  end
  Avatar:EnterRiftDungeon(FloorId, function(Ret)
    if not ErrorCode:Check(Ret) then
      DebugPrint("GM_Command:EnterRiftFloor failed. FloorId:", FloorId, "Ret:", Ret, ErrorCode:Name(Ret))
    end
  end)
end

function GM_Command:StartBattle()
  local MyPlayerController = UE4.UGameplayStatics.GetPlayerController(self:GetGameInstance(), 0)
  MyPlayerController:StartBattle()
end

function GM_Command:TestDrawGacha(GachaId, Counts)
  local Avatar = GWorld:GetAvatar()
  Avatar:DrawGacha(tonumber(GachaId), tonumber(Counts))
end

function GM_Command:TestDrawSkinGacha(GachaId, Counts)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  Avatar:DrawSkinGacha(tonumber(GachaId), tonumber(Counts))
end

function GM_Command:ShowGachaParams()
  local Avatar = GWorld:GetAvatar()
  
  local function cb(params)
    PrintTable(params, 3)
  end
  
  Avatar:CallServer("GMGachaParams", cb)
end

function GM_Command:GachaSelfSelect(GachaId, ItemId)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  Avatar:SetGachaSelfSelect(nil, tonumber(GachaId), tonumber(ItemId))
end

function GM_Command:FinishSystemGuide(SystemGuideId)
  local Avatar = GWorld:GetAvatar()
  Avatar:FinishSystemGuide(tonumber(SystemGuideId))
end

function GM_Command:PurchaseShopItem(ShopItemId, Count)
  local Avatar = GWorld:GetAvatar()
  Avatar:PurchaseShopItem(tonumber(ShopItemId), tonumber(Count))
end

function GM_Command:ShowPurchaseShopUI()
  local UIManger = GWorld:GetGameInstance():GetGameUIManager()
  UIManger:LoadUI(UIConst.SHOPMAIN, "ShopMain", UIConst.ZORDER_FOR_DESKTOP_TEMP)
end

function GM_Command:PlayAllNiagaraArround()
  URuntimeCommonFunctionLibrary.PlayAllNiagaraArround(self:GetGameInstance())
end

function GM_Command:EnemyVisionDebug()
  local SelectedActors = UGameplayStatics.GetAllActorsOfClass(self.Player, AMonsterCharacter:StaticClass()):ToTable()
  for _, Actor in ipairs(SelectedActors) do
    local Comp = Actor:GetComponentByClass(UCharDebugWidgetComponent:StaticClass())
    if Comp then
      Comp.bEnemyVisionDebug = not Comp.bEnemyVisionDebug
    end
  end
end

function GM_Command:TargetLocDebug()
  local SelectedActors = UGameplayStatics.GetAllActorsOfClass(self.Player, AMonsterCharacter:StaticClass()):ToTable()
  for _, Actor in ipairs(SelectedActors) do
    local Comp = Actor:GetComponentByClass(UCharDebugWidgetComponent:StaticClass())
    if Comp then
      Comp.bTargetLocDebug = not Comp.bTargetLocDebug
    end
  end
end

function GM_Command:ConnectServer()
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar:TestConnectLS()
  end
end

function GM_Command:ListenServer(DungeonId)
  print(_G.LogTag, "ListenServer", DungeonId)
  WorldTravelSubsystem():ChangeDungeonByDungeonId(DungeonId, CommonConst.DungeonNetMode.ListenServer)
end

function GM_Command:NetMode()
  local Mode = self:GetGameInstance():GetNetMode()
  if 0 == Mode then
    print(_G.LogTag, "Current NetMode StandAlone")
  elseif 1 == Mode then
    print(_G.LogTag, "Current NetMode DedicatedServer")
  elseif 2 == Mode then
    print(_G.LogTag, "Current NetMode ListenServer")
  elseif 3 == Mode then
    print(_G.LogTag, "Current NetMode Client")
  else
    print(_G.LogTag, "Unknown Current NetMode", Mode)
  end
end

function GM_Command:Reconnect()
  local NetworkManager = self:GetGameInstance():GetNetworkManager()
  NetworkManager:TestReconnect()
end

function GM_Command:TestNetworkFailure(FailureType)
  self:GetGameInstance():HandleNetworkError(tonumber(FailureType), false)
end

function GM_Command:TestCrash()
  local Controller = UE.UGameplayStatics.GetPlayerController(self:GetGameInstance(), 0)
  Controller:TestCrash()
end

function GM_Command:ForbidEntityMessage(flag)
  GWorld:ForbidEntityMessage(flag)
end

function GM_Command:DestroyAllMonster()
  local AllActors = TArray(AActor)
  UE4.UGameplayStatics.GetAllActorsOfClass(self.Player, AMonsterCharacter, AllActors)
  for i = 1, AllActors:Length() do
    local Monster = AllActors:Get(i)
    if Monster then
      Monster:EMActorDestroy(EDestroyReason.GM)
    end
  end
end

function GM_Command:DSVersion()
  local MiscUtils = require("Utils.MiscUtils")
  local DSVersion = MiscUtils.GetGameCofingSettings("DSVersion")
  return DSVersion
end

function GM_Command:ManualGC()
  collectgarbage("collect")
  UE4.UKismetSystemLibrary.CollectGarbage()
end

function GM_Command:SetClientTime(year, month, day, hour, minute, second)
  local TimeUtils = require("Utils.TimeUtils")
  local t = TimeUtils.DataToTimestamp(tonumber(year), tonumber(month), tonumber(day), tonumber(hour), tonumber(minute), tonumber(second))
  TimeUtils.TimeOffset = math.floor(t - os.time())
end

function GM_Command:SwitchRWS(Type, TypeId, SkinId)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  DebugPrint(string.format("SwitchRWS Type:%s, TypeId:%s, SkinId:%s", tostring(Type), tostring(TypeId), tostring(SkinId)))
  TypeId = tonumber(TypeId)
  if SkinId then
    SkinId = tonumber(SkinId)
    Type = Type .. "Skin"
  end
  
  local function RefreshPlayer()
    local AvatarInfo = AvatarUtils:GetDefaultBattleInfo(Avatar)
    local PlayerController = self.Player:GetController()
    PlayerController:SetAvatarInfo(CommonUtils.ObjId2Str(Avatar.Eid), AvatarInfo)
    self.Player:ChangeRole(nil, AvatarInfo)
  end
  
  local function ChangeRole(Id)
    function Avatar.OnSwitchCurrentChar(Ret, CharUuid)
      Avatar.logger.debug("OnSwitchCurrentChar", Ret, CharUuid)
      
      RefreshPlayer()
      EventManager:FireEvent(EventID.OnSwitchRole, Avatar.CurrentChar)
    end
    
    for CharUUid, CharData in pairs(Avatar.Chars) do
      if CharData.CharId == Id then
        if CharUUid == Avatar.CurrentChar then
          DebugPrint(string.format("当前角色已经是: %d，无需切换", Id))
          return
        end
        Avatar:SwitchCurrentChar(CharUUid)
        return
      end
    end
    DebugPrint(string.format("当前账号没有角色: %d，无法切换", Id))
  end
  
  local function ChangeWeapon(Id)
    function Avatar.OnSwitchWeapon(Ret, WeaponTag, WeaponUuid)
      Avatar.logger.debug("yc_test OnSwitchWeapon", Ret, WeaponTag, WeaponUuid)
      
      RefreshPlayer()
      EventManager:FireEvent(EventID.OnSwitchWeapon, WeaponTag, WeaponUuid)
    end
    
    for WeaponUuid, WeaponData in pairs(Avatar.Weapons) do
      if WeaponData.WeaponId == Id then
        local BattleWeaponData = DataMgr.BattleWeapon[Id]
        if CommonUtils.HasValue(BattleWeaponData.WeaponTag, CommonConst.WeaponType.MeleeWeapon) then
          if Avatar.MeleeWeapon ~= WeaponUuid then
            Avatar:SwitchWeapon(CommonConst.WeaponType.MeleeWeapon, WeaponUuid)
          else
            DebugPrint(string.format("当前近战武器已经是: %d，无需切换", Id))
          end
        elseif CommonUtils.HasValue(BattleWeaponData.WeaponTag, CommonConst.WeaponType.RangedWeapon) then
          if Avatar.RangedWeapon ~= WeaponUuid then
            Avatar:SwitchWeapon(CommonConst.WeaponType.RangedWeapon, WeaponUuid)
          else
            DebugPrint(string.format("当前远程武器已经是: %d，无需切换", Id))
          end
        end
        return
      end
    end
  end
  
  local function ChangeCharAppearanceSkin(Id, SkinId)
    Avatar.logger.debug("ChangeCharAppearanceSkin Start", SkinId)
    local AppearanceIndex = 1
    
    local function RefreshSkinCallback(Ret, CharUuid, AppearanceIndex, SkinId)
      Avatar.logger.debug("OnChangeCharAppearanceSkin", Ret)
      RefreshPlayer()
      EventManager:FireEvent(EventID.OnCharSkinChanged, Ret, CharUuid, AppearanceIndex, SkinId)
    end
    
    function Avatar:ChangeCharAppearanceSkin(CharUuid, AppearanceIndex, SkinId)
      DebugPrint("ZJT_ ChangeCharAppearanceSkin", CharUuid, AppearanceIndex, SkinId)
      self:CallServer("ChangeCharAppearanceSkin", RefreshSkinCallback, CharUuid, AppearanceIndex, SkinId)
    end
    
    for CharUuid, CharData in pairs(Avatar.Chars) do
      if CharData.CharId == Id then
        if CharUuid == Avatar.CurrentChar then
          DebugPrint(string.format("当前角色已经是: %d，无需切换", Id))
          return
        end
        Avatar:ChangeCharAppearanceSkin(CharUuid, AppearanceIndex, SkinId)
        return
      end
    end
    Avatar.logger.debug("ChangeCharAppearanceSkin End", SkinId)
  end
  
  local function ChangeWeaponAppearanceSkin(Id, SkinId)
    Avatar.logger.debug("ChangeWeaponAppearanceSkin Start", Id, SkinId)
    
    local function RefreshSkinCallback(Ret, WeaponTag, WeaponUuid, SkinId)
      Avatar.logger.debug("OnChangeWeaponAppearanceSkin", Ret)
      RefreshPlayer()
      EventManager:FireEvent(EventID.OnWeaponSkinChanged, Ret, WeaponTag, WeaponUuid, SkinId)
    end
    
    function Avatar:ChangeWeaponAppearanceSkin(WeaponUuid, SkinId)
      self.logger.debug("ZJT_ ChangeWeaponAppearanceSkin Start", CommonUtils.ObjId2Str(WeaponUuid), SkinId)
      self:CallServer("ChangeWeaponAppearanceSkin", RefreshSkinCallback, WeaponUuid, SkinId)
    end
    
    local BattleWeaponData = DataMgr.BattleWeapon[Id]
    if not BattleWeaponData then
      DebugPrint(string.format("未找到 %s 对应的武器数据,无法切换皮肤", Id))
      return
    end
    local WeaponUuid, WeaponData
    if CommonUtils.HasValue(BattleWeaponData.WeaponTag, CommonConst.WeaponType.MeleeWeapon) then
      WeaponUuid = Avatar.MeleeWeapon
      WeaponData = Avatar.Weapons[WeaponUuid]
    elseif CommonUtils.HasValue(BattleWeaponData.WeaponTag, CommonConst.WeaponType.RangedWeapon) then
      WeaponUuid = Avatar.RangedWeapon
      WeaponData = Avatar.Weapons[WeaponUuid]
    end
    if not WeaponUuid then
      DebugPrint("当前没有装备武器,无法切换皮肤")
      return
    end
    local SkinApplicationType = DataMgr.Weapon[Id].SkinApplicationType
    local WeaponSkinItem = DataMgr.WeaponSkin[SkinId]
    local CanApply = CommonUtils.HasValue(SkinApplicationType, WeaponSkinItem.ApplicationType) and WeaponSkinItem.SkinId ~= WeaponData:GetAppearance().SkinId or false
    if not CanApply then
      DebugPrint(string.format("武器皮肤 %d 无法应用到当前武器 %d 上", SkinId, Id))
      return
    else
      Avatar:ChangeWeaponAppearanceSkin(WeaponUuid, SkinId)
    end
    Avatar.logger.debug("ChangeWeaponAppearanceSkin End", Id, SkinId)
  end
  
  if "char" == Type or "role" == Type then
    ChangeRole(TypeId)
  elseif "weapon" == Type then
    ChangeWeapon(TypeId)
  elseif "charSkin" == Type or "roleSkin" == Type then
    ChangeRole(TypeId)
    self.Player:AddTimer(0, function()
      ChangeCharAppearanceSkin(TypeId, SkinId)
    end, false, 0.5, "QAAutoTest")
  elseif "weaponSkin" == Type then
    ChangeWeapon(TypeId)
    self.Player:AddTimer(0, function()
      ChangeWeaponAppearanceSkin(TypeId, SkinId)
    end, false, 0.5, "QAAutoTest")
  else
    DebugPrint("AutoTestChange 不支持的类型: ", Type)
    return
  end
end

function GM_Command:ResetTrollyLoc(NowId, NextId)
  local NowPathId = tonumber(NowId)
  local NextPathId = tonumber(NextId)
  local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
  if not GameMode:GetDungeonComponent() then
    DebugPrint("当前未找到副本组件")
    return
  end
  GameMode.EMGameState.NowPathId = NowPathId
  GameMode.EMGameState.NextPathId = NextPathId
  for Eid, DefenceCore in pairs(GameMode.EMGameState.DefBaseMap) do
    if IsValid(DefenceCore) then
      DefenceCore.NowPathId = NowPathId
      DefenceCore.NextPathId = NextPathId
      DefenceCore.Percent = 0
      DefenceCore.Spline.Spline:ClearSplinePoints(false)
      DefenceCore:AddNewPath()
      local Transform = DefenceCore.Spline:GetMoveTransform(DefenceCore.Percent)
      Transform = FTransform(Transform.Rotation, Transform.Translation + FVector(0, 0, 200), DefenceCore:GetActorScale3D())
      DefenceCore:K2_SetActorTransform(Transform, false, nil, false)
      local TmpPlayerTransform = FTransform(Transform.Rotation, Transform.Translation + FVector(0, 0, 400), DefenceCore:GetActorScale3D())
      self.Player:K2_SetActorLocation(TmpPlayerTransform.Translation, false, nil, false)
    end
  end
end

function GM_Command:ClearFirstMonsterRecords()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  Avatar:CallServerMethod("GMClearFirstMonsterRecords")
  local GameState = self:GetGameInstance():GetCurrentGameMode().EMGameState
  GameState.FirstSeen = {}
  GameState.MonstersNeedCheck = {}
end

function GM_Command:ClearMonGuide()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  Avatar:CallServerMethod("GMClearFirstStrongMonsterRecords")
end

function GM_Command:StartQuest(QuestId)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local QuestChainId = tonumber(string.sub(QuestId, 1, 6))
  print(_G.LogTag, "QuestChainId", QuestChainId)
  local QuestChain = Avatar.QuestChains[QuestChainId]
  if QuestChain and QuestChain:IsFinish() then
    DebugPrint("ZJT_ 任务链已经完成 ", QuestChainId)
    return
  end
  if QuestChain and QuestChain:CheckQuestIdComplete(QuestId) then
    DebugPrint("ZJT_ 任务已经完成 ", QuestId)
    return
  end
  if QuestChain and QuestChain.DoingQuestId == QuestId then
    DebugPrint("任务正在进行 ", QuestId)
    return
  end
  Avatar:GMStartQuest(tonumber(QuestChainId), tonumber(QuestId), true)
end

function GM_Command:SuccQuest(QuestId)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local QuestChainId = tonumber(string.sub(QuestId, 1, 6))
  QuestId = tonumber(QuestId)
  local QuestChain = Avatar.QuestChains[QuestChainId]
  if QuestChain and QuestChain:IsFinish() then
    DebugPrint("ZJT_ 任务链已经完成 ", QuestChainId)
    return
  end
  if QuestChain and QuestChain:CheckQuestIdComplete(QuestId) then
    DebugPrint("ZJT_ 任务已经完成 ", QuestId)
    return
  end
  Avatar:CallServerMethod("GMSuccestQuest", QuestChainId, QuestId)
end

function GM_Command:SkipCurrentRunningQuest()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local TrackingQuestChainId = Avatar.TrackingQuestChainId
  if 0 == TrackingQuestChainId then
    DebugPrint("ZJT_ 当前未追踪任何任务链 ", TrackingQuestChainId)
    return
  end
  local QuestChain = Avatar.QuestChains[TrackingQuestChainId]
  if QuestChain and QuestChain:IsFinish() then
    DebugPrint("ZJT_ 任务链已经完成 ", TrackingQuestChainId)
    return
  end
  local DoingQuestId = QuestChain.DoingQuestId
  if QuestChain and QuestChain:CheckQuestIdComplete(DoingQuestId) then
    DebugPrint("ZJT_ 任务已经完成 ", DoingQuestId)
    return
  end
  self:SuccQuest(DoingQuestId)
end

function GM_Command:FailQuest(QuestId)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local QuestChainId = string.sub(QuestId, 1, 6)
  QuestChainId = tonumber(QuestChainId)
  print(_G.LogTag, "QuestChainId", QuestChainId)
  if not Avatar.QuestChains[QuestChainId] then
    self:StartQuestChain(QuestChainId)
  end
  Avatar:RecoverDataByQuestChainId(QuestChainId)
end

function GM_Command:ShowUseCountSkill()
  local EMCache = require("EMCache.EMCache")
  local NeedCountPlayerSkillUsedTimesList = EMCache:Get("bNeedCountPlayerSkillUsedTimesList", true) or {}
  local NeedCountSkillTypeList = {}
  for SkillType, v in pairs(NeedCountPlayerSkillUsedTimesList) do
    table.insert(NeedCountSkillTypeList, SkillType)
  end
  local Str = table.concat(NeedCountSkillTypeList, ",")
  DebugPrint("CountSkillUsedTime->当前角色的本地存储允许哪些技能类似可以计算:", Str)
  local CountPlayerSkillUsedTimesList = EMCache:Get("CountPlayerSkillUsedTimesList", true) or {}
  DebugPrint("CountSkillUsedTime->当前技能的使用次数:")
  DebugPrint("CountSkillUsedTime->----------------------------")
  for SkillType, Count in pairs(CountPlayerSkillUsedTimesList) do
    DebugPrint("CountSkillUsedTime->技能类型", SkillType, "使用次数", Count)
  end
  DebugPrint("CountSkillUsedTime->----------------------------")
end

function GM_Command:ShowCacheUseCountSkill()
  local NeedCountPlayerSkillUsedTimesList = self.Player and self.Player.NeedCountPlayerSkillUsedTimesList or {}
  local NeedCountSkillTypeList = {}
  for SkillType, v in pairs(NeedCountPlayerSkillUsedTimesList) do
    table.insert(NeedCountSkillTypeList, SkillType)
  end
  local Str = table.concat(NeedCountSkillTypeList, ",")
  DebugPrint("CountSkillUsedTime->当前角色的缓存允许哪些技能类似可以计算:", Str)
  local CountPlayerSkillUsedTimesList = self.Player and self.Player.CountPlayerSkillUsedTimesList or {}
  DebugPrint("CountSkillUsedTime->当前技能的使用次数:")
  DebugPrint("CountSkillUsedTime->----------------------------")
  for SkillType, Count in pairs(CountPlayerSkillUsedTimesList) do
    DebugPrint("CountSkillUsedTime->技能类型", SkillType, "使用次数", Count)
  end
  DebugPrint("CountSkillUsedTime->----------------------------")
end

function GM_Command:PrintStorylineInfo()
  DebugPrint("---------------------- QuestMgr Start ----------------------")
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar:PrintQuestChainProxyStorylineInfo()
  end
  DebugPrint("---------------------- QuestMgr End ------------------------")
  DebugPrint("---------------------- StoryMgr Start ----------------------")
  GWorld.StoryMgr:PrintStorylineInfo()
  DebugPrint("---------------------- StoryMgr End ------------------------")
end

function GM_Command:PrintQuestChainsNeedRestart()
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar:PrintQuestChainsNeedRestart()
  end
end

function GM_Command:SetPlayerDilation(Dilation)
  if self.Player then
    self.Player:SetTimeDilation(tonumber(Dilation))
  end
end

function GM_Command:Mem()
  local m = require("MemDump")
  m = nil
  collectgarbage("collect")
end

function GM_Command:CleanLuaTable()
  DataMgr.CleanAllTable()
end

function GM_Command:PrintCurrentSkillID()
  local Type_2_Skills = {}
  for i, v in pairs(self.Player.Type_2_Skills) do
    Type_2_Skills[i] = v
  end
  local ForceSkills = self.Player.ForceSkills
  for Index, Skill in pairs(Type_2_Skills) do
    if ForceSkills:Find(Skill) then
      Type_2_Skills[Index] = ForceSkills:Find(Skill)
    end
  end
  PrintTable(Type_2_Skills, 10, "当前按键技能为")
end

function GM_Command:PrintMonsterSkill(Eid)
  local GameInstance = self:GetGameInstance()
  local PlayerCharacter = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  local Entity = Battle(PlayerCharacter):GetEntity(tonumber(Eid))
  if not Entity then
    DebugPrint("Tianyi@ 找不到对应怪物")
    return
  end
  Entity.DebugPrintSkillId = true
end

function GM_Command:ShowAvatarStatus()
  local Avatar = GWorld:GetAvatar()
  local PrintStr = "CurrentAvatarStatus: "
  if Avatar then
    Avatar:PrintAvatarStatus()
  end
end

function GM_Command:StatMonster()
  local tmp = require("StatMonster")
  tmp:Stat(self)
  tmp = nil
end

function GM_Command:StatMonsterMem()
  local tmp = require("StatMonster")
  tmp:StatMem(self)
  tmp = nil
end

function GM_Command:StatFX(NiagaraCount)
  require("StatFX"):Stat(self, NiagaraCount)
end

function GM_Command:StatLevel()
  local tmp = require("StatLevel")
  tmp:Stat(self)
  tmp = nil
end

function GM_Command:StatRecordLevel()
  local tmp = require("StatRecordLevel")
  tmp:Stat(self)
  tmp = nil
end

function GM_Command:PreviewPopup(StyleId)
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  UIManager:PreviewCommonPopupStyle(StyleId)
end

function GM_Command:ShowPopup(PopupId)
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  UIManager:ShowCommonPopupUI(tonumber(PopupId), {})
end

function GM_Command:ShowRecoverUI()
  UIUtils.ShowActionRecover(self)
end

function GM_Command:TestGetCharWeapon(Type, ...)
  local Ids = {
    ...
  }
  local TargetTable = {}
  TargetTable[Type .. "s"] = {}
  for k, v in ipairs(Ids) do
    if not TargetTable[Type .. "s"][tonumber(v)] then
      TargetTable[Type .. "s"][tonumber(v)] = 0
    end
    TargetTable[Type .. "s"][tonumber(v)] = TargetTable[Type .. "s"][tonumber(v)] + 1
  end
  UIUtils.ShowGetCharWeaponPage(TargetTable, nil, nil, false)
end

function GM_Command:DisableCheckBox()
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  local Widget = UIManager:GetUIObj("TrainingGroundSetup")
  Widget.WBP_Training_Root.WBP_Com_CheckBox_LeftText:ForbidBtn(true)
end

function GM_Command:EnableCheckBox()
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  local Widget = UIManager:GetUIObj("TrainingGroundSetup")
  Widget.WBP_Training_Root.WBP_Com_CheckBox_LeftText:ForbidBtn(false)
end

function GM_Command:IsCrit()
  if require("EMLuaConst").IsCanCrit == false then
    require("EMLuaConst").IsCanCrit = true
  else
    require("EMLuaConst").IsCanCrit = false
  end
end

function GM_Command:IsFloat()
  if require("EMLuaConst").IsCanFloat == false then
    require("EMLuaConst").IsCanFloat = true
  else
    require("EMLuaConst").IsCanFloat = false
  end
end

function GM_Command:TestEvent()
  self.Player:TestTriggerBattleEvent(30)
end

function GM_Command:ShowDamageDetails()
  Const.bShowDamageDetails = not Const.bShowDamageDetails
  require("EMLuaConst").bShowDamageDetails = Const.bShowDamageDetails
end

function GM_Command:DSShowDetails()
  self:ServerBattleCommand("DSShowDetails")
end

function GM_Command:ShowRealAttr()
  local GameInstance = GWorld.GameInstance
  self.Player = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  local ATK = self.Player:GetAttr("ATK")
  local ATK_Char = self.Player:GetAttr("ATK_Char")
  local Weapon = self.Player:GetCurrentWeapon()
  local ATK_Wepon = ATK - ATK_Char
  if Weapon then
    ATK_Wepon = 0
    for Element, _ in pairs(DataMgr.Attribute) do
      ATK_Wepon = ATK_Wepon + (Weapon:GetAttr("ATK_" .. Element) or 0)
    end
  end
  local SkillIntensity = self.Player:GetAttr("SkillIntensity")
  local SkillSustain = self.Player:GetAttr("SkillSustain")
  local SkillRange = self.Player:GetAttr("SkillRange")
  local SkillEfficiency = self.Player:GetAttr("SkillEfficiency")
  local StrongValue = string.format("%.2f", (1 + (self.Player:GetAttr("StrongValue") or 0)) * 100)
  local EnmityValue = string.format("%.2f", (1 + (self.Player:GetAttr("EnmityValue") or 0)) * 100)
  ScreenPrint("背水：" .. EnmityValue .. "%")
  ScreenPrint("昂扬：" .. StrongValue .. "%")
  if Weapon then
    local CRI = string.format("%.2f", Weapon:GetAttr("CRI") * 100)
    local CRD = string.format("%.2f", Weapon:GetAttr("CRD") * 100)
    local TRI = string.format("%.2f", Weapon:GetAttr("TriggerProbability") * 100)
    local MultiShoot = string.format("%.2f", Weapon:GetAttr("MultiShoot") * 100)
    local AttackSpeed_Normal = string.format("%.2f", Weapon:GetAttr("AttackSpeed_Normal"))
    ScreenPrint("多重射击：" .. MultiShoot .. "%")
    ScreenPrint("触发概率：" .. TRI .. "%")
    ScreenPrint("爆伤：" .. CRD .. "%")
    ScreenPrint("暴击：" .. CRI .. "%")
    ScreenPrint("攻速：" .. AttackSpeed_Normal)
  end
  ScreenPrint("技能效益：" .. string.format("%.2f", SkillEfficiency * 100) .. "%")
  ScreenPrint("技能耐久：" .. string.format("%.2f", SkillSustain * 100) .. "%")
  ScreenPrint("技能范围：" .. string.format("%.2f", SkillRange * 100) .. "%")
  ScreenPrint("技能强度：" .. string.format("%.2f", SkillIntensity * 100) .. "%")
  ScreenPrint("武器攻击：" .. ATK_Wepon)
  ScreenPrint("角色攻击：" .. ATK_Char)
  ScreenPrint("总攻击：" .. ATK)
end

function GM_Command:StatDamage()
  if not Const.bShowDamageDetails then
    ScreenPrint("未开启伤害详细信息")
    return
  end
  if Const.bStatDamage then
    Const.bStatDamage = false
    ScreenPrint("该次统计总计伤害：" .. string.format("%.5f", Const.TotalDamage))
    if Const.EndTime and Const.StartTime then
      ScreenPrint("该次统计总计伤害时长：" .. string.format("%.5f", Const.EndTime - Const.StartTime))
    end
    Const.TotalDamage = 0
  else
    ScreenPrint("统计总计伤害开始！！！")
    Const.TotalDamage = 0
    Const.bStatDamage = true
    Const.StartTime = nil
    Const.EndTime = nil
  end
end

function GM_Command:CheckCondition(ConditionId, bShowFailed)
  bShowFailed = bShowFailed or false
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    print(_G.LogTag, "CheckCondition Result: ", ConditionUtils.CheckCondition(Avatar, tonumber(ConditionId), bShowFailed))
  end
end

function GM_Command:ServerCheckCondition(ConditionId, bShowFailed)
  bShowFailed = bShowFailed or false
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    local function cb(ret)
      print(_G.LogTag, "ServerCheckCondition Result: ", ret)
    end
    
    ConditionUtils.ServerCheckCondition(Avatar, tonumber(ConditionId), cb, bShowFailed)
  end
end

function GM_Command:CheckTalkTriggerCondition(TalkTriggerId)
  local Id = tonumber(TalkTriggerId)
  if not Id then
    return "TalkTriggerId 非法:" .. tostring(TalkTriggerId)
  end
  local StorySubsystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(GWorld.GameInstance, UStorySubsystem:StaticClass())
  if not StorySubsystem then
    return "StorySubsystem 为空"
  end
  local TalkTriggerData = DataMgr.TalkTrigger[Id]
  PrintTable({
    TalkTriggerId = Id,
    TriggerCondition = TalkTriggerData and TalkTriggerData.TriggerCondition
  }, 5, "当前配置")
  return string.format("CheckTalkTriggerCondition(%d) = %s", Id, tostring(StorySubsystem:CheckTalkTriggerCondition(Id)))
end

function GM_Command:PrintGetCover(DoPrint)
end

function GM_Command:PrintUpdateCover(DoPrint)
end

function GM_Command:TrainingCreateMonster(...)
  local Params, CreateInfo = {
    ...
  }, {}
  for i = 1, #Params, 3 do
    table.insert(CreateInfo, {
      tonumber(Params[i]),
      tonumber(Params[i + 1]),
      tonumber(Params[i + 2])
    })
  end
  local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
  if nil ~= GameMode then
    GameMode:TriggerDungeonComponentFun("CreateMonster", CreateInfo)
  end
end

function GM_Command:TrainingSetMonsterAI(Flag)
  local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
  if nil ~= GameMode then
    local Param = false
    if "true" == Flag then
      Param = true
    end
    GameMode:TriggerDungeonComponentFun("SetMonsterAI", Param)
  end
end

function GM_Command:TrainingRemoveMonster()
  local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
  if nil ~= GameMode then
    GameMode:TriggerDungeonComponentFun("RemoveMonster")
  end
end

function GM_Command:TrainingClearCreateInfo()
  local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
  if nil ~= GameMode then
    GameMode:TriggerDungeonComponentFun("ClearCreateInfo")
  end
end

function GM_Command:TouchSpeedPitch(speed)
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self:GetGameInstance(), 0)
  speed = tonumber(speed)
  Player.TurnSpeedPitch = speed
end

function GM_Command:TouchSpeedYaw(speed)
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self:GetGameInstance(), 0)
  speed = tonumber(speed)
  Player.TurnSpeedYaw = speed
end

function GM_Command:TouchLimitPitch(TurnLimit)
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self:GetGameInstance(), 0)
  TurnLimit = tonumber(TurnLimit)
  Player.TurnLimitPitch = math.pi / 180 * TurnLimit
end

function GM_Command:TouchLimitYaw(TurnLimit)
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self:GetGameInstance(), 0)
  TurnLimit = tonumber(TurnLimit)
  Player.TurnLimitYaw = math.pi / 180 * TurnLimit
end

local CC = {}

function CC.PlayerLevelMin(Avatar, Params)
  if not Avatar then
    return
  end
  Avatar:GMSetPlayerLevel(Params)
end

function CC.DynamicEventCompleteTimes(Avatar, Params)
  PrintTable({Params = Params}, 10)
  Avatar:CallServerMethod("GMSetDynamicQuestCompleteTimes", table.unpack(Params))
end

function CC.PlayerLevelMax(Avatar, Params)
  if not Avatar then
    return
  end
  Avatar:GMSetPlayerLevel(Params)
end

function CC.QuestChain(Avatar, Params)
  GM_Command:SuccQuestChain(Params)
end

function CC.Impression(Avatar, Params)
  if type(Params) == "table" then
    GM_Command:CompleteImpressionSystem(tonumber(Params[1]))
  end
end

function CC.HaveResource(Avatar, Params)
  if not Avatar then
    return
  end
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  GMFunctionLibrary.ExecConsoleCommand(GWorld.GameInstance, "sgm ar " .. Params[1] .. " " .. Params[2])
end

function CC.Quest(Avatar, Params)
  GM_Command:SuccQuest(Params)
end

function CC.MechanismState(Avatar, Params)
  GM_Command:DedicatedServerCommand("TriggerMechanism", table.unpack(Params))
end

function CC.DungeonComplete(Avatar, Params)
  Avatar:CallServerMethod("GMDungeonComplete", table.unpack(Params))
end

function CC.HardBossComplete(Avatar, Params)
  Avatar:CallServerMethod("GMHardBossComplete", table.unpack(Params))
end

function CC.RougeLikeComplete(Avatar, Params)
  Avatar:CallServerMethod("GMRougeLikeComplete", Params)
end

function GM_Command:CompleteCondition(ConditionIdList)
  if not ConditionIdList then
    return
  end
  if type(ConditionIdList) ~= "table" then
    ConditionIdList = {
      tonumber(ConditionIdList)
    }
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local Index = 1
  
  local function UnlockMgrOnConditionComplete(_, ConditionId)
    if ConditionId == ConditionIdList[Index] and Index < #ConditionIdList then
      Index = Index + 1
      while Index < #ConditionIdList and ConditionUtils.CheckCondition(Avatar, ConditionIdList[Index]) do
        Index = Index + 1
      end
      self:CompleteSingleCondition(ConditionIdList[Index])
    end
  end
  
  EventManager:AddEvent(EventID.ConditionComplete, self, UnlockMgrOnConditionComplete)
  local FirstCondition = ConditionIdList[1]
  if ConditionUtils.CheckCondition(Avatar, FirstCondition) then
    UnlockMgrOnConditionComplete(nil, FirstCondition)
  else
    self:CompleteSingleCondition(FirstCondition)
  end
end

function GM_Command:FreezeWorldComposition(bFreeze)
  bFreeze = bFreeze or 1
  bFreeze = tonumber(bFreeze)
  local GameMode = UE4.UGameplayStatics.GetGameMode(self:GetGameInstance())
  local WCSubsystem = GameMode:GetWCSubSystem()
  if not WCSubsystem then
    return
  end
  if bFreeze > 0 then
    WCSubsystem:FreezeWorldComposition()
  else
    WCSubsystem:UnFreezeWorldComposition()
  end
end

function GM_Command:PrintLoadedLevels()
  local WorldCompositionSubSystem = UE4.USubsystemBlueprintLibrary.GetWorldSubsystem(self.Player, UE4.UWorldCompositionSubSystem)
  if not WorldCompositionSubSystem then
    DebugPrint("WorldCompositionSubSystem not found")
    return
  end
  local LevelInfos = WorldCompositionSubSystem:GetAllLevelLoadingInfo()
  local TotalCount = 0
  local LoadedCount = 0
  local LoadingCount = 0
  local NotLoadedCount = 0
  DebugPrint("========== WorldComposition Level Loading Status ==========")
  if LevelInfos and LevelInfos:Num() > 0 then
    local LevelCount = LevelInfos:Num()
    for i = 1, LevelCount do
      local LevelInfo = LevelInfos[i]
      if LevelInfo then
        TotalCount = TotalCount + 1
        local StatusStr = "Unknown"
        if 0 == LevelInfo.Status then
          StatusStr = "NotLoaded"
          NotLoadedCount = NotLoadedCount + 1
        elseif 1 == LevelInfo.Status then
          StatusStr = "Loading"
          LoadingCount = LoadingCount + 1
        elseif 2 == LevelInfo.Status then
          StatusStr = "Loaded"
          LoadedCount = LoadedCount + 1
        end
        DebugPrint(string.format("Level: %-40s | Status: %s", LevelInfo.LevelName, StatusStr))
      end
    end
  end
  DebugPrint(string.format("========== Summary: Loaded=%d, Loading=%d, NotLoaded=%d, Total=%d ==========", LoadedCount, LoadingCount, NotLoadedCount, TotalCount))
end

function GM_Command:BreakableItemNavEnableInLower(IsEnable)
  UE4.URuntimeCommonFunctionLibrary.EnableBreakableItemNavModifyInLower(tonumber(IsEnable) > 0)
end

function GM_Command:CompleteSingleCondition(ConditionId)
  if not ConditionId then
    return
  end
  ConditionId = tonumber(ConditionId)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  if ConditionUtils.CheckCondition(Avatar, ConditionId) then
    return
  end
  local ConditionInfo = DataMgr.Condition[ConditionId]
  local ConditionMap = ConditionInfo.ConditionMap
  local ConditionLogic = string.lower(ConditionInfo.ConditionLogic)
  for k, v in pairs(ConditionMap) do
    for i = 1, #v do
      if not ConditionUtils["Judge" .. k](Avatar, v[i]) then
        if CC[k] then
          CC[k](Avatar, v[i])
          if "or" == ConditionLogic then
            return
          end
        else
          print(_G.LogTag, string.format("条件完成函数【%s】不存在", k))
        end
      end
    end
  end
end

function GM_Command:CompleteSystemCondition()
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "sgm sysu")
  GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "sgm CompleteCondition " .. tostring(8002))
  GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "sgm CompleteCondition " .. tostring(4220))
  GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "sgm CompleteCondition " .. tostring(4170))
  GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "sgm CompleteCondition " .. tostring(2001))
  self:SuccessAllSystemGuide()
  local GameInstance = self:GetGameInstance()
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100102")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100103")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100201")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100202")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100203")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100204")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100205")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100206")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100207")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100208")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 200101")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 200102")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 200103")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 200104")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 200215")
end

function GM_Command:MockAllSystemCondition(bSave)
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar.bCrackUnlockAllSystems = true
  end
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  local BattleMainUI = UIManager:GetUIObj("BattleMain")
  if BattleMainUI then
    BattleMainUI:InitBtnList()
    BattleMainUI.Btn_Esc:LoadImage(11)
    BattleMainUI.Battle_Map:OnChangeKeyBoardSet()
    BattleMainUI:EndChat()
    BattleMainUI:InitChat()
    BattleMainUI:_RefreshEscReddot()
  end
  if "1" == bSave then
    local EMCache = require("EMCache.EMCache")
    EMCache:Set("GM_MockAllSystemCondition", true, true)
  end
end

function GM_Command:MockSystemCondition(UIUnlockRuleId)
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar.CrackedUnlockSystems[UIUnlockRuleId] = true
  end
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  local BattleMainUI = UIManager:GetUIObj("BattleMain")
  if BattleMainUI then
    BattleMainUI:InitBtnList()
  end
end

function GM_Command:ShowSystemUnlock(ID)
  local Avatar = GWorld:GetAvatar()
  Avatar:OnSystemFirstTimeUnlock_Internal(ID, function()
    UIManager(GWorld.GameInstance):UnLoadUINew("SystemUnlockGuide")
    local BattleMainUI = UIManager(GWorld.GameInstance):GetUIObj("BattleMain")
    if nil ~= BattleMainUI and nil ~= BattleMainUI.Pos_SubSystemUnlock then
      BattleMainUI.Pos_SubSystemUnlock:ClearChildren()
      BattleMainUI.Pos_SubSystemUnlock:SetVisibility(ESlateVisibility.Collapsed)
    end
  end)
end

function GM_Command:FakeUIUnlockConditionComplete(...)
  local ConditionIds = {
    ...
  }
  local Length = #ConditionIds
  local Avatar = GWorld:GetAvatar()
  if Avatar and Length > 0 then
    for i = 1, Length do
      Avatar:UIUnlockMgrOnConditionComplete(tonumber(ConditionIds[i]))
    end
  end
end

function GM_Command:UnLockAllDungeonSelectLevels()
  local SelectDungeonData = DataMgr.SelectDungeon
  local AllDungeonConditions = {}
  local Avatar = GWorld:GetAvatar()
  for _, Data in pairs(SelectDungeonData) do
    local ConditionList = Data.Condition
    if ConditionList then
      for _, ConditionId in pairs(ConditionList) do
        if not ConditionUtils.CheckCondition(Avatar, ConditionId) then
          table.insert(AllDungeonConditions, ConditionId)
        end
      end
    end
  end
  self:CompleteCondition(AllDungeonConditions)
end

function GM_Command:UnLockAllDungeonLevels()
  local DungeonData = DataMgr.Dungeon
  local AllDungeonConditions = {}
  local Avatar = GWorld:GetAvatar()
  for _, Data in pairs(DungeonData) do
    local ConditionList = Data.Condition
    if ConditionList then
      for _, ConditionId in pairs(ConditionList) do
        if not ConditionUtils.CheckCondition(Avatar, ConditionId) then
          table.insert(AllDungeonConditions, ConditionId)
        end
      end
    end
  end
  self:CompleteCondition(AllDungeonConditions)
end

function GM_Command:PlaySequence(Path)
  local SequenceAsset = LoadObject(Path)
  if not SequenceAsset then
    DebugPrint("error GM播放sequence传入路径错误", Path)
    return
  end
  local SA, SP = UE4.ULevelSequencePlayer.CreateLevelSequencePlayer(self:GetGameInstance(), SequenceAsset, UE4.FMovieSceneSequencePlaybackSettings())
  SP:Play()
end

function GM_Command:FSMDebug(EidOrTag)
  if nil ~= EidOrTag and nil == tonumber(EidOrTag) then
    UE4.UCharacterFSM.EnableTagDebug(EidOrTag)
    return
  end
  local GameInstance = self:GetGameInstance()
  local PlayerCharacter = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  if not EidOrTag then
    PlayerCharacter.CharFSMComp.bDebugMode = not PlayerCharacter.CharFSMComp.bDebugMode
  else
    local Entity = Battle(PlayerCharacter):GetEntity(tonumber(EidOrTag))
    if Entity then
      Entity.CharFSMComp.bDebugMode = not Entity.CharFSMComp.bDebugMode
    end
  end
end

function GM_Command:CompleteImpressionSystem(TalkTriggerId, State)
  TalkTriggerId = tonumber(TalkTriggerId)
  local ErrorCode = ""
  
  local function printError()
    DebugPrint("GM_Command:CompleteImpressionSystem@", ErrorCode)
    local UIManager = GWorld.GameInstance:GetGameUIManager()
    UIManager:ShowUITip(UIConst.Tip_CommonToast, ErrorCode, 3)
  end
  
  if not TalkTriggerId then
    ErrorCode = "TalkTriggerId为空"
    printError()
    return
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    ErrorCode = "Avatar不存在"
    printError()
    return
  end
  if Avatar.ImpressionTalkTriggers[TalkTriggerId] then
    ErrorCode = "对应的对话已完成，无法重复完成"
    printError()
    return
  end
  local ImpressionController = require("BluePrints.Story.Talk.Controller.ImpressionController")
  ImpressionController:SetTalkTriggerComplete(TalkTriggerId)
end

function GM_Command:SystemGuideSwitch(val)
  if "Open" == val then
    SystemGuideManager.Invalid = false
    DebugPrint("系统引导打开")
    return
  end
  if "Close" == val then
    SystemGuideManager.Invalid = true
    DebugPrint("系统引导关闭")
    return
  end
end

function GM_Command:SuccessAllSystemGuide()
  DebugPrint("GM_Command:SuccessAllSystemGuide:Success all SystemGuide")
  SystemGuideManager:GMEnforceFinishAllSysGuide()
end

function GM_Command:SwitchCullModifier(TurnOn)
  if "true" == TurnOn then
    DebugPrint("UE4.AEMRecastNavMesh.SwitchCullModifier(true)")
    UE4.AEMRecastNavMesh.SwitchCullModifier(true)
  else
    DebugPrint("UE4.AEMRecastNavMesh.SwitchCullModifier(false)")
    UE4.AEMRecastNavMesh.SwitchCullModifier(false)
  end
end

function GM_Command:I18Time(FormatID, Language)
  if not Language then
    DebugPrint("Current I18Time: " .. GDate(FormatID))
  else
    Language = string.lower(Language)
    if "cn" == Language then
      DebugPrint("Current I18Time: " .. GDate(FormatID, nil, CommonConst.SystemLanguages.CN))
    elseif "en" == Language then
      DebugPrint("Current I18Time: " .. GDate(FormatID, nil, CommonConst.SystemLanguages.EN))
    elseif "jp" == Language then
      DebugPrint("Current I18Time: " .. GDate(FormatID, nil, CommonConst.SystemLanguages.JP))
    elseif "kr" == Language then
      DebugPrint("Current I18Time: " .. GDate(FormatID, nil, CommonConst.SystemLanguages.KR))
    elseif "fr" == Language then
      DebugPrint("Current I18Time: " .. GDate(FormatID, nil, CommonConst.SystemLanguages.FR))
    else
      DebugPrint("Current I18Time: " .. GDate(FormatID, nil, CommonConst.SystemLanguages.CN))
    end
  end
end

function GM_Command:PrintGuideBook()
  local Avatar = GWorld:GetAvatar()
  if Avatar and Avatar.GuideBook then
    for i, v in pairs(Avatar.GuideBook) do
      local info = 1 == v.Reward and "未领取" or "已领取"
      DebugPrint("教学条目Id:", i, "状态:", info)
    end
  end
end

function GM_Command:GuideBookGetReward(GuideId)
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar:GuideBookGetReward(tonumber(GuideId))
  end
end

function GM_Command:TestWarningToast(Context, LastTime)
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  UIManager:ShowUITip(UIConst.Tip_CommonWarning, Context, tonumber(LastTime))
end

function GM_Command:TestCombineWarningToast(Context, LastTime)
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  UIManager:ShowUITip(UIConst.Tip_CombineWarning, Context, tonumber(LastTime))
end

function GM_Command:PlayLightHit(IsSelf, HitRule)
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  for _, Target in pairs(GameState.MonsterMap) do
    if Target:GetCamp() == ECampName.Monster then
      local HitParams = UE4.FHitParams()
      HitParams.CauseHitName = HitRule or "LightHit_120"
      HitParams.CauseHitType = Const.CauseHitTypeNormal
      Target:SetCharacterTag("LightHit")
      Target:ProcessHit("LightHit", self.Player, HitParams)
    end
  end
  if 1 == tonumber(IsSelf) then
    local HitParams = UE4.FHitParams()
    HitParams.CauseHitName = HitRule or "LightHit_120"
    HitParams.CauseHitType = Const.CauseHitTypeNormal
    self.Player:SetCharacterTag("LightHit")
    self.Player:ProcessHit("LightHit", self.Player, HitParams)
  end
end

function GM_Command:PlayLightHitRanged(IsSelf, HitRule)
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  for _, Target in pairs(GameState.MonsterMap) do
    if Target:GetCamp() == ECampName.Monster then
      local HitParams = UE4.FHitParams()
      HitParams.CauseHitName = HitRule or "RangedWeapon_Common"
      HitParams.CauseHitType = Const.CauseHitTypeNormal
      Target:SetCharacterTag("LightHitRanged")
      Target:ProcessHit("LightHitRanged", self.Player, HitParams)
    end
  end
  if 1 == tonumber(IsSelf) then
    local HitParams = UE4.FHitParams()
    HitParams.CauseHitName = HitRule or "RangedWeapon_Common"
    HitParams.CauseHitType = Const.CauseHitTypeNormal
    self.Player:SetCharacterTag("LightHitRanged")
    self.Player:ProcessHit("LightHitRanged", self.Player, HitParams)
  end
end

function GM_Command:PlayHeavyHit(IsSelf, HitRule)
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  for _, Target in pairs(GameState.MonsterMap) do
    if Target:GetCamp() == ECampName.Monster then
      local HitParams = UE4.FHitParams()
      HitParams.CauseHitName = HitRule or "HeavyHit_30"
      HitParams.CauseHitType = Const.CauseHitTypeNormal
      Target:SetCharacterTag("HeavyHit")
      Target:ProcessHit("HeavyHit", self.Player, HitParams)
    end
  end
  if 1 == tonumber(IsSelf) then
    local HitParams = UE4.FHitParams()
    HitParams.CauseHitName = HitRule or "HeavyHit_30"
    HitParams.CauseHitType = Const.CauseHitTypeNormal
    self.Player:SetCharacterTag("HeavyHit")
    self.Player:ProcessHit("HeavyHit", self.Player, HitParams)
  end
end

function GM_Command:PlayHitFly(IsSelf, HitRule)
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  for _, Target in pairs(GameState.MonsterMap) do
    local HitParams = UE4.FHitParams()
    HitParams.CauseHitName = HitRule or "HitFly_XY500Z1000"
    HitParams.CauseHitType = Const.CauseHitTypeNormal
    Target:SetCharacterTag("HitFly")
    Target:ProcessHitFly(self.Player, HitParams)
  end
  if 1 == tonumber(IsSelf) then
    local HitParams = UE4.FHitParams()
    HitParams.CauseHitName = HitRule or "HitFly_XY400Z300"
    HitParams.CauseHitType = Const.CauseHitTypeNormal
    self.Player:SetCharacterTag("HitFly")
    self.Player:ProcessHitFly(self.Player, HitParams)
  end
end

function GM_Command:PlayHitFly_Force(HitRule)
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  for _, Target in pairs(GameState.MonsterMap) do
    if Target:GetCamp() == ECampName.Monster then
      local HitParams = UE4.FHitParams()
      HitParams.CauseHitName = HitRule or "HitFly_Force_Common"
      HitParams.CauseHitType = Const.CauseHitTypeNormal
      Target:SetCharacterTag("HitFly")
      Target:ProcessHitFly(self.Player, HitParams)
    end
  end
end

function GM_Command:EnterRougeLike(SeasonId, Difficulty, SquadId)
  print(_G.LogTag, "EnterRougeLike", SeasonId, Difficulty, SquadId)
  SeasonId = SeasonId or ""
  Difficulty = Difficulty or ""
  SquadId = SquadId or ""
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "sgm EnterRougeLike " .. SeasonId .. " " .. Difficulty .. " " .. SquadId)
end

function GM_Command:UpgradeAward(AwardType, AwardId)
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar:UpgradeAward(AwardType, AwardId)
  end
end

function GM_Command:StartAutoTest()
  local RoleId = self.Player.CurrentRoleId
  local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
  local Location = self.Player:K2_GetActorLocation()
  local PlayerController = UE4.UGameplayStatics.GetPlayerController(self.Player, 0)
  local AvatarInfo = PlayerController:GetAvatarInfo()
  local Context = AEventMgr.CreateUnitContext()
  Context.UnitId = 1
  Context.IntParams:Add("RoleId", RoleId)
  Context.UnitType = "Phantom"
  Context.Loc = Location
  Context.NameParams:Add("Camp", "Player")
  Context.BoolParams:Add("FixLocation", true)
  Context:AddLuaTable("AvatarInfo", AvatarInfo)
  GameMode.EMGameState.EventMgr:CreateUnitNew(Context, false)
end

function GM_Command:AutoBattleTestServer(Id)
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar:CallServerMethod("GMTestAutoBattle", Id)
  end
end

function GM_Command:AutoBattleTestClient(Id)
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar:CallServerMethod("GMTestAutoBattle", Id, true)
  end
end

function GM_Command:StopAutoBattleTest(bClientMode)
  local ret = false
  if bClientMode then
    ret = true
  end
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar:CallServerMethod("GMStopAutoBattleTest", ret)
  end
end

function GM_Command:StartVote()
  if IsStandAlone(self:GetGameInstance()) then
    local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
    GameMode:TriggerActiveGameModeState(5)
  else
    self:DedicatedServerCommand("StartVote")
  end
end

function GM_Command:SpawnPet()
  if IsStandAlone(self:GetGameInstance()) then
    local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
    GameMode:TriggerSpawnPet()
  else
    self:DedicatedServerCommand("SpawnPet")
  end
end

function GM_Command:PostCustomEvent(EventName)
  DebugPrint("GM PostCustomEvent", EventName)
  if IsStandAlone(self:GetGameInstance()) then
    local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
    GameMode:PostCustomEvent(EventName)
  else
    self:DedicatedServerCommand("PostCustomEvent", EventName)
  end
end

function GM_Command:SetFeinaStar(NewStar)
  local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
  GameMode:TriggerDungeonComponentFun("SetStar", tonumber(NewStar))
end

function GM_Command:EnterAbyss(_AbyssDungeonId, _AbyssDifficulty)
  local AbyssDungeonId = tonumber(_AbyssDungeonId)
  local DungeonId = DataMgr.AbyssDungeon[AbyssDungeonId].DungeonId
  local AbyssDifficulty = tonumber(_AbyssDifficulty)
  local CustomPreInitInfo = {AbyssDungeonId = AbyssDungeonId, AbyssDifficulty = AbyssDifficulty}
  GWorld.GameInstance.TempAbyssInfo = CustomPreInitInfo
  DebugPrint("GM_EnterAbyss AbyssDungeonId", AbyssDungeonId, "DungeonId", DungeonId, "AbyssDifficulty", AbyssDifficulty)
  self:EnterDungeon(DungeonId)
end

function GM_Command:EnterAbyssNew(AbyssId, AbyssLevelId, AbyssDungeonIndex)
  local function Callback(RetCode)
    if not ErrorCode:Check(RetCode) then
      return
    end
    DebugPrint("GM_EnterAbyssNew Success AbyssId", AbyssId, "AbyssLevelId", AbyssLevelId, "AbyssDungeonIndex", AbyssDungeonIndex)
  end
  
  local Avatar = self:GetClientAvatar()
  if Avatar then
    Avatar:TriggerEnterAbyss(Callback, tonumber(AbyssId), tonumber(AbyssLevelId), tonumber(AbyssDungeonIndex))
  end
end

function GM_Command:PrintAllDailyTask()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  Avatar:UpdateStoryVariable("PhotoTalk110105", 1)
end

function GM_Command:AbyssPassRoom()
  local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
  for i, MonsterSpawn in pairs(GameMode.MonsterSpawnMap) do
    MonsterSpawn:ClearMonsterSpawnInfo()
    if IsValid(GameMode.MonsterSpawnMap:Find(MonsterSpawn.UnitSpawnId)) then
      GameMode.MonsterSpawnMap:Remove(MonsterSpawn.UnitSpawnId)
    end
    MonsterSpawn:K2_DestroyActor()
  end
  self:ServerBattleCommand("KillMonster", self.Player.Eid)
  for _, SubGameMode in pairs(GameMode.SubGameModeInfo) do
    SubGameMode:BpDelTimer("AbyssBattle", false, Const.GameModeEventServerClient)
    SubGameMode:AbyssRoomEnd(EAbyssRoomEndReason.MissionClear)
    SubGameMode:TeleportToNextRoom()
    return
  end
end

function GM_Command:ReduceBuffLayer(BuffId, Layer)
  local GameInstance = self:GetGameInstance()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  Player:ReduceBuffLayer(Player, tonumber(BuffId), tonumber(Layer))
end

function GM_Command:ChangeBuffLastTime(BuffId, LastTimeValue, bIsExpand)
  local GameInstance = self:GetGameInstance()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  Player:ChangeBuffLastTime(tonumber(BuffId), 0, tonumber(LastTimeValue), bIsExpand)
end

function GM_Command:TestTrackingQuest(QuestIdStr)
  local QuestId = tonumber(QuestIdStr)
  local Avatar = GWorld:GetAvatar()
  if Avatar and QuestId then
    Avatar:SetQuestTracking(QuestId)
  end
end

function GM_Command:SetBGMOpenDebug(bOpenDebug)
  if "true" == bOpenDebug then
    AudioManager(self.Player):SetBGMDebugValue(true)
  elseif "false" == bOpenDebug then
    AudioManager(self.Player):SetBGMDebugValue(false)
  end
end

function GM_Command:PrintBGMInfo()
  AudioManager(self.Player):PrintBGMInfo()
end

function GM_Command:GetAllBusVolume()
  AudioManager(self.Player):GetAllBusVolume()
end

function GM_Command:GetAllBusPauseState()
  AudioManager(self.Player):GetAllBusPauseState()
end

function GM_Command:ReloadAllBank()
  UE4.UFMODBlueprintStatics.ReloadAllBank()
end

function GM_Command:TriggerLoadedEvent()
  DebugPrint("TriggerLoadedEvent")
  local GameMode = UE4.UGameplayStatics.GetGameMode(self:GetGameInstance())
  if GameMode then
    GameMode:TriggerLoadedEvent()
    return
  end
end

function GM_Command:SetDrawDebugEnabled(bEnabled)
  if "true" == bEnabled then
    AudioManager(self.Player).DrawDebug = true
  elseif "false" == bEnabled then
    AudioManager(self.Player).DrawDebug = false
  end
end

function GM_Command:SetSoundPointCompDebugEnabled(bEnabled)
  if not self.Player.SoundPointManagerComp then
    return
  end
  if "true" == bEnabled then
    self.Player.SoundPointManagerComp.EnableDebug = true
  elseif "false" == bEnabled then
    self.Player.SoundPointManagerComp.EnableDebug = false
  end
end

function GM_Command:SetSoundSplineDrawDebug(bEnabled)
  local Enable
  if "true" == bEnabled then
    Enable = true
  elseif "false" == bEnabled then
    Enable = false
  end
  local SoundSplines = UGameplayStatics.GetAllActorsOfClass(self.Player, ASoundSpline:StaticClass()):ToTable()
  for _, SoundSpline in pairs(SoundSplines) do
    SoundSpline.SplineDrawDebug = Enable
  end
end

function GM_Command:SetReverLogicOpenbDebug(bOpenDebug)
  if "true" == bOpenDebug then
    AudioManager(self.Player).ReverbLogicDebug = true
  elseif "false" == bOpenDebug then
    AudioManager(self.Player).ReverbLogicDebug = false
  end
end

function GM_Command:PrintHeadPhonePlugIn()
  AudioManager(self.Player):DebugPrintHeadPhonePlugInParam()
end

function GM_Command:SetAudioManagerTestRegionId(InRegionId)
  AudioManager(self.Player).TestRegionId = tonumber(InRegionId)
end

function GM_Command:SimulateBGMEnterNewRegion(NewRegionId)
  AudioManager(self.Player).TestRegionId = tonumber(NewRegionId)
  AudioManager(self.Player):CheckLevelSoundAndRegionId(tonumber(NewRegionId))
end

function GM_Command:SetLineSoundDebug(bOpenDebug)
  if "true" == bOpenDebug then
    AudioManager(self.Player).LineSound_DrawDebug = true
  elseif "false" == bOpenDebug then
    AudioManager(self.Player).LineSound_DrawDebug = false
  end
end

function GM_Command:SectorSoundDebug(bOpenDebug)
  if "true" == bOpenDebug then
    AudioManager(self.Player).SectorSound_DrawDebug = true
  elseif "false" == bOpenDebug then
    AudioManager(self.Player).SectorSound_DrawDebug = false
  end
end

function GM_Command:CircularSoundDebug(bOpenDebug)
  if "true" == bOpenDebug then
    AudioManager(self.Player).Circular_DrawDebug = true
  elseif "false" == bOpenDebug then
    AudioManager(self.Player).Circular_DrawDebug = false
  end
end

function GM_Command:PrintEventsMap()
  AudioManager(self.Player):PrintEventsMap()
end

function GM_Command:PrintAUAForbidTag()
  AudioManager(self.Player):PrintAuANotifyForbidTag()
end

function GM_Command:PrintCurAuActionCount()
  AudioManager(self.Player):PrintCurAuActionCount()
end

function GM_Command:RogueShopTest()
  local UIManager = self:GetGameInstance():GetGameUIManager()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local RougeLikeManager = GWorld.RougeLikeManager
  if not RougeLikeManager then
    return
  end
  local Shop = RougeLikeManager.Shop:Keys()
  local ShopId
  if Shop:Length() > 0 then
    ShopId = Shop[1]
  end
  UIManager:LoadUINew("RougeShop", ShopId)
end

function GM_Command:RougeDetailsTest()
  local UIManager = self:GetGameInstance():GetGameUIManager()
  UIManager:LoadUINew("RougeBag")
end

function GM_Command:ShowRougeManual()
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    PrintTable(Avatar.RougeLike.Manual, 5)
  end
end

function GM_Command:DisableBattleWheel()
  local MyPlayerController = UE4.UGameplayStatics.GetPlayerController(self:GetGameInstance(), 0)
  DebugPrint("gmy@GM_Command:DisableBattleWheel", MyPlayerController.bEnableBattleWheel)
  MyPlayerController.bEnableBattleWheel = false
  if self.Player then
    self.Player:RefreshBattleWheelEnableState()
  end
end

function GM_Command:EnableBattleWheel()
  local MyPlayerController = UE4.UGameplayStatics.GetPlayerController(self:GetGameInstance(), 0)
  DebugPrint("gmy@GM_Command:EnableBattleWheel", MyPlayerController.bEnableBattleWheel)
  MyPlayerController.bEnableBattleWheel = true
  if self.Player then
    self.Player:RefreshBattleWheelEnableState()
  end
end

function GM_Command:FillBattleWheel()
  local Avatar = GWorld:GetAvatar()
  local ResourceList = {
    40001,
    40002,
    40003,
    40011,
    40012,
    40013,
    41001,
    41002,
    41003,
    41004,
    41005,
    41006,
    41007,
    41008,
    41009,
    41010,
    41011,
    41012,
    41013,
    41014
  }
  for Index, ResourceId in ipairs(ResourceList) do
    Avatar:ChangeBattleWheel(1, Index, ResourceId)
  end
end

function GM_Command:PrintBattleWheel()
  local Avatar = GWorld:GetAvatar()
  local Wheels = Avatar.Wheels
  for i = 1, 24 do
    DebugPrint("gmy@GM_Command GM_Command:PrintBattleWheel", i, Wheels[1][i].ResourceId)
  end
end

function GM_Command:AddPet(PetId)
  self:ServerBattleCommand("AddPet", PetId)
end

function GM_Command:AddPetAffix(AffixId)
  self:ServerBattleCommand("AddPetAffix", AffixId)
end

function GM_Command:RemovePet()
  self:ServerBattleCommand("RemovePet")
end

function GM_Command:RemovePetAffix(AffixId)
  self:ServerBattleCommand("RemovePetAffix", AffixId)
end

function GM_Command:GetAllMount()
  UE4.UKismetSystemLibrary.ExecuteConsoleCommand(self, "sgm aamd", nil)
end

function GM_Command:PrintTeammates()
  local Players = self.Player:GetAllTeammates()
  for Index, Player in pairs(Players) do
    DebugPrint("gmy@GM_Command:PrintTeammates", Index, Player:GetName())
  end
end

function GM_Command:PrintPlayers()
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  local Players = GameState:GetAllPlayer()
  for Index, Player in pairs(Players) do
    DebugPrint("gmy@GM_Command:PrintPlayers", Index, Player:GetName())
  end
end

function GM_Command:ShowCountdownToast(TotalTime, WarningTime)
  TotalTime = tonumber(TotalTime)
  WarningTime = tonumber(WarningTime)
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  if UIManager then
    local UI = UIManager:LoadUINew("DungeonCaptureFloat", TotalTime, WarningTime)
    UI:UIStateChange_OnTarget()
  end
end

function GM_Command:AddCountdownTime(Time)
  Time = tonumber(Time)
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  if UIManager then
    local UI = UIManager:GetUIObj("DungeonCaptureFloat")
    UI:AddRemainingTime(Time)
  end
end

function GM_Command:ForceUseSkill(Eid, SkillId)
  if DrawDebugTest then
    local _SkillId = tonumber(SkillId)
    local _OtherPlayerId = tonumber(Eid)
    self.Player:ServerUseSkillTest(_OtherPlayerId, _SkillId)
  end
end

function GM_Command:UnlockMonsterGallery()
  local Avatar = GWorld:GetAvatar()
  for RuleId, GalleryData in pairs(DataMgr.GalleryRule) do
    if not GalleryData.DisableTrainingGround then
      local UnitId = GalleryData.PreferredMonsterId
      Avatar:CheckFirstMonster(UnitId, true)
    end
  end
end

function GM_Command:ShowHudReward(Type, Id, Count)
  local Rewards = {}
  Id = tonumber(Id)
  if "Quest" == Type then
    if DataMgr.QuestChain[Id] == nil or nil == DataMgr.QuestChain[Id].QuestChainReward then
      DebugPrint("QuestChainId is error or QuestChainReward is nil")
      return
    end
    local RewardList = DataMgr.QuestChain[Id].QuestChainReward
    for _, RewardId in pairs(RewardList) do
      local RewardInfo = DataMgr.Reward[RewardId]
      if RewardInfo then
        local Ids = RewardInfo.Id or {}
        local RewardCount = RewardInfo.Count or {}
        local TableName = RewardInfo.Type or {}
        for i = 1, #Ids do
          local ItemId = Ids[i]
          local Count = RewardUtils:GetCount(RewardCount[i])
          local Rarity = ItemUtils.GetItemRarity(ItemId, TableName[i])
          local ItemType = TableName[i]
          local RewardContent = {
            ItemType = ItemType,
            ItemId = ItemId,
            Count = Count,
            Rarity = Rarity
          }
          table.insert(Rewards, RewardContent)
        end
      end
    end
  elseif "Reward" == Type then
    local RewardInfo = DataMgr.Reward[Id]
    local RewardList = {}
    if RewardInfo then
      local RewardIds = RewardInfo.Id or {}
      local RewardCounts = RewardInfo.Count or {}
      local RewardTypes = RewardInfo.Type or {}
      for i = 1, #RewardIds do
        local ItemId = RewardIds[i]
        local Count = RewardUtils:GetCount(RewardCounts[i])
        local Rarity = ItemUtils.GetItemRarity(ItemId, RewardTypes[i])
        local ItemType = RewardTypes[i]
        local RewardContent = {
          ItemType = ItemType,
          ItemId = ItemId,
          Count = Count,
          Rarity = Rarity
        }
        table.insert(Rewards, RewardContent)
      end
    end
  else
    local RewardContent = {
      ItemType = Type,
      ItemId = Id,
      Count = Count,
      Rarity = ItemUtils.GetItemRarity(Id, Type)
    }
    table.insert(Rewards, RewardContent)
  end
  
  local function SortByRarity(a, b)
    return a.Rarity > b.Rarity
  end
  
  table.sort(Rewards, SortByRarity)
  UIUtils.ShowHudReward("测试", Rewards)
end

function GM_Command:FXPriorityTest()
  local path1 = "/Game/Asset/Effect/Niagara/Weapon/Sword/NS_Huipo_RunAttack01_dg_Pro.NS_Huipo_RunAttack01_dg_Pro"
  local path2 = "/Game/Asset/Effect/Niagara/Weapon/Sword/NS_Huipo_RunAttack01_dg_Pro.NS_Huipo_RunAttack01_dg_Pro"
  local path3 = "/Game/Asset/Effect/Niagara/Weapon/Sword/NS_Huipo_RunAttack01_dg_Pro.NS_Huipo_RunAttack01_dg_Pro"
  self.Player.FXComponent:PlayFX(LoadObject(path1), self.Player.Mesh, nil, self.Player:K2_GetActorLocation(), FRotator(0, 0, 0), true, false, false, false, EAttachLocation.KeepWorldPosition, EFXPriorityType.Lowest)
  self.Player:AddTimer(0.1, function()
    self.Player.FXComponent:PlayFX(LoadObject(path2), self.Player.Mesh, nil, self.Player:K2_GetActorLocation() + FVector(0, 300, 0), FRotator(0, 0, 0), true, false, false, false, EAttachLocation.KeepWorldPosition, EFXPriorityType.Dead)
  end, false, 0, "FXTest1", false)
  self.Player:AddTimer(0.2, function()
    self.Player.FXComponent:PlayFX(LoadObject(path3), self.Player.Mesh, nil, self.Player:K2_GetActorLocation() + FVector(0, 500, 0), FRotator(0, 0, 0), true, false, false, false, EAttachLocation.KeepWorldPosition, EFXPriorityType.Born)
  end, false, 0, "FXTest2", false)
end

local FXPriorityTest_CharName = {
  "Baiheng",
  "Feina",
  "Haier",
  "Heitao",
  "Landi",
  "Linen",
  "Maer",
  "Nvzhu",
  "Saiqi",
  "Shuimu",
  "Songlu",
  "Xibi",
  "Xier",
  "Yeer",
  "Yuming",
  "Zhangyu"
}
local AllFXTestObj = {}

function GM_Command:FXPriorityTest_Char(Index)
  local FXPreloadGameInstanceSubsystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self.Player, UFXPreloadGameInstanceSubsystem)
  local PlayerLoc = self.Player:K2_GetActorLocation()
  local XBiasDis = FVector(100, 0, 0)
  local XBiasCount = 0
  local YBiasDis = FVector(0, 100, 0)
  local YBiasCount = 0
  
  local function PlayCharFX(Name)
    if not Name then
      return
    end
    FXPreloadGameInstanceSubsystem:PreloadCharacterFX(Name)
    local CharacterNiagaras = FXPreloadGameInstanceSubsystem.CharacterNiagaraSystems:ToArray()
    for key, Obj in pairs(CharacterNiagaras) do
      local FXObj = self.Player.FXComponent:PlayFX(Obj, self.Player.Mesh, nil, PlayerLoc, FRotator(0, 0, 0), true, false, false, false, EAttachLocation.KeepWorldPosition, EFXPriorityType.Lowest)
      table.insert(AllFXTestObj, FXObj)
      XBiasCount = XBiasCount + 1
    end
    YBiasCount = YBiasCount + 1
  end
  
  if Index and tonumber(Index) > 0 then
    local Name = FXPriorityTest_CharName[tonumber(Index)]
    PlayCharFX(Name)
  else
    for idx, Name in pairs(FXPriorityTest_CharName) do
      PlayCharFX(Name)
    end
  end
end

function GM_Command:ClearFXTest()
  for _, FXObj in pairs(AllFXTestObj) do
    if IsValid(FXObj) then
      UE4.UCharacterFunctionLibrary.DeactivateNiagaraImmediately(FXObj)
    end
  end
  AllFXTestObj = {}
  self:ManualGC()
end

function GM_Command:PrintAllFXPath()
  local Folder = "Asset/Effect/Niagara/"
  local PreloadSystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self.Player, UE4.URolePreloadGameInstanceSubsystem)
  local _, NiagaraPaths = PreloadSystem.GetFolderAssetPaths(Folder)
  for _, path in ipairs(NiagaraPaths:ToTable()) do
    print(_G.LogTag, path)
  end
end

function GM_Command:LevelFXTest(Path)
  self.Player.FXComponent:SpawnFXAtLocation_Level(Path, "Test", true, self.Player:K2_GetActorLocation())
  self.Player.FXComponent:SpawnFXAtLocation_Level(Path, "Test", true, self.Player:K2_GetActorLocation())
  
  local function cb(obj)
    print(_G.LogTag, "------------", obj)
  end
end

function GM_Command:FXPriorityTest_One(Path, Count)
  if not Path then
    return
  end
  for _, FXObj in pairs(AllFXTestObj) do
    if IsValid(FXObj) then
      UE4.UCharacterFunctionLibrary.DeactivateNiagaraImmediately(FXObj)
    end
  end
  AllFXTestObj = {}
  local Asset = LoadObject(Path)
  Count = Count or 30
  for i = 1, Count do
    local FXObj = self.Player.FXComponent:PlayFX(Asset, self.Player.Mesh, nil, self.Player:K2_GetActorLocation(), FRotator(0, 0, 0), true, false, false, false, EAttachLocation.KeepWorldPosition, EFXPriorityType.Lowest)
    table.insert(AllFXTestObj, FXObj)
  end
end

function GM_Command:CharacterTag()
  DebugPrint("Tianyi@ CurrentTag: " .. self.Player:GetCharacterTag())
end

function GM_Command:CalcAttrOpt(Value)
  local NumValue = tonumber(Value)
  if not NumValue then
    return
  end
  local AttributesSetSubSystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(GWorld.GameInstance, UAttributesSetSubsystem:StaticClass())
  if 0 == NumValue then
    AttributesSetSubSystem:SwitchCalcAttrOptimization(false)
  elseif 1 == NumValue then
    AttributesSetSubSystem:SwitchCalcAttrOptimization(true)
  end
end

function GM_Command:IsQuestChainLock(QuestChainId)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  if Avatar:IsQuestChainLock(tonumber(QuestChainId)) then
    DebugPrint("Lock", QuestChainId)
  else
    DebugPrint("Not Lock", QuestChainId)
  end
end

function GM_Command:IsQuestChainUnlock(QuestChainId)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  if Avatar:IsQuestChainUnlock(tonumber(QuestChainId)) then
    DebugPrint("UnLock", QuestChainId)
  else
    DebugPrint("Not UnLock", QuestChainId)
  end
end

function GM_Command:MonsterSpawnPointDistributeLogicTest()
  AMonsterSpawn.GMTestDistributedMonsterLogic(self.Player)
end

function GM_Command:UMGAnimationsTime(WidgetPath)
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  UWidgetLayoutLibrary.RemoveAllWidgets(GameInstance)
  local NewWidget = UIManager:CreateWidget(WidgetPath, true)
  if nil == NewWidget then
    ScreenPrint("can not find Widget")
    return
  end
  local AllAnimations = UE4.UUIFunctionLibrary.GetAllAnimationOfUserWidget(NewWidget)
  for _UIName, TargetAnimation in pairs(AllAnimations) do
    local AnimationTime = TargetAnimation:GetEndTime()
    DebugPrint("UMGAnimationsTime Widget:", WidgetPath, "AnimationName: ", _UIName, "Time: ", AnimationTime)
  end
end

function GM_Command:EMPlayWidgetAnimation(WidgetPath, AnimName)
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  UWidgetLayoutLibrary.RemoveAllWidgets(GameInstance)
  local NewWidget = UIManager:CreateWidget(WidgetPath, true)
  if nil == NewWidget then
    ScreenPrint("can not find Widget")
    return
  end
  local AllAnimations = UE4.UUIFunctionLibrary.GetAllAnimationOfUserWidget(NewWidget)
  local TargetAnimation = AllAnimations:Find(AnimName)
  if nil == TargetAnimation then
    ScreenPrint("can not find Animation")
    return
  end
  EMUIAnimationSubsystem:EMPlayAnimation(NewWidget, TargetAnimation)
end

function GM_Command:HideAllUI(IsHide)
  local HideUI = true
  if "0" == IsHide then
    HideUI = false
  end
  local GameInstance = self:GetGameInstance()
  GameInstance.ImmersionModel = HideUI
  local UIManager = GameInstance:GetGameUIManager()
  UIManager:HideAllUI(HideUI, "DefaultTag", true)
end

function GM_Command:PlayUMGAnimation(WidgetPath, Times, AnimName, CreatCount)
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  UWidgetLayoutLibrary.RemoveAllWidgets(GameInstance)
  if nil == CreatCount then
    CreatCount = 1
  end
  for i = 1, CreatCount do
    local NewWidget = UIManager:CreateWidget(WidgetPath, true)
    if nil == NewWidget then
      ScreenPrint("can not find Widget")
      return
    end
    if nil == Times then
      Times = 1
    end
    local AllAnimations = UE4.UUIFunctionLibrary.GetAllAnimationOfUserWidget(NewWidget)
    if nil == AnimName then
      local co
      co = coroutine.create(function()
        for i = 1, Times do
          for _UIName, TargetAnimation in pairs(AllAnimations) do
            DebugPrint("Play Current Animation ", _UIName)
            local _, Proxy = UWidgetAnimationPlayCallbackProxy.CreatePlayAnimationProxyObject(nil, NewWidget, TargetAnimation, 0, 1, 0)
            Proxy.Finished:Add(self, function()
              coroutine.resume(co)
            end)
            coroutine.yield()
          end
        end
      end)
      coroutine.resume(co)
    else
      local TargetAnimation = AllAnimations:Find(AnimName)
      if nil == TargetAnimation then
        ScreenPrint("can not find Animation")
        return
      end
      local co
      co = coroutine.create(function()
        for i = 1, Times do
          DebugPrint("Play Animation ", AnimName, " Times: ", i)
          local _, Proxy = UWidgetAnimationPlayCallbackProxy.CreatePlayAnimationProxyObject(nil, NewWidget, TargetAnimation, 0, 1, 0)
          Proxy.Finished:Add(self, function()
            coroutine.resume(co)
          end)
          coroutine.yield()
        end
      end)
      coroutine.resume(co)
    end
  end
end

function GM_Command:obj()
  URuntimeCommonFunctionLibrary.LogMaximumUObject()
end

function GM_Command:SwitchSurvivalValueChange()
  if IsStandAlone(self:GetGameInstance()) then
    local GameInstance = self:GetGameInstance()
    local Player = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
    local GameState = UE4.UGameplayStatics.GetGameState(Player)
    if not Player then
      return
    end
    if Player.AddSurvivalValueTimer then
      Player:RemoveTimer(Player.AddSurvivalValueTimer)
      Player.AddSurvivalValueTimer = nil
    end
    Player.AddSurvivalValueTimer = Player:AddTimer(1, function()
      GameState:SetSurvivalValue(GameState.SurvivalValue + 100)
    end, true)
  else
    self:DedicatedServerCommand("SwitchSurvivalValueChange")
  end
end

function GM_Command:CreateMonstersBatches(list, number, level)
  local result = {}
  for word in string.gmatch(list, "([^,]+)") do
    table.insert(result, word)
  end
  for _, i in pairs(result) do
    self:ServerBattleCommand("CreateMonster", self.Player.Eid, i, number, level, "StaticCreator")
  end
end

function GM_Command:CutToughnessValue(Value)
  Value = Value and tonumber(Value) or 1000000
  self:ServerBattleCommand("CutToughnessValue", self.Player.Eid, Value)
  local _Battle = Battle(self.Player)
  if _Battle then
    _Battle:SetGMCuttoughnessValue(Value)
  end
end

function GM_Command:PrintCurrentTaskGuideInfo()
  DebugPrint("PrintCurrentTaskGuideInfo start===")
  local UIMgr = UIManager(self:GetGameInstance())
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self:GetGameInstance(), 0)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local GuidePointLocData = require("BluePrints.UI.TaskPanel/QuestGuidePointLocData")
  local PlayerRegionId
  PlayerRegionId = Avatar.CurrentRegionId
  DebugPrint("PlayerRegionId:", PlayerRegionId)
  DebugPrint("PlayerLoc:", Player:k2_GetActorLocation())
  local Objs = MissionIndicatorManager:GetAllIndicatorUIObjs()
  if not IsEmptyTable(Objs) then
    local Index = 1
    for Name, Obj in pairs(Objs) do
      DebugPrint("========================")
      local ShowText = "折叠"
      if Obj.Visibility ~= UE4.ESlateVisibility.Collapsed and Obj.Guide_Node.Visibility == UE4.ESlateVisibility.SelfHitTestInvisible then
        ShowText = "显示"
      end
      local STLNodeId = 0
      if Obj.GuideInfoCache and Obj.GuideInfoCache.QuestNode and Obj.GuideInfoCache.QuestNode.QuestId then
        STLNodeId = Obj.GuideInfoCache.QuestNode.QuestId
      end
      DebugPrint("Indicator[" .. Index .. "]：" .. ShowText)
      DebugPrint("WidgetName:", Name)
      DebugPrint("STLIndicatorType:", Obj.STLIndicatorType)
      if Obj.GuideInfoCache then
        DebugPrint("QuestChainId:", Obj.CurGuideChainId, " STLNode:", STLNodeId)
        DebugPrint("PointType", Obj.GuideInfoCache.PointType, "TargetPointName:", Obj.GuideInfoCache.PointName, "MapPointName:", Obj.GuideInfoCache.PointOrStaticCreatorName)
        DebugPrint("Location:", Obj.TargetPointPos)
        DebugPrint("TaskRegionId:", Obj.TaskRegionId)
        if GuidePointLocData[Obj.GuideInfoCache.PointOrStaticCreatorName] then
          local Data = GuidePointLocData[Obj.GuideInfoCache.PointOrStaticCreatorName]
          DebugPrint("GuidePointLocData: X:", Data.X, ",Y:", Data.Y, ",Z:", Data.Z, ",R:", Data.R, ",SubRegionId:", Data.SubRegionId)
        else
          DebugPrint("GuidePointLocData is nil")
        end
      end
      DebugPrint("========================")
      Index = Index + 1
    end
  end
  DebugPrint("PrintCurrentTaskGuideInfo end===")
end

function GM_Command:SetTaskGuidePointDebugMode(InNumger)
  local UIMgr = UIManager(GWorld.GameInstance)
  local Objs = MissionIndicatorManager:GetAllIndicatorUIObjs()
  if not IsEmptyTable(Objs) then
    for Name, Obj in pairs(Objs) do
      if 1 == tonumber(InNumger) then
        Obj.IsDebugMode = true
      else
        Obj.IsDebugMode = false
      end
    end
  end
end

function GM_Command:PrintAllAssetPath(EObjectType, UnitId)
  local _ObjType = tonumber(EObjectType)
  local _Id = tonumber(UnitId)
  local MeshNum = 0
  local MontageNum = 0
  local WeaponNum = 0
  local PreloadSystem = UE4.USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self.Player, UE4.URolePreloadGameInstanceSubsystem)
  DebugPrint("Montage:")
  local Temp = PreloadSystem:CommonPrepareAllBattleMontage(_ObjType, _Id)
  for _, Path in pairs(Temp) do
    MeshNum = MeshNum + 1
    DebugPrint(Path:GetOriginPath())
  end
  DebugPrint("Mesh:")
  Temp = PreloadSystem:CommonPrepareAllMesh(_ObjType, _Id)
  for _, Path in pairs(Temp) do
    MontageNum = MontageNum + 1
    DebugPrint(Path:GetOriginPath())
  end
  DebugPrint("Weapon:")
  local WeaponTags = {}
  for k, _ in pairs(DataMgr.WeaponTag) do
    table.insert(WeaponTags, k)
  end
  Temp = PreloadSystem:CommonPrepareAllWeaponMontage(WeaponTags, _ObjType, _Id)
  for _, Path in pairs(Temp) do
    WeaponNum = WeaponNum + 1
    DebugPrint(Path:GetOriginPath())
  end
  DebugPrint("End!!! Find MeshNum = ", MeshNum, " MontageNum = ", MontageNum, " Weapon = ", WeaponNum)
end

function GM_Command:PrintAllPreloadCacheInfo()
  UCharPreloadEMComponent.PrintAllCacheDebugInfo()
  URolePreloadGameInstanceSubsystem.PrintAllDebugInfo()
end

function GM_Command:PrintDynamicEventInfo(Id)
  local ClientEventUtils = require("BluePrints.Common.ClientEvent.ClientEventUtils")
  local Message = ClientEventUtils.GetDynEventInfo(Id)
  URuntimeCommonFunctionLibrary.AddOnScreenDebugMessage(-1, 5, FColor(255, 255, 255), Message, false, FVector2D(1, 1))
  DebugPrint(Message)
end

function GM_Command:UseMobileUnitBudget(bEnable)
  local bUse = 0 ~= tonumber(bEnable or 0)
  local UnitBudgetMgr = USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self.Player, UUnitBudgetAllocatorSubsystem)
  if UnitBudgetMgr then
    UnitBudgetMgr.bUseMobile = bUse
  end
  local MeshLODBudgetMgr = USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self.Player, UUnitMeshLODBudgetSubsystem)
  if MeshLODBudgetMgr then
    MeshLODBudgetMgr.bUseMobile = bUse
  end
  local HiddenBudgetMgr = USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self.Player, UUnitHiddenBudgetSubsystem)
  if HiddenBudgetMgr then
    HiddenBudgetMgr.bUseMobile = bUse
  end
end

function GM_Command:DebugTickUnitBudget()
  local UnitBudgetMgr = USubsystemBlueprintLibrary.GetGameInstanceSubsystem(self.Player, UUnitBudgetAllocatorSubsystem)
  if UnitBudgetMgr then
    UnitBudgetMgr:Debug_TickUnitBudget()
  end
end

function GM_Command:OpenMonsterDebug()
  local Battle = UIManager(GWorld.GameInstance):GetUIObj("BattleMain")
  Battle.TakeAimIndicator.bOpenMonsterDebug = not Battle.TakeAimIndicator.bOpenMonsterDebug
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "EnableGDT")
end

function GM_Command:CrashTest(CrashName)
  CrashName = CrashName or "IllegalAccess"
  ScreenPrint("CrashTest CrashTest CrashTest", CrashName)
  URuntimeCommonFunctionLibrary.CrashTest(CrashName)
end

function GM_Command:EnableSkillPrediction()
  GM_Command.bEnableSkillPrediction = not Battle(self.Player).bEnableSkillPrediction
  Battle(self.Player).bEnableSkillPrediction = GM_Command.bEnableSkillPrediction
  self:ServerBattleCommand("EnableSkillPrediction", GM_Command.bEnableSkillPrediction)
end

function GM_Command:ForceSimPredictionFailed()
  GM_Command.bSimPredictionFailed = not Battle(self.Player).bSimPredictionFailed
  Battle(self.Player).bSimPredictionFailed = GM_Command.bSimPredictionFailed
  DebugPrint("gmy@GM_Command GM_Command:ForceSimPredictionFailed", GM_Command.bSimPredictionFailed)
  self:ServerBattleCommand("ForceSimPredictionFailed", GM_Command.bSimPredictionFailed)
end

function GM_Command:PrintPredictionDebugInfo(EidStr)
  if self.Player then
    if EidStr then
      local Eid = tonumber(EidStr)
      local Entity = Battle(self.Player):GetEntity(Eid)
      if Entity and Entity.PrintPredictionDebugInfo then
        Entity:PrintPredictionDebugInfo()
      end
    else
      self.Player:PrintPredictionDebugInfo()
    end
  end
end

function GM_Command:SetGamepad(KeySet)
  local GameInstance = self:GetGameInstance()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  if Player then
    Player:SwitchGamepadSet(tonumber(KeySet))
  end
end

function GM_Command:PrintBattleHistory(Verbosity, ...)
  Verbosity = Verbosity and tonumber(Verbosity) or 0
  local Tags = {
    ...
  }
  local Filter = UE4.FBattleHistoryFilter()
  if Verbosity and 1 == Verbosity then
    Filter.Verbosity = UE4.EBattleRecordVerbosity.Verbose
  else
    Filter.Verbosity = UE4.EBattleRecordVerbosity.Normal
  end
  for _, Tag in ipairs(Tags) do
    Filter.TargetTags:Add(Tag)
  end
  Battle(self.Player):BP_PrintBattleHistory(Filter)
end

function GM_Command:ShowGetItemsTip(Type, Islose)
  local Params = {}
  Params.InfoDataList = {}
  if "Blessing" == Type then
    table.insert(Params.InfoDataList, DataMgr.RougeLikeBlessing[505])
  else
    table.insert(Params.InfoDataList, DataMgr.RougeLikeTreasure[14201])
    table.insert(Params.InfoDataList, DataMgr.RougeLikeTreasure[10102])
    table.insert(Params.InfoDataList, DataMgr.RougeLikeTreasure[10103])
  end
  if Islose then
    Params.Islose = true
  else
    Params.Islose = false
  end
  Params.ItemId = 101
  Params.OldLevel = 1
  Params.NewLevel = 2
  UIManager(self):LoadUINew(UIConst.GetItemsTip, Params)
end

function GM_Command:TestTriggerAbyssOnEnd()
  self.AbyssLogicServerInfo = {}
  self.AbyssLogicServerInfo.AbyssLevelId = 3
  self.AbyssLogicServerInfo.AbyssId = 1012
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local AbyssInfo = Avatar.Abysses[self.AbyssLogicServerInfo.AbyssId]
  if not AbyssInfo then
    return
  end
  local AbyssLevelInfo = AbyssInfo.AbyssLevelList[self.AbyssLogicServerInfo.AbyssLevelId]
  if not AbyssLevelInfo then
    return
  end
  local IsPassed = AbyssLevelInfo:IsAbyssLevelPass()
  if IsPassed then
    return
  end
  local AbyssLevel = DataMgr.AbyssLevel
  local PreLevel = self.AbyssLogicServerInfo.AbyssLevelId
  local NowLevel = PreLevel + 1
  local DungeonId1 = AbyssLevel[PreLevel].AbyssDungeon1
  local NewDungeon1BuffIds = {}
  local NewDungeon2BuffIds = {}
  if DungeonId1 then
    local PreDungeon1BuffIds = {}
    local NowDungeon1BuffIds = {}
    if AbyssLevel[NowLevel] then
      local NowDungeonId1 = AbyssLevel[NowLevel].AbyssDungeon1
      NowDungeon1BuffIds = DataMgr.AbyssDungeon[NowDungeonId1].AbyssBuffID
    end
    if AbyssLevel[PreLevel] then
      do
        local PreDungeonId1 = AbyssLevel[PreLevel].AbyssDungeon1
        PreDungeon1BuffIds = DataMgr.AbyssDungeon[PreDungeonId1].AbyssBuffID
      end
    end
    for _, Buff2Id in pairs(NowDungeon1BuffIds) do
      local Isfind = false
      for _, Buff1Id in pairs(PreDungeon1BuffIds) do
        if Buff2Id == Buff1Id then
          Isfind = true
          goto lbl_85
        end
      end
      ::lbl_85::
      if not Isfind then
        table.insert(NewDungeon1BuffIds, Buff2Id)
      end
    end
  end
  local DungeonId2 = AbyssLevel[PreLevel].AbyssDungeon2
  if DungeonId2 then
    local PreDungeon2BuffIds = {}
    local NowDungeon2BuffIds = {}
    if AbyssLevel[NowLevel] then
      local NowDungeonId2 = AbyssLevel[NowLevel].AbyssDungeon2
      NowDungeon2BuffIds = DataMgr.AbyssDungeon[NowDungeonId2].AbyssBuffID
    end
    if AbyssLevel[PreLevel] then
      do
        local PreDungeonId2 = AbyssLevel[PreLevel].AbyssDungeon2
        PreDungeon2BuffIds = DataMgr.AbyssDungeon[PreDungeonId2].AbyssBuffID
      end
    end
    for _, Buff2Id in pairs(NowDungeon2BuffIds) do
      local Isfind = false
      for _, Buff1Id in pairs(PreDungeon2BuffIds) do
        if Buff2Id == Buff1Id then
          Isfind = true
          goto lbl_138
        end
      end
      ::lbl_138::
      if not Isfind then
        table.insert(NewDungeon2BuffIds, Buff2Id)
      end
    end
  end
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail("AbyssEntry1")
  local HasNew = false
  for _, Value in ipairs(NewDungeon1BuffIds) do
    local CacheKey = tostring(Value)
    if not CacheDetail[self.AbyssLogicServerInfo.AbyssId] then
      CacheDetail[self.AbyssLogicServerInfo.AbyssId] = {}
    end
    if not CacheDetail[self.AbyssLogicServerInfo.AbyssId][CacheKey] then
      CacheDetail[self.AbyssLogicServerInfo.AbyssId][CacheKey] = true
      HasNew = true
    end
  end
  if HasNew then
    ReddotManager.IncreaseLeafNodeCount("AbyssEntry1")
  end
  HasNew = false
  CacheDetail = ReddotManager.GetLeafNodeCacheDetail("AbyssEntry2")
  for _, Value in ipairs(NewDungeon2BuffIds) do
    local CacheKey = tostring(Value)
    if not CacheDetail[self.AbyssLogicServerInfo.AbyssId] then
      CacheDetail[self.AbyssLogicServerInfo.AbyssId] = {}
    end
    if not CacheDetail[self.AbyssLogicServerInfo.AbyssId][CacheKey] then
      CacheDetail[self.AbyssLogicServerInfo.AbyssId][CacheKey] = true
      HasNew = true
    end
  end
  if HasNew then
    ReddotManager.IncreaseLeafNodeCount("AbyssEntry2")
  end
end

function GM_Command:ShowUpgradeTip(Id, BeforeLevel)
  local Params = {}
  Params.ItemId = 105
  Params.OldLevel = 1
  Params.NewLevel = 2
  UIManager(self):LoadUINew(UIConst.UpgradeTip, Params)
end

function GM_Command:ForceStartDynQuest(DynQuestId)
  if DynQuestId then
    local DynQuest = DataMgr.DynQuest[tonumber(DynQuestId)]
    local RegionId = DynQuest.RegionId
    local TriggerBoxID = DynQuest.TriggerBoxID
    local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
    local SubRegionId
    if DataMgr.Region and DataMgr.Region[RegionId] then
      local SubRegions = DataMgr.Region[RegionId].IsRandom
      if SubRegions then
        SubRegionId = SubRegions[1]
      end
    end
    if GameMode and SubRegionId then
      if DataMgr.DispatchUI[tonumber(DynQuestId)] then
        local TeleportPoint = DataMgr.DispatchUI[tonumber(DynQuestId)].TeleportPointPos
        if TeleportPoint then
          SubRegionId = DataMgr.DynQuest[tonumber(DynQuestId)].SubRegionId
          GameMode:HandleLevelDeliver(UE4.EModeType.ModeRegion, SubRegionId, TeleportPoint, nil, nil, true)
          return
        end
      end
      local Player = UE4.UGameplayStatics.GetPlayerCharacter(GameMode, 0)
      local Avatar = GWorld:GetAvatar()
      if not Avatar then
        return
      end
      
      local function TelCallBack(...)
        local ClientEventUtils = require("BluePrints.Common.ClientEvent.ClientEventUtils")
        ClientEventUtils:StartDynamicEvent(tonumber(DynQuestId))
        local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
        if not GameState then
          return
        end
        local GameMode = UE4.UGameplayStatics.GetGameMode(GWorld.GameInstance)
        local StaticCreator = GameState.StaticCreatorMap:FindRef(TriggerBoxID)
        if StaticCreator then
          local Player = UE4.UGameplayStatics.GetPlayerCharacter(GWorld.GameInstance, 0)
          local WCSubsystem = GameMode:GetWCSubSystem()
          if not WCSubsystem then
            return
          end
          local TargetTransform = StaticCreator:GetTransform()
          TargetTransform.Translation = UE4.UNavigationFunctionLibrary.ProjectPointToNavigation3D(TargetTransform.Translation, WCSubsystem)
          WCSubsystem:RequestAsyncTravel(Player, TargetTransform, {
            Player,
            function()
            end
          })
        end
      end
      
      if Avatar:GetCurrentRegionId() ~= SubRegionId then
        Avatar:StartJumpRegion(SubRegionId, TelCallBack)
        self:SkipRegion(1, SubRegionId, 1)
      else
        TelCallBack()
      end
    end
  else
  end
end

function GM_Command:CompleteAllDispatchCondion()
  for DispatchId, Dispatch in pairs(DataMgr.Dispatch) do
    self:CompleteSingleCondition(Dispatch.DispatchCondition)
  end
end

function GM_Command:TractedMonsterToPlayer(Speed, Time)
  local _Speed = tonumber(Speed) or 2000
  local _Time = tonumber(Time) or 500000
  local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
  local Eids = TArray(0)
  for _, Mon in pairs(GameMode.EMGameState.MonsterMap) do
    Eids:Add(Mon.Eid)
  end
  URuntimeCommonFunctionLibrary.TractionActorsToCenter(ESourceTags.Skill, self.Player:K2_GetActorLocation(), _Speed, _Time, Eids, self.Player)
end

function GM_Command:TestTractedPlayer(Speed, Time)
  local _Speed = tonumber(Speed) or 200
  local _Time = tonumber(Time) or 500000
  local Eids = TArray(0)
  Eids:Add(self.Player.Eid)
  local Center = self.Player:K2_GetActorLocation()
  URuntimeCommonFunctionLibrary.TractionActorsToCenter(ESourceTags.Skill, Center, _Speed, _Time, Eids, self.Player)
end

function GM_Command:SkipAngling(bSkip)
  if not _G.bSkipAngling and bSkip then
    _G.bSkipAngling = true
  elseif _G.bSkipAngling and not bSkip then
    _G.bSkipAngling = false
  end
end

function GM_Command:ShowRegionmapPane(bEnabled)
  _G.ShowRegionmapPane = "1" == bEnabled
end

function GM_Command:SSRPlaySequence(RecorderId, StateId)
  local GameMode = UE.UGameplayStatics.GetGameMode(self.Player)
  if GameMode.LevelSequenceStateRecorder then
    GameMode.LevelSequenceStateRecorder:PlaySequence(tonumber(RecorderId), tonumber(StateId))
  end
end

function GM_Command:StartFlow(Owner, FlowAsset)
  Owner = Owner or self.Player
  FlowAsset = FlowAsset or LoadObject("/Game/Dialogue/SpecialSideStory/2002/200234/510122.510122")
  if UE.UEMFlowFunctionLibrary then
    local FlowSubsystem = UE.UEMFlowFunctionLibrary.GetFlowSubsystem(self.Player)
    if FlowSubsystem then
      FlowSubsystem:StartRootFlow(Owner, FlowAsset)
    end
  end
end

function GM_Command:StopFlow(Owner, FlowAsset)
  Owner = Owner or self.Player
  FlowAsset = FlowAsset or LoadObject("/Game/TestFlowAsset.TestFlowAsset")
  if UE.UEMFlowFunctionLibrary then
    local FlowSubsystem = UE.UEMFlowFunctionLibrary.GetFlowSubsystem(self.Player)
    if FlowSubsystem then
      FlowSubsystem:StopRootFlow(Owner, FlowAsset)
    end
  end
end

function GM_Command:NewDeputeTest()
  Const.IsOpenNewDepute = true
end

function GM_Command:PrintCharModVolume()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  for CharUuid, Char in pairs(Avatar.Chars) do
    DebugPrint("ZJT_ 11111111 PrintCharModVolume ", Char.CharId, Char:GetModVolume(), Char.ModVolume, Char.ExtralModVolume or 0)
  end
end

function GM_Command:DetectiveMinigame(type, Id)
  if "UnlockQuestion" == type then
    local Avatar = GWorld:GetAvatar()
    if Avatar then
      Avatar:DetectiveQuestionUnlockQuestion(tonumber(Id))
    end
  elseif "UnlockAnswer" == type then
    local Avatar = GWorld:GetAvatar()
    if Avatar then
      Avatar:DetectiveQuestionUnlockAnswer(tonumber(Id))
    end
  elseif "OpenUI" == type then
    local UIManager = self:GetGameInstance():GetGameUIManager()
    UIManager:LoadUINew("DetectiveMinigame")
  elseif "OpenDetailUI" == type then
    UIManager(self):LoadUINew("DetectiveReasoningAni", function()
      UIManager(self):LoadUINew("DetectiveReasoningDetail", Id)
    end)
  end
end

function GM_Command:DetectiveReasoningAni(QuestionId)
  QuestionId = tonumber(QuestionId)
  local Question = QuestionId and DataMgr.DetectiveQuestion[QuestionId]
  if not Question then
    ScreenPrint("DetectiveReasoningAni 推理问题不存在 QuestionId: " .. tostring(QuestionId))
    return
  end
  local ImagePath = Question.ReasoningImagePath
  if not ImagePath or "" == ImagePath then
    ImagePath = "未配置，显示主角图"
  end
  ScreenPrint("DetectiveReasoningAni QuestionId: " .. QuestionId .. " 推理图片: " .. ImagePath)
  local GameUIManager = UIManager(self)
  GameUIManager:LoadUINew("DetectiveMinigame")
  GameUIManager:LoadUINew("DetectiveReasoningAni", {}, false, QuestionId)
end

function GM_Command:ToggleNewSettlementCamera()
  local GameInstance = GWorld.GameInstance
  GameInstance.UseNewSettlementCamera = not GameInstance.UseNewSettlementCamera
  DebugPrint("NewSettlementCamera:", GameInstance.UseNewSettlementCamera and "开" or "关")
  ScreenPrint("NewSettlementCamera: " .. (GameInstance.UseNewSettlementCamera and "开" or "关"))
end

function GM_Command:CommonActivitySettlement()
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local Params = {
    LevelScore = 500,
    IsWin = true,
    LevelTitle = "关卡标题",
    Text_Title = "标题文本",
    Text_GetReward = "获得奖励111",
    TitleColor = UE4.UUIFunctionLibrary.StringToSlateColor("FFFF00"),
    ScoreLineColor = UE4.UUIFunctionLibrary.StringToSlateColor("FFFF00"),
    ActivityId = 1030103
  }
  Params.ScoreInfo = {
    {
      text = "通关时达到12300",
      isFinish = true
    },
    {
      text = "通关时达到21330",
      isFinish = false
    },
    {
      text = "通关时达到31330",
      isFinish = true
    },
    {
      text = "通关时达到12",
      isFinish = true
    },
    {
      text = "通关时达到210",
      isFinish = false
    },
    {
      text = "通关时达到3130",
      isFinish = true
    }
  }
  Params.RewardIds = {
    1016,
    1017,
    1018
  }
  
  function Params.ExitCallback()
    local UIManager = GWorld.GameInstance:GetGameUIManager()
    UIManager:ShowUITip("CommonToastMain", GText("Minigame_Textmap_100305"))
  end
  
  UIManager:LoadUINew("ActivitySettlement", Params)
end

function GM_Command:EnterTiaoPinGame()
  UIManager(GWorld.GameInstance):LoadUINew("TiaoPin")
end

function GM_Command:PinAttr(AttrName, Eid)
  if nil ~= Eid then
    local Panel = UIManager(self.Player):LoadUI(UIConst.ATTRDEBUGPANEL, "AttrDebugPanel", UIConst.ZORDER_ABOVE_ALL)
    Panel:AddAttrWatcher(AttrName, Eid)
  end
  local PinAttrOverHead = require("BluePrints.UI.GMInterface.PinAttrOverHead")
  PinAttrOverHead.Toggle(self.Player, AttrName)
end

function GM_Command:ShowEids()
  local function _ShowEids(IsShow)
    local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
    
    local PlayerLoc = self.Player:K2_GetActorLocation()
    for _, Target in pairs(Battle(self.Player).Entities) do
      if Target.IsCharacter and Target:IsCharacter() then
        local Comp = Target:GetComponentByClass(UCharDebugWidgetComponent:StaticClass())
        if not Comp then
          local BPClass = LoadClass("/Game/BluePrints/ScreenDebug/BP_ScreenDebugComponent.BP_ScreenDebugComponent")
          Comp = Target:AddComponentByClass(BPClass, false, UE4.FTransform(), false)
          Comp:SetHiddenInGame(true)
        end
        if Comp then
          if IsShow and Comp.bHiddenInGame then
            local TargetLoc = Target:K2_GetActorLocation()
            local Dis = FVector.Dist(PlayerLoc, TargetLoc)
            if Dis < 1000 then
              Comp:SetHiddenInGame(false)
              Comp:K2_AttachTo(Target:K2_GetRootComponent(), "None", EAttachLocation.SnapToTargetIncludingScale, false)
              Comp:K2_SetRelativeLocation(FVector(0, 0, 150), false, nil, false)
              Comp:SetWidgetSpace(UE4.EWidgetSpace.Screen)
              Comp:AddDebugTEXT("Eid", "Eid:" .. tostring(Target.Eid))
            end
          elseif not IsShow and not Comp.bHiddenInGame then
            Comp:SetHiddenInGame(true)
          end
        end
      end
    end
    if self.IsShowingEids then
      self.IsShowingEids = nil
    else
      self.IsShowingEids = true
    end
  end
  
  if self.IsShowingEids then
    self.Player:RemoveTimer("ShowEidsTimer")
    _ShowEids(false)
  else
    _ShowEids(true)
    self.Player:AddTimer(1, function()
      _ShowEids(true)
    end, true, 0, "ShowEidsTimer")
  end
end

function GM_Command:OpenWalnutRewardDialog(Id)
  if not UIManager(self):GetUIObj("WalnutRewardDialog") then
    self.DetailWidget = UIManager(self):LoadUINew("WalnutRewardDialog", tonumber(Id))
  end
end

function GM_Command:VerifyArrayTest()
  local GameInstance = GWorld.GameInstance
  GameInstance:GmChangeVerifyArray()
end

function GM_Command:FloatVerifyArrayTest()
  local GameInstance = GWorld.GameInstance
  GameInstance:GmChangeFloatVerifyArray()
end

function GM_Command:CreateSquad(SquadName)
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  Avatar:CallServerMethod("GMCreateSquad", SquadName)
end

function GM_Command:QuitGame(bForce)
  if bForce then
    GWorld.GameInstance.ForceQuitGame()
  else
    UKismetSystemLibrary.QuitGame(self.Player, nil, EQuitPreference.Quit, false)
  end
end

function GM_Command:SyncTest()
  local Paths = {
    "/Game/AssetDesign/Char/Monster/Jt_Pizhuo/BP_Mon_Jt_Pizhuo.BP_Mon_Jt_Pizhuo",
    "AnimBlueprint'/Game/AssetDesign/Char/Monster/Jt_Pizhuo/ABP_Mon_Jt_Pizhuo.ABP_Mon_Jt_Pizhuo_C'",
    "/Game/AssetDesign/AI/Monster/Jt_Pizhuo/BT_7Pizhuo.BT_7Pizhuo",
    "/Game/AssetDesign/Weapon/Monster/Melee/BP_Jt_Pizhuo.BP_Jt_Pizhuo",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Mesh/JT_Pizhuo_Physics",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Mesh/Jt_Pizhuo_SM",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Mesh/JT_Pizhuo_WP02_Physics",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Mesh/JT_Pizhuo_WP02_SM",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Mesh/JT_Pizhuo_WP_SK",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Mesh/JT_Pizhuo_WP_SM",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Mesh/JT_Pizhuo_WP_SM_Physics",
    "/Game/Asset/Char/Monster/Common/Part/Mesh/JT_Part02F_SM.JT_Part02F_SM",
    "/Game/Asset/Char/Monster/Common/Part/Mesh/JT_Part01L_SM.JT_Part01L_SM",
    "/Game/Asset/Char/Monster/Common/Part/Mesh/JT_Part01R_SM.JT_Part01R_SM",
    "/Game/Asset/Char/Monster/Common/Part/Mesh/JT_Part02B_SM.JT_Part02B_SM",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Hit/JT_Pizhuo_CaughtDie_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Hit/JT_Pizhuo_Die_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Hit/JT_Pizhuo_GetUpBack_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Hit/JT_Pizhuo_GetUpFront_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Hit/JT_Pizhuo_HeavyHit_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Hit/JT_Pizhuo_HitFly_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Hit/JT_Pizhuo_HitFlyDie_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Hit/JT_Pizhuo_LightHit1_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Hit/JT_Pizhuo_LightHit2_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Hit/JT_Pizhuo_LightHitRanged_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Hit/JT_Pizhuo_StunBlind_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Hit/JT_Pizhuo_StunBound_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Hit/JT_Pizhuo_StunFire_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Hit/JT_Pizhuo_StunParalysis_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Skill/JT_Pizhuo_Alarm01_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Skill/JT_Pizhuo_Attack01_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Skill/JT_Pizhuo_Attack02_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Skill/JT_Pizhuo_C01_Attack01_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Skill/JT_Pizhuo_C01_Attack02_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Skill/JT_Pizhuo_C01_Skill01_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Skill/JT_Pizhuo_DYZAlarmTest_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Skill/JT_Pizhuo_ShakeIdle_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Skill/JT_Pizhuo_Skill01_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Skill/JT_Pizhuo_Skill02_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Combat/Skill/JT_Pizhuo_Skill03_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/Locomotion/JT_Pizhuo_Rotation_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/SpecialIdle/JT_Pizhuo_SpecialAlert_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/SpecialIdle/JT_Pizhuo_SpecialIdle01_End_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/SpecialIdle/JT_Pizhuo_SpecialIdle01_Montage",
    "/Game/Asset/Char/Monster/JT_Pizhuo/Animation/Montage/SpecialIdle/JT_Pizhuo_SpecialIdle02_Montage"
  }
  for _, Path in pairs(Paths) do
    UE4.UResourceLibrary.LoadObjectAsync(self.Player, Path, {})
  end
  LoadObject("NiagaraSystem'/Game/Asset/Effect/Niagara/Monster/A_Common/NS_Common_Part_Smash.NS_Common_Part_Smash'")
end

function GM_Command:ShowLookAtDebug(InNpcId, IsEnable)
  local enable = tonumber(IsEnable)
  local npcId = tonumber(InNpcId)
  local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
  if enable > 0 then
    if GameState then
      local TargetNpc = GameState.NpcCharacterMap:FindRef(npcId)
      if TargetNpc and TargetNpc.NpcAnimInstance then
        TargetNpc.NpcAnimInstance.IsLookAtDebug = true
      end
    end
  elseif GameState then
    local TargetNpc = GameState.NpcCharacterMap:FindRef(npcId)
    if TargetNpc and TargetNpc.NpcAnimInstance then
      TargetNpc.NpcAnimInstance.IsLookAtDebug = false
    end
  end
end

function GM_Command:StartLookAt(InNpcId, InLookatedNpcId, IsEnable)
  local enable = tonumber(IsEnable)
  local sourcenpcId = tonumber(InNpcId)
  local targetnpcId = tonumber(InLookatedNpcId)
  local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
  if enable > 0 then
    if GameState then
      local sourceNpc = GameState.NpcCharacterMap:FindRef(sourcenpcId)
      local targetnpc = GameState.NpcCharacterMap:FindRef(InLookatedNpcId)
      if 1 == targetnpcId then
        local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
        targetnpc = UE4.UGameplayStatics.GetPlayerCharacter(GameMode, 0)
      end
      if sourceNpc and sourceNpc.NpcAnimInstance and targetnpc then
        sourceNpc.NpcAnimInstance:SetLookAtActor(targetnpc, "head")
      end
    end
  elseif GameState then
    local sourceNpc = GameState.NpcCharacterMap:FindRef(sourcenpcId)
    if sourceNpc and sourceNpc.NpcAnimInstance then
      sourceNpc.NpcAnimInstance:ResetNormalLookAt()
    end
  end
end

function GM_Command:NPCMoveTo(InNpcId, InSpeed, InDistance)
  local NpcId = tonumber(InNpcId)
  local Speed = tonumber(InSpeed)
  local Distance = tonumber(InDistance)
  local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
  if GameState then
    local TalkActor = GameState.NpcCharacterMap:FindRef(NpcId)
    TalkActor:SetMaxWalkSpeedBase(Speed)
    TalkActor:SetNpcMovementTickEnable(true)
    UAIBlueprintHelperLibrary.CreateMoveToProxyObject(TalkActor, TalkActor, TalkActor:K2_GetActorLocation() + TalkActor:GetActorForwardVector() * Distance, nil, 0.1)
  end
end

function GM_Command:LookAtBySlerp(InNpcId, InLookatedNpcId, IsEnable, InTime)
  local enable = tonumber(IsEnable)
  local sourcenpcId = tonumber(InNpcId)
  local targetnpcId = tonumber(InLookatedNpcId)
  local Time = tonumber(InTime)
  local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
  if enable > 0 then
    if GameState then
      local sourceNpc = GameState.NpcCharacterMap:FindRef(sourcenpcId)
      local targetnpc = GameState.NpcCharacterMap:FindRef(InLookatedNpcId)
      if 1 == targetnpcId then
        local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
        targetnpc = UE4.UGameplayStatics.GetPlayerCharacter(GameMode, 0)
      end
      if sourceNpc and sourceNpc.NpcAnimInstance and targetnpc then
        sourceNpc.NpcAnimInstance.PitchSlerpAlpha.TotalTime = 10.0
        sourceNpc.NpcAnimInstance.YawSlerpAlpha.TotalTime = 1.0
        sourceNpc.NpcAnimInstance:SetLookAtActor(targetnpc, "head", true)
        sourceNpc.NpcAnimInstance.IsLookAtDebug = true
        sourceNpc.NpcAnimInstance:StartSlerpLookAt()
      end
    end
  elseif GameState then
    local sourceNpc = GameState.NpcCharacterMap:FindRef(sourcenpcId)
    if sourceNpc and sourceNpc.NpcAnimInstance then
      sourceNpc.NpcAnimInstance:ResetNormalLookAt()
      sourceNpc.NpcAnimInstance.IsLookAtDebug = false
    end
  end
end

function GM_Command:ControlAllMonsterBTTickEnable(bEnable)
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  if false == bEnable then
    bEnable = false
  end
  for _, Target in pairs(GameState.MonsterMap) do
    Target:SetTickEnabled(ETickCtrlType.UnitBudget, ETickObjectFlag.FLAG_BTCOMPONENT, bEnable)
  end
end

function GM_Command:LJHTEST()
  EventManager:FireEvent(EventID.OnDailyRefresh)
end

function GM_Command:AYFTEST(bIsFirstPerson)
  EventManager:FireEvent(EventID.InitShootTargetUI, bIsFirstPerson)
end

function GM_Command:TestGraphTask()
  UE4.UBattleFunctionLibrary.TestTaskGraphTask(self.Player)
end

function GM_Command:LHQTEST(InNpcId, InFlag)
  local npcId = tonumber(InNpcId)
  local flag = tonumber(InFlag)
  local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
  if GameState then
    local TargetNpc = GameState.NpcCharacterMap:FindRef(npcId)
    local AssetPath1 = "AnimMontage'/Game/Asset/Char/Npc/Npc_Custom/CM_Qingnian/Animation/Montage/Interactive/Npc_Qingnian_F_Emo_Disagree_Montage.Npc_Qingnian_F_Emo_Disagree_Montage'"
    local AnimationAsset1 = LoadObject(AssetPath1)
    local AssetPath2 = "AnimMontage'/Game/Asset/Char/Player/Char032_Suyi/Animation/Montage/Interactive/Suyi_Story_Walkwithbird_Montage.Suyi_Story_Walkwithbird_Montage'"
    local AnimationAsset2 = LoadObject(AssetPath2)
    local AssetPath3 = "AnimMontage'/Game/Asset/Char/Player/Char001_Heitao_J/Animation/Montage/Locomotion/Heitao_WalkRotation_Montage.Heitao_WalkRotation_Montage'"
    local AnimationAsset3 = LoadObject(AssetPath3)
    local AssetPath4 = "AnimMontage'/Game/Asset/Char/Player/Char001_Heitao_J/Animation/Sequence/Locomotion/Heitao_WalkTurn.Heitao_WalkTurn'"
    local AnimationAsset4 = LoadObject(AssetPath4)
    local AnimationAsset2 = LoadObject(AssetPath2)
    local Spline = GameState.PetRaceSplineMaps:FindRef(InNpcId)
    if 1 == flag then
      local GameInstance = self:GetGameInstance()
      local NpcCharacters = UE4.UGameplayStatics.GetAllActorsOfClass(GameInstance, UE4.ANpcCharacter)
      local NpcCount = 0
      for _, Npc in pairs(NpcCharacters) do
        NpcCount = NpcCount + 1
        local NpcName = UKismetSystemLibrary.GetObjectName(Npc)
        local UnitId = Npc.UnitId or 0
        local SkeletalMeshComponents = Npc:K2_GetComponentsByClass(USkeletalMeshComponent)
        local SkeletalMeshComponentCount = 0
        for _, SkeletalMeshComponent in pairs(SkeletalMeshComponents) do
          SkeletalMeshComponentCount = SkeletalMeshComponentCount + 1
          local ComponentName = UKismetSystemLibrary.GetObjectName(SkeletalMeshComponent)
          local SkeletalMeshName = "None"
          if SkeletalMeshComponent.SkeletalMesh then
            SkeletalMeshName = UKismetSystemLibrary.GetObjectName(SkeletalMeshComponent.SkeletalMesh)
          end
          DebugPrint(string.format("[NpcSkeletalMesh] Npc=%s UnitId=%s Component=%s SkeletalMesh=%s", NpcName, tostring(UnitId), ComponentName, SkeletalMeshName))
        end
        if 0 == SkeletalMeshComponentCount then
          DebugPrint(string.format("[NpcSkeletalMesh] Npc=%s UnitId=%s has no USkeletalMeshComponent", NpcName, tostring(UnitId)))
        end
      end
      DebugPrint(string.format("[NpcSkeletalMesh] TotalNpcCount=%d", NpcCount))
    elseif 0 == flag then
      local Avatar = GWorld:GetAvatar()
      if Avatar then
        Avatar:RaceLotteryQueryRandomRaceId()
      end
    elseif 3 == flag then
      Spline:SpawnCelebrateFX()
    elseif 4 == flag then
      Spline:DestoryCelebrateFX()
    else
      Spline:GMEndRaceLottery()
    end
  end
end

function GM_Command:PetRaceLottery(RaceId, InStr, PetUnitId, InFlag)
  local TargetPetId = tonumber(PetUnitId)
  local TargetRaceId = tonumber(RaceId)
  local TargetFlag = tonumber(InFlag)
  local StrNumber = tonumber(InStr)
  local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
  local Spline = GameState.PetRaceSplineMaps:FindRef(TargetRaceId)
  if 1 == StrNumber then
    if Spline then
      Spline:GMStartPetRaceProcess()
    end
  elseif 0 == StrNumber then
    self:GMPetRaceStartProgress()
  elseif 3 == StrNumber then
    Spline:SpawnCelebrateFX()
  elseif 4 == StrNumber then
    Spline:SetCameraUpdateType(PetUnitId, 1 == TargetFlag)
  elseif 2 == StrNumber then
    Spline:GMEndRaceLottery()
  elseif 5 == StrNumber then
    Spline:GMSetRaceTimes(TargetPetId)
  elseif 6 == StrNumber then
    self:GMStartPetRace()
  end
end

function GM_Command:BuildTestPetRaceData()
  local PetRacePlayerIds = {
    4013,
    4023,
    4033,
    4043,
    4053,
    4063,
    4073,
    4083,
    4093,
    4113,
    4123,
    4133,
    4143,
    4153,
    4163,
    4913,
    4923,
    4931
  }
  local PetRaceSpeedInfo = {
    [4013] = 2.2007175935262,
    [4023] = 1.3357772592175,
    [4033] = 4.5678426349906,
    [4043] = 1.3667826418815,
    [4053] = 2.6945339905985,
    [4063] = 1.7264321786704,
    [4073] = 1.883867289398,
    [4083] = 1.658853578739,
    [4093] = 4.64108155313,
    [4113] = 3.207106355304,
    [4123] = 3.3101702646426,
    [4133] = 5.9845525290361,
    [4143] = 1.154614261225,
    [4153] = 4.2476565364135,
    [4163] = 0.63353991328783,
    [4913] = 1.5118579103253,
    [4923] = 4.7829686617563,
    [4931] = 3.7278616907607
  }
  local PetRaceProcessRecordMap = {
    [4013] = {
      {
        5,
        5001,
        -1.1003587967631
      },
      {
        10,
        5001,
        -1.1003587967631
      },
      {
        15,
        4001,
        0.91329780131335
      },
      {
        20,
        3001,
        1.3204305561157
      },
      {
        25,
        3001,
        1.3204305561157
      },
      {
        30,
        3002,
        2.2007175935262
      }
    },
    [4023] = {
      {
        1,
        1001,
        0.66788862960875
      },
      {
        6,
        1001,
        0.66788862960875
      },
      {
        11,
        3001,
        0.8014663555305
      },
      {
        16,
        1001,
        0.66788862960875
      },
      {
        21,
        1001,
        0.66788862960875
      },
      {
        26,
        1001,
        0.66788862960875
      },
      {
        30,
        3002,
        1.3357772592175
      }
    },
    [4033] = {
      {
        5,
        1001,
        2.2839213174953
      },
      {
        10,
        1001,
        2.2839213174953
      },
      {
        15,
        3001,
        2.7407055809944
      },
      {
        20,
        4001,
        1.8956546935211
      },
      {
        25,
        1001,
        2.2839213174953
      },
      {
        30,
        3002,
        4.5678426349906
      }
    },
    [4043] = {
      {
        1,
        1001,
        0.68339132094077
      },
      {
        6,
        1001,
        0.68339132094077
      },
      {
        11,
        1001,
        0.68339132094077
      },
      {
        16,
        3001,
        0.82006958512892
      },
      {
        21,
        1001,
        0.68339132094077
      },
      {
        26,
        4001,
        0.56721479638084
      },
      {
        30,
        3002,
        1.3667826418815
      }
    },
    [4053] = {
      {
        1,
        1001,
        1.3472669952992
      },
      {
        6,
        1001,
        1.3472669952992
      },
      {
        11,
        1001,
        1.3472669952992
      },
      {
        16,
        1001,
        1.3472669952992
      },
      {
        21,
        3001,
        1.6167203943591
      },
      {
        26,
        2001,
        0
      },
      {
        30,
        3002,
        2.6945339905985
      }
    },
    [4063] = {
      {
        2,
        3001,
        1.0358593072022
      },
      {
        7,
        1001,
        0.86321608933521
      },
      {
        12,
        3001,
        1.0358593072022
      },
      {
        17,
        1001,
        0.86321608933521
      },
      {
        22,
        1001,
        0.86321608933521
      },
      {
        27,
        1001,
        0.86321608933521
      },
      {
        30,
        3002,
        1.7264321786704
      }
    },
    [4073] = {
      {
        5,
        4001,
        0.78180492510017
      },
      {
        10,
        2001,
        0
      },
      {
        15,
        4001,
        0.78180492510017
      },
      {
        20,
        2001,
        0
      },
      {
        25,
        1001,
        0.94193364469899
      },
      {
        30,
        3002,
        1.883867289398
      }
    },
    [4083] = {
      {
        5,
        3001,
        0.99531214724339
      },
      {
        10,
        5001,
        -0.82942678936949
      },
      {
        15,
        3001,
        0.99531214724339
      },
      {
        20,
        3001,
        0.99531214724339
      },
      {
        25,
        3001,
        0.99531214724339
      },
      {
        30,
        3002,
        1.658853578739
      }
    },
    [4093] = {
      {
        5,
        4001,
        4.64108155313
      },
      {
        10,
        3001,
        6.7099974262121
      },
      {
        15,
        4001,
        4.64108155313
      }
    },
    [4113] = {
      {
        5,
        1001,
        1.603553177652
      },
      {
        10,
        1001,
        1.603553177652
      },
      {
        15,
        4001,
        1.3309491374511
      },
      {
        20,
        4001,
        1.3309491374511
      },
      {
        25,
        4001,
        1.3309491374511
      },
      {
        30,
        3002,
        3.207106355304
      }
    },
    [4123] = {
      {
        1,
        1001,
        1.6550851323213
      },
      {
        6,
        3001,
        1.9861021587856
      },
      {
        11,
        1001,
        1.6550851323213
      },
      {
        16,
        1001,
        1.6550851323213
      },
      {
        21,
        1001,
        1.6550851323213
      },
      {
        26,
        3001,
        1.9861021587856
      },
      {
        30,
        3002,
        3.3101702646426
      }
    },
    [4133] = {
      {
        1,
        3001,
        3.5907315174216
      },
      {
        6,
        1001,
        2.992276264518
      },
      {
        11,
        1001,
        2.992276264518
      },
      {
        16,
        1001,
        2.992276264518
      },
      {
        21,
        1001,
        2.992276264518
      },
      {
        26,
        1001,
        2.992276264518
      },
      {
        30,
        3002,
        5.9845525290361
      }
    },
    [4143] = {
      {
        1,
        1001,
        0.5773071306125
      },
      {
        6,
        1001,
        0.5773071306125
      },
      {
        11,
        1001,
        0.5773071306125
      },
      {
        16,
        1001,
        0.5773071306125
      },
      {
        21,
        1001,
        0.5773071306125
      },
      {
        26,
        1001,
        0.5773071306125
      },
      {
        30,
        3002,
        1.154614261225
      }
    },
    [4153] = {
      {
        5,
        4001,
        2.937962437686
      },
      {
        10,
        3001,
        4.2476565364135
      },
      {
        15,
        1001,
        3.5397137803446
      },
      {
        20,
        1001,
        3.5397137803446
      },
      {
        25,
        3001,
        4.2476565364135
      }
    },
    [4163] = {
      {
        2,
        1001,
        0.31676995664392
      },
      {
        7,
        1001,
        0.31676995664392
      },
      {
        12,
        4001,
        0.26291906401445
      },
      {
        17,
        1001,
        0.31676995664392
      },
      {
        22,
        1001,
        0.31676995664392
      },
      {
        27,
        3001,
        0.3801239479727
      },
      {
        30,
        3002,
        0.63353991328783
      }
    },
    [4913] = {
      {
        5,
        3001,
        0.90711474619516
      },
      {
        10,
        4001,
        0.62742103278498
      },
      {
        15,
        3001,
        0.90711474619516
      },
      {
        20,
        3001,
        0.90711474619516
      },
      {
        25,
        4001,
        0.62742103278498
      },
      {
        30,
        3002,
        1.5118579103253
      }
    },
    [4923] = {
      {
        1,
        1001,
        2.3914843308781
      },
      {
        6,
        1001,
        2.3914843308781
      },
      {
        11,
        1001,
        2.3914843308781
      },
      {
        16,
        2001,
        0
      },
      {
        21,
        1001,
        2.3914843308781
      },
      {
        26,
        1001,
        2.3914843308781
      },
      {
        30,
        3002,
        4.7829686617563
      }
    },
    [4931] = {
      {
        1,
        3001,
        2.2367170144564
      },
      {
        6,
        1001,
        1.8639308453804
      },
      {
        11,
        1001,
        1.8639308453804
      },
      {
        16,
        1001,
        1.8639308453804
      },
      {
        21,
        1001,
        1.8639308453804
      },
      {
        26,
        4001,
        1.5470626016657
      },
      {
        30,
        3002,
        3.7278616907607
      }
    }
  }
  local TotalPlayerList = {
    {
      PlayerId = 4093,
      RumorList = {
        1004,
        1006,
        1003
      },
      TotalCostSecond = 19
    },
    {
      PlayerId = 4153,
      RumorList = {
        1001,
        1003,
        1006
      },
      TotalCostSecond = 28
    },
    {
      PlayerId = 4133,
      RumorList = {
        1001,
        2002,
        1006
      },
      TotalCostSecond = 32
    },
    {
      PlayerId = 4033,
      RumorList = {
        2002,
        2001,
        1002
      },
      TotalCostSecond = 37
    },
    {
      PlayerId = 4923,
      RumorList = {
        1003,
        1002,
        2001
      },
      TotalCostSecond = 39
    },
    {
      PlayerId = 4931,
      RumorList = {
        1004,
        1002,
        2001
      },
      TotalCostSecond = 42
    },
    {
      PlayerId = 4123,
      RumorList = {
        1001,
        2001,
        2002
      },
      TotalCostSecond = 45
    },
    {
      PlayerId = 4113,
      RumorList = {
        1003,
        2002,
        1004
      },
      TotalCostSecond = 48
    },
    {
      PlayerId = 4053,
      RumorList = {
        1004,
        2002,
        2003
      },
      TotalCostSecond = 54
    },
    {
      PlayerId = 4013,
      RumorList = {
        2005,
        1001,
        1002
      },
      TotalCostSecond = 70
    },
    {
      PlayerId = 4063,
      RumorList = {
        1003,
        2001,
        1002
      },
      TotalCostSecond = 72
    },
    {
      PlayerId = 4073,
      RumorList = {
        2003,
        2002,
        2005
      },
      TotalCostSecond = 74
    },
    {
      PlayerId = 4083,
      RumorList = {
        1001,
        2002,
        2001
      },
      TotalCostSecond = 79
    },
    {
      PlayerId = 4913,
      RumorList = {
        1003,
        1005,
        1001
      },
      TotalCostSecond = 81
    },
    {
      PlayerId = 4043,
      RumorList = {
        2001,
        2003,
        1005
      },
      TotalCostSecond = 89
    },
    {
      PlayerId = 4023,
      RumorList = {
        1001,
        2003,
        1003
      },
      TotalCostSecond = 90
    },
    {
      PlayerId = 4143,
      RumorList = {
        2006,
        2002,
        2004
      },
      TotalCostSecond = 102
    },
    {
      PlayerId = 4163,
      RumorList = {
        2002,
        1001,
        2001
      },
      TotalCostSecond = 173
    }
  }
  local CopyArray
  
  function CopyArray(Array)
    local NewArray = {}
    for Index, Value in ipairs(Array) do
      if type(Value) == "table" then
        NewArray[Index] = CopyArray(Value)
      else
        NewArray[Index] = Value
      end
    end
    return NewArray
  end
  
  local function BuildTrackRange(PetId, SampleNum)
    local Ranges = {}
    local PetBias = (PetId % 17 - 8) * 0.07
    for Index = 1, SampleNum do
      local WaveBias = (Index % 9 - 4) * 0.045
      Ranges[Index] = PetBias + WaveBias
    end
    return Ranges
  end
  
  local function BuildRaceTrackData(SampleNum)
    local MockTrackData = {
      RaceTrackData = {},
      SpeedInfp = {},
      TotalSecondNum = 173,
      PlayerList = {
        4013,
        4023,
        4033,
        4043,
        4053,
        4063
      }
    }
    for _, PetId in ipairs(PetRacePlayerIds) do
      MockTrackData.RaceTrackData[tostring(PetId)] = BuildTrackRange(PetId, SampleNum)
      MockTrackData.SpeedInfp[PetId] = PetRaceSpeedInfo[PetId]
    end
    return MockTrackData
  end
  
  local function BuildRaceProcessRecord(PetId)
    local Record = PetRaceProcessRecordMap[PetId]
    if Record then
      return CopyArray(Record)
    end
    local Speed = PetRaceSpeedInfo[PetId] or 1
    return {
      {
        5,
        1001,
        Speed * 0.5
      },
      {
        10,
        3001,
        Speed * 0.6
      },
      {
        15,
        4001,
        Speed * 0.4
      },
      {
        20,
        1001,
        Speed * 0.5
      },
      {
        25,
        3001,
        Speed * 0.6
      },
      {
        30,
        3002,
        Speed
      }
    }
  end
  
  local RaceProcessRecordMap = {}
  for _, PetId in ipairs(PetRacePlayerIds) do
    RaceProcessRecordMap[PetId] = BuildRaceProcessRecord(PetId)
  end
end

function GM_Command:GMPetRaceStartProgress()
  local GuideCountDownFloat = UIManager(self):GetUIObj("GuideCountDown")
  GuideCountDownFloat = GuideCountDownFloat or UIManager(self):LoadUINew("GuideCountDown")
  GuideCountDownFloat:InitStartPetRaceCountDown(4, false)
end

function GM_Command:GMStartPetRace()
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar:RaceLotteryQueryRandomRaceId()
  end
end

function GM_Command:NPCRotate90(InNpcId, InAngle)
  local Angle = tonumber(InAngle)
  local NpcId = tonumber(InNpcId)
  local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
  if GameState then
    local TargetNpc = GameState.NpcCharacterMap:FindRef(NpcId)
    TargetNpc.NpcAnimInstance:SetTurnInPlace90(TargetNpc.ModelId)
    TargetNpc:RotateOffset(Angle)
  end
end

function GM_Command:NPCRotate(InNpcId, InAngle)
  local Angle = tonumber(InAngle)
  local NpcId = tonumber(InNpcId)
  local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
  if GameState then
    local TargetNpc = GameState.NpcCharacterMap:FindRef(NpcId)
    TargetNpc.NpcAnimInstance:SetTurnInPlace45()
    TargetNpc:RotateOffset(Angle)
  end
end

function GM_Command:NPCTalkAgree(InNpcId, InAgree)
  local NpcId = tonumber(InNpcId)
  local Agree = tonumber(InAgree)
  local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
  if GameState then
    local TargetNpc = GameState.NpcCharacterMap:FindRef(NpcId)
    local AgreeAssetPath = "AnimMontage'/Game/Asset/Char/Player/Char028_Kajia/Animation/Montage/Locomotion/Kajia_Agree_Montage_Only_For_Test.Kajia_Agree_Montage_Only_For_Test'"
    local AgreeAsset = LoadObject(AgreeAssetPath)
    TargetNpc.NpcAnimInstance:Montage_Play(AgreeAsset)
    if 0 == Agree then
      TargetNpc.NpcAnimInstance:Montage_JumpToSection("Disagree", AgreeAsset)
    end
  end
end

function GM_Command:NPCTalk03(InNpcId)
  local NpcId = tonumber(InNpcId)
  local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
  if GameState then
    local TargetNpc = GameState.NpcCharacterMap:FindRef(NpcId)
    local Talk03AssetPath = "AnimMontage'/Game/Asset/Char/Player/Char028_Kajia/Animation/Montage/Interactive/Kajia_Emo_Talk03_Montage.Kajia_Emo_Talk03_Montage'"
    local TalkAsset = LoadObject(Talk03AssetPath)
    TargetNpc.NpcAnimInstance:Montage_Play(TalkAsset)
  end
end

function GM_Command:NPCAgree(InNpcId, InAgree)
  local NpcId = tonumber(InNpcId)
  local Agree = tonumber(InAgree)
  local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
  if GameState then
    local TargetNpc = GameState.NpcCharacterMap:FindRef(NpcId)
    local AgreeAssetPath = "AnimMontage'/Game/Asset/Char/Player/Char028_Kajia/Animation/Montage/Locomotion/Kajia_Agree_Montage_Only_For_Test.Kajia_Agree_Montage_Only_For_Test'"
    local AgreeAsset = LoadObject(AgreeAssetPath)
    TargetNpc.NpcAnimInstance.bEnableAgreeTest = true
    TargetNpc.NpcAnimInstance:Montage_Play(AgreeAsset)
    if 0 == Agree then
      TargetNpc.NpcAnimInstance:Montage_JumpToSection("Disagree", AgreeAsset)
    end
  end
end

function GM_Command:GM_SkipMonthCardPay()
  DebugPrint("GM_SkipMonthCardPay")
  local MonthCardController = require("BluePrints.UI.WBP.Perk.MonthCard.MonthCardController")
  
  function MonthCardController.TryPurchaseMonthCard()
    local Avatar = GWorld:GetAvatar()
    if Avatar then
      Avatar:BuyMonthlyCard()
    end
  end
end

function GM_Command:GM_ShowLoginPopup(LoginPopId1, LoginPopId2, LoginPopId3)
  DebugPrint("GM_ShowLoginPopup")
  local LoginPopUpModel = require("BluePrints.UI.WBP.Activity.Widget.AdvertisingPopUp.LoginPopUpModel")
  local LoginPopUp = DataMgr.LoginPopUp or {}
  local NeedShowList = {}
  local params = {
    LoginPopId1,
    LoginPopId2,
    LoginPopId3
  }
  for i = 1, 3 do
    local PopId = params[i]
    if PopId then
      local LoginPopId = tonumber(PopId) or PopId
      if LoginPopUp[LoginPopId] then
        table.insert(NeedShowList, LoginPopUp[LoginPopId])
      else
        ScreenPrint("参数错误，LoginPopId " .. tostring(LoginPopId) .. " 没找到")
        return
      end
    end
  end
  if 0 == #NeedShowList then
    ScreenPrint("参数错误，没有可用的LoginPopId")
    return
  end
  local PlayerCharacter = GWorld:GetMainPlayer()
  UIManager(PlayerCharacter):LoadUINew("AdvertisingPopUpMain", NeedShowList)
end

function GM_Command:DungeonDoubleCost(bDouble)
  local boolValue = bDouble and true or false
  local Avatar = GWorld:GetAvatar()
  if Avatar then
    Avatar:SetDungeonDoubleCost(boolValue)
  end
end

function GM_Command:GetWorldRegionEidByCreatorId(CreatorId)
  local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
  local RegionData = GameMode:GetRegionDataMgrSubSystem().DataPool.RegionData
  if not RegionData then
    return
  end
  local Eid
  for _, value in pairs(RegionData) do
    if value.CreatorId == tonumber(CreatorId) then
      Eid = value.WorldRegionEid
      break
    end
  end
  if not Eid then
    ScreenPrint("can not find Eid")
    return
  end
  DebugPrint(CreatorId .. "的Eid为 " .. Eid)
end

function GM_Command:GetWorldRegionEidByManualItemId(ManualItemId)
  local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
  local RegionData = GameMode:GetRegionDataMgrSubSystem().DataPool.RegionData
  if not RegionData then
    return
  end
  local Eid
  for _, value in pairs(RegionData) do
    if value.ManualItemId == tonumber(ManualItemId) then
      Eid = value.WorldRegionEid
      break
    end
  end
  if not Eid then
    ScreenPrint("can not find Eid")
    return
  end
  DebugPrint(ManualItemId .. "的Eid为 " .. Eid)
end

function GM_Command:GetWorldRegionEidByRandomRuleId(RandomRuleId)
  local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
  local RegionData = GameMode:GetRegionDataMgrSubSystem().DataPool.RegionData
  if not RegionData then
    return
  end
  local EidTable = {}
  for _, value in pairs(RegionData) do
    if value.RandomRuleId == tonumber(RandomRuleId) then
      table.insert(EidTable, value.WorldRegionEid)
    end
  end
  if not EidTable then
    ScreenPrint("can not find Eid")
    return
  end
  for _, value in pairs(EidTable) do
    DebugPrint(RandomRuleId .. "的Eid为 " .. value)
  end
end

function GM_Command:EnablePropEffect(PropEffectId, IsOn)
  local PropEffectId = tonumber(PropEffectId)
  local IsOn = tonumber(IsOn)
  if not IsOn or not PropEffectId then
    return
  end
  if not DataMgr.PropEffect[PropEffectId] then
    return
  end
  local BPPath = DataMgr.PropEffect[PropEffectId].BPPath
  if 1 == IsOn then
    self.Player.PropEffectComponent:LoadPropEffect(BPPath)
  else
    self.Player.PropEffectComponent:UnloadPropEffect()
  end
end

function GM_Command:ShowSequenceTime(bOpen)
  if "true" == bOpen then
    ULevelSequenceCommonFunctionLibrary.CreateRunTimeSequenceTimeWidget(self.Player, self.Player)
  else
    ULevelSequenceCommonFunctionLibrary.DestroyRunTimeSequenceTimeWidget(self.Player, self.Player)
  end
end

function GM_Command:UWAUpLoad()
  local UserName = "17357126837"
  local Password = "yingxiongwudi123"
  local ProjectId = 11211
  UE4.UUWABlueprintFunctionLibrary.UpLLoad(UserName, Password, ProjectId)
end

function GM_Command:GenerateStripMesh(Number, XCount, YCount, UnitSize)
  local GameInstance = self:GetGameInstance()
  local PlayerCharacter = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  local BaseLocation = PlayerCharacter:K2_GetActorLocation()
  local ActorClass = UE4.UClass.Load("/Game/BluePrints/Test/TestProceduralMesh.TestProceduralMesh")
  if not ActorClass then
    DebugPrint("Failed to load ProceduralMesh actor class.")
    return
  end
  for i = 1, Number do
    local Offset = 300 * (i - 1)
    local Location = FVector(BaseLocation.X + Offset, BaseLocation.Y, BaseLocation.Z)
    local SpawnTransform = UE4.FTransform(FRotator(0, 0, 0), Location)
    local Actor = GWorld.GameInstance:GetWorld():SpawnActor(ActorClass, SpawnTransform, UE4.ESpawnActorCollisionHandlingMethod.AlwaysSpawn, nil, self, nil)
    if Actor and Actor.GenerateStripMesh then
      Actor:GenerateStripMesh(XCount, YCount, UnitSize)
    else
      DebugPrint("Failed to spawn actor or GenerateStripMesh is nil.")
    end
  end
end

function GM_Command:PrintLevelbound(levelName)
  if nil == levelName then
    levelName = "Prologue_Clouds_Art"
  end
  local Player = self.Player
  local AllActors = UE4.UGameplayStatics.GetAllActorsOfClass(Player, ALevelBounds.StaticClass())
  local StreamingLevel = UE4.UGameplayStatics.GetStreamingLevel(Player, "Prologue_Clouds_Art")
  for _, Actor in pairs(AllActors) do
    local ActorLevel = UE4.URuntimeCommonFunctionLibrary.GetLevel(Actor)
    local LoadedLevel = StreamingLevel:GetLoadedLevel()
    if ActorLevel == LoadedLevel then
      local Transform = Actor:GetTransform()
      local Location = Transform.Translation
      local Rotation = Transform.Rotation
      local Scale = Transform.Scale3D
      DebugPrint(levelName .. " Levelbound Location:", Location.X, Location.Y, Location.Z)
      DebugPrint(levelName .. " Levelbound Rotation:", Rotation.X, Rotation.Y, Rotation.Z)
      DebugPrint(levelName .. " Levelbound Scale:", Scale.X, Scale.Y, Scale.Z)
    end
  end
end

if UE and UE.URuntimeCommonFunctionLibrary.IsDistribution() then
  for k, v in pairs(GM_Command) do
    if type(v) == "function" then
      GM_Command[k] = function()
      end
    end
  end
end

function GM_Command:PrintCustomNPCCacheInfo()
  local NPCCreateSubSystem = UE4.USubsystemBlueprintLibrary.GetWorldSubsystem(self.Player, UE4.UNPCCreateSubSystem)
  if NPCCreateSubSystem then
    NPCCreateSubSystem:CustomNPCCacheDebug()
  end
end

function GM_Command:MechanismStateDebug(val)
  local GameState = UE4.UGameplayStatics.GetGameState(self.Player)
  if GameState then
    val = tonumber(val)
    if val > 0 then
      GameState.MechanismStateChangeDebug = true
    else
      GameState.MechanismStateChangeDebug = false
    end
  end
end

function GM_Command:ShowBattleError(num)
  local battle = GWorld.Battle
  if not battle then
    ScreenPrint("Error:找不到GWorld.Battle")
    return
  end
  num = tonumber(num) or 1
  if num < 1 or num > 3 then
    ScreenPrint("参数错误，num应为1-3之间的整数")
    return
  end
  if 1 == num then
    battle:ShowBattleError("GM测试自定义信息", false)
  elseif 2 == num then
    battle:StandardShowBattleErrorLua(UE.EShowBattleErrorType.Weapon, "GM测试小类")
  elseif 3 == num then
    if not self.Player then
      return
    end
    self.Player:ResetSkillCD(100000)
  end
end

function GM_Command:ShowUIError(ErrorCategory, Text)
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  if not UIManager then
    ScreenPrint("Error:找不到UIManager")
  end
  UIManager:ShowUIError(ErrorCategory, Text)
end

function GM_Command:ShowPersonalInfoPage(IsOtherPageKind)
  if IsOtherPageKind then
    GWorld:GetAvatar():CheckOtherPlayerPersonallInfo(GWorld:GetAvatar().Uid, true)
  else
    local PersonInfoController = require("BluePrints.UI.WBP.PersonInfo.PersonInfoController")
    PersonInfoController:OpenView()
  end
end

function GM_Command:UseResourceBattle(ResourceId)
  ResourceId = tonumber(ResourceId)
  if nil == self.ResourceUseHelper then
    self.ResourceUseHelper = require("Utils.ResourceUseHelper")
  end
  if self.ResourceUseHelper then
    self.ResourceUseHelper:ForceUseItemInBattle(ResourceId)
  end
end

function GM_Command:ApplyAFDTransform(TransformId)
  TransformId = tonumber(TransformId)
  if self.Player then
    self.Avatar:RegionOnlineTransformAFDay(TransformId)
    self.Player:ApplyAFDTransform(TransformId)
  end
end

function GM_Command:CancelAFDTransform()
  if self.Player then
    self.Avatar:RegionOnlineTransformAFDay(-1)
    self.Player:CancelAFDTransform()
  end
end

function GM_Command:EnableRegionPlayerOnlyShowHeadUI(Enable, Num)
end

function GM_Command:NPCSubSystemOnline(bOnline)
  local NPCCreateSubSystem = UE4.USubsystemBlueprintLibrary.GetWorldSubsystem(self.Player, UE4.UNPCCreateSubSystem)
  if bOnline then
    NPCCreateSubSystem:SetIsOnlineState(true)
  else
    NPCCreateSubSystem:SetIsOnlineState(false)
  end
end

function GM_Command:NPCSubSystemChangeOnlineRegionId(NewID)
  local NPCCreateSubSystem = UE4.USubsystemBlueprintLibrary.GetWorldSubsystem(self.Player, UE4.UNPCCreateSubSystem)
  NPCCreateSubSystem:TestChangeRegionOnlineId(tonumber(NewID))
end

function GM_Command:ReadyForRegonOnline()
  self:CompleteSystemCondition()
  self:CompleteCondition({100103, 100208})
  local GameInstance = self:GetGameInstance()
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm saq")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm aac")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm macml")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm aas")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm aad")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm aaw")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm mawml")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm aar")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm aaws")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm aawa")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm aamd")
  local A = GWorld:GetAvatar()
  A:GmGetAllTitle()
  A:GmGetAllTitleFrame()
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm aah")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm aahf")
  for PetId, value in pairs(DataMgr.Pet) do
    GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm PetAdd " .. PetId)
  end
  self:UnlockRegionTeleport(1)
  self:RandomChar()
  self:SkipRegion(1, 999701, 1)
end

function GM_Command:RandomChar()
  local A = GWorld:GetAvatar()
  if not A then
    return
  end
  A:ChangeBattleWheel(1, 1, 41022)
  A:ChangeBattleWheel(1, 2, 41017)
  A:ChangeBattleWheel(1, 3, 49996)
  A:ChangeBattleWheel(1, 4, 49998)
  A:ChangeBattleWheel(1, 5, 41011)
  A:ChangeBattleWheel(1, 6, 41010)
  A:ChangeBattleWheel(1, 7, 41019)
  A:ChangeBattleWheel(1, 8, 41013)
  
  local function RandomKey(tbl, filter)
    local Keys = {}
    for k in pairs(tbl) do
      if filter then
        if filter(k) then
          table.insert(Keys, k)
        end
      else
        table.insert(Keys, k)
      end
    end
    if 0 == #Keys then
      return nil
    end
    local RandomIndex = math.random(1, #Keys)
    return Keys[RandomIndex]
  end
  
  local function RandomValue(tbl, filter)
    local Keys = {}
    for _, k in pairs(tbl) do
      if filter then
        if filter(k) then
          table.insert(Keys, k)
        end
      else
        table.insert(Keys, k)
      end
    end
    if 0 == #Keys then
      return nil
    end
    local RandomIndex = math.random(1, #Keys)
    return Keys[RandomIndex]
  end
  
  local AvatarChars = A.Chars or {}
  local AvatarWeapons = A.Weapons or {}
  local AvatarPets = A.Pets or {}
  local OwnedWeaponSkins = A.OwnedWeaponSkins or {}
  local CharAccessorys = A.CharAccessorys or {}
  local WeaponAccessorys = A.WeaponAccessorys or {}
  local CommonChars = A.CommonChars or {}
  local WeaponSkins = DataMgr.WeaponSkin or {}
  local CharAccessories = DataMgr.CharAccessory or {}
  local SwatchData = DataMgr.Swatch or {}
  local Uuid = RandomKey(AvatarChars)
  if not Uuid then
    return
  end
  local CharInfo = AvatarChars[Uuid]
  if not CharInfo then
    return
  end
  A:SwitchCurrentChar(Uuid)
  local Weapons = {}
  for WeaponUuid, WeaponInfo in pairs(AvatarWeapons) do
    if WeaponInfo and WeaponInfo.WeaponId then
      Weapons[WeaponInfo.WeaponId] = WeaponUuid
    end
  end
  local MeleeWeaponUuid = RandomValue(Weapons, function(k)
    local Weapon = AvatarWeapons[k]
    return Weapon and Weapon:IsMelee()
  end)
  if MeleeWeaponUuid then
    A:SwitchWeapon(CommonConst.WeaponType.MeleeWeapon, MeleeWeaponUuid)
  end
  local RangedWeaponUuid = RandomValue(Weapons, function(k)
    local Weapon = AvatarWeapons[k]
    return Weapon and Weapon:IsRanged()
  end)
  if RangedWeaponUuid then
    A:SwitchWeapon(CommonConst.WeaponType.RangedWeapon, RangedWeaponUuid)
  end
  local PetUniqueID = RandomKey(AvatarPets)
  if PetUniqueID then
    A:EquipPet(PetUniqueID)
  end
  local CharId = CharInfo.CharId
  if not CharId then
    return
  end
  
  local function ChangeSkin(...)
    local CommonChar = CommonChars[CharId]
    local OwnedSkins = CommonChar and CommonChar.OwnedSkins
    local SkinId = OwnedSkins and RandomKey(OwnedSkins)
    if SkinId then
      A:ChangeCharAppearanceSkin(Uuid, 1, SkinId)
    end
    for k, v in pairs(CommonConst.CharAccessoryTypes) do
      local AccessoryId = RandomValue(CharAccessorys, function(CurAccessoryId)
        local AccessoryData = CharAccessories[CurAccessoryId]
        return AccessoryData and AccessoryData.AccessoryType == k
      end)
      if AccessoryId then
        A:SetCharAppearanceAccessory(Uuid, 1, AccessoryId)
      end
    end
    if SkinId then
      local NewColorWithPart = {}
      for i = 1, DataMgr.GlobalConstant.CharColorPart.ConstantValue do
        NewColorWithPart[i] = RandomKey(SwatchData)
      end
      A:ChangeCharSkinColors(SkinId, NewColorWithPart, 1)
    end
    local MeleeWeapon = MeleeWeaponUuid and AvatarWeapons[MeleeWeaponUuid]
    local SkinId = MeleeWeapon and RandomKey(OwnedWeaponSkins, function(CurSkinId)
      local Skin = WeaponSkins[CurSkinId]
      return Skin and Skin.ApplicationType == MeleeWeapon.SkinApplicationType
    end)
    if MeleeWeapon and not SkinId then
      SkinId = MeleeWeapon.WeaponId
    end
    if MeleeWeaponUuid and SkinId then
      A:ChangeWeaponAppearanceSkin(MeleeWeaponUuid, SkinId)
    end
    local AccessoryId = RandomValue(WeaponAccessorys)
    if MeleeWeaponUuid and AccessoryId then
      A:ChangeWeaponAppearanceAccessory(MeleeWeaponUuid, AccessoryId)
    end
    local NewColorWithPart = {}
    for i = 1, DataMgr.GlobalConstant.WeaponColorPart.ConstantValue do
      NewColorWithPart[i] = RandomKey(SwatchData)
    end
    if MeleeWeaponUuid and SkinId then
      A:ChangeWeaponSkinColors(MeleeWeaponUuid, SkinId, 1, NewColorWithPart)
    end
    local RangedWeapon = RangedWeaponUuid and AvatarWeapons[RangedWeaponUuid]
    SkinId = RangedWeapon and RandomKey(OwnedWeaponSkins, function(CurSkinId)
      local Skin = WeaponSkins[CurSkinId]
      return Skin and Skin.ApplicationType == RangedWeapon.SkinApplicationType
    end)
    if RangedWeapon and not SkinId then
      SkinId = RangedWeapon.WeaponId
    end
    if RangedWeaponUuid and SkinId then
      A:ChangeWeaponAppearanceSkin(RangedWeaponUuid, SkinId)
    end
    AccessoryId = RandomValue(WeaponAccessorys)
    if RangedWeaponUuid and AccessoryId then
      A:ChangeWeaponAppearanceAccessory(RangedWeaponUuid, AccessoryId)
    end
    NewColorWithPart = {}
    for i = 1, DataMgr.GlobalConstant.WeaponColorPart.ConstantValue do
      NewColorWithPart[i] = RandomKey(SwatchData)
    end
    if RangedWeaponUuid and SkinId then
      A:ChangeWeaponSkinColors(RangedWeaponUuid, SkinId, 1, NewColorWithPart)
    end
  end
  
  ChangeSkin()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GWorld.GameInstance, 0)
  Player:AddTimer(1, function()
    local AvatarInfo = AvatarUtils:GetDefaultBattleInfo(A)
    Player:ChangeRole(CharId, AvatarInfo)
  end)
end

function GM_Command:ShowGlobalVersion()
  UIManager(self):ShowGlobalVersion()
end

function GM_Command:HideGlobalVersion()
  UIManager(self):HideGlobalVersion()
end

function GM_Command:CompleteSystemConditionWithoutGuide()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  Avatar.bGMHideUnlockPopup = true
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "sgm sysu")
  self:SuccessAllSystemGuide()
  GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "sgm CompleteCondition " .. tostring(8002))
  GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "sgm CompleteCondition " .. tostring(4220))
  GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "sgm CompleteCondition " .. tostring(4170))
  GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "sgm CompleteCondition " .. tostring(2001))
  local GameInstance = self:GetGameInstance()
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100102")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100103")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100201")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100202")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100203")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100204")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100205")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100206")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100207")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 100208")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 200101")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 200102")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 200103")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 200104")
  GMFunctionLibrary.ExecConsoleCommand(GameInstance, "sgm qcf 200215")
end

function GM_Command:CompleteSystemConditionWithoutGuideAndBlockQuest()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  Avatar.bGMBlockAllQuestTriggerOnce = true
  self:CompleteSystemConditionWithoutGuide()
end

function GM_Command:OpenOnlineActionView(OpenModel)
  if not OpenModel then
    OpenModel = 1
  else
    OpenModel = tonumber(OpenModel)
  end
  local OnlineActionController = require("BluePrints.UI.WBP.BattleOnlineAction.OnlineActionController")
  if -1 == OpenModel then
    OnlineActionController:HideBtn()
  else
    OnlineActionController:ShowBtn(OpenModel)
  end
  OnlineActionController:GetModel():CreatFakeInvitationInfo()
end

function GM_Command:OpenMultiChallenge(ChallengeId)
  UIUtils.OpenMultiplayerChallengeLevelChoose(ChallengeId)
end

function GM_Command:SwitchMobileHUDLayout(Layout)
  local LayoutNumber = tonumber(Layout)
  EventManager:FireEvent(EventID.OnSwitchMobileHUDLayout, LayoutNumber)
end

function GM_Command:ChangeDSMonsterFramingNodeConfig(PlatformType, PlatformQualityLevel, MonQualityLevel, Key, Value)
  if not (PlatformType and PlatformQualityLevel and MonQualityLevel and Key) or not Value then
    return
  end
  PlatformType = tonumber(PlatformType)
  PlatformQualityLevel = tonumber(PlatformQualityLevel)
  MonQualityLevel = tonumber(MonQualityLevel)
  Value = tonumber(Value)
  self:ServerBattleCommand("ChangeDSMonsterFramingNodeConfig", PlatformType, PlatformQualityLevel, MonQualityLevel, Key, Value)
end

function GM_Command:HideEntertainmentUI(Hide)
  local GMVariable = require("BluePrints.UI.GMInterface.GMVariable")
  if 0 == Hide or "0" == Hide then
    Hide = false
  else
    Hide = true
  end
  if Hide then
    GMVariable.HideEntertainmentUI = true
  else
    GMVariable.HideEntertainmentUI = false
  end
  local UIManager = GWorld.GameInstance:GetGameUIManager()
  local Entertainment = UIManager:GetUIObj("Entertainment")
  if Entertainment then
    if Hide then
      Entertainment:SetRenderOpacity(0)
    else
      Entertainment:SetRenderOpacity(1)
    end
  end
  if Hide then
    EventManager:AddEvent(EventID.LoadUI, GMVariable.HideEntertainmentUIObj, function(obj, UIName)
      Entertainment = UIManager:GetUIObj("Entertainment")
      if Entertainment and GMVariable.HideEntertainmentUI then
        Entertainment:SetRenderOpacity(0)
      end
    end)
  else
    EventManager:RemoveEvent(EventID.LoadUI, GMVariable.HideEntertainmentUIObj)
  end
end

function GM_Command:HideStoryUI(Hide)
  if 0 == Hide or "0" == Hide then
    Hide = false
  else
    Hide = true
  end
  local GMVariable = require("BluePrints.UI.GMInterface.GMVariable")
  if Hide then
    GMVariable.HideStoryUI = true
  else
    GMVariable.HideStoryUI = false
  end
  local TS = TalkSubsystem()
  local Tasks = TS:GetAllTasks()
  if Hide then
    for key, Task in pairs(Tasks) do
      if IsValid(Task.UI) then
        Task.UI:SetRenderOpacity(0)
      end
    end
  else
    for key, Task in pairs(Tasks) do
      if IsValid(Task.UI) then
        Task.UI:SetRenderOpacity(1)
      end
    end
  end
  if Hide then
    EventManager:AddEvent(EventID.LoadUI, GMVariable.HideStoryUIObj, function(obj, UIName)
      TS = TalkSubsystem()
      local Tasks = TS:GetAllTasks()
      if GMVariable.HideStoryUI then
        for key, Task in pairs(Tasks) do
          if IsValid(Task.UI) then
            Task.UI:SetRenderOpacity(0)
          end
        end
      else
        for key, Task in pairs(Tasks) do
          if IsValid(Task.UI) then
            Task.UI:SetRenderOpacity(1)
          end
        end
      end
    end)
  else
    EventManager:RemoveEvent(EventID.LoadUI, GMVariable.HideStoryUIObj)
  end
end

function GM_Command:GetAllOptPackages(Count)
  local GMFunctionLibrary = require("BluePrints.UI.GMInterface.GMFunctionLibrary")
  local ResourceData = DataMgr.Resource
  Count = Count or 10
  for ResourceId, ResourceInfo in pairs(ResourceData) do
    if 7 == ResourceInfo.MaterialClassify then
      GMFunctionLibrary.ExecConsoleCommand(self:GetGameInstance(), "sgm ar " .. ResourceId .. " " .. Count)
      DebugPrint("ayff test resourceid:" .. ResourceId)
    end
  end
end

function GM_Command:ActorSnapShot(Begin, End)
  Begin = tonumber(Begin) or 0
  End = tonumber(End) or 10000
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GWorld.GameInstance, 0)
  if not IsValid(Player) then
    Utils.ScreenPrint("Error: Player not found!")
    return
  end
  local AllActors = TArray(AActor)
  UE4.UGameplayStatics.GetAllActorsOfClass(Player, AActor:StaticClass(), AllActors)
  local ActorTable = AllActors:ToTable()
  local ClassStaticMeshActor = UE4.AStaticMeshActor
  local ClassISMC = UE4.UInstancedStaticMeshComponent
  local TargetActors = {}
  for i, v in pairs(ActorTable) do
    if IsValid(v) then
      local bIsTargetType = false
      if v:IsA(ClassStaticMeshActor) then
        bIsTargetType = true
      elseif v:GetComponentByClass(ClassISMC) then
        bIsTargetType = true
      end
      if bIsTargetType then
        table.insert(TargetActors, v)
      end
    end
  end
  Utils.ScreenPrint("Static/Instanced Actors Count: " .. tostring(#TargetActors))
  local CenterLocation = Player:K2_GetActorLocation()
  local BeginSq = Begin * 100 * (Begin * 100)
  local EndSq = End * 100 * (End * 100)
  for i, v in pairs(TargetActors) do
    local ActorLocation = v:K2_GetActorLocation()
    local DistanceSq = UE4.UKismetMathLibrary.VSizeSquared(ActorLocation - CenterLocation)
    local bInRange = BeginSq <= DistanceSq and EndSq >= DistanceSq
    if bInRange then
      if v:ActorHasTag("HiddenByActorSnapShot") then
        v:SetActorHiddenInGame(false)
        v.Tags:Remove("HiddenByActorSnapShot")
      end
    elseif not v.bHidden then
      v:SetActorHiddenInGame(true)
      v.Tags:AddUnique("HiddenByActorSnapShot")
    end
  end
end

function GM_Command:SetLockHpValue(LockHpValue)
  require("EMLuaConst").OpenCheckHPLock = true
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GWorld.GameInstance, 0)
  if not IsValid(Player) then
    DebugPrint("SetLockHpValue Error: Player not found!")
    return
  end
  if not Player.BuffManager then
    DebugPrint("SetLockHpValue Error: Player BuffManager not found!")
    return
  end
  Player.BuffManager:SetLockHpValue(tonumber(LockHpValue) or 0)
end

function GM_Command:SetLockHpRate(LockHpRate)
  require("EMLuaConst").OpenCheckHPLock = true
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GWorld.GameInstance, 0)
  if not IsValid(Player) then
    DebugPrint("SetLockHpRate Error: Player not found!")
    return
  end
  if not Player.BuffManager then
    DebugPrint("SetLockHpRate Error: Player BuffManager not found!")
    return
  end
  Player.BuffManager:SetLockHpRate(tonumber(LockHpRate) or 0)
end

function GM_Command:TeleportPlayer(PosX, PosY, PosZ)
  PosX = tonumber(PosX)
  PosY = tonumber(PosY)
  PosZ = tonumber(PosZ)
  local FinalPos = UE4.FVector(PosX, PosY, PosZ)
  local GameInstance = self:GetGameInstance()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0)
  Player:K2_SetActorLocation(FinalPos, false, nil, false)
end

function GM_Command:CreateAutoChessMonster(CombatChessId, Index, IsEnemy)
  EventManager:FireEvent(EventID.OnAutoChessCreateMonster, CombatChessId, Index, IsEnemy)
end

function GM_Command:RemoveAutoChessMonster(Index, IsEnemy)
  EventManager:FireEvent(EventID.OnAutoChessRemoveMonster, Index, IsEnemy)
end

function GM_Command:OpenFameMainUI(...)
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  local SystemUIConfig = DataMgr.SystemUI.FameMain
  if nil ~= SystemUIConfig then
    return UIManager:LoadUINew("FameMain", ...)
  end
end

function GM_Command:ReputationExpAdd(...)
  local RegionId, OldLevel, OldExp, CurLevel, CurExp, OnlyShowLevel = ...
  local ReputationExpAddInfo = {
    RegionId = tonumber(RegionId),
    OldLevel = tonumber(OldLevel),
    OldExp = tonumber(OldExp),
    CurLevel = tonumber(CurLevel),
    CurExp = tonumber(CurExp),
    OnlyShowLevel = OnlyShowLevel
  }
  local GameInstance = self:GetGameInstance()
  local UIManager = GameInstance:GetGameUIManager()
  local SystemUIConfig = DataMgr.SystemUI.ReputationLevelUp
  if nil ~= SystemUIConfig then
    return UIManager:LoadUINew("ReputationLevelUp", ReputationExpAddInfo)
  end
end

function GM_Command:OpenAutoChessUI()
  UIManager(self):LoadUINew("AutoChessMain")
end

function GM_Command:SoloTreasureBag(MechanismUid)
  local MechanismUid = tonumber(MechanismUid)
  local InventoryController = require("BluePrints.UI.WBP.SoloTreasure.Widget.Inventory.InventoryController")
  UIManager(self):LoadUINew("SoloTreasureBag", MechanismUid, function(LoadedWidget)
    self.SoloTreasureBagUI = LoadedWidget
    DebugPrint("lgc@ SoloTreasureBag AsyncLoaded MechanismUid =", MechanismUid)
  end, "Async")
end

function GM_Command:CreateNewTreasureItemToPocket(TreasureId, UniqueId)
  if not self.SoloTreasureBagUI then
    self.SoloTreasureBagUI = UIManager(self):GetUI("SoloTreasureBag")
  end
  if not self.SoloTreasureBagUI or not self.SoloTreasureBagUI.InventoryController then
    UIManager(self):ShowUITip("CommonToastMain", GText("添加Item失败,先打开背包界面再添加Item"), 2)
    return
  end
  self.SoloTreasureBagUI.InventoryController:UpdateTreasureItemDataServerNew({
    SubBagIndex = 0,
    Id = TreasureId,
    BagIndex = 17,
    Pos = 0,
    Rotate = false,
    UniqueId = UniqueId
  })
end

function GM_Command:OpenReturnWelcomeBanner()
  UIManager(self):LoadUINew("ComBackWelcomeBanner")
end

function GM_Command:OpenSecPassWordUI(Mode, Min, Max, TextLimit, InitVal)
  Mode = Mode or 4
  Min = Min or 1
  Max = Max or 999999
  TextLimit = TextLimit or 10
  InitVal = InitVal or nil
  UIManager(self):LoadUINew("CommonNumInput", tonumber(Mode), {
    Min = tonumber(Min),
    Max = tonumber(Max),
    TextLimit = tonumber(TextLimit),
    InitVal = tonumber(InitVal)
  })
end

function GM_Command:VerifySecPassword()
  local Callbacks_Style1 = {
    OnSuccess = function(Password)
      DebugPrint("[方式一] 回调成功！密码: " .. tostring(Password))
    end,
    OnCancel = function()
      DebugPrint("[方式一] 回调取消！")
    end
  }
  SecondaryPasswordController:RequestSecPasswordValidation(Callbacks_Style1)
end

function GM_Command:TestServerRandomCreator(DungeonId)
  DebugPrint("gmy@GM_Command GM_Command:TestServerRandomCreator", DungeonId)
  local SoloTreasureUtils = require("Utils.SoloTreasureUtils")
  DungeonId = tonumber(DungeonId)
  local RandomPointsMap = SoloTreasureUtils:GenerateRandomPointsList(DungeonId)
  if not next(RandomPointsMap) then
    DebugPrint(string.format("错误: 找不到DungeonId=%d的随机点数据或生成失败", DungeonId))
    return
  end
  DebugPrint(string.format("=== 副本随机点生成结果 (DungeonId=%d) ===", DungeonId))
  local TotalCount = 0
  for RandomRuleId, PointResults in pairs(RandomPointsMap) do
    local Points = {}
    for SDRCIndex, RandomTableId in pairs(PointResults) do
      table.insert(Points, {Index = SDRCIndex, TableId = RandomTableId})
    end
    table.sort(Points, function(a, b)
      return a.Index < b.Index
    end)
    local Count = #Points
    TotalCount = TotalCount + Count
    DebugPrint(string.format("  RandomRuleId=%d: 生成了%d个点", RandomRuleId, Count))
    for _, Point in ipairs(Points) do
      DebugPrint(string.format("    - SDRC索引=%d, 随机表ID=%d", Point.Index, Point.TableId))
    end
  end
  DebugPrint(string.format("总计: %d个随机点", TotalCount))
  DebugPrint("==========================================")
  return RandomPointsMap
end

function GM_Command:TestServerStaticCreator(DungeonId)
  DebugPrint("gmy@GM_Command GM_Command:TestServerStaticCreator", DungeonId)
  local SoloTreasureUtils = require("Utils.SoloTreasureUtils")
  DungeonId = tonumber(DungeonId)
  local StaticPointsList = SoloTreasureUtils:GenerateStaticPointsList(DungeonId)
  if 0 == #StaticPointsList then
    DebugPrint(string.format("错误: 找不到DungeonId=%d的静态点数据", DungeonId))
    return
  end
  DebugPrint(string.format("=== 副本静态点生成结果 (DungeonId=%d) ===", DungeonId))
  DebugPrint(string.format("总静态点数量: %d", #StaticPointsList))
  DebugPrint(string.format("静态点ID列表: %s", table.concat(StaticPointsList, ", ")))
  DebugPrint("==========================================")
  return StaticPointsList
end

function GM_Command:ShowWaterMark(Text)
  GWorld.GameInstance:GetGameUIManager():LoadUINew("WaterMark", Text)
end

function GM_Command:EnableShowLevelLoadingInfo(bEnabled)
  bEnabled = tonumber(bEnabled)
  if nil == bEnabled or 0 == bEnabled then
    bEnabled = false
  else
    bEnabled = true
  end
  local GMVariable = require("BluePrints.UI.GMInterface.GMVariable")
  GMVariable.EnableShowLevelLoadingInfo = bEnabled
end

function GM_Command:ExportAllAssetPathFromModelData()
  UE4.URolePreloadGameInstanceSubsystem.ExportAllAssetPathFromModelData()
end

function GM_Command:SetLOD(ActorName, ForceLODIndex)
  local GameInstance = self:GetGameInstance()
  if not GameInstance then
    return
  end
  local PlayerCharacters = TArray(APlayerCharacter)
  UGameplayStatics.GetAllActorsOfClass(GameInstance, APlayerCharacter:StaticClass(), PlayerCharacters)
  local MonsterCharacters = TArray(AMonsterCharacter)
  UGameplayStatics.GetAllActorsOfClass(GameInstance, AMonsterCharacter:StaticClass(), MonsterCharacters)
  local AttachedActors = TArray(AActor)
  for _, PlayerCharacter in pairs(PlayerCharacters) do
    local Name = PlayerCharacter:GetName()
    if Name == ActorName then
      local SkeletalMeshComponents = PlayerCharacter:K2_GetComponentsByClass(USkeletalMeshComponent)
      for _, SkeletalMeshComponent in pairs(SkeletalMeshComponents) do
        SkeletalMeshComponent:SetForcedLOD(tonumber(ForceLODIndex))
        DebugPrint(string.format("%s SetLOD to: %s", UKismetSystemLibrary.GetObjectName(SkeletalMeshComponent), ForceLODIndex))
      end
      PlayerCharacter:GetAttachedActors(AttachedActors)
      for _, AttachedActor in pairs(AttachedActors) do
        local AttachedActorSkeletalMeshComponents = AttachedActor:K2_GetComponentsByClass(USkeletalMeshComponent)
        for _, AttachedActorSkeletalMeshComponent in pairs(AttachedActorSkeletalMeshComponents) do
          AttachedActorSkeletalMeshComponent:SetForcedLOD(tonumber(ForceLODIndex))
          DebugPrint(string.format("%s SetLOD to: %s", UKismetSystemLibrary.GetObjectName(AttachedActorSkeletalMeshComponent), ForceLODIndex))
        end
      end
    end
  end
  for _, MonsterCharacter in pairs(MonsterCharacters) do
    local Name = MonsterCharacter:GetName()
    if Name == ActorName then
      local SkeletalMeshComponents = MonsterCharacter:K2_GetComponentsByClass(USkeletalMeshComponent)
      for _, SkeletalMeshComponent in pairs(SkeletalMeshComponents) do
        SkeletalMeshComponent:SetForcedLOD(tonumber(ForceLODIndex))
        DebugPrint(string.format("%s SetLOD to: %s", UKismetSystemLibrary.GetObjectName(SkeletalMeshComponent), ForceLODIndex))
      end
      MonsterCharacter:GetAttachedActors(AttachedActors)
      for _, AttachedActor in pairs(AttachedActors) do
        local AttachedActorSkeletalMeshComponents = AttachedActor:K2_GetComponentsByClass(USkeletalMeshComponent)
        for _, AttachedActorSkeletalMeshComponent in pairs(AttachedActorSkeletalMeshComponents) do
          AttachedActorSkeletalMeshComponent:SetForcedLOD(tonumber(ForceLODIndex))
          DebugPrint(string.format("%s SetLOD to: %s", UKismetSystemLibrary.GetObjectName(AttachedActorSkeletalMeshComponent), ForceLODIndex))
        end
      end
    end
  end
end

function GM_Command:ExportHairAnimSequence(OldAnimSequencePath)
  if "" == OldAnimSequencePath then
    DebugPrint("输入的AnimSequencePath不能为空")
    return
  end
  local AnimSequence = LoadObject(OldAnimSequencePath)
  if not AnimSequence then
    DebugPrint(OldAnimSequencePath .. "加载失败")
    return
  end
  local Manager = UHairAnimSequenceExportManager.Get()
  if not Manager then
    return
  end
  local GameInstance = self:GetGameInstance()
  if not GameInstance then
    return
  end
  local OutNpcs = UE4.UGameplayStatics.GetAllActorsOfClass(GameInstance, UE4.ANpcCharacter)
  for _, Npc in pairs(OutNpcs) do
    local HairID = Npc.HairID
    if HairID then
      Manager:K2_ExportAnimSequence(Npc, AnimSequence)
    end
    break
  end
end

function GM_Command:TestPlay(HairAnimationSequencePath)
  if "" == HairAnimationSequencePath then
    return
  end
  local HairAnimationSequence = LoadObject(HairAnimationSequencePath)
  if not HairAnimationSequence then
    return
  end
  local Manager = UHairAnimSequenceExportManager.Get()
  if not Manager then
    return
  end
  local GameInstance = self:GetGameInstance()
  if not GameInstance then
    return
  end
  local Count = 1
  local OutNpcs = UE4.UGameplayStatics.GetAllActorsOfClass(GameInstance, UE4.ANpcCharacter)
  local BodyAnimationSequence
  for _, Npc in pairs(OutNpcs) do
    if 1 == Count then
      local SkeletalMeshComponents = Npc:K2_GetComponentsByClass(USkeletalMeshComponent)
      for _, SkeletalMeshComponent in pairs(SkeletalMeshComponents) do
        local Name = UKismetSystemLibrary.GetObjectName(SkeletalMeshComponent)
        if "Hair_SM" == Name then
          local SMName = UKismetSystemLibrary.GetObjectName(SkeletalMeshComponent.SkeletalMesh)
          local Suffix = "_" .. SMName
          local BodyAnimationSequencePath = HairAnimationSequencePath:gsub(Suffix, "")
          BodyAnimationSequence = LoadObject(BodyAnimationSequencePath)
          if not BodyAnimationSequence then
            return
          end
          Manager:K2_PlayBodyAnimation(Npc, BodyAnimationSequence, true)
          Manager:K2_PlayHairAnimation(Npc, HairAnimationSequence, true)
        end
      end
    else
      local SkeletalMeshComponents = Npc:K2_GetComponentsByClass(UMonSkeletalMeshComponent)
      for _, SkeletalMeshComponent in pairs(SkeletalMeshComponents) do
        Manager:K2_PlayBodyAnimation(Npc, BodyAnimationSequence, true)
      end
    end
    Count = Count + 1
  end
end

function GM_Command:GP()
  URuntimeCommonFunctionLibrary.EnableInsightsForGameplayEngine()
end

function GM_Command:GenerateNpcLocation(count)
  local GameInstance = GWorld.GameInstance
  if GameInstance then
    local TalkContext = GameInstance:GetTalkContext()
    if IsValid(TalkContext) then
      local res = TalkContext:GetNPCStandPositions(UE4.UGameplayStatics.GetPlayerCharacter(GameInstance, 0), count, true)
      DebugPrint("GM_Command:GenerateNpcLocation", #res)
    end
  end
end

function GM_Command:TestGuildWarRanking()
  local PersonInfoModel = require("BluePrints.UI.WBP.PersonInfo.PersonInfoModel")
  local SerializeUtils = require("Utils.SerializeUtils")
  local MockSquadTable = {
    AvatarInfo = {
      CharacterInfo = {
        RoleInfo = {
          RoleId = 5301,
          Level = 80,
          GradeLevel = 6,
          BreakLevel = 0,
          ModSuitIndex = 1
        },
        MeleeWeapon = {
          WeaponId = 10204,
          Level = 80,
          EnhanceLevel = 6,
          SkinId = 3010402
        },
        AppearanceSuit = {
          SkinId = 5301,
          IsShowPartMesh = true,
          CharId = 5301
        }
      },
      PhantomInfo1 = {
        RoleInfo = {RoleId = 1801, Level = 80}
      },
      PhantomInfo2 = {
        RoleInfo = {RoleId = 2401, Level = 80}
      }
    },
    CommonCombatInfo = {pet_id = 4153, pet_level = 60}
  }
  local MockSquadStr = SerializeUtils:Serialize(MockSquadTable)
  local MockRankData = {}
  for i = 1, 3 do
    local Record = {
      SeasonId = 100 + i,
      Rank = i,
      PreRaidGroupId = 1,
      Score = 10000 - i * 1000,
      UpdateTime = os.time(),
      Squad = MockSquadStr,
      Nickname = "MockPlayer_" .. i,
      Uid = 10000 + i
    }
    if 2 == i then
      local MockSquadTable2 = {
        AvatarInfo = {
          CharacterInfo = {
            RoleInfo = {RoleId = 1801, Level = 80},
            MeleeWeapon = {WeaponId = 10204, Level = 80},
            AppearanceSuit = {SkinId = 1801, CharId = 1801}
          },
          PhantomInfo1 = {
            RoleInfo = {RoleId = 5301, Level = 80}
          },
          PhantomInfo2 = {
            RoleInfo = {RoleId = 2401, Level = 80}
          }
        },
        CommonCombatInfo = {pet_id = 4153, pet_level = 60}
      }
      Record.Squad = SerializeUtils:Serialize(MockSquadTable2)
      Record.Score = 5000
      Record.PreRaidGroupId = 3
    elseif 3 == i then
      Record.Score = 2000
      Record.PreRaidGroupId = 4
    end
    table.insert(MockRankData, Record)
  end
  PersonInfoModel.OtherPersonInfo = {
    Uuid = 10001,
    Nickname = "MockTargetPlayer",
    Level = 80,
    HeadIconId = 1,
    HeadFrameId = 1,
    TitleBefore = 0,
    TitleAfter = 0,
    TitleFrame = 0
  }
  PersonInfoModel.DebugCachedRankData = MockRankData
  if ScreenPrint then
    ScreenPrint("TestGuildWarRanking: Cached Mock Data. Open Personal Info -> History Rank to see it.")
  end
  print("TestGuildWarRanking: Cached Mock Data into PersonInfoModel.DebugCachedRankData")
end

function GM_Command:GetMultiOptRewards(Count)
  local RewardBox = require("BluePrints.Client.CustomTypes.SimpleRewardBox")
  local UIUtils = require("Utils.UIUtils")
  Count = tonumber(Count)
  Count = Count or 10
  local ResourceData = DataMgr.Resource or {}
  local Rewards = RewardBox:New()
  local OptPackageCount = 0
  for ResourceId, ResourceInfo in pairs(ResourceData) do
    if 7 == ResourceInfo.MaterialClassify and ResourceInfo.UseEffectType ~= "RandomSelectPack" and ResourceInfo.UseEffectType ~= "SelectWeapon" then
      Rewards:AddResource(ResourceId, Count)
    end
  end
  local RewardTable = Rewards:Dump()
  for _, count in pairs(RewardTable.Resources or {}) do
    if (count or 0) > 0 then
      OptPackageCount = OptPackageCount + 1
    end
  end
  self:GetAllOptPackages(Count)
  UIUtils.ShowGetItemPage(nil, nil, nil, RewardTable, true, nil, nil)
  return RewardTable
end

function GM_Command:TestCoopCreate()
  local UI = UIManager(self):LoadUINew("CoopCreate")
  if UI then
    UI:Init()
  end
end

function GM_Command:TestRaceInGame(flag)
  if "1" == flag then
    local UI = UIManager(self):LoadUINew("ActivityRacingResult")
    local TotalPlayerList = {
      [4011] = {
        No = 1,
        Speed = 1.18,
        Ranking = 2,
        RumorList = {
          1001,
          1004,
          2002
        }
      },
      [4012] = {
        No = 2,
        Speed = 1.05,
        Ranking = 8,
        RumorList = {
          1002,
          2001,
          2004
        }
      },
      [4013] = {
        No = 3,
        Speed = 1.32,
        Ranking = 1,
        RumorList = {1003, 1006}
      },
      [4021] = {
        No = 4,
        Speed = 0.98,
        Ranking = 10,
        RumorList = {2001, 2003}
      },
      [4022] = {
        No = 5,
        Speed = 1.12,
        Ranking = 5,
        RumorList = {
          1002,
          1005,
          2001
        }
      },
      [4023] = {
        No = 6,
        Speed = 1.08,
        Ranking = 6,
        RumorList = {1001, 2002}
      },
      [4031] = {
        No = 7,
        Speed = 0.92,
        Ranking = 14,
        RumorList = {2003, 2005}
      },
      [4032] = {
        No = 8,
        Speed = 1.24,
        Ranking = 3,
        RumorList = {1004, 1001}
      },
      [4033] = {
        No = 9,
        Speed = 1.01,
        Ranking = 11,
        RumorList = {2002, 1001}
      },
      [4039] = {
        No = 10,
        Speed = 1.16,
        Ranking = 4,
        RumorList = {1003, 2001}
      },
      [4041] = {
        No = 11,
        Speed = 0.95,
        Ranking = 13,
        RumorList = {2004}
      },
      [4042] = {
        No = 12,
        Speed = 1.09,
        Ranking = 7,
        RumorList = {1002, 2002}
      },
      [4043] = {
        No = 13,
        Speed = 0.88,
        Ranking = 17,
        RumorList = {2006}
      },
      [4049] = {
        No = 14,
        Speed = 1.03,
        Ranking = 9,
        RumorList = {1001, 2003}
      },
      [4051] = {
        No = 15,
        Speed = 0.9,
        Ranking = 16,
        RumorList = {2005, 2001}
      },
      [4052] = {
        No = 16,
        Speed = 1.21,
        Ranking = 12,
        RumorList = {1005, 2002}
      },
      [4053] = {
        No = 17,
        Speed = 0.86,
        Ranking = 18,
        RumorList = {2003, 2006}
      },
      [4059] = {
        No = 18,
        Speed = 1.14,
        Ranking = 15,
        RumorList = {1003, 2004}
      }
    }
    local testPlayerList = {
      4011,
      4012,
      4013,
      4021
    }
    UI:ShowList(TotalPlayerList, testPlayerList)
  else
    local UI = UIManager(self):LoadUINew("PetRaceInGame")
  end
end

function GM_Command:ChangeMonsterPhysicsAsset(bUseMinimal, Eid)
  bUseMinimal = tonumber(bUseMinimal)
  
  local function ApplyToMonster(Monster)
    local MonsterEid = tostring(Monster.Eid or "Unknown")
    local Mesh = Monster.Mesh
    if not IsValid(Mesh) or not IsValid(Mesh.SkeletalMesh) then
      DebugPrint(string.format("[CMPA] Eid=%s invalid mesh", MonsterEid))
      return
    end
    if Mesh:IsAnySimulatingPhysics() then
      DebugPrint(string.format("[CMPA] Eid=%s skipped: simulating physics", MonsterEid))
      return
    end
    local SourceAsset = Mesh.SkeletalMesh:GetPhysicsAsset()
    if not IsValid(SourceAsset) then
      DebugPrint(string.format("[CMPA] Eid=%s invalid Physics Asset", MonsterEid))
      return
    end
    local SourcePath = UE4.UKismetSystemLibrary.GetPathName(SourceAsset)
    local Suffix = 1 == bUseMinimal and "_Minimal" or ""
    local PackagePath, ObjectName = string.match(SourcePath, "^(.*)%.([^%.]+)$")
    if not PackagePath or not ObjectName then
      DebugPrint(string.format("[CMPA] Eid=%s invalid asset path: %s", MonsterEid, tostring(SourcePath)))
      return
    end
    PackagePath = string.gsub(PackagePath, "_Minimal$", "")
    PackagePath = string.gsub(PackagePath, "_Lite$", "")
    ObjectName = string.gsub(ObjectName, "_Minimal$", "")
    ObjectName = string.gsub(ObjectName, "_Lite$", "")
    local TargetPath = PackagePath .. Suffix .. "." .. ObjectName .. Suffix
    local TargetAsset = UE4.UResourceLibrary.FindObject(self.Player, TargetPath)
    if not IsValid(TargetAsset) then
      TargetAsset = LoadObject(TargetPath)
      if not IsValid(TargetAsset) then
        DebugPrint(string.format("[CMPA] Eid=%s asset can not find physics asset: %s", MonsterEid, TargetPath))
        return
      end
    end
    Mesh:SetPhysicsAsset(TargetAsset)
  end
  
  local BattleInst = Battle(self.Player)
  if not BattleInst then
    return
  end
  if Eid then
    Eid = tonumber(Eid)
    if not Eid then
      DebugPrint("[CMPA] Eid invalid")
      return
    end
    local Monster = BattleInst:GetEntity(Eid)
    if not (Monster and Monster.IsMonster) or not Monster:IsMonster() then
      DebugPrint(string.format("[CMPA] monster Eid=%d not found", Eid))
      return
    end
    ApplyToMonster(Monster)
  else
    local Entities = BattleInst:GetAllEntities()
    for _, Entity in pairs(Entities or {}) do
      if Entity and Entity.IsMonster and Entity:IsMonster() then
        ApplyToMonster(Entity)
      end
    end
  end
  DebugPrint("[CMPA] finish change physics asset")
end

function GM_Command:TestCoopRank(RoomConfId, RoomUniId)
  local CoopModel = require("BluePrints.UI.WBP.Activity.PC.Coop.Model.CoopModel")
  
  local function OpenCoopRank(SelfRankInfo, TopNInfo, RoomData)
    local UI = UIManager(self):LoadUINew("CoopRank", SelfRankInfo, TopNInfo, RoomData)
    if not UI and Utils.ScreenPrint then
      Utils.ScreenPrint("TestCoopRank: Load CoopRank failed")
    end
  end
  
  local Avatar = GWorld:GetAvatar()
  if nil ~= RoomConfId then
    RoomConfId = tonumber(RoomConfId) or RoomConfId
    RoomUniId = tonumber(RoomUniId) or RoomUniId
    if not Avatar then
      if Utils.ScreenPrint then
        Utils.ScreenPrint("TestCoopRank(server): Avatar is nil")
      end
      return
    end
    if nil == RoomUniId then
      if Utils.ScreenPrint then
        Utils.ScreenPrint("TestCoopRank(server): RoomUniId is nil")
      end
      return
    end
    local RoomData = {RoomConfId = RoomConfId, RoomUniqueId = RoomUniId}
    CoopModel:AsyncCombatGetRoomRankData(RoomData, function(SelfRankInfo, TopNInfo, RankingRoomData)
      OpenCoopRank(SelfRankInfo, TopNInfo, RankingRoomData)
      if Utils.ScreenPrint then
        Utils.ScreenPrint("TestCoopRank(server): rank data received")
      end
    end, RoomUniId)
    return
  end
  local SerializeUtils = require("Utils.SerializeUtils")
  
  local function BuildMockSquad(RoleId1, RoleId2, RoleId3, PetId)
    local MockSquad = {
      AvatarInfo = {
        CharacterInfo = {
          RoleInfo = {RoleId = RoleId1, Level = 80}
        },
        PhantomInfo1 = {
          RoleInfo = {RoleId = RoleId2, Level = 80}
        },
        PhantomInfo2 = {
          RoleInfo = {RoleId = RoleId3, Level = 80}
        }
      },
      CommonCombatInfo = {pet_id = PetId, pet_level = 60}
    }
    return SerializeUtils:Serialize(MockSquad)
  end
  
  local SelfRankInfo = {
    Rank = 2,
    Score = 9876,
    Uid = Avatar and Avatar.Uid,
    Nickname = Avatar and Avatar.Nickname,
    Level = Avatar and Avatar.Level,
    HeadIconId = Avatar and Avatar.HeadIconId,
    HeadFrameId = Avatar and Avatar.HeadFrameId,
    TitleBefore = Avatar and Avatar.TitleBefore,
    TitleAfter = Avatar and Avatar.TitleAfter,
    TitleFrame = Avatar and Avatar.TitleFrame,
    Squad = BuildMockSquad(5301, 1801, 2401, 4153),
    MaxSquad = BuildMockSquad(5301, 1801, 2401, 4153),
    IsMaster = true,
    IsMvp = false,
    RoomConfId = 1
  }
  local TopNInfo = {
    {
      Uid = 100001,
      Nickname = "CoopRank_Player_1",
      Level = 65,
      Score = 12000,
      HeadIconId = 1,
      HeadFrameId = 1,
      TitleBefore = 0,
      TitleAfter = 0,
      TitleFrame = 10001,
      Squad = BuildMockSquad(2101, 1101, 2301, 4153),
      MaxSquad = BuildMockSquad(2101, 1101, 2301, 4153),
      IsMaster = false,
      IsMvp = true,
      RoomConfId = 1
    },
    {
      Uid = Avatar and Avatar.Uid or 100002,
      Nickname = Avatar and Avatar.Nickname or "CoopRank_Player_2",
      Level = Avatar and Avatar.Level or 65,
      Score = 9876,
      HeadIconId = Avatar and Avatar.HeadIconId or 1,
      HeadFrameId = Avatar and Avatar.HeadFrameId or 1,
      TitleBefore = Avatar and Avatar.TitleBefore or 0,
      TitleAfter = Avatar and Avatar.TitleAfter or 0,
      TitleFrame = Avatar and Avatar.TitleFrame or 10001,
      Squad = BuildMockSquad(5301, 1801, 2401, 4153),
      MaxSquad = BuildMockSquad(5301, 1801, 2401, 4153),
      IsMaster = true,
      IsMvp = false,
      RoomConfId = 1
    },
    {
      Uid = 100003,
      Nickname = "CoopRank_Player_3",
      Level = 65,
      Score = 8765,
      HeadIconId = 1,
      HeadFrameId = 1,
      TitleBefore = 0,
      TitleAfter = 0,
      TitleFrame = 10001,
      Squad = BuildMockSquad(1101, 2102, 5301, 4153),
      MaxSquad = BuildMockSquad(1101, 2102, 5301, 4153),
      IsMaster = false,
      IsMvp = false,
      RoomConfId = 1
    },
    {
      Uid = 100004,
      Nickname = "CoopRank_Player_4",
      Level = 65,
      Score = 7000,
      HeadIconId = 1,
      HeadFrameId = 1,
      TitleBefore = 0,
      TitleAfter = 0,
      TitleFrame = 10001,
      Squad = BuildMockSquad(1101, 2102, 5301, 4153),
      MaxSquad = BuildMockSquad(1101, 2102, 5301, 4153),
      IsMaster = false,
      IsMvp = false,
      RoomConfId = 1
    },
    {
      Uid = 100005,
      Nickname = "CoopRank_Player_5",
      Level = 65,
      Score = 6000,
      HeadIconId = 1,
      HeadFrameId = 1,
      TitleBefore = 0,
      TitleAfter = 0,
      TitleFrame = 10001,
      Squad = BuildMockSquad(1101, 2102, 5301, 4153),
      MaxSquad = BuildMockSquad(1101, 2102, 5301, 4153),
      IsMaster = false,
      IsMvp = false,
      RoomConfId = 1
    }
  }
  OpenCoopRank(SelfRankInfo, TopNInfo, {
    RoomConfId = SelfRankInfo.RoomConfId
  })
end

function GM_Command:Copymode(Step)
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(GWorld.GameInstance, 0)
  Step = tonumber(Step) or 1
  if 1 == Step then
    Player:CopyModeEnter()
  elseif 2 == Step then
    Player:CopyModeExit()
  end
end

function GM_Command:FindTrainByUnitId(UnitId)
  local TrainModule = require("BluePrints.Item.Mechanism.BP_SplineTrain_Dynamic_C")
  local allTrains = TrainModule.GetAllTrains()
  for train, _ in pairs(allTrains) do
    if IsValid(train) and train.UnitId == UnitId then
      return train
    end
  end
  return nil
end

function GM_Command:ListAllTrains()
  local TrainModule = require("BluePrints.Item.Mechanism.BP_SplineTrain_Dynamic_C")
  local allTrains = TrainModule.GetAllTrains()
  local count = 0
  for train, _ in pairs(allTrains) do
    if IsValid(train) then
      count = count + 1
      ScreenPrint(string.format("Train[%d]: UnitId=%s  Name=%s  IsMoving=%s  Carriages=%d", count, tostring(train.UnitId), train:GetName(), tostring(train.IsMoving), train.ActiveMeshCount or 0))
    end
  end
  if 0 == count then
    ScreenPrint("No trains found in level")
  else
    ScreenPrint(string.format("Total: %d train(s)", count))
  end
  return count
end

function GM_Command:TrainMove(...)
  local args = {
    ...
  }
  local UnitId = tonumber(args[1])
  local bStart
  if args[2] then
    bStart = "0" ~= args[2]
  end
  if not UnitId then
    self:ListAllTrains()
    ScreenPrint("Usage: gm TrainMove <UnitId> [1=start / 0=stop]")
    return
  end
  local train = self:FindTrainByUnitId(UnitId)
  if not train or not IsValid(train) then
    ScreenPrint(string.format("Train with UnitId=%d not found!", UnitId))
    self:ListAllTrains()
    return
  end
  if nil == bStart then
    if train.IsMoving then
      train:StopTrainMove()
      ScreenPrint(string.format("Train %d STOPPED", UnitId))
    else
      train:StartTrainMove()
      ScreenPrint(string.format("Train %d STARTED", UnitId))
    end
  elseif bStart then
    train:StartTrainMove()
    ScreenPrint(string.format("Train %d STARTED", UnitId))
  else
    train:StopTrainMove()
    ScreenPrint(string.format("Train %d STOPPED", UnitId))
  end
end

function GM_Command:TrainHide(...)
  local args = {
    ...
  }
  local UnitId = tonumber(args[1])
  if not UnitId then
    self:ListAllTrains()
    ScreenPrint("Usage: gm TrainHide <UnitId>")
    return
  end
  local train = self:FindTrainByUnitId(UnitId)
  if not train or not IsValid(train) then
    ScreenPrint(string.format("Train with UnitId=%d not found!", UnitId))
    return
  end
  train:HideTrain()
  ScreenPrint(string.format("Train %d hidden (use TrainShow + state0 to restore)", UnitId))
end

function GM_Command:TrainShow(...)
  local args = {
    ...
  }
  local UnitId = tonumber(args[1])
  if not UnitId then
    self:ListAllTrains()
    ScreenPrint("Usage: gm TrainShow <UnitId>")
    return
  end
  local train = self:FindTrainByUnitId(UnitId)
  if not train or not IsValid(train) then
    ScreenPrint(string.format("Train with UnitId=%d not found!", UnitId))
    return
  end
  train:ShowTrain()
  train:ClearCarriages()
  train._LastInitParamsSnapshot = nil
  train:EnsureTrainInitialized(nil)
  ScreenPrint(string.format("Train %d shown and rebuilt", UnitId))
end

function GM_Command:TrainDestroy(...)
  local args = {
    ...
  }
  local UnitId = tonumber(args[1])
  if not UnitId then
    self:ListAllTrains()
    ScreenPrint("Usage: gm TrainDestroy <UnitId>  (IRREVERSIBLE!)")
    return
  end
  local train = self:FindTrainByUnitId(UnitId)
  if not train or not IsValid(train) then
    ScreenPrint(string.format("Train with UnitId=%d not found!", UnitId))
    return
  end
  train:DestroyTrain()
  ScreenPrint(string.format("Train %d DESTROYED (actor deleted)", UnitId))
end

function GM_Command:TrainCarriage(...)
  local args = {
    ...
  }
  local UnitId = tonumber(args[1])
  local count = tonumber(args[2])
  if not (UnitId and count) or count < 1 then
    self:ListAllTrains()
    ScreenPrint("Usage: gm TrainCarriage <UnitId> <count>  (count >= 1)")
    return
  end
  local train = self:FindTrainByUnitId(UnitId)
  if not train or not IsValid(train) then
    ScreenPrint(string.format("Train with UnitId=%d not found!", UnitId))
    return
  end
  train:SetCarriageCount(count)
  ScreenPrint(string.format("Train %d carriage count set to %d and rebuilt", UnitId, count))
end

function GM_Command:TrainSpawn(...)
  local args = {
    ...
  }
  local UnitId = tonumber(args[1])
  if not UnitId then
    ScreenPrint("Usage: gm TrainSpawn <UnitId>")
    return
  end
  local train = self:FindTrainByUnitId(UnitId)
  if train and IsValid(train) then
    train:ResetToState0Runtime()
    train:UpdateTriggerBoxes()
    ScreenPrint(string.format("Train %d already exists, reset to state 0", UnitId))
    return
  end
  local GameMode = UE4.UGameplayStatics.GetGameMode(self.Player)
  if not GameMode or not GameMode.TriggerMechanism then
    ScreenPrint("Cannot spawn: no GameMode.TriggerMechanism")
    return
  end
  local mechanismData = DataMgr.Mechanism[UnitId]
  local stateId
  if mechanismData and mechanismData.StateIdList then
    for _, id in ipairs(mechanismData.StateIdList) do
      if type(id) == "number" and 0 == id % 10 then
        stateId = id
        break
      end
    end
  end
  stateId = stateId or UnitId * 10
  GameMode:TriggerMechanism(UnitId, stateId)
  ScreenPrint(string.format("Train %d spawn triggered: StateId=%d", UnitId, stateId))
end

function GM_Command:TrainState(...)
  local args = {
    ...
  }
  local UnitId = tonumber(args[1])
  local stateNum = tonumber(args[2])
  if not UnitId or nil == stateNum then
    self:ListAllTrains()
    ScreenPrint("Usage: gm TrainState <UnitId> <stateNum>")
    ScreenPrint("  stateNum: 0=Init(stop)  1=Move(start)  2=...")
    return
  end
  local train = self:FindTrainByUnitId(UnitId)
  if not train or not IsValid(train) then
    ScreenPrint(string.format("Train with UnitId=%d not found!", UnitId))
    self:ListAllTrains()
    return
  end
  local mechanismData = DataMgr.Mechanism[UnitId]
  local targetStateId
  if mechanismData and mechanismData.StateIdList then
    for _, id in ipairs(mechanismData.StateIdList) do
      if type(id) == "number" and id % 10 == stateNum then
        targetStateId = id
        break
      end
    end
  end
  if not targetStateId then
    ScreenPrint(string.format("Train %d: no StateId found for stateNum=%d in StateIdList", UnitId, stateNum))
    return
  end
  local prevState = train.StateId and train.StateId % 10 or "?"
  train:ChangeState("Manual", 0, targetStateId)
  ScreenPrint(string.format("Train %d state: %s -> %d (StateId=%d, Manual)", UnitId, tostring(prevState), stateNum, targetStateId))
end

function GM_Command:ListManualCombat(...)
  local args = {
    ...
  }
  local filterId = tonumber(args[1])
  local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
  if not GameState or not GameState.ManualActiveCombat then
    ScreenPrint("[ManualActiveCombat] GameState or ManualActiveCombat is nil")
    return
  end
  local count = 0
  local found = false
  for manualId, combatItem in pairs(GameState.ManualActiveCombat) do
    if not filterId or manualId == filterId then
      count = count + 1
      if IsValid(combatItem) then
        found = true
        local msg = string.format("[ManualActiveCombat] [%d] ManualItemId=%s UnitId=%s Name=%s StateId=%s BpBorn=%s InitSuccess=%s", count, tostring(manualId), tostring(combatItem.UnitId), combatItem:GetName(), tostring(combatItem.StateId), tostring(combatItem.BpBorn), tostring(combatItem.InitSuccess))
        ScreenPrint(msg)
        print(_G.LogTag, msg)
      else
        local msg = string.format("[ManualActiveCombat] [%d] ManualItemId=%s INVALID actor", count, tostring(manualId))
        ScreenPrint(msg)
        print(_G.LogTag, msg)
      end
    end
  end
  if filterId and not found then
    ScreenPrint(string.format("[ManualActiveCombat] ManualItemId=%d NOT registered (total in map: check all entries with gm ListManualCombat)", filterId))
  elseif 0 == count then
    ScreenPrint("[ManualActiveCombat] empty — no manual mechanisms registered yet")
  else
    ScreenPrint(string.format("[ManualActiveCombat] total listed: %d", count))
  end
  return count
end

function GM_Command:DbgTrainInit(...)
  local args = {
    ...
  }
  local filterId = tonumber(args[1])
  local GameMode = UE4.UGameplayStatics.GetGameMode(GWorld.GameInstance)
  if not GameMode then
    ScreenPrint("[ManualActiveCombat] DbgTrainInit: no GameMode")
    return
  end
  local found = 0
  
  local function dumpActor(actor, source)
    if not IsValid(actor) then
      return
    end
    if filterId and actor.ManualItemId ~= filterId then
      return
    end
    found = found + 1
    local lines = {
      string.format("[ManualActiveCombat] DbgTrainInit (%s)", source),
      string.format("  Name=%s ManualItemId=%s UnitId=%s UnitType=%s", actor:GetName(), tostring(actor.ManualItemId), tostring(actor.UnitId), tostring(actor.UnitType)),
      string.format("  BpBorn=%s InitSuccess=%s ServerInitSuccess=%s IsAuthority=%s", tostring(actor.BpBorn), tostring(actor.InitSuccess), tostring(actor.ServerInitSuccess), tostring(IsAuthority(actor)))
    }
    if actor.InitTags then
      local tagStr = {}
      for tag, val in pairs(actor.InitTags) do
        table.insert(tagStr, tostring(tag) .. "=" .. tostring(val))
      end
      table.insert(lines, "  InitTags: " .. table.concat(tagStr, ", "))
    end
    for _, line in ipairs(lines) do
      ScreenPrint(line)
      print(_G.LogTag, line)
    end
    if actor.TryInitActorInfo then
      actor:TryInitActorInfo("BeginPlay")
      actor:TryInitActorInfo("InitInfo")
      actor:TryInitActorInfo("Battle")
      actor:TryInitActorInfo("OnInit")
      ScreenPrint("  -> forced TryInitActorInfo x4")
    end
    if actor.RegisterToGameState and (actor.InitSuccess or actor.ManualItemId > 0) then
      actor:RegisterToGameState()
      ScreenPrint("  -> called RegisterToGameState")
    end
    self:ListManualCombat(actor.ManualItemId)
  end
  
  if GameMode.BPBornActor then
    for _, actor in pairs(GameMode.BPBornActor:ToTable()) do
      dumpActor(actor, "BPBornActor")
    end
  end
  local TrainModule = require("BluePrints.Item.Mechanism.BP_SplineTrain_Dynamic_C")
  for train, _ in pairs(TrainModule.GetAllTrains()) do
    dumpActor(train, "AllTrains")
  end
  if 0 == found then
    ScreenPrint("[ManualActiveCombat] DbgTrainInit: no matching actor (check BpBorn/ManualItemId)")
    ScreenPrint("  Hint: restart PIE after lua change; check server log if Play As Client")
  end
  return found
end

function GM_Command:TrainManualItem(...)
  local args = {
    ...
  }
  local manualItemId = tonumber(args[1]) or 170504001
  local componentStateId = tonumber(args[2]) or 1705041
  local stateId = tonumber(args[3]) or 0
  local questId = tonumber(args[4]) or 0
  
  local function doTrigger()
    self:ListManualCombat(manualItemId)
    local GameMode = UE4.UGameplayStatics.GetGameMode(GWorld.GameInstance)
    if not GameMode or not GameMode.TriggerMechanismManualItem then
      ScreenPrint("GameMode.TriggerMechanismManualItem not found")
      return
    end
    local GameState = UE4.UGameplayStatics.GetGameState(GameMode)
    if GameState and GameState.ManualActiveCombat then
      local combatItem = GameState.ManualActiveCombat:Find(manualItemId)
      if not combatItem or not IsValid(combatItem) then
        ScreenPrint(string.format("Warning: ManualItemId=%d not in ManualActiveCombat — run gm ListManualCombat", manualItemId))
      end
    end
    local Arr = TArray(0)
    Arr:Add(manualItemId)
    GameMode:TriggerMechanismManualItem(Arr, componentStateId, stateId, questId)
    ScreenPrint(string.format("TriggerMechanismManualItem: ManualItemId=%d ComponentStateId=%d StateId=%d QuestId=%d", manualItemId, componentStateId, stateId, questId))
  end
  
  if IsStandAlone(GWorld.GameInstance) then
    doTrigger()
  else
    self:DedicatedServerCommand("TriggerMechanismManualItem", manualItemId, componentStateId, stateId, questId)
    ScreenPrint(string.format("DS TriggerMechanismManualItem sent: ManualItemId=%d ComponentStateId=%d StateId=%d QuestId=%d", manualItemId, componentStateId, stateId, questId))
  end
end

function GM_Command:PrintTeamHallRecruitmentState()
  local Avatar = self:GetClientAvatar() or GWorld:GetAvatar()
  if not Avatar then
    ScreenPrint("TeamHallRecruitment: avatar not found")
    return
  end
  local bRecruiting = Avatar.InStatus and Avatar:InStatus(nil, CommonConst.AvatarStatus.InTeamHall) or false
  local TeamHallId = Avatar.TeamHallId or 0
  local TeamRequestList = Avatar.TeamRequestList or {}
  ScreenPrint(string.format("TeamHallRecruitment state=%s TeamHallId=%s TeamRequestCount=%d", bRecruiting and "ON" or "OFF", tostring(TeamHallId), #TeamRequestList))
end

function GM_Command:QueryTeamHallList(...)
  local Avatar = self:GetClientAvatar() or GWorld:GetAvatar()
  if not Avatar or not Avatar.RefreshTeamHallList then
    ScreenPrint("QueryTeamHallList: avatar interface not found")
    return
  end
  local Filters = {}
  for _, Arg in ipairs({
    ...
  }) do
    local Filter = tonumber(Arg)
    if Filter then
      table.insert(Filters, Filter)
    end
  end
  Avatar:RefreshTeamHallList(function(ErrCode)
    if not ErrorCode:Check(ErrCode) then
      ScreenPrint("QueryTeamHallList failed: " .. tostring(ErrCode))
    end
  end, Filters)
end

function GM_Command:TeamHallRecruitment(Mode, FirstType, SecondType, DungeonLevel)
  local Avatar = self:GetClientAvatar() or GWorld:GetAvatar()
  if not Avatar then
    ScreenPrint("TeamHallRecruitment: avatar not found")
    return
  end
  local ModeStr = Mode and string.lower(tostring(Mode)) or ""
  if "0" == ModeStr or "off" == ModeStr or "close" == ModeStr or "false" == ModeStr then
    if not Avatar.CancelRecruitmentInTeamHall then
      ScreenPrint("TeamHallRecruitment: cancel interface not found")
      return
    end
    Avatar:CancelRecruitmentInTeamHall(function()
      ScreenPrint("TeamHallRecruitment closed")
      self:PrintTeamHallRecruitmentState()
    end)
    return
  end
  if "1" ~= ModeStr and "on" ~= ModeStr and "open" ~= ModeStr and "true" ~= ModeStr then
    ScreenPrint("Usage: gm TeamHallRecruitment <on/off> [FirstType SecondType DungeonLevel]")
    self:PrintTeamHallRecruitmentState()
    return
  end
  local FinalFirstType = tonumber(FirstType)
  local FinalSecondType = tonumber(SecondType)
  local FinalDungeonLevel = self:_GetValidTeamHallDungeonLevelIndex(FinalSecondType, DungeonLevel)
  if not FinalFirstType or not FinalSecondType then
    ScreenPrint("Usage: gm TeamHallRecruitment on <FirstType> <SecondType> [DungeonLevel]")
    return
  end
  if not Avatar.PublishRecruitmentInTeamHall then
    ScreenPrint("TeamHallRecruitment: publish interface not found")
    return
  end
  Avatar:PublishRecruitmentInTeamHall(function()
    ScreenPrint(string.format("TeamHallRecruitment opened: First=%d Second=%d Level=%d", FinalFirstType, FinalSecondType, FinalDungeonLevel))
    self:PrintTeamHallRecruitmentState()
  end, {
    FirstType = FinalFirstType,
    SecondType = FinalSecondType,
    DungeonLevel = FinalDungeonLevel,
    Tags = {}
  })
end

function GM_Command:_GetValidTeamHallDungeonLevelIndex(SecondType, DungeonLevel)
  local FinalDungeonLevel = tonumber(DungeonLevel) or 0
  local TeamSecondTypeData = DataMgr and DataMgr.TeamSecondType and DataMgr.TeamSecondType[SecondType]
  local ValidDungeonLevels = TeamSecondTypeData and TeamSecondTypeData.DungeonLevel
  if not ValidDungeonLevels or #ValidDungeonLevels <= 0 then
    return FinalDungeonLevel
  end
  if nil ~= ValidDungeonLevels[FinalDungeonLevel] then
    return FinalDungeonLevel
  end
  for Index, ValidLevel in ipairs(ValidDungeonLevels) do
    if ValidLevel == FinalDungeonLevel then
      return Index
    end
  end
  return 1
end

function GM_Command:LaunchAFKWidget()
  if not UE4.UEMTaskbarRewardLibrary then
    ScreenPrint("[AFK] UE4.UEMTaskbarRewardLibrary is nil, C++ module may not be compiled/loaded.")
    return
  end
  local GameInstance = GWorld.GameInstance
  if not GameInstance or not GameInstance.LaunchAFKWidget then
    ScreenPrint("[AFK] GameInstance.LaunchAFKWidget not available")
    return
  end
  if GameInstance:LaunchAFKWidget() then
    ScreenPrint("[AFK] Widget launched, account/character/char list synced")
  else
    ScreenPrint("[AFK] Launch failed")
  end
end

function GM_Command:SendAFKChatCount(Team, World, Party)
  if not UE4.UEMTaskbarRewardLibrary then
    ScreenPrint("[AFK] UE4.UEMTaskbarRewardLibrary is nil, C++ module may not be compiled/loaded.")
    return
  end
  Team, World, Party = tonumber(Team) or 0, tonumber(World) or 0, tonumber(Party) or 0
  local bOk, Err = pcall(function()
    UE4.UEMTaskbarRewardLibrary.SendTaskbarChatCount(Team, World, Party)
  end)
  if not bOk then
    ScreenPrint("[AFK] Send chat count failed: " .. tostring(Err))
    return
  end
  ScreenPrint(string.format("[AFK] Sent chat unread: team=%d, world=%d, party=%d", Team, World, Party))
end

function GM_Command:TestDelegateSig(Mode)
  Mode = string.lower(tostring(Mode or "all"))
  if "multi" ~= Mode and "timer" ~= Mode and "all" ~= Mode then
    ScreenPrint("[TestDelegateSig] 用法: TestDelegateSig [multi|timer|all]")
    return
  end
  local GameInstance = GWorld and GWorld.GameInstance
  if not IsValid(GameInstance) then
    ScreenPrint("[TestDelegateSig] GameInstance 无效，无法测试")
    return
  end
  if "multi" == Mode or "all" == Mode then
    self:TestDelegateSig_Multi(GameInstance)
  end
  if "timer" == Mode or "all" == Mode then
    self:TestDelegateSig_Timer(GameInstance)
  end
end

function GM_Command:GetTestDelegateSigInputSubsystem(GameInstance)
  local GameUIManager = GameInstance:GetGameUIManager()
  local InputSubsystem = GameUIManager and GameUIManager:GetGameInputModeSubsystem(GameInstance)
  if not IsValid(InputSubsystem) then
    ScreenPrint("[TestDelegateSig] GameInputModeSubsystem 无效，跳过带参多播委托相关用例")
    return nil
  end
  return InputSubsystem
end

function GM_Command:TestDelegateSig_Multi(GameInstance)
  local InputSubsystem = self:GetTestDelegateSigInputSubsystem(GameInstance)
  if not InputSubsystem then
    return
  end
  local State = {
    CallCount = 0,
    NoArgOk = false,
    TwoArgOk = false
  }
  
  local function Fn(Object, A, B)
    State.CallCount = State.CallCount + 1
    print("CallCount", State.CallCount, "A", A, "B", B)
    if nil == A and nil == B then
      State.NoArgOk = true
    elseif A == UE4.ECommonInputType.Gamepad and "GMTest" == B then
      State.TwoArgOk = true
    end
  end
  
  InputSubsystem.OnInputMethodChanged:Add(GameInstance, Fn)
  GameInstance.ApplicationHasEnteredForegroundDelegate:Add(GameInstance, Fn)
  GameInstance.ApplicationHasEnteredForegroundDelegate:Broadcast()
  InputSubsystem.OnInputMethodChanged:Broadcast(UE4.ECommonInputType.Gamepad, "GMTest")
  InputSubsystem.OnInputMethodChanged:Remove(GameInstance, Fn)
  GameInstance.ApplicationHasEnteredForegroundDelegate:Remove(GameInstance, Fn)
  local Pass = 2 == State.CallCount and State.NoArgOk and State.TwoArgOk
  ScreenPrint(string.format("[TestDelegateSig][multi] %s (期望: 回调2次, 无参/带参各命中1次; 实际: %d 次, 无参=%s, 带参=%s)", Pass and "PASS" or "FAIL", State.CallCount, tostring(State.NoArgOk), tostring(State.TwoArgOk)))
end

function GM_Command:TestDelegateSig_Timer(GameInstance)
  local InputSubsystem = self:GetTestDelegateSigInputSubsystem(GameInstance)
  local State = {TimerFires = 0, MultiCalls = 0}
  
  local function Fn(Object, A, B)
    if nil == A and nil == B then
      State.TimerFires = State.TimerFires + 1
    elseif A == UE4.ECommonInputType.Gamepad and "GMTest" == B then
      State.MultiCalls = State.MultiCalls + 1
    end
  end
  
  local TimerHandle = UE4.UKismetSystemLibrary.K2_SetTimerDelegate({GameInstance, Fn}, 0.5, true, 0)
  if InputSubsystem then
    InputSubsystem.OnInputMethodChanged:Add(GameInstance, Fn)
  end
  GameInstance:RegisterLoopTimerHandler(Fn)
  GameInstance:AddTimer(2.5, function()
    local FiresBeforeStop = State.TimerFires
    if InputSubsystem then
      InputSubsystem.OnInputMethodChanged:Broadcast(UE4.ECommonInputType.Gamepad, "GMTest")
      InputSubsystem.OnInputMethodChanged:Remove(GameInstance, Fn)
    end
    local Pass = State.TimerFires > 0 and State.MultiCalls > 0
    ScreenPrint(string.format("[TestDelegateSig][timer] 触发校验 %s (定时器触发 %d 次, 多播命中=%s)", Pass and "PASS" or "FAIL", State.TimerFires, tostring(State.MultiCalls > 0)))
    GameInstance:RemoveTimerHandler(Fn)
    UE4.UKismetSystemLibrary.K2_ClearAndInvalidateTimerHandle(GameInstance, TimerHandle)
    GameInstance:AddTimer(0.8, function()
      local FiresAfterStop = State.TimerFires - FiresBeforeStop
      ScreenPrint(string.format("[TestDelegateSig][timer] 停止校验 %s (停止后额外触发 %d 次)", 0 == FiresAfterStop and "PASS" or "FAIL", FiresAfterStop))
    end, false, 0, "TestDelegateSig_StopCheck")
  end, false, 0, "TestDelegateSig_Check")
  ScreenPrint("[TestDelegateSig][timer] 已启动定时器测试，约 3.5 秒后输出 PASS/FAIL 结果")
end

for FunctionName, Function in pairs(GMCommandExtensions.Methods) do
  assert(GM_Command[FunctionName] == nil, string.format("GM处理函数冲突: %s", FunctionName))
  GM_Command[FunctionName] = Function
end
return GM_Command
