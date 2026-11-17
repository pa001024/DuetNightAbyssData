return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17907575553613457299",
      startPort = "StoryStart",
      endStory = "17907575561773457348",
      endPort = "In"
    },
    {
      startStory = "17907575561773457348",
      startPort = "Success",
      endStory = "17907575553623457302",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17907575553613457299"] = {
      isStoryNode = true,
      key = "17907575553613457299",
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
    ["17907575553623457302"] = {
      isStoryNode = true,
      key = "17907575553623457302",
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
    ["17907575561773457348"] = {
      isStoryNode = true,
      key = "17907575561773457348",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1522, y = 236},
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
            startQuest = "17907575561773457353",
            startPort = "QuestStart",
            endQuest = "17907575561773457356",
            endPort = "In"
          },
          {
            startQuest = "17907575561773457356",
            startPort = "Out",
            endQuest = "17907575561773457354",
            endPort = "Success"
          }
        },
        nodeData = {
          ["17907575561773457353"] = {
            key = "17907575561773457353",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17907575561773457354"] = {
            key = "17907575561773457354",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17907575561773457355"] = {
            key = "17907575561773457355",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["17907575561773457356"] = {
            key = "17907575561773457356",
            type = "TalkNode",
            name = "法露茜希尔妲",
            pos = {x = 1418, y = 374},
            propsData = {
              IsNpcNode = false,
              FirstDialogueId = 90500034,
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
