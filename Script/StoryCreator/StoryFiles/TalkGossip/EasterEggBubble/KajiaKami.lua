return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17907576074544609643",
      startPort = "StoryStart",
      endStory = "17907576078814609662",
      endPort = "In"
    },
    {
      startStory = "17907576078814609662",
      startPort = "Success",
      endStory = "17907576074544609646",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17907576074544609643"] = {
      isStoryNode = true,
      key = "17907576074544609643",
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
    ["17907576074544609646"] = {
      isStoryNode = true,
      key = "17907576074544609646",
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
    ["17907576078814609662"] = {
      isStoryNode = true,
      key = "17907576078814609662",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1614, y = 270},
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
            startQuest = "17907576078814609667",
            startPort = "QuestStart",
            endQuest = "17907576078814609670",
            endPort = "In"
          },
          {
            startQuest = "17907576078814609670",
            startPort = "Out",
            endQuest = "17907576078814609668",
            endPort = "Success"
          }
        },
        nodeData = {
          ["17907576078814609667"] = {
            key = "17907576078814609667",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17907576078814609668"] = {
            key = "17907576078814609668",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17907576078814609669"] = {
            key = "17907576078814609669",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["17907576078814609670"] = {
            key = "17907576078814609670",
            type = "TalkNode",
            name = "法露茜希尔妲",
            pos = {x = 1418, y = 374},
            propsData = {
              IsNpcNode = false,
              FirstDialogueId = 90500036,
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
