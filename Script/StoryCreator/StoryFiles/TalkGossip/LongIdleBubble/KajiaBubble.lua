return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "1790757297766281",
      startPort = "StoryStart",
      endStory = "1790757298400316",
      endPort = "In"
    },
    {
      startStory = "1790757298400316",
      startPort = "Success",
      endStory = "1790757297766284",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["1790757297766281"] = {
      isStoryNode = true,
      key = "1790757297766281",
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
    ["1790757297766284"] = {
      isStoryNode = true,
      key = "1790757297766284",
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
    ["1790757298400316"] = {
      isStoryNode = true,
      key = "1790757298400316",
      type = "StoryNode",
      name = "Aote放置",
      pos = {x = 1640, y = 352},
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
            startQuest = "1790757298401321",
            startPort = "QuestStart",
            endQuest = "1790757298401324",
            endPort = "In"
          },
          {
            startQuest = "1790757298401324",
            startPort = "Out",
            endQuest = "1790757298401322",
            endPort = "Success"
          }
        },
        nodeData = {
          ["1790757298401321"] = {
            key = "1790757298401321",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["1790757298401322"] = {
            key = "1790757298401322",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 1431.1818181818182, y = 295.45454545454544},
            propsData = {ModeType = 0}
          },
          ["1790757298401323"] = {
            key = "1790757298401323",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["1790757298401324"] = {
            key = "1790757298401324",
            type = "TalkNode",
            name = "对话节点",
            pos = {x = 1105.6363636363635, y = 287.909090909091},
            propsData = {
              IsNpcNode = false,
              FirstDialogueId = 90500000,
              FlowAssetPath = "",
              TalkType = "Bubble",
              BubblePlayType = "Once",
              UseProceduralCamera = false,
              ProceduralCameraId = 1,
              ShowSkipButton = true,
              ShowReviewButton = true,
              bBubblePlayCDEnable = false,
              BeginNewTargetPointName = "",
              EndNewTargetPointName = "",
              CameraLookAtTartgetPoint = "",
              RestoreStand = false,
              TalkActors = {},
              OverrideFailBlend = false
            }
          }
        },
        commentData = {}
      }
    }
  },
  commentData = {}
}
