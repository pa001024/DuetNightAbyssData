local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonResourceTab", {
  [1] = {
    Name = "UI_SeasonBag_Material_Basic",
    ResourceList = {
      7000101,
      7000002,
      7000003,
      7000004
    },
    ResourceTabId = 1
  },
  [2] = {
    Name = "UI_SeasonBag_Material_Refine",
    ResourceList = {
      7000102,
      7000103,
      7000104,
      7000105
    },
    ResourceTabId = 2
  },
  [3] = {
    Name = "UI_SeasonBag_Material_Socket",
    ResourceList = {7001001},
    ResourceTabId = 3
  }
})
