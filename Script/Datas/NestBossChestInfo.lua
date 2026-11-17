local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("NestBossChestInfo", {
  [5001] = {ChestUnitId = 37901, KeyId = 5001},
  [5002] = {ChestUnitId = 37902, KeyId = 5002},
  [5003] = {ChestUnitId = 37903, KeyId = 5003}
})
