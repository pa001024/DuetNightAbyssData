local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonGlobalConstant", {
  DNASeasonSiftId = {
    ConstantName = "DNASeasonSiftId",
    ConstantValue = 1007
  },
  DNASeasonTempBagMaxslot = {
    ConstantName = "DNASeasonTempBagMaxslot",
    ConstantValue = 300
  },
  TalentTreeMobileVerticalOffset = {
    ConstantName = "TalentTreeMobileVerticalOffset",
    ConstantValue = -112.5
  },
  TalentTreeVerticalOffset = {
    ConstantName = "TalentTreeVerticalOffset",
    ConstantValue = 250
  }
})
