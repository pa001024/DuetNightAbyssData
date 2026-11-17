local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonQuestBuffType", {
  EquipMaterial = {
    BuffDes = "SeasonBuff_EquipMaterial",
    BuffName = "EquipMaterial",
    Icon = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Season/T_Season_DropBuff_02.T_Season_DropBuff_02'",
    SIcon = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Season/T_Season_MiniDropBuff_02.T_Season_MiniDropBuff_02'"
  },
  GemPiece = {
    BuffDes = "SeasonBuff_GemPiece",
    BuffName = "GemPiece",
    Icon = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Season/T_Season_DropBuff_01.T_Season_DropBuff_01'",
    SIcon = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Season/T_Season_MiniDropBuff_01.T_Season_MiniDropBuff_01'"
  },
  SeasonCoin = {
    BuffDes = "SeasonBuff_SeasonCoin",
    BuffName = "SeasonCoin",
    Icon = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Season/T_Season_DropBuff_05.T_Season_DropBuff_05'",
    SIcon = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Season/T_Season_MiniDropBuff_05.T_Season_MiniDropBuff_05'"
  },
  SeasonExp = {
    BuffDes = "SeasonBuff_SeasonExp",
    BuffName = "SeasonExp",
    Icon = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Season/T_Season_DropBuff_03.T_Season_DropBuff_03'",
    SIcon = "Texture2D'/Game/UI/Texture/Dynamic/Atlas/Season/T_Season_MiniDropBuff_03.T_Season_MiniDropBuff_03'"
  }
})
