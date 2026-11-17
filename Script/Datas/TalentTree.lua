local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("TalentTree", {
  [1] = {
    TalentNumAll = 100,
    TalentNumOn = 0,
    TalentTree = 1
  },
  [2] = {
    TalentNumAll = 100,
    TalentNumOn = 0,
    TalentTree = 2
  },
  [3] = {
    TalentNumAll = 100,
    TalentNumOn = 0,
    TalentTree = 3
  }
})
