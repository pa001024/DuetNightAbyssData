local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("SystemUIName", {
  [102001] = {
    EventId = 102001,
    TabChangeAudioPath = "event:/ui/activity/huaxu_sub_page_in",
    Title = "Event_Title_102001",
    UIName = "ActivityEastTask"
  },
  [102002] = {
    EventId = 102002,
    TabChangeAudioPath = "event:/ui/activity/explor_sub_page_in",
    Title = "Event_Title_102002",
    UIName = "ActivityChezhanTask"
  },
  [102003] = {
    EventId = 102003,
    TabChangeAudioPath = "event:/ui/activity/explor_sub_page_in",
    Title = "Event_Title_102003",
    UIName = "ActivityChezhanTask15"
  },
  [102004] = {
    EventId = 102004,
    TabChangeAudioPath = "event:/ui/activity/explor_sub_page_in",
    Title = "Event_Title_102004",
    UIName = "ActivityChezhanTask16"
  },
  [102005] = {
    EventId = 102005,
    TabChangeAudioPath = "event:/ui/activity/explor_sub_page_in",
    Title = "Event_Title_102005",
    UIName = "ActivityLiseTask"
  },
  [102007] = {
    EventId = 102007,
    TabChangeAudioPath = "event:/ui/activity/explor_sub_page_in",
    Title = "Event_Title_102007",
    UIName = "ActivityKajiaTask"
  },
  [1020012] = {
    EventId = 1020012,
    TabChangeAudioPath = "event:/ui/activity/huaxu_sub_page_in",
    Title = "Event_Title_102001",
    UIName = "ActivityEastTask02"
  }
})
