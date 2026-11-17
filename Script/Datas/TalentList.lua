local T = {}
T.RT_1 = {AttrName = "ATK", Rate = 0.3}
T.RT_2 = {
  [0] = T.RT_1
}
T.RT_3 = {0, 0}
T.RT_4 = {AttrName = "MaxHp", Rate = 0.3}
T.RT_5 = {
  [0] = T.RT_4
}
T.RT_6 = {320, -140}
T.RT_7 = {100038}
T.RT_8 = {AttrName = "DEF", Rate = 0.3}
T.RT_9 = {
  [0] = T.RT_8
}
T.RT_10 = {160, 0}
T.RT_11 = {
  AttrName = "WeaponATKModifierRate",
  Type = "CMelee",
  Value = 0.3
}
T.RT_12 = {
  [0] = T.RT_11
}
T.RT_13 = {960, -140}
T.RT_14 = {
  AttrName = "WeaponCRIModifierRate",
  Type = "CMelee",
  Value = 0.15
}
T.RT_15 = {
  [0] = T.RT_14
}
T.RT_16 = {2560, -140}
T.RT_17 = {
  AttrName = "WeaponCRDModifierRate",
  Type = "CMelee",
  Value = 0.15
}
T.RT_18 = {
  [0] = T.RT_17
}
T.RT_19 = {2720, -140}
T.RT_20 = {
  AttrName = "TriggerProbModifierRate",
  Type = "CMelee",
  Value = 0.15
}
T.RT_21 = {
  [0] = T.RT_20
}
T.RT_22 = {960, 140}
T.RT_23 = {
  AttrName = "SkillIntensity",
  Rate = 0.6
}
T.RT_24 = {
  [0] = T.RT_23
}
T.RT_25 = {640, 140}
T.RT_26 = {100009}
T.RT_27 = {
  AttrName = "SkillEfficiency",
  Rate = 0.375
}
T.RT_28 = {
  [0] = T.RT_27
}
T.RT_29 = {800, 0}
T.RT_30 = {
  AttrName = "WeaponCRIModifierRate",
  LevelGrow = 0.05,
  Type = "CMelee",
  Value = 0
}
T.RT_31 = {
  AttrName = "WeaponCRDModifierRate",
  LevelGrow = 0.055,
  Type = "CMelee",
  Value = 0
}
T.RT_32 = {
  AttrName = "StrongValue",
  Value = 0.27
}
T.RT_33 = {
  AttrName = "SkillEfficiency",
  Rate = 0.55
}
T.RT_34 = {
  [1] = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
  [2] = "UI_SeasonTalent_UnlockWhenLv15",
  [3] = "UI_SeasonTalent_UnlockWhenLv25",
  [4] = "UI_SeasonTalent_UnlockWhenLv30"
}
T.RT_35 = {
  [1] = 1,
  [2] = 15,
  [3] = 25,
  [4] = 30
}
T.RT_36 = {100045}
T.RT_37 = {
  AttrName = "WeaponATKModifierRate",
  Type = "CRanged",
  Value = 0.3
}
T.RT_38 = {
  [0] = T.RT_37
}
T.RT_39 = {4320, 140}
T.RT_40 = {
  AttrName = "WeaponCRIModifierRate",
  Type = "CRanged",
  Value = 0.15
}
T.RT_41 = {
  [0] = T.RT_40
}
T.RT_42 = {1120, -140}
T.RT_43 = {
  AttrName = "WeaponCRDModifierRate",
  Type = "CRanged",
  Value = 0.15
}
T.RT_44 = {
  [0] = T.RT_43
}
T.RT_45 = {2720, 0}
T.RT_46 = {
  AttrName = "TriggerProbModifierRate",
  Type = "CRanged",
  Value = 0.15
}
T.RT_47 = {
  [0] = T.RT_46
}
T.RT_48 = {1120, 140}
T.RT_49 = {
  AttrName = "WeaponATKModifierRate",
  Type = "UMelee",
  Value = 0.3
}
T.RT_50 = {
  [0] = T.RT_49
}
T.RT_51 = {1280, -140}
T.RT_52 = {
  AttrName = "WeaponCRIModifierRate",
  Type = "UMelee",
  Value = 0.15
}
T.RT_53 = {
  [0] = T.RT_52
}
T.RT_54 = {2880, 0}
T.RT_55 = {100059}
T.RT_56 = {
  AttrName = "WeaponCRDModifierRate",
  Type = "UMelee",
  Value = 0.15
}
T.RT_57 = {
  [0] = T.RT_56
}
T.RT_58 = {2720, 140}
T.RT_59 = {
  AttrName = "SkillSustain",
  Rate = 0.9
}
T.RT_60 = {
  [0] = T.RT_59
}
T.RT_61 = {AttrName = "SkillRange", Rate = 0.45}
T.RT_62 = {
  [0] = T.RT_61
}
T.RT_63 = {
  AttrName = "WeaponCRIModifierRate",
  LevelGrow = 0.05,
  Type = "UMelee",
  Value = 0
}
T.RT_64 = {
  AttrName = "WeaponCRDModifierRate",
  LevelGrow = 0.055,
  Type = "UMelee",
  Value = 0
}
T.RT_65 = {
  AttrName = "DamageRate",
  Tag = "Melee",
  Value = 0.3
}
T.RT_66 = {
  AttrName = "TriggerProbModifierRate",
  Type = "UMelee",
  Value = 0.15
}
T.RT_67 = {
  [0] = T.RT_66
}
T.RT_68 = {1280, 140}
T.RT_69 = {
  AttrName = "WeaponATKModifierRate",
  Type = "URanged",
  Value = 0.3
}
T.RT_70 = {
  [0] = T.RT_69
}
T.RT_71 = {2880, 140}
T.RT_72 = {
  AttrName = "WeaponCRIModifierRate",
  Type = "URanged",
  Value = 0.15
}
T.RT_73 = {
  [0] = T.RT_72
}
T.RT_74 = {1440, -140}
T.RT_75 = {
  AttrName = "WeaponCRDModifierRate",
  Type = "URanged",
  Value = 0.15
}
T.RT_76 = {
  [0] = T.RT_75
}
T.RT_77 = {1440, 140}
T.RT_78 = {
  AttrName = "TriggerProbModifierRate",
  Type = "URanged",
  Value = 0.15
}
T.RT_79 = {
  [0] = T.RT_78
}
T.RT_80 = {3200, 0}
T.RT_81 = {
  AttrName = "EnmityValue",
  Value = 0.09
}
T.RT_82 = {
  [0] = T.RT_81
}
T.RT_83 = {
  [0] = T.RT_65
}
T.RT_84 = {
  AttrName = "WeaponCRIModifierRate",
  LevelGrow = 0.05,
  Type = "URanged",
  Value = 0
}
T.RT_85 = {
  AttrName = "WeaponCRDModifierRate",
  LevelGrow = 0.055,
  Type = "URanged",
  Value = 0
}
T.RT_86 = {
  AttrName = "DamageRate",
  Tag = "Summon",
  Value = 0.3
}
T.RT_87 = {AttrName = "MaxES", Rate = 0.3}
T.RT_88 = {
  [0] = T.RT_87
}
T.RT_89 = {320, 140}
T.RT_90 = {4000, 0}
T.RT_91 = {4320, -140}
T.RT_92 = {2880, -140}
T.RT_93 = {
  [0] = T.RT_32
}
T.RT_94 = {480, 0}
T.RT_95 = {
  [0] = T.RT_86
}
T.RT_96 = {4640, 0}
T.RT_97 = {
  AttrName = "ATK",
  LevelGrow = 0.08,
  Rate = 0
}
T.RT_98 = {
  AttrName = "DEF",
  LevelGrow = 0.13,
  Rate = 0
}
T.RT_99 = {
  AttrName = "DamageRate",
  Tag = "Skill",
  Value = 0.3
}
T.RT_100 = {
  AttrName = "DamageRate",
  Tag = "Ranged",
  Value = 0.3
}
T.RT_101 = {100077}
T.RT_102 = {5760, 0}
T.RT_103 = {4480, 0}
T.RT_104 = {100039}
T.RT_105 = {4480, 140}
T.RT_106 = {6080, -140}
T.RT_107 = {7360, 0}
T.RT_108 = {4800, -140}
T.RT_109 = {6080, 140}
T.RT_110 = {
  AttrName = "HyperTriggerRate",
  Value = 0.9
}
T.RT_111 = {
  [0] = T.RT_110
}
T.RT_112 = {4480, -140}
T.RT_113 = {4320, 0}
T.RT_114 = {
  AttrName = "WeaponATKModifierRate",
  LevelGrow = 0.11,
  Type = "CMelee",
  Value = 0
}
T.RT_115 = {
  AttrName = "TriggerProbModifierRate",
  LevelGrow = 0.05,
  Type = "CMelee",
  Value = 0
}
T.RT_116 = {AttrName = "SkillRange", Rate = 0.675}
T.RT_117 = {4800, 0}
T.RT_118 = {4800, 140}
T.RT_119 = {6240, -140}
T.RT_120 = {4960, -140}
T.RT_121 = {AttrName = "MaxSp", Rate = 0.3}
T.RT_122 = {
  [0] = T.RT_121
}
T.RT_123 = {
  [0] = T.RT_100
}
T.RT_124 = {3040, 0}
T.RT_125 = {
  AttrName = "WeaponATKModifierRate",
  LevelGrow = 0.11,
  Type = "CRanged",
  Value = 0
}
T.RT_126 = {
  AttrName = "TriggerProbModifierRate",
  LevelGrow = 0.05,
  Type = "CRanged",
  Value = 0
}
T.RT_127 = {100032}
T.RT_128 = {8320, -140}
T.RT_129 = {8320, 140}
T.RT_130 = {5600, 0}
T.RT_131 = {6560, 0}
T.RT_132 = {2560, 140}
T.RT_133 = {
  AttrName = "WeaponATKModifierRate",
  LevelGrow = 0.11,
  Type = "URanged",
  Value = 0
}
T.RT_134 = {
  AttrName = "TriggerProbModifierRate",
  LevelGrow = 0.05,
  Type = "URanged",
  Value = 0
}
T.RT_135 = {100064}
T.RT_136 = {6080, 0}
T.RT_137 = {7680, 0}
T.RT_138 = {7840, 0}
T.RT_139 = {6240, 0}
T.RT_140 = {4960, 140}
T.RT_141 = {2080, 0}
T.RT_142 = {6400, -140}
T.RT_143 = {640, -140}
T.RT_144 = {
  AttrName = "MaxHp",
  LevelGrow = 0.08,
  Rate = 0
}
T.RT_145 = {
  AttrName = "MaxES",
  LevelGrow = 0.13,
  Rate = 0
}
T.RT_146 = {
  AttrName = "StrongValue",
  Value = 0.54
}
T.RT_147 = {8000, -140}
T.RT_148 = {6400, 140}
T.RT_149 = {8000, 140}
T.RT_150 = {
  AttrName = "WeaponCRIModifierRate",
  LevelGrow = 0.05,
  Type = "CRanged",
  Value = 0
}
T.RT_151 = {
  AttrName = "WeaponCRDModifierRate",
  LevelGrow = 0.055,
  Type = "CRanged",
  Value = 0
}
T.RT_152 = {6240, 140}
T.RT_153 = {6560, -140}
T.RT_154 = {6560, 140}
T.RT_155 = {8160, -140}
T.RT_156 = {8160, 140}
T.RT_157 = {7520, 0}
T.RT_158 = {8320, 0}
T.RT_159 = {
  AttrName = "WeaponATKModifierRate",
  LevelGrow = 0.11,
  Type = "UMelee",
  Value = 0
}
T.RT_160 = {
  AttrName = "TriggerProbModifierRate",
  LevelGrow = 0.05,
  Type = "UMelee",
  Value = 0
}
T.RT_161 = {480, -140}
T.RT_162 = {480, 140}
T.RT_163 = {2240, -140}
T.RT_164 = {100149}
T.RT_165 = {2240, 140}
T.RT_166 = {100119}
T.RT_167 = {
  AttrName = "SkillIntensity",
  Rate = 0.9
}
T.RT_168 = {6800, -140}
T.RT_169 = {100147}
T.RT_170 = {2560, 0}
T.RT_171 = {4160, -140}
T.RT_172 = {100139}
T.RT_173 = {4640, 140}
T.RT_174 = {6800, 140}
T.RT_175 = {1120, 0}
T.RT_176 = {3040, -140}
T.RT_177 = {4640, -140}
T.RT_178 = {1920, 0}
T.RT_179 = {
  AttrName = "HyperTriggerRate",
  Value = 1.4
}
T.RT_180 = {6400, 0}
T.RT_181 = {3840, 0}
T.RT_182 = {7520, 140}
T.RT_183 = {100199}
T.RT_184 = {3680, 0}
T.RT_185 = {3440, -140}
T.RT_186 = {100135}
T.RT_187 = {5440, 0}
T.RT_188 = {5920, -140}
T.RT_189 = {4160, 140}
T.RT_190 = {7040, 0}
T.RT_191 = {
  [0] = T.RT_99
}
T.RT_192 = {2400, 0}
T.RT_193 = {100141}
T.RT_194 = {3200, -140}
T.RT_195 = {100174}
T.RT_196 = {7840, -140}
T.RT_197 = {7840, 140}
T.RT_198 = {7200, 0}
T.RT_199 = {100159}
T.RT_200 = {5920, 140}
T.RT_201 = {3440, 140}
T.RT_202 = {3040, 140}
T.RT_203 = {3200, 140}
T.RT_204 = {7360, 140}
T.RT_205 = {7520, -140}
T.RT_206 = {7360, -140}
T.RT_207 = {
  AttrName = "MaxSp",
  LevelGrow = 0.13,
  Rate = 0
}
T.RT_208 = {100208}
T.RT_209 = {100259}
T.RT_210 = {100229}
T.RT_211 = {
  AttrName = "EnmityValue",
  Value = 0.18
}
T.RT_212 = {100233}
T.RT_213 = {100227}
T.RT_214 = {100298}
T.RT_215 = {
  AttrName = "SkillSustain",
  Rate = 1.35
}
T.RT_216 = {100243}
T.RT_217 = {100267}
T.RT_218 = {100289}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("TalentList", {
  [100001] = {
    AddAttrs = T.RT_2,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = T.RT_3,
    Name = "Title_Talent_100001",
    TalentID = 100001,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100003}
  },
  [100002] = {
    AddAttrs = T.RT_5,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = T.RT_6,
    Name = "Title_Talent_100002",
    TalentID = 100002,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = T.RT_7
  },
  [100003] = {
    AddAttrs = T.RT_9,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DEFUP",
    IconLoc = T.RT_10,
    Name = "Title_Talent_100003",
    TalentID = 100003,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100002, 100031}
  },
  [100004] = {
    AddAttrs = T.RT_12,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = T.RT_13,
    Name = "Title_Talent_100004",
    TalentID = 100004,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100012}
  },
  [100005] = {
    AddAttrs = T.RT_15,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_16,
    Name = "Title_Talent_100005",
    TalentID = 100005,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100006}
  },
  [100006] = {
    AddAttrs = T.RT_18,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_19,
    Name = "Title_Talent_100006",
    TalentID = 100006,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100037}
  },
  [100007] = {
    AddAttrs = T.RT_21,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_22,
    Name = "Title_Talent_100007",
    TalentID = 100007,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100014}
  },
  [100008] = {
    AddAttrs = T.RT_24,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillIntensityUP",
    IconLoc = T.RT_25,
    Name = "Title_Talent_100008",
    TalentID = 100008,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = T.RT_26
  },
  [100009] = {
    AddAttrs = T.RT_28,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillEfficiencyUP",
    IconLoc = T.RT_29,
    Name = "Title_Talent_100009",
    TalentID = 100009,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {100004, 100007}
  },
  [100010] = {
    AddAttrs = {
      [0] = T.RT_30,
      [1] = T.RT_31,
      [2] = T.RT_32,
      [3] = T.RT_23,
      [4] = T.RT_33
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = {7120, -140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100010",
    TalentID = 100010,
    TalentLevelMax = 30,
    TalentTree = 1,
    TalentType = 4,
    UnLock = T.RT_36
  },
  [100011] = {
    AddAttrs = T.RT_38,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = T.RT_39,
    Name = "Title_Talent_100011",
    TalentID = 100011,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100043}
  },
  [100012] = {
    AddAttrs = T.RT_41,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_42,
    Name = "Title_Talent_100012",
    TalentID = 100012,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100015}
  },
  [100013] = {
    AddAttrs = T.RT_44,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_45,
    Name = "Title_Talent_100013",
    TalentID = 100013,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100016}
  },
  [100014] = {
    AddAttrs = T.RT_47,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_48,
    Name = "Title_Talent_100014",
    TalentID = 100014,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100021}
  },
  [100015] = {
    AddAttrs = T.RT_50,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = T.RT_51,
    Name = "Title_Talent_100015",
    TalentID = 100015,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100023}
  },
  [100016] = {
    AddAttrs = T.RT_53,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_54,
    Name = "Title_Talent_100016",
    TalentID = 100016,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = T.RT_55
  },
  [100017] = {
    AddAttrs = T.RT_57,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_58,
    Name = "Title_Talent_100017",
    TalentID = 100017,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100022}
  },
  [100018] = {
    AddAttrs = T.RT_60,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillSustainUP",
    IconLoc = {2240, 0},
    Name = "Title_Talent_100018",
    TalentID = 100018,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {100019, 100027}
  },
  [100019] = {
    AddAttrs = T.RT_62,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillRangeUP",
    IconLoc = {2400, 140},
    Name = "Title_Talent_100019",
    TalentID = 100019,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {100069}
  },
  [100020] = {
    AddAttrs = {
      [0] = T.RT_63,
      [1] = T.RT_64,
      [2] = T.RT_65,
      [3] = T.RT_27,
      [4] = {
        AttrName = "DamageRate",
        Tag = "Summon",
        Value = 0.9
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = {8880, -140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100020",
    TalentID = 100020,
    TalentLevelMax = 30,
    TalentTree = 1,
    TalentType = 4
  },
  [100021] = {
    AddAttrs = T.RT_67,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_68,
    Name = "Title_Talent_100021",
    TalentID = 100021,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100024}
  },
  [100022] = {
    AddAttrs = T.RT_70,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = T.RT_71,
    Name = "Title_Talent_100022",
    TalentID = 100022,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = T.RT_55
  },
  [100023] = {
    AddAttrs = T.RT_73,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_74,
    Name = "Title_Talent_100023",
    TalentID = 100023,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100056}
  },
  [100024] = {
    AddAttrs = T.RT_76,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_77,
    Name = "Title_Talent_100024",
    TalentID = 100024,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100026}
  },
  [100025] = {
    AddAttrs = T.RT_79,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_80,
    Name = "Title_Talent_100025",
    TalentID = 100025,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100085, 100086}
  },
  [100026] = {
    AddAttrs = T.RT_2,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = {1600, 140},
    Name = "Title_Talent_100026",
    TalentID = 100026,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100050}
  },
  [100027] = {
    AddAttrs = T.RT_5,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = {2400, -140},
    Name = "Title_Talent_100027",
    TalentID = 100027,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100005}
  },
  [100028] = {
    AddAttrs = T.RT_82,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Berserker",
    IconLoc = {4160, 0},
    Name = "Title_Talent_100028",
    TalentID = 100028,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {
      100011,
      100035,
      100049
    }
  },
  [100029] = {
    AddAttrs = T.RT_83,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = {8480, 140},
    Name = "Title_Talent_100029",
    TalentID = 100029,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {100074}
  },
  [100030] = {
    AddAttrs = {
      [0] = T.RT_84,
      [1] = T.RT_85,
      [2] = T.RT_86,
      [3] = T.RT_61,
      [4] = {
        AttrName = "DamageRate",
        RateZone = "Almighty",
        Value = 0.15
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = {8880, 140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100030",
    TalentID = 100030,
    TalentLevelMax = 30,
    TalentTree = 1,
    TalentType = 4
  },
  [100031] = {
    AddAttrs = T.RT_88,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ESUP",
    IconLoc = T.RT_89,
    Name = "Title_Talent_100031",
    TalentID = 100031,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = T.RT_7
  },
  [100032] = {
    AddAttrs = T.RT_12,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = T.RT_90,
    Name = "Title_Talent_100032",
    TalentID = 100032,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100028}
  },
  [100033] = {
    AddAttrs = T.RT_15,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = {5120, 0},
    Name = "Title_Talent_100033",
    TalentID = 100033,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100070, 100080}
  },
  [100034] = {
    AddAttrs = T.RT_18,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = {5120, 140},
    Name = "Title_Talent_100034",
    TalentID = 100034,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100080}
  },
  [100035] = {
    AddAttrs = T.RT_21,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_91,
    Name = "Title_Talent_100035",
    TalentID = 100035,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100048}
  },
  [100036] = {
    AddAttrs = T.RT_38,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = {8480, -140},
    Name = "Title_Talent_100036",
    TalentID = 100036,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100066}
  },
  [100037] = {
    AddAttrs = T.RT_41,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_92,
    Name = "Title_Talent_100037",
    TalentID = 100037,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = T.RT_55
  },
  [100038] = {
    AddAttrs = T.RT_93,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Morale",
    IconLoc = T.RT_94,
    Name = "Title_Talent_100038",
    TalentID = 100038,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {100008, 100079}
  },
  [100039] = {
    AddAttrs = T.RT_95,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_96,
    Name = "Title_Talent_100039",
    TalentID = 100039,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {
      100046,
      100051,
      100052
    }
  },
  [100040] = {
    AddAttrs = {
      [0] = T.RT_97,
      [1] = T.RT_98,
      [2] = T.RT_99,
      [3] = T.RT_100,
      [4] = T.RT_33
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = {1840, -140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100040",
    TalentID = 100040,
    TalentLevelMax = 30,
    TalentTree = 1,
    TalentType = 4,
    UnLock = T.RT_101
  },
  [100041] = {
    AddAttrs = T.RT_44,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_102,
    Name = "Title_Talent_100041",
    TalentID = 100041,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100058}
  },
  [100042] = {
    AddAttrs = T.RT_47,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_103,
    Name = "Title_Talent_100042",
    TalentID = 100042,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = T.RT_104
  },
  [100043] = {
    AddAttrs = T.RT_50,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = T.RT_105,
    Name = "Title_Talent_100043",
    TalentID = 100043,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = T.RT_104
  },
  [100044] = {
    AddAttrs = T.RT_53,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_106,
    Name = "Title_Talent_100044",
    TalentID = 100044,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100053}
  },
  [100045] = {
    AddAttrs = T.RT_57,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_107,
    Name = "Title_Talent_100045",
    TalentID = 100045,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100098}
  },
  [100046] = {
    AddAttrs = T.RT_67,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_108,
    Name = "Title_Talent_100046",
    TalentID = 100046,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100054}
  },
  [100047] = {
    AddAttrs = T.RT_70,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = T.RT_109,
    Name = "Title_Talent_100047",
    TalentID = 100047,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100093}
  },
  [100048] = {
    AddAttrs = T.RT_111,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Chongying",
    IconLoc = T.RT_112,
    Name = "Title_Talent_100048",
    TalentID = 100048,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = T.RT_104
  },
  [100049] = {
    AddAttrs = T.RT_60,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillSustainUP",
    IconLoc = T.RT_113,
    Name = "Title_Talent_100049",
    TalentID = 100049,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {100042}
  },
  [100050] = {
    AddAttrs = {
      [0] = T.RT_114,
      [1] = T.RT_115,
      [2] = T.RT_65,
      [3] = T.RT_59,
      [4] = T.RT_116
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = {1840, 140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100050",
    TalentID = 100050,
    TalentLevelMax = 30,
    TalentTree = 1,
    TalentType = 4,
    UnLock = T.RT_101
  },
  [100051] = {
    AddAttrs = T.RT_73,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_117,
    Name = "Title_Talent_100051",
    TalentID = 100051,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100091}
  },
  [100052] = {
    AddAttrs = T.RT_76,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_118,
    Name = "Title_Talent_100052",
    TalentID = 100052,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100076}
  },
  [100053] = {
    AddAttrs = T.RT_79,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_119,
    Name = "Title_Talent_100053",
    TalentID = 100053,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100078}
  },
  [100054] = {
    AddAttrs = T.RT_2,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = T.RT_120,
    Name = "Title_Talent_100054",
    TalentID = 100054,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100092}
  },
  [100055] = {
    AddAttrs = T.RT_5,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = {3520, -140},
    Name = "Title_Talent_100055",
    TalentID = 100055,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100060}
  },
  [100056] = {
    AddAttrs = T.RT_122,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_MaxSpUP",
    IconLoc = {1600, -140},
    Name = "Title_Talent_100056",
    TalentID = 100056,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100040}
  },
  [100057] = {
    AddAttrs = T.RT_12,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = {6720, -140},
    Name = "Title_Talent_100057",
    TalentID = 100057,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100081}
  },
  [100058] = {
    AddAttrs = T.RT_82,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Berserker",
    IconLoc = {5920, 0},
    Name = "Title_Talent_100058",
    TalentID = 100058,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {
      100044,
      100047,
      100071
    }
  },
  [100059] = {
    AddAttrs = T.RT_123,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_124,
    Name = "Title_Talent_100059",
    TalentID = 100059,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {100025}
  },
  [100060] = {
    AddAttrs = {
      [0] = T.RT_125,
      [1] = T.RT_126,
      [2] = T.RT_81,
      [3] = T.RT_23,
      [4] = {
        AttrName = "StrongValue",
        Value = 0.45
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = {3760, -140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100060",
    TalentID = 100060,
    TalentLevelMax = 30,
    TalentTree = 1,
    TalentType = 4,
    UnLock = T.RT_127
  },
  [100061] = {
    AddAttrs = T.RT_15,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_128,
    Name = "Title_Talent_100061",
    TalentID = 100061,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100036}
  },
  [100062] = {
    AddAttrs = T.RT_18,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_129,
    Name = "Title_Talent_100062",
    TalentID = 100062,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100029}
  },
  [100063] = {
    AddAttrs = T.RT_21,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = {6720, 140},
    Name = "Title_Talent_100063",
    TalentID = 100063,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100067}
  },
  [100064] = {
    AddAttrs = T.RT_41,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_130,
    Name = "Title_Talent_100064",
    TalentID = 100064,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100041}
  },
  [100065] = {
    AddAttrs = T.RT_47,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = {8480, 0},
    Name = "Title_Talent_100065",
    TalentID = 100065,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100082}
  },
  [100066] = {
    AddAttrs = T.RT_50,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = {8640, -140},
    Name = "Title_Talent_100066",
    TalentID = 100066,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100020}
  },
  [100067] = {
    AddAttrs = T.RT_53,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = {6880, 140},
    Name = "Title_Talent_100067",
    TalentID = 100067,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100090}
  },
  [100068] = {
    AddAttrs = T.RT_95,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_131,
    Name = "Title_Talent_100068",
    TalentID = 100068,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {100057, 100063}
  },
  [100069] = {
    AddAttrs = T.RT_111,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Chongying",
    IconLoc = T.RT_132,
    Name = "Title_Talent_100069",
    TalentID = 100069,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {100013, 100017}
  },
  [100070] = {
    AddAttrs = {
      [0] = T.RT_133,
      [1] = T.RT_134,
      [2] = T.RT_100,
      [3] = T.RT_23,
      [4] = {
        AttrName = "DamageRate",
        Tag = "Skill",
        Value = 0.9
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = {5360, -140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100070",
    TalentID = 100070,
    TalentLevelMax = 30,
    TalentTree = 1,
    TalentType = 4,
    UnLock = T.RT_135
  },
  [100071] = {
    AddAttrs = T.RT_67,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_136,
    Name = "Title_Talent_100071",
    TalentID = 100071,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100075}
  },
  [100072] = {
    AddAttrs = T.RT_73,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_137,
    Name = "Title_Talent_100072",
    TalentID = 100072,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100073}
  },
  [100073] = {
    AddAttrs = T.RT_76,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_138,
    Name = "Title_Talent_100073",
    TalentID = 100073,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100083, 100089}
  },
  [100074] = {
    AddAttrs = T.RT_79,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = {8640, 140},
    Name = "Title_Talent_100074",
    TalentID = 100074,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100030}
  },
  [100075] = {
    AddAttrs = T.RT_2,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = T.RT_139,
    Name = "Title_Talent_100075",
    TalentID = 100075,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100078, 100088}
  },
  [100076] = {
    AddAttrs = T.RT_5,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = T.RT_140,
    Name = "Title_Talent_100076",
    TalentID = 100076,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100034}
  },
  [100077] = {
    AddAttrs = T.RT_122,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_MaxSpUP",
    IconLoc = T.RT_141,
    Name = "Title_Talent_100077",
    TalentID = 100077,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100018}
  },
  [100078] = {
    AddAttrs = T.RT_60,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillSustainUP",
    IconLoc = T.RT_142,
    Name = "Title_Talent_100078",
    TalentID = 100078,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {100068, 100094}
  },
  [100079] = {
    AddAttrs = T.RT_82,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Berserker",
    IconLoc = T.RT_143,
    Name = "Title_Talent_100079",
    TalentID = 100079,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = T.RT_26
  },
  [100080] = {
    AddAttrs = {
      [0] = T.RT_144,
      [1] = T.RT_145,
      [2] = T.RT_99,
      [3] = T.RT_146,
      [4] = T.RT_116
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = {5360, 140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100080",
    TalentID = 100080,
    TalentLevelMax = 30,
    TalentTree = 1,
    TalentType = 4,
    UnLock = T.RT_135
  },
  [100081] = {
    AddAttrs = T.RT_41,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = {6880, -140},
    Name = "Title_Talent_100081",
    TalentID = 100081,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100010}
  },
  [100082] = {
    AddAttrs = T.RT_67,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = {8640, 0},
    Name = "Title_Talent_100082",
    TalentID = 100082,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100020, 100030}
  },
  [100083] = {
    AddAttrs = T.RT_2,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = T.RT_147,
    Name = "Title_Talent_100083",
    TalentID = 100083,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100084, 100096}
  },
  [100084] = {
    AddAttrs = T.RT_5,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = {8160, 0},
    Name = "Title_Talent_100084",
    TalentID = 100084,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100099}
  },
  [100085] = {
    AddAttrs = T.RT_122,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_MaxSpUP",
    IconLoc = {3360, -140},
    Name = "Title_Talent_100085",
    TalentID = 100085,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100055}
  },
  [100086] = {
    AddAttrs = T.RT_122,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_MaxSpUP",
    IconLoc = {3360, 140},
    Name = "Title_Talent_100086",
    TalentID = 100086,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100087}
  },
  [100087] = {
    AddAttrs = T.RT_122,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_MaxSpUP",
    IconLoc = {3520, 140},
    Name = "Title_Talent_100087",
    TalentID = 100087,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100100}
  },
  [100088] = {
    AddAttrs = T.RT_123,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_148,
    Name = "Title_Talent_100088",
    TalentID = 100088,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {100068, 100095}
  },
  [100089] = {
    AddAttrs = T.RT_111,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Chongying",
    IconLoc = T.RT_149,
    Name = "Title_Talent_100089",
    TalentID = 100089,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {100084, 100097}
  },
  [100090] = {
    AddAttrs = {
      [0] = T.RT_150,
      [1] = T.RT_151,
      [2] = T.RT_99,
      [3] = T.RT_23,
      [4] = {
        AttrName = "EnmityValue",
        Value = 0.15
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = {7120, 140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100090",
    TalentID = 100090,
    TalentLevelMax = 30,
    TalentTree = 1,
    TalentType = 4,
    UnLock = T.RT_36
  },
  [100091] = {
    AddAttrs = T.RT_122,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_MaxSpUP",
    IconLoc = {4960, 0},
    Name = "Title_Talent_100091",
    TalentID = 100091,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100033}
  },
  [100092] = {
    AddAttrs = T.RT_122,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_MaxSpUP",
    IconLoc = {5120, -140},
    Name = "Title_Talent_100092",
    TalentID = 100092,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100070}
  },
  [100093] = {
    AddAttrs = T.RT_122,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_MaxSpUP",
    IconLoc = T.RT_152,
    Name = "Title_Talent_100093",
    TalentID = 100093,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100088}
  },
  [100094] = {
    AddAttrs = T.RT_122,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_MaxSpUP",
    IconLoc = T.RT_153,
    Name = "Title_Talent_100094",
    TalentID = 100094,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100057}
  },
  [100095] = {
    AddAttrs = T.RT_122,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_MaxSpUP",
    IconLoc = T.RT_154,
    Name = "Title_Talent_100095",
    TalentID = 100095,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100063}
  },
  [100096] = {
    AddAttrs = T.RT_122,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_MaxSpUP",
    IconLoc = T.RT_155,
    Name = "Title_Talent_100096",
    TalentID = 100096,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100061}
  },
  [100097] = {
    AddAttrs = T.RT_122,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_MaxSpUP",
    IconLoc = T.RT_156,
    Name = "Title_Talent_100097",
    TalentID = 100097,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 2,
    UnLock = {100062}
  },
  [100098] = {
    AddAttrs = T.RT_60,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillSustainUP",
    IconLoc = T.RT_157,
    Name = "Title_Talent_100098",
    TalentID = 100098,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {100072}
  },
  [100099] = {
    AddAttrs = T.RT_123,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_158,
    Name = "Title_Talent_100099",
    TalentID = 100099,
    TalentLevelMax = 1,
    TalentTree = 1,
    TalentType = 3,
    UnLock = {100065}
  },
  [100100] = {
    AddAttrs = {
      [0] = T.RT_159,
      [1] = T.RT_160,
      [2] = T.RT_100,
      [3] = T.RT_110,
      [4] = {
        AttrName = "DamageRate",
        Tag = "Melee",
        Value = 0.9
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = {3760, 140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100100",
    TalentID = 100100,
    TalentLevelMax = 30,
    TalentTree = 1,
    TalentType = 4,
    UnLock = T.RT_127
  },
  [100101] = {
    AddAttrs = T.RT_2,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = T.RT_10,
    Name = "Title_Talent_100101",
    TalentID = 100101,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100127, 100138}
  },
  [100102] = {
    AddAttrs = T.RT_9,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DEFUP",
    IconLoc = T.RT_3,
    Name = "Title_Talent_100102",
    TalentID = 100102,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100101}
  },
  [100103] = {
    AddAttrs = T.RT_5,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = T.RT_161,
    Name = "Title_Talent_100103",
    TalentID = 100103,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100109}
  },
  [100104] = {
    AddAttrs = T.RT_12,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = T.RT_162,
    Name = "Title_Talent_100104",
    TalentID = 100104,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100107}
  },
  [100105] = {
    AddAttrs = T.RT_15,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_163,
    Name = "Title_Talent_100105",
    TalentID = 100105,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = T.RT_164
  },
  [100106] = {
    AddAttrs = T.RT_18,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_165,
    Name = "Title_Talent_100106",
    TalentID = 100106,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = T.RT_164
  },
  [100107] = {
    AddAttrs = T.RT_21,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_25,
    Name = "Title_Talent_100107",
    TalentID = 100107,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = T.RT_166
  },
  [100108] = {
    AddAttrs = T.RT_24,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillIntensityUP",
    IconLoc = T.RT_117,
    Name = "Title_Talent_100108",
    TalentID = 100108,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {100137, 100161}
  },
  [100109] = {
    AddAttrs = T.RT_28,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillEfficiencyUP",
    IconLoc = T.RT_143,
    Name = "Title_Talent_100109",
    TalentID = 100109,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = T.RT_166
  },
  [100110] = {
    AddAttrs = {
      [0] = T.RT_30,
      [1] = T.RT_31,
      [2] = T.RT_81,
      [3] = T.RT_61,
      [4] = T.RT_167
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_168,
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100110",
    TalentID = 100110,
    TalentLevelMax = 30,
    TalentTree = 2,
    TalentType = 4,
    UnLock = T.RT_169
  },
  [100111] = {
    AddAttrs = T.RT_38,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = T.RT_13,
    Name = "Title_Talent_100111",
    TalentID = 100111,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100116, 100121}
  },
  [100112] = {
    AddAttrs = T.RT_41,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_170,
    Name = "Title_Talent_100112",
    TalentID = 100112,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100117}
  },
  [100113] = {
    AddAttrs = T.RT_44,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_132,
    Name = "Title_Talent_100113",
    TalentID = 100113,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100123}
  },
  [100114] = {
    AddAttrs = T.RT_47,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_22,
    Name = "Title_Talent_100114",
    TalentID = 100114,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100121, 100122}
  },
  [100115] = {
    AddAttrs = T.RT_50,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = T.RT_171,
    Name = "Title_Talent_100115",
    TalentID = 100115,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100151}
  },
  [100116] = {
    AddAttrs = T.RT_53,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_42,
    Name = "Title_Talent_100116",
    TalentID = 100116,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100125}
  },
  [100117] = {
    AddAttrs = T.RT_57,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_45,
    Name = "Title_Talent_100117",
    TalentID = 100117,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = T.RT_172
  },
  [100118] = {
    AddAttrs = T.RT_60,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillSustainUP",
    IconLoc = T.RT_173,
    Name = "Title_Talent_100118",
    TalentID = 100118,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {100108, 100193}
  },
  [100119] = {
    AddAttrs = T.RT_62,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillRangeUP",
    IconLoc = T.RT_29,
    Name = "Title_Talent_100119",
    TalentID = 100119,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {100111, 100114}
  },
  [100120] = {
    AddAttrs = {
      [0] = T.RT_150,
      [1] = T.RT_151,
      [2] = T.RT_100,
      [3] = T.RT_59,
      [4] = {
        AttrName = "StrongValue",
        Value = 0.9
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_174,
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100120",
    TalentID = 100120,
    TalentLevelMax = 30,
    TalentTree = 2,
    TalentType = 4,
    UnLock = T.RT_169
  },
  [100121] = {
    AddAttrs = T.RT_67,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_175,
    Name = "Title_Talent_100121",
    TalentID = 100121,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100155}
  },
  [100122] = {
    AddAttrs = T.RT_70,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = T.RT_48,
    Name = "Title_Talent_100122",
    TalentID = 100122,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100131}
  },
  [100123] = {
    AddAttrs = T.RT_73,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_58,
    Name = "Title_Talent_100123",
    TalentID = 100123,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = T.RT_172
  },
  [100124] = {
    AddAttrs = T.RT_76,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_176,
    Name = "Title_Talent_100124",
    TalentID = 100124,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100156}
  },
  [100125] = {
    AddAttrs = T.RT_79,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_51,
    Name = "Title_Talent_100125",
    TalentID = 100125,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100160}
  },
  [100126] = {
    AddAttrs = T.RT_2,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = T.RT_124,
    Name = "Title_Talent_100126",
    TalentID = 100126,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100156, 100187}
  },
  [100127] = {
    AddAttrs = T.RT_9,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DEFUP",
    IconLoc = T.RT_6,
    Name = "Title_Talent_100127",
    TalentID = 100127,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100103, 100148}
  },
  [100128] = {
    AddAttrs = T.RT_93,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Morale",
    IconLoc = T.RT_177,
    Name = "Title_Talent_100128",
    TalentID = 100128,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {100108, 100192}
  },
  [100129] = {
    AddAttrs = T.RT_82,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Berserker",
    IconLoc = T.RT_178,
    Name = "Title_Talent_100129",
    TalentID = 100129,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {100184}
  },
  [100130] = {
    AddAttrs = {
      [0] = T.RT_84,
      [1] = T.RT_85,
      [2] = T.RT_100,
      [3] = T.RT_61,
      [4] = T.RT_179
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = {8240, 140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100130",
    TalentID = 100130,
    TalentLevelMax = 30,
    TalentTree = 2,
    TalentType = 4
  },
  [100131] = {
    AddAttrs = T.RT_5,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = T.RT_68,
    Name = "Title_Talent_100131",
    TalentID = 100131,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100170}
  },
  [100132] = {
    AddAttrs = T.RT_12,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = T.RT_180,
    Name = "Title_Talent_100132",
    TalentID = 100132,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100165}
  },
  [100133] = {
    AddAttrs = T.RT_15,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_181,
    Name = "Title_Talent_100133",
    TalentID = 100133,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100136, 100142}
  },
  [100134] = {
    AddAttrs = T.RT_18,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_182,
    Name = "Title_Talent_100134",
    TalentID = 100134,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = T.RT_183
  },
  [100135] = {
    AddAttrs = T.RT_21,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_184,
    Name = "Title_Talent_100135",
    TalentID = 100135,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100133}
  },
  [100136] = {
    AddAttrs = T.RT_38,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = {4000, -140},
    Name = "Title_Talent_100136",
    TalentID = 100136,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100115}
  },
  [100137] = {
    AddAttrs = T.RT_41,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_140,
    Name = "Title_Talent_100137",
    TalentID = 100137,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100200}
  },
  [100138] = {
    AddAttrs = T.RT_83,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_89,
    Name = "Title_Talent_100138",
    TalentID = 100138,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {100104, 100148}
  },
  [100139] = {
    AddAttrs = T.RT_123,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_54,
    Name = "Title_Talent_100139",
    TalentID = 100139,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {
      100124,
      100126,
      100186
    }
  },
  [100140] = {
    AddAttrs = {
      [0] = T.RT_125,
      [1] = T.RT_126,
      [2] = T.RT_100,
      [3] = T.RT_59,
      [4] = {
        AttrName = "DamageRate",
        Tag = "Summon",
        Value = 0.45
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = T.RT_185,
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100140",
    TalentID = 100140,
    TalentLevelMax = 30,
    TalentTree = 2,
    TalentType = 4,
    UnLock = T.RT_186
  },
  [100141] = {
    AddAttrs = T.RT_44,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_187,
    Name = "Title_Talent_100141",
    TalentID = 100141,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100178}
  },
  [100142] = {
    AddAttrs = T.RT_47,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = {4000, 140},
    Name = "Title_Talent_100142",
    TalentID = 100142,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100146}
  },
  [100143] = {
    AddAttrs = T.RT_50,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = T.RT_138,
    Name = "Title_Talent_100143",
    TalentID = 100143,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100152, 100181}
  },
  [100144] = {
    AddAttrs = T.RT_53,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_19,
    Name = "Title_Talent_100144",
    TalentID = 100144,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = T.RT_172
  },
  [100145] = {
    AddAttrs = T.RT_57,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_188,
    Name = "Title_Talent_100145",
    TalentID = 100145,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100173}
  },
  [100146] = {
    AddAttrs = T.RT_67,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_189,
    Name = "Title_Talent_100146",
    TalentID = 100146,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100153}
  },
  [100147] = {
    AddAttrs = T.RT_70,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = T.RT_190,
    Name = "Title_Talent_100147",
    TalentID = 100147,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100168}
  },
  [100148] = {
    AddAttrs = T.RT_191,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_94,
    Name = "Title_Talent_100148",
    TalentID = 100148,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {100107, 100109}
  },
  [100149] = {
    AddAttrs = T.RT_111,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Chongying",
    IconLoc = T.RT_192,
    Name = "Title_Talent_100149",
    TalentID = 100149,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {
      100112,
      100113,
      100169
    }
  },
  [100150] = {
    AddAttrs = {
      [0] = T.RT_133,
      [1] = T.RT_134,
      [2] = T.RT_110,
      [3] = T.RT_59,
      [4] = {
        AttrName = "DamageRate",
        Tag = "Ranged",
        Value = 0.45
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = {5200, -140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100150",
    TalentID = 100150,
    TalentLevelMax = 30,
    TalentTree = 2,
    TalentType = 4,
    UnLock = T.RT_193
  },
  [100151] = {
    AddAttrs = T.RT_73,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_91,
    Name = "Title_Talent_100151",
    TalentID = 100151,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100154, 100158}
  },
  [100152] = {
    AddAttrs = T.RT_76,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_149,
    Name = "Title_Talent_100152",
    TalentID = 100152,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100130}
  },
  [100153] = {
    AddAttrs = T.RT_79,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_39,
    Name = "Title_Talent_100153",
    TalentID = 100153,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100158, 100191}
  },
  [100154] = {
    AddAttrs = T.RT_2,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = T.RT_112,
    Name = "Title_Talent_100154",
    TalentID = 100154,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100128}
  },
  [100155] = {
    AddAttrs = T.RT_9,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DEFUP",
    IconLoc = {1280, 0},
    Name = "Title_Talent_100155",
    TalentID = 100155,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100160, 100170}
  },
  [100156] = {
    AddAttrs = T.RT_5,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = T.RT_194,
    Name = "Title_Talent_100156",
    TalentID = 100156,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100140}
  },
  [100157] = {
    AddAttrs = T.RT_15,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_157,
    Name = "Title_Talent_100157",
    TalentID = 100157,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = T.RT_183
  },
  [100158] = {
    AddAttrs = T.RT_28,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillEfficiencyUP",
    IconLoc = T.RT_103,
    Name = "Title_Talent_100158",
    TalentID = 100158,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {100118, 100128}
  },
  [100159] = {
    AddAttrs = T.RT_62,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillRangeUP",
    IconLoc = T.RT_139,
    Name = "Title_Talent_100159",
    TalentID = 100159,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {
      100132,
      100176,
      100195
    }
  },
  [100160] = {
    AddAttrs = {
      [0] = T.RT_97,
      [1] = T.RT_145,
      [2] = T.RT_86,
      [3] = T.RT_146,
      [4] = T.RT_179
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = {1520, -140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100160",
    TalentID = 100160,
    TalentLevelMax = 30,
    TalentTree = 2,
    TalentType = 4,
    UnLock = T.RT_195
  },
  [100161] = {
    AddAttrs = T.RT_21,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_120,
    Name = "Title_Talent_100161",
    TalentID = 100161,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100150}
  },
  [100162] = {
    AddAttrs = T.RT_38,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = T.RT_153,
    Name = "Title_Talent_100162",
    TalentID = 100162,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100110}
  },
  [100163] = {
    AddAttrs = T.RT_41,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = {7520, 280},
    Name = "Title_Talent_100163",
    TalentID = 100163,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = T.RT_183
  },
  [100164] = {
    AddAttrs = T.RT_44,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_196,
    Name = "Title_Talent_100164",
    TalentID = 100164,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100181}
  },
  [100165] = {
    AddAttrs = T.RT_47,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_131,
    Name = "Title_Talent_100165",
    TalentID = 100165,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100110, 100120}
  },
  [100166] = {
    AddAttrs = T.RT_53,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = {5920, -280},
    Name = "Title_Talent_100166",
    TalentID = 100166,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100172}
  },
  [100167] = {
    AddAttrs = T.RT_67,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_197,
    Name = "Title_Talent_100167",
    TalentID = 100167,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100152}
  },
  [100168] = {
    AddAttrs = T.RT_82,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Berserker",
    IconLoc = T.RT_198,
    Name = "Title_Talent_100168",
    TalentID = 100168,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {
      100182,
      100183,
      100185,
      100196,
      100198
    }
  },
  [100169] = {
    AddAttrs = T.RT_83,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_16,
    Name = "Title_Talent_100169",
    TalentID = 100169,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {100144}
  },
  [100170] = {
    AddAttrs = {
      [0] = T.RT_114,
      [1] = T.RT_115,
      [2] = T.RT_86,
      [3] = T.RT_27,
      [4] = T.RT_167
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = {1520, 140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100170",
    TalentID = 100170,
    TalentLevelMax = 30,
    TalentTree = 2,
    TalentType = 4,
    UnLock = T.RT_195
  },
  [100171] = {
    AddAttrs = T.RT_73,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = {5920, 280},
    Name = "Title_Talent_100171",
    TalentID = 100171,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100194}
  },
  [100172] = {
    AddAttrs = T.RT_79,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = {6080, -280},
    Name = "Title_Talent_100172",
    TalentID = 100172,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = T.RT_199
  },
  [100173] = {
    AddAttrs = T.RT_2,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = T.RT_106,
    Name = "Title_Talent_100173",
    TalentID = 100173,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = T.RT_199
  },
  [100174] = {
    AddAttrs = T.RT_9,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DEFUP",
    IconLoc = {1760, 0},
    Name = "Title_Talent_100174",
    TalentID = 100174,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100129}
  },
  [100175] = {
    AddAttrs = T.RT_5,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = T.RT_109,
    Name = "Title_Talent_100175",
    TalentID = 100175,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = T.RT_199
  },
  [100176] = {
    AddAttrs = T.RT_21,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_148,
    Name = "Title_Talent_100176",
    TalentID = 100176,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100177}
  },
  [100177] = {
    AddAttrs = T.RT_53,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_154,
    Name = "Title_Talent_100177",
    TalentID = 100177,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100120}
  },
  [100178] = {
    AddAttrs = T.RT_191,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_130,
    Name = "Title_Talent_100178",
    TalentID = 100178,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {100189}
  },
  [100179] = {
    AddAttrs = T.RT_111,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Chongying",
    IconLoc = T.RT_200,
    Name = "Title_Talent_100179",
    TalentID = 100179,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {100175}
  },
  [100180] = {
    AddAttrs = {
      [0] = T.RT_159,
      [1] = T.RT_160,
      [2] = T.RT_110,
      [3] = T.RT_86,
      [4] = {
        AttrName = "DamageRate",
        Tag = "Skill",
        Value = 0.45
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = T.RT_201,
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100180",
    TalentID = 100180,
    TalentLevelMax = 30,
    TalentTree = 2,
    TalentType = 4,
    UnLock = T.RT_186
  },
  [100181] = {
    AddAttrs = T.RT_73,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_147,
    Name = "Title_Talent_100181",
    TalentID = 100181,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100190}
  },
  [100182] = {
    AddAttrs = T.RT_79,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = {7360, -280},
    Name = "Title_Talent_100182",
    TalentID = 100182,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100188}
  },
  [100183] = {
    AddAttrs = T.RT_2,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = T.RT_107,
    Name = "Title_Talent_100183",
    TalentID = 100183,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100157}
  },
  [100184] = {
    AddAttrs = T.RT_9,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DEFUP",
    IconLoc = T.RT_141,
    Name = "Title_Talent_100184",
    TalentID = 100184,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100105, 100106}
  },
  [100185] = {
    AddAttrs = T.RT_5,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = {7360, 280},
    Name = "Title_Talent_100185",
    TalentID = 100185,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100163}
  },
  [100186] = {
    AddAttrs = T.RT_9,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DEFUP",
    IconLoc = T.RT_202,
    Name = "Title_Talent_100186",
    TalentID = 100186,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100187}
  },
  [100187] = {
    AddAttrs = T.RT_9,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DEFUP",
    IconLoc = T.RT_203,
    Name = "Title_Talent_100187",
    TalentID = 100187,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100180}
  },
  [100188] = {
    AddAttrs = T.RT_28,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillEfficiencyUP",
    IconLoc = {7520, -280},
    Name = "Title_Talent_100188",
    TalentID = 100188,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = T.RT_183
  },
  [100189] = {
    AddAttrs = T.RT_83,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_102,
    Name = "Title_Talent_100189",
    TalentID = 100189,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {
      100145,
      100166,
      100171,
      100179
    }
  },
  [100190] = {
    AddAttrs = {
      [0] = T.RT_63,
      [1] = T.RT_64,
      [2] = T.RT_110,
      [3] = T.RT_99,
      [4] = {
        AttrName = "DamageRate",
        Tag = "Melee",
        Value = 0.45
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = {8240, -140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100190",
    TalentID = 100190,
    TalentLevelMax = 30,
    TalentTree = 2,
    TalentType = 4
  },
  [100191] = {
    AddAttrs = T.RT_9,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DEFUP",
    IconLoc = T.RT_105,
    Name = "Title_Talent_100191",
    TalentID = 100191,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100118}
  },
  [100192] = {
    AddAttrs = T.RT_9,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DEFUP",
    IconLoc = T.RT_108,
    Name = "Title_Talent_100192",
    TalentID = 100192,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100161}
  },
  [100193] = {
    AddAttrs = T.RT_9,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DEFUP",
    IconLoc = T.RT_118,
    Name = "Title_Talent_100193",
    TalentID = 100193,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100137}
  },
  [100194] = {
    AddAttrs = T.RT_9,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DEFUP",
    IconLoc = {6080, 280},
    Name = "Title_Talent_100194",
    TalentID = 100194,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = T.RT_199
  },
  [100195] = {
    AddAttrs = T.RT_9,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DEFUP",
    IconLoc = T.RT_142,
    Name = "Title_Talent_100195",
    TalentID = 100195,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100162}
  },
  [100196] = {
    AddAttrs = T.RT_9,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DEFUP",
    IconLoc = T.RT_204,
    Name = "Title_Talent_100196",
    TalentID = 100196,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = {100134}
  },
  [100197] = {
    AddAttrs = T.RT_122,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_MaxSpUP",
    IconLoc = T.RT_205,
    Name = "Title_Talent_100197",
    TalentID = 100197,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 2,
    UnLock = T.RT_183
  },
  [100198] = {
    AddAttrs = T.RT_191,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_206,
    Name = "Title_Talent_100198",
    TalentID = 100198,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {100197}
  },
  [100199] = {
    AddAttrs = T.RT_83,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_137,
    Name = "Title_Talent_100199",
    TalentID = 100199,
    TalentLevelMax = 1,
    TalentTree = 2,
    TalentType = 3,
    UnLock = {
      100143,
      100164,
      100167
    }
  },
  [100200] = {
    AddAttrs = {
      [0] = T.RT_144,
      [1] = T.RT_207,
      [2] = T.RT_110,
      [3] = T.RT_86,
      [4] = {
        AttrName = "EnmityValue",
        Value = 0.3
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = {5200, 140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100200",
    TalentID = 100200,
    TalentLevelMax = 30,
    TalentTree = 2,
    TalentType = 4,
    UnLock = T.RT_193
  },
  [100201] = {
    AddAttrs = T.RT_2,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = T.RT_161,
    Name = "Title_Talent_100201",
    TalentID = 100201,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100204}
  },
  [100202] = {
    AddAttrs = T.RT_5,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = T.RT_94,
    Name = "Title_Talent_100202",
    TalentID = 100202,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100204, 100207}
  },
  [100203] = {
    AddAttrs = T.RT_88,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ESUP",
    IconLoc = T.RT_10,
    Name = "Title_Talent_100203",
    TalentID = 100203,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100239}
  },
  [100204] = {
    AddAttrs = T.RT_12,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = T.RT_143,
    Name = "Title_Talent_100204",
    TalentID = 100204,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = T.RT_208
  },
  [100205] = {
    AddAttrs = T.RT_15,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_163,
    Name = "Title_Talent_100205",
    TalentID = 100205,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = T.RT_209
  },
  [100206] = {
    AddAttrs = T.RT_18,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_16,
    Name = "Title_Talent_100206",
    TalentID = 100206,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = T.RT_210
  },
  [100207] = {
    AddAttrs = T.RT_21,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_25,
    Name = "Title_Talent_100207",
    TalentID = 100207,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = T.RT_208
  },
  [100208] = {
    AddAttrs = T.RT_24,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillIntensityUP",
    IconLoc = T.RT_29,
    Name = "Title_Talent_100208",
    TalentID = 100208,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {100211, 100214}
  },
  [100209] = {
    AddAttrs = T.RT_28,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillEfficiencyUP",
    IconLoc = T.RT_105,
    Name = "Title_Talent_100209",
    TalentID = 100209,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {100274, 100292}
  },
  [100210] = {
    AddAttrs = {
      [0] = T.RT_63,
      [1] = T.RT_64,
      [2] = T.RT_86,
      [3] = T.RT_27,
      [4] = {
        AttrName = "WindDamageRate",
        Value = 0.1
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = {8560, -140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100210",
    TalentID = 100210,
    TalentLevelMax = 30,
    TalentTree = 3,
    TalentType = 4
  },
  [100211] = {
    AddAttrs = T.RT_38,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = T.RT_13,
    Name = "Title_Talent_100211",
    TalentID = 100211,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100216, 100238}
  },
  [100212] = {
    AddAttrs = T.RT_41,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_132,
    Name = "Title_Talent_100212",
    TalentID = 100212,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = T.RT_210
  },
  [100213] = {
    AddAttrs = T.RT_44,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_92,
    Name = "Title_Talent_100213",
    TalentID = 100213,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100223}
  },
  [100214] = {
    AddAttrs = T.RT_47,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_22,
    Name = "Title_Talent_100214",
    TalentID = 100214,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100217, 100238}
  },
  [100215] = {
    AddAttrs = T.RT_50,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = T.RT_54,
    Name = "Title_Talent_100215",
    TalentID = 100215,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100224}
  },
  [100216] = {
    AddAttrs = T.RT_53,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_42,
    Name = "Title_Talent_100216",
    TalentID = 100216,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100222}
  },
  [100217] = {
    AddAttrs = T.RT_57,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_48,
    Name = "Title_Talent_100217",
    TalentID = 100217,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100225}
  },
  [100218] = {
    AddAttrs = T.RT_62,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillRangeUP",
    IconLoc = T.RT_165,
    Name = "Title_Talent_100218",
    TalentID = 100218,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = T.RT_209
  },
  [100219] = {
    AddAttrs = T.RT_93,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Morale",
    IconLoc = T.RT_3,
    Name = "Title_Talent_100219",
    TalentID = 100219,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {100203}
  },
  [100220] = {
    AddAttrs = {
      [0] = T.RT_125,
      [1] = T.RT_126,
      [2] = T.RT_65,
      [3] = T.RT_211,
      [4] = {
        AttrName = "DamageRate",
        Tag = "Ranged",
        Value = 0.9
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = T.RT_185,
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100220",
    TalentID = 100220,
    TalentLevelMax = 30,
    TalentTree = 3,
    TalentType = 4,
    UnLock = T.RT_212
  },
  [100221] = {
    AddAttrs = T.RT_67,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_71,
    Name = "Title_Talent_100221",
    TalentID = 100221,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100255}
  },
  [100222] = {
    AddAttrs = T.RT_70,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = T.RT_51,
    Name = "Title_Talent_100222",
    TalentID = 100222,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100226}
  },
  [100223] = {
    AddAttrs = T.RT_73,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_176,
    Name = "Title_Talent_100223",
    TalentID = 100223,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100283}
  },
  [100224] = {
    AddAttrs = T.RT_76,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_124,
    Name = "Title_Talent_100224",
    TalentID = 100224,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100286}
  },
  [100225] = {
    AddAttrs = T.RT_79,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_68,
    Name = "Title_Talent_100225",
    TalentID = 100225,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100256}
  },
  [100226] = {
    AddAttrs = T.RT_2,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = T.RT_74,
    Name = "Title_Talent_100226",
    TalentID = 100226,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100230}
  },
  [100227] = {
    AddAttrs = T.RT_5,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = T.RT_178,
    Name = "Title_Talent_100227",
    TalentID = 100227,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100275}
  },
  [100228] = {
    AddAttrs = T.RT_83,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_181,
    Name = "Title_Talent_100228",
    TalentID = 100228,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {100242}
  },
  [100229] = {
    AddAttrs = T.RT_123,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_45,
    Name = "Title_Talent_100229",
    TalentID = 100229,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {
      100213,
      100215,
      100221
    }
  },
  [100230] = {
    AddAttrs = {
      [0] = T.RT_97,
      [1] = T.RT_207,
      [2] = T.RT_99,
      [3] = T.RT_211,
      [4] = {
        AttrName = "FireDamageRate",
        Value = 0.1
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = {1680, -140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100230",
    TalentID = 100230,
    TalentLevelMax = 30,
    TalentTree = 3,
    TalentType = 4,
    UnLock = T.RT_213
  },
  [100231] = {
    AddAttrs = T.RT_88,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ESUP",
    IconLoc = T.RT_162,
    Name = "Title_Talent_100231",
    TalentID = 100231,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100207}
  },
  [100232] = {
    AddAttrs = T.RT_12,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = T.RT_152,
    Name = "Title_Talent_100232",
    TalentID = 100232,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100258}
  },
  [100233] = {
    AddAttrs = T.RT_15,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_184,
    Name = "Title_Talent_100233",
    TalentID = 100233,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100228}
  },
  [100234] = {
    AddAttrs = T.RT_18,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_138,
    Name = "Title_Talent_100234",
    TalentID = 100234,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = T.RT_214
  },
  [100235] = {
    AddAttrs = T.RT_21,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_108,
    Name = "Title_Talent_100235",
    TalentID = 100235,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100260}
  },
  [100236] = {
    AddAttrs = T.RT_38,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = T.RT_180,
    Name = "Title_Talent_100236",
    TalentID = 100236,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100266, 100277}
  },
  [100237] = {
    AddAttrs = T.RT_41,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_171,
    Name = "Title_Talent_100237",
    TalentID = 100237,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100245, 100268}
  },
  [100238] = {
    AddAttrs = T.RT_191,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_175,
    Name = "Title_Talent_100238",
    TalentID = 100238,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {100222, 100225}
  },
  [100239] = {
    AddAttrs = T.RT_95,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = {320, 0},
    Name = "Title_Talent_100239",
    TalentID = 100239,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {
      100201,
      100202,
      100231
    }
  },
  [100240] = {
    AddAttrs = {
      [0] = T.RT_114,
      [1] = T.RT_115,
      [2] = T.RT_65,
      [3] = T.RT_27,
      [4] = T.RT_215
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = {1680, 140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100240",
    TalentID = 100240,
    TalentLevelMax = 30,
    TalentTree = 3,
    TalentType = 4,
    UnLock = T.RT_213
  },
  [100241] = {
    AddAttrs = T.RT_44,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_155,
    Name = "Title_Talent_100241",
    TalentID = 100241,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100265, 100299}
  },
  [100242] = {
    AddAttrs = T.RT_47,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_90,
    Name = "Title_Talent_100242",
    TalentID = 100242,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100237, 100244}
  },
  [100243] = {
    AddAttrs = T.RT_50,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = {5280, 0},
    Name = "Title_Talent_100243",
    TalentID = 100243,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100246}
  },
  [100244] = {
    AddAttrs = T.RT_53,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_189,
    Name = "Title_Talent_100244",
    TalentID = 100244,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100247, 100268}
  },
  [100245] = {
    AddAttrs = T.RT_57,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_91,
    Name = "Title_Talent_100245",
    TalentID = 100245,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100248, 100253}
  },
  [100246] = {
    AddAttrs = T.RT_67,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_187,
    Name = "Title_Talent_100246",
    TalentID = 100246,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100249, 100251}
  },
  [100247] = {
    AddAttrs = T.RT_70,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = T.RT_39,
    Name = "Title_Talent_100247",
    TalentID = 100247,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100209, 100254}
  },
  [100248] = {
    AddAttrs = T.RT_111,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Chongying",
    IconLoc = T.RT_112,
    Name = "Title_Talent_100248",
    TalentID = 100248,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {100274, 100291}
  },
  [100249] = {
    AddAttrs = T.RT_24,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillIntensityUP",
    IconLoc = {5600, 140},
    Name = "Title_Talent_100249",
    TalentID = 100249,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {100273, 100279}
  },
  [100250] = {
    AddAttrs = {
      [0] = T.RT_159,
      [1] = T.RT_160,
      [2] = T.RT_32,
      [3] = T.RT_59,
      [4] = {
        AttrName = "DarkDamageRate",
        Value = 0.1
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP",
    IconLoc = T.RT_201,
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100250",
    TalentID = 100250,
    TalentLevelMax = 30,
    TalentTree = 3,
    TalentType = 4,
    UnLock = T.RT_212
  },
  [100251] = {
    AddAttrs = T.RT_73,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = {5600, -140},
    Name = "Title_Talent_100251",
    TalentID = 100251,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100252, 100279}
  },
  [100252] = {
    AddAttrs = T.RT_76,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = {5760, -140},
    Name = "Title_Talent_100252",
    TalentID = 100252,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100293}
  },
  [100253] = {
    AddAttrs = T.RT_79,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = {4480, -280},
    Name = "Title_Talent_100253",
    TalentID = 100253,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100291}
  },
  [100254] = {
    AddAttrs = T.RT_2,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = {4480, 280},
    Name = "Title_Talent_100254",
    TalentID = 100254,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100292}
  },
  [100255] = {
    AddAttrs = T.RT_5,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = T.RT_202,
    Name = "Title_Talent_100255",
    TalentID = 100255,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100287}
  },
  [100256] = {
    AddAttrs = T.RT_88,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ESUP",
    IconLoc = T.RT_77,
    Name = "Title_Talent_100256",
    TalentID = 100256,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100240}
  },
  [100257] = {
    AddAttrs = T.RT_15,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_117,
    Name = "Title_Talent_100257",
    TalentID = 100257,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100260, 100300}
  },
  [100258] = {
    AddAttrs = T.RT_62,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillRangeUP",
    IconLoc = T.RT_148,
    Name = "Title_Talent_100258",
    TalentID = 100258,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {100266}
  },
  [100259] = {
    AddAttrs = T.RT_93,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Morale",
    IconLoc = T.RT_192,
    Name = "Title_Talent_100259",
    TalentID = 100259,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {
      100206,
      100212,
      100269
    }
  },
  [100260] = {
    AddAttrs = {
      [0] = T.RT_133,
      [1] = T.RT_134,
      [2] = T.RT_99,
      [3] = T.RT_61,
      [4] = T.RT_179
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = {5040, -140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100260",
    TalentID = 100260,
    TalentLevelMax = 30,
    TalentTree = 3,
    TalentType = 4,
    UnLock = T.RT_216
  },
  [100261] = {
    AddAttrs = T.RT_21,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_142,
    Name = "Title_Talent_100261",
    TalentID = 100261,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100277}
  },
  [100262] = {
    AddAttrs = T.RT_41,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_197,
    Name = "Title_Talent_100262",
    TalentID = 100262,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = T.RT_214
  },
  [100263] = {
    AddAttrs = T.RT_47,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_118,
    Name = "Title_Talent_100263",
    TalentID = 100263,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100300}
  },
  [100264] = {
    AddAttrs = T.RT_53,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_156,
    Name = "Title_Talent_100264",
    TalentID = 100264,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100271, 100299}
  },
  [100265] = {
    AddAttrs = T.RT_57,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CRDUP",
    IconLoc = T.RT_128,
    Name = "Title_Talent_100265",
    TalentID = 100265,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100210}
  },
  [100266] = {
    AddAttrs = T.RT_67,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_154,
    Name = "Title_Talent_100266",
    TalentID = 100266,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100280}
  },
  [100267] = {
    AddAttrs = T.RT_70,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Range_AttackUP",
    IconLoc = T.RT_190,
    Name = "Title_Talent_100267",
    TalentID = 100267,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100278}
  },
  [100268] = {
    AddAttrs = T.RT_191,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_113,
    Name = "Title_Talent_100268",
    TalentID = 100268,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {100209, 100248}
  },
  [100269] = {
    AddAttrs = T.RT_95,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_170,
    Name = "Title_Talent_100269",
    TalentID = 100269,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = T.RT_210
  },
  [100270] = {
    AddAttrs = {
      [0] = T.RT_30,
      [1] = T.RT_31,
      [2] = T.RT_65,
      [3] = T.RT_27,
      [4] = T.RT_215
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_168,
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100270",
    TalentID = 100270,
    TalentLevelMax = 30,
    TalentTree = 3,
    TalentType = 4,
    UnLock = T.RT_217
  },
  [100271] = {
    AddAttrs = T.RT_73,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_129,
    Name = "Title_Talent_100271",
    TalentID = 100271,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100290}
  },
  [100272] = {
    AddAttrs = T.RT_79,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_206,
    Name = "Title_Talent_100272",
    TalentID = 100272,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100296}
  },
  [100273] = {
    AddAttrs = T.RT_2,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = {5760, 140},
    Name = "Title_Talent_100273",
    TalentID = 100273,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100281}
  },
  [100274] = {
    AddAttrs = T.RT_5,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = T.RT_96,
    Name = "Title_Talent_100274",
    TalentID = 100274,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100257}
  },
  [100275] = {
    AddAttrs = T.RT_88,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ESUP",
    IconLoc = T.RT_141,
    Name = "Title_Talent_100275",
    TalentID = 100275,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100205, 100218}
  },
  [100276] = {
    AddAttrs = T.RT_15,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_196,
    Name = "Title_Talent_100276",
    TalentID = 100276,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = T.RT_214
  },
  [100277] = {
    AddAttrs = T.RT_47,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Qiege",
    IconLoc = T.RT_153,
    Name = "Title_Talent_100277",
    TalentID = 100277,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100270}
  },
  [100278] = {
    AddAttrs = T.RT_24,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_SkillIntensityUP",
    IconLoc = T.RT_198,
    Name = "Title_Talent_100278",
    TalentID = 100278,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {
      100272,
      100284,
      100295
    }
  },
  [100279] = {
    AddAttrs = T.RT_93,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Morale",
    IconLoc = T.RT_102,
    Name = "Title_Talent_100279",
    TalentID = 100279,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {100281, 100293}
  },
  [100280] = {
    AddAttrs = {
      [0] = T.RT_150,
      [1] = T.RT_151,
      [2] = T.RT_32,
      [3] = T.RT_23,
      [4] = {
        AttrName = "ThunderDamageRate",
        Value = 0.1
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = T.RT_174,
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100280",
    TalentID = 100280,
    TalentLevelMax = 30,
    TalentTree = 3,
    TalentType = 4,
    UnLock = T.RT_217
  },
  [100281] = {
    AddAttrs = T.RT_2,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = T.RT_200,
    Name = "Title_Talent_100281",
    TalentID = 100281,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = T.RT_218
  },
  [100282] = {
    AddAttrs = T.RT_5,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = T.RT_139,
    Name = "Title_Talent_100282",
    TalentID = 100282,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100236}
  },
  [100283] = {
    AddAttrs = T.RT_88,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ESUP",
    IconLoc = T.RT_194,
    Name = "Title_Talent_100283",
    TalentID = 100283,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100220}
  },
  [100284] = {
    AddAttrs = T.RT_2,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ATK",
    IconLoc = T.RT_204,
    Name = "Title_Talent_100284",
    TalentID = 100284,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100285}
  },
  [100285] = {
    AddAttrs = T.RT_5,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = T.RT_182,
    Name = "Title_Talent_100285",
    TalentID = 100285,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100288}
  },
  [100286] = {
    AddAttrs = T.RT_88,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ESUP",
    IconLoc = T.RT_80,
    Name = "Title_Talent_100286",
    TalentID = 100286,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100220, 100250}
  },
  [100287] = {
    AddAttrs = T.RT_88,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ESUP",
    IconLoc = T.RT_203,
    Name = "Title_Talent_100287",
    TalentID = 100287,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100250}
  },
  [100288] = {
    AddAttrs = T.RT_191,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = {7680, 140},
    Name = "Title_Talent_100288",
    TalentID = 100288,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {100234, 100262}
  },
  [100289] = {
    AddAttrs = T.RT_95,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_136,
    Name = "Title_Talent_100289",
    TalentID = 100289,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {
      100232,
      100282,
      100294
    }
  },
  [100290] = {
    AddAttrs = {
      [0] = T.RT_84,
      [1] = T.RT_85,
      [2] = T.RT_81,
      [3] = T.RT_61,
      [4] = {
        AttrName = "WaterDamageRate",
        Value = 0.1
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_CriUP",
    IconLoc = {8560, 140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100290",
    TalentID = 100290,
    TalentLevelMax = 30,
    TalentTree = 3,
    TalentType = 4
  },
  [100291] = {
    AddAttrs = T.RT_88,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ESUP",
    IconLoc = T.RT_177,
    Name = "Title_Talent_100291",
    TalentID = 100291,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100235}
  },
  [100292] = {
    AddAttrs = T.RT_88,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ESUP",
    IconLoc = T.RT_173,
    Name = "Title_Talent_100292",
    TalentID = 100292,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100263}
  },
  [100293] = {
    AddAttrs = T.RT_88,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ESUP",
    IconLoc = T.RT_188,
    Name = "Title_Talent_100293",
    TalentID = 100293,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = T.RT_218
  },
  [100294] = {
    AddAttrs = T.RT_88,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ESUP",
    IconLoc = T.RT_119,
    Name = "Title_Talent_100294",
    TalentID = 100294,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100261}
  },
  [100295] = {
    AddAttrs = T.RT_88,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ESUP",
    IconLoc = T.RT_107,
    Name = "Title_Talent_100295",
    TalentID = 100295,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100285, 100296}
  },
  [100296] = {
    AddAttrs = T.RT_88,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_ESUP",
    IconLoc = T.RT_205,
    Name = "Title_Talent_100296",
    TalentID = 100296,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100297}
  },
  [100297] = {
    AddAttrs = T.RT_122,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_MaxSpUP",
    IconLoc = {7680, -140},
    Name = "Title_Talent_100297",
    TalentID = 100297,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 2,
    UnLock = {100234, 100276}
  },
  [100298] = {
    AddAttrs = T.RT_123,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = {8000, 0},
    Name = "Title_Talent_100298",
    TalentID = 100298,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {100241, 100264}
  },
  [100299] = {
    AddAttrs = T.RT_95,
    Desc = "UI_SeasonTalent_UnlockWhenActivated",
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_DamageUp",
    IconLoc = T.RT_158,
    Name = "Title_Talent_100299",
    TalentID = 100299,
    TalentLevelMax = 1,
    TalentTree = 3,
    TalentType = 3,
    UnLock = {100210, 100290}
  },
  [100300] = {
    AddAttrs = {
      [0] = T.RT_144,
      [1] = T.RT_98,
      [2] = T.RT_110,
      [3] = T.RT_65,
      [4] = {
        AttrName = "LightDamageRate",
        Value = 0.1
      }
    },
    Desc = "UI_SeasonTalent_UnlockWhenActivatedAndGrow",
    EEXDesc = T.RT_34,
    Icon = "/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_HPUP",
    IconLoc = {5040, 140},
    LevelUnlock = T.RT_35,
    Name = "Title_Talent_100300",
    TalentID = 100300,
    TalentLevelMax = 30,
    TalentTree = 3,
    TalentType = 4,
    UnLock = T.RT_216
  }
})
