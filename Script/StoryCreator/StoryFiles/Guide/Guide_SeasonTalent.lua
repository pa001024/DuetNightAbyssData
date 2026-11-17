return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "179481599237100",
      startPort = "StoryStart",
      endStory = "179481599245019",
      endPort = "In"
    },
    {
      startStory = "179481599245019",
      startPort = "Success",
      endStory = "179481599252938",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["179481599237100"] = {
      isStoryNode = true,
      key = "179481599237100",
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
    ["179481599252938"] = {
      isStoryNode = true,
      key = "179481599252938",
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
    ["179481599245019"] = {
      isStoryNode = true,
      key = "179481599245019",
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
            startQuest = "179481599260857",
            startPort = "QuestStart",
            endQuest = "179481599268776",
            endPort = "In"
          },
          {
            startQuest = "179481599268776",
            startPort = "Out",
            endQuest = "179481599276695",
            endPort = "Success"
          }
        },
        nodeData = {
          ["179481599260857"] = {
            key = "179481599260857",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["179481599276695"] = {
            key = "179481599276695",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2800, y = 300},
            propsData = {ModeType = 0}
          },
          ["179481599284614"] = {
            key = "179481599284614",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["179481599268776"] = {
            key = "179481599268776",
            type = "ShowGuideMainNode",
            name = "显示图文引导",
            pos = {x = 1472, y = 444},
            propsData = {GuideId = 166}
          }
        },
        commentData = {}
      }
    }
  },
  commentData = {}
}
