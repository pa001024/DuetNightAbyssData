local CommonConst = require("CommonConst")
local M = {}
M.MainUIName = "DNASeasonBag"
M.ContainerType = CommonConst.DNASeasonItemContainerType
M.SortRule = {Score = 1, Rarity = 2}
M.LeftPanel = {
  None = "None",
  Stash = "Stash",
  Craft = "Craft"
}
M.RightPanel = {Backpack = "Backpack", Equipping = "Equipping"}
M.BagTipsType = {
  Backpack = "Backpack",
  Equipping = "Equipping",
  EquipmentPanel = "EquipmentPanel",
  CraftStash = "CraftStash",
  CraftMaterial = "CraftMaterial"
}
M.CraftType = {
  Sell = "Sell",
  Punch = "Punch",
  Enchant = "Enchant",
  Temper = "Temper",
  FinalForge = "FinalForge"
}
M.CraftHelpPopupIds = {}
M.CraftOrder = {
  "Sell",
  "Punch",
  "FinalForge",
  "Enchant",
  "Temper"
}
M.RecycleMode = {Sell = "Sell", Breakdown = "Breakdown"}
M.PunchMode = {
  Add = "Add",
  Inlay = "Inlay",
  Detach = "Detach"
}
M.DetailPanel = {
  Material = "Material",
  Attribute = "Attribute",
  Temporary = "Temporary",
  Phantom = "Phantom",
  SelectAffix = "SelectAffix",
  EnchantCandidates = "EnchantCandidates",
  TemperPreview = "TemperPreview",
  TemperSelect = "TemperSelect"
}
M.Event = {
  OnDataChanged = "OnDataChanged",
  OnStateChanged = "OnStateChanged",
  OnSelectionChanged = "OnSelectionChanged",
  OnRecycleQuantityChanged = "OnRecycleQuantityChanged",
  OnCraftEquipPlaced = "OnCraftEquipPlaced",
  OnCraftInlayPlaced = "OnCraftInlayPlaced",
  OnOperationFinished = "OnOperationFinished",
  OnDetailRequested = "OnDetailRequested"
}
M.Reason = {
  DataUnavailable = "DataUnavailable",
  InvalidPosition = "InvalidPosition",
  EmptySlot = "EmptySlot",
  EmptySort = "EmptySort",
  InvalidTarget = "InvalidTarget",
  SelectAffix = "SelectAffix",
  StashLocked = "StashLocked",
  ContractPending = "ContractPending",
  ViewOpening = "ViewOpening",
  ViewClosing = "ViewClosing",
  ViewCreateFailed = "ViewCreateFailed",
  ViewBindingMissing = "ViewBindingMissing",
  ViewMountFailed = "ViewMountFailed",
  ConfigMissing = "ConfigMissing",
  NotEnoughResource = "NotEnoughResource",
  Busy = "Busy",
  FavoriteProtected = "FavoriteProtected",
  BagFull = "BagFull",
  BagPageFull = "BagPageFull",
  StashFull = "StashFull",
  LimitReached = "LimitReached",
  CrossSeasonRestricted = "CrossSeasonRestricted",
  CraftUnsupported = "CraftUnsupported",
  PunchInlayUnavailable = "PunchInlayUnavailable",
  PunchDetachUnavailable = "PunchDetachUnavailable",
  DungeonRestricted = "DungeonRestricted"
}
M.ReasonText = {
  InvalidTarget = "UI_SeasonBag_Tip_InvalidTarget",
  StashLocked = "UI_SeasonBag_Tip_StashLocked",
  NotEnoughResource = "UI_SeasonBag_Tip_NotEnoughResource",
  Busy = "UI_SeasonBag_Tip_Busy",
  FavoriteProtected = "UI_SeasonBag_Tip_FavoriteProtected",
  BagFull = "UI_SeasonBag_Tip_BagFull",
  StashFull = "UI_SeasonBag_Tip_StashFull",
  LimitReached = "UI_SeasonBag_Tip_LimitReached",
  DungeonRestricted = "UI_Tosat_PhantomSummon_InBattle",
  EmptySort = "UI_SeasonBag_Toast_EmptyBagSort"
}
M.DragHorizontalAngle = 60
M.DragLongPressTime = 0.2
M.DragAutoScrollSpeed = 15
M.DragAutoScrollEdge = 40

function M.IsAssistPage(PageIndex)
  local Row = DataMgr.DNASeasonBagTab and DataMgr.DNASeasonBagTab[PageIndex]
  return nil ~= Row and 2 == PageIndex
end

M.TextMap = {
  CraftStash = "UI_EquipCraft_Title",
  DungeonRecycle = "UI_SeasonBag_DungeonRecycle",
  Material = "UI_SeasonBag_Material",
  Temporary = "UI_SeasonBag_Temporary",
  AttrInfo = "UI_Title_SeasonBagAttribute",
  EquipGain = "UI_Title_SeasonBagPhantomAttribute"
}
M.CraftText = {
  Sell = "UI_EquipCraft_RecycleTitle",
  Punch = "UI_EquipCraft_SocketTitle",
  Enchant = "UI_EquipCraft_EnchantTitle",
  Temper = "UI_EquipCraft_TemperTitle",
  FinalForge = "UI_EquipCraft_RefineFinalDesc"
}
return M
