return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "1792564269435844",
      startPort = "StoryStart",
      endStory = "17925642741731025",
      endPort = "In"
    },
    {
      startStory = "17925642741731025",
      startPort = "Success",
      endStory = "1792564269435847",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["1792564269435844"] = {
      isStoryNode = true,
      key = "1792564269435844",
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
    ["1792564269435847"] = {
      isStoryNode = true,
      key = "1792564269435847",
      type = "StoryEndNode",
      name = "StoryEnd",
      pos = {x = 1604, y = 334},
      propsData = {},
      questNodeData = {
        lineData = {},
        nodeData = {},
        commentData = {}
      }
    },
    ["17925642741731025"] = {
      isStoryNode = true,
      key = "17925642741731025",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1130, y = 312},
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
            startQuest = "17925642802741339",
            startPort = "Out",
            endQuest = "17925642802751340",
            endPort = "In"
          },
          {
            startQuest = "17925642802751341",
            startPort = "Out",
            endQuest = "17925642802751343",
            endPort = "In"
          },
          {
            startQuest = "17925642741731026",
            startPort = "QuestStart",
            endQuest = "17925642802741339",
            endPort = "In"
          },
          {
            startQuest = "17925643787461579",
            startPort = "Out",
            endQuest = "17925642802751342",
            endPort = "In"
          },
          {
            startQuest = "17925642802751343",
            startPort = "Out",
            endQuest = "17925643859511817",
            endPort = "In"
          },
          {
            startQuest = "17925643859511817",
            startPort = "Out",
            endQuest = "17925643787461579",
            endPort = "In"
          },
          {
            startQuest = "17925642802751342",
            startPort = "Out",
            endQuest = "17925642741731029",
            endPort = "Success"
          },
          {
            startQuest = "17925642741731026",
            startPort = "QuestStart",
            endQuest = "17925642802751341",
            endPort = "In"
          }
        },
        nodeData = {
          ["17925642741731026"] = {
            key = "17925642741731026",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 796, y = 274},
            propsData = {ModeType = 0}
          },
          ["17925642741731029"] = {
            key = "17925642741731029",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2702.222222222222, y = 498.5185185185185},
            propsData = {ModeType = 0}
          },
          ["17925642741731032"] = {
            key = "17925642741731032",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2725.925925925926, y = 781.4814814814815},
            propsData = {}
          },
          ["17925642802741339"] = {
            key = "17925642802741339",
            type = "GoToRegionNode",
            name = "进入区域",
            pos = {x = 1107.8268433765572, y = 296.3837694674058},
            propsData = {
              RegionType = 1,
              IsEnter = "Enter",
              RegionId = 210101,
              bGuideUIEnable = false,
              GuideType = "P",
              GuideName = ""
            }
          },
          ["17925642802751340"] = {
            key = "17925642802751340",
            type = "SkipRegionNode",
            name = "跨区域传送设置玩家位置",
            pos = {x = 1389.1998364653396, y = 302.1822030513657},
            propsData = {
              ModeType = 1,
              Id = 101901,
              StartIndex = 1,
              IsWhite = false
            }
          },
          ["17925642802751341"] = {
            key = "17925642802751341",
            type = "GoToRegionNode",
            name = "进入区域",
            pos = {x = 1105.2633399209483, y = 494.56332047968414},
            propsData = {
              RegionType = 1,
              IsEnter = "Enter",
              RegionId = 101901,
              bGuideUIEnable = false,
              GuideType = "P",
              GuideName = ""
            }
          },
          ["17925642802751342"] = {
            key = "17925642802751342",
            type = "PlayOrStopBGMNode",
            name = "BGM节点",
            pos = {x = 2323.25517859757, y = 493.89624243102713},
            propsData = {
              SoundStateType = 3,
              SoundPriority = 3,
              SoundType = 0
            }
          },
          ["17925642802751343"] = {
            key = "17925642802751343",
            type = "AsyncSetActorLocationAndRotationNode",
            name = "异步设置玩家位置旋转",
            pos = {x = 1386.0490542066627, y = 498.1876591040227},
            propsData = {
              UnitId = 0,
              NewTargetPointName = "Target_ReyBattle_1207",
              FadeIn = false,
              FadeOut = false,
              bResetCamera = true,
              bForceAsyncLoading = false,
              IsWhite = false
            }
          },
          ["17925643787461579"] = {
            key = "17925643787461579",
            type = "TalkNode",
            name = "夺刀过场",
            pos = {x = 1982.5185185185185, y = 492.96296296296293},
            propsData = {
              IsNpcNode = false,
              TalkType = "Cinematic",
              TalkStageName = "",
              ShowFilePath = "LevelSequence'/Game/Asset/Cinematics/Story/Ver01/Ver0107/Ver0107_SC001/SQ_Ver0107_SC001.SQ_Ver0107_SC001'",
              BlendInTime = 0,
              BlendOutTime = 0,
              InType = "FadeIn",
              OutType = "FadeOut",
              ShowFadeDetail = false,
              ShowSkipButton = true,
              ShowReviewButton = true,
              ShowWikiButton = true,
              PauseGameGlobal = true,
              bOpenDefaultSkinKawaii = false,
              HideNpcs = true,
              HideMonsters = true,
              bHidePickup = true,
              bHideSkillCreature = true,
              bHideSceneEffects = true,
              HideMechanismsFX = false,
              DisableNpcOptimization = false,
              DoNotReceiveCharacterShadow = false,
              CloseMotionBlur = false,
              PauseTimeElapse = false,
              BeginNewTargetPointName = "",
              EndNewTargetPointName = "",
              CameraLookAtTartgetPoint = "",
              RestoreStand = false,
              TalkActors = {
                {
                  TalkActorType = "Player",
                  TalkActorId = 0,
                  TalkActorVisible = false
                }
              },
              bLockHighestLOD = false,
              FreezeWorldComposition = true,
              bTravelFullLoadWorldComposition = false,
              SwitchToMaster = "None",
              OverrideFailBlend = false
            }
          },
          ["17925643859511817"] = {
            key = "17925643859511817",
            type = "PlayOrStopBGMNode",
            name = "BGM节点",
            pos = {x = 1683.7037037037037, y = 496.59259259259267},
            propsData = {
              SoundStateType = 0,
              SoundPriority = 3,
              SoundType = 0,
              SoundPath = "event:/bgm/1_7/0188_story_talk_with_fuerweisi_cut",
              ParamKey = "",
              ParamValue = 0,
              RelatedRegionId = {101901}
            }
          }
        },
        commentData = {}
      }
    }
  },
  commentData = {}
}
