return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17897128336811",
      startPort = "StoryStart",
      endStory = "1789712853280185",
      endPort = "In"
    },
    {
      startStory = "1789712853280185",
      startPort = "Success",
      endStory = "17897128336815",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17897128336811"] = {
      isStoryNode = true,
      key = "17897128336811",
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
    ["17897128336815"] = {
      isStoryNode = true,
      key = "17897128336815",
      type = "StoryEndNode",
      name = "StoryEnd",
      pos = {x = 1812.8571428571427, y = 342.85714285714283},
      propsData = {},
      questNodeData = {
        lineData = {},
        nodeData = {},
        commentData = {}
      }
    },
    ["1789712853280185"] = {
      isStoryNode = true,
      key = "1789712853280185",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1340.857142857143, y = 304.5},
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
        bIsStartChapter = true,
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
        IsBacktrack = false,
        QuestUIId = 120803
      },
      questNodeData = {
        lineData = {
          {
            startQuest = "1789712853281186",
            startPort = "QuestStart",
            endQuest = "17897142391631148066",
            endPort = "In"
          },
          {
            startQuest = "17897142391631148066",
            startPort = "Out",
            endQuest = "17897142887591148738",
            endPort = "In"
          },
          {
            startQuest = "17897181188781150703",
            startPort = "Out",
            endQuest = "17897183322002296991",
            endPort = "In"
          },
          {
            startQuest = "17897216413324591355",
            startPort = "Out",
            endQuest = "17897217225034592138",
            endPort = "In"
          },
          {
            startQuest = "17897217225034592138",
            startPort = "Out",
            endQuest = "17897217804674592684",
            endPort = "In"
          },
          {
            startQuest = "17897217225034592138",
            startPort = "Out",
            endQuest = "17897229505364593622",
            endPort = "In"
          },
          {
            startQuest = "17897229505364593622",
            startPort = "Out",
            endQuest = "17897232556335739847",
            endPort = "In"
          },
          {
            startQuest = "17897229505364593622",
            startPort = "Out",
            endQuest = "17897232727615740415",
            endPort = "In"
          },
          {
            startQuest = "17897232727615740415",
            startPort = "Out",
            endQuest = "17897181188781150703",
            endPort = "In"
          },
          {
            startQuest = "17897217225034592138",
            startPort = "Out",
            endQuest = "17897236552476887664",
            endPort = "In"
          },
          {
            startQuest = "17897229505364593622",
            startPort = "Out",
            endQuest = "17897236769286888003",
            endPort = "In"
          },
          {
            startQuest = "17897232727615740415",
            startPort = "Out",
            endQuest = "17897237486036888513",
            endPort = "In"
          },
          {
            startQuest = "17897142887591148738",
            startPort = "Out",
            endQuest = "17897236402506887443",
            endPort = "In"
          },
          {
            startQuest = "17897142887591148738",
            startPort = "Out",
            endQuest = "17897233236675741076",
            endPort = "In"
          },
          {
            startQuest = "17897142887591148738",
            startPort = "Out",
            endQuest = "17897216413324591355",
            endPort = "In"
          }
        },
        nodeData = {
          ["1789712853281186"] = {
            key = "1789712853281186",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["1789712853281194"] = {
            key = "1789712853281194",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2918.6956521739135, y = 570},
            propsData = {ModeType = 0}
          },
          ["1789712853281202"] = {
            key = "1789712853281202",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2013.6842105263158, y = 624.2105263157894},
            propsData = {}
          },
          ["17897142391631148066"] = {
            key = "17897142391631148066",
            type = "ChangeRoleNode",
            name = "切换角色",
            pos = {x = 1156.2074270743544, y = 294.1636992619565},
            propsData = {QuestRoleId = 32030101, IsPlayFX = false}
          },
          ["17897142887591148738"] = {
            key = "17897142887591148738",
            type = "AsyncSetActorLocationAndRotationNode",
            name = "异步设置玩家位置旋转",
            pos = {x = 1531.743406870571, y = 281.1531191475706},
            propsData = {
              UnitId = 0,
              NewTargetPointName = "NewTargetPoint_rebirth04",
              FadeIn = false,
              FadeOut = false,
              bResetCamera = true,
              bForceAsyncLoading = false,
              IsWhite = false
            }
          },
          ["17897181188781150703"] = {
            key = "17897181188781150703",
            type = "GoToNode",
            name = "前往",
            pos = {x = 3504.6990408501188, y = 260.2129637711721},
            propsData = {
              GuideUIEnable = true,
              StaticCreatorId = 142890235,
              GuideType = "M",
              GuidePointName = "Mechanism_Kajia_goto_enterstation_142890235"
            }
          },
          ["17897183322002296991"] = {
            key = "17897183322002296991",
            type = "SpecialQuestSuccessNode",
            name = "成功完成特殊任务",
            pos = {x = 3831.1403169653086, y = 272.1793669332275},
            propsData = {}
          },
          ["17897216413324591355"] = {
            key = "17897216413324591355",
            type = "GoToNode",
            name = "前往",
            pos = {x = 2147.9656964922287, y = 250.66860405564256},
            propsData = {
              GuideUIEnable = true,
              StaticCreatorId = 142890236,
              GuideType = "M",
              GuidePointName = "Mechanism_Kajia_goto_enterstation1_142890236"
            }
          },
          ["17897217225034592138"] = {
            key = "17897217225034592138",
            type = "GoToNode",
            name = "前往",
            pos = {x = 2417.457850791019, y = 254.31496303609745},
            propsData = {
              GuideUIEnable = true,
              StaticCreatorId = 142890237,
              GuideType = "M",
              GuidePointName = "Mechanism_Kajia_goto_enterstation2_142890237"
            }
          },
          ["17897217804674592684"] = {
            key = "17897217804674592684",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 2680.4599211843934, y = 21.77684897624445},
            propsData = {
              ActiveEnable = true,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {
                142890243,
                142890244,
                142890245,
                142890246,
                142890247,
                142890248,
                142890249,
                142890250,
                142890251,
                142890252,
                142890253,
                142890242,
                142890241
              }
            }
          },
          ["17897229505364593622"] = {
            key = "17897229505364593622",
            type = "KillMonsterNode",
            name = "击杀怪物",
            pos = {x = 2763.6769063350175, y = 235.24307382690856},
            propsData = {
              KillMonsterType = "Nums",
              MonsterNeedNums = 11,
              IsShow = false,
              GuideType = "P",
              GuideName = ""
            }
          },
          ["17897232556335739847"] = {
            key = "17897232556335739847",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 3050.819763477875, y = 136.67164525548006},
            propsData = {
              ActiveEnable = false,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {
                142890243,
                142890244,
                142890245,
                142890246,
                142890247,
                142890248,
                142890249,
                142890250,
                142890251,
                142890252,
                142890253,
                142890242,
                142890241
              }
            }
          },
          ["17897232727615740415"] = {
            key = "17897232727615740415",
            type = "GoToNode",
            name = "前往",
            pos = {x = 3236.53404919216, y = 282.3859309697658},
            propsData = {
              GuideUIEnable = true,
              StaticCreatorId = 142890238,
              GuideType = "M",
              GuidePointName = "Mechanism_Kajia_goto_enterstation3_142890238"
            }
          },
          ["17897233236675741076"] = {
            key = "17897233236675741076",
            type = "TalkNode",
            name = "对话节点",
            pos = {x = 2187.7105197803953, y = 39.94895617985023},
            propsData = {
              IsNpcNode = false,
              FirstDialogueId = 12081300,
              FlowAssetPath = "",
              TalkType = "Guide",
              bIsStandalone = true,
              GuideMeshIndexList = {},
              IsPlayStartSound = false,
              GuideTalkStyle = "Normal",
              OverrideFailBlend = false
            }
          },
          ["17897236402506887443"] = {
            key = "17897236402506887443",
            type = "UpdateTaskBarAndTaskMainNode",
            name = "更新任务目标节点",
            pos = {x = 2170.0046374274543, y = -154.80594578093417},
            propsData = {
              NewDescription = "Description_120801_04a",
              NewDetail = "Content_120801_04a",
              SubTaskTargetIndex = 0
            }
          },
          ["17897236552476887664"] = {
            key = "17897236552476887664",
            type = "UpdateTaskBarAndTaskMainNode",
            name = "更新任务目标节点",
            pos = {x = 2738.0046374274543, y = 423.19405421906583},
            propsData = {
              NewDescription = "Description_120801_04b",
              NewDetail = "Content_120801_04b",
              SubTaskTargetIndex = 0
            }
          },
          ["17897236769286888003"] = {
            key = "17897236769286888003",
            type = "UpdateTaskBarAndTaskMainNode",
            name = "更新任务目标节点",
            pos = {x = 3240.0046374274543, y = 447.19405421906583},
            propsData = {
              NewDescription = "Description_120801_04a",
              NewDetail = "Content_120801_04a",
              SubTaskTargetIndex = 0
            }
          },
          ["17897237486036888513"] = {
            key = "17897237486036888513",
            type = "UpdateTaskBarAndTaskMainNode",
            name = "更新任务目标节点",
            pos = {x = 3501.8796374274543, y = 105.06905421906583},
            propsData = {
              NewDescription = "Description_120801_04c",
              NewDetail = "Content_120801_04c",
              SubTaskTargetIndex = 0
            }
          }
        },
        commentData = {}
      }
    }
  },
  commentData = {}
}
