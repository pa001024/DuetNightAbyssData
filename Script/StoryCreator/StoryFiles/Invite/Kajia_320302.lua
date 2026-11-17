return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17918899893071157781",
      startPort = "StoryStart",
      endStory = "17918899916501157867",
      endPort = "In"
    },
    {
      startStory = "17918899916501157867",
      startPort = "Success",
      endStory = "17918899893071157784",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17918899893071157781"] = {
      isStoryNode = true,
      key = "17918899893071157781",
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
    ["17918899893071157784"] = {
      isStoryNode = true,
      key = "17918899893071157784",
      type = "StoryEndNode",
      name = "StoryEnd",
      pos = {x = 1435, y = 300},
      propsData = {},
      questNodeData = {
        lineData = {},
        nodeData = {},
        commentData = {}
      }
    },
    ["17918899916501157867"] = {
      isStoryNode = true,
      key = "17918899916501157867",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1122, y = 294},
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
            startQuest = "17918899916501157868",
            startPort = "QuestStart",
            endQuest = "17918900769401158494",
            endPort = "In"
          },
          {
            startQuest = "17918900769401158494",
            startPort = "Out",
            endQuest = "17918899916501157871",
            endPort = "Success"
          }
        },
        nodeData = {
          ["17918899916501157868"] = {
            key = "17918899916501157868",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17918899916501157871"] = {
            key = "17918899916501157871",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 1376, y = 292},
            propsData = {ModeType = 0}
          },
          ["17918899916501157874"] = {
            key = "17918899916501157874",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 1380, y = 460},
            propsData = {}
          },
          ["17918900769401158494"] = {
            key = "17918900769401158494",
            type = "TalkNode",
            name = "对话节点",
            pos = {x = 1092, y = 292},
            propsData = {
              IsNpcNode = false,
              bUseFlowAssetActors = true,
              FirstDialogueId = 80290201,
              FlowAssetPath = "DialogueAsset'/Game/Dialogue/Invite/80290201.80290201'",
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
