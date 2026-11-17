local T = {}
T.RT_1 = {
  3101,
  3102,
  3103,
  3104,
  3201,
  3202,
  3203,
  3301
}
T.RT_2 = {
  4101,
  4102,
  4103,
  4201,
  4202,
  4301
}
T.RT_3 = {
  1501,
  1502,
  1503,
  1504,
  1601,
  160101,
  1801
}
T.RT_4 = {
  1101,
  1102,
  1103,
  1201,
  120101
}
T.RT_5 = {
  2101,
  2102,
  2201,
  220101,
  2301,
  2401
}
T.RT_6 = {
  5101,
  5102,
  5301,
  5401
}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("RiftRankRole", {
  [1] = {
    ID = 1,
    RankRoleGroup = 1,
    RoleID = T.RT_1,
    SubSeasonID = 1001
  },
  [2] = {
    ID = 2,
    RankRoleGroup = 2,
    RoleID = T.RT_5,
    SubSeasonID = 1001
  },
  [3] = {
    ID = 3,
    RankRoleGroup = 3,
    RoleID = T.RT_6,
    SubSeasonID = 1001
  },
  [4] = {
    ID = 4,
    RankRoleGroup = 4,
    RoleID = T.RT_2,
    SubSeasonID = 1001
  },
  [5] = {
    ID = 5,
    RankRoleGroup = 5,
    RoleID = T.RT_3,
    SubSeasonID = 1001
  },
  [6] = {
    ID = 6,
    RankRoleGroup = 6,
    RoleID = T.RT_4,
    SubSeasonID = 1001
  },
  [7] = {
    ID = 7,
    RankRoleGroup = 1,
    RoleID = T.RT_1,
    SubSeasonID = 1002
  },
  [8] = {
    ID = 8,
    RankRoleGroup = 2,
    RoleID = T.RT_5,
    SubSeasonID = 1002
  },
  [9] = {
    ID = 9,
    RankRoleGroup = 3,
    RoleID = T.RT_6,
    SubSeasonID = 1002
  },
  [10] = {
    ID = 10,
    RankRoleGroup = 4,
    RoleID = T.RT_2,
    SubSeasonID = 1002
  },
  [11] = {
    ID = 11,
    RankRoleGroup = 5,
    RoleID = T.RT_3,
    SubSeasonID = 1002
  },
  [12] = {
    ID = 12,
    RankRoleGroup = 6,
    RoleID = T.RT_4,
    SubSeasonID = 1002
  },
  [13] = {
    ID = 13,
    RankRoleGroup = 1,
    RoleID = T.RT_1,
    SubSeasonID = 1003
  },
  [14] = {
    ID = 14,
    RankRoleGroup = 2,
    RoleID = T.RT_5,
    SubSeasonID = 1003
  },
  [15] = {
    ID = 15,
    RankRoleGroup = 3,
    RoleID = T.RT_6,
    SubSeasonID = 1003
  },
  [16] = {
    ID = 16,
    RankRoleGroup = 4,
    RoleID = T.RT_2,
    SubSeasonID = 1003
  },
  [17] = {
    ID = 17,
    RankRoleGroup = 5,
    RoleID = T.RT_3,
    SubSeasonID = 1003
  },
  [18] = {
    ID = 18,
    RankRoleGroup = 6,
    RoleID = T.RT_4,
    SubSeasonID = 1003
  }
})
