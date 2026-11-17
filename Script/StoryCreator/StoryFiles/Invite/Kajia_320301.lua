return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "1791879724172837",
      startPort = "StoryStart",
      endStory = "17918798290721087",
      endPort = "In"
    },
    {
      startStory = "17918798290721087",
      startPort = "Success",
      endStory = "1791879724172840",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["1791879724172837"] = {
      isStoryNode = true,
      key = "1791879724172837",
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
    ["1791879724172840"] = {
      isStoryNode = true,
      key = "1791879724172840",
      type = "StoryEndNode",
      name = "StoryEnd",
      pos = {x = 1435, y = 302.75},
      propsData = {},
      questNodeData = {
        lineData = {},
        nodeData = {},
        commentData = {}
      }
    },
    ["17918798290721087"] = {
      isStoryNode = true,
      key = "17918798290721087",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1118, y = 292},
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
            startQuest = "17918798290721088",
            startPort = "QuestStart",
            endQuest = "17918798806082215",
            endPort = "In"
          },
          {
            startQuest = "17918798806082215",
            startPort = "Out",
            endQuest = "17918798290721091",
            endPort = "Success"
          }
        },
        nodeData = {
          ["17918798290721088"] = {
            key = "17918798290721088",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17918798290721091"] = {
            key = "17918798290721091",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 1456.5, y = 297.75},
            propsData = {ModeType = 0}
          },
          ["17918798290721094"] = {
            key = "17918798290721094",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 1640, y = 462},
            propsData = {}
          },
          ["17918798806082215"] = {
            key = "17918798806082215",
            type = "TalkNode",
            name = "对话节点",
            pos = {x = 1132.5281954887218, y = 288.4999999999999},
            propsData = {
              IsNpcNode = false,
              bUseFlowAssetActors = true,
              FirstDialogueId = 80290101,
              FlowAssetPath = "DialogueAsset'/Game/Dialogue/Invite/80290101.80290101'",
              TalkType = "FixSimple",
              TalkStageName = "",
              BlendInTime = 0,
              BlendOutTime = 0,
              InType = "FadeIn",
              OutType = "FadeOut",
              ShowFadeDetail = false,
              BlendEaseExp = 2,
              UseProceduralCamera = false,
              ProceduralCameraId = 1,
              HideNpcs = true,
              HideMonsters = true,
              bHidePickup = true,
              bHideSkillCreature = true,
              HideMechanismsFX = true,
              ShowSkipButton = true,
              ShowReviewButton = true,
              ShowWikiButton = true,
              SkipToOption = true,
              DisableNpcOptimization = false,
              DoNotReceiveCharacterShadow = false,
              CloseMotionBlur = false,
              PauseTimeElapse = false,
              BeginNewTargetPointName = "",
              EndNewTargetPointName = "",
              CameraLookAtTartgetPoint = "",
              RestoreStand = false,
              PauseNpcBT = true,
              bLockNpcSpawn = false,
              OptionType = "normal",
              bLockHighestLOD = false,
              FreezeWorldComposition = false,
              bTravelFullLoadWorldComposition = false,
              SwitchToMaster = "None",
              bNpcActionKeepIn = false,
              bNpcActionKeepOut = false,
              bForceWaitNavLoaded = false,
              NormalOptions = {},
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
