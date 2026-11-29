return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17955998555777",
      startPort = "StoryStart",
      endStory = "17955998555779",
      endPort = "In"
    },
    {
      startStory = "17955998555779",
      startPort = "Success",
      endStory = "17955998555778",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17955998555777"] = {
      isStoryNode = true,
      key = "17955998555777",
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
    ["17955998555778"] = {
      isStoryNode = true,
      key = "17955998555778",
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
    ["17955998555779"] = {
      isStoryNode = true,
      key = "17955998555779",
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
            startQuest = "179559985557710",
            startPort = "QuestStart",
            endQuest = "179559985557713",
            endPort = "In"
          },
          {
            startQuest = "179559985557713",
            startPort = "Out",
            endQuest = "179559985557711",
            endPort = "Success"
          }
        },
        nodeData = {
          ["179559985557710"] = {
            key = "179559985557710",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["179559985557711"] = {
            key = "179559985557711",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2800, y = 300},
            propsData = {ModeType = 0}
          },
          ["179559985557712"] = {
            key = "179559985557712",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["179559985557713"] = {
            key = "179559985557713",
            type = "ShowGuideMainNode",
            name = "显示图文引导",
            pos = {x = 1472, y = 444},
            propsData = {GuideId = 169}
          }
        },
        commentData = {}
      }
    }
  },
  commentData = {}
}
