local T = {}
T.RT_1 = {
  202,
  203,
  204
}
T.RT_2 = {211}
T.RT_3 = {
  201,
  203,
  205
}
T.RT_4 = {
  201,
  204,
  205
}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonEquipSlot", {
  [1] = {
    BaseAffixId = 102,
    EquipSlot = 1,
    MaxInlayCount = 2,
    SlotName = "UI_DNASeasonEquip_Slot_Head",
    TemperAffixPoolId = T.RT_1
  },
  [2] = {
    BaseAffixId = 103,
    EquipSlot = 2,
    MaxInlayCount = 2,
    SlotName = "UI_DNASeasonEquip_Slot_Chest",
    TemperAffixPoolId = T.RT_1
  },
  [3] = {
    BaseAffixId = 101,
    EquipSlot = 3,
    MaxInlayCount = 2,
    SlotName = "UI_DNASeasonEquip_Slot_Hands",
    TemperAffixPoolId = T.RT_3
  },
  [4] = {
    BaseAffixId = 105,
    EquipSlot = 4,
    MaxInlayCount = 2,
    SlotName = "UI_DNASeasonEquip_Slot_Feet",
    TemperAffixPoolId = T.RT_4
  },
  [5] = {
    BaseAffixId = 104,
    EquipSlot = 5,
    MaxInlayCount = 1,
    SlotName = "UI_DNASeasonEquip_Slot_Waist",
    TemperAffixPoolId = T.RT_3
  },
  [6] = {
    BaseAffixId = 111,
    EquipSlot = 6,
    MaxInlayCount = 1,
    SlotName = "UI_DNASeasonEquip_Slot_Necklace",
    TemperAffixPoolId = T.RT_4
  },
  [7] = {
    BaseAffixId = 106,
    EquipSlot = 7,
    MaxInlayCount = 1,
    SlotName = "UI_DNASeasonEquip_Slot_Ring",
    TemperAffixPoolId = T.RT_1
  },
  [8] = {
    BaseAffixId = 107,
    EquipSlot = 8,
    SlotName = "UI_DNASeasonEquip_Slot_Amulet",
    TemperAffixPoolId = T.RT_2
  },
  [9] = {
    BaseAffixId = 108,
    EquipSlot = 9,
    SlotName = "UI_DNASeasonEquip_Slot_CrystalBall",
    TemperAffixPoolId = T.RT_2
  },
  [10] = {
    BaseAffixId = 109,
    EquipSlot = 10,
    SlotName = "UI_DNASeasonEquip_Slot_SpellBook",
    TemperAffixPoolId = T.RT_2
  },
  [11] = {
    BaseAffixId = 110,
    EquipSlot = 11,
    SlotName = "UI_DNASeasonEquip_Slot_Shield",
    TemperAffixPoolId = T.RT_2
  }
})
