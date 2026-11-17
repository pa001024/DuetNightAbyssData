return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17896304393001698866",
      startPort = "StoryStart",
      endStory = "17896304393001698868",
      endPort = "In"
    },
    {
      startStory = "17896304393001698868",
      startPort = "Success",
      endStory = "17896304393001698867",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17896304393001698866"] = {
      isStoryNode = true,
      key = "17896304393001698866",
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
    ["17896304393001698867"] = {
      isStoryNode = true,
      key = "17896304393001698867",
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
    ["17896304393001698868"] = {
      isStoryNode = true,
      key = "17896304393001698868",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1668, y = 312},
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
            startQuest = "17896304393001698869",
            startPort = "QuestStart",
            endQuest = "17896304393001698872",
            endPort = "In"
          },
          {
            startQuest = "17896304393001698872",
            startPort = "Out",
            endQuest = "17896304393001698870",
            endPort = "Success"
          }
        },
        nodeData = {
          ["17896304393001698869"] = {
            key = "17896304393001698869",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17896304393001698870"] = {
            key = "17896304393001698870",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17896304393001698871"] = {
            key = "17896304393001698871",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["17896304393001698872"] = {
            key = "17896304393001698872",
            type = "TalkNode",
            name = "法露茜希尔妲",
            pos = {x = 1418, y = 374},
            propsData = {
              IsNpcNode = false,
              FirstDialogueId = 90400034,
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
