local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonQuestMain", {
  [1] = {
    DNASeasonID = 1,
    ImagePath = "Texture2D'/Game/UI/Texture/Dynamic/Image/Sesaon/T_Season_01_ImageQuest.T_Season_01_ImageQuest'",
    PhaseCoreQuest = {
      [10200601] = 1020060101,
      [10200602] = 1020060201,
      [10200603] = 1020060301,
      [10200604] = 1020060401,
      [10200605] = 1020060501
    },
    RelatedEventId = 102006
  }
})
