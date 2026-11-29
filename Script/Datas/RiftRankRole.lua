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
    RoleID = {
      3101,
      3102,
      3103,
      3104,
      3201,
      3202,
      3203,
      3301
    },
    SubSeasonID = 1001
  },
  [2] = {
    ID = 2,
    RankRoleGroup = 2,
    RoleID = {
      2101,
      2102,
      2201,
      220101,
      2301,
      2401
    },
    SubSeasonID = 1001
  },
  [3] = {
    ID = 3,
    RankRoleGroup = 3,
    RoleID = {
      5101,
      5102,
      5301,
      5401
    },
    SubSeasonID = 1001
  },
  [4] = {
    ID = 4,
    RankRoleGroup = 4,
    RoleID = {
      4101,
      4102,
      4103,
      4201,
      4202,
      4301
    },
    SubSeasonID = 1001
  },
  [5] = {
    ID = 5,
    RankRoleGroup = 5,
    RoleID = {
      1501,
      1502,
      1503,
      1504,
      1601,
      160101,
      1801
    },
    SubSeasonID = 1001
  },
  [6] = {
    ID = 6,
    RankRoleGroup = 6,
    RoleID = {
      1101,
      1102,
      1103,
      1201,
      120101
    },
    SubSeasonID = 1001
  }
})
