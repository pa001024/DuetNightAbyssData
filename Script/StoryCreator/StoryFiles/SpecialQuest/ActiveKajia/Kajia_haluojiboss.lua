return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17899049217571",
      startPort = "StoryStart",
      endStory = "1789904927751130",
      endPort = "In"
    },
    {
      startStory = "1789904927751130",
      startPort = "Success",
      endStory = "17899049217575",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17899049217571"] = {
      isStoryNode = true,
      key = "17899049217571",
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
    ["17899049217575"] = {
      isStoryNode = true,
      key = "17899049217575",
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
    ["1789904927751130"] = {
      isStoryNode = true,
      key = "1789904927751130",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1414, y = 352},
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
            startQuest = "1789904927752131",
            startPort = "QuestStart",
            endQuest = "17899752693461150404",
            endPort = "In"
          },
          {
            startQuest = "1789904927752131",
            startPort = "QuestStart",
            endQuest = "17899753383211151139",
            endPort = "Input"
          },
          {
            startQuest = "17899752693461150404",
            startPort = "Out",
            endQuest = "17899754524961152709",
            endPort = "In"
          },
          {
            startQuest = "17899754524961152709",
            startPort = "Out",
            endQuest = "17899754729861152963",
            endPort = "In"
          },
          {
            startQuest = "17899754729861152963",
            startPort = "Out",
            endQuest = "17899755109021153557",
            endPort = "In"
          },
          {
            startQuest = "17899755109021153557",
            startPort = "Out",
            endQuest = "17899755284981154107",
            endPort = "In"
          },
          {
            startQuest = "17899754524961152709",
            startPort = "Out",
            endQuest = "1795435204139525",
            endPort = "In"
          }
        },
        nodeData = {
          ["1789904927752131"] = {
            key = "1789904927752131",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["1789904927752139"] = {
            key = "1789904927752139",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 3052.857142857143, y = 287.14285714285717},
            propsData = {ModeType = 0}
          },
          ["1789904927752147"] = {
            key = "1789904927752147",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 1696.923076923077, y = 533.8461538461538},
            propsData = {}
          },
          ["17899752693461150404"] = {
            key = "17899752693461150404",
            type = "ChangeRoleNode",
            name = "切换角色",
            pos = {x = 1066.348985379945, y = 297.9144783235339},
            propsData = {QuestRoleId = 32030101, IsPlayFX = false}
          },
          ["17899753383211151139"] = {
            key = "17899753383211151139",
            type = "SetTimeOfDayNode",
            name = "设置TOD",
            pos = {x = 1103.118851221018, y = 156.5269654236373},
            propsData = {
              TargetTime = 12,
              NeedLerp = false,
              LerpTime = 0,
              StopTimeElapse = true,
              RevertToDefaultWeather = false,
              ForceWeatherType = -1
            }
          },
          ["17899754524961152709"] = {
            key = "17899754524961152709",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1390.4872722736495, y = 287.401280736807},
            propsData = {
              ActiveEnable = true,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142480751, 142480750}
            }
          },
          ["17899754729861152963"] = {
            key = "17899754729861152963",
            type = "KillMonsterNode",
            name = "击杀怪物",
            pos = {x = 1748.9083249052283, y = 296.54601757891226},
            propsData = {
              KillMonsterType = "Id",
              MonsterNeedNums = 1,
              IsShow = false,
              GuideType = "P",
              GuideName = "",
              IsShowMonsterGuide = true,
              StaticCreatorIdList = {142480750}
            }
          },
          ["17899755109021153557"] = {
            key = "17899755109021153557",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 2049.5004301683866, y = 309.4407544210177},
            propsData = {
              ActiveEnable = false,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142480751, 142480750}
            }
          },
          ["17899755284981154107"] = {
            key = "17899755284981154107",
            type = "SpecialQuestSuccessNode",
            name = "成功完成特殊任务",
            pos = {x = 2333.185304117966, y = 296.45195890281025},
            propsData = {}
          },
          ["1795435204139525"] = {
            key = "1795435204139525",
            type = "PlayOrStopBGMNode",
            name = "BGM节点",
            pos = {x = 1752.3158946316844, y = 91.13999158736002},
            propsData = {
              SoundStateType = 0,
              SoundPriority = 0,
              SoundType = 0,
              SoundPath = "event:/bgm/1_4/0168_boss_haluoji",
              ParamKey = "",
              ParamValue = 0,
              RelatedRegionId = {106001},
              bStoreToServer = true
            }
          }
        },
        commentData = {}
      }
    }
  },
  commentData = {}
}
