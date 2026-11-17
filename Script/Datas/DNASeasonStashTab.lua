local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("DNASeasonStashTab", {
  [1] = {
    MaxItemNum = 50,
    Name = "UI_SeasonBag_Stash_Tab",
    StashTabId = 1
  },
  [2] = {
    MaxItemNum = 50,
    Name = "UI_SeasonBag_Stash_Tab",
    StashTabId = 2,
    UnlockResource = {
      [7000101] = 10000
    }
  },
  [3] = {
    MaxItemNum = 50,
    Name = "UI_SeasonBag_Stash_Tab",
    StashTabId = 3,
    UnlockResource = {
      [7000101] = 40000
    }
  },
  [4] = {
    MaxItemNum = 50,
    Name = "UI_SeasonBag_Stash_Tab",
    StashTabId = 4,
    UnlockResource = {
      [7000101] = 100000
    }
  },
  [5] = {
    MaxItemNum = 50,
    Name = "UI_SeasonBag_Stash_Tab",
    StashTabId = 5,
    UnlockResource = {
      [7000101] = 250000
    }
  },
  [6] = {
    MaxItemNum = 50,
    Name = "UI_SeasonBag_Stash_Tab",
    StashTabId = 6,
    UnlockResource = {
      [7000101] = 500000
    }
  },
  [7] = {
    MaxItemNum = 50,
    Name = "UI_SeasonBag_Stash_Tab",
    StashTabId = 7,
    UnlockResource = {
      [7000101] = 1000000
    }
  },
  [8] = {
    MaxItemNum = 50,
    Name = "UI_SeasonBag_Stash_Tab",
    StashTabId = 8,
    UnlockResource = {
      [7000101] = 2000000
    }
  },
  [9] = {
    MaxItemNum = 50,
    Name = "UI_SeasonBag_Stash_Tab",
    StashTabId = 9,
    UnlockResource = {
      [7000101] = 5000000
    }
  },
  [10] = {
    MaxItemNum = 50,
    Name = "UI_SeasonBag_Stash_Tab",
    StashTabId = 10,
    UnlockResource = {
      [7000101] = 10000000
    }
  }
})
