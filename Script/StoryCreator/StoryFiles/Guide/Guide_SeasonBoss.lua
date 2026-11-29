return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17955998555770",
      startPort = "StoryStart",
      endStory = "17955998555772",
      endPort = "In"
    },
    {
      startStory = "17955998555772",
      startPort = "Success",
      endStory = "17955998555771",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17955998555770"] = {
      isStoryNode = true,
      key = "17955998555770",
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
    ["17955998555771"] = {
      isStoryNode = true,
      key = "17955998555771",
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
    ["17955998555772"] = {
      isStoryNode = true,
      key = "17955998555772",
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
            startQuest = "17955998555773",
            startPort = "QuestStart",
            endQuest = "17955998555776",
            endPort = "In"
          },
          {
            startQuest = "17955998555776",
            startPort = "Out",
            endQuest = "17955998555774",
            endPort = "Success"
          }
        },
        nodeData = {
          ["17955998555773"] = {
            key = "17955998555773",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17955998555774"] = {
            key = "17955998555774",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17955998555775"] = {
            key = "17955998555775",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["17955998555776"] = {
            key = "17955998555776",
            type = "ShowGuideMainNode",
            name = "显示图文引导",
            pos = {x = 1472, y = 444},
            propsData = {GuideId = 170}
          }
        },
        commentData = {}
      }
    }
  },
  commentData = {}
}
