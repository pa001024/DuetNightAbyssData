local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("TopStage", {
  [1] = {
    [1] = {
      DNASeasonId = 1,
      StageIcon = "Texture2D'/Game/UI/Texture/Dynamic/Image/RougeLike/T_Rouge_Talent_Melee_AttackUP.T_Rouge_Talent_Melee_AttackUP'",
      StageName = "Title_TopLevel_1",
      StageTime = LocalTimeProxy(1761616800),
      TopStage = 1
    }
  }
})
