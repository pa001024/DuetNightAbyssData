return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17925787854561",
      startPort = "StoryStart",
      endStory = "1792578793829238",
      endPort = "In"
    },
    {
      startStory = "1792578793829238",
      startPort = "Success",
      endStory = "17925787854565",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17925787854561"] = {
      isStoryNode = true,
      key = "17925787854561",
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
    ["17925787854565"] = {
      isStoryNode = true,
      key = "17925787854565",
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
    ["1792578793829238"] = {
      isStoryNode = true,
      key = "1792578793829238",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1582, y = 318},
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
            startQuest = "17925788220241156986",
            startPort = "Out",
            endQuest = "17925788220241156985",
            endPort = "In"
          },
          {
            startQuest = "17925788220241156989",
            startPort = "Out",
            endQuest = "17925788220241156990",
            endPort = "In"
          },
          {
            startQuest = "17925788220241156990",
            startPort = "Out",
            endQuest = "17925788220241156988",
            endPort = "In"
          },
          {
            startQuest = "17925788220241156985",
            startPort = "Out",
            endQuest = "17925788220241156989",
            endPort = "In"
          },
          {
            startQuest = "1792578793829239",
            startPort = "QuestStart",
            endQuest = "17925788220241156986",
            endPort = "In"
          }
        },
        nodeData = {
          ["1792578793829239"] = {
            key = "1792578793829239",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["1792578793829247"] = {
            key = "1792578793829247",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2800, y = 300},
            propsData = {ModeType = 0}
          },
          ["1792578793829255"] = {
            key = "1792578793829255",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["17925788220241156984"] = {
            key = "17925788220241156984",
            type = "TalkNode",
            name = "对话节点",
            pos = {x = 1432.9206349206347, y = 526.2222222222222},
            propsData = {
              IsNpcNode = true,
              NpcNodeInteractiveName = "",
              NpcId = 100001,
              GuideUIEnable = true,
              GuideType = "N",
              GuidePointName = "",
              DelayShowGuideTime = 0,
              IsPlayerTurnToNPC = true,
              IsNPCTurnToPlayer = true,
              AllowSurroundDialogue = false,
              FirstDialogueId = 10010101,
              FlowAssetPath = "",
              TalkType = "FreeSimple",
              BlendInTime = 0,
              BlendOutTime = 0,
              InType = "FadeIn",
              OutType = "FadeOut",
              ShowFadeDetail = false,
              BlendEaseExp = 2,
              UseProceduralCamera = false,
              ProceduralCameraId = 1,
              HideNpcs = false,
              HideMonsters = true,
              bHidePickup = true,
              bHideSkillCreature = true,
              HideMechanismsFX = false,
              ShowSkipButton = true,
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
              TalkActors = {},
              OptionType = "normal",
              bLockHighestLOD = false,
              FreezeWorldComposition = false,
              bTravelFullLoadWorldComposition = false,
              SwitchToMaster = "None",
              PlayerSwitchEmoIdle = true,
              NormalOptions = {},
              OverrideFailBlend = false
            }
          },
          ["17925788220241156985"] = {
            key = "17925788220241156985",
            type = "AtmosphereNpcHideNode",
            name = "氛围NPC显示/隐藏节点",
            pos = {x = 1145.142857142857, y = 387.33333333333337},
            propsData = {
              IsHide = false,
              AtmosphereTagList = {}
            }
          },
          ["17925788220241156986"] = {
            key = "17925788220241156986",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1147.3650793650793, y = 241.77777777777777},
            propsData = {
              ActiveEnable = true,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {331220223}
            }
          },
          ["17925788220241156987"] = {
            key = "17925788220241156987",
            type = "TalkNode",
            name = "对话节点",
            pos = {x = 2070.857142857143, y = 522.1746031746031},
            propsData = {
              IsNpcNode = true,
              NpcNodeInteractiveName = "",
              NpcId = 100001,
              GuideUIEnable = true,
              GuideType = "N",
              GuidePointName = "",
              DelayShowGuideTime = 0,
              IsPlayerTurnToNPC = true,
              IsNPCTurnToPlayer = true,
              AllowSurroundDialogue = false,
              FirstDialogueId = 10010101,
              FlowAssetPath = "",
              TalkType = "FreeSimple",
              BlendInTime = 0,
              BlendOutTime = 0,
              InType = "FadeIn",
              OutType = "FadeOut",
              ShowFadeDetail = false,
              BlendEaseExp = 2,
              UseProceduralCamera = false,
              ProceduralCameraId = 1,
              HideNpcs = false,
              HideMonsters = true,
              bHidePickup = true,
              bHideSkillCreature = true,
              HideMechanismsFX = false,
              ShowSkipButton = true,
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
              TalkActors = {},
              OptionType = "normal",
              bLockHighestLOD = false,
              FreezeWorldComposition = false,
              bTravelFullLoadWorldComposition = false,
              SwitchToMaster = "None",
              PlayerSwitchEmoIdle = true,
              NormalOptions = {},
              OverrideFailBlend = false
            }
          },
          ["17925788220241156988"] = {
            key = "17925788220241156988",
            type = "SitOnNode",
            name = "坐下",
            pos = {x = 2061.0957489486373, y = 275.79388506328365},
            propsData = {
              GuideUIEnable = true,
              ManualItemId = 331220224,
              GuideType = "M",
              GuidePointName = "Mechanism_130101seat_331220224"
            }
          },
          ["17925788220241156989"] = {
            key = "17925788220241156989",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1502.3950935422056, y = 336.8264718373414},
            propsData = {
              ActiveEnable = true,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {331220224}
            }
          },
          ["17925788220241156990"] = {
            key = "17925788220241156990",
            type = "WaitingMechanismEnterStateNode",
            name = "等待机关进入状态",
            pos = {x = 1767.037950685063, y = 270.1649811541116},
            propsData = {
              CreateType = "StaticCreator",
              CreateId = 331220224,
              StateId = 10,
              IsGuideEnable = false,
              GuidePointName = ""
            }
          },
          ["17925788415081157471"] = {
            key = "17925788415081157471",
            type = "SpecialQuestSuccessNode",
            name = "成功完成特殊任务",
            pos = {x = 2462, y = 278},
            propsData = {}
          }
        },
        commentData = {}
      }
    }
  },
  commentData = {}
}
