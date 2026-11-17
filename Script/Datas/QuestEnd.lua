local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("QuestEnd", {
  [13010101] = {
    EndId = 13010101,
    EndType = 0,
    RedoQuestId = 13010103
  },
  [13010102] = {
    EndId = 13010102,
    EndType = 0,
    RedoQuestId = 13010115
  },
  [13010103] = {
    EndId = 13010103,
    EndType = 0,
    RedoQuestId = 13010119
  },
  [13010104] = {
    EndId = 13010104,
    EndType = 0,
    RedoQuestId = 13010132
  },
  [13010105] = {
    EndId = 13010105,
    EndType = 1,
    RedoQuestId = 13010132
  }
})
