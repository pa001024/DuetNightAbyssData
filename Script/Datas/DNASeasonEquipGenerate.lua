local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonEquipGenerate", {
  [1] = {
    DNASeasonEquipGenerateGroupId = 1,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Prop/Item/T_Coin_Main_Lv3.T_Coin_Main_Lv3"
  },
  [2] = {
    DNASeasonEquipGenerateGroupId = 2,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Prop/Item/T_Coin_Other_Mod.T_Coin_Other_Mod"
  },
  [3] = {
    DNASeasonEquipGenerateGroupId = 3,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Prop/Item/T_Coin_Main_Lv3.T_Coin_Main_Lv3"
  },
  [4] = {
    DNASeasonEquipGenerateGroupId = 4,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Prop/Item/T_Coin_Other_Mod.T_Coin_Other_Mod"
  },
  [5] = {
    DNASeasonEquipGenerateGroupId = 5,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Prop/Item/T_Coin_Main_Lv3.T_Coin_Main_Lv3"
  },
  [6] = {
    DNASeasonEquipGenerateGroupId = 6,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Prop/Item/T_Coin_Other_Mod.T_Coin_Other_Mod"
  },
  [7] = {
    DNASeasonEquipGenerateGroupId = 7,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Prop/Item/T_Coin_Main_Lv3.T_Coin_Main_Lv3"
  },
  [8] = {
    DNASeasonEquipGenerateGroupId = 8,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Prop/Item/T_Coin_Other_Mod.T_Coin_Other_Mod"
  },
  [9] = {
    DNASeasonEquipGenerateGroupId = 9,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Prop/Item/T_Coin_Main_Lv3.T_Coin_Main_Lv3"
  },
  [10] = {
    DNASeasonEquipGenerateGroupId = 10,
    Icon = "/Game/UI/Texture/Dynamic/Atlas/Prop/Item/T_Coin_Other_Mod.T_Coin_Other_Mod"
  }
})
