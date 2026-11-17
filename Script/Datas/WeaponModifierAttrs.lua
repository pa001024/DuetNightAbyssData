local T = {}
T.RT_1 = {
  "AttackRange_Bullet"
}
T.RT_2 = {
  "AttackRange_Normal"
}
T.RT_3 = {
  "AttackSpeed_FallAttack"
}
T.RT_4 = {
  "AttackSpeed_HeavyAttack"
}
T.RT_5 = {
  "AttackSpeed_Normal",
  "AttackSpeed_Reload",
  "AttackSpeed_FallAttack",
  "AttackSpeed_HeavyAttack",
  "AttackSpeed_SlideAttack"
}
T.RT_6 = {
  "AttackSpeed_Normal"
}
T.RT_7 = {
  "AttackSpeed_Reload"
}
T.RT_8 = {
  "AttackSpeed_SlideAttack"
}
T.RT_9 = {
  "HyperTriggerConvertRate"
}
T.RT_10 = {"MultiShoot"}
T.RT_11 = {"RayLength"}
T.RT_12 = {
  "TriggerProbability"
}
T.RT_13 = {"ATK"}
T.RT_14 = {"CRD"}
T.RT_15 = {"CRI"}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("WeaponModifierAttrs", {
  AttackRangeModifierRate_Bullet = {
    AttrNames = T.RT_1,
    RateAttr = "AttackRangeModifierRate_Bullet",
    ValueAttr = "AttackRangeModifierValue_Bullet",
    WeaponModifierAttr = "AttackRangeModifierRate_Bullet"
  },
  AttackRangeModifierRate_Normal = {
    AttrNames = T.RT_2,
    RateAttr = "AttackRangeModifierRate_Normal",
    ValueAttr = "AttackRangeModifierValue_Normal",
    WeaponModifierAttr = "AttackRangeModifierRate_Normal"
  },
  AttackRangeModifierRate_Ultra = {
    AttrNames = T.RT_2,
    RateAttr = "AttackRangeModifierRate_Ultra",
    ValueAttr = "AttackRangeModifierValue_Ultra",
    WeaponModifierAttr = "AttackRangeModifierRate_Ultra",
    WeaponTag = "Ultra"
  },
  AttackRangeModifierValue_Bullet = {
    AttrNames = T.RT_1,
    RateAttr = "AttackRangeModifierRate_Bullet",
    ValueAttr = "AttackRangeModifierValue_Bullet",
    WeaponModifierAttr = "AttackRangeModifierValue_Bullet"
  },
  AttackRangeModifierValue_Normal = {
    AttrNames = T.RT_2,
    RateAttr = "AttackRangeModifierRate_Normal",
    ValueAttr = "AttackRangeModifierValue_Normal",
    WeaponModifierAttr = "AttackRangeModifierValue_Normal"
  },
  AttackRangeModifierValue_Ultra = {
    AttrNames = T.RT_2,
    RateAttr = "AttackRangeModifierRate_Ultra",
    ValueAttr = "AttackRangeModifierValue_Ultra",
    WeaponModifierAttr = "AttackRangeModifierValue_Ultra",
    WeaponTag = "Ultra"
  },
  AttackSpeedModifierRate_FallAttack = {
    AttrNames = T.RT_3,
    RateAttr = "AttackSpeedModifierRate_FallAttack",
    ValueAttr = "AttackSpeedModifierValue_FallAttack",
    WeaponModifierAttr = "AttackSpeedModifierRate_FallAttack"
  },
  AttackSpeedModifierRate_HeavyAttack = {
    AttrNames = T.RT_4,
    RateAttr = "AttackSpeedModifierRate_HeavyAttack",
    ValueAttr = "AttackSpeedModifierValue_HeavyAttack",
    WeaponModifierAttr = "AttackSpeedModifierRate_HeavyAttack"
  },
  AttackSpeedModifierRate_Melee = {
    AttrNames = T.RT_5,
    RateAttr = "AttackSpeedModifierRate_Melee",
    ValueAttr = "AttackSpeedModifierValue_Melee",
    WeaponModifierAttr = "AttackSpeedModifierRate_Melee",
    WeaponTag = "Melee"
  },
  AttackSpeedModifierRate_Normal = {
    AttrNames = T.RT_6,
    RateAttr = "AttackSpeedModifierRate_Normal",
    ValueAttr = "AttackSpeedModifierValue_Normal",
    WeaponModifierAttr = "AttackSpeedModifierRate_Normal"
  },
  AttackSpeedModifierRate_Ranged = {
    AttrNames = T.RT_5,
    RateAttr = "AttackSpeedModifierRate_Ranged",
    ValueAttr = "AttackSpeedModifierValue_Ranged",
    WeaponModifierAttr = "AttackSpeedModifierRate_Ranged",
    WeaponTag = "Ranged"
  },
  AttackSpeedModifierRate_Reload = {
    AttrNames = T.RT_7,
    RateAttr = "AttackSpeedModifierRate_Reload",
    ValueAttr = "AttackSpeedModifierValue_Reload",
    WeaponModifierAttr = "AttackSpeedModifierRate_Reload"
  },
  AttackSpeedModifierRate_SlideAttack = {
    AttrNames = T.RT_8,
    RateAttr = "AttackSpeedModifierRate_SlideAttack",
    ValueAttr = "AttackSpeedModifierValue_SlideAttack",
    WeaponModifierAttr = "AttackSpeedModifierRate_SlideAttack"
  },
  AttackSpeedModifierRate_Ultra = {
    AttrNames = T.RT_5,
    RateAttr = "AttackSpeedModifierRate_Ultra",
    ValueAttr = "AttackSpeedModifierValue_Ultra",
    WeaponModifierAttr = "AttackSpeedModifierRate_Ultra",
    WeaponTag = "Ultra"
  },
  AttackSpeedModifierValue_FallAttack = {
    AttrNames = T.RT_3,
    RateAttr = "AttackSpeedModifierRate_FallAttack",
    ValueAttr = "AttackSpeedModifierValue_FallAttack",
    WeaponModifierAttr = "AttackSpeedModifierValue_FallAttack"
  },
  AttackSpeedModifierValue_HeavyAttack = {
    AttrNames = T.RT_4,
    RateAttr = "AttackSpeedModifierRate_HeavyAttack",
    ValueAttr = "AttackSpeedModifierValue_HeavyAttack",
    WeaponModifierAttr = "AttackSpeedModifierValue_HeavyAttack"
  },
  AttackSpeedModifierValue_Melee = {
    AttrNames = T.RT_5,
    RateAttr = "AttackSpeedModifierRate_Melee",
    ValueAttr = "AttackSpeedModifierValue_Melee",
    WeaponModifierAttr = "AttackSpeedModifierValue_Melee",
    WeaponTag = "Melee"
  },
  AttackSpeedModifierValue_Normal = {
    AttrNames = T.RT_6,
    RateAttr = "AttackSpeedModifierRate_Normal",
    ValueAttr = "AttackSpeedModifierValue_Normal",
    WeaponModifierAttr = "AttackSpeedModifierValue_Normal"
  },
  AttackSpeedModifierValue_Ranged = {
    AttrNames = T.RT_5,
    RateAttr = "AttackSpeedModifierRate_Ranged",
    ValueAttr = "AttackSpeedModifierValue_Ranged",
    WeaponModifierAttr = "AttackSpeedModifierValue_Ranged",
    WeaponTag = "Ranged"
  },
  AttackSpeedModifierValue_Reload = {
    AttrNames = T.RT_7,
    RateAttr = "AttackSpeedModifierRate_Reload",
    ValueAttr = "AttackSpeedModifierValue_Reload",
    WeaponModifierAttr = "AttackSpeedModifierValue_Reload"
  },
  AttackSpeedModifierValue_SlideAttack = {
    AttrNames = T.RT_8,
    RateAttr = "AttackSpeedModifierRate_SlideAttack",
    ValueAttr = "AttackSpeedModifierValue_SlideAttack",
    WeaponModifierAttr = "AttackSpeedModifierValue_SlideAttack"
  },
  AttackSpeedModifierValue_Ultra = {
    AttrNames = T.RT_5,
    RateAttr = "AttackSpeedModifierRate_Ultra",
    ValueAttr = "AttackSpeedModifierValue_Ultra",
    WeaponModifierAttr = "AttackSpeedModifierValue_Ultra",
    WeaponTag = "Ultra"
  },
  HyperTriggerModifierRate_Ultra = {
    AttrNames = T.RT_9,
    RateAttr = "HyperTriggerModifierRate_Ultra",
    ValueAttr = "HyperTriggerModifierValue_Ultra",
    WeaponModifierAttr = "HyperTriggerModifierRate_Ultra",
    WeaponTag = "Ultra"
  },
  HyperTriggerModifierValue_Ultra = {
    AttrNames = T.RT_9,
    RateAttr = "HyperTriggerModifierRate_Ultra",
    ValueAttr = "HyperTriggerModifierValue_Ultra",
    WeaponModifierAttr = "HyperTriggerModifierValue_Ultra",
    WeaponTag = "Ultra"
  },
  MultiShootModifierRate_Melee = {
    AttrNames = T.RT_10,
    RateAttr = "MultiShootModifierRate_Melee",
    ValueAttr = "MultiShootModifierValue_Melee",
    WeaponModifierAttr = "MultiShootModifierRate_Melee",
    WeaponTag = "Melee"
  },
  MultiShootModifierRate_Normal = {
    AttrNames = T.RT_10,
    RateAttr = "MultiShootModifierRate_Normal",
    ValueAttr = "MultiShootModifierValue_Normal",
    WeaponModifierAttr = "MultiShootModifierRate_Normal"
  },
  MultiShootModifierRate_Ranged = {
    AttrNames = T.RT_10,
    RateAttr = "MultiShootModifierRate_Ranged",
    ValueAttr = "MultiShootModifierValue_Ranged",
    WeaponModifierAttr = "MultiShootModifierRate_Ranged",
    WeaponTag = "Ranged"
  },
  MultiShootModifierValue_Melee = {
    AttrNames = T.RT_10,
    RateAttr = "MultiShootModifierRate_Melee",
    ValueAttr = "MultiShootModifierValue_Melee",
    WeaponModifierAttr = "MultiShootModifierValue_Melee",
    WeaponTag = "Melee"
  },
  MultiShootModifierValue_Normal = {
    AttrNames = T.RT_10,
    RateAttr = "MultiShootModifierRate_Normal",
    ValueAttr = "MultiShootModifierValue_Normal",
    WeaponModifierAttr = "MultiShootModifierValue_Normal"
  },
  MultiShootModifierValue_Ranged = {
    AttrNames = T.RT_10,
    RateAttr = "MultiShootModifierRate_Ranged",
    ValueAttr = "MultiShootModifierValue_Ranged",
    WeaponModifierAttr = "MultiShootModifierValue_Ranged",
    WeaponTag = "Ranged"
  },
  RayLengthModifierRate_CRanged = {
    AttrNames = T.RT_11,
    RateAttr = "RayLengthModifierRate_CRanged",
    ValueAttr = "RayLengthModifierValue_CRanged",
    WeaponModifierAttr = "RayLengthModifierRate_CRanged",
    WeaponTag = "CRanged"
  },
  RayLengthModifierValue_CRanged = {
    AttrNames = T.RT_11,
    RateAttr = "RayLengthModifierRate_CRanged",
    ValueAttr = "RayLengthModifierValue_CRanged",
    WeaponModifierAttr = "RayLengthModifierValue_CRanged",
    WeaponTag = "CRanged"
  },
  TriggerProbModifierRate_CMelee = {
    AttrNames = T.RT_12,
    RateAttr = "TriggerProbModifierRate_CMelee",
    ValueAttr = "TriggerProbModifierValue_CMelee",
    WeaponModifierAttr = "TriggerProbModifierRate_CMelee",
    WeaponTag = "CMelee"
  },
  TriggerProbModifierRate_CRanged = {
    AttrNames = T.RT_12,
    RateAttr = "TriggerProbModifierRate_CRanged",
    ValueAttr = "TriggerProbModifierValue_CRanged",
    WeaponModifierAttr = "TriggerProbModifierRate_CRanged",
    WeaponTag = "CRanged"
  },
  TriggerProbModifierRate_Melee = {
    AttrNames = T.RT_12,
    RateAttr = "TriggerProbModifierRate_Melee",
    ValueAttr = "TriggerProbModifierValue_Melee",
    WeaponModifierAttr = "TriggerProbModifierRate_Melee",
    WeaponTag = "Melee"
  },
  TriggerProbModifierRate_Normal = {
    AttrNames = T.RT_12,
    RateAttr = "TriggerProbModifierRate_Normal",
    ValueAttr = "TriggerProbModifierValue_Normal",
    WeaponModifierAttr = "TriggerProbModifierRate_Normal"
  },
  TriggerProbModifierRate_Ranged = {
    AttrNames = T.RT_12,
    RateAttr = "TriggerProbModifierRate_Ranged",
    ValueAttr = "TriggerProbModifierValue_Ranged",
    WeaponModifierAttr = "TriggerProbModifierRate_Ranged",
    WeaponTag = "Ranged"
  },
  TriggerProbModifierRate_UMelee = {
    AttrNames = T.RT_12,
    RateAttr = "TriggerProbModifierRate_UMelee",
    ValueAttr = "TriggerProbModifierValue_UMelee",
    WeaponModifierAttr = "TriggerProbModifierRate_UMelee",
    WeaponTag = "UMelee"
  },
  TriggerProbModifierRate_URanged = {
    AttrNames = T.RT_12,
    RateAttr = "TriggerProbModifierRate_URanged",
    ValueAttr = "TriggerProbModifierValue_URanged",
    WeaponModifierAttr = "TriggerProbModifierRate_URanged",
    WeaponTag = "URanged"
  },
  TriggerProbModifierRate_Ultra = {
    AttrNames = T.RT_12,
    RateAttr = "TriggerProbModifierRate_Ultra",
    ValueAttr = "TriggerProbModifierValue_Ultra",
    WeaponModifierAttr = "TriggerProbModifierRate_Ultra",
    WeaponTag = "Ultra"
  },
  TriggerProbModifierValue_CMelee = {
    AttrNames = T.RT_12,
    RateAttr = "TriggerProbModifierRate_CMelee",
    ValueAttr = "TriggerProbModifierValue_CMelee",
    WeaponModifierAttr = "TriggerProbModifierValue_CMelee",
    WeaponTag = "CMelee"
  },
  TriggerProbModifierValue_CRanged = {
    AttrNames = T.RT_12,
    RateAttr = "TriggerProbModifierRate_CRanged",
    ValueAttr = "TriggerProbModifierValue_CRanged",
    WeaponModifierAttr = "TriggerProbModifierValue_CRanged",
    WeaponTag = "CRanged"
  },
  TriggerProbModifierValue_Melee = {
    AttrNames = T.RT_12,
    RateAttr = "TriggerProbModifierRate_Melee",
    ValueAttr = "TriggerProbModifierValue_Melee",
    WeaponModifierAttr = "TriggerProbModifierValue_Melee",
    WeaponTag = "Melee"
  },
  TriggerProbModifierValue_Normal = {
    AttrNames = T.RT_12,
    RateAttr = "TriggerProbModifierRate_Normal",
    ValueAttr = "TriggerProbModifierValue_Normal",
    WeaponModifierAttr = "TriggerProbModifierValue_Normal"
  },
  TriggerProbModifierValue_Ranged = {
    AttrNames = T.RT_12,
    RateAttr = "TriggerProbModifierRate_Ranged",
    ValueAttr = "TriggerProbModifierValue_Ranged",
    WeaponModifierAttr = "TriggerProbModifierValue_Ranged",
    WeaponTag = "Ranged"
  },
  TriggerProbModifierValue_UMelee = {
    AttrNames = T.RT_12,
    RateAttr = "TriggerProbModifierRate_UMelee",
    ValueAttr = "TriggerProbModifierValue_UMelee",
    WeaponModifierAttr = "TriggerProbModifierValue_UMelee",
    WeaponTag = "UMelee"
  },
  TriggerProbModifierValue_URanged = {
    AttrNames = T.RT_12,
    RateAttr = "TriggerProbModifierRate_URanged",
    ValueAttr = "TriggerProbModifierValue_URanged",
    WeaponModifierAttr = "TriggerProbModifierValue_URanged",
    WeaponTag = "URanged"
  },
  TriggerProbModifierValue_Ultra = {
    AttrNames = T.RT_12,
    RateAttr = "TriggerProbModifierRate_Ultra",
    ValueAttr = "TriggerProbModifierValue_Ultra",
    WeaponModifierAttr = "TriggerProbModifierValue_Ultra",
    WeaponTag = "Ultra"
  },
  WeaponATKModifierRate = {
    AttrNames = T.RT_13,
    RateAttr = "WeaponATKModifierRate",
    ValueAttr = "WeaponATKModifierValue",
    WeaponModifierAttr = "WeaponATKModifierRate"
  },
  WeaponATKModifierRate_CMelee = {
    AttrNames = T.RT_13,
    RateAttr = "WeaponATKModifierRate_CMelee",
    ValueAttr = "WeaponATKModifierValue_CMelee",
    WeaponModifierAttr = "WeaponATKModifierRate_CMelee",
    WeaponTag = "CMelee"
  },
  WeaponATKModifierRate_CRanged = {
    AttrNames = T.RT_13,
    RateAttr = "WeaponATKModifierRate_CRanged",
    ValueAttr = "WeaponATKModifierValue_CRanged",
    WeaponModifierAttr = "WeaponATKModifierRate_CRanged",
    WeaponTag = "CRanged"
  },
  WeaponATKModifierRate_UMelee = {
    AttrNames = T.RT_13,
    RateAttr = "WeaponATKModifierRate_UMelee",
    ValueAttr = "WeaponATKModifierValue_UMelee",
    WeaponModifierAttr = "WeaponATKModifierRate_UMelee",
    WeaponTag = "UMelee"
  },
  WeaponATKModifierRate_URanged = {
    AttrNames = T.RT_13,
    RateAttr = "WeaponATKModifierRate_URanged",
    ValueAttr = "WeaponATKModifierValue_URanged",
    WeaponModifierAttr = "WeaponATKModifierRate_URanged",
    WeaponTag = "URanged"
  },
  WeaponATKModifierValue_CMelee = {
    AttrNames = T.RT_13,
    RateAttr = "WeaponATKModifierRate_CMelee",
    ValueAttr = "WeaponATKModifierValue_CMelee",
    WeaponModifierAttr = "WeaponATKModifierValue_CMelee",
    WeaponTag = "CMelee"
  },
  WeaponATKModifierValue_CRanged = {
    AttrNames = T.RT_13,
    RateAttr = "WeaponATKModifierRate_CRanged",
    ValueAttr = "WeaponATKModifierValue_CRanged",
    WeaponModifierAttr = "WeaponATKModifierValue_CRanged",
    WeaponTag = "CRanged"
  },
  WeaponATKModifierValue_UMelee = {
    AttrNames = T.RT_13,
    RateAttr = "WeaponATKModifierRate_UMelee",
    ValueAttr = "WeaponATKModifierValue_UMelee",
    WeaponModifierAttr = "WeaponATKModifierValue_UMelee",
    WeaponTag = "UMelee"
  },
  WeaponATKModifierValue_URanged = {
    AttrNames = T.RT_13,
    RateAttr = "WeaponATKModifierRate_URanged",
    ValueAttr = "WeaponATKModifierValue_URanged",
    WeaponModifierAttr = "WeaponATKModifierValue_URanged",
    WeaponTag = "URanged"
  },
  WeaponCRDModifierRate_CMelee = {
    AttrNames = T.RT_14,
    RateAttr = "WeaponCRDModifierRate_CMelee",
    ValueAttr = "WeaponCRDModifierValue_CMelee",
    WeaponModifierAttr = "WeaponCRDModifierRate_CMelee",
    WeaponTag = "CMelee"
  },
  WeaponCRDModifierRate_CRanged = {
    AttrNames = T.RT_14,
    RateAttr = "WeaponCRDModifierRate_CRanged",
    ValueAttr = "WeaponCRDModifierValue_CRanged",
    WeaponModifierAttr = "WeaponCRDModifierRate_CRanged",
    WeaponTag = "CRanged"
  },
  WeaponCRDModifierRate_Melee = {
    AttrNames = T.RT_14,
    RateAttr = "WeaponCRDModifierRate_Melee",
    ValueAttr = "WeaponCRDModifierValue_Melee",
    WeaponModifierAttr = "WeaponCRDModifierRate_Melee",
    WeaponTag = "Melee"
  },
  WeaponCRDModifierRate_Normal = {
    AttrNames = T.RT_14,
    RateAttr = "WeaponCRDModifierRate_Normal",
    ValueAttr = "WeaponCRDModifierValue_Normal",
    WeaponModifierAttr = "WeaponCRDModifierRate_Normal"
  },
  WeaponCRDModifierRate_Ranged = {
    AttrNames = T.RT_14,
    RateAttr = "WeaponCRDModifierRate_Ranged",
    ValueAttr = "WeaponCRDModifierValue_Ranged",
    WeaponModifierAttr = "WeaponCRDModifierRate_Ranged",
    WeaponTag = "Ranged"
  },
  WeaponCRDModifierRate_UMelee = {
    AttrNames = T.RT_14,
    RateAttr = "WeaponCRDModifierRate_UMelee",
    ValueAttr = "WeaponCRDModifierValue_UMelee",
    WeaponModifierAttr = "WeaponCRDModifierRate_UMelee",
    WeaponTag = "UMelee"
  },
  WeaponCRDModifierRate_URanged = {
    AttrNames = T.RT_14,
    RateAttr = "WeaponCRDModifierRate_URanged",
    ValueAttr = "WeaponCRDModifierValue_URanged",
    WeaponModifierAttr = "WeaponCRDModifierRate_URanged",
    WeaponTag = "URanged"
  },
  WeaponCRDModifierRate_Ultra = {
    AttrNames = T.RT_14,
    RateAttr = "WeaponCRDModifierRate_Ultra",
    ValueAttr = "WeaponCRDModifierValue_Ultra",
    WeaponModifierAttr = "WeaponCRDModifierRate_Ultra",
    WeaponTag = "Ultra"
  },
  WeaponCRDModifierValue_CMelee = {
    AttrNames = T.RT_14,
    RateAttr = "WeaponCRDModifierRate_CMelee",
    ValueAttr = "WeaponCRDModifierValue_CMelee",
    WeaponModifierAttr = "WeaponCRDModifierValue_CMelee",
    WeaponTag = "CMelee"
  },
  WeaponCRDModifierValue_CRanged = {
    AttrNames = T.RT_14,
    RateAttr = "WeaponCRDModifierRate_CRanged",
    ValueAttr = "WeaponCRDModifierValue_CRanged",
    WeaponModifierAttr = "WeaponCRDModifierValue_CRanged",
    WeaponTag = "CRanged"
  },
  WeaponCRDModifierValue_Melee = {
    AttrNames = T.RT_14,
    RateAttr = "WeaponCRDModifierRate_Melee",
    ValueAttr = "WeaponCRDModifierValue_Melee",
    WeaponModifierAttr = "WeaponCRDModifierValue_Melee",
    WeaponTag = "Melee"
  },
  WeaponCRDModifierValue_Normal = {
    AttrNames = T.RT_14,
    RateAttr = "WeaponCRDModifierRate_Normal",
    ValueAttr = "WeaponCRDModifierValue_Normal",
    WeaponModifierAttr = "WeaponCRDModifierValue_Normal"
  },
  WeaponCRDModifierValue_Ranged = {
    AttrNames = T.RT_14,
    RateAttr = "WeaponCRDModifierRate_Ranged",
    ValueAttr = "WeaponCRDModifierValue_Ranged",
    WeaponModifierAttr = "WeaponCRDModifierValue_Ranged",
    WeaponTag = "Ranged"
  },
  WeaponCRDModifierValue_UMelee = {
    AttrNames = T.RT_14,
    RateAttr = "WeaponCRDModifierRate_UMelee",
    ValueAttr = "WeaponCRDModifierValue_UMelee",
    WeaponModifierAttr = "WeaponCRDModifierValue_UMelee",
    WeaponTag = "UMelee"
  },
  WeaponCRDModifierValue_URanged = {
    AttrNames = T.RT_14,
    RateAttr = "WeaponCRDModifierRate_URanged",
    ValueAttr = "WeaponCRDModifierValue_URanged",
    WeaponModifierAttr = "WeaponCRDModifierValue_URanged",
    WeaponTag = "URanged"
  },
  WeaponCRDModifierValue_Ultra = {
    AttrNames = T.RT_14,
    RateAttr = "WeaponCRDModifierRate_Ultra",
    ValueAttr = "WeaponCRDModifierValue_Ultra",
    WeaponModifierAttr = "WeaponCRDModifierValue_Ultra",
    WeaponTag = "Ultra"
  },
  WeaponCRIModifierRate_CMelee = {
    AttrNames = T.RT_15,
    RateAttr = "WeaponCRIModifierRate_CMelee",
    ValueAttr = "WeaponCRIModifierValue_CMelee",
    WeaponModifierAttr = "WeaponCRIModifierRate_CMelee",
    WeaponTag = "CMelee"
  },
  WeaponCRIModifierRate_CRanged = {
    AttrNames = T.RT_15,
    RateAttr = "WeaponCRIModifierRate_CRanged",
    ValueAttr = "WeaponCRIModifierValue_CRanged",
    WeaponModifierAttr = "WeaponCRIModifierRate_CRanged",
    WeaponTag = "CRanged"
  },
  WeaponCRIModifierRate_Melee = {
    AttrNames = T.RT_15,
    RateAttr = "WeaponCRIModifierRate_Melee",
    ValueAttr = "WeaponCRIModifierValue_Melee",
    WeaponModifierAttr = "WeaponCRIModifierRate_Melee",
    WeaponTag = "Melee"
  },
  WeaponCRIModifierRate_Normal = {
    AttrNames = T.RT_15,
    RateAttr = "WeaponCRIModifierRate_Normal",
    ValueAttr = "WeaponCRIModifierValue_Normal",
    WeaponModifierAttr = "WeaponCRIModifierRate_Normal"
  },
  WeaponCRIModifierRate_Ranged = {
    AttrNames = T.RT_15,
    RateAttr = "WeaponCRIModifierRate_Ranged",
    ValueAttr = "WeaponCRIModifierValue_Ranged",
    WeaponModifierAttr = "WeaponCRIModifierRate_Ranged",
    WeaponTag = "Ranged"
  },
  WeaponCRIModifierRate_UMelee = {
    AttrNames = T.RT_15,
    RateAttr = "WeaponCRIModifierRate_UMelee",
    ValueAttr = "WeaponCRIModifierValue_UMelee",
    WeaponModifierAttr = "WeaponCRIModifierRate_UMelee",
    WeaponTag = "UMelee"
  },
  WeaponCRIModifierRate_URanged = {
    AttrNames = T.RT_15,
    RateAttr = "WeaponCRIModifierRate_URanged",
    ValueAttr = "WeaponCRIModifierValue_URanged",
    WeaponModifierAttr = "WeaponCRIModifierRate_URanged",
    WeaponTag = "URanged"
  },
  WeaponCRIModifierRate_Ultra = {
    AttrNames = T.RT_15,
    RateAttr = "WeaponCRIModifierRate_Ultra",
    ValueAttr = "WeaponCRIModifierValue_Ultra",
    WeaponModifierAttr = "WeaponCRIModifierRate_Ultra",
    WeaponTag = "Ultra"
  },
  WeaponCRIModifierValue_CMelee = {
    AttrNames = T.RT_15,
    RateAttr = "WeaponCRIModifierRate_CMelee",
    ValueAttr = "WeaponCRIModifierValue_CMelee",
    WeaponModifierAttr = "WeaponCRIModifierValue_CMelee",
    WeaponTag = "CMelee"
  },
  WeaponCRIModifierValue_CRanged = {
    AttrNames = T.RT_15,
    RateAttr = "WeaponCRIModifierRate_CRanged",
    ValueAttr = "WeaponCRIModifierValue_CRanged",
    WeaponModifierAttr = "WeaponCRIModifierValue_CRanged",
    WeaponTag = "CRanged"
  },
  WeaponCRIModifierValue_Melee = {
    AttrNames = T.RT_15,
    RateAttr = "WeaponCRIModifierRate_Melee",
    ValueAttr = "WeaponCRIModifierValue_Melee",
    WeaponModifierAttr = "WeaponCRIModifierValue_Melee",
    WeaponTag = "Melee"
  },
  WeaponCRIModifierValue_Normal = {
    AttrNames = T.RT_15,
    RateAttr = "WeaponCRIModifierRate_Normal",
    ValueAttr = "WeaponCRIModifierValue_Normal",
    WeaponModifierAttr = "WeaponCRIModifierValue_Normal"
  },
  WeaponCRIModifierValue_Ranged = {
    AttrNames = T.RT_15,
    RateAttr = "WeaponCRIModifierRate_Ranged",
    ValueAttr = "WeaponCRIModifierValue_Ranged",
    WeaponModifierAttr = "WeaponCRIModifierValue_Ranged",
    WeaponTag = "Ranged"
  },
  WeaponCRIModifierValue_UMelee = {
    AttrNames = T.RT_15,
    RateAttr = "WeaponCRIModifierRate_UMelee",
    ValueAttr = "WeaponCRIModifierValue_UMelee",
    WeaponModifierAttr = "WeaponCRIModifierValue_UMelee",
    WeaponTag = "UMelee"
  },
  WeaponCRIModifierValue_URanged = {
    AttrNames = T.RT_15,
    RateAttr = "WeaponCRIModifierRate_URanged",
    ValueAttr = "WeaponCRIModifierValue_URanged",
    WeaponModifierAttr = "WeaponCRIModifierValue_URanged",
    WeaponTag = "URanged"
  },
  WeaponCRIModifierValue_Ultra = {
    AttrNames = T.RT_15,
    RateAttr = "WeaponCRIModifierRate_Ultra",
    ValueAttr = "WeaponCRIModifierValue_Ultra",
    WeaponModifierAttr = "WeaponCRIModifierValue_Ultra",
    WeaponTag = "Ultra"
  }
})
