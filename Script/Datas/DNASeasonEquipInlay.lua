local T = {}
T.RT_1 = {1, 3}
T.RT_2 = {2, 4}
T.RT_3 = {
  5,
  6,
  7
}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonEquipInlay", {
  [7001101] = {
    InlayAffixId = {
      [3101] = T.RT_1,
      [3102] = T.RT_2,
      [3103] = T.RT_3
    },
    InlayId = 7001101,
    InlayType = 0
  },
  [7001102] = {
    InlayAffixId = {
      [3111] = T.RT_1,
      [3112] = T.RT_2,
      [3113] = T.RT_3
    },
    InlayId = 7001102,
    InlayType = 0
  },
  [7001103] = {
    InlayAffixId = {
      [3121] = T.RT_1,
      [3122] = T.RT_2,
      [3123] = T.RT_3
    },
    InlayId = 7001103,
    InlayType = 0
  },
  [7001104] = {
    InlayAffixId = {
      [3131] = T.RT_1,
      [3132] = T.RT_2,
      [3133] = T.RT_3
    },
    InlayId = 7001104,
    InlayType = 0
  },
  [7001105] = {
    InlayAffixId = {
      [3141] = T.RT_1,
      [3142] = T.RT_2,
      [3143] = T.RT_3
    },
    InlayId = 7001105,
    InlayType = 0
  },
  [7001201] = {
    InlayAffixId = {
      [3201] = T.RT_1,
      [3202] = T.RT_2,
      [3203] = T.RT_3
    },
    InlayId = 7001201,
    InlayType = 0
  },
  [7001202] = {
    InlayAffixId = {
      [3211] = T.RT_1,
      [3212] = T.RT_2,
      [3213] = T.RT_3
    },
    InlayId = 7001202,
    InlayType = 0
  },
  [7001203] = {
    InlayAffixId = {
      [3221] = T.RT_1,
      [3222] = T.RT_2,
      [3223] = T.RT_3
    },
    InlayId = 7001203,
    InlayType = 0
  },
  [7001204] = {
    InlayAffixId = {
      [3231] = T.RT_1,
      [3232] = T.RT_2,
      [3233] = T.RT_3
    },
    InlayId = 7001204,
    InlayType = 0
  },
  [7001205] = {
    InlayAffixId = {
      [3241] = T.RT_1,
      [3242] = T.RT_2,
      [3243] = T.RT_3
    },
    InlayId = 7001205,
    InlayType = 0
  },
  [7001301] = {
    InlayAffixId = {
      [3301] = T.RT_1,
      [3302] = T.RT_2,
      [3303] = T.RT_3
    },
    InlayId = 7001301,
    InlayType = 0
  },
  [7001302] = {
    InlayAffixId = {
      [3311] = T.RT_1,
      [3312] = T.RT_2,
      [3313] = T.RT_3
    },
    InlayId = 7001302,
    InlayType = 0
  },
  [7001303] = {
    InlayAffixId = {
      [3321] = T.RT_1,
      [3322] = T.RT_2,
      [3323] = T.RT_3
    },
    InlayId = 7001303,
    InlayType = 0
  },
  [7001304] = {
    InlayAffixId = {
      [3331] = T.RT_1,
      [3332] = T.RT_2,
      [3333] = T.RT_3
    },
    InlayId = 7001304,
    InlayType = 0
  },
  [7001305] = {
    InlayAffixId = {
      [3341] = T.RT_1,
      [3342] = T.RT_2,
      [3343] = T.RT_3
    },
    InlayId = 7001305,
    InlayType = 0
  },
  [7001401] = {
    InlayAffixId = {
      [3401] = T.RT_1,
      [3402] = T.RT_2,
      [3403] = T.RT_3
    },
    InlayId = 7001401,
    InlayType = 0
  },
  [7001402] = {
    InlayAffixId = {
      [3411] = T.RT_1,
      [3412] = T.RT_2,
      [3413] = T.RT_3
    },
    InlayId = 7001402,
    InlayType = 0
  },
  [7001403] = {
    InlayAffixId = {
      [3421] = T.RT_1,
      [3422] = T.RT_2,
      [3423] = T.RT_3
    },
    InlayId = 7001403,
    InlayType = 0
  },
  [7001404] = {
    InlayAffixId = {
      [3431] = T.RT_1,
      [3432] = T.RT_2,
      [3433] = T.RT_3
    },
    InlayId = 7001404,
    InlayType = 0
  },
  [7001405] = {
    InlayAffixId = {
      [3441] = T.RT_1,
      [3442] = T.RT_2,
      [3443] = T.RT_3
    },
    InlayId = 7001405,
    InlayType = 0
  },
  [7001501] = {
    InlayAffixId = {
      [3501] = T.RT_1,
      [3502] = T.RT_2,
      [3503] = T.RT_3
    },
    InlayId = 7001501,
    InlayType = 0
  },
  [7001502] = {
    InlayAffixId = {
      [3511] = T.RT_1,
      [3512] = T.RT_2,
      [3513] = T.RT_3
    },
    InlayId = 7001502,
    InlayType = 0
  },
  [7001503] = {
    InlayAffixId = {
      [3521] = T.RT_1,
      [3522] = T.RT_2,
      [3523] = T.RT_3
    },
    InlayId = 7001503,
    InlayType = 0
  },
  [7001504] = {
    InlayAffixId = {
      [3531] = T.RT_1,
      [3532] = T.RT_2,
      [3533] = T.RT_3
    },
    InlayId = 7001504,
    InlayType = 0
  },
  [7001505] = {
    InlayAffixId = {
      [3541] = T.RT_1,
      [3542] = T.RT_2,
      [3543] = T.RT_3
    },
    InlayId = 7001505,
    InlayType = 0
  },
  [7001601] = {
    InlayAffixId = {
      [3601] = T.RT_1,
      [3602] = T.RT_2,
      [3603] = T.RT_3
    },
    InlayId = 7001601,
    InlayType = 0
  },
  [7001602] = {
    InlayAffixId = {
      [3611] = T.RT_1,
      [3612] = T.RT_2,
      [3613] = T.RT_3
    },
    InlayId = 7001602,
    InlayType = 0
  },
  [7001603] = {
    InlayAffixId = {
      [3621] = T.RT_1,
      [3622] = T.RT_2,
      [3623] = T.RT_3
    },
    InlayId = 7001603,
    InlayType = 0
  },
  [7001604] = {
    InlayAffixId = {
      [3631] = T.RT_1,
      [3632] = T.RT_2,
      [3633] = T.RT_3
    },
    InlayId = 7001604,
    InlayType = 0
  },
  [7001605] = {
    InlayAffixId = {
      [3641] = T.RT_1,
      [3642] = T.RT_2,
      [3643] = T.RT_3
    },
    InlayId = 7001605,
    InlayType = 0
  }
})
