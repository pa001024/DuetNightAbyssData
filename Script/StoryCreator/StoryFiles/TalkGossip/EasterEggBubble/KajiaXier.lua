return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17907574900812304944",
      startPort = "StoryStart",
      endStory = "17907574914572305012",
      endPort = "In"
    },
    {
      startStory = "17907574914572305012",
      startPort = "Success",
      endStory = "17907574900812304947",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17907574900812304944"] = {
      isStoryNode = true,
      key = "17907574900812304944",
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
    ["17907574900812304947"] = {
      isStoryNode = true,
      key = "17907574900812304947",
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
    ["17907574914572305012"] = {
      isStoryNode = true,
      key = "17907574914572305012",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1606, y = 244},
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
            startQuest = "17907574914572305017",
            startPort = "QuestStart",
            endQuest = "17907574914572305020",
            endPort = "In"
          },
          {
            startQuest = "17907574914572305020",
            startPort = "Out",
            endQuest = "17907574914572305018",
            endPort = "Success"
          }
        },
        nodeData = {
          ["17907574914572305017"] = {
            key = "17907574914572305017",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17907574914572305018"] = {
            key = "17907574914572305018",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17907574914572305019"] = {
            key = "17907574914572305019",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["17907574914572305020"] = {
            key = "17907574914572305020",
            type = "TalkNode",
            name = "法露茜希尔妲",
            pos = {x = 1418, y = 374},
            propsData = {
              IsNpcNode = false,
              FirstDialogueId = 90500033,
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
