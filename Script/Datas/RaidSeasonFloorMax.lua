local T = {}
T.RT_1 = {
  [1] = 180,
  [2] = 180
}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("RaidSeasonFloorMax", {
  [1007] = T.RT_1,
  [1008] = T.RT_1
})
