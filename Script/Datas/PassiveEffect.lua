local T = {}
T.RT_1 = {DamageRate = "#1"}
T.RT_2 = {CD = "#1"}
T.RT_3 = {CD = 5}
T.RT_4 = {Rate = "#1"}
T.RT_5 = {CD = "#2", Probability = "#1"}
T.RT_6 = {LastTime = 10}
T.RT_7 = {LastTime = 3}
T.RT_8 = {TriggerProb = "#1"}
T.RT_9 = {
  B105BuffLastTime = 20,
  B105BuffLayers = 1,
  LastTime = 3
}
T.RT_10 = {LastTime = "#1"}
T.RT_11 = {BuffRate = "#1"}
T.RT_12 = {LastTime = 30}
T.RT_13 = {LastTime = 15}
T.RT_14 = {LastTime = 6}
T.RT_15 = {
  CDValue = 30,
  HpPercent = 0.3,
  LastTime = 2
}
T.RT_16 = {SPCD = 10}
T.RT_17 = {DamageRate = 0.3}
T.RT_18 = {DamageRate = 0.4}
T.RT_19 = {DamageRate = 0.05}
T.RT_20 = {LastTime = 8}
T.RT_21 = {CD = 6}
T.RT_22 = {CD = 2}
T.RT_23 = {DamageRate = -0.5}
T.RT_24 = {DamageRate = 4}
T.RT_25 = {CD = 5, TNTrigger = 0.5}
T.RT_26 = {DamageRate = 0.3, TNTrigger = 0.5}
T.RT_27 = {DamagedRate = 0.2}
T.RT_28 = {CD = 10, DamageRate = 0.1}
T.RT_29 = {TriggerProb1 = 0.25, TriggerProb2 = 0.5}
T.RT_30 = {
  EveryTimeChange = 0.01,
  Increment = 0.15,
  MaxDamageUp = 0.6
}
T.RT_31 = {AttackRate = "#1"}
T.RT_32 = {LastTime = 5}
T.RT_33 = {CD = 10}
T.RT_34 = {DamageRate = 0.1}
T.RT_35 = {
  DamageRate = 0.3,
  DamageRateDown = 0.1,
  MaxLayer = 10
}
T.RT_36 = {AttrName = "GrRate", MonTag = "Mon.Gr"}
T.RT_37 = {AttrName = "JtRate", MonTag = "Mon.Jt"}
T.RT_38 = {AttrName = "JhRate", MonTag = "Mon.Jh"}
T.RT_39 = {AttrName = "SqRate", MonTag = "Mon.Sq"}
T.RT_40 = {AttrName = "HxRate", MonTag = "Mon.Hx"}
T.RT_41 = {WildFireCountMax = 10, WildFireRate = "#1"}
T.RT_42 = {Rate = 0.5}
T.RT_43 = {Rate = 1}
T.RT_44 = {SkillEffectId = 600000101, SkillEffectId2 = 600000103}
T.RT_45 = {
  SkillEffectId = 600000401,
  SkillEffectId2 = 600000403,
  SkillEffectId3 = 600000404,
  Time = 5,
  WarningDelay = 2.5
}
T.RT_46 = {
  PreFXColorIndex = 0,
  PreFXRadius = 300,
  PreFXTime = 2,
  SaveLocTag = "Strong",
  SkillEffectId = 600000501,
  Time = 10.0
}
T.RT_47 = {
  SkillEffectId = 600000601,
  Time = 15,
  WarningDelay = 0.2
}
T.RT_48 = {SkillEffectId = 600000701, Time = 15}
T.RT_49 = {SkillEffectId = 600000801, SkillEffectId2 = 600000802}
T.RT_50 = {
  SkillEffectId = 600000901,
  Time = 10,
  UseSkillDis = 2500
}
T.RT_51 = {SkillEffectId = 600001101}
T.RT_52 = {HealRate = 0.02, SkillEffectId = 600001301}
T.RT_53 = {
  AddDamageRate = 1.5,
  SkillEffectId = 600001401,
  SkillEffectId2 = 600001402,
  SkillEffectId3 = 600001403
}
T.RT_54 = {
  SkillEffectId1 = 600001501,
  SkillEffectId2 = 600001502,
  Time = 10
}
T.RT_55 = {SkillEffectId = 600001601, Time = 10}
T.RT_56 = {
  SkillEffectId = 600000201,
  Time = 5,
  WarningDelay = 2.5
}
T.RT_57 = {
  PreFXColorIndex = 8,
  PreFXRadius = 500,
  PreFXTime = 3,
  SaveLocTag = "Strong",
  SkillEffectId = 600000301,
  Time = 5
}
T.RT_58 = {
  SkillEffectId = 600001001,
  SkillEffectId2 = 600001005,
  SkillEffectId3 = 600001003,
  SkillEffectId4 = 600001004,
  SkillEffectId5 = 600001002,
  Time = 6
}
T.RT_59 = {SkillEffectId = 600001201, Time = 12}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("PassiveEffect", {
  [1] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mount/BP_Common_Ride.BP_Common_Ride",
    ID = 1
  },
  [4] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_BulletJump.BP_Common_BulletJump",
    ID = 4
  },
  [40] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Shotgun_40.BP_Shotgun_40",
    ID = 40
  },
  [102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/BP_Common_HeavyAttack.BP_Common_HeavyAttack",
    ID = 102
  },
  [103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/BP_Common_MeleeComboCount.BP_Common_MeleeComboCount",
    ID = 103
  },
  [104] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/BP_Common_WeaponBuff.BP_Common_WeaponBuff",
    ID = 104
  },
  [201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_BonusDamage.BP_Common_BonusDamage",
    ID = 201,
    UniquePassive = 1,
    Vars = {BonusDamageType = "Dark"}
  },
  [202] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_BonusDamage.BP_Common_BonusDamage",
    ID = 202,
    UniquePassive = 1,
    Vars = {BonusDamageType = "Water"}
  },
  [203] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_BonusDamage.BP_Common_BonusDamage",
    ID = 203,
    UniquePassive = 1,
    Vars = {BonusDamageType = "Fire"}
  },
  [204] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_BonusDamage.BP_Common_BonusDamage",
    ID = 204,
    UniquePassive = 1,
    Vars = {BonusDamageType = "Thunder"}
  },
  [205] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_BonusDamage.BP_Common_BonusDamage",
    ID = 205,
    UniquePassive = 1,
    Vars = {BonusDamageType = "Wind"}
  },
  [206] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_BonusDamage.BP_Common_BonusDamage",
    ID = 206,
    UniquePassive = 1,
    Vars = {BonusDamageType = "Light"}
  },
  [211] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_BonusDamage.BP_Common_BonusDamage",
    ID = 211,
    UniquePassive = 1,
    Vars = {BonusDamageType = "Attack"}
  },
  [214] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_BonusDamage.BP_Common_BonusDamage",
    ID = 214,
    UniquePassive = 1,
    Vars = {BonusDamageType = "FallAttack"}
  },
  [421] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Pet/BP_Pet_421.BP_Pet_421",
    ID = 421,
    Vars = {
      DelayTime = 0.5,
      SkillEffect01 = 42100,
      SkillEffect02 = 42101,
      SkillEffect03 = 42102,
      SupportSkillId = 421
    }
  },
  [422] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Pet/BP_Pet_421.BP_Pet_421",
    ID = 422,
    Vars = {
      DelayTime = 0.5,
      SkillEffect01 = 42201,
      SupportSkillId = 422
    }
  },
  [423] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Pet/BP_Pet_421.BP_Pet_421",
    ID = 423,
    Vars = {
      DelayTime = 0.5,
      SkillEffect01 = 42300,
      SkillEffect02 = 42301,
      SkillEffect03 = 42302,
      SupportSkillId = 423
    }
  },
  [424] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Pet/BP_Pet_421.BP_Pet_421",
    ID = 424,
    Vars = {
      DelayTime = 0.5,
      SkillEffect01 = 42400,
      SkillEffect02 = 42401,
      SupportSkillId = 424
    }
  },
  [425] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Pet/BP_Pet_421.BP_Pet_421",
    ID = 425,
    Vars = {
      DelayTime = 0.5,
      SkillEffect01 = 42500,
      SkillEffect02 = 42501,
      SkillEffect03 = 42502,
      SupportSkillId = 425
    }
  },
  [426] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Pet/BP_Pet_421.BP_Pet_421",
    ID = 426,
    Vars = {
      DelayTime = 0.5,
      SkillEffect01 = 42600,
      SkillEffect02 = 42601,
      SkillEffect03 = 42602,
      SupportSkillId = 426
    }
  },
  [601] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Pet/BP_Pet_601.BP_Pet_601",
    ID = 601
  },
  [602] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Pet/BP_Pet_602.BP_Pet_602",
    ID = 602
  },
  [603] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Pet/BP_Pet_603.BP_Pet_603",
    ID = 603
  },
  [604] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Pet/BP_Pet_604.BP_Pet_604",
    ID = 604
  },
  [605] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Pet/BP_Pet_601_Extra.BP_Pet_601_Extra",
    ID = 605,
    Vars = {Rate = 0.06}
  },
  [610] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Pet/BP_Affix_1028.BP_Affix_1028",
    ID = 610
  },
  [901] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Pet/BP_Pet_901.BP_Pet_901",
    ID = 901
  },
  [1311] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1311.BP_Char_1311",
    ID = 1311,
    UniquePassive = 1,
    Vars = T.RT_12
  },
  [1312] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1312.BP_Char_1312",
    ID = 1312,
    UniquePassive = 1,
    Vars = T.RT_12
  },
  [1313] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1313.BP_Char_1313",
    ID = 1313
  },
  [1314] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1314.BP_Char_1314",
    ID = 1314
  },
  [1315] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1315.BP_Char_1315",
    ID = 1315
  },
  [1316] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1316.BP_Char_1316",
    ID = 1316
  },
  [1317] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_SkillTrigger.BP_Common_SkillTrigger",
    ID = 1317,
    Vars = T.RT_8
  },
  [1420] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1420.BP_Char_1420",
    ID = 1420,
    UniquePassive = 1,
    Vars = {BuffRate = -0.5}
  },
  [1430] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_ModAddBuff.BP_Char_ModAddBuff",
    ID = 1430,
    UniquePassive = 1,
    Vars = {BuffId = 1430, LastTime = -1}
  },
  [1440] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_ModAddBuff.BP_Char_ModAddBuff",
    ID = 1440,
    UniquePassive = 1,
    Vars = {BuffId = 1440, LastTime = -1}
  },
  [1502] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1502.BP_Char_1502",
    ID = 1502,
    UniquePassive = 1,
    Vars = {AddID = 1502001, RemoveID = 1502002}
  },
  [1512] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1512.BP_Char_1512",
    ID = 1512,
    UniquePassive = 1,
    Vars = {MaxCount = 6}
  },
  [1513] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1513.BP_Char_1513",
    ID = 1513,
    UniquePassive = 1,
    Vars = {MinSpeed = 1000, SkillEffectID = 1513}
  },
  [1522] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1522.BP_Char_1522",
    ID = 1522,
    Vars = {BuffRate = -0.1}
  },
  [1523] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1523.BP_Char_1523",
    ID = 1523,
    Vars = {CoolDown = 300}
  },
  [1524] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1524.BP_Char_1524",
    ID = 1524,
    Vars = {BuffRate = -0.2, TriggerProb = 0.5}
  },
  [1525] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1525.BP_Char_1525",
    ID = 1525,
    Vars = {CoolDown = 5}
  },
  [1526] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_ModAddBuff.BP_Char_ModAddBuff",
    ID = 1526,
    Vars = {BuffId = 1526, LastTime = -1}
  },
  [1532] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1532.BP_Char_1532",
    ID = 1532,
    UniquePassive = 1
  },
  [1725] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1727.BP_Char_1727",
    ID = 1725,
    Vars = T.RT_1
  },
  [1727] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1727.BP_Char_1727",
    ID = 1727,
    Vars = T.RT_1
  },
  [1801] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1800.BP_Char_1800",
    ID = 1801,
    UniquePassive = 1,
    Vars = {WeaponTag = "Sword"}
  },
  [1802] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1800.BP_Char_1800",
    ID = 1802,
    UniquePassive = 1,
    Vars = {WeaponTag = "Polearm"}
  },
  [1803] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1800.BP_Char_1800",
    ID = 1803,
    UniquePassive = 1,
    Vars = {WeaponTag = "Claymore"}
  },
  [1804] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1800.BP_Char_1800",
    ID = 1804,
    UniquePassive = 1,
    Vars = {WeaponTag = "Dualblade"}
  },
  [1805] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1800.BP_Char_1800",
    ID = 1805,
    UniquePassive = 1,
    Vars = {WeaponTag = "Swordwhip"}
  },
  [1806] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1800.BP_Char_1800",
    ID = 1806,
    UniquePassive = 1,
    Vars = {WeaponTag = "Katana"}
  },
  [1807] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1800.BP_Char_1800",
    ID = 1807,
    UniquePassive = 1,
    Vars = {WeaponTag = "Pistol"}
  },
  [1808] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1800.BP_Char_1800",
    ID = 1808,
    UniquePassive = 1,
    Vars = {WeaponTag = "Crossbow"}
  },
  [1809] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1800.BP_Char_1800",
    ID = 1809,
    UniquePassive = 1,
    Vars = {WeaponTag = "Cannon"}
  },
  [1810] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1800.BP_Char_1800",
    ID = 1810,
    UniquePassive = 1,
    Vars = {WeaponTag = "Shotgun"}
  },
  [1811] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1800.BP_Char_1800",
    ID = 1811,
    UniquePassive = 1,
    Vars = {WeaponTag = "Machinegun"}
  },
  [1812] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1800.BP_Char_1800",
    ID = 1812,
    UniquePassive = 1,
    Vars = {WeaponTag = "Bow"}
  },
  [1911] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1911.BP_Char_1911",
    ID = 1911,
    UniquePassive = 1,
    Vars = T.RT_13
  },
  [1921] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1921.BP_Char_1921",
    ID = 1921,
    UniquePassive = 1,
    Vars = {SkillRangeRate = "#2", SkillSpeedRate = "#1"}
  },
  [1922] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1922.BP_Char_1922",
    ID = 1922,
    UniquePassive = 1
  },
  [1931] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1931.BP_Char_1931",
    ID = 1931,
    UniquePassive = 1,
    Vars = T.RT_13
  },
  [1932] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1932.BP_Char_1932",
    ID = 1932,
    UniquePassive = 1,
    Vars = T.RT_6
  },
  [1941] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1941.BP_Char_1941",
    ID = 1941,
    UniquePassive = 1,
    Vars = {LastTime = 16}
  },
  [1942] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1942.BP_Char_1942",
    ID = 1942,
    UniquePassive = 1
  },
  [1951] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1951.BP_Char_1951",
    ID = 1951,
    UniquePassive = 1,
    Vars = T.RT_14
  },
  [1952] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1952.BP_Char_1952",
    ID = 1952,
    UniquePassive = 1
  },
  [1961] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_ModAddBuff.BP_Char_ModAddBuff",
    ID = 1961,
    UniquePassive = 1,
    Vars = {BuffId = 1961, LastTime = -1}
  },
  [1962] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1962.BP_Char_1962",
    ID = 1962,
    UniquePassive = 1,
    Vars = T.RT_11
  },
  [2301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2301.BP_Melee_2301",
    ID = 2301
  },
  [2302] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2302.BP_Melee_2302",
    ID = 2302
  },
  [2311] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2311.BP_Melee_2311",
    ID = 2311,
    Vars = T.RT_6
  },
  [2312] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2312.BP_Melee_2312",
    ID = 2312,
    Vars = T.RT_6
  },
  [2321] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2321.BP_Melee_2321",
    ID = 2321,
    Vars = T.RT_6
  },
  [2322] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2322.BP_Melee_2322",
    ID = 2322,
    Vars = T.RT_6
  },
  [2401] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2400.BP_Melee_2400",
    ID = 2401,
    UniquePassive = 1,
    Vars = {
      AttackType = "FallAttack",
      AttrName = "FallAttackRate"
    }
  },
  [2402] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2400.BP_Melee_2400",
    ID = 2402,
    UniquePassive = 1,
    Vars = {
      AttackType = "Attack",
      AttrName = "NormalAttackRate"
    }
  },
  [2403] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2400.BP_Melee_2400",
    ID = 2403,
    UniquePassive = 1,
    Vars = {
      AttackType = "SlideAttack",
      AttrName = "SlideAttackRate"
    }
  },
  [2404] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2400.BP_Melee_2400",
    ID = 2404,
    UniquePassive = 1,
    Vars = {
      AttackType = "HeavyAttack",
      AttrName = "HeavyAttackRate"
    }
  },
  [2421] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2421.BP_Melee_2421",
    ID = 2421,
    Vars = T.RT_8
  },
  [2501] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2500.BP_Melee_2500",
    ID = 2501,
    UniquePassive = 1,
    Vars = T.RT_36
  },
  [2502] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2500.BP_Melee_2500",
    ID = 2502,
    UniquePassive = 1,
    Vars = T.RT_37
  },
  [2503] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2500.BP_Melee_2500",
    ID = 2503,
    UniquePassive = 1,
    Vars = T.RT_38
  },
  [2504] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2500.BP_Melee_2500",
    ID = 2504,
    UniquePassive = 1,
    Vars = T.RT_39
  },
  [2505] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2500.BP_Melee_2500",
    ID = 2505,
    UniquePassive = 1,
    Vars = T.RT_40
  },
  [2701] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2701.BP_Melee_2701",
    ID = 2701
  },
  [2702] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2702.BP_Melee_2702",
    ID = 2702
  },
  [2703] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2703.BP_Melee_2703",
    ID = 2703
  },
  [2705] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2705.BP_Melee_2705",
    ID = 2705,
    Vars = T.RT_31
  },
  [3301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Ranged_3301.BP_Ranged_3301",
    ID = 3301,
    Vars = T.RT_10
  },
  [3311] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Ranged_3311.BP_Ranged_3311",
    ID = 3311
  },
  [3312] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Ranged_3312.BP_Ranged_3312",
    ID = 3312,
    Vars = T.RT_13
  },
  [3321] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Ranged_3321.BP_Ranged_3321",
    ID = 3321,
    Vars = T.RT_32
  },
  [3322] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Ranged_3322.BP_Ranged_3322",
    ID = 3322,
    Vars = T.RT_8
  },
  [3331] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Ranged_3331.BP_Ranged_3331",
    ID = 3331,
    Vars = T.RT_6
  },
  [3332] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Ranged_3332.BP_Ranged_3332",
    ID = 3332,
    Vars = T.RT_8
  },
  [3341] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Ranged_3341.BP_Ranged_3341",
    ID = 3341,
    Vars = T.RT_11
  },
  [3342] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Ranged_3342.BP_Ranged_3342",
    ID = 3342,
    Vars = {CountMax = 30, LastTime = 18}
  },
  [3343] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Ranged_3343.BP_Ranged_3343",
    ID = 3343,
    Vars = {CoolDown = "#1"}
  },
  [3401] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Ranged_3401.BP_Ranged_3401",
    ID = 3401,
    UniquePassive = 1,
    Vars = {
      AttrName = "ExplodeBulletRate",
      CreatureTag = "ExplodeBullet"
    }
  },
  [3402] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Ranged_3402.BP_Ranged_3402",
    ID = 3402,
    UniquePassive = 1,
    Vars = {
      AttrName = "RayCreatureRate"
    }
  },
  [3501] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2500.BP_Melee_2500",
    ID = 3501,
    UniquePassive = 1,
    Vars = T.RT_36
  },
  [3502] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2500.BP_Melee_2500",
    ID = 3502,
    UniquePassive = 1,
    Vars = T.RT_37
  },
  [3503] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2500.BP_Melee_2500",
    ID = 3503,
    UniquePassive = 1,
    Vars = T.RT_38
  },
  [3504] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2500.BP_Melee_2500",
    ID = 3504,
    UniquePassive = 1,
    Vars = T.RT_39
  },
  [3505] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_2500.BP_Melee_2500",
    ID = 3505,
    UniquePassive = 1,
    Vars = T.RT_40
  },
  [3604] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Ranged_3000.BP_Ranged_3000",
    ID = 3604,
    Vars = T.RT_11
  },
  [3701] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Ranged_3701.BP_Ranged_3701",
    ID = 3701
  },
  [3702] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Ranged_3702.BP_Ranged_3702",
    ID = 3702,
    Vars = T.RT_11
  },
  [3703] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Ranged_3703.BP_Ranged_3703",
    ID = 3703,
    Vars = T.RT_8
  },
  [4204] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_4204.BP_Melee_4204",
    ID = 4204,
    Vars = {CoolDown = 5, TriggerProb = 0.5}
  },
  [4205] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Melee_4205.BP_Melee_4205",
    ID = 4205,
    Vars = T.RT_11
  },
  [6111] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_6100.BP_Char_6100",
    ID = 6111,
    Vars = {
      AttrName = "StrongValue",
      BuffId = 6111,
      CompareBase = 0.6
    }
  },
  [6113] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_6100.BP_Char_6100",
    ID = 6113,
    Vars = {
      AttrName = "SkillSustain",
      BuffId = 6113,
      CompareBase = 1.8
    }
  },
  [6121] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_6100.BP_Char_6100",
    ID = 6121,
    Vars = {
      AttrName = "SkillEfficiency",
      BuffId = 6121,
      CompareBase = 1.65
    }
  },
  [6123] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_6100.BP_Char_6100",
    ID = 6123,
    Vars = {
      AttrName = "SkillIntensity",
      BuffId = 6123,
      CompareBase = 3.5
    }
  },
  [6131] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_6100.BP_Char_6100",
    ID = 6131,
    Vars = {
      AttrName = "HyperTriggerRate",
      BuffId = 6131,
      CompareBase = 5
    }
  },
  [6133] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_6100.BP_Char_6100",
    ID = 6133,
    Vars = {
      AttrName = "SkillIntensity",
      BuffId = 6133,
      CompareBase = 3.5
    }
  },
  [6141] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_6100.BP_Char_6100",
    ID = 6141,
    Vars = {
      AttrName = "SkillEfficiency",
      BuffId = 6141,
      CompareBase = 1.3
    }
  },
  [6143] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_6100.BP_Char_6100",
    ID = 6143,
    Vars = {
      AttrName = "MaxSp",
      BuffId = 6143,
      CompareBase = 300
    }
  },
  [6151] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_6100.BP_Char_6100",
    ID = 6151,
    Vars = {
      AttrName = "SkillEfficiency",
      BuffId = 6151,
      CompareBase = 1.3
    }
  },
  [6153] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_6100.BP_Char_6100",
    ID = 6153,
    Vars = {
      AttrName = "MaxSp",
      BuffId = 6153,
      CompareBase = 300
    }
  },
  [6161] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_6100.BP_Char_6100",
    ID = 6161,
    Vars = {
      AttrName = "SkillRange",
      BuffId = 6161,
      CompareBase = 1.6
    }
  },
  [6163] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_6100.BP_Char_6100",
    ID = 6163,
    Vars = {
      AttrName = "SkillSustain",
      BuffId = 6163,
      CompareBase = 2
    }
  },
  [9001] = {
    ID = 9001,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C01_HelixLeapPlungeBoost",
    UniquePassive = 1,
    Vars = {
      BuffId = 9001,
      Duration = 20,
      FallAttackRateAdd = 9
    }
  },
  [9002] = {
    ID = 9002,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C02_CombatCritCombo",
    UniquePassive = 1,
    Vars = {
      ComboThreshold = 120,
      CritRateAdd = 1,
      DoubleProb = 0.32,
      DoubleRate = 2,
      HpThreshold = 0.8
    }
  },
  [9003] = {
    ID = 9003,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C03_SpConsumeAmmoDrop",
    UniquePassive = 1,
    Vars = {
      DropId = 1003,
      DropOffsetX = 400,
      SpCostPerDrop = 50
    }
  },
  [9004] = {
    ID = 9004,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C04_SelfBuff",
    UniquePassive = 1,
    Vars = {BuffId = 9004}
  },
  [9005] = {
    ID = 9005,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C04_SelfBuff",
    UniquePassive = 1,
    Vars = {BuffId = 9005}
  },
  [9006] = {
    ID = 9006,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C04_SelfBuff",
    UniquePassive = 1,
    Vars = {BuffId = 9006}
  },
  [9007] = {
    ID = 9007,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C05_WaterSummonIgnoreDef",
    UniquePassive = 1,
    Vars = {IgnoreDefRate = 0.175}
  },
  [9008] = {
    ID = 9008,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C06_FireSkillWeakness",
    UniquePassive = 1,
    Vars = {
      WeakBuffId = 9008,
      WeakProb = 0.25,
      WeakRate = 0.54,
      WeakTime = 8
    }
  },
  [9009] = {
    ID = 9009,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C07_WindWeaponOverload",
    UniquePassive = 1,
    Vars = {BaseSubtract = 1, BonusCoefficient = 0.111}
  },
  [9010] = {
    ID = 9010,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C08_ThunderSkillRepeat",
    UniquePassive = 1,
    Vars = {
      MaxRepeat = 1,
      RepeatProb = 0.333,
      RepeatTime = 0
    }
  },
  [9011] = {
    ID = 9011,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C09_LightDisorderSkillUp",
    UniquePassive = 1,
    Vars = {
      MaxTrigger = 0,
      SkillUpBuffId = 9011,
      SkillUpTime = 10
    }
  },
  [9012] = {
    ID = 9012,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C10_DarkWeaponBonusDamage",
    UniquePassive = 1,
    Vars = {BonusProb = 0.25, BonusTime = 12}
  },
  [9013] = {
    ID = 9013,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C13_DodgeMoveSpeed",
    UniquePassive = 1,
    Vars = {BuffId = 9013, Time = 5}
  },
  [9014] = {
    ID = 9014,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C14_HealGrantPenetration",
    UniquePassive = 1,
    Vars = {BuffId = 9014, Time = 8}
  },
  [9015] = {
    ID = 9015,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C15_UltimateMoraleToTeam",
    UniquePassive = 1,
    Vars = {BuffId = 9015, Time = -1}
  },
  [10001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Nvzhu.BP_Nvzhu",
    ID = 10001
  },
  [10002] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Nvzhu_EX01.BP_Nvzhu_EX01",
    ID = 10002
  },
  [10013] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_SlideSpline_Passive.BP_SlideSpline_Passive",
    ID = 10013
  },
  [10102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Sword_10102.BP_Sword_10102",
    ID = 10102
  },
  [10103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Sword_10103.BP_Sword_10103",
    ID = 10103,
    Vars = {
      CoolDown = "#3",
      SpIncrease = "#2",
      TriggerProb = "#1"
    }
  },
  [10104] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Sword_10104.BP_Sword_10104",
    ID = 10104,
    Vars = {ShieldDamageRate = "#2", TriggerProb = "#1"}
  },
  [10105] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Sword_10105.BP_Sword_10105",
    ID = 10105,
    Vars = T.RT_8
  },
  [10107] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Sword_10107.BP_Sword_10107",
    ID = 10107,
    Vars = {
      DmgRate = "#1",
      LastTime = 8,
      MoraleRate = "#2"
    }
  },
  [10199] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Sword_10199.BP_Sword_10199",
    ID = 10199,
    Vars = {
      Lv0AddWeaponSp = 1,
      Lv0BuffLastTime = 15,
      Lv11AddSpRate = 12,
      Lv12AddSpValue = 2,
      Lv3SkillSpeedMin = 2.2,
      Lv5IntervalTime = 1
    }
  },
  [10200] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/BP_Polearm_HeavyAttack.BP_Polearm_HeavyAttack",
    ID = 10200
  },
  [10201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Polearm_10201.BP_Polearm_10201",
    ID = 10201,
    Vars = T.RT_10
  },
  [10202] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Polearm_10202.BP_Polearm_10202",
    ID = 10202,
    Vars = T.RT_11
  },
  [10203] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Polearm_10203.BP_Polearm_10203",
    ID = 10203
  },
  [10204] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Polearm_10204.BP_Polearm_10204",
    ID = 10204,
    Vars = {ExtraLastTime = "#2", LastTime = "#1"}
  },
  [10208] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Polearm_10208.BP_Polearm_10208",
    ID = 10208,
    Vars = T.RT_8
  },
  [10209] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Polearm_10209.BP_Polearm_10209",
    ID = 10209,
    Vars = {LastTime = 15, TriggerProb = 0.3}
  },
  [10299] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Polearm_10299.BP_Polearm_10299",
    ID = 10299,
    Vars = {
      AddWeaponSP01 = 1,
      AddWeaponSP02 = 1,
      AddWeaponSP03 = 80,
      AddWeaponSP04 = 1,
      BuffTime = 10,
      BuffTime01 = 20,
      Layer = 20
    }
  },
  [10301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Claymore_10301.BP_Claymore_10301",
    ID = 10301,
    Vars = T.RT_10
  },
  [10302] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Claymore_10302.BP_Claymore_10302",
    ID = 10302,
    Vars = T.RT_8
  },
  [10304] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Claymore_10304.BP_Claymore_10304",
    ID = 10304,
    Vars = T.RT_10
  },
  [10305] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Claymore_10305.BP_Claymore_10305",
    ID = 10305,
    Vars = T.RT_10
  },
  [10399] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Claymore_10399.BP_Claymore_10399",
    ID = 10399,
    Vars = {
      AddWeaponSP01 = 2,
      AddWeaponSP02 = 2,
      AddWeaponSP03 = 4,
      AddWeaponSP04 = 80,
      BaseAttrRate = 0.25,
      BuffTime = 5,
      DamageRate3_1 = 0.75,
      DamageRate3_2 = 0.75
    }
  },
  [10401] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Dualblade_10401.BP_Dualblade_10401",
    ID = 10401,
    Vars = T.RT_8
  },
  [10402] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Dualblade_10402.BP_Dualblade_10402",
    ID = 10402,
    Vars = T.RT_11
  },
  [10404] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Dualblade_10404.BP_Dualblade_10404",
    ID = 10404,
    Vars = {RecoveryRate = "#1"}
  },
  [10405] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Dualblade_10405.BP_Dualblade_10405",
    ID = 10405,
    Vars = {Lasttime = "#1"}
  },
  [10501] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Swordwhip_10501.BP_Swordwhip_10501",
    ID = 10501,
    Vars = T.RT_10
  },
  [10502] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Swordwhip_10502.BP_Swordwhip_10502",
    ID = 10502
  },
  [10504] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Swordwhip_10504.BP_Swordwhip_10504",
    ID = 10504,
    Vars = T.RT_10
  },
  [10505] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Swordwhip_10505.BP_Swordwhip_10505",
    ID = 10505,
    Vars = T.RT_10
  },
  [10601] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Katana_10601.BP_Katana_10601",
    ID = 10601,
    Vars = T.RT_11
  },
  [10603] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Katana_10603.BP_Katana_10603",
    ID = 10603,
    Vars = T.RT_10
  },
  [10604] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Katana_10604.BP_Katana_10604",
    ID = 10604,
    Vars = T.RT_6
  },
  [10699] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Katana_10699.BP_Katana_10699",
    ID = 10699,
    Vars = {
      AddBuffLayer = 1,
      AddWeaponSP01 = 1,
      AddWeaponSP02 = 1,
      AddWeaponSP03 = 1,
      EnhanceAttrRateATK = 0.5,
      EnhanceAttrRateCRD = 0.25,
      EnhanceAttrRateCRI = 0.25
    }
  },
  [18011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Event/BP_Event_Feina.BP_Event_Feina",
    ID = 18011
  },
  [20101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Pistol_20101.BP_Pistol_20101",
    ID = 20101,
    Vars = {SkillEffectID = 2010117}
  },
  [20103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Pistol_20103.BP_Pistol_20103",
    ID = 20103,
    Vars = T.RT_10
  },
  [20104] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Pistol_20104.BP_Pistol_20104",
    ID = 20104,
    Vars = T.RT_10
  },
  [20105] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Pistol_20105.BP_Pistol_20105",
    ID = 20105,
    Vars = {SkillEffectID = 2010517}
  },
  [20203] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Crossbow_20203.BP_Crossbow_20203",
    ID = 20203,
    Vars = {BuffRate = "#1", LastTime = "#2"}
  },
  [20205] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Crossbow_20205.BP_Crossbow_20205",
    ID = 20205,
    Vars = T.RT_10
  },
  [20207] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Crossbow_20207.BP_Crossbow_20207",
    ID = 20207,
    Vars = T.RT_10
  },
  [20299] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Crossbow_20299.BP_Crossbow_20299",
    ID = 20299,
    Vars = {
      AddSp11 = 4,
      AddSp12 = 5,
      BaseAddSp = 1,
      BaseBullet11 = 1,
      BulletNum50 = 3,
      CD50 = 0.3,
      ChargeSuperBullet = 1,
      HpBase12 = 0.005,
      HpDmgRate = 0.8,
      LastTime31 = 10,
      LastTime32 = 10,
      MaxHyperBullet = 10,
      MaxWpSp = 100
    }
  },
  [20301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Cannon_20301.BP_Cannon_20301",
    ID = 20301,
    Vars = T.RT_10
  },
  [20302] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Cannon_20302.BP_Cannon_20302",
    ID = 20302,
    Vars = {AnjinRate = 0.0584488560441114, LastTime = "#1"}
  },
  [20304] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Cannon_20304.BP_Cannon_20304",
    ID = 20304
  },
  [20305] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Cannon_20305.BP_Cannon_20305",
    ID = 20305,
    Vars = T.RT_10
  },
  [20306] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Cannon_20306.BP_Cannon_20306",
    ID = 20306
  },
  [20307] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Cannon_20307.BP_Cannon_20307",
    ID = 20307,
    Vars = {LastTime = 6, TriggerProb = 0.5}
  },
  [20403] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Shotgun_20403.BP_Shotgun_20403",
    ID = 20403,
    Vars = T.RT_11
  },
  [20405] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Shotgun_20405.BP_Shotgun_20405",
    ID = 20405,
    Vars = T.RT_10
  },
  [20406] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Shotgun_20406.BP_Shotgun_20406",
    ID = 20406,
    Vars = T.RT_1
  },
  [20407] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Shotgun_20407.BP_Shotgun_20407",
    ID = 20407,
    Vars = {
      BuffRate = "#1",
      LastTime = 24,
      SpMax = 300
    }
  },
  [20502] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Machinegun_20502.BP_Machinegun_20502",
    ID = 20502,
    Vars = T.RT_10
  },
  [20503] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Machinegun_20503.BP_Machinegun_20503",
    ID = 20503,
    Vars = T.RT_8
  },
  [20504] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Machinegun_20504.BP_Machinegun_20504",
    ID = 20504,
    Vars = {BuffRate = "#1", RatioMax = 0.2}
  },
  [20505] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Machinegun_20505.BP_Machinegun_20505",
    ID = 20505,
    Vars = {
      ConsumeBulletRate = "#1",
      LastTime = 12,
      MaxConsumeBullet = 30
    }
  },
  [20506] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Machinegun_20506.BP_Machinegun_20506",
    ID = 20506,
    Vars = T.RT_14
  },
  [20507] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Machinegun_20507.BP_Machinegun_20507",
    ID = 20507,
    Vars = {
      BuffLayerMax = "#1",
      BuffRate = "#2",
      InitBulletMax = 10
    }
  },
  [20509] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Machinegun_20509.BP_Machinegun_20509",
    ID = 20509,
    Vars = T.RT_8
  },
  [20510] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Machinegun_20510.BP_Machinegun_20510",
    ID = 20510,
    Vars = T.RT_10
  },
  [20511] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Machinegun_20511.BP_Machinegun_20511",
    ID = 20511,
    Vars = T.RT_31
  },
  [20512] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Machinegun_20512.BP_Machinegun_20512",
    ID = 20512,
    Vars = T.RT_6
  },
  [20599] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Machinegun_20599.BP_Machinegun_20599",
    ID = 20599,
    Vars = {
      AddWeaponSP01 = 2,
      AddWeaponSP02 = 2,
      AddWeaponSP03 = 4,
      AddWeaponSP04 = 80,
      BuffTime = 3,
      ComboCount_20599Add = 20,
      MaxComboCountUse = 120,
      MaxComboCount_20599 = 360,
      Rate = 0.6
    }
  },
  [20600] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/BP_Ranged_NoMagzine.BP_Ranged_NoMagzine",
    ID = 20600
  },
  [20601] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Bow_20601.BP_Bow_20601",
    ID = 20601,
    Vars = {BuffRate = "#1", MaxHitCount = 5}
  },
  [20602] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Bow_20602.BP_Bow_20602",
    ID = 20602,
    Vars = T.RT_10
  },
  [20603] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Bow_20603.BP_Bow_20603",
    ID = 20603,
    Vars = T.RT_10
  },
  [20604] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/BP_Ranged_NoMagzine02.BP_Ranged_NoMagzine02",
    ID = 20604
  },
  [20605] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/RangedPassive/BP_Bow_20605.BP_Bow_20605",
    ID = 20605,
    Vars = T.RT_32
  },
  [30421] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 30421,
    Vars = {BuffId = 30400001, LastTime = -1}
  },
  [30422] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 30422,
    Vars = {BuffId = 30400002, LastTime = -1}
  },
  [30423] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 30423,
    Vars = {BuffId = 30400007, LastTime = -1}
  },
  [30424] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_BossOnline_ColorDamaged.BP_BossOnline_ColorDamaged",
    ID = 30424,
    Vars = {TypeId = 30401}
  },
  [30425] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_BossOnline_ColorDamaged.BP_BossOnline_ColorDamaged",
    ID = 30425,
    Vars = {TypeId = 30402}
  },
  [30426] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_BossOnline_ColorDamaged.BP_BossOnline_ColorDamaged",
    ID = 30426,
    Vars = {TypeId = 30407}
  },
  [30427] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 30427,
    Vars = {BuffId = 30400011, LastTime = -1}
  },
  [90001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mechanism/BP_Mechanism_ExcuteSkillEffects.BP_Mechanism_ExcuteSkillEffects",
    ID = 90001
  },
  [90002] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mechanism/BP_Mechanism_RapidFire.BP_Mechanism_RapidFire",
    ID = 90002,
    Vars = {ShootInterval = 0.15, SkillNodes = 90001}
  },
  [90011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mechanism/BP_Mechanism_ExcuteSkillEffects_Temple.BP_Mechanism_ExcuteSkillEffects_Temple",
    ID = 90011
  },
  [90012] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mechanism/BP_Mechanism_RapidFire_Temple.BP_Mechanism_RapidFire_Temple",
    ID = 90012,
    Vars = {ShootInterval = 0.15, SkillNodes = 90011}
  },
  [90021] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mechanism/BP_Mechanism_ExcuteSkillEffects_Weekly.BP_Mechanism_ExcuteSkillEffects_Weekly",
    ID = 90021
  },
  [90022] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mechanism/BP_Mechanism_RapidFire_Weekly.BP_Mechanism_RapidFire_Weekly",
    ID = 90022,
    Vars = {ShootInterval = 0.15, SkillNodes = 90021}
  },
  [90031] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mechanism/BP_Mechanism_ExcuteSkillEffects_YW.BP_Mechanism_ExcuteSkillEffects_YW",
    ID = 90031
  },
  [90032] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mechanism/BP_Mechanism_ExcuteSkillEffects_YW02.BP_Mechanism_ExcuteSkillEffects_YW02",
    ID = 90032
  },
  [100001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 100001,
    Vars = {BuffId = 100001}
  },
  [100003] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 100003,
    Vars = {BuffId = 100003}
  },
  [100004] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 100004,
    Vars = {BuffId = 100011}
  },
  [100005] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 100005,
    Vars = {BuffId = 100005}
  },
  [100007] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 100007,
    Vars = {BuffId = 100007}
  },
  [100009] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 100009,
    Vars = {BuffId = 100009}
  },
  [110001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 110001,
    Vars = {BuffId = 110001}
  },
  [110003] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 110003,
    Vars = {BuffId = 110003}
  },
  [110101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Heitao.BP_Heitao",
    ID = 110101,
    Vars = {
      Grade1LastTime = 12,
      Grade2BuffRate = 0.3,
      Grade6Rate = 0.25,
      SpIncrease = 2,
      SpIncreaseProb = "#1"
    }
  },
  [110102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Heitao_Passive2.BP_Heitao_Passive2",
    ID = 110102
  },
  [110103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Heitao_UltraPassive.BP_Heitao_UltraPassive",
    ID = 110103,
    Vars = T.RT_6
  },
  [110201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Fuluo.BP_Fuluo",
    ID = 110201,
    Vars = {
      DollCD = 1,
      DollLastTime = 6,
      HeavyExtraRate = "#1"
    }
  },
  [110202] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Fuluo_Extra.BP_Fuluo_Extra",
    ID = 110202,
    Vars = {
      ExtraSp = 1,
      Grade4Combo = 2,
      Grade4ExtraSp = 3
    }
  },
  [110203] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Fuluo_RealDoll.BP_Fuluo_RealDoll",
    ID = 110203
  },
  [110301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Tuosi_Passive.BP_Tuosi_Passive",
    ID = 110301,
    VarSkillLevelSource = {
      MarkAddMsp = 110302,
      MarkAddSp = 110302,
      MarkDamageRate = 110302,
      MspOnHit = 110302
    },
    Vars = {
      Grade1MspOnHit = 0.015,
      Grade4ExtraRate = 1.1,
      MarkAddMsp = 0.06,
      MarkAddSp = 10,
      MarkDamageRate = "#1",
      MspOnHit = 0.006,
      Skill1Msp1 = 20,
      Skill1Msp2 = 20,
      Skill2Msp = 30,
      Skill2SpCost = 30
    }
  },
  [110302] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Tuosi_Extra.BP_Tuosi_Extra",
    ID = 110302,
    Vars = {MarkLastTime = 5, TriggerProb = 0.667}
  },
  [110401] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_2B_Passive.BP_2B_Passive",
    ID = 110401
  },
  [110402] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_2B_Passive2.BP_2B_Passive2",
    ID = 110402
  },
  [120101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Nvzhu_Dark_Passive.BP_Nvzhu_Dark_Passive",
    ID = 120101,
    Vars = {
      ComboCountTrans = 0.5,
      ComboHoldTime = 10,
      Grade0PassiveCount = 8,
      Grade4PassiveCount = 6,
      Grade6BuffLastTime = 3,
      PassiveCD = 2
    }
  },
  [120102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Nvzhu_Dark_Passive2.BP_Nvzhu_Dark_Passive2",
    ID = 120102,
    Vars = {ExtraPassiveDmgCD = 1}
  },
  [120103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Nvzhu_Dark_Extra.BP_Nvzhu_Dark_Extra",
    ID = 120103
  },
  [120104] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Nvzhu_Dark_Extra_Debuff.BP_Nvzhu_Dark_Extra_Debuff",
    ID = 120104,
    Vars = {AddDamagedRate = 0.6}
  },
  [150001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 150001,
    Vars = {BuffId = 150001}
  },
  [150003] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 150003,
    Vars = {BuffId = 150003}
  },
  [150101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Baonu_Passive.BP_Baonu_Passive",
    ID = 150101,
    VarSkillLevelSource = {HeavyAtkCombo = 150102, HeavyAtkSp = 150102},
    Vars = {
      Grade1LastTime = 15,
      Grade2Prob = 1,
      Grade4Combo = 5,
      Grade6LastTime = 15,
      HeavyAtkCombo = 10,
      HeavyAtkSp = 15,
      PassiveLastTime = 12
    }
  },
  [150102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Baonu_Extra.BP_Baonu_Extra",
    ID = 150102,
    Vars = {LastTime = 12}
  },
  [150103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Baonu_HeavyAttack.BP_Baonu_HeavyAttack",
    ID = 150103
  },
  [150105] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Baonu_UltraPassive.BP_Baonu_UltraPassive",
    ID = 150105,
    Vars = {
      BuffId = 150105,
      LastTime = 10,
      RefundRate = 0.9
    }
  },
  [150201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Nifu_Passive.BP_Nifu_Passive",
    ID = 150201,
    VarSkillLevelSource = {
      MaxSkill02Count = 150202,
      Skill01BaseValueRate = 150202,
      Skill02BuffTime = 150202,
      Skill02DamageRate = 150202,
      Skill02TransRate = 150202
    },
    Vars = {
      Grade1BaseRate = 0.15,
      Grade1MaxRate = 0.65,
      Grade2Skill01Rate = 0.75,
      Grade4HealedRate = 0.5,
      Grade6PropRate = 0.25,
      MaxRate = 0.5,
      MaxSkill02Count = 6,
      Skill01BaseValueRate = "#2",
      Skill01Rate = "#1",
      Skill02BuffTime = 12,
      Skill02TransRate = 1
    }
  },
  [150202] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Nifu_Passive_Extra.BP_Nifu_Passive_Extra",
    ID = 150202,
    Vars = {TriggerRate = 0.5}
  },
  [150301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Kezhou_Passive.BP_Kezhou_Passive",
    ID = 150301,
    VarSkillLevelSource = {DotCheckOutRate = 150302, Skill01BuffLastTime = 150301},
    Vars = {
      DotCheckOutRate = "#1",
      Grade2AddSp = 2,
      Grade2BuffTime = 5,
      Grade2CDTime = 1,
      Grade6BuffTime = 12,
      Skill01BuffLastTime = 12
    }
  },
  [150302] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Kezhou_Passive2.BP_Kezhou_Passive2",
    ID = 150302,
    Vars = {Passive2LastTime = 12}
  },
  [150401] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Suyi_Passive.BP_Suyi_Passive",
    ID = 150401,
    VarSkillLevelSource = {
      Skill02BuffLastTime = 150402,
      Skill02BulletNumPer = 150402,
      Skill02Gradient = 150402
    },
    Vars = {
      AddSpPer = 1,
      Grade6DamagePer = 0.2,
      Skill02AttackBulletNum = 10,
      Skill02AttackBulletNum_Seanson0101 = 3,
      Skill02BuffLastTime = 24,
      Skill02BulletNumPer = 0.5,
      Skill02Gradient = 30,
      Skill02OffAddDamageBaseRatePer = "#1"
    }
  },
  [150402] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Suyi_Passive2.BP_Suyi_Passive2",
    ID = 150402,
    Vars = {ConversionRate = 5}
  },
  [150403] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Suyi_ModPassive.BP_Suyi_ModPassive",
    ID = 150403
  },
  [150411] = {
    ID = 150411,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C04_SelfBuff",
    Vars = {BuffId = 150431}
  },
  [150501] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_SpBaonu_Passive.BP_SpBaonu_Passive",
    ID = 150501
  },
  [150502] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_SpBaonu_Extra.BP_SpBaonu_Extra",
    ID = 150502
  },
  [160101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Nvzhu_Light_Passive.BP_Nvzhu_Light_Passive",
    ID = 160101,
    Vars = {
      AddDamageRate = 0.7,
      BuffLastTime = 12,
      PassiveCD = 0.5
    }
  },
  [160102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Nvzhu_Light_Passive2.BP_Nvzhu_Light_Passive2",
    ID = 160102
  },
  [180101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Feina.BP_Feina",
    ID = 180101,
    Vars = {
      Grade1BuffNum = 9,
      Grade6CritRate = 0.24,
      PassiveLastTime = 15,
      Skill1BuffNum = 6
    }
  },
  [180103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Feina_Extra.BP_Feina_Extra",
    ID = 180103,
    Vars = {BuffLastTime = 12}
  },
  [180121] = {
    ID = 180121,
    LuaPath = "BluePrints.Combat.LuaPassive.FeinaSkill2Season01"
  },
  [180191] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 180191,
    Vars = {BuffId = 180191}
  },
  [180201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Yidai_Passive.BP_Yidai_Passive",
    ID = 180201
  },
  [210001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 210001,
    Vars = {BuffId = 210001}
  },
  [210003] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 210003,
    Vars = {BuffId = 210003}
  },
  [210101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Shuimu.BP_Shuimu",
    ID = 210101,
    VarSkillLevelSource = {Skill2ExDamegeRate = 210102},
    Vars = {
      Grade4DamagedRate = 0.3,
      Grade6LastTime = 15,
      LastTime = 6,
      Skill2ExDamegeRate = "#1"
    }
  },
  [210102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Shuimu_Poison.BP_Shuimu_Poison",
    ID = 210102,
    UniquePassive = 1,
    Vars = T.RT_14
  },
  [210103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Shuimu_Extra.BP_Shuimu_Extra",
    ID = 210103,
    Vars = {TriggerProb = 0.25}
  },
  [210105] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Shuimu_UltraPassive.BP_Shuimu_UltraPassive",
    ID = 210105
  },
  [210151] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Shuimu_UltraPassive_Buff01.BP_Shuimu_UltraPassive_Buff01",
    ID = 210151,
    Vars = {BuffRate = 1, DamageRate = 0.3}
  },
  [210201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Eve_Passive.BP_Eve_Passive",
    ID = 210201,
    VarSkillLevelSource = {Summon02LifeTime = 210201},
    Vars = {
      Grade6CD = 2.5,
      Grade6Prob = 0.5,
      PassiveProb = "#1",
      Summon02LifeTime = 25
    }
  },
  [210203] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Eve_Passive2.BP_Eve_Passive2",
    ID = 210203,
    Vars = {SpIncrease = 2}
  },
  [210212] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Eve_FriendSummoned_Skill02.BP_Eve_FriendSummoned_Skill02",
    ID = 210212,
    Vars = {Prob = 0.6}
  },
  [220101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_WeitaF_Water_Passive.BP_WeitaF_Water_Passive",
    ID = 220101,
    Vars = {
      AddSp = 1,
      CheckSkill01Count = 3,
      DebuffLastTime = 9,
      ExtraPassiveCD = 2
    }
  },
  [220102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_WeitaF_Water_Passive2.BP_WeitaF_Water_Passive2",
    ID = 220102
  },
  [220103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_WeitaF_Water_CreateSummon.BP_WeitaF_Water_CreateSummon",
    ID = 220103
  },
  [230101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Zhangyu.BP_Zhangyu",
    ID = 230101,
    VarSkillLevelSource = {Skill1BuffRate = 230101},
    Vars = {Skill1BuffRate = "#2", TriggerProb = "#1"}
  },
  [230102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Zhangyu_Summoned.BP_Zhangyu_Summoned",
    ID = 230102,
    Vars = {Grade2TriggerProb = 0.1}
  },
  [230103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Zhangyu_Extra.BP_Zhangyu_Extra",
    ID = 230103,
    Vars = {ExtraBuffLastTime = 12}
  },
  [240101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Baiheng_Passive.BP_Baiheng_Passive",
    ID = 240101,
    VarSkillLevelSource = {Skill02Time = 240102, SkillIntensityRate = 240102},
    Vars = {
      S0EquipRate = 0.0336,
      Skill01MaxTarget = 5,
      Skill02Time = 12,
      SkillIntensityRate = "#1"
    }
  },
  [240102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Baiheng_Summoned_Skill01.BP_Baiheng_Summoned_Skill01",
    ID = 240102,
    Vars = {BaseIntervalTime = 1, VitalityTransformTime = 3}
  },
  [240103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Baiheng_Passive_Target.BP_Baiheng_Passive_Target",
    ID = 240103,
    Vars = {Time = 6}
  },
  [240105] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Baiheng_Passive2.BP_Baiheng_Passive2",
    ID = 240105
  },
  [240111] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Baiheng_Mijing.BP_Baiheng_Mijing",
    ID = 240111,
    Vars = {
      Damage1 = 30,
      Damage2 = 30,
      Rate1 = 0.6,
      Rate2 = 0.3
    }
  },
  [240191] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 240191,
    Vars = {BuffId = 240191}
  },
  [310001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 310001,
    Vars = {BuffId = 310001}
  },
  [310003] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 310003,
    Vars = {BuffId = 310003}
  },
  [310101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Linen.BP_Linen",
    ID = 310101,
    Vars = {
      AccelSpd = 0.2,
      BuffLastTime = 6,
      BuffRate = "#1",
      Grade1LastTime = 60,
      Grade2AccelSpd = 0.06,
      Grade4BuffRate = 0.7,
      Grade4HpBelow = 0.5,
      Grade6DebuffLastTime = 8.0
    }
  },
  [310102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Linen_Extra.BP_Linen_Extra",
    ID = 310102
  },
  [310111] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Linen_Skill1.BP_Linen_Skill1",
    ID = 310111,
    Vars = T.RT_41
  },
  [310112] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Linen_Skill1Extra.BP_Linen_Skill1Extra",
    ID = 310112,
    Vars = T.RT_41
  },
  [310201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Xier_Passive.BP_Xier_Passive",
    ID = 310201,
    Vars = {
      FunnelLifeTime = 12,
      Grade1Value = 0.3,
      IncreaseAttackSpeed = "#1",
      PassiveBuffLastTime = 6
    }
  },
  [310202] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Xier_Skill1.BP_Xier_Skill1",
    ID = 310202,
    Vars = {Grade2BuffLastTime = 15, InfoLaserLength = 1500}
  },
  [310203] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Xier_Passive2.BP_Xier_Passive2",
    ID = 310203,
    Vars = {
      AddValue = 0.15,
      BaseValue = 0.2,
      MaxRate = 2
    }
  },
  [310211] = {
    ID = 310211,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C04_SelfBuff",
    Vars = {BuffId = 310221}
  },
  [310212] = {
    ID = 310212,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C04_SelfBuff",
    Vars = {BuffId = 310223}
  },
  [310301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Yeer_Passive.BP_Yeer_Passive",
    ID = 310301,
    VarSkillLevelSource = {ReturnSpLarge = 310302, Skill2InDamage = 310302},
    Vars = {
      Grade4Prob = 0.45,
      ReturnSpLarge = 2,
      ReturnSpSmall = 1,
      Skill2InDamage = "#1"
    }
  },
  [310302] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Yeer_Passive2.BP_Yeer_Passive2",
    ID = 310302,
    Vars = {BuffLastTime = 5}
  },
  [310401] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Falu_Passive.BP_Falu_Passive",
    ID = 310401,
    VarSkillLevelSource = {
      Falu_Skill01_DamageAddRate = 310402,
      Falu_Skill02_ATKP = 310402,
      Falu_Skill02_MaxHPP = 310402
    },
    Vars = {
      Falu_Skill01_DamageAddRate = "#2",
      Falu_Skill02_ATKP = 100,
      Falu_Skill02_ChangeAttrtime = 3,
      Falu_Skill02_ChangeAttrtime_Grade1 = 1.5,
      Falu_Skill02_MaxHPP = 1000,
      Falu_Skill02_Num = 5,
      Grade2Rate = 1,
      Grade4Time = 5,
      Grade6Rate = 0.5,
      Lasttime = 5,
      Max_Falu_SPSkill01_Cost = 15000
    }
  },
  [310402] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Falu_Target_Passive.BP_Falu_Target_Passive",
    ID = 310402
  },
  [310403] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Falu_Passive2.BP_Falu_Passive2",
    ID = 310403
  },
  [320101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Haier_Passive.BP_Haier_Passive",
    ID = 320101,
    Vars = {Grade1BuffRate = 0.3, Grade6CD = 5}
  },
  [320102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Haier_Skill1.BP_Haier_Skill1",
    ID = 320102,
    Vars = {
      DefaultCoolDown = 2,
      ExpandLastTime = 1,
      Grade4CoolDown = 1.4
    }
  },
  [320103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Haier_Friends.BP_Haier_Friends",
    ID = 320103
  },
  [320104] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Haier_Passive2.BP_Haier_Passive2",
    ID = 320104,
    Vars = T.RT_42
  },
  [320105] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Haier_UltraPassive.BP_Haier_UltraPassive",
    ID = 320105,
    Vars = {
      CD = 2,
      ExtraRate = 0.02,
      MaxLimit = 8,
      TriggerProb = 0.6
    }
  },
  [320201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Kami_Passive.BP_Kami_Passive",
    ID = 320201,
    VarSkillLevelSource = {AddSpeedRate = 320201},
    Vars = {
      AddSpeedRate = "#1",
      Grade1Prob = 0.3,
      Grade4InDamage = 0.3
    }
  },
  [320202] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Kami_Passive_Enemy.BP_Kami_Passive_Enemy",
    ID = 320202
  },
  [320203] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Kami_Passive2.BP_Kami_Passive2",
    ID = 320203
  },
  [320204] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Kami_UltraPassive.BP_Kami_UltraPassive",
    ID = 320204
  },
  [320291] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 320291,
    Vars = {BuffId = 320291}
  },
  [320301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Kajia_Passive.BP_Kajia_Passive",
    ID = 320301,
    VarSkillLevelSource = {SecSpAddDamageRate = 320302},
    Vars = {
      AddSecondSp = 30,
      DebuffCd = 2,
      DebuffLastTime = -1,
      Grade1AtkAddSecSp = 2,
      Grade1InitAddSecSp = 300,
      Grade2DmgRate = 0.06,
      Grade6CheckSecSp = 300,
      MaxGrade2DmgRate = 0.3,
      SecSpAddDamageRate = "#1"
    }
  },
  [320302] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Kajia_Passive2.BP_Kajia_Passive2",
    ID = 320302,
    Vars = {ExtraPassiveRate = 1}
  },
  [320303] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Kajia_Passive_Debuff.BP_Kajia_Passive_Debuff",
    ID = 320303
  },
  [320311] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Kajia_Passive_Season01.BP_Kajia_Passive_Season01",
    ID = 320311,
    Vars = {CheckSecSp = 300, RemoveLayers = 1}
  },
  [330101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Maer_Passive.BP_Maer_Passive",
    ID = 330101,
    VarSkillLevelSource = {Skill01Num = 330101, Time = 330102},
    Vars = {
      DropEnergyLayer = 1,
      Grade1PropReturn = 0.3,
      Grade6DamageRate = 0.6,
      Grade6LastTime = 5,
      Level1Layer = 3,
      Level2Layer = 6,
      Level3Layer = 9,
      Skill01AddRate = 0.12,
      Skill01Num = 6
    }
  },
  [330103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Maer_Skill03_Target.BP_Maer_Skill03_Target",
    ID = 330103
  },
  [330105] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Maer_Passive2.BP_Maer_Passive2",
    ID = 330105
  },
  [410001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 410001,
    Vars = {BuffId = 410001}
  },
  [410003] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 410003,
    Vars = {BuffId = 410003}
  },
  [410101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Lise_Passive.BP_Lise_Passive",
    ID = 410101,
    Vars = {
      Grade4Per = 0.5,
      Passive1Per = "#1",
      SecondSpSkill01 = 30
    }
  },
  [410102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Lise_Passive2.BP_Lise_Passive2",
    ID = 410102,
    Vars = {Passive2Per = 0.5}
  },
  [410103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Lise_Skill02_01.BP_Lise_Skill02_01",
    ID = 410103,
    VarSkillLevelSource = {SelectRadius01 = 410102, SelectRadius02 = 410102},
    Vars = {SelectRadius01 = 0.5, SelectRadius02 = 0.2}
  },
  [410104] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Lise_Skill02_02.BP_Lise_Skill02_02",
    ID = 410104
  },
  [410105] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Lise_Skill02_03.BP_Lise_Skill02_03",
    ID = 410105
  },
  [410201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Zhiliu.BP_Zhiliu",
    ID = 410201,
    Vars = {
      Grade1ExpandBuff = 3.5,
      NoRemoveProbRate = 0.5,
      NoRemoveProbRateEx = "#1"
    }
  },
  [410211] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Zhiliu_Extra.BP_Zhiliu_Extra",
    ID = 410211,
    Vars = T.RT_6
  },
  [410212] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Zhiliu_ExtraFriend.BP_Zhiliu_ExtraFriend",
    ID = 410212
  },
  [410221] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Zhiliu_Ultra.BP_Zhiliu_Ultra",
    ID = 410221,
    Vars = {
      ConsumeHyperLaye = 1,
      DamageRate = 6,
      LastTime = 10
    }
  },
  [410301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_SPLise_Passive.BP_SPLise_Passive",
    ID = 410301,
    Vars = {
      AddSp = 1,
      Grade2Rate = 0.15,
      Grade2SkillSpeed = 2,
      LastTime = 10
    }
  },
  [410302] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_SPLise_Passive2.BP_SPLise_Passive2",
    ID = 410302
  },
  [420101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Yuming.BP_Yuming",
    ID = 420101,
    VarSkillLevelSource = {Skill1BuffLastTime = 420101},
    Vars = {
      Grade4BonusRate = 0.12,
      Grade6CD = 6,
      PassiveBuffLastTime = 3,
      Skill1BuffLastTime = 8
    }
  },
  [420102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Yuming_Extra.BP_Yuming_Extra",
    ID = 420102
  },
  [420103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Yuming_Skill2.BP_Yuming_Skill2",
    ID = 420103,
    Vars = {Grade6Count = 6}
  },
  [420105] = {
    ID = 420105,
    LuaPath = "BluePrints.Combat.LuaPassive.YumingUltra",
    Vars = T.RT_6
  },
  [420111] = {
    ID = 420111,
    LuaPath = "BluePrints.Combat.LuaPassive.YumingSkill1Season01"
  },
  [420191] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 420191,
    Vars = {BuffId = 420191}
  },
  [420201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Landi.BP_Landi",
    ID = 420201,
    Vars = {
      DefLastTime = 10,
      DefRate = "#1",
      Grade6DamageRate = 12
    }
  },
  [420202] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Landi_Extra.BP_Landi_Extra",
    ID = 420202,
    Vars = {SpCost = 20}
  },
  [430101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Xibi_Passive.BP_Xibi_Passive",
    ID = 430101,
    VarSkillLevelSource = {
      Skill01Energy = 430101,
      Skill02Energy = 430102,
      Skill02LinkAddedRate = 430102,
      Skill02LinkRate = 430102
    },
    Vars = {
      DamageAddRateGrade2 = 0.001,
      EnergyAdd = "#1",
      Grade4Rate = 0.2,
      LinkAddGrade2 = 1.0E-4,
      MaxEnergyGrade0 = 300,
      MaxEnergyGrade2Rate = 1,
      Skill01Energy = 20,
      Skill02Energy = 100,
      Skill02LinkAddedRate = 0.02,
      Skill02LinkRate = "#2"
    }
  },
  [430102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Xibi_Passive2.BP_Xibi_Passive2",
    ID = 430102,
    Vars = T.RT_43
  },
  [430103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Xibi_Skill02_Target.BP_Xibi_Skill02_Target",
    ID = 430103
  },
  [510001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 510001,
    Vars = {BuffId = 510001}
  },
  [510003] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 510003,
    Vars = {BuffId = 510003}
  },
  [510101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Songlu_Passive.BP_Songlu_Passive",
    ID = 510101,
    Vars = {
      Grade2AddAtk = 0.03,
      Grade2BuffTime = 10,
      Grade6LastTime = 15,
      LastTime = 18
    }
  },
  [510102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Songlu_Skill2.BP_Songlu_Skill2",
    ID = 510102,
    Vars = {Skill02Decrease = 0.05, Skill02Increase = 0.01}
  },
  [510103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Songlu_Extra.BP_Songlu_Extra",
    ID = 510103,
    Vars = {BulletDropProb = 0.1}
  },
  [510104] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Songlu_ModPassive.BP_Songlu_ModPassive",
    ID = 510104,
    Vars = {DropProb = 0.3}
  },
  [510191] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Common_PhantomPassive.BP_Common_PhantomPassive",
    ID = 510191,
    Vars = {BuffId = 510191}
  },
  [510201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Aote_Passive.BP_Aote_Passive",
    ID = 510201,
    VarSkillLevelSource = {
      Skill02BuffTime = 510202,
      Skill02BuffTimeMax = 510202,
      Skill02BuffTimePerNum = 510202,
      Skill02HpValue = 510202
    },
    Vars = {
      DemageAddRate = "#2",
      Grade1LastTime = 24,
      Grade2Rate = 0.5,
      Skill02BuffTime = 5,
      Skill02BuffTimeMax = 50,
      Skill02BuffTimePerNum = 2,
      Skill02HpValue = 0.1,
      Skill03CD = 1
    }
  },
  [510202] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Aote_Passive_Extra.BP_Aote_Passive_Extra",
    ID = 510202,
    Vars = {HitCreateRate = 0.2}
  },
  [530102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Saiqi.BP_Saiqi",
    ID = 530102,
    Vars = {
      Grade2TriggerProb = 0.35,
      MaxBuffCount = 20,
      PassiveBuffLastTime = 10,
      PassiveDmgRate = "#1"
    }
  },
  [530104] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Saiqi_Passive2.BP_Saiqi_Passive2",
    ID = 530104,
    Vars = {CD = 120, FakeHpLastTime = 30}
  },
  [540101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Dafu.BP_Dafu",
    ID = 540101,
    Vars = {
      Grade1AddLayer = 3,
      Grade2AddSp = 1,
      Skill2MaxLayer = 12
    }
  },
  [540102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Dafu_Skill2.BP_Dafu_Skill2",
    ID = 540102,
    Vars = {G6BuffLastTime = 12}
  },
  [540103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Player/BP_Dafu_Extra.BP_Dafu_Extra",
    ID = 540103,
    Vars = {DotExplodeRate = 0.1}
  },
  [540201] = {
    ID = 540201,
    LuaPath = "BluePrints.Combat.LuaPassive.Lilikou",
    Vars = {Grade1Max = 8, SuperBeatCost = 15}
  },
  [540202] = {
    ID = 540202,
    LuaPath = "BluePrints.Combat.LuaPassive.LilikouExtra",
    Vars = {LastTime = 6, ShareRate = 0.25}
  },
  [540203] = {
    ID = 540203,
    LuaPath = "BluePrints.Combat.LuaPassive.LilikouGrade6",
    Vars = {Grade6CD = 0.5}
  },
  [600501] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Gr_Longcao_DefenceState.BP_Gr_Longcao_DefenceState",
    ID = 600501
  },
  [700121] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Capture_Invisible.BP_Capture_Invisible",
    ID = 700121,
    Vars = {
      BuffId = 302,
      BuffId2 = 303,
      CD = 6,
      InvincibleBuffId = 301,
      LastTime = 4,
      SkillEffectId = 700122,
      SkillEffectId2 = 700121,
      SpareCD = 20,
      UseSkillRadius = 500
    }
  },
  [700122] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Capture_Spare.BP_Capture_Spare",
    ID = 700122,
    Vars = {
      AddDamageRate = 3,
      BuffId = 206,
      BuffId2 = 302,
      LastTime = 8,
      LastTime2 = 4
    }
  },
  [700221] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 700221,
    Vars = {BuffId = 700221, LastTime = -1}
  },
  [700321] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Capture_LandMine.BP_Capture_LandMine",
    ID = 700321,
    Vars = {CD = 12, SkillEffectID = 700322}
  },
  [700401] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Jt_Tuji_Passive.BP_Jt_Tuji_Passive",
    ID = 700401,
    Vars = {
      AttackSkillId = 700401,
      DamageRate = 0.2,
      DecreaseRotate = 90,
      SkillEffectId = 700406
    }
  },
  [700621] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_JT_HealRobot_Passive.BP_JT_HealRobot_Passive",
    ID = 700621,
    Vars = {
      DeadTime = 0.35,
      EffectId = 700601,
      Interval = 0.2,
      SkillEffectId = 700624
    }
  },
  [700801] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Jt_Commander_Removebuff.BP_Jt_Commander_Removebuff",
    ID = 700801,
    Vars = {SkillEffectId = 700812}
  },
  [700802] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Jt_Commander_HpChange.BP_Jt_Commander_HpChange",
    ID = 700802
  },
  [700803] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Jt_Commander_HitPlayer.BP_Jt_Commander_HitPlayer",
    ID = 700803
  },
  [701201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 701201,
    Vars = {BuffId = 701201, LastTime = -1}
  },
  [800301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_ExecuteSkillEffect.BP_Common_ExecuteSkillEffect",
    ID = 800301,
    Vars = {SkillEffectId = 800305}
  },
  [850202] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Boss_Saiqi_ReduceInjury.BP_Boss_Saiqi_ReduceInjury",
    ID = 850202
  },
  [850203] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Boss_Saiqi_BeHitted.BP_Boss_Saiqi_BeHitted",
    ID = 850203
  },
  [850204] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Boss_Saiqi_Skill17.BP_Boss_Saiqi_Skill17",
    ID = 850204
  },
  [850301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Boss_Shijingzhe_Passive.BP_Boss_Shijingzhe_Passive",
    ID = 850301
  },
  [850401] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_BossSaiqi02_Dodge.BP_BossSaiqi02_Dodge",
    ID = 850401
  },
  [850402] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 850402,
    Vars = {BuffId = 850403, LastTime = -1}
  },
  [850501] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Boss_Lianhuo_Armor.BP_Boss_Lianhuo_Armor",
    ID = 850501,
    Vars = {SkillEffectId = 850510}
  },
  [850502] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Boss_Lianhuo_Passive.BP_Boss_Lianhuo_Passive",
    ID = 850502
  },
  [850601] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Boss_Nvzhu_Passive.BP_Boss_Nvzhu_Passive",
    ID = 850601
  },
  [851201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Boss_Linen_Passive.BP_Boss_Linen_Passive",
    ID = 851201
  },
  [851901] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 851901,
    Vars = {BuffId = 851901, LastTime = -1}
  },
  [852001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 852001,
    Vars = {BuffId = 852007, LastTime = -1}
  },
  [852002] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 852002,
    Vars = {BuffId = 852008, LastTime = -1}
  },
  [852053] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 852053,
    Vars = {BuffId = 852006, LastTime = -1}
  },
  [852211] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_AddDamageRateToMech.BP_Common_AddDamageRateToMech",
    ID = 852211,
    Vars = {AddDamageRate = 19, IntVar = 1}
  },
  [852212] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Boss_Tuisheng_ExecuteSkillEffectInterval.BP_Boss_Tuisheng_ExecuteSkillEffectInterval",
    ID = 852212
  },
  [900001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 900001,
    Vars = {BuffId = 5000104, LastTime = -1}
  },
  [900301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_SQ_Wanju_Passive.BP_SQ_Wanju_Passive",
    ID = 900301,
    Vars = {BuffId = 900301, LastTime = -1}
  },
  [900401] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_SQ_Wanju_Sum01_Passive.BP_SQ_Wanju_Sum01_Passive",
    ID = 900401
  },
  [950001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_NE_Dajie.BP_NE_Dajie",
    ID = 950001
  },
  [950002] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_NE_Dajie_Tem101.BP_NE_Dajie_Tem101",
    ID = 950002
  },
  [950003] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_NE_Dajie_Tem102.BP_NE_Dajie_Tem102",
    ID = 950003
  },
  [950004] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_NE_Dajie_Tem102_1HitDie.BP_NE_Dajie_Tem102_1HitDie",
    ID = 950004
  },
  [950101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 950101,
    Vars = {BuffId = 950101, LastTime = -1}
  },
  [1000201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_ExecuteSkillEffect.BP_Common_ExecuteSkillEffect",
    ID = 1000201,
    Vars = {SkillEffectId = 1000216}
  },
  [1000202] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_ExecuteSkillEffect.BP_Common_ExecuteSkillEffect",
    ID = 1000202,
    Vars = {SkillEffectId = 1000217}
  },
  [1020302] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/BP_Polearm_Mod02_HeavyAttack.BP_Polearm_Mod02_HeavyAttack",
    ID = 1020302
  },
  [1029901] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/MeleePassive/BP_Polearm_10299_Sum.BP_Polearm_10299_Sum",
    ID = 1029901
  },
  [1030202] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/BP_Claymore_Mod01_HeavyAttack.BP_Claymore_Mod01_HeavyAttack",
    ID = 1030202
  },
  [1040102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/BP_Dualblade_Mod02_HeavyAttack.BP_Dualblade_Mod02_HeavyAttack",
    ID = 1040102
  },
  [1050102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/BP_Swordwhip_HeavyAttack.BP_Swordwhip_HeavyAttack",
    ID = 1050102
  },
  [1050103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Weapon/BP_Swordwhip_Mod02_HeavyAttack.BP_Swordwhip_Mod02_HeavyAttack",
    ID = 1050103
  },
  [1961001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mod/BP_Char_1961.BP_Char_1961",
    ID = 1961001,
    UniquePassive = 1,
    Vars = {BuffRate = "#1", BuffRateExtra = "#2"}
  },
  [2030201] = {
    ID = 2030201,
    LuaPath = "BluePrints.Combat.LuaPassive.S1_C04_SelfBuff",
    Vars = {BuffId = 2030201}
  },
  [4010101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 4010101,
    Vars = {BuffId = 40101019, LastTime = 3}
  },
  [4020101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020201.BP_AutoChess_4020201",
    ID = 4020101
  },
  [4020102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020202.BP_AutoChess_4020202",
    ID = 4020102
  },
  [4020103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020203.BP_AutoChess_4020203",
    ID = 4020103
  },
  [4020104] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020214.BP_AutoChess_4020214",
    ID = 4020104
  },
  [4020105] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020204.BP_AutoChess_4020204",
    ID = 4020105
  },
  [4020106] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020205.BP_AutoChess_4020205",
    ID = 4020106
  },
  [4020107] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020206.BP_AutoChess_4020206",
    ID = 4020107
  },
  [4020108] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020207.BP_AutoChess_4020207",
    ID = 4020108
  },
  [4020109] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020208.BP_AutoChess_4020208",
    ID = 4020109
  },
  [4020110] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020209.BP_AutoChess_4020209",
    ID = 4020110,
    Vars = {Rate = 0.25}
  },
  [4020111] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020210.BP_AutoChess_4020210",
    ID = 4020111
  },
  [4020112] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020211.BP_AutoChess_4020211",
    ID = 4020112
  },
  [4020113] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020212.BP_AutoChess_4020212",
    ID = 4020113,
    Vars = T.RT_43
  },
  [4020114] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020213.BP_AutoChess_4020213",
    ID = 4020114,
    Vars = T.RT_43
  },
  [4020115] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020215.BP_AutoChess_4020215",
    ID = 4020115
  },
  [4020116] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020216.BP_AutoChess_4020216",
    ID = 4020116,
    Vars = {Divisor = 250}
  },
  [4020117] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020217.BP_AutoChess_4020217",
    ID = 4020117,
    Vars = {Time = 5}
  },
  [4020118] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020218.BP_AutoChess_4020218",
    ID = 4020118,
    Vars = {BuffId = 4020725}
  },
  [4020119] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020219.BP_AutoChess_4020219",
    ID = 4020119,
    Vars = {BuffId = 6000211, LastTime = 3}
  },
  [4020120] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/AutoChess/BP_AutoChess_4020220.BP_AutoChess_4020220",
    ID = 4020120,
    Vars = T.RT_42
  },
  [4030008] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Executed.BP_Common_Executed",
    ID = 4030008,
    Vars = {BuffId = 4030008}
  },
  [5000303] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Dungeon/BP_Dungeon_5000303.BP_Dungeon_5000303",
    ID = 5000303
  },
  [5000304] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Dungeon/BP_Dungeon_5000304.BP_Dungeon_5000304",
    ID = 5000304
  },
  [6000000] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Common.BP_Strong_Common",
    ID = 6000000,
    Vars = {BuffId = 6000200, BuffId2 = 6000202}
  },
  [6000009] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 6000009,
    Vars = {BuffId = 301, LastTime = -1}
  },
  [6000010] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 6000010,
    Vars = {BuffId = 6000200, LastTime = -1}
  },
  [6000011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 6000011,
    Vars = {BuffId = 302, LastTime = -1}
  },
  [6000012] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 6000012,
    Vars = {BuffId = 6000202, LastTime = -1}
  },
  [6000013] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Executed.BP_Common_Executed",
    ID = 6000013,
    Vars = {BuffId = 6000206}
  },
  [6000014] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_InAir.BP_Common_InAir",
    ID = 6000014,
    Vars = {BuffId = 6000207}
  },
  [6000015] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 6000015,
    Vars = {BuffId = 6000208}
  },
  [6000016] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_PostEventOnDamage.BP_Common_PostEventOnDamage",
    ID = 6000016
  },
  [6000017] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_AddDamageRateToMech.BP_Common_AddDamageRateToMech",
    ID = 6000017,
    Vars = {AddDamageRate = 3, IntVar = 0}
  },
  [6000018] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 6000018,
    Vars = {BuffId = 6000207, LastTime = -1}
  },
  [6000019] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 6000019,
    Vars = {BuffId = 6000211, LastTime = -1}
  },
  [6000021] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Synthesis2_AddDamageRateToModao.BP_Synthesis2_AddDamageRateToModao",
    ID = 6000021,
    Vars = {AddDamageRate = 1}
  },
  [6000022] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Common_Addbuff.BP_Common_Addbuff",
    ID = 6000022,
    Vars = {BuffId = 6000213, LastTime = -1}
  },
  [6000023] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_BossChallenge_Executed.BP_BossChallenge_Executed",
    ID = 6000023,
    Vars = {
      DamageRateEachLayer = 0.5,
      ExecutedDamagedRateEachLayer = 0.75,
      TNMaxRateEachLayer = 0.3
    }
  },
  [6000024] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_BossChallenge_Skill.BP_BossChallenge_Skill",
    ID = 6000024,
    Vars = {
      DamageRateEachLayer = 0.05,
      DamageUpLayerLimit = 20,
      DamagedRateSkill = 0.6,
      DefRateEachLayer = 0.01,
      DefUpLayerLimit = 300
    }
  },
  [6000101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Frozen.BP_Strong_Frozen",
    ID = 6000101,
    Vars = T.RT_44
  },
  [6000102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Burst.BP_Strong_Burst",
    ID = 6000102,
    Vars = {
      SkillEffectId = 600000201,
      Time = 13,
      WarningDelay = 2.5
    }
  },
  [6000103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Poison.BP_Strong_Poison",
    ID = 6000103,
    Vars = {
      PreFXColorIndex = 8,
      PreFXRadius = 500,
      PreFXTime = 3,
      SaveLocTag = "Strong",
      SkillEffectId = 600000301,
      Time = 10
    }
  },
  [6000104] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Thunder.BP_Strong_Thunder",
    ID = 6000104,
    Vars = T.RT_45
  },
  [6000105] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Blood.BP_Strong_Blood",
    ID = 6000105,
    Vars = T.RT_46
  },
  [6000106] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Fade.BP_Strong_Fade",
    ID = 6000106,
    Vars = T.RT_47
  },
  [6000107] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Shield.BP_Strong_Shield",
    ID = 6000107,
    Vars = T.RT_48
  },
  [6000108] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Revenge.BP_Strong_Revenge",
    ID = 6000108,
    Vars = T.RT_49
  },
  [6000109] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_IceOrb.BP_Strong_IceOrb",
    ID = 6000109,
    Vars = T.RT_50
  },
  [6000110] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Reflect.BP_Strong_Reflect",
    ID = 6000110,
    Vars = {
      SkillEffectId = 600001001,
      SkillEffectId2 = 600001005,
      SkillEffectId3 = 600001003,
      SkillEffectId4 = 600001004,
      SkillEffectId5 = 600001002,
      Time = 7
    }
  },
  [6000111] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Kamikaze.BP_Strong_Kamikaze",
    ID = 6000111,
    Vars = T.RT_51
  },
  [6000112] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_ThunderLaser.BP_Strong_ThunderLaser",
    ID = 6000112,
    Vars = {SkillEffectId = 600001201, Time = 10}
  },
  [6000113] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Vampire.BP_Strong_Vampire",
    ID = 6000113,
    Vars = T.RT_52
  },
  [6000114] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Threefold.BP_Strong_Threefold",
    ID = 6000114,
    Vars = T.RT_53
  },
  [6000115] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Empower.BP_Strong_Empower",
    ID = 6000115,
    Vars = T.RT_54
  },
  [6000116] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Shred.BP_Strong_Shred",
    ID = 6000116,
    Vars = T.RT_55
  },
  [6000201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Frozen.BP_Strong_Frozen",
    ID = 6000201,
    Vars = T.RT_44
  },
  [6000202] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Burst.BP_Strong_Burst",
    ID = 6000202,
    Vars = T.RT_56
  },
  [6000203] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Poison.BP_Strong_Poison",
    ID = 6000203,
    Vars = T.RT_57
  },
  [6000204] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Thunder.BP_Strong_Thunder",
    ID = 6000204,
    Vars = T.RT_45
  },
  [6000205] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Blood.BP_Strong_Blood",
    ID = 6000205,
    Vars = T.RT_46
  },
  [6000206] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Fade.BP_Strong_Fade",
    ID = 6000206,
    Vars = T.RT_47
  },
  [6000207] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Shield.BP_Strong_Shield",
    ID = 6000207,
    Vars = T.RT_48
  },
  [6000208] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Revenge.BP_Strong_Revenge",
    ID = 6000208,
    Vars = T.RT_49
  },
  [6000209] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_IceOrb.BP_Strong_IceOrb",
    ID = 6000209,
    Vars = T.RT_50
  },
  [6000210] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Reflect.BP_Strong_Reflect",
    ID = 6000210,
    Vars = T.RT_58
  },
  [6000211] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Kamikaze.BP_Strong_Kamikaze",
    ID = 6000211,
    Vars = T.RT_51
  },
  [6000212] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_ThunderLaser.BP_Strong_ThunderLaser",
    ID = 6000212,
    Vars = T.RT_59
  },
  [6000213] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Vampire.BP_Strong_Vampire",
    ID = 6000213,
    Vars = T.RT_52
  },
  [6000214] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Threefold.BP_Strong_Threefold",
    ID = 6000214,
    Vars = T.RT_53
  },
  [6000215] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Empower.BP_Strong_Empower",
    ID = 6000215,
    Vars = T.RT_54
  },
  [6000216] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Shred.BP_Strong_Shred",
    ID = 6000216,
    Vars = T.RT_55
  },
  [6000301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Frozen.BP_Strong_Frozen",
    ID = 6000301,
    Vars = T.RT_44
  },
  [6000302] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Burst.BP_Strong_Burst",
    ID = 6000302,
    Vars = T.RT_56
  },
  [6000303] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Poison.BP_Strong_Poison",
    ID = 6000303,
    Vars = T.RT_57
  },
  [6000304] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Thunder.BP_Strong_Thunder",
    ID = 6000304,
    Vars = T.RT_45
  },
  [6000305] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Blood.BP_Strong_Blood",
    ID = 6000305,
    Vars = T.RT_46
  },
  [6000306] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Fade.BP_Strong_Fade",
    ID = 6000306,
    Vars = T.RT_47
  },
  [6000307] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Shield.BP_Strong_Shield",
    ID = 6000307,
    Vars = T.RT_48
  },
  [6000308] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Revenge.BP_Strong_Revenge",
    ID = 6000308,
    Vars = T.RT_49
  },
  [6000309] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_IceOrb.BP_Strong_IceOrb",
    ID = 6000309,
    Vars = T.RT_50
  },
  [6000310] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Reflect.BP_Strong_Reflect",
    ID = 6000310,
    Vars = T.RT_58
  },
  [6000311] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Kamikaze.BP_Strong_Kamikaze",
    ID = 6000311,
    Vars = T.RT_51
  },
  [6000312] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_ThunderLaser.BP_Strong_ThunderLaser",
    ID = 6000312,
    Vars = T.RT_59
  },
  [6000313] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Vampire.BP_Strong_Vampire",
    ID = 6000313,
    Vars = T.RT_52
  },
  [6000314] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Threefold.BP_Strong_Threefold",
    ID = 6000314,
    Vars = T.RT_53
  },
  [6000315] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Empower.BP_Strong_Empower",
    ID = 6000315,
    Vars = T.RT_54
  },
  [6000316] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Monster/BP_Strong_Shred.BP_Strong_Shred",
    ID = 6000316,
    Vars = T.RT_55
  },
  [10101103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/101/BP_10101103.BP_10101103",
    ID = 10101103,
    Vars = T.RT_1
  },
  [10101104] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/101/BP_10101104.BP_10101104",
    ID = 10101104,
    Vars = {Dis = 800}
  },
  [10101105] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/101/BP_10101105.BP_10101105",
    ID = 10101105,
    Vars = {DamagedRate = "#1", Dis = 800}
  },
  [10101106] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/101/BP_10101106.BP_10101106",
    ID = 10101106,
    Vars = T.RT_2
  },
  [10101203] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/101/BP_10101203.BP_10101203",
    ID = 10101203,
    Vars = T.RT_1
  },
  [10101204] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/101/BP_10101204.BP_10101204",
    ID = 10101204,
    Vars = T.RT_2
  },
  [10101205] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/101/BP_10101205.BP_10101205",
    ID = 10101205,
    Vars = {CD = 0.5, Layer = 2}
  },
  [10101302] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/101/BP_10101302.BP_10101302",
    ID = 10101302,
    Vars = {CD = "#1", HpPercent = 0.3}
  },
  [10101303] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/101/BP_10101303.BP_10101303",
    ID = 10101303,
    Vars = {DamageRate = "#1", Layer = 4}
  },
  [10101304] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/101/BP_10101304.BP_10101304",
    ID = 10101304,
    Vars = T.RT_1
  },
  [10101901] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/101/BP_Rou_10101.BP_Rou_10101",
    ID = 10101901,
    Vars = {CD = 3, TriggerProb = 0.1}
  },
  [10101902] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/101/BP_Rou_10101_FireKnife.BP_Rou_10101_FireKnife",
    ID = 10101902
  },
  [10102103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/102/BP_10102103.BP_10102103",
    ID = 10102103,
    Vars = T.RT_2
  },
  [10102104] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/102/BP_10102104.BP_10102104",
    ID = 10102104,
    Vars = T.RT_3
  },
  [10102105] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/102/BP_10102105.BP_10102105",
    ID = 10102105,
    Vars = T.RT_2
  },
  [10102106] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/102/BP_10102106.BP_10102106",
    ID = 10102106
  },
  [10102203] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/102/BP_10102203.BP_10102203",
    ID = 10102203,
    Vars = {Percent = 0.5, Probability = "#1"}
  },
  [10102204] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/102/BP_10102204.BP_10102204",
    ID = 10102204
  },
  [10102205] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/102/BP_10102205.BP_10102205",
    ID = 10102205,
    Vars = T.RT_4
  },
  [10102303] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/102/BP_10102303.BP_10102303",
    ID = 10102303,
    Vars = {DamageRate = "#1", Dis = 800}
  },
  [10102304] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/102/BP_10102304.BP_10102304",
    ID = 10102304
  },
  [10102901] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/102/BP_Rou_10102.BP_Rou_10102",
    ID = 10102901,
    Vars = {DamageRateEachLayer = 0.06}
  },
  [10103104] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/103/BP_10103104.BP_10103104",
    ID = 10103104,
    Vars = T.RT_2
  },
  [10103105] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/103/BP_10103105.BP_10103105",
    ID = 10103105,
    Vars = T.RT_2
  },
  [10103106] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/103/BP_10103106.BP_10103106",
    ID = 10103106
  },
  [10103202] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/103/BP_10103202.BP_10103202",
    ID = 10103202,
    Vars = {Rate = "#1", SpPercent = 0.5}
  },
  [10103203] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/103/BP_10103203.BP_10103203",
    ID = 10103203,
    Vars = {
      CD = "#1",
      LastTime = 5,
      SpPercent = 0.5
    }
  },
  [10103204] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/103/BP_10103204.BP_10103204",
    ID = 10103204,
    Vars = {Layer = "#1"}
  },
  [10103205] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/103/BP_10103205.BP_10103205",
    ID = 10103205
  },
  [10103302] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/103/BP_10103302.BP_10103302",
    ID = 10103302,
    Vars = T.RT_4
  },
  [10103303] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/103/BP_10103303.BP_10103303",
    ID = 10103303
  },
  [10103304] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/103/BP_10103304.BP_10103304",
    ID = 10103304,
    Vars = {TimeLimit = "#1"}
  },
  [10103900] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/103/BP_Rou_10103.BP_Rou_10103",
    ID = 10103900
  },
  [10104101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/104/BP_10104101.BP_10104101",
    ID = 10104101,
    Vars = T.RT_5
  },
  [10104102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/104/BP_10104102.BP_10104102",
    ID = 10104102,
    Vars = T.RT_6
  },
  [10104103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/104/BP_10104103.BP_10104103",
    ID = 10104103,
    Vars = T.RT_6
  },
  [10104104] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/104/BP_10104104.BP_10104104",
    ID = 10104104,
    Vars = {HealRate = "#1"}
  },
  [10104105] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/104/BP_10104105.BP_10104105",
    ID = 10104105
  },
  [10104106] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/104/BP_10104106.BP_10104106",
    ID = 10104106
  },
  [10104201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/104/BP_10104201.BP_10104201",
    ID = 10104201,
    Vars = T.RT_2
  },
  [10104202] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/104/BP_10104202.BP_10104202",
    ID = 10104202,
    Vars = T.RT_5
  },
  [10104203] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/104/BP_10104203.BP_10104203",
    ID = 10104203,
    Vars = T.RT_4
  },
  [10104204] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/104/BP_10104204.BP_10104204",
    ID = 10104204,
    Vars = T.RT_7
  },
  [10104205] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/104/BP_10104205.BP_10104205",
    ID = 10104205
  },
  [10104301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/104/BP_10104301.BP_10104301",
    ID = 10104301,
    Vars = {DamageRate = "#1", MaxLayer = 5}
  },
  [10104302] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/104/BP_10104302.BP_10104302",
    ID = 10104302
  },
  [10104303] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/104/BP_10104303.BP_10104303",
    ID = 10104303
  },
  [10104900] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/104/BP_Rou_10104.BP_Rou_10104",
    ID = 10104900,
    Vars = {HealToDamageRate = 40, ProbabilityLevel2 = 0.4}
  },
  [10105101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/105/BP_10105101.BP_10105101",
    ID = 10105101,
    Vars = T.RT_9
  },
  [10105102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/105/BP_10105102.BP_10105102",
    ID = 10105102,
    Vars = {B105BuffLastTime = 20, B105BuffLayers = 1}
  },
  [10105103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/105/BP_10105103.BP_10105103",
    ID = 10105103,
    Vars = T.RT_9
  },
  [10105106] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/105/BP_10105106.BP_10105106",
    ID = 10105106,
    Vars = {
      B105BuffLastTime = 20,
      B105BuffLayers = 8,
      CD = "#1"
    }
  },
  [10105201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/105/BP_10105201.BP_10105201",
    ID = 10105201,
    Vars = T.RT_1
  },
  [10105204] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/105/BP_10105204.BP_10105204",
    ID = 10105204,
    Vars = T.RT_2
  },
  [10105205] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/105/BP_10105205.BP_10105205",
    ID = 10105205,
    Vars = {
      B105BuffLastTime = 20,
      B105BuffLayers = 1,
      CD = 3,
      CheckLayersNum = 30
    }
  },
  [10105301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/105/BP_10105301.BP_10105301",
    ID = 10105301,
    Vars = {SpPerDodge = "#1"}
  },
  [10105304] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/105/BP_10105304.BP_10105304",
    ID = 10105304,
    Vars = T.RT_7
  },
  [10105900] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/105/BP_Rou_10105.BP_Rou_10105",
    ID = 10105900,
    Vars = {
      B105BuffLastTime = 20,
      B105BuffLayers = 5,
      B105Level2CD = 5,
      SpDamageRate = 0.01
    }
  },
  [10106102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/106/BP_10106102.BP_10106102",
    ID = 10106102,
    Vars = {CD = 2, TriggerProb = "#1"}
  },
  [10106103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/106/BP_10106103.BP_10106103",
    ID = 10106103,
    Vars = T.RT_2
  },
  [10106104] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/106/BP_10106104.BP_10106104",
    ID = 10106104
  },
  [10106105] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/106/BP_10106105.BP_10106105",
    ID = 10106105
  },
  [10106106] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/106/BP_10106106.BP_10106106",
    ID = 10106106
  },
  [10106201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/106/BP_10106201.BP_10106201",
    ID = 10106201,
    Vars = T.RT_1
  },
  [10106202] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/106/BP_10106202.BP_10106202",
    ID = 10106202,
    Vars = T.RT_2
  },
  [10106204] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/106/BP_10106204.BP_10106204",
    ID = 10106204
  },
  [10106205] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/106/BP_10106205.BP_10106205",
    ID = 10106205
  },
  [10106301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/106/BP_10106301.BP_10106301",
    ID = 10106301
  },
  [10106302] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/106/BP_10106302.BP_10106302",
    ID = 10106302
  },
  [10106303] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/106/BP_10106303.BP_10106303",
    ID = 10106303,
    Vars = {CD = "#1", FireTime = 5}
  },
  [10106304] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/106/BP_10106304.BP_10106304",
    ID = 10106304,
    Vars = T.RT_1
  },
  [10106901] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/106/BP_Rou_10106.BP_Rou_10106",
    ID = 10106901
  },
  [10107102] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/107/BP_10107102.BP_10107102",
    ID = 10107102
  },
  [10107103] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/107/BP_10107103.BP_10107103",
    ID = 10107103
  },
  [10107105] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/107/BP_10107105.BP_10107105",
    ID = 10107105,
    Vars = {CD = 20, LastTime = 10}
  },
  [10107106] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/107/BP_10107106.BP_10107106",
    ID = 10107106,
    Vars = {CD = 1}
  },
  [10107201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/107/BP_10107201.BP_10107201",
    ID = 10107201
  },
  [10107202] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/107/BP_10107202.BP_10107202",
    ID = 10107202,
    Vars = {DamageRateMax = "#2", DamageRateMin = "#1"}
  },
  [10107203] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/107/BP_10107203.BP_10107203",
    ID = 10107203
  },
  [10107204] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/107/BP_10107204.BP_10107204",
    ID = 10107204
  },
  [10107205] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/107/BP_10107205.BP_10107205",
    ID = 10107205,
    Vars = T.RT_3
  },
  [10107301] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/107/BP_10107301.BP_10107301",
    ID = 10107301,
    Vars = {HpPercentOnce = 0.2, LastTime = 5}
  },
  [10107302] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/107/BP_10107302.BP_10107302",
    ID = 10107302,
    Vars = {
      CD = 30,
      LastTime = 15,
      Ratio = "#1"
    }
  },
  [10107303] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/107/BP_10107303.BP_10107303",
    ID = 10107303,
    Vars = {RateMax = "#2", RateMin = "#1"}
  },
  [10107304] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/107/BP_10107304.BP_10107304",
    ID = 10107304
  },
  [10107901] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Blessing/107/BP_Rou_10107.BP_Rou_10107",
    ID = 10107901
  },
  [20101001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20101001.BP_20101001",
    ID = 20101001,
    Vars = T.RT_15
  },
  [20102001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20102001.BP_20102001",
    ID = 20102001,
    Vars = T.RT_16
  },
  [20104001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20104001.BP_20104001",
    ID = 20104001
  },
  [20105001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20105001.BP_20105001",
    ID = 20105001
  },
  [20108001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20108001.BP_20108001",
    ID = 20108001,
    Vars = T.RT_17
  },
  [20109001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20109001.BP_20109001",
    ID = 20109001,
    Vars = T.RT_17
  },
  [20110001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20110001.BP_20110001",
    ID = 20110001,
    Vars = T.RT_17
  },
  [20111001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20111001.BP_20111001",
    ID = 20111001,
    Vars = T.RT_17
  },
  [20112001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20112001.BP_20112001",
    ID = 20112001,
    Vars = T.RT_17
  },
  [20113001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20113001.BP_20113001",
    ID = 20113001,
    Vars = T.RT_17
  },
  [20114001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20114001.BP_20114001",
    ID = 20114001,
    Vars = T.RT_18
  },
  [20115001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20115001.BP_20115001",
    ID = 20115001,
    Vars = {
      Decreased = 0.1,
      Rate = 0.5,
      RateMin = 0.1
    }
  },
  [20116001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20116001.BP_20116001",
    ID = 20116001
  },
  [20117001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20117001.BP_20117001",
    ID = 20117001,
    Vars = {DamageRate = 0.1, Token = 100}
  },
  [20118001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20118001.BP_20118001",
    ID = 20118001,
    Vars = T.RT_19
  },
  [20119001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20119001.BP_20119001",
    ID = 20119001
  },
  [20120001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20120001.BP_20120001",
    ID = 20120001,
    Vars = T.RT_20
  },
  [20121001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20121001.BP_20121001",
    ID = 20121001,
    Vars = {TriggerDamage = 500}
  },
  [20130001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20130001.BP_20130001",
    ID = 20130001,
    Vars = T.RT_21
  },
  [20131001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20131001.BP_20131001",
    ID = 20131001,
    Vars = T.RT_21
  },
  [20132001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20132001.BP_20132001",
    ID = 20132001,
    Vars = T.RT_21
  },
  [20133001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20133001.BP_20133001",
    ID = 20133001,
    Vars = T.RT_21
  },
  [20134001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20134001.BP_20134001",
    ID = 20134001,
    Vars = T.RT_22
  },
  [20135001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20135001.BP_20135001",
    ID = 20135001,
    Vars = T.RT_21
  },
  [20151001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20151001.BP_20151001",
    ID = 20151001
  },
  [20152001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20152001.BP_20152001",
    ID = 20152001,
    Vars = T.RT_23
  },
  [20153001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20153001.BP_20153001",
    ID = 20153001,
    Vars = T.RT_23
  },
  [20154001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20154001.BP_20154001",
    ID = 20154001,
    Vars = T.RT_24
  },
  [20156001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20156001.BP_20156001",
    ID = 20156001,
    Vars = T.RT_25
  },
  [20157001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20157001.BP_20157001",
    ID = 20157001,
    Vars = T.RT_26
  },
  [20161001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20161001.BP_20161001",
    ID = 20161001,
    Vars = {
      DamageRate = 0.1,
      DamageRateDown = 0.2,
      Token = 100
    }
  },
  [20171001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20171001.BP_20171001",
    ID = 20171001,
    Vars = T.RT_27
  },
  [20172001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20172001.BP_20172001",
    ID = 20172001,
    Vars = T.RT_28
  },
  [20181001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20181001.BP_20181001",
    ID = 20181001,
    Vars = T.RT_29
  },
  [20182001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20182001.BP_20182001",
    ID = 20182001,
    Vars = T.RT_29
  },
  [20183001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20183001.BP_20183001",
    ID = 20183001,
    Vars = T.RT_29
  },
  [20184001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_20184001.BP_20184001",
    ID = 20184001,
    Vars = T.RT_29
  },
  [20191001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_Char_20108001.BP_Char_20108001",
    ID = 20191001
  },
  [20192001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_Char_20105001.BP_Char_20105001",
    ID = 20192001,
    Vars = T.RT_30
  },
  [20193001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_Char_20104001.BP_Char_20104001",
    ID = 20193001,
    Vars = T.RT_30
  },
  [20194001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougeLike/Treasure/BP_Char_20102001.BP_Char_20102001",
    ID = 20194001
  },
  [21101031] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21101031.BP_21101031",
    ID = 21101031,
    Vars = T.RT_33
  },
  [21101041] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21101041.BP_21101041",
    ID = 21101041,
    Vars = T.RT_33
  },
  [21101061] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21101061.BP_21101061",
    ID = 21101061,
    Vars = T.RT_15
  },
  [21101071] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21101071.BP_21101071",
    ID = 21101071,
    Vars = T.RT_20
  },
  [21101101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21101101.BP_21101101",
    ID = 21101101,
    Vars = T.RT_18
  },
  [21101111] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21101111.BP_21101111",
    ID = 21101111,
    Vars = {CD = 8, LastTime = 5}
  },
  [21101121] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21101121.BP_21101121",
    ID = 21101121,
    Vars = T.RT_19
  },
  [21101131] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21101131.BP_21101131",
    ID = 21101131,
    Vars = T.RT_3
  },
  [21102021] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21102021.BP_21102021",
    ID = 21102021,
    Vars = T.RT_16
  },
  [21102031] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21102031.BP_21102031",
    ID = 21102031,
    Vars = {
      CD = 10,
      DamageRate = 0.1,
      LayerLimit = 50
    }
  },
  [21102041] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21102041.BP_21102041",
    ID = 21102041,
    Vars = {CD = 15}
  },
  [21102061] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21102061.BP_21102061",
    ID = 21102061,
    Vars = {
      CrdDownWeight = 25,
      CrdUpProWeight = 5,
      CrdUpWeight = 70
    }
  },
  [21102081] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21102081.BP_21102081",
    ID = 21102081,
    Vars = {
      CD = 5,
      HpPercent = 0.5,
      SpPercent = 0.5
    }
  },
  [21102091] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21102091.BP_21102091",
    ID = 21102091,
    Vars = T.RT_3
  },
  [21102101] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21102101.BP_21102101",
    ID = 21102101,
    Vars = {
      CD = 5,
      CountInPassive = 10,
      DamageRate = 1
    }
  },
  [21102111] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21102111.BP_21102111",
    ID = 21102111,
    Vars = {DamageRate = 0.5}
  },
  [21102121] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21102121.BP_21102121",
    ID = 21102121,
    Vars = T.RT_34
  },
  [21102131] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21102131.BP_21102131",
    ID = 21102131,
    Vars = {CD = 10, HpPercent = 0.3}
  },
  [21102141] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21102141.BP_21102141",
    ID = 21102141,
    Vars = {DamageRate = 1, Dis = 800}
  },
  [21102181] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21102181.BP_21102181",
    ID = 21102181,
    Vars = T.RT_6
  },
  [21102191] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21102191.BP_21102191",
    ID = 21102191,
    Vars = {StrongValueLimit = 0.2}
  },
  [21102201] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21102201.BP_21102201",
    ID = 21102201,
    Vars = {LastTime = 10, TriggerProb = 0.1}
  },
  [21103011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21103011.BP_21103011",
    ID = 21103011
  },
  [21103021] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21103021.BP_21103021",
    ID = 21103021,
    Vars = T.RT_34
  },
  [21103041] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21103041.BP_21103041",
    ID = 21103041,
    Vars = {TriggerDamage = 5000}
  },
  [21103051] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21103051.BP_21103051",
    ID = 21103051,
    Vars = {DamageRate = 2, LastTime = 20}
  },
  [21103061] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21103061.BP_21103061",
    ID = 21103061,
    Vars = T.RT_6
  },
  [21103071] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21103071.BP_21103071",
    ID = 21103071,
    Vars = {DamageRateHero = 1, DamageRateSuperHero = 2}
  },
  [21171011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21171011.BP_21171011",
    ID = 21171011,
    Vars = T.RT_22
  },
  [21172011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21172011.BP_21172011",
    ID = 21172011,
    Vars = {CD = 3, DamageRate = 2}
  },
  [21181011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21181011.BP_21181011",
    ID = 21181011,
    Vars = {LastTime = 20}
  },
  [21182011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21182011.BP_21182011",
    ID = 21182011,
    Vars = {EnmityValueLimit = 0.2, LastTime = 20}
  },
  [21183011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21183011.BP_21183011",
    ID = 21183011,
    Vars = {SkillDefenseRate = 0.3}
  },
  [21191011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21191011.BP_21191011",
    ID = 21191011,
    Vars = T.RT_27
  },
  [21192011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21192011.BP_21192011",
    ID = 21192011,
    Vars = T.RT_28
  },
  [21201011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21201011.BP_21201011",
    ID = 21201011,
    Vars = T.RT_35
  },
  [21201021] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21201021.BP_21201021",
    ID = 21201021,
    Vars = T.RT_35
  },
  [21202011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21202011.BP_21202011",
    ID = 21202011,
    Vars = T.RT_35
  },
  [21221011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21221011.BP_21221011",
    ID = 21221011,
    Vars = T.RT_29
  },
  [21221021] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21221021.BP_21221021",
    ID = 21221021,
    Vars = T.RT_29
  },
  [21221031] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21221031.BP_21221031",
    ID = 21221031,
    Vars = T.RT_29
  },
  [21221041] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21221041.BP_21221041",
    ID = 21221041,
    Vars = T.RT_29
  },
  [21231011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21231011.BP_21231011",
    ID = 21231011
  },
  [21232011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21232011.BP_21232011",
    ID = 21232011,
    Vars = T.RT_23
  },
  [21232021] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21232021.BP_21232021",
    ID = 21232021,
    Vars = T.RT_23
  },
  [21233011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21233011.BP_21233011",
    ID = 21233011,
    Vars = T.RT_24
  },
  [21241011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21241011.BP_21241011",
    ID = 21241011,
    Vars = T.RT_25
  },
  [21242011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21242011.BP_21242011",
    ID = 21242011,
    Vars = T.RT_26
  },
  [21253011] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21253011.BP_21253011",
    ID = 21253011,
    Vars = T.RT_21
  },
  [21253021] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21253021.BP_21253021",
    ID = 21253021,
    Vars = T.RT_21
  },
  [21253031] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21253031.BP_21253031",
    ID = 21253031,
    Vars = T.RT_21
  },
  [21253041] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21253041.BP_21253041",
    ID = 21253041,
    Vars = T.RT_21
  },
  [21253051] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21253051.BP_21253051",
    ID = 21253051,
    Vars = T.RT_22
  },
  [21253061] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/RougePro/Treasure/BP_21253061.BP_21253061",
    ID = 21253061,
    Vars = T.RT_21
  },
  [40101000] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mechanism/BP_Mechanism_ExcuteSkillEffects_Rouge.BP_Mechanism_ExcuteSkillEffects_Rouge",
    ID = 40101000
  },
  [40101001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mechanism/BP_Mechanism_RapidFire_Rouge.BP_Mechanism_RapidFire_Rouge",
    ID = 40101001,
    Vars = {ShootInterval = 0.15, SkillNodes = 4010100}
  },
  [40102000] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mechanism/BP_Mechanism_ExcuteSkillEffects_Activity01.BP_Mechanism_ExcuteSkillEffects_Activity01",
    ID = 40102000
  },
  [40102001] = {
    BPPath = "/Game/BluePrints/Combat/PassiveEffect/DesignerBP/Mechanism/BP_Mechanism_RapidFire_Activity01.BP_Mechanism_RapidFire_Activity01",
    ID = 40102001,
    Vars = {ShootInterval = 0.15, SkillNodes = 4010200}
  }
})
