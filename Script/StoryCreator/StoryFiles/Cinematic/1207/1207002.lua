return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17925663667471781857",
      startPort = "StoryStart",
      endStory = "17925663667471781859",
      endPort = "In"
    },
    {
      startStory = "17925663667471781859",
      startPort = "Success",
      endStory = "17925663667471781858",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17925663667471781857"] = {
      isStoryNode = true,
      key = "17925663667471781857",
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
    ["17925663667471781858"] = {
      isStoryNode = true,
      key = "17925663667471781858",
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
    ["17925663667471781859"] = {
      isStoryNode = true,
      key = "17925663667471781859",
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
            startQuest = "17925663667471781863",
            startPort = "Out",
            endQuest = "17925663667471781864",
            endPort = "In"
          },
          {
            startQuest = "17925663667471781865",
            startPort = "Out",
            endQuest = "17925663667471781867",
            endPort = "In"
          },
          {
            startQuest = "17925663667471781860",
            startPort = "QuestStart",
            endQuest = "17925663667471781863",
            endPort = "In"
          },
          {
            startQuest = "17925663667471781867",
            startPort = "Out",
            endQuest = "17925663667471781869",
            endPort = "In"
          },
          {
            startQuest = "17925663667471781866",
            startPort = "Out",
            endQuest = "17925663667471781861",
            endPort = "Success"
          },
          {
            startQuest = "17925663667471781860",
            startPort = "QuestStart",
            endQuest = "17925663667471781865",
            endPort = "In"
          },
          {
            startQuest = "17925663667471781869",
            startPort = "Out",
            endQuest = "17925663918082322268",
            endPort = "In"
          },
          {
            startQuest = "17925663918082322268",
            startPort = "Out",
            endQuest = "17925663667471781866",
            endPort = "In"
          }
        },
        nodeData = {
          ["17925663667471781860"] = {
            key = "17925663667471781860",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 796, y = 274},
            propsData = {ModeType = 0}
          },
          ["17925663667471781861"] = {
            key = "17925663667471781861",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2702.222222222222, y = 498.5185185185185},
            propsData = {ModeType = 0}
          },
          ["17925663667471781862"] = {
            key = "17925663667471781862",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2725.925925925926, y = 781.4814814814815},
            propsData = {}
          },
          ["17925663667471781863"] = {
            key = "17925663667471781863",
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
          ["17925663667471781864"] = {
            key = "17925663667471781864",
            type = "SkipRegionNode",
            name = "跨区域传送设置玩家位置",
            pos = {x = 1389.1998364653396, y = 302.1822030513657},
            propsData = {
              ModeType = 1,
              Id = 101101,
              StartIndex = 1,
              IsWhite = false
            }
          },
          ["17925663667471781865"] = {
            key = "17925663667471781865",
            type = "GoToRegionNode",
            name = "进入区域",
            pos = {x = 1105.2633399209483, y = 494.56332047968414},
            propsData = {
              RegionType = 1,
              IsEnter = "Enter",
              RegionId = 101101,
              bGuideUIEnable = false,
              GuideType = "P",
              GuideName = ""
            }
          },
          ["17925663667471781866"] = {
            key = "17925663667471781866",
            type = "PlayOrStopBGMNode",
            name = "BGM节点",
            pos = {x = 2323.25517859757, y = 493.89624243102713},
            propsData = {
              SoundStateType = 3,
              SoundPriority = 3,
              SoundType = 0
            }
          },
          ["17925663667471781867"] = {
            key = "17925663667471781867",
            type = "AsyncSetActorLocationAndRotationNode",
            name = "异步设置玩家位置旋转",
            pos = {x = 1386.0490542066627, y = 496.82402274038634},
            propsData = {
              UnitId = 0,
              NewTargetPointName = "P10105801Enlike1",
              FadeIn = false,
              FadeOut = false,
              bResetCamera = true,
              bForceAsyncLoading = false,
              IsWhite = false
            }
          },
          ["17925663667471781869"] = {
            key = "17925663667471781869",
            type = "PlayOrStopBGMNode",
            name = "BGM节点",
            pos = {x = 1683.7037037037037, y = 496.59259259259267},
            propsData = {
              SoundStateType = 0,
              SoundPriority = 3,
              SoundType = 0,
              SoundPath = "event:/bgm/1_7/0195_cs_lise_past",
              ParamKey = "",
              ParamValue = 0,
              RelatedRegionId = {101101}
            }
          },
          ["17925663918082322268"] = {
            key = "17925663918082322268",
            type = "TalkNode",
            name = "冰湖城过场动画",
            pos = {x = 1997.636363636364, y = 489.2727272727273},
            propsData = {
              IsNpcNode = false,
              TalkType = "Cinematic",
              TalkStageName = "",
              ShowFilePath = "LevelSequence'/Game/Asset/Cinematics/Story/Ver01/Ver0107/Ver0107_SC002/SQ_Ver0107_SC002.SQ_Ver0107_SC002'",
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
              HideNpcs = false,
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
              TalkActors = {},
              bLockHighestLOD = false,
              FreezeWorldComposition = true,
              bTravelFullLoadWorldComposition = false,
              SwitchToMaster = "None",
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
