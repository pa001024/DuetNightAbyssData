local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonCommissions", {
  [24101] = {
    CommissionsRuleId = 1,
    DungeonId = 24101,
    Sort = 1,
    TabImagePath = "Texture2D'/Game/UI/Texture/Dynamic/Image/Sesaon/T_Season_Depute_01.T_Season_Depute_01'"
  },
  [24102] = {
    CommissionsRuleId = 2,
    DungeonId = 24102,
    Sort = 2,
    TabImagePath = "Texture2D'/Game/UI/Texture/Dynamic/Image/Sesaon/T_Season_Depute_03.T_Season_Depute_03'"
  },
  [24103] = {
    CommissionsRuleId = 3,
    DungeonId = 24103,
    Sort = 3,
    TabImagePath = "Texture2D'/Game/UI/Texture/Dynamic/Image/Sesaon/T_Season_Depute_04.T_Season_Depute_04'"
  },
  [24104] = {
    CommissionsRuleId = 4,
    DungeonId = 24104,
    Sort = 4,
    TabImagePath = "Texture2D'/Game/UI/Texture/Dynamic/Image/Sesaon/T_Season_Depute_02.T_Season_Depute_02'"
  }
})
