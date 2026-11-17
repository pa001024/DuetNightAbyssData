local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("PointEvent", {
  [210202] = {
    Duration = 0.3,
    EndSkillEffects = {210224},
    FXId = 210201,
    ID = 210202
  }
})
