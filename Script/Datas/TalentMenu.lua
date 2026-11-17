local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("TalentMenu", {
  [1] = {
    ResourceId = 7000001,
    ResourceNum = 1,
    TalentType = 1
  },
  [2] = {
    ResourceId = 7000001,
    ResourceNum = 1,
    TalentType = 2
  },
  [3] = {
    ResourceId = 7000001,
    ResourceNum = 1,
    TalentType = 3
  },
  [4] = {
    ResourceId = 7000001,
    ResourceNum = 1,
    TalentType = 4
  }
})
