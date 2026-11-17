local T = {}
T.RT_1 = {"CharTitle"}
local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("CharTrialEvent", {
  [105101013] = {
    CharId = 2401,
    CharTrialId = 101016,
    ColorVarName = "Type_Water",
    Eventld = 105101013,
    HideBPNode = T.RT_1,
    InterfaceJumpId = 57,
    TrialReward = 20000,
    TrialType = "Char",
    WalnutId = 1008
  },
  [105101014] = {
    CharId = 1801,
    CharTrialId = 101017,
    ColorVarName = "Type_Light",
    Eventld = 105101014,
    HideBPNode = T.RT_1,
    InterfaceJumpId = 57,
    TrialReward = 20000,
    TrialType = "Char",
    WalnutId = 1005
  },
  [105101015] = {
    CharId = 1503,
    CharTrialId = 101019,
    ColorVarName = "Type_Light",
    Eventld = 105101015,
    HideBPNode = T.RT_1,
    InterfaceJumpId = 57,
    TrialReward = 20000,
    TrialType = "Char",
    WalnutId = 1004
  },
  [105101016] = {
    CharId = 4102,
    CharTrialId = 101021,
    ColorVarName = "Type_Thunder",
    Eventld = 105101016,
    HideBPNode = T.RT_1,
    InterfaceJumpId = 57,
    TrialReward = 20000,
    TrialType = "Char",
    WalnutId = 1016
  },
  [105101017] = {
    CharId = 4201,
    CharTrialId = 101022,
    ColorVarName = "Type_Thunder",
    Eventld = 105101017,
    HideBPNode = T.RT_1,
    InterfaceJumpId = 57,
    TrialReward = 20000,
    TrialType = "Char",
    WalnutId = 1017
  },
  [105101018] = {
    CharId = 1504,
    CharTrialId = 101024,
    ColorVarName = "Type_Light",
    Eventld = 105101018,
    HideBPNode = T.RT_1,
    InterfaceJumpId = 57,
    TrialReward = 20000,
    TrialType = "Char",
    WalnutId = 1024
  },
  [105101019] = {
    CharId = 3202,
    CharTrialId = 101025,
    ColorVarName = "Type_Fire",
    Eventld = 105101019,
    HideBPNode = T.RT_1,
    InterfaceJumpId = 57,
    TrialReward = 20000,
    TrialType = "Char",
    WalnutId = 1013
  },
  [105101020] = {
    CharId = 1102,
    CharTrialId = 101026,
    ColorVarName = "Type_Dark",
    Eventld = 105101020,
    HideBPNode = T.RT_1,
    InterfaceJumpId = 57,
    TrialReward = 20000,
    TrialType = "Char",
    WalnutId = 1025
  },
  [105101021] = {
    CharId = 3102,
    CharTrialId = 101027,
    ColorVarName = "Type_Fire",
    Eventld = 105101021,
    HideBPNode = T.RT_1,
    InterfaceJumpId = 57,
    TrialReward = 20000,
    TrialType = "Char",
    WalnutId = 1010
  },
  [105101022] = {
    CharId = 2102,
    CharTrialId = 101030,
    ColorVarName = "Type_Water",
    Eventld = 105101022,
    HideBPNode = T.RT_1,
    InterfaceJumpId = 57,
    TrialReward = 20000,
    TrialType = "Char",
    WalnutId = 1026
  },
  [105101023] = {
    CharId = 3104,
    CharTrialId = 101032,
    ColorVarName = "Type_Fire",
    Eventld = 105101023,
    HideBPNode = T.RT_1,
    InterfaceJumpId = 57,
    TrialReward = 20000,
    TrialType = "Char",
    WalnutId = 1027
  },
  [105101024] = {
    CharId = 4103,
    CharTrialId = 101034,
    ColorVarName = "Type_Thunder",
    Eventld = 105101024,
    HideBPNode = T.RT_1,
    InterfaceJumpId = 57,
    TrialReward = 20000,
    TrialType = "Char",
    WalnutId = 1028
  },
  [105102011] = {
    CharId = 5301,
    CharTrialId = 101012,
    ColorVarName = "Type_Wind",
    Eventld = 105102011,
    GachaTabId = 2,
    HideBPNode = T.RT_1,
    SkinId = 530101,
    TrialReward = 20000,
    TrialType = "Skin"
  },
  [105102012] = {
    CharId = 2101,
    CharTrialId = 101014,
    ColorVarName = "Type_Water",
    Eventld = 105102012,
    GachaTabId = 1,
    HideBPNode = T.RT_1,
    SkinId = 210102,
    TrialReward = 20000,
    TrialType = "Skin"
  },
  [105102013] = {
    CharId = 5101,
    CharTrialId = 101015,
    ColorVarName = "Type_Wind",
    Eventld = 105102013,
    GachaTabId = 1,
    HideBPNode = T.RT_1,
    SkinId = 510101,
    TrialReward = 20000,
    TrialType = "Skin"
  },
  [105102014] = {
    CharId = 2401,
    CharTrialId = 101018,
    ColorVarName = "Type_Water",
    Eventld = 105102014,
    GachaTabId = 3,
    HideBPNode = T.RT_1,
    SkinId = 240101,
    TrialReward = 20000,
    TrialType = "Skin"
  },
  [105102015] = {
    CharId = 4102,
    CharTrialId = 101020,
    ColorVarName = "Type_Light",
    Eventld = 105102015,
    GachaTabId = 4,
    HideBPNode = T.RT_1,
    SkinId = 410201,
    TrialReward = 20000,
    TrialType = "Skin"
  },
  [105102016] = {
    CharId = 1504,
    CharTrialId = 101023,
    ColorVarName = "Type_Light",
    Eventld = 105102016,
    GachaTabId = 5,
    HideBPNode = T.RT_1,
    SkinId = 150401,
    TrialReward = 20000,
    TrialType = "Skin"
  },
  [105102022] = {
    CharId = 1102,
    CharTrialId = 101028,
    ColorVarName = "Type_Dark",
    Eventld = 105102022,
    GachaTabId = 6,
    HideBPNode = T.RT_1,
    SkinId = 110201,
    TrialReward = 20000,
    TrialType = "Skin"
  },
  [105102023] = {
    CharId = 2101,
    CharTrialId = 101029,
    ColorVarName = "Type_Water",
    Eventld = 105102023,
    HideBPNode = T.RT_1,
    InterfaceJumpId = 113,
    SkinId = 210101,
    TrialReward = 20000,
    TrialType = "Skin"
  },
  [105102024] = {
    CharId = 2102,
    CharTrialId = 101031,
    ColorVarName = "Type_Water",
    Eventld = 105102024,
    GachaTabId = 7,
    HideBPNode = T.RT_1,
    SkinId = 210201,
    TrialReward = 20000,
    TrialType = "Skin"
  },
  [105102025] = {
    CharId = 3104,
    CharTrialId = 101033,
    ColorVarName = "Type_Fire",
    Eventld = 105102025,
    GachaTabId = 8,
    HideBPNode = T.RT_1,
    SkinId = 310401,
    TrialReward = 20000,
    TrialType = "Skin"
  },
  [105102026] = {
    CharId = 4103,
    CharTrialId = 101035,
    ColorVarName = "Type_Thunder",
    Eventld = 105102026,
    GachaTabId = 9,
    HideBPNode = T.RT_1,
    SkinId = 410301,
    TrialReward = 20000,
    TrialType = "Skin"
  },
  [105102027] = {
    CharId = 3203,
    CharTrialId = 101036,
    ColorVarName = "Type_Fire",
    Eventld = 105102027,
    GachaTabId = 10,
    HideBPNode = T.RT_1,
    SkinId = 320301,
    TrialReward = 20002,
    TrialType = "Skin"
  }
})
