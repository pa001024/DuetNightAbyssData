local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonMain", {
  [1] = {
    DNASeasonId = 1,
    EndTime = LocalTimeProxy(1799658000),
    PhaseCount = 1,
    PhaseDuration = {2160},
    StartTime = LocalTimeProxy(1793498400)
  }
})
