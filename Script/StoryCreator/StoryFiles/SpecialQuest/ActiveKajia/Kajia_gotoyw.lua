return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17949907025891",
      startPort = "StoryStart",
      endStory = "1794990716084163",
      endPort = "In"
    },
    {
      startStory = "1794990716084163",
      startPort = "Success",
      endStory = "17949907025905",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17949907025891"] = {
      isStoryNode = true,
      key = "17949907025891",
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
    ["17949907025905"] = {
      isStoryNode = true,
      key = "17949907025905",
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
    ["1794990716084163"] = {
      isStoryNode = true,
      key = "1794990716084163",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1750, y = 326},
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
            startQuest = "1794990736511617",
            startPort = "Out",
            endQuest = "1794990736511619",
            endPort = "In"
          },
          {
            startQuest = "1794990736511620",
            startPort = "Out",
            endQuest = "1794990736511621",
            endPort = "In"
          },
          {
            startQuest = "1794990736515624",
            startPort = "Out",
            endQuest = "1794990736511620",
            endPort = "In"
          },
          {
            startQuest = "1794990736515624",
            startPort = "Out",
            endQuest = "1794990736511617",
            endPort = "In"
          },
          {
            startQuest = "1794990736515624",
            startPort = "Out",
            endQuest = "1794990736511615",
            endPort = "In"
          },
          {
            startQuest = "1794990736515622",
            startPort = "Out",
            endQuest = "1794990736515623",
            endPort = "In"
          },
          {
            startQuest = "1794990736515624",
            startPort = "Out",
            endQuest = "1794990736511618",
            endPort = "In"
          },
          {
            startQuest = "1794991586556985",
            startPort = "Out",
            endQuest = "1794991586556984",
            endPort = "In"
          },
          {
            startQuest = "1794990716084164",
            startPort = "QuestStart",
            endQuest = "1794991586556985",
            endPort = "Input"
          },
          {
            startQuest = "1794991586556984",
            startPort = "Out",
            endQuest = "1794990736515624",
            endPort = "In"
          },
          {
            startQuest = "1794990736511619",
            startPort = "Out",
            endQuest = "1795432123807897",
            endPort = "In"
          },
          {
            startQuest = "1795432123807897",
            startPort = "Out",
            endQuest = "1794990736515622",
            endPort = "In"
          }
        },
        nodeData = {
          ["1794990716084164"] = {
            key = "1794990716084164",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = -102, y = 388},
            propsData = {ModeType = 0}
          },
          ["1794990716084172"] = {
            key = "1794990716084172",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2800, y = 300},
            propsData = {ModeType = 0}
          },
          ["1794990716084180"] = {
            key = "1794990716084180",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["1794990736511615"] = {
            key = "1794990736511615",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1342.1247673723965, y = 165.1015802358868},
            propsData = {
              ActiveEnable = false,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142480748}
            }
          },
          ["1794990736511616"] = {
            key = "1794990736511616",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 2238.8779744011254, y = 24.718458286601162},
            propsData = {
              ActiveEnable = true,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142480732}
            }
          },
          ["1794990736511617"] = {
            key = "1794990736511617",
            type = "GoToNode",
            name = "前往",
            pos = {x = 1353.0549647778548, y = 351.20689161778904},
            propsData = {
              GuideUIEnable = true,
              StaticCreatorId = 142480751,
              GuideType = "M",
              GuidePointName = "Mechanism_Kajia_goto_battle_142480751"
            }
          },
          ["1794990736511618"] = {
            key = "1794990736511618",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1394.1967223338006, y = 10.05739980525459},
            propsData = {
              ActiveEnable = true,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142480753}
            }
          },
          ["1794990736511619"] = {
            key = "1794990736511619",
            type = "TalkNode",
            name = "SQ_Task_12082000",
            pos = {x = 1709.504121265914, y = 353.411246378208},
            propsData = {
              IsNpcNode = false,
              bUseFlowAssetActors = true,
              FirstDialogueId = 0,
              FlowAssetPath = "DialogueAsset'/Game/Dialogue/ActiveQuest/ActiveKajia/12082000.12082000'",
              TalkType = "FixSimple",
              TalkStageName = "",
              BlendInTime = 0.5,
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
          },
          ["1794990736511620"] = {
            key = "1794990736511620",
            type = "WaitOfTimeNode",
            name = "延迟等待",
            pos = {x = 1179.654495282798, y = 609.9426001947454},
            propsData = {WaitTime = 10}
          },
          ["1794990736511621"] = {
            key = "1794990736511621",
            type = "TalkNode",
            name = "对话节点",
            pos = {x = 1464.1902095685127, y = 608.5854573376023},
            propsData = {
              IsNpcNode = false,
              FirstDialogueId = 12081900,
              FlowAssetPath = "",
              TalkType = "Guide",
              bIsStandalone = true,
              GuideMeshIndexList = {},
              IsPlayStartSound = false,
              GuideTalkStyle = "Normal",
              OverrideFailBlend = false
            }
          },
          ["1794990736515622"] = {
            key = "1794990736515622",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 2238.165378487094, y = 300.74680610967425},
            propsData = {
              ActiveEnable = false,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142480753}
            }
          },
          ["1794990736515623"] = {
            key = "1794990736515623",
            type = "SpecialQuestSuccessNode",
            name = "成功完成特殊任务",
            pos = {x = 2560.207045153762, y = 335.95513944300774},
            propsData = {}
          },
          ["1794990736515624"] = {
            key = "1794990736515624",
            type = "AsyncSetActorLocationAndRotationNode",
            name = "异步设置玩家位置旋转",
            pos = {x = 887.792954846238, y = 386.63009342990426},
            propsData = {
              UnitId = 0,
              NewTargetPointName = "NewTargetPoint_kajia_rebirth05_1",
              FadeIn = false,
              FadeOut = false,
              bResetCamera = true,
              bForceAsyncLoading = false,
              IsWhite = false
            }
          },
          ["1794991586556984"] = {
            key = "1794991586556984",
            type = "ChangeRoleNode",
            name = "切换角色",
            pos = {x = 450.5546358300251, y = 362.05960573952933},
            propsData = {QuestRoleId = 32030101, IsPlayFX = false}
          },
          ["1794991586556985"] = {
            key = "1794991586556985",
            type = "SetTimeOfDayNode",
            name = "设置TOD",
            pos = {x = 141.44536416997488, y = 349.94039426047067},
            propsData = {
              TargetTime = 12,
              NeedLerp = false,
              LerpTime = 0,
              StopTimeElapse = true,
              RevertToDefaultWeather = false,
              ForceWeatherType = -1
            }
          },
          ["1795432123807897"] = {
            key = "1795432123807897",
            type = "PlayOrStopBGMNode",
            name = "BGM节点",
            pos = {x = 1975.18124568668, y = 316.1320738440301},
            propsData = {
              SoundStateType = 3,
              SoundPriority = 0,
              SoundType = 0
            }
          }
        },
        commentData = {}
      }
    }
  },
  commentData = {}
}
