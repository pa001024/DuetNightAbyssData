return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17907573972001152717",
      startPort = "StoryStart",
      endStory = "17907574040871152799",
      endPort = "In"
    },
    {
      startStory = "17907574040871152799",
      startPort = "Success",
      endStory = "17907573972001152720",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17907573972001152717"] = {
      isStoryNode = true,
      key = "17907573972001152717",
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
    ["17907573972001152720"] = {
      isStoryNode = true,
      key = "17907573972001152720",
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
    ["17907574040871152799"] = {
      isStoryNode = true,
      key = "17907574040871152799",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1480, y = 306},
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
            startQuest = "17907574040871152804",
            startPort = "QuestStart",
            endQuest = "17907574040871152807",
            endPort = "In"
          },
          {
            startQuest = "17907574040871152808",
            startPort = "Out",
            endQuest = "17907574040871152805",
            endPort = "Success"
          },
          {
            startQuest = "17907574040871152807",
            startPort = "Out",
            endQuest = "17907574040871152809",
            endPort = "In"
          },
          {
            startQuest = "17907574040871152809",
            startPort = "Out",
            endQuest = "17907574040871152808",
            endPort = "In"
          }
        },
        nodeData = {
          ["17907574040871152804"] = {
            key = "17907574040871152804",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17907574040871152805"] = {
            key = "17907574040871152805",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17907574040871152806"] = {
            key = "17907574040871152806",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["17907574040871152807"] = {
            key = "17907574040871152807",
            type = "SetNpcPoseNode",
            name = "设置Npc姿态",
            pos = {x = 1178, y = 348},
            propsData = {
              NpcInfos = {
                {NpcId = 83203, NpcPose = "Idle"}
              }
            }
          },
          ["17907574040871152808"] = {
            key = "17907574040871152808",
            type = "SetNpcPoseNode",
            name = "设置Npc姿态",
            pos = {x = 2290, y = 370},
            propsData = {
              NpcInfos = {
                {NpcId = 83203, NpcPose = "Seating"}
              }
            }
          },
          ["17907574040871152809"] = {
            key = "17907574040871152809",
            type = "TalkNode",
            name = "对话节点",
            pos = {x = 1696, y = 392},
            propsData = {
              IsNpcNode = false,
              IsPlayerTurnToNPC = true,
              IsNPCTurnToPlayer = true,
              AllowSurroundDialogue = false,
              FirstDialogueId = 90500001,
              FlowAssetPath = "",
              TalkType = "FreeSimple",
              BlendInTime = 1,
              BlendOutTime = 0.5,
              InType = "BlendIn",
              OutType = "BlendOut",
              BlendEaseExp = 2,
              UseProceduralCamera = true,
              ProceduralCameraId = 1,
              HideNpcs = false,
              HideMonsters = true,
              bHidePickup = true,
              bHideSkillCreature = true,
              HideMechanismsFX = true,
              ShowSkipButton = false,
              ShowReviewButton = true,
              ShowWikiButton = true,
              SkipToOption = false,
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
              TalkActors = {
                {
                  TalkActorType = "Player",
                  TalkActorId = 0,
                  TalkActorVisible = true
                },
                {
                  TalkActorType = "Npc",
                  TalkActorId = 83203,
                  TalkActorVisible = true
                }
              },
              OptionType = "normal",
              bLockHighestLOD = false,
              FreezeWorldComposition = false,
              bTravelFullLoadWorldComposition = false,
              SwitchToMaster = "Player",
              PlayerSwitchEmoIdle = true,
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
