local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonBagTab", {
  [1] = {
    BagTabId = 1,
    FullToast = "UI_SeasonBag_Toast_BagFull_01",
    MaxItemNum = 30,
    Name = "UI_SeasonBag_TabName_01"
  },
  [2] = {
    BagTabId = 2,
    FullToast = "UI_SeasonBag_Toast_BagFull_02",
    MaxItemNum = 30,
    Name = "UI_SeasonBag_TabName_02"
  },
  [3] = {
    BagTabId = 3,
    FullToast = "UI_SeasonBag_Toast_BagFull_03",
    MaxItemNum = 30,
    Name = "UI_SeasonBag_TabName_03"
  },
  [4] = {
    BagTabId = 4,
    FullToast = "UI_SeasonBag_Toast_BagFull_04",
    MaxItemNum = 30,
    Name = "UI_SeasonBag_TabName_04"
  }
})
