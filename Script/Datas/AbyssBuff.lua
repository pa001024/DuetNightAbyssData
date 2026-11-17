local T = {}
T.RT_1 = {
  [1] = "$(#Buff[2010001].LockHp.Rate)*100$%",
  [2] = "$#GlobalPassiveData[20100].Vars.LastTime$",
  [3] = "$(#Buff[2010003].AddAttrs[1].Value)*100$%",
  [4] = "$#Buff[2010003].MaxLayer$"
}
T.RT_2 = {
  [1] = "$(#Buff[2013122].AddAttrs[2].Rate)*-100$%",
  [2] = "$#Buff[2013122].AddAttrs[1].Rate*100$%"
}
T.RT_3 = {
  [1] = "$(#Buff[2013222].AddAttrs[2].Rate)*-100$%",
  [2] = "$#Buff[2013222].AddAttrs[1].Value*100$%"
}
T.RT_4 = {
  [1] = "$(#Buff[2012112].AddAttrs[1].Value)*-100$%",
  [2] = "$#Buff[2012112].AddAttrs[2].Value*100$%"
}
T.RT_5 = {
  [1] = "$#GlobalPassiveData[13221].Vars.HitCount$",
  [2] = "$#Buff[2013221].AddAttrs[1].Rate*100$%",
  [3] = "$#GlobalPassiveData[13221].Vars.LastTime$",
  [4] = "$#Buff[2013221].MaxLayer$"
}
T.RT_6 = {
  [1] = "$#GlobalPassiveData[16121].Vars.HitCount$",
  [2] = "$#Buff[2016121].AddAttrs[1].Value*100$%",
  [3] = "$#GlobalPassiveData[16121].Vars.LastTime$",
  [4] = "$#Buff[2016121].MaxLayer$"
}
T.RT_7 = {
  [1] = "$#GlobalPassiveData[20304].Vars.SpCost$",
  [2] = "$(#Buff[2010304].AddAttrs[1].Rate)*100$%",
  [3] = "$#GlobalPassiveData[20304].Vars.LastTime$",
  [4] = "$#Buff[2010304].MaxLayer$"
}
T.RT_8 = {
  [1] = "$(#Buff[2010201].MaxLayer)*(#Buff[2010201].BuffDamagedRate.Value)*-100$%",
  [2] = "$(#Buff[2010201].BuffDamagedRate.Value)*-100$%"
}
T.RT_9 = {2010201}
T.RT_10 = {
  BuffList = T.RT_9
}
T.RT_11 = {80}
T.RT_12 = {40}
T.RT_13 = {20}
T.RT_14 = {1}
T.RT_15 = {2010212}
T.RT_16 = {
  BuffList = T.RT_15
}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("AbyssBuff", {
  [10] = {
    AbyssBuffDes = "Buff_Content_100",
    AbyssBuffID = 10,
    AbyssBuffName = "Buff_Title_100",
    AbyssBuffParameter = T.RT_1,
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_NormalBuffLockToast_2",
    GlobalPassiveId = 20100,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Boss.T_Abyss_Buff_Mon_Boss"
  },
  [20] = {
    AbyssBuffDes = "Buff_Content_201",
    AbyssBuffID = 20,
    AbyssBuffName = "Buff_Title_201",
    AbyssBuffParameter = T.RT_8,
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_NormalBuffLockToast_1",
    GlobalPassiveId = 20201,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = T.RT_10,
    MonsterBuffLayer = T.RT_11
  },
  [30] = {
    AbyssBuffDes = "Buff_Content_30",
    AbyssBuffID = 30,
    AbyssBuffName = "Buff_Title_30",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[20030].Vars.HitCount$",
      [2] = "$(#Buff[2010011].AddAttrs[1].Rate)*100$%",
      [3] = "$#GlobalPassiveData[20030].Vars.LastTime$",
      [4] = "$#Buff[2010011].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20030,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Common.T_Abyss_Buff_Common"
  },
  [100] = {
    AbyssBuffDes = "Buff_Content_100",
    AbyssBuffID = 100,
    AbyssBuffName = "Buff_Title_100",
    AbyssBuffParameter = T.RT_1,
    AbyssBuffType = 2,
    GlobalPassiveId = 20100,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Boss.T_Abyss_Buff_Mon_Boss"
  },
  [101] = {
    AbyssBuffDes = "Buff_Content_101",
    AbyssBuffID = 101,
    AbyssBuffName = "Buff_Title_101",
    AbyssBuffType = 1,
    GlobalPassiveId = 20101,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [111] = {
    AbyssBuffDes = "Buff_Content_13122",
    AbyssBuffID = 111,
    AbyssBuffName = "Buff_Title_13122",
    AbyssBuffParameter = T.RT_2,
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 13122,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [112] = {
    AbyssBuffDes = "Buff_Content_13222",
    AbyssBuffID = 112,
    AbyssBuffName = "Buff_Title_13222",
    AbyssBuffParameter = T.RT_3,
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 13222,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [121] = {
    AbyssBuffDes = "Buff_Content_12112",
    AbyssBuffID = 121,
    AbyssBuffName = "Buff_Title_12112",
    AbyssBuffParameter = T.RT_4,
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 12112,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [201] = {
    AbyssBuffDes = "Buff_Content_201",
    AbyssBuffID = 201,
    AbyssBuffName = "Buff_Title_201",
    AbyssBuffParameter = T.RT_8,
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20201,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = T.RT_10,
    MonsterBuffLayer = T.RT_11
  },
  [202] = {
    AbyssBuffDes = "Buff_Content_202",
    AbyssBuffID = 202,
    AbyssBuffName = "Buff_Title_202",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010202].MaxLayer)*(#Buff[2010202].BuffDamagedRate.Value)*-100$%",
      [2] = "$(#Buff[2010202].BuffDamagedRate.Value)*-100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20202,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = {
      BuffList = {2010202}
    },
    MonsterBuffLayer = T.RT_12
  },
  [203] = {
    AbyssBuffDes = "Buff_Content_203",
    AbyssBuffID = 203,
    AbyssBuffName = "Buff_Title_203",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010203].MaxLayer)*(#Buff[2010203].BuffDamagedRate.Value)*-100$%",
      [2] = "$(#Buff[2010203].BuffDamagedRate.Value)*-100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20203,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = {
      BuffList = {2010203}
    },
    MonsterBuffLayer = T.RT_12
  },
  [204] = {
    AbyssBuffDes = "Buff_Content_204",
    AbyssBuffID = 204,
    AbyssBuffName = "Buff_Title_204",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010204].MaxLayer)*(#Buff[2010204].BuffDamagedRate.Value)*-100$%",
      [2] = "$(#Buff[2010204].BuffDamagedRate.Value)*-100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20204,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = {
      BuffList = {2010204}
    },
    MonsterBuffLayer = T.RT_12
  },
  [205] = {
    AbyssBuffDes = "Buff_Content_205",
    AbyssBuffID = 205,
    AbyssBuffName = "Buff_Title_205",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010205].MaxLayer)*(#Buff[2010205].BuffDamagedRate.Value)*-100$%",
      [2] = "$(#Buff[2010205].BuffDamagedRate.Value)*-100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20205,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = {
      BuffList = {2010205}
    },
    MonsterBuffLayer = T.RT_13
  },
  [206] = {
    AbyssBuffDes = "Buff_Content_206",
    AbyssBuffID = 206,
    AbyssBuffName = "Buff_Title_206",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010206].MaxLayer)*(#Buff[2010206].BuffDamagedRate.Value)*-100$%",
      [2] = "$(#Buff[2010206].BuffDamagedRate.Value)*-100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20206,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = {
      BuffList = {2010206}
    },
    MonsterBuffLayer = {10}
  },
  [207] = {
    AbyssBuffDes = "Buff_Content_207",
    AbyssBuffID = 207,
    AbyssBuffName = "Buff_Title_207",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010207].MaxLayer)*(#Buff[2010207].BuffDamagedRate.Value)*-100$%",
      [2] = "$(#Buff[2010207].BuffDamagedRate.Value)*-100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20207,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = {
      BuffList = {2010207}
    },
    MonsterBuffLayer = T.RT_13
  },
  [211] = {
    AbyssBuffDes = "Buff_Content_211",
    AbyssBuffID = 211,
    AbyssBuffName = "Buff_Title_211",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010211].DotDatas[1].Rate)*100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = {
      BuffList = {2010211}
    },
    MonsterBuffLayer = T.RT_14
  },
  [212] = {
    AbyssBuffDes = "Buff_Content_212",
    AbyssBuffID = 212,
    AbyssBuffName = "Buff_Title_202",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010212].MaxLayer)*(#Buff[2010212].BuffDamagedRate.Value)*-100$%",
      [2] = "$(#Buff[2010212].BuffDamagedRate.Value)*-100$%",
      [3] = "$(#Buff[2010212].BuffDamagedRate.Value)*(#GlobalPassiveData[20002].Vars.ExtraLayer)*-100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20002,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = T.RT_16,
    MonsterBuffLayer = T.RT_11
  },
  [213] = {
    AbyssBuffDes = "Buff_Content_213",
    AbyssBuffID = 213,
    AbyssBuffName = "Buff_Title_203",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010212].MaxLayer)*(#Buff[2010212].BuffDamagedRate.Value)*-100$%",
      [2] = "$(#Buff[2010212].BuffDamagedRate.Value)*-100$%",
      [3] = "$(#Buff[2010212].BuffDamagedRate.Value)*(#GlobalPassiveData[20003].Vars.ExtraLayer)*-100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20003,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = T.RT_16,
    MonsterBuffLayer = T.RT_11
  },
  [214] = {
    AbyssBuffDes = "Buff_Content_214",
    AbyssBuffID = 214,
    AbyssBuffName = "Buff_Title_204",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010212].MaxLayer)*(#Buff[2010212].BuffDamagedRate.Value)*-100$%",
      [2] = "$(#Buff[2010212].BuffDamagedRate.Value)*-100$%",
      [3] = "$(#Buff[2010212].BuffDamagedRate.Value)*(#GlobalPassiveData[20004].Vars.ExtraLayer)*-100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20004,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = T.RT_16,
    MonsterBuffLayer = T.RT_11
  },
  [215] = {
    AbyssBuffDes = "Buff_Content_215",
    AbyssBuffID = 215,
    AbyssBuffName = "Buff_Title_205",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010212].MaxLayer)*(#Buff[2010212].BuffDamagedRate.Value)*-100$%",
      [2] = "$(#Buff[2010212].BuffDamagedRate.Value)*-100$%",
      [3] = "$(#Buff[2010212].BuffDamagedRate.Value)*(#GlobalPassiveData[20005].Vars.ExtraLayer)*-100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20005,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = T.RT_16,
    MonsterBuffLayer = T.RT_11
  },
  [216] = {
    AbyssBuffDes = "Buff_Content_216",
    AbyssBuffID = 216,
    AbyssBuffName = "Buff_Title_206",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010212].MaxLayer)*(#Buff[2010212].BuffDamagedRate.Value)*-100$%",
      [2] = "$(#Buff[2010212].BuffDamagedRate.Value)*-100$%",
      [3] = "$(#Buff[2010212].BuffDamagedRate.Value)*(#GlobalPassiveData[20006].Vars.ExtraLayer)*-100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20006,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = T.RT_16,
    MonsterBuffLayer = T.RT_11
  },
  [217] = {
    AbyssBuffDes = "Buff_Content_217",
    AbyssBuffID = 217,
    AbyssBuffName = "Buff_Title_207",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010212].MaxLayer)*(#Buff[2010212].BuffDamagedRate.Value)*-100$%",
      [2] = "$(#Buff[2010212].BuffDamagedRate.Value)*-100$%",
      [3] = "$(#Buff[2010212].BuffDamagedRate.Value)*(#GlobalPassiveData[20007].Vars.ExtraLayer)*-100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20007,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = T.RT_16,
    MonsterBuffLayer = T.RT_11
  },
  [218] = {
    AbyssBuffDes = "Buff_Content_218",
    AbyssBuffID = 218,
    AbyssBuffName = "Buff_Title_208",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010212].MaxLayer)*(#Buff[2010212].BuffDamagedRate.Value)*-100$%",
      [2] = "$(#Buff[2010212].BuffDamagedRate.Value)*-100$%",
      [3] = "$(#Buff[2010212].BuffDamagedRate.Value)*(#GlobalPassiveData[20008].Vars.ExtraLayer)*-100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20008,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = T.RT_16,
    MonsterBuffLayer = T.RT_11
  },
  [219] = {
    AbyssBuffDes = "Buff_Content_219",
    AbyssBuffID = 219,
    AbyssBuffName = "Buff_Title_209",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010212].MaxLayer)*(#Buff[2010212].BuffDamagedRate.Value)*-100$%",
      [2] = "$(#Buff[2010212].BuffDamagedRate.Value)*-100$%",
      [3] = "$(#Buff[2010212].BuffDamagedRate.Value)*(#GlobalPassiveData[20009].Vars.ExtraLayer)*-100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20009,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = T.RT_16,
    MonsterBuffLayer = T.RT_11
  },
  [301] = {
    AbyssBuffDes = "Buff_Content_301",
    AbyssBuffID = 301,
    AbyssBuffName = "Buff_Title_301",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[20301].Vars.HitCount$",
      [2] = "$(#Buff[2010301].AddAttrs[1].Rate)*100$%",
      [3] = "$#GlobalPassiveData[20301].Vars.LastTime$",
      [4] = "$#Buff[2010301].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20301,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [302] = {
    AbyssBuffDes = "Buff_Content_302",
    AbyssBuffID = 302,
    AbyssBuffName = "Buff_Title_302",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010302].AddAttrs[1].Value)*100$%"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20302,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Range.T_Abyss_Buff_Range"
  },
  [303] = {
    AbyssBuffDes = "Buff_Content_303",
    AbyssBuffID = 303,
    AbyssBuffName = "Buff_Title_303",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[20303].Vars.CritRate*100$%"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20303,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Common.T_Abyss_Buff_Common"
  },
  [304] = {
    AbyssBuffDes = "Buff_Content_304",
    AbyssBuffID = 304,
    AbyssBuffName = "Buff_Title_304",
    AbyssBuffParameter = T.RT_7,
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20304,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [401] = {
    AbyssBuffDes = "Buff_Content_401",
    AbyssBuffID = 401,
    AbyssBuffName = "Buff_Title_401",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010102].BuffDamagedRate.Value)*(-100)$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20401,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Aura.T_Abyss_Buff_Mon_Aura"
  },
  [402] = {
    AbyssBuffDes = "Buff_Content_402",
    AbyssBuffID = 402,
    AbyssBuffName = "Buff_Title_402",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010402].AddAttrs[1].Value)*-100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive01.T_Abyss_Buff_Mon_Survive01",
    MonsterBuff = {
      BuffList = {2010402}
    },
    MonsterBuffLayer = T.RT_14
  },
  [511] = {
    AbyssBuffDes = "Buff_Content_511",
    AbyssBuffID = 511,
    AbyssBuffName = "Buff_Title_511",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[20511].Vars.DownRate*-100$%",
      [2] = "$#GlobalPassiveData[20511].Vars.UpRate*100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20511,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [512] = {
    AbyssBuffDes = "Buff_Content_512",
    AbyssBuffID = 512,
    AbyssBuffName = "Buff_Title_512",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2010512].AddAttrs[1].Value)*-100$%",
      [2] = "$#GlobalPassiveData[20512].Vars.TriggerProb*100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20512,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [905] = {
    AbyssBuffDes = "Buff_Content_905",
    AbyssBuffID = 905,
    AbyssBuffName = "Buff_Title_905",
    AbyssBuffParameter = {
      [1] = "$#Buff[2010005].OverrideAttrs.Rate*100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive01.T_Abyss_Buff_Mon_Survive01",
    MonsterBuff = {
      BuffList = {2010005}
    },
    MonsterBuffLayer = T.RT_14
  },
  [920] = {
    AbyssBuffDes = "Buff_Content_920",
    AbyssBuffID = 920,
    AbyssBuffName = "Buff_Title_920",
    AbyssBuffType = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange",
    MonsterBuff = {
      BuffList = {2010020}
    },
    MonsterBuffLayer = T.RT_14
  },
  [925] = {
    AbyssBuffDes = "Buff_Content_925",
    AbyssBuffID = 925,
    AbyssBuffName = "Buff_Title_925",
    AbyssBuffType = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange",
    MonsterBuff = {
      BuffList = {2010025}
    },
    MonsterBuffLayer = T.RT_14
  },
  [934] = {
    AbyssBuffDes = "Buff_Content_934",
    AbyssBuffID = 934,
    AbyssBuffName = "Buff_Title_934",
    AbyssBuffType = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange",
    MonsterBuff = {
      BuffList = {2010034}
    },
    MonsterBuffLayer = T.RT_14
  },
  [935] = {
    AbyssBuffDes = "Buff_Content_935",
    AbyssBuffID = 935,
    AbyssBuffName = "Buff_Title_935",
    AbyssBuffType = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange",
    MonsterBuff = {
      BuffList = {2010035}
    },
    MonsterBuffLayer = T.RT_14
  },
  [940] = {
    AbyssBuffDes = "Buff_Content_940",
    AbyssBuffID = 940,
    AbyssBuffName = "Buff_Title_940",
    AbyssBuffType = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange",
    MonsterBuff = {
      BuffList = {2010040}
    },
    MonsterBuffLayer = T.RT_14
  },
  [951] = {
    AbyssBuffDes = "Buff_Content_951",
    AbyssBuffID = 951,
    AbyssBuffName = "Buff_Title_951",
    AbyssBuffType = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange",
    MonsterBuff = {
      BuffList = {2010051}
    },
    MonsterBuffLayer = T.RT_14
  },
  [11111] = {
    AbyssBuffDes = "Buff_Content_11111",
    AbyssBuffID = 11111,
    AbyssBuffName = "Buff_Title_11111",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2011111].MaxLayer)*(#Buff[2011111].BuffDamagedRate.Value)*-100$%",
      [2] = "$(#Buff[2011111].BuffDamagedRate.Value)*-100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 11112,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Mon_Survive02.T_Abyss_Buff_Mon_Survive02",
    MonsterBuff = {
      BuffList = {2011111}
    },
    MonsterBuffLayer = {6}
  },
  [11113] = {
    AbyssBuffDes = "Buff_Content_11113",
    AbyssBuffID = 11113,
    AbyssBuffName = "Buff_Title_11113",
    AbyssBuffParameter = {
      [1] = "$#Buff[2011113].AddAttrs[1].Value*100$%",
      [2] = "$#Buff[2011113].AddAttrs[2].Rate*100$%",
      [3] = "$#GlobalPassiveData[11113].Vars.LastTime$",
      [4] = "$#Buff[2011113].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 11113,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Common.T_Abyss_Buff_Common"
  },
  [11121] = {
    AbyssBuffDes = "Buff_Content_11121",
    AbyssBuffID = 11121,
    AbyssBuffName = "Buff_Title_11121",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[11121].Vars.HpCost*100$%",
      [2] = "$#Buff[2011121].AddAttrs[1].Value*100$%",
      [3] = "$#GlobalPassiveData[11121].Vars.LastTime$",
      [4] = "$#Buff[2011121].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 11121,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Range.T_Abyss_Buff_Range"
  },
  [11122] = {
    AbyssBuffDes = "Buff_Content_11122",
    AbyssBuffID = 11122,
    AbyssBuffName = "Buff_Title_11122",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2011122].AddAttrs[1].Value)*-100$%",
      [2] = "$#Buff[2011122].AddAttrs[2].Value*100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 11122,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [11211] = {
    AbyssBuffDes = "Buff_Content_11211",
    AbyssBuffID = 11211,
    AbyssBuffName = "Buff_Title_11211",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[11211].Vars.HpRate*100$%",
      [2] = "$#Buff[2011211].AddAttrs[1].Rate*100$%"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 11211,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [11212] = {
    AbyssBuffDes = "Buff_Content_11212",
    AbyssBuffID = 11212,
    AbyssBuffName = "Buff_Title_11212",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2011212].AddAttrs[1].Value)*-100$%",
      [2] = "$#Buff[2011212].AddAttrs[2].Value*100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 11212,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [11221] = {
    AbyssBuffDes = "Buff_Content_11221",
    AbyssBuffID = 11221,
    AbyssBuffName = "Buff_Title_11221",
    AbyssBuffParameter = {
      [1] = "$#Buff[2011221].AddAttrs[1].Value*100$%",
      [2] = "$#GlobalPassiveData[11221].Vars.LastTime$",
      [3] = "$#Buff[2011221].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 11221,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Melee.T_Abyss_Buff_Melee"
  },
  [11222] = {
    AbyssBuffDes = "Buff_Content_11222",
    AbyssBuffID = 11222,
    AbyssBuffName = "Buff_Title_11222",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2011222].AddAttrs[1].Value)*-100$%",
      [2] = "$#Buff[2011222].AddAttrs[2].Value*100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 11222,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [12111] = {
    AbyssBuffDes = "Buff_Content_12111",
    AbyssBuffID = 12111,
    AbyssBuffName = "Buff_Title_12111",
    AbyssBuffParameter = {
      [1] = "$#Buff[2012111].AddAttrs[1].Value*100$%",
      [2] = "$#GlobalPassiveData[12111].Vars.LastTime$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 12111,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Melee.T_Abyss_Buff_Melee"
  },
  [12112] = {
    AbyssBuffDes = "Buff_Content_12112",
    AbyssBuffID = 12112,
    AbyssBuffName = "Buff_Title_12112",
    AbyssBuffParameter = T.RT_4,
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 12112,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [12121] = {
    AbyssBuffDes = "Buff_Content_12121",
    AbyssBuffID = 12121,
    AbyssBuffName = "Buff_Title_12121",
    AbyssBuffParameter = {
      [1] = "$#Buff[2012121].AddAttrs[1].Value*100$%",
      [2] = "$#GlobalPassiveData[12121].Vars.LastTime$",
      [3] = "$#Buff[2012121].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 12121,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [12211] = {
    AbyssBuffDes = "Buff_Content_12211",
    AbyssBuffID = 12211,
    AbyssBuffName = "Buff_Title_12211",
    AbyssBuffParameter = {
      [1] = "$#Buff[2012211].AddAttrs[1].Rate*100$%",
      [2] = "$#SkillEffects[12211].TaskEffects[1].LastTime$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 12211,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [12221] = {
    AbyssBuffDes = "Buff_Content_12221",
    AbyssBuffID = 12221,
    AbyssBuffName = "Buff_Title_12221",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[12221].Vars.HitCount$",
      [2] = "$#Buff[2012221].AddAttrs[1].Value*100$%",
      [3] = "$#GlobalPassiveData[12221].Vars.LastTime$",
      [4] = "$#Buff[2012221].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 12221,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Range.T_Abyss_Buff_Range"
  },
  [13111] = {
    AbyssBuffDes = "Buff_Content_13111",
    AbyssBuffID = 13111,
    AbyssBuffName = "Buff_Title_13111",
    AbyssBuffParameter = {
      [1] = "$#Buff[2013111].AddAttrs[1].Value*100$%",
      [2] = "$#GlobalPassiveData[13111].Vars.LastTime$",
      [3] = "$#Buff[2013111].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 13111,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Common.T_Abyss_Buff_Common"
  },
  [13112] = {
    AbyssBuffDes = "Buff_Content_13112",
    AbyssBuffID = 13112,
    AbyssBuffName = "Buff_Title_13112",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2013112].AddAttrs[2].Rate)*-100$%",
      [2] = "$#Buff[2013112].AddAttrs[1].Rate*100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 13112,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [13121] = {
    AbyssBuffDes = "Buff_Content_13121",
    AbyssBuffID = 13121,
    AbyssBuffName = "Buff_Title_13121",
    AbyssBuffParameter = {
      [1] = "$#Buff[2013121].AddAttrs[1].Value*100$%",
      [2] = "$#GlobalPassiveData[13121].Vars.LastTime$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 13121,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Range.T_Abyss_Buff_Range"
  },
  [13122] = {
    AbyssBuffDes = "Buff_Content_13122",
    AbyssBuffID = 13122,
    AbyssBuffName = "Buff_Title_13122",
    AbyssBuffParameter = T.RT_2,
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 13122,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [13211] = {
    AbyssBuffDes = "Buff_Content_13211",
    AbyssBuffID = 13211,
    AbyssBuffName = "Buff_Title_13211",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[13211].Vars.SpCost$",
      [2] = "$#Buff[2013211].AddAttrs[1].Value*100$%",
      [3] = "$#GlobalPassiveData[13211].Vars.LastTime$",
      [4] = "$#Buff[2013211].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 13211,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [13212] = {
    AbyssBuffDes = "Buff_Content_13212",
    AbyssBuffID = 13212,
    AbyssBuffName = "Buff_Title_13212",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2013212].AddAttrs[2].Rate)*-100$%",
      [2] = "$#Buff[2013212].AddAttrs[1].Rate*100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 13212,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [13221] = {
    AbyssBuffDes = "Buff_Content_301",
    AbyssBuffID = 13221,
    AbyssBuffName = "Buff_Title_301",
    AbyssBuffParameter = T.RT_5,
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 13221,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [13222] = {
    AbyssBuffDes = "Buff_Content_13222",
    AbyssBuffID = 13222,
    AbyssBuffName = "Buff_Title_13222",
    AbyssBuffParameter = T.RT_3,
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 13222,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [14111] = {
    AbyssBuffDes = "Buff_Content_14111",
    AbyssBuffID = 14111,
    AbyssBuffName = "Buff_Title_14111",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[14111].Vars.HitCount$",
      [2] = "$(#Buff[2014111].AddAttrs[1].Rate)*100$%",
      [3] = "$#GlobalPassiveData[14111].Vars.LastTime$",
      [4] = "$#Buff[2014111].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 14111,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Melee.T_Abyss_Buff_Melee"
  },
  [14121] = {
    AbyssBuffDes = "Buff_Content_14121",
    AbyssBuffID = 14121,
    AbyssBuffName = "Buff_Title_14121",
    AbyssBuffParameter = {
      [1] = "$#Buff[2014121].AddAttrs[1].Value*100$%",
      [2] = "$#GlobalPassiveData[14121].Vars.LastTime$",
      [3] = "$#Buff[2014121].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 14121,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [14122] = {
    AbyssBuffDes = "Buff_Content_14122",
    AbyssBuffID = 14122,
    AbyssBuffName = "Buff_Title_14122",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2014122].AddAttrs[2].Rate)*-100$%",
      [2] = "$#Buff[2014122].AddAttrs[1].Value*100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 14122,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [14211] = {
    AbyssBuffDes = "Buff_Content_13211",
    AbyssBuffID = 14211,
    AbyssBuffName = "Buff_Title_13211",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[14211].Vars.SpCost$",
      [2] = "$#Buff[2014211].AddAttrs[1].Value*100$%",
      [3] = "$#GlobalPassiveData[14211].Vars.LastTime$",
      [4] = "$#Buff[2014211].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 14211,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [14212] = {
    AbyssBuffDes = "Buff_Content_14212",
    AbyssBuffID = 14212,
    AbyssBuffName = "Buff_Title_14212",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2014212].AddAttrs[2].Rate)*-100$%",
      [2] = "$#Buff[2014212].AddAttrs[1].Value*100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 14212,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [14221] = {
    AbyssBuffDes = "Buff_Content_14221",
    AbyssBuffID = 14221,
    AbyssBuffName = "Buff_Title_14221",
    AbyssBuffParameter = {
      [1] = "$#Buff[2014221].AddAttrs[1].Rate*100$%",
      [2] = "$#GlobalPassiveData[14221].Vars.LastTime$",
      [3] = "$#Buff[2014221].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 14221,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [15111] = {
    AbyssBuffDes = "Buff_Content_15111",
    AbyssBuffID = 15111,
    AbyssBuffName = "Buff_Title_15111",
    AbyssBuffParameter = {
      [1] = "$#Buff[2015111].AddAttrs[1].Value*100$%",
      [2] = "$#GlobalPassiveData[15111].Vars.LastTime$",
      [3] = "$#Buff[2015111].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 15111,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Common.T_Abyss_Buff_Common"
  },
  [15121] = {
    AbyssBuffDes = "Buff_Content_15121",
    AbyssBuffID = 15121,
    AbyssBuffName = "Buff_Title_30",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[15121].Vars.HitCount$",
      [2] = "$#Buff[2015121].AddAttrs[1].Rate*100$%",
      [3] = "$#GlobalPassiveData[15121].Vars.LastTime$",
      [4] = "$#Buff[2015121].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 15121,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Common.T_Abyss_Buff_Common"
  },
  [15211] = {
    AbyssBuffDes = "Buff_Content_15211",
    AbyssBuffID = 15211,
    AbyssBuffName = "Buff_Title_15211",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[15211].Vars.HitCount$",
      [2] = "$#Buff[2015211].AddAttrs[1].Value*100$%",
      [3] = "$#GlobalPassiveData[15211].Vars.LastTime$",
      [4] = "$#Buff[2015211].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 15211,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Common.T_Abyss_Buff_Common"
  },
  [15221] = {
    AbyssBuffDes = "Buff_Content_15221",
    AbyssBuffID = 15221,
    AbyssBuffName = "Buff_Title_15221",
    AbyssBuffParameter = {
      [1] = "$#Buff[2015221].AddAttrs[1].Value*100$%",
      [2] = "$#GlobalPassiveData[15221].Vars.LastTime$",
      [3] = "$#Buff[2015221].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 15221,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Common.T_Abyss_Buff_Common"
  },
  [16121] = {
    AbyssBuffDes = "Buff_Content_16121",
    AbyssBuffID = 16121,
    AbyssBuffName = "Buff_Title_12221",
    AbyssBuffParameter = T.RT_6,
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 16121,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [16211] = {
    AbyssBuffDes = "Buff_Content_16211",
    AbyssBuffID = 16211,
    AbyssBuffName = "Buff_Title_16211",
    AbyssBuffParameter = {
      [1] = "$#Buff[2016211].AddAttrs[1].Value*100$%",
      [2] = "$#GlobalPassiveData[16211].Vars.LastTime$",
      [3] = "$#Buff[2016211].MaxLayer$",
      [4] = "$#Buff[2016211].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 16211,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [16221] = {
    AbyssBuffDes = "Buff_Content_16221",
    AbyssBuffID = 16221,
    AbyssBuffName = "Buff_Title_12221",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[16221].Vars.HitCount$",
      [2] = "$#Buff[2016221].AddAttrs[1].Value*100$%",
      [3] = "$#GlobalPassiveData[16221].Vars.LastTime$",
      [4] = "$#Buff[2016221].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 16221,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Range.T_Abyss_Buff_Range"
  },
  [17111] = {
    AbyssBuffDes = "Buff_Content_17111",
    AbyssBuffID = 17111,
    AbyssBuffName = "Buff_Title_12221",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[17111].Vars.HitCount$",
      [2] = "$#Buff[2017111].AddAttrs[1].Value*100$%",
      [3] = "$#GlobalPassiveData[17111].Vars.LastTime$",
      [4] = "$#Buff[2017111].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 17111,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Melee.T_Abyss_Buff_Melee"
  },
  [17121] = {
    AbyssBuffDes = "Buff_Content_11211",
    AbyssBuffID = 17121,
    AbyssBuffName = "Buff_Title_11211",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[17121].Vars.HpRate*100$%",
      [2] = "$#Buff[2017121].AddAttrs[1].Rate*100$%"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 17121,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [17131] = {
    AbyssBuffDes = "Buff_Content_17131",
    AbyssBuffID = 17131,
    AbyssBuffName = "Buff_Title_17131",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2017131].AddAttrs[2].Value)*-100$%",
      [2] = "$#Buff[2017131].AddAttrs[1].Value*100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 17131,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [17211] = {
    AbyssBuffDes = "Buff_Content_16121",
    AbyssBuffID = 17211,
    AbyssBuffName = "Buff_Title_12221",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[17211].Vars.HitCount$",
      [2] = "$#Buff[2017211].AddAttrs[1].Value*100$%",
      [3] = "$#GlobalPassiveData[17211].Vars.LastTime$",
      [4] = "$#Buff[2017211].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 17211,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [17221] = {
    AbyssBuffDes = "Buff_Content_17221",
    AbyssBuffID = 17221,
    AbyssBuffName = "Buff_Title_11113",
    AbyssBuffParameter = {
      [1] = "$#Buff[2017221].AddAttrs[1].Rate*100$%",
      [2] = "$#GlobalPassiveData[17221].Vars.LastTime$",
      [3] = "$#Buff[2017221].MaxLayer$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 17221,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Common.T_Abyss_Buff_Common"
  },
  [17231] = {
    AbyssBuffDes = "Buff_Content_17231",
    AbyssBuffID = 17231,
    AbyssBuffName = "Buff_Title_512",
    AbyssBuffParameter = {
      [1] = "$(#Buff[2017231].AddAttrs[1].Value)*-100$%",
      [2] = "$#GlobalPassiveData[17231].Vars.TriggerProb*100$%"
    },
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 17231,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [18111] = {
    AbyssBuffDes = "Buff_Content_304",
    AbyssBuffID = 18111,
    AbyssBuffName = "Buff_Title_304",
    AbyssBuffParameter = T.RT_7,
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20304,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [18121] = {
    AbyssBuffDes = "Buff_Content_16121",
    AbyssBuffID = 18121,
    AbyssBuffName = "Buff_Title_12221",
    AbyssBuffParameter = T.RT_6,
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 16121,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [18131] = {
    AbyssBuffDes = "Buff_Content_13222",
    AbyssBuffID = 18131,
    AbyssBuffName = "Buff_Title_13222",
    AbyssBuffParameter = T.RT_3,
    AbyssBuffType = 2,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 13222,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Exchange.T_Abyss_Buff_Exchange"
  },
  [18211] = {
    AbyssBuffDes = "Buff_Content_301",
    AbyssBuffID = 18211,
    AbyssBuffName = "Buff_Title_301",
    AbyssBuffParameter = T.RT_5,
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 13221,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Skill.T_Abyss_Buff_Skill"
  },
  [18221] = {
    AbyssBuffDes = "Buff_Content_305",
    AbyssBuffID = 18221,
    AbyssBuffName = "Buff_Title_303",
    AbyssBuffParameter = {
      [1] = "$#GlobalPassiveData[20305].Vars.DmgRate*100$%",
      [2] = "$#GlobalPassiveData[20305].Vars.Max$"
    },
    AbyssBuffType = 1,
    BuffLockToast = "Abyss_InfiniteLockToast_1",
    GlobalPassiveId = 20305,
    GlobalPassiveLv = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Abyss/T_Abyss_Buff_Common.T_Abyss_Buff_Common"
  }
})
