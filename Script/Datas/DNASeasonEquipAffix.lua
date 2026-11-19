local T = {}
T.RT_1 = {AddType = "Rate", AttrName = "ATK"}
T.RT_2 = {Multi = 1.01}
T.RT_3 = {Multi = 1.2}
T.RT_4 = {Multi = 1.1}
T.RT_5 = {AddType = "Rate", AttrName = "DEF"}
T.RT_6 = {AddType = "Rate", AttrName = "MaxHp"}
T.RT_7 = {AddType = "Rate", AttrName = "MaxES"}
T.RT_8 = {AddType = "Rate", AttrName = "MaxSp"}
T.RT_9 = {AddType = "Rate", AttrName = "ATK_Water"}
T.RT_10 = {AddType = "Rate", AttrName = "ATK_Fire"}
T.RT_11 = {AddType = "Rate", AttrName = "ATK_Wind"}
T.RT_12 = {
  AddType = "Rate",
  AttrName = "ATK_Thunder"
}
T.RT_13 = {AddType = "Rate", AttrName = "ATK_Light"}
T.RT_14 = {AddType = "Rate", AttrName = "ATK_Dark"}
T.RT_15 = {
  AddType = "Value",
  AttrName = "WalkSpeedModifier"
}
T.RT_16 = {
  AddType = "Rate",
  AttrName = "SkillIntensity"
}
T.RT_17 = {
  AddType = "Rate",
  AttrName = "SkillEfficiency"
}
T.RT_18 = {
  AddType = "Rate",
  AttrName = "SkillSustain"
}
T.RT_19 = {AddType = "Rate", AttrName = "SkillRange"}
T.RT_20 = {
  AddType = "Value",
  AttrName = "DamageRate",
  Tag = "Melee"
}
T.RT_21 = {
  AddType = "Value",
  AttrName = "DamageRate",
  Tag = "Ranged"
}
T.RT_22 = {
  AddType = "Value",
  AttrName = "DamageRate",
  Tag = "Skill"
}
T.RT_23 = {
  AddType = "Value",
  AttrName = "DamageRate",
  Tag = "Summon"
}
T.RT_24 = {AddType = "Value", AttrName = "DamageRate"}
T.RT_25 = {"Skill1"}
T.RT_26 = {
  SkillType = T.RT_25
}
T.RT_27 = {Add = 0}
T.RT_28 = {Add = 2}
T.RT_29 = {Add = 1}
T.RT_30 = {"Skill2"}
T.RT_31 = {
  SkillType = T.RT_30
}
T.RT_32 = {"Passive"}
T.RT_33 = {
  SkillType = T.RT_32
}
T.RT_34 = {
  AddType = "Value",
  AttrName = "HyperTriggerRate"
}
T.RT_35 = {
  1046,
  1047,
  1048,
  1049,
  1050,
  1051,
  1052,
  1053,
  1054,
  1055,
  1056,
  1057
}
T.RT_36 = {
  1042,
  1043,
  1044,
  1045,
  1050,
  1051,
  1052,
  1053,
  1054,
  1055,
  1056,
  1057
}
T.RT_37 = {
  1042,
  1043,
  1044,
  1045,
  1046,
  1047,
  1048,
  1049,
  1054,
  1055,
  1056,
  1057
}
T.RT_38 = {
  1042,
  1043,
  1044,
  1045,
  1046,
  1047,
  1048,
  1049,
  1050,
  1051,
  1052,
  1053
}
T.RT_39 = {
  AddType = "Value",
  AttrName = "SpRecoverValue"
}
T.RT_40 = {Add = 3}
T.RT_41 = {
  AddType = "Value",
  AttrName = "HpRecoverValue"
}
T.RT_42 = {
  AddType = "Value",
  AttrName = "DamagedRate",
  IndividualRateZone = 1
}
T.RT_43 = {
  AddType = "Value",
  AttrName = "HpRecoverValueModifierRate"
}
T.RT_44 = {150201}
T.RT_45 = {
  SkillID = T.RT_44
}
T.RT_46 = {240102}
T.RT_47 = {
  SkillID = T.RT_46
}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonEquipAffix", {
  [101] = {
    AddAttrs = T.RT_1,
    AffixId = 101,
    AffixUpdatePerLvFunc = T.RT_2,
    MaxValue = 2.6237,
    MinValue = 0.9171,
    PlanId = 1,
    TotalValueLevel = 50
  },
  [102] = {
    AddAttrs = T.RT_5,
    AffixId = 102,
    AffixUpdatePerLvFunc = T.RT_2,
    MaxValue = 2.6237,
    MinValue = 0.9171,
    PlanId = 1,
    TotalValueLevel = 50
  },
  [103] = {
    AddAttrs = T.RT_6,
    AffixId = 103,
    AffixUpdatePerLvFunc = T.RT_2,
    MaxValue = 2.6237,
    MinValue = 0.9171,
    PlanId = 1,
    TotalValueLevel = 50
  },
  [104] = {
    AddAttrs = T.RT_7,
    AffixId = 104,
    AffixUpdatePerLvFunc = T.RT_2,
    MaxValue = 2.6237,
    MinValue = 0.9171,
    PlanId = 1,
    TotalValueLevel = 50
  },
  [105] = {
    AddAttrs = T.RT_15,
    AffixId = 105,
    AffixUpdatePerLvFunc = T.RT_2,
    MaxValue = 0.1609,
    MinValue = 0.0563,
    PlanId = 1,
    TotalValueLevel = 50
  },
  [106] = {
    AddAttrs = T.RT_42,
    AffixId = 106,
    AffixUpdatePerLvFunc = T.RT_2,
    MaxValue = -0.4291,
    MinValue = -0.15,
    PlanId = 1,
    TotalValueLevel = 50
  },
  [107] = {
    AddAttrs = T.RT_5,
    AffixId = 107,
    AffixUpdatePerLvFunc = T.RT_2,
    MaxValue = 3.061,
    MinValue = 1.07,
    PlanId = 1,
    TotalValueLevel = 50
  },
  [108] = {
    AddAttrs = T.RT_6,
    AffixId = 108,
    AffixUpdatePerLvFunc = T.RT_2,
    MaxValue = 3.061,
    MinValue = 1.07,
    PlanId = 1,
    TotalValueLevel = 50
  },
  [109] = {
    AddAttrs = T.RT_7,
    AffixId = 109,
    AffixUpdatePerLvFunc = T.RT_2,
    MaxValue = 3.061,
    MinValue = 1.07,
    PlanId = 1,
    TotalValueLevel = 50
  },
  [110] = {
    AddAttrs = T.RT_42,
    AffixId = 110,
    AffixUpdatePerLvFunc = T.RT_2,
    MaxValue = -0.5149,
    MinValue = -0.18,
    PlanId = 1,
    TotalValueLevel = 50
  },
  [111] = {
    AddAttrs = T.RT_24,
    AffixId = 111,
    AffixUpdatePerLvFunc = T.RT_2,
    MaxValue = 1.2101,
    MinValue = 0.423,
    PlanId = 1,
    TotalValueLevel = 50
  },
  [1001] = {
    AddAttrs = T.RT_1,
    AffixId = 1001,
    AffixPoolId = 201,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.8746,
    MinValue = 0.3057,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1002] = {
    AddAttrs = T.RT_5,
    AffixId = 1002,
    AffixPoolId = 202,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.8746,
    MinValue = 0.3057,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1003] = {
    AddAttrs = T.RT_6,
    AffixId = 1003,
    AffixPoolId = 202,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.8746,
    MinValue = 0.3057,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1004] = {
    AddAttrs = T.RT_7,
    AffixId = 1004,
    AffixPoolId = 202,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.8746,
    MinValue = 0.3057,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1005] = {
    AddAttrs = T.RT_8,
    AffixId = 1005,
    AffixPoolId = 205,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.8746,
    MinValue = 0.3057,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1006] = {
    AddAttrs = T.RT_9,
    AffixId = 1006,
    AffixPoolId = 201,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.17,
    MinValue = 0.0594,
    PlanId = 2,
    RexclusionAffixId = {
      1007,
      1008,
      1009,
      1010,
      1011
    },
    TotalValueLevel = 500
  },
  [1007] = {
    AddAttrs = T.RT_10,
    AffixId = 1007,
    AffixPoolId = 201,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.17,
    MinValue = 0.0594,
    PlanId = 2,
    RexclusionAffixId = {
      1006,
      1008,
      1009,
      1010,
      1011
    },
    TotalValueLevel = 500
  },
  [1008] = {
    AddAttrs = T.RT_11,
    AffixId = 1008,
    AffixPoolId = 201,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.17,
    MinValue = 0.0594,
    PlanId = 2,
    RexclusionAffixId = {
      1006,
      1007,
      1009,
      1010,
      1011
    },
    TotalValueLevel = 500
  },
  [1009] = {
    AddAttrs = T.RT_12,
    AffixId = 1009,
    AffixPoolId = 201,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.17,
    MinValue = 0.0594,
    PlanId = 2,
    RexclusionAffixId = {
      1006,
      1007,
      1008,
      1010,
      1011
    },
    TotalValueLevel = 500
  },
  [1010] = {
    AddAttrs = T.RT_13,
    AffixId = 1010,
    AffixPoolId = 201,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.17,
    MinValue = 0.0594,
    PlanId = 2,
    RexclusionAffixId = {
      1006,
      1007,
      1008,
      1009,
      1011
    },
    TotalValueLevel = 500
  },
  [1011] = {
    AddAttrs = T.RT_14,
    AffixId = 1011,
    AffixPoolId = 201,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.17,
    MinValue = 0.0594,
    PlanId = 2,
    RexclusionAffixId = {
      1006,
      1007,
      1008,
      1009,
      1010
    },
    TotalValueLevel = 500
  },
  [1012] = {
    AddAttrs = T.RT_15,
    AffixId = 1012,
    AffixPoolId = 204,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.0536,
    MinValue = 0.0187,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1013] = {
    AddAttrs = T.RT_16,
    AffixId = 1013,
    AffixPoolId = 204,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.7655,
    MinValue = 0.2676,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1014] = {
    AddAttrs = T.RT_17,
    AffixId = 1014,
    AffixPoolId = 204,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.4785,
    MinValue = 0.1673,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1015] = {
    AddAttrs = T.RT_18,
    AffixId = 1015,
    AffixPoolId = 204,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 1.1483,
    MinValue = 0.4014,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1016] = {
    AddAttrs = T.RT_19,
    AffixId = 1016,
    AffixPoolId = 204,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.5889,
    MinValue = 0.2058,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1017] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "StrongValue"
    },
    AffixId = 1017,
    AffixPoolId = 201,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.5378,
    MinValue = 0.188,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1018] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "EnmityValue"
    },
    AffixId = 1018,
    AffixPoolId = 201,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.1793,
    MinValue = 0.0627,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1019] = {
    AddAttrs = T.RT_20,
    AffixId = 1019,
    AffixPoolId = 201,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.6051,
    MinValue = 0.2115,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1020] = {
    AddAttrs = T.RT_21,
    AffixId = 1020,
    AffixPoolId = 201,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.6051,
    MinValue = 0.2115,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1021] = {
    AddAttrs = T.RT_22,
    AffixId = 1021,
    AffixPoolId = 201,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.6051,
    MinValue = 0.2115,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1022] = {
    AddAttrs = T.RT_23,
    AffixId = 1022,
    AffixPoolId = 201,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.6051,
    MinValue = 0.2115,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1023] = {
    AddAttrs = T.RT_24,
    AffixId = 1023,
    AffixPoolId = 201,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.4034,
    MinValue = 0.141,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1024] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "BonusDamage",
      Type = "Water"
    },
    AffixId = 1024,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.2387,
    MinValue = 0.0834,
    PlanId = 2,
    RexclusionAffixId = {
      1025,
      1026,
      1027,
      1028,
      1029
    },
    TotalValueLevel = 500
  },
  [1025] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "BonusDamage",
      Type = "Fire"
    },
    AffixId = 1025,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.2387,
    MinValue = 0.0834,
    PlanId = 2,
    RexclusionAffixId = {
      1024,
      1026,
      1027,
      1028,
      1029
    },
    TotalValueLevel = 500
  },
  [1026] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "BonusDamage",
      Type = "Wind"
    },
    AffixId = 1026,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.2387,
    MinValue = 0.0834,
    PlanId = 2,
    RexclusionAffixId = {
      1024,
      1025,
      1027,
      1028,
      1029
    },
    TotalValueLevel = 500
  },
  [1027] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "BonusDamage",
      Type = "Thunder"
    },
    AffixId = 1027,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.2387,
    MinValue = 0.0834,
    PlanId = 2,
    RexclusionAffixId = {
      1024,
      1025,
      1026,
      1028,
      1029
    },
    TotalValueLevel = 500
  },
  [1028] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "BonusDamage",
      Type = "Light"
    },
    AffixId = 1028,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.2387,
    MinValue = 0.0834,
    PlanId = 2,
    RexclusionAffixId = {
      1024,
      1025,
      1026,
      1027,
      1029
    },
    TotalValueLevel = 500
  },
  [1029] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "BonusDamage",
      Type = "Dark"
    },
    AffixId = 1029,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.2387,
    MinValue = 0.0834,
    PlanId = 2,
    RexclusionAffixId = {
      1024,
      1025,
      1026,
      1027,
      1028
    },
    TotalValueLevel = 500
  },
  [1030] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "DamageRate",
      RateZone = "S0DamageRate"
    },
    AffixId = 1030,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.1788,
    MinValue = 0.0625,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1031] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "DamageRate",
      RateZone = "Almighty"
    },
    AffixId = 1031,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.2146,
    MinValue = 0.075,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1032] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "WaterDamageRate"
    },
    AffixId = 1032,
    AffixPoolId = 204,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.143,
    MinValue = 0.05,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1033] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "FireDamageRate"
    },
    AffixId = 1033,
    AffixPoolId = 204,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.143,
    MinValue = 0.05,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1034] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "WindDamageRate"
    },
    AffixId = 1034,
    AffixPoolId = 204,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.143,
    MinValue = 0.05,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1035] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "ThunderDamageRate"
    },
    AffixId = 1035,
    AffixPoolId = 204,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.143,
    MinValue = 0.05,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1036] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "LightDamageRate"
    },
    AffixId = 1036,
    AffixPoolId = 204,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.143,
    MinValue = 0.05,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1037] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "DarkDamageRate"
    },
    AffixId = 1037,
    AffixPoolId = 204,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.143,
    MinValue = 0.05,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1038] = {
    AddSkillLevel = T.RT_26,
    AffixDes = "EQUIP_Skill01",
    AffixId = 1038,
    AffixUpdatePerLvFunc = T.RT_27,
    AncientFunc = T.RT_28,
    MaxAffixUpdateFunc = T.RT_29,
    MaxValue = 5,
    MinValue = 1,
    PlanId = 3,
    TotalValueLevel = 5
  },
  [1039] = {
    AddSkillLevel = T.RT_31,
    AffixDes = "EQUIP_Skill02",
    AffixId = 1039,
    AffixUpdatePerLvFunc = T.RT_27,
    AncientFunc = T.RT_28,
    MaxAffixUpdateFunc = T.RT_29,
    MaxValue = 5,
    MinValue = 1,
    PlanId = 3,
    TotalValueLevel = 5
  },
  [1040] = {
    AddSkillLevel = T.RT_33,
    AffixDes = "EQUIP_Skill03",
    AffixId = 1040,
    AffixUpdatePerLvFunc = T.RT_27,
    AncientFunc = T.RT_28,
    MaxAffixUpdateFunc = T.RT_29,
    MaxValue = 5,
    MinValue = 1,
    PlanId = 3,
    TotalValueLevel = 5
  },
  [1041] = {
    AddAttrs = T.RT_34,
    AffixId = 1041,
    AffixPoolId = 204,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 1.8595,
    MinValue = 0.65,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1042] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "WeaponATKModifierRate",
      Type = "CMelee"
    },
    AffixId = 1042,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 1.2244,
    MinValue = 0.428,
    PlanId = 2,
    RexclusionAffixId = T.RT_35,
    TotalValueLevel = 500
  },
  [1043] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "WeaponCRIModifierRate",
      Type = "CMelee"
    },
    AffixId = 1043,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.7083,
    MinValue = 0.2476,
    PlanId = 2,
    RexclusionAffixId = T.RT_35,
    TotalValueLevel = 500
  },
  [1044] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "WeaponCRDModifierRate",
      Type = "CMelee"
    },
    AffixId = 1044,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.7083,
    MinValue = 0.2476,
    PlanId = 2,
    RexclusionAffixId = T.RT_35,
    TotalValueLevel = 500
  },
  [1045] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "TriggerProbModifierRate",
      Type = "CMelee"
    },
    AffixId = 1045,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.6694,
    MinValue = 0.234,
    PlanId = 2,
    RexclusionAffixId = T.RT_35,
    TotalValueLevel = 500
  },
  [1046] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "WeaponATKModifierRate",
      Type = "CRanged"
    },
    AffixId = 1046,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 1.2244,
    MinValue = 0.428,
    PlanId = 2,
    RexclusionAffixId = T.RT_36,
    TotalValueLevel = 500
  },
  [1047] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "WeaponCRIModifierRate",
      Type = "CRanged"
    },
    AffixId = 1047,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.7083,
    MinValue = 0.2476,
    PlanId = 2,
    RexclusionAffixId = T.RT_36,
    TotalValueLevel = 500
  },
  [1048] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "WeaponCRDModifierRate",
      Type = "CRanged"
    },
    AffixId = 1048,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.7083,
    MinValue = 0.2476,
    PlanId = 2,
    RexclusionAffixId = T.RT_36,
    TotalValueLevel = 500
  },
  [1049] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "TriggerProbModifierRate",
      Type = "CRanged"
    },
    AffixId = 1049,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.6694,
    MinValue = 0.234,
    PlanId = 2,
    RexclusionAffixId = T.RT_36,
    TotalValueLevel = 500
  },
  [1050] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "WeaponATKModifierRate",
      Type = "UMelee"
    },
    AffixId = 1050,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 1.2244,
    MinValue = 0.428,
    PlanId = 2,
    RexclusionAffixId = T.RT_37,
    TotalValueLevel = 500
  },
  [1051] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "WeaponCRIModifierRate",
      Type = "UMelee"
    },
    AffixId = 1051,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.7083,
    MinValue = 0.2476,
    PlanId = 2,
    RexclusionAffixId = T.RT_37,
    TotalValueLevel = 500
  },
  [1052] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "WeaponCRDModifierRate",
      Type = "UMelee"
    },
    AffixId = 1052,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.7083,
    MinValue = 0.2476,
    PlanId = 2,
    RexclusionAffixId = T.RT_37,
    TotalValueLevel = 500
  },
  [1053] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "TriggerProbModifierRate",
      Type = "UMelee"
    },
    AffixId = 1053,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.6694,
    MinValue = 0.234,
    PlanId = 2,
    RexclusionAffixId = T.RT_37,
    TotalValueLevel = 500
  },
  [1054] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "WeaponATKModifierRate",
      Type = "URanged"
    },
    AffixId = 1054,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 1.2244,
    MinValue = 0.428,
    PlanId = 2,
    RexclusionAffixId = T.RT_38,
    TotalValueLevel = 500
  },
  [1055] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "WeaponCRIModifierRate",
      Type = "URanged"
    },
    AffixId = 1055,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.7083,
    MinValue = 0.2476,
    PlanId = 2,
    RexclusionAffixId = T.RT_38,
    TotalValueLevel = 500
  },
  [1056] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "WeaponCRDModifierRate",
      Type = "URanged"
    },
    AffixId = 1056,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.7083,
    MinValue = 0.2476,
    PlanId = 2,
    RexclusionAffixId = T.RT_38,
    TotalValueLevel = 500
  },
  [1057] = {
    AddAttrs = {
      AddType = "Value",
      AttrName = "TriggerProbModifierRate",
      Type = "URanged"
    },
    AffixId = 1057,
    AffixPoolId = 203,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.6694,
    MinValue = 0.234,
    PlanId = 2,
    RexclusionAffixId = T.RT_38,
    TotalValueLevel = 500
  },
  [1058] = {
    AddAttrs = T.RT_39,
    AffixId = 1058,
    AffixPoolId = 205,
    AffixUpdatePerLvFunc = T.RT_27,
    AncientFunc = T.RT_40,
    MaxAffixUpdateFunc = T.RT_40,
    MaxValue = 15,
    MinValue = 3,
    PlanId = 3,
    TotalValueLevel = 5
  },
  [1059] = {
    AddAttrs = T.RT_41,
    AffixId = 1059,
    AffixPoolId = 205,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 143.038,
    MinValue = 50,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1060] = {
    AddAttrs = T.RT_43,
    AffixId = 1060,
    AffixPoolId = 205,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.3576,
    MinValue = 0.125,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1061] = {
    AddAttrs = T.RT_42,
    AffixId = 1061,
    AffixPoolId = 202,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = -0.143,
    MinValue = -0.05,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1501] = {
    AddAttrs = T.RT_5,
    AffixId = 1501,
    AffixPoolId = 211,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 1.0203,
    MinValue = 0.3567,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1502] = {
    AddAttrs = T.RT_6,
    AffixId = 1502,
    AffixPoolId = 211,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 1.0203,
    MinValue = 0.3567,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1503] = {
    AddAttrs = T.RT_7,
    AffixId = 1503,
    AffixPoolId = 211,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 1.0203,
    MinValue = 0.3567,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1504] = {
    AddAttrs = T.RT_8,
    AffixId = 1504,
    AffixPoolId = 211,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 1.5305,
    MinValue = 0.535,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1505] = {
    AddAttrs = T.RT_15,
    AffixId = 1505,
    AffixPoolId = 211,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.1073,
    MinValue = 0.0375,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1506] = {
    AddAttrs = T.RT_16,
    AffixId = 1506,
    AffixPoolId = 211,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.9569,
    MinValue = 0.3345,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1507] = {
    AddAttrs = T.RT_17,
    AffixId = 1507,
    AffixPoolId = 211,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.5981,
    MinValue = 0.2091,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1508] = {
    AddAttrs = T.RT_18,
    AffixId = 1508,
    AffixPoolId = 211,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 1.4354,
    MinValue = 0.5018,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1509] = {
    AddAttrs = T.RT_19,
    AffixId = 1509,
    AffixPoolId = 211,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.7361,
    MinValue = 0.2573,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1510] = {
    AddSkillLevel = T.RT_26,
    AffixDes = "EQUIP_Skill01",
    AffixId = 1510,
    AffixUpdatePerLvFunc = T.RT_27,
    AncientFunc = T.RT_28,
    MaxAffixUpdateFunc = T.RT_29,
    MaxValue = 5,
    MinValue = 1,
    PlanId = 3,
    TotalValueLevel = 5
  },
  [1511] = {
    AddSkillLevel = T.RT_31,
    AffixDes = "EQUIP_Skill02",
    AffixId = 1511,
    AffixUpdatePerLvFunc = T.RT_27,
    AncientFunc = T.RT_28,
    MaxAffixUpdateFunc = T.RT_29,
    MaxValue = 5,
    MinValue = 1,
    PlanId = 3,
    TotalValueLevel = 5
  },
  [1512] = {
    AddSkillLevel = T.RT_33,
    AffixDes = "EQUIP_Skill03",
    AffixId = 1512,
    AffixUpdatePerLvFunc = T.RT_27,
    AncientFunc = T.RT_28,
    MaxAffixUpdateFunc = T.RT_29,
    MaxValue = 5,
    MinValue = 1,
    PlanId = 3,
    TotalValueLevel = 5
  },
  [1513] = {
    AddAttrs = T.RT_34,
    AffixId = 1513,
    AffixPoolId = 211,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 1.8595,
    MinValue = 0.65,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1514] = {
    AddAttrs = T.RT_39,
    AffixId = 1514,
    AffixPoolId = 211,
    AffixUpdatePerLvFunc = T.RT_27,
    AncientFunc = T.RT_40,
    MaxAffixUpdateFunc = T.RT_40,
    MaxValue = 15,
    MinValue = 3,
    PlanId = 3,
    TotalValueLevel = 5
  },
  [1515] = {
    AddAttrs = T.RT_41,
    AffixId = 1515,
    AffixPoolId = 211,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 143.038,
    MinValue = 50,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1516] = {
    AddAttrs = T.RT_43,
    AffixId = 1516,
    AffixPoolId = 211,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = 0.3576,
    MinValue = 0.125,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [1517] = {
    AddAttrs = T.RT_42,
    AffixId = 1517,
    AffixPoolId = 211,
    AffixUpdatePerLvFunc = T.RT_2,
    AncientFunc = T.RT_3,
    MaxAffixUpdateFunc = T.RT_4,
    MaxValue = -0.1716,
    MinValue = -0.06,
    PlanId = 2,
    TotalValueLevel = 500
  },
  [2001] = {
    AffixDes = "EQUIP_PASSIVE_HELIXLEAP_PLUNGE_DESC",
    AffixId = 2001,
    DescValues = {
      [1] = "$#PassiveEffect[9001].Vars.FallAttackRateAdd*100$%",
      [2] = "$#PassiveEffect[9001].Vars.Duration$"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 9001,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [2002] = {
    AffixDes = "EQUIP_PASSIVE_COMBOCRITCOMBO_DESC",
    AffixId = 2002,
    DescValues = {
      [1] = "$#PassiveEffect[9002].Vars.CritRateAdd*100$%",
      [2] = "$#PassiveEffect[9002].Vars.HpThreshold*100$%",
      [3] = "$#PassiveEffect[9002].Vars.DoubleProb*100$%"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 9002,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [2003] = {
    AffixDes = "EQUIP_PASSIVE_SPCONSUME_AMMODROP_DESC",
    AffixId = 2003,
    DescValues = {
      [1] = "$#PassiveEffect[9003].Vars.SpCostPerDrop$"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 9003,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [2004] = {
    AffixDes = "EQUIP_PASSIVE_SKILLSUSTAIN_CONVERT_DESC",
    AffixId = 2004,
    DescValues = {
      [1] = "$#Buff[9004].ExcessSourceAttr.ExcessThreshold*100$%",
      [2] = "$#Buff[9004].ExcessSourceAttr.ExcessRatio*100$%"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 9004,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [2005] = {
    AffixDes = "EQUIP_PASSIVE_SKILLRANGE_CONVERT_DESC",
    AffixId = 2005,
    DescValues = {
      [1] = "$#Buff[9005].ExcessSourceAttr.ExcessThreshold*100$%",
      [2] = "$#Buff[9005].ExcessSourceAttr.ExcessRatio*100$%"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 9005,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [2006] = {
    AffixDes = "EQUIP_PASSIVE_SKILLEFFICIENCY_CONVERT_DESC",
    AffixId = 2006,
    DescValues = {
      [1] = "$#Buff[9006].ExcessSourceAttr.ExcessThreshold*100$%",
      [2] = "$#Buff[9006].ExcessSourceAttr.ExcessRatio*100$%"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 9006,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [2007] = {
    AffixDes = "EQUIP_PASSIVE_WATER_IGNORE_DEF_DESC",
    AffixId = 2007,
    DescValues = {
      [1] = "$#PassiveEffect[9007].Vars.IgnoreDefRate*100$%"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 9007,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [2008] = {
    AffixDes = "EQUIP_PASSIVE_FIRE_WEAKNESS_DESC",
    AffixId = 2008,
    DescValues = {
      [1] = "$#PassiveEffect[9008].Vars.WeakProb*100$%",
      [2] = "$#PassiveEffect[9008].Vars.WeakRate*100$%",
      [3] = "$#PassiveEffect[9008].Vars.WeakTime$"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 9008,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [2009] = {
    AffixDes = "EQUIP_PASSIVE_WIND_OVERLOAD_DESC",
    AffixId = 2009,
    DescValues = {
      [1] = "$#PassiveEffect[9009].Vars.BonusCoefficient*100$%"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 9009,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [2010] = {
    AffixDes = "EQUIP_PASSIVE_THUNDER_REPEAT_DESC",
    AffixId = 2010,
    DescValues = {
      [1] = "$#PassiveEffect[9010].Vars.RepeatProb*100$%"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 9010,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [2011] = {
    AffixDes = "EQUIP_PASSIVE_LIGHT_DISORDER_DESC",
    AffixId = 2011,
    DescValues = {
      [1] = "$#Buff[9011].AddAttrs[1].Value*100$%",
      [2] = "$#PassiveEffect[9011].Vars.SkillUpTime$"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 9011,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [2012] = {
    AffixDes = "EQUIP_PASSIVE_DARK_BONUS_DESC",
    AffixId = 2012,
    DescValues = {
      [1] = "$#PassiveEffect[9012].Vars.BonusProb*100$%",
      [2] = "$#Buff[901201].MaxLayer$",
      [3] = "$#PassiveEffect[9012].Vars.BonusTime$",
      [4] = "$#Buff[901201].AddAttrs[1].Value*100$%"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 9012,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [2013] = {
    AffixDes = "EQUIP_PASSIVE_DODGE_MOVE_SPEED_DESC",
    AffixId = 2013,
    DescValues = {
      [1] = "$#Buff[9013].AddAttrs[1].Value*100$%",
      [2] = "$#PassiveEffect[9013].Vars.Time$"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 9013,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [2014] = {
    AffixDes = "EQUIP_PASSIVE_HEAL_PENETRATION_DESC",
    AffixId = 2014,
    DescValues = {
      [1] = "$#Buff[9014].AddAttrs[1].Value*100$%",
      [2] = "$#PassiveEffect[9014].Vars.Time$"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 9014,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [2015] = {
    AffixDes = "EQUIP_PASSIVE_ULTIMATE_MORALE_DESC",
    AffixId = 2015,
    DescValues = {
      [1] = "$#Buff[9015].AddAttrs[1].Value*100$%",
      [2] = "$#PassiveEffect[9015].Vars.Time$",
      [3] = "$#Buff[9015].AddAttrs[2].Rate*100$%"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 9015,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3101] = {
    AddAttrs = T.RT_10,
    AffixId = 3101,
    MaxValue = 0.01,
    MinValue = 0.01,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3102] = {
    AddAttrs = T.RT_6,
    AffixId = 3102,
    MaxValue = 0.12,
    MinValue = 0.12,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3103] = {
    AddAttrs = T.RT_34,
    AffixId = 3103,
    MaxValue = 0.15,
    MinValue = 0.15,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3111] = {
    AddAttrs = T.RT_10,
    AffixId = 3111,
    MaxValue = 0.02,
    MinValue = 0.02,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3112] = {
    AddAttrs = T.RT_6,
    AffixId = 3112,
    MaxValue = 0.24,
    MinValue = 0.24,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3113] = {
    AddAttrs = T.RT_34,
    AffixId = 3113,
    MaxValue = 0.3,
    MinValue = 0.3,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3121] = {
    AddAttrs = T.RT_10,
    AffixId = 3121,
    MaxValue = 0.03,
    MinValue = 0.03,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3122] = {
    AddAttrs = T.RT_6,
    AffixId = 3122,
    MaxValue = 0.36,
    MinValue = 0.36,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3123] = {
    AddAttrs = T.RT_34,
    AffixId = 3123,
    MaxValue = 0.45,
    MinValue = 0.45,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3131] = {
    AddAttrs = T.RT_10,
    AffixId = 3131,
    MaxValue = 0.04,
    MinValue = 0.04,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3132] = {
    AddAttrs = T.RT_6,
    AffixId = 3132,
    MaxValue = 0.48,
    MinValue = 0.48,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3133] = {
    AddAttrs = T.RT_34,
    AffixId = 3133,
    MaxValue = 0.6,
    MinValue = 0.6,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3141] = {
    AddAttrs = T.RT_10,
    AffixId = 3141,
    MaxValue = 0.05,
    MinValue = 0.05,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3142] = {
    AddAttrs = T.RT_6,
    AffixId = 3142,
    MaxValue = 0.6,
    MinValue = 0.6,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3143] = {
    AddAttrs = T.RT_34,
    AffixId = 3143,
    MaxValue = 0.75,
    MinValue = 0.75,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3201] = {
    AddAttrs = T.RT_9,
    AffixId = 3201,
    MaxValue = 0.01,
    MinValue = 0.01,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3202] = {
    AddAttrs = T.RT_41,
    AffixId = 3202,
    MaxValue = 12,
    MinValue = 12,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3203] = {
    AddAttrs = T.RT_23,
    AffixId = 3203,
    MaxValue = 0.05,
    MinValue = 0.05,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3211] = {
    AddAttrs = T.RT_9,
    AffixId = 3211,
    MaxValue = 0.02,
    MinValue = 0.02,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3212] = {
    AddAttrs = T.RT_41,
    AffixId = 3212,
    MaxValue = 24,
    MinValue = 24,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3213] = {
    AddAttrs = T.RT_23,
    AffixId = 3213,
    MaxValue = 0.1,
    MinValue = 0.1,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3221] = {
    AddAttrs = T.RT_9,
    AffixId = 3221,
    MaxValue = 0.03,
    MinValue = 0.03,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3222] = {
    AddAttrs = T.RT_41,
    AffixId = 3222,
    MaxValue = 36,
    MinValue = 36,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3223] = {
    AddAttrs = T.RT_23,
    AffixId = 3223,
    MaxValue = 0.15,
    MinValue = 0.15,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3231] = {
    AddAttrs = T.RT_9,
    AffixId = 3231,
    MaxValue = 0.04,
    MinValue = 0.04,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3232] = {
    AddAttrs = T.RT_41,
    AffixId = 3232,
    MaxValue = 48,
    MinValue = 48,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3233] = {
    AddAttrs = T.RT_23,
    AffixId = 3233,
    MaxValue = 0.2,
    MinValue = 0.2,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3241] = {
    AddAttrs = T.RT_9,
    AffixId = 3241,
    MaxValue = 0.05,
    MinValue = 0.05,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3242] = {
    AddAttrs = T.RT_41,
    AffixId = 3242,
    MaxValue = 60,
    MinValue = 60,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3243] = {
    AddAttrs = T.RT_23,
    AffixId = 3243,
    MaxValue = 0.25,
    MinValue = 0.25,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3301] = {
    AddAttrs = T.RT_11,
    AffixId = 3301,
    MaxValue = 0.01,
    MinValue = 0.01,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3302] = {
    AddAttrs = T.RT_39,
    AffixId = 3302,
    MaxValue = 1,
    MinValue = 1,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3303] = {
    AddAttrs = T.RT_21,
    AffixId = 3303,
    MaxValue = 0.05,
    MinValue = 0.05,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3311] = {
    AddAttrs = T.RT_11,
    AffixId = 3311,
    MaxValue = 0.02,
    MinValue = 0.02,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3312] = {
    AddAttrs = T.RT_39,
    AffixId = 3312,
    MaxValue = 2,
    MinValue = 2,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3313] = {
    AddAttrs = T.RT_21,
    AffixId = 3313,
    MaxValue = 0.1,
    MinValue = 0.1,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3321] = {
    AddAttrs = T.RT_11,
    AffixId = 3321,
    MaxValue = 0.03,
    MinValue = 0.03,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3322] = {
    AddAttrs = T.RT_39,
    AffixId = 3322,
    MaxValue = 3,
    MinValue = 3,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3323] = {
    AddAttrs = T.RT_21,
    AffixId = 3323,
    MaxValue = 0.15,
    MinValue = 0.15,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3331] = {
    AddAttrs = T.RT_11,
    AffixId = 3331,
    MaxValue = 0.04,
    MinValue = 0.04,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3332] = {
    AddAttrs = T.RT_39,
    AffixId = 3332,
    MaxValue = 4,
    MinValue = 4,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3333] = {
    AddAttrs = T.RT_21,
    AffixId = 3333,
    MaxValue = 0.2,
    MinValue = 0.2,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3341] = {
    AddAttrs = T.RT_11,
    AffixId = 3341,
    MaxValue = 0.05,
    MinValue = 0.05,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3342] = {
    AddAttrs = T.RT_39,
    AffixId = 3342,
    MaxValue = 5,
    MinValue = 5,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3343] = {
    AddAttrs = T.RT_21,
    AffixId = 3343,
    MaxValue = 0.25,
    MinValue = 0.25,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3401] = {
    AddAttrs = T.RT_12,
    AffixId = 3401,
    MaxValue = 0.01,
    MinValue = 0.01,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3402] = {
    AddAttrs = T.RT_7,
    AffixId = 3402,
    MaxValue = 0.12,
    MinValue = 0.12,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3403] = {
    AddAttrs = T.RT_22,
    AffixId = 3403,
    MaxValue = 0.05,
    MinValue = 0.05,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3411] = {
    AddAttrs = T.RT_12,
    AffixId = 3411,
    MaxValue = 0.02,
    MinValue = 0.02,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3412] = {
    AddAttrs = T.RT_7,
    AffixId = 3412,
    MaxValue = 0.24,
    MinValue = 0.24,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3413] = {
    AddAttrs = T.RT_22,
    AffixId = 3413,
    MaxValue = 0.1,
    MinValue = 0.1,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3421] = {
    AddAttrs = T.RT_12,
    AffixId = 3421,
    MaxValue = 0.03,
    MinValue = 0.03,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3422] = {
    AddAttrs = T.RT_7,
    AffixId = 3422,
    MaxValue = 0.36,
    MinValue = 0.36,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3423] = {
    AddAttrs = T.RT_22,
    AffixId = 3423,
    MaxValue = 0.15,
    MinValue = 0.15,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3431] = {
    AddAttrs = T.RT_12,
    AffixId = 3431,
    MaxValue = 0.04,
    MinValue = 0.04,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3432] = {
    AddAttrs = T.RT_7,
    AffixId = 3432,
    MaxValue = 0.48,
    MinValue = 0.48,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3433] = {
    AddAttrs = T.RT_22,
    AffixId = 3433,
    MaxValue = 0.2,
    MinValue = 0.2,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3441] = {
    AddAttrs = T.RT_12,
    AffixId = 3441,
    MaxValue = 0.05,
    MinValue = 0.05,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3442] = {
    AddAttrs = T.RT_7,
    AffixId = 3442,
    MaxValue = 0.6,
    MinValue = 0.6,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3443] = {
    AddAttrs = T.RT_22,
    AffixId = 3443,
    MaxValue = 0.25,
    MinValue = 0.25,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3501] = {
    AddAttrs = T.RT_13,
    AffixId = 3501,
    MaxValue = 0.01,
    MinValue = 0.01,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3502] = {
    AddAttrs = T.RT_5,
    AffixId = 3502,
    MaxValue = 0.12,
    MinValue = 0.12,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3503] = {
    AddAttrs = T.RT_16,
    AffixId = 3503,
    MaxValue = 0.08,
    MinValue = 0.08,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3511] = {
    AddAttrs = T.RT_13,
    AffixId = 3511,
    MaxValue = 0.02,
    MinValue = 0.02,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3512] = {
    AddAttrs = T.RT_5,
    AffixId = 3512,
    MaxValue = 0.24,
    MinValue = 0.24,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3513] = {
    AddAttrs = T.RT_16,
    AffixId = 3513,
    MaxValue = 0.16,
    MinValue = 0.16,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3521] = {
    AddAttrs = T.RT_13,
    AffixId = 3521,
    MaxValue = 0.03,
    MinValue = 0.03,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3522] = {
    AddAttrs = T.RT_5,
    AffixId = 3522,
    MaxValue = 0.36,
    MinValue = 0.36,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3523] = {
    AddAttrs = T.RT_16,
    AffixId = 3523,
    MaxValue = 0.24,
    MinValue = 0.24,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3531] = {
    AddAttrs = T.RT_13,
    AffixId = 3531,
    MaxValue = 0.04,
    MinValue = 0.04,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3532] = {
    AddAttrs = T.RT_5,
    AffixId = 3532,
    MaxValue = 0.48,
    MinValue = 0.48,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3533] = {
    AddAttrs = T.RT_16,
    AffixId = 3533,
    MaxValue = 0.32,
    MinValue = 0.32,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3541] = {
    AddAttrs = T.RT_13,
    AffixId = 3541,
    MaxValue = 0.05,
    MinValue = 0.05,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3542] = {
    AddAttrs = T.RT_5,
    AffixId = 3542,
    MaxValue = 0.6,
    MinValue = 0.6,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3543] = {
    AddAttrs = T.RT_16,
    AffixId = 3543,
    MaxValue = 0.4,
    MinValue = 0.4,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3601] = {
    AddAttrs = T.RT_14,
    AffixId = 3601,
    MaxValue = 0.01,
    MinValue = 0.01,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3602] = {
    AddAttrs = T.RT_8,
    AffixId = 3602,
    MaxValue = 0.12,
    MinValue = 0.12,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3603] = {
    AddAttrs = T.RT_20,
    AffixId = 3603,
    MaxValue = 0.05,
    MinValue = 0.05,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3611] = {
    AddAttrs = T.RT_14,
    AffixId = 3611,
    MaxValue = 0.02,
    MinValue = 0.02,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3612] = {
    AddAttrs = T.RT_8,
    AffixId = 3612,
    MaxValue = 0.24,
    MinValue = 0.24,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3613] = {
    AddAttrs = T.RT_20,
    AffixId = 3613,
    MaxValue = 0.1,
    MinValue = 0.1,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3621] = {
    AddAttrs = T.RT_14,
    AffixId = 3621,
    MaxValue = 0.03,
    MinValue = 0.03,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3622] = {
    AddAttrs = T.RT_8,
    AffixId = 3622,
    MaxValue = 0.36,
    MinValue = 0.36,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3623] = {
    AddAttrs = T.RT_20,
    AffixId = 3623,
    MaxValue = 0.15,
    MinValue = 0.15,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3631] = {
    AddAttrs = T.RT_14,
    AffixId = 3631,
    MaxValue = 0.04,
    MinValue = 0.04,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3632] = {
    AddAttrs = T.RT_8,
    AffixId = 3632,
    MaxValue = 0.48,
    MinValue = 0.48,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3633] = {
    AddAttrs = T.RT_20,
    AffixId = 3633,
    MaxValue = 0.2,
    MinValue = 0.2,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3641] = {
    AddAttrs = T.RT_14,
    AffixId = 3641,
    MaxValue = 0.05,
    MinValue = 0.05,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3642] = {
    AddAttrs = T.RT_8,
    AffixId = 3642,
    MaxValue = 0.6,
    MinValue = 0.6,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [3643] = {
    AddAttrs = T.RT_20,
    AffixId = 3643,
    MaxValue = 0.25,
    MinValue = 0.25,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [110201] = {
    AddSkillLevel = {
      SkillID = {110201}
    },
    AffixDes = "S01_110201_DESC",
    AffixId = 110201,
    DescValues = {
      [1] = "$(function() for k,v in pairs(DataMgr.Buff[110231].LayerExtraBuff) do if v == 110232 then return k end end return 0 end)()$",
      [2] = "$#Buff[110232].DotDatas[1].Interval$",
      [3] = "$#CombatCondition[110212].ConditionVars.CompareBaseInt$",
      [4] = "$#SkillEffects[110265].TaskEffects[1].ComboCount$"
    },
    MaxValue = 10,
    MinValue = 10,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [150201] = {
    AddSkillLevel = {
      SkillID = {150203}
    },
    AffixDes = "EQUIP_150201_DESC",
    AffixId = 150201,
    MaxValue = 10,
    MinValue = 10,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [150202] = {
    AddSkillLevel = T.RT_45,
    AffixDes = "EQUIP_150202_DESC",
    AffixId = 150202,
    MaxValue = 10,
    MinValue = 10,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [150203] = {
    AddSkillLevel = T.RT_45,
    AffixDes = "EQUIP_150203_DESC",
    AffixId = 150203,
    DescValues = {
      [1] = "$(#SkillEffects[150246].TaskEffects[1].Rate/#SkillEffects[150214].TaskEffects[1].Rate-1)*100$%"
    },
    MaxValue = 10,
    MinValue = 10,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [150401] = {
    AffixDes = "EQUIP_150401_DESC",
    AffixId = 150401,
    DescValues = {
      [1] = "$#Buff[150432].AddAttrs[1].Rate*100$%",
      [2] = "$#PassiveEffect[150401].Vars.Skill02AttackBulletNum_Seanson0101$"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 150411,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [180101] = {
    ActivateSkills = {
      [180101] = 180112
    },
    AddSkillLevel = {
      SkillID = {180101, 180112}
    },
    AffixDes = "S01_1801_Skill01",
    AffixId = 180101,
    DescValues = {
      [1] = "$#SkillEffects[180145].TaskEffects[3].Value*100$%",
      [2] = "$#SkillEffects[180145].TaskEffects[1].Value*100$%",
      [3] = "$#SkillCreature[180101].LoopExecuteSkillEffects.Interval$",
      [4] = "$#Buff[180154].AddAttrs[1].Value*100$%",
      [5] = "$#Buff[180154].MaxLayer$",
      [6] = "$#SkillEffects[180145].TaskEffects[2].Value$"
    },
    MaxValue = 10,
    MinValue = 10,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [180102] = {
    ActivateSkills = {
      [180102] = 180123
    },
    AddSkillLevel = {
      SkillID = {180102, 180123}
    },
    AffixDes = "S01_1801_Skill02",
    AffixId = 180102,
    DescValues = {
      [1] = "$#SkillCreature[180102].LoopExecuteSkillEffects.Interval$",
      [2] = "$#SkillEffects[180143].TaskEffects[1].Rate*100$%",
      [3] = "$#Buff[180151].AddAttrs[1].Value*100$%"
    },
    MaxValue = 10,
    MinValue = 10,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [210101] = {
    AddSkillLevel = {
      SkillID = {210101}
    },
    AffixDes = "EQUIP_210101_DESC",
    AffixId = 210101,
    DescValues = {
      [1] = "$#CombatCondition[210104].ConditionVars.Prob*100$%",
      [2] = "$#SkillEffects[210141].TaskEffects[1].Rate*100$%"
    },
    MaxValue = 10,
    MinValue = 10,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [240101] = {
    AddSkillLevel = T.RT_47,
    AffixDes = "EQUIP_240101_DESC",
    AffixId = 240101,
    MaxValue = 10,
    MinValue = 10,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [240102] = {
    AddSkillLevel = T.RT_47,
    AffixDes = "EQUIP_240102_DESC",
    AffixId = 240102,
    DescValues = {
      [1] = "$#PassiveEffect[240101].Vars.S0EquipRate*100$%"
    },
    MaxValue = 10,
    MinValue = 10,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [240103] = {
    AffixDes = "EQUIP_240103_DESC",
    AffixId = 240103,
    DescValues = {
      [1] = "$#Buff[240128].AddAttrs[2].Value*100$%"
    },
    MaxValue = 1,
    MinValue = 1,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [310201] = {
    AddSkillLevel = {
      SkillID = {310202}
    },
    AffixDes = "EQUIP_310201_DESC",
    AffixId = 310201,
    DescValues = {
      [1] = "0.2",
      [2] = "$#SkillEffects[310234].TaskEffects[1].Rate*100$%"
    },
    MaxValue = 10,
    MinValue = 10,
    PassiveEffectID = 310211,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [310202] = {
    AddSkillLevel = {
      SkillID = {310203}
    },
    AffixDes = "EQUIP_310202_DESC",
    AffixId = 310202,
    DescValues = {
      [1] = "$#Buff[310224].AddAttrs[1].Value*100$%"
    },
    MaxValue = 10,
    MinValue = 10,
    PassiveEffectID = 310212,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [320301] = {
    ActivateSkills = {
      [320302] = 320312
    },
    AddSkillLevel = {
      SkillID = {320302, 320312}
    },
    AffixDes = "EQUIP_320301_DESC",
    AffixId = 320301,
    DescValues = {
      [1] = "$(#SkillEffects[320364].TaskEffects[1].Rate/#SkillEffects[320332].TaskEffects[1].Rate-1)*100$%",
      [2] = "$(#SkillEffects[320365].TaskEffects[1].Rate/#SkillEffects[320334].TaskEffects[1].Rate-1)*100$%",
      [3] = "$(#SkillEffects[320366].TaskEffects[1].Rate/#SkillEffects[320336].TaskEffects[1].Rate-1)*100$%"
    },
    MaxValue = 10,
    MinValue = 10,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [320302] = {
    AddSkillLevel = {
      SkillID = {320303}
    },
    AffixDes = "EQUIP_320302_DESC",
    AffixId = 320302,
    DescValues = {
      [1] = "$#PassiveEffect[320311].Vars.CheckSecSp$",
      [2] = "$#PassiveEffect[320311].Vars.RemoveLayers$",
      [3] = "$#SkillEffects[320391].TaskEffects[1].Rate*100$%"
    },
    MaxValue = 10,
    MinValue = 10,
    PassiveEffectID = 320311,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [420101] = {
    AddSkillLevel = {
      SkillID = {420101}
    },
    AffixDes = "S01_4201_HeavyAttack01",
    AffixId = 420101,
    DescValues = {
      [1] = "$#SkillNode[420113].CostSp$",
      [2] = "$#Buff[420116].AddAttrs[1].Value*100$%"
    },
    MaxValue = 10,
    MinValue = 10,
    PassiveEffectID = 420111,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [2030301] = {
    AffixDes = "EQUIP_2030201_DESC",
    AffixId = 2030301,
    DescValues = {
      [1] = "$#PassiveEffect[20302].Vars.AnjinRate*100$%"
    },
    MaxValue = 1,
    MinValue = 1,
    PassiveEffectID = 2030201,
    PlanId = 4,
    TotalValueLevel = 1
  },
  [2040601] = {
    ActivateSkills = {
      [2040601] = 2040603
    },
    AffixDes = "EQUIP_2040601_DESC",
    AffixId = 2040601,
    MaxValue = 1,
    MinValue = 1,
    PlanId = 4,
    TotalValueLevel = 1
  }
})
