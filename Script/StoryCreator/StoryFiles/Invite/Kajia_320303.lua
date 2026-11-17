return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17918901662222313794",
      startPort = "StoryStart",
      endStory = "17918901686292313881",
      endPort = "In"
    },
    {
      startStory = "17918901686292313881",
      startPort = "Success",
      endStory = "17918901662222313797",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17918901662222313794"] = {
      isStoryNode = true,
      key = "17918901662222313794",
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
    ["17918901662222313797"] = {
      isStoryNode = true,
      key = "17918901662222313797",
      type = "StoryEndNode",
      name = "StoryEnd",
      pos = {x = 1416, y = 294},
      propsData = {},
      questNodeData = {
        lineData = {},
        nodeData = {},
        commentData = {}
      }
    },
    ["17918901686292313881"] = {
      isStoryNode = true,
      key = "17918901686292313881",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1106, y = 290},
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
            startQuest = "17918901686292313882",
            startPort = "QuestStart",
            endQuest = "17918901951662314881",
            endPort = "In"
          },
          {
            startQuest = "17918901951662314881",
            startPort = "Out",
            endQuest = "17918901686292313885",
            endPort = "Success"
          }
        },
        nodeData = {
          ["17918901686292313882"] = {
            key = "17918901686292313882",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17918901686292313885"] = {
            key = "17918901686292313885",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 1416, y = 296},
            propsData = {ModeType = 0}
          },
          ["17918901686292313888"] = {
            key = "17918901686292313888",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 1420, y = 434},
            propsData = {}
          },
          ["17918901951662314881"] = {
            key = "17918901951662314881",
            type = "TalkNode",
            name = "对话节点",
            pos = {x = 1114.8896139520537, y = 296.85779335932807},
            propsData = {
              IsNpcNode = false,
              bUseFlowAssetActors = true,
              FirstDialogueId = 80290301,
              FlowAssetPath = "DialogueAsset'/Game/Dialogue/Invite/80290301.80290301'",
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
