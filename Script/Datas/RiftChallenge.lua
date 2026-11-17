local T = {}
T.RT_1 = {1}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("RiftChallenge", {
  [101] = {
    ChallengeID = 101,
    ChallengeType = 1,
    DetailDesc = "UI_Rift_Trial_Desc_1",
    DetailTitle = "UI_Rift_SurvivalTrialDesc",
    DropBonusId = T.RT_1,
    DropBonusRate = {3000},
    Icon = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Season/T_Season_IconTrial01.T_Season_IconTrial01'",
    Param1 = 0,
    Title = "UI_Rift_SurvivalTrialTitle"
  },
  [201] = {
    ChallengeID = 201,
    ChallengeType = 2,
    DetailDesc = "UI_Rift_Trial_Desc_2",
    DetailTitle = "UI_Rift_SwiftTrialDesc",
    DropBonusId = T.RT_1,
    DropBonusRate = {2000},
    Icon = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Season/T_Season_IconTrial02.T_Season_IconTrial02'",
    Param1 = 300,
    Title = "UI_Rift_SwiftTrialTitle"
  }
})
