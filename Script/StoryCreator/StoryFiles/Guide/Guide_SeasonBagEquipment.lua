return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "179481599310000",
      startPort = "StoryStart",
      endStory = "179481599317919",
      endPort = "In"
    },
    {
      startStory = "179481599317919",
      startPort = "Success",
      endStory = "179481599325838",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["179481599310000"] = {
      isStoryNode = true,
      key = "179481599310000",
      type = "StoryStartNode",
      name = "StoryStart",
      pos = {x = 800, y = 300},
      propsData = {QuestChainId = 0},
      questNodeData = {
        lineData = {},
        nodeData = {},
        commentData = {}
      }
    },
    ["179481599325838"] = {
      isStoryNode = true,
      key = "179481599325838",
      type = "StoryEndNode",
      name = "StoryEnd",
      pos = {x = 2800, y = 300},
      propsData = {},
      questNodeData = {
        lineData = {},
        nodeData = {},
        commentData = {}
      }
    },
    ["179481599317919"] = {
      isStoryNode = true,
      key = "179481599317919",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1758, y = 314},
      propsData = {
        QuestId = 0,
        QuestDescriptionComment = "",
        QuestDescription = "",
        QuestDeatil = "",
        TaskRegionReName = "",
        TaskSubRegionReName = "",
        RecommendLevel = -1,
        bIsStartQuest = false,
        bIsEndQuest = false,
        bIsNotifyGameMode = true,
        bIsStartChapter = false,
        bIsEndChapter = false,
        bIsPlayBlackScreenOnComplete = false,
        bIsPlayBlackScreenOnFail = false,
        bIsDynamicEvent = false,
        ResurgencePoint = "",
        bUseQuestCoordinate = false,
        bDeadTriggerQuestFail = false,
        IsFairyLand = false,
        SubRegionId = 0,
        SubRegionIdList = {},
        StoryGuideType = "Point",
        StoryGuidePointName = "",
        JumpId = 0,
        IsBacktrack = false
      },
      questNodeData = {
        lineData = {
          {
            startQuest = "179481599333757",
            startPort = "QuestStart",
            endQuest = "179481599341676",
            endPort = "In"
          },
          {
            startQuest = "179481599341676",
            startPort = "Out",
            endQuest = "179481599349595",
            endPort = "Success"
          }
        },
        nodeData = {
          ["179481599333757"] = {
            key = "179481599333757",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["179481599349595"] = {
            key = "179481599349595",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2800, y = 300},
            propsData = {ModeType = 0}
          },
          ["179481599357514"] = {
            key = "179481599357514",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["179481599341676"] = {
            key = "179481599341676",
            type = "ShowGuideMainNode",
            name = "显示图文引导",
            pos = {x = 1472, y = 444},
            propsData = {GuideId = 171}
          }
        },
        commentData = {}
      }
    }
  },
  commentData = {}
}
