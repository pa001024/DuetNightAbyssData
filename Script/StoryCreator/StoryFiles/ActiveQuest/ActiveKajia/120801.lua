return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17889439470959163695",
      startPort = "Success",
      endStory = "17894712381797456594",
      endPort = "In"
    },
    {
      startStory = "17894712381797456594",
      startPort = "Success",
      endStory = "178962753236710896508",
      endPort = "In"
    },
    {
      startStory = "17897013466621720867",
      startPort = "Success",
      endStory = "17897260106138602097",
      endPort = "In"
    },
    {
      startStory = "178997176908312449",
      startPort = "Success",
      endStory = "178997576653710369628",
      endPort = "In"
    },
    {
      startStory = "178997576653710369628",
      startPort = "Success",
      endStory = "17889439313079163177",
      endPort = "StoryEnd"
    },
    {
      startStory = "17889439313079163174",
      startPort = "StoryStart",
      endStory = "17900613841043457354",
      endPort = "In"
    },
    {
      startStory = "17900613841043457354",
      startPort = "Success",
      endStory = "17889439470959163695",
      endPort = "In"
    },
    {
      startStory = "178962753236710896508",
      startPort = "Success",
      endStory = "17949862827963654",
      endPort = "In"
    },
    {
      startStory = "17949862827963654",
      startPort = "Success",
      endStory = "17897013466621720867",
      endPort = "In"
    },
    {
      startStory = "17897260106138602097",
      startPort = "Success",
      endStory = "17949871405593460708",
      endPort = "In"
    },
    {
      startStory = "17949871405593460708",
      startPort = "Success",
      endStory = "17949872709573462631",
      endPort = "In"
    },
    {
      startStory = "17949872709573462631",
      startPort = "Success",
      endStory = "178997176908312449",
      endPort = "In"
    }
  },
  storyNodeData = {
    ["17889439313079163174"] = {
      isStoryNode = true,
      key = "17889439313079163174",
      type = "StoryStartNode",
      name = "StoryStart",
      pos = {x = 297.4999999999999, y = 205.3125},
      propsData = {QuestChainId = 120801},
      questNodeData = {
        lineData = {},
        nodeData = {},
        commentData = {}
      }
    },
    ["17889439313079163177"] = {
      isStoryNode = true,
      key = "17889439313079163177",
      type = "StoryEndNode",
      name = "StoryEnd",
      pos = {x = 3407.4586024589216, y = 74.6539604896382},
      propsData = {},
      questNodeData = {
        lineData = {},
        nodeData = {},
        commentData = {}
      }
    },
    ["17889439470959163695"] = {
      isStoryNode = true,
      key = "17889439470959163695",
      type = "StoryNode",
      name = "前往赌场",
      pos = {x = 1031.6034806267003, y = 177.3048835595276},
      propsData = {
        QuestId = 12080101,
        QuestDescriptionComment = "前往赌场接取任务",
        QuestDescription = "Description_120801_01",
        QuestDeatil = "Content_120801_01",
        TaskRegionReName = "",
        TaskSubRegionReName = "",
        RecommendLevel = -1,
        bIsStartQuest = false,
        bIsEndQuest = false,
        bIsNotifyGameMode = true,
        bIsStartChapter = true,
        bIsEndChapter = false,
        bIsPlayBlackScreenOnComplete = true,
        bIsPlayBlackScreenOnFail = false,
        bIsDynamicEvent = false,
        ResurgencePoint = "",
        bUseQuestCoordinate = false,
        bDeadTriggerQuestFail = false,
        IsFairyLand = false,
        SubRegionId = 106301,
        SubRegionIdList = {},
        StoryGuideType = "Mechanism",
        StoryGuidePointName = "Mechanism_Kajia_goto_start_142890226",
        JumpId = 0,
        IsBacktrack = false,
        QuestUIId = 120801
      },
      questNodeData = {
        lineData = {
          {
            startQuest = "17894700831585736968",
            startPort = "Out",
            endQuest = "17889439470959163699",
            endPort = "Success"
          },
          {
            startQuest = "17889439470959163696",
            startPort = "QuestStart",
            endQuest = "17894705419295739622",
            endPort = "In"
          },
          {
            startQuest = "17894705419295739622",
            startPort = "Out",
            endQuest = "17894700831585736968",
            endPort = "In"
          }
        },
        nodeData = {
          ["17889439470959163696"] = {
            key = "17889439470959163696",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 1632.5, y = 217.5},
            propsData = {ModeType = 0}
          },
          ["17889439470959163699"] = {
            key = "17889439470959163699",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2798, y = 300},
            propsData = {
              ModeType = 1,
              Id = 106001,
              StartIndex = 1,
              LoadingId = 0,
              IsWhite = false
            }
          },
          ["17889439470959163702"] = {
            key = "17889439470959163702",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["17894700831585736968"] = {
            key = "17894700831585736968",
            type = "TalkNode",
            name = "SQ_Task_12080100",
            pos = {x = 2293.7883697194047, y = 190.640829783478},
            propsData = {
              IsNpcNode = false,
              bUseFlowAssetActors = true,
              FirstDialogueId = 0,
              FlowAssetPath = "DialogueAsset'/Game/Dialogue/ActiveQuest/ActiveKajia/12080100.12080100'",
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
          ["17894705419295739622"] = {
            key = "17894705419295739622",
            type = "TalkNode",
            name = "对话节点",
            pos = {x = 1922.0085124364368, y = 209.88409696025835},
            propsData = {
              IsNpcNode = false,
              FirstDialogueId = 12080000,
              FlowAssetPath = "",
              TalkType = "BlackISS",
              BlendInTime = 0,
              BlendOutTime = 0,
              ShowFadeDetail = false,
              BlendEaseExp = 2,
              ForceAutoPlay = false,
              ShowSkipButton = true,
              ShowReviewButton = true,
              ShowWikiButton = true,
              BeginNewTargetPointName = "",
              EndNewTargetPointName = "",
              CameraLookAtTartgetPoint = "",
              RestoreStand = false,
              TalkActors = {},
              FreezeWorldComposition = false,
              bTravelFullLoadWorldComposition = false,
              SwitchToMaster = "None",
              OverrideFailBlend = false
            }
          }
        },
        commentData = {}
      }
    },
    ["17894712381797456594"] = {
      isStoryNode = true,
      key = "17894712381797456594",
      type = "StoryNode",
      name = "情报搜集",
      pos = {x = 1331.0911350548529, y = 181.82338501569916},
      propsData = {
        QuestId = 12080102,
        QuestDescriptionComment = "",
        QuestDescription = "Description_120801_02",
        QuestDeatil = "Content_120801_02",
        TaskRegionReName = "",
        TaskSubRegionReName = "",
        RecommendLevel = -1,
        bIsStartQuest = false,
        bIsEndQuest = false,
        bIsNotifyGameMode = true,
        bIsStartChapter = false,
        bIsEndChapter = false,
        bIsPlayBlackScreenOnComplete = true,
        bIsPlayBlackScreenOnFail = false,
        bIsDynamicEvent = false,
        ResurgencePoint = "",
        bUseQuestCoordinate = false,
        bDeadTriggerQuestFail = false,
        IsFairyLand = false,
        SubRegionId = 106001,
        SubRegionIdList = {},
        StoryGuideType = "Mechanism",
        StoryGuidePointName = "Drop_Kajia_queststart_142480723",
        JumpId = 0,
        IsBacktrack = false
      },
      questNodeData = {
        lineData = {
          {
            startQuest = "17894712381797456595",
            startPort = "QuestStart",
            endQuest = "17894739794857459496",
            endPort = "In"
          },
          {
            startQuest = "17894739794857459496",
            startPort = "true",
            endQuest = "17894741265587460830",
            endPort = "In"
          },
          {
            startQuest = "17894739794857459496",
            startPort = "true",
            endQuest = "17894743371397461397",
            endPort = "In"
          },
          {
            startQuest = "17894743371397461397",
            startPort = "Success",
            endQuest = "17894712381797456598",
            endPort = "Success"
          },
          {
            startQuest = "17894745321899177808",
            startPort = "Out",
            endQuest = "17894745214309177532",
            endPort = "In"
          },
          {
            startQuest = "17894745214309177532",
            startPort = "Out",
            endQuest = "17894776515089179118",
            endPort = "In"
          },
          {
            startQuest = "17894776515089179118",
            startPort = "Out",
            endQuest = "17894743371397461397",
            endPort = "In"
          },
          {
            startQuest = "17894739794857459496",
            startPort = "false",
            endQuest = "17894745321899177808",
            endPort = "In"
          },
          {
            startQuest = "17894739794857459496",
            startPort = "false",
            endQuest = "17924624971442099",
            endPort = "In"
          },
          {
            startQuest = "17931861892073925",
            startPort = "Out",
            endQuest = "17894712381797456601",
            endPort = "Fail"
          },
          {
            startQuest = "17894743371397461397",
            startPort = "Fail",
            endQuest = "17931864622723478494",
            endPort = "Input"
          },
          {
            startQuest = "17894743371397461397",
            startPort = "PassiveFail",
            endQuest = "17931864622723478494",
            endPort = "Input"
          },
          {
            startQuest = "17931864622723478494",
            startPort = "Out",
            endQuest = "17931861892073925",
            endPort = "In"
          }
        },
        nodeData = {
          ["17894712381797456595"] = {
            key = "17894712381797456595",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 245.71428571428567, y = 268.57142857142856},
            propsData = {ModeType = 0}
          },
          ["17894712381797456598"] = {
            key = "17894712381797456598",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2226.714285714286, y = 215.10119047619042},
            propsData = {
              ModeType = 1,
              Id = 106301,
              StartIndex = 3,
              LoadingId = 0,
              IsWhite = false
            }
          },
          ["17894712381797456601"] = {
            key = "17894712381797456601",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2662.385145888594, y = 515.1754199823165},
            propsData = {}
          },
          ["17894739794857459496"] = {
            key = "17894739794857459496",
            type = "ExecuteBlueprintFunctionCheckVarNode",
            name = "执行变量检测函数",
            pos = {x = 528.361988414892, y = 244.10662627350484},
            propsData = {
              FunctionName = "Equal",
              VarName = "kajia_12080102",
              Duration = 0,
              VarInfos = {
                {VarName = "Value", VarValue = "0"}
              }
            }
          },
          ["17894741265587460830"] = {
            key = "17894741265587460830",
            type = "SetVarNode",
            name = "设置变量值",
            pos = {x = 1354.7945654899881, y = 92.28575673066787},
            propsData = {
              VarName = "kajia_12080102",
              VarValue = 1
            }
          },
          ["17894743371397461397"] = {
            key = "17894743371397461397",
            type = "WaitingSpecialQuestStartAndFinishNode",
            name = "等待特殊任务开始并完成",
            pos = {x = 1626.1528606032582, y = 267.96440059484786},
            propsData = {SpecialConfigId = 12080102, BlackScreenImmediately = true}
          },
          ["17894745214309177532"] = {
            key = "17894745214309177532",
            type = "PickUpNode",
            name = "拾取物品",
            pos = {x = 1021.0742516042556, y = 511.0598746025802},
            propsData = {
              bActiveEnable = false,
              StaticCreatorIdList = {},
              QuestPickupId = -1,
              UnitId = 12080101,
              UnitCount = 1,
              bGuideUIEnable = true,
              GuideType = "M",
              GuidePointName = "Drop_Kajia_queststart_142480723",
              IsUseCount = false
            }
          },
          ["17894745321899177808"] = {
            key = "17894745321899177808",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 732.8095457219026, y = 499.3598746025802},
            propsData = {
              ActiveEnable = true,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142480723}
            }
          },
          ["17894776515089179118"] = {
            key = "17894776515089179118",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1300.3456801756843, y = 527.3313031740088},
            propsData = {
              ActiveEnable = false,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142480723}
            }
          },
          ["17924624971442099"] = {
            key = "17924624971442099",
            type = "SetVarNode",
            name = "设置变量值",
            pos = {x = 801.6186790505678, y = 334.1793085655314},
            propsData = {
              VarName = "kajia_12080108_hidenpc",
              VarValue = 2
            }
          },
          ["17931861892073925"] = {
            key = "17931861892073925",
            type = "SkipRegionNode",
            name = "跨区域传送设置玩家位置",
            pos = {x = 2354.3254070604785, y = 508.9603196408176},
            propsData = {
              ModeType = 1,
              Id = 106001,
              StartIndex = 1,
              IsWhite = false
            }
          },
          ["17931864622723478494"] = {
            key = "17931864622723478494",
            type = "SetTimeOfDayNode",
            name = "设置TOD",
            pos = {x = 1994.182831393361, y = 508.14117145043866},
            propsData = {
              TargetTime = 12,
              NeedLerp = false,
              LerpTime = 0,
              StopTimeElapse = false,
              RevertToDefaultWeather = false,
              ForceWeatherType = -1
            }
          }
        },
        commentData = {}
      }
    },
    ["178962753236710896508"] = {
      isStoryNode = true,
      key = "178962753236710896508",
      type = "StoryNode",
      name = "劝说卡诺",
      pos = {x = 1627.5611814338392, y = 152.28105113052993},
      propsData = {
        QuestId = 12080103,
        QuestDescriptionComment = "",
        QuestDescription = "Description_120801_03",
        QuestDeatil = "Content_120801_03",
        TaskRegionReName = "",
        TaskSubRegionReName = "",
        RecommendLevel = -1,
        bIsStartQuest = false,
        bIsEndQuest = false,
        bIsNotifyGameMode = true,
        bIsStartChapter = false,
        bIsEndChapter = false,
        bIsPlayBlackScreenOnComplete = true,
        bIsPlayBlackScreenOnFail = false,
        bIsDynamicEvent = false,
        ResurgencePoint = "",
        bUseQuestCoordinate = false,
        bDeadTriggerQuestFail = false,
        IsFairyLand = false,
        SubRegionId = 106301,
        SubRegionIdList = {},
        StoryGuideType = "Mechanism",
        StoryGuidePointName = "Drop_Kajia_seekkanuo_142890256",
        JumpId = 0,
        IsBacktrack = false
      },
      questNodeData = {
        lineData = {
          {
            startQuest = "178962753236710896509",
            startPort = "QuestStart",
            endQuest = "178962930377912615329",
            endPort = "In"
          },
          {
            startQuest = "178962930377912615329",
            startPort = "true",
            endQuest = "178962980527014332525",
            endPort = "In"
          },
          {
            startQuest = "178962930377912615329",
            startPort = "true",
            endQuest = "178962989705014333880",
            endPort = "In"
          },
          {
            startQuest = "178962989705014333880",
            startPort = "Success",
            endQuest = "178962753236710896512",
            endPort = "Success"
          },
          {
            startQuest = "178963160071514336082",
            startPort = "Out",
            endQuest = "178963160071514336081",
            endPort = "In"
          },
          {
            startQuest = "178963160071514336081",
            startPort = "Out",
            endQuest = "178963160071514336083",
            endPort = "In"
          },
          {
            startQuest = "178962930377912615329",
            startPort = "false",
            endQuest = "178963160071514336082",
            endPort = "In"
          },
          {
            startQuest = "178963160071514336083",
            startPort = "Out",
            endQuest = "178962989705014333880",
            endPort = "In"
          },
          {
            startQuest = "178962989705014333880",
            startPort = "Fail",
            endQuest = "17931871008166953372",
            endPort = "Input"
          },
          {
            startQuest = "178962989705014333880",
            startPort = "PassiveFail",
            endQuest = "17931871008166953372",
            endPort = "Input"
          },
          {
            startQuest = "17931871008166953372",
            startPort = "Out",
            endQuest = "17931871443986953817",
            endPort = "In"
          },
          {
            startQuest = "17931871443986953817",
            startPort = "Out",
            endQuest = "178962753236710896515",
            endPort = "Fail"
          }
        },
        nodeData = {
          ["178962753236710896509"] = {
            key = "178962753236710896509",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["178962753236710896512"] = {
            key = "178962753236710896512",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2614.65034965035, y = 245.45454545454547},
            propsData = {
              ModeType = 1,
              Id = 103201,
              StartIndex = 1,
              LoadingId = 0,
              IsWhite = true
            }
          },
          ["178962753236710896515"] = {
            key = "178962753236710896515",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2990.138888888889, y = 483.3333333333333},
            propsData = {}
          },
          ["178962930377912615329"] = {
            key = "178962930377912615329",
            type = "ExecuteBlueprintFunctionCheckVarNode",
            name = "执行变量检测函数",
            pos = {x = 1162, y = 274},
            propsData = {
              FunctionName = "Equal",
              VarName = "kajia_12080103",
              Duration = 0,
              VarInfos = {
                {VarName = "Value", VarValue = "0"}
              }
            }
          },
          ["178962980527014332525"] = {
            key = "178962980527014332525",
            type = "SetVarNode",
            name = "设置变量值",
            pos = {x = 1447.75, y = 23.09615384615384},
            propsData = {
              VarName = "kajia_12080103",
              VarValue = 1
            }
          },
          ["178962989705014333880"] = {
            key = "178962989705014333880",
            type = "WaitingSpecialQuestStartAndFinishNode",
            name = "等待特殊任务开始并完成",
            pos = {x = 2216.9927967657113, y = 246.5178849947483},
            propsData = {SpecialConfigId = 12080103, BlackScreenImmediately = true}
          },
          ["178963160071514336081"] = {
            key = "178963160071514336081",
            type = "PickUpNode",
            name = "拾取物品",
            pos = {x = 1689.1280682575043, y = 448.69500304577946},
            propsData = {
              bActiveEnable = false,
              StaticCreatorIdList = {},
              QuestPickupId = -1,
              UnitId = 12080102,
              UnitCount = 1,
              bGuideUIEnable = true,
              GuideType = "M",
              GuidePointName = "Drop_Kajia_seekkanuo_142890254",
              IsUseCount = false
            }
          },
          ["178963160071514336082"] = {
            key = "178963160071514336082",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1402.6280682575043, y = 436.99500304577947},
            propsData = {
              ActiveEnable = true,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142890256}
            }
          },
          ["178963160071514336083"] = {
            key = "178963160071514336083",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1968.399496828933, y = 463.6027952535717},
            propsData = {
              ActiveEnable = false,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142890256}
            }
          },
          ["17931871008166953372"] = {
            key = "17931871008166953372",
            type = "SetTimeOfDayNode",
            name = "设置TOD",
            pos = {x = 2489.4087865859037, y = 446.3568971646201},
            propsData = {
              TargetTime = 12,
              NeedLerp = false,
              LerpTime = 0,
              StopTimeElapse = false,
              RevertToDefaultWeather = false,
              ForceWeatherType = -1
            }
          },
          ["17931871443986953817"] = {
            key = "17931871443986953817",
            type = "AsyncSetActorLocationAndRotationNode",
            name = "异步设置玩家位置旋转",
            pos = {x = 2743.853231030348, y = 467.4680082757311},
            propsData = {
              UnitId = 0,
              NewTargetPointName = "NewTargetpoint_rebirth3",
              FadeIn = false,
              FadeOut = true,
              bResetCamera = true,
              bForceAsyncLoading = false,
              IsWhite = false
            }
          }
        },
        commentData = {}
      }
    },
    ["17897013466621720867"] = {
      isStoryNode = true,
      key = "17897013466621720867",
      type = "StoryNode",
      name = "前往上层车站",
      pos = {x = 1958.5830428941372, y = 126.36156890357759},
      propsData = {
        QuestId = 12080104,
        QuestDescriptionComment = "",
        QuestDescription = "Description_120801_04",
        QuestDeatil = "Content_120801_04",
        TaskRegionReName = "",
        TaskSubRegionReName = "",
        RecommendLevel = -1,
        bIsStartQuest = false,
        bIsEndQuest = false,
        bIsNotifyGameMode = true,
        bIsStartChapter = false,
        bIsEndChapter = false,
        bIsPlayBlackScreenOnComplete = true,
        bIsPlayBlackScreenOnFail = false,
        bIsDynamicEvent = false,
        ResurgencePoint = "",
        bUseQuestCoordinate = false,
        bDeadTriggerQuestFail = false,
        IsFairyLand = false,
        SubRegionId = 106301,
        SubRegionIdList = {},
        StoryGuideType = "Mechanism",
        StoryGuidePointName = "Drop_Kajia_entry12080104_142890234",
        JumpId = 0,
        IsBacktrack = false
      },
      questNodeData = {
        lineData = {
          {
            startQuest = "17897015814501723035",
            startPort = "true",
            endQuest = "17897015877471723249",
            endPort = "In"
          },
          {
            startQuest = "17897013466621720868",
            startPort = "QuestStart",
            endQuest = "17897015814501723035",
            endPort = "In"
          },
          {
            startQuest = "17897126792791724949",
            startPort = "Out",
            endQuest = "17897126792791724948",
            endPort = "In"
          },
          {
            startQuest = "17897126792791724948",
            startPort = "Out",
            endQuest = "17897126792801724950",
            endPort = "In"
          },
          {
            startQuest = "17897015814501723035",
            startPort = "false",
            endQuest = "17897126792791724949",
            endPort = "In"
          },
          {
            startQuest = "17897015814501723035",
            startPort = "true",
            endQuest = "17897127449453443941",
            endPort = "In"
          },
          {
            startQuest = "17897127449453443941",
            startPort = "Success",
            endQuest = "17897013466631720871",
            endPort = "Success"
          },
          {
            startQuest = "17897126792801724950",
            startPort = "Out",
            endQuest = "17897127449453443941",
            endPort = "In"
          },
          {
            startQuest = "17897127449453443941",
            startPort = "Fail",
            endQuest = "17931872304578690294",
            endPort = "In"
          },
          {
            startQuest = "17897127449453443941",
            startPort = "PassiveFail",
            endQuest = "17931872304578690294",
            endPort = "In"
          },
          {
            startQuest = "17931872304578690294",
            startPort = "Out",
            endQuest = "17897013466631720874",
            endPort = "Fail"
          },
          {
            startQuest = "17897013466621720868",
            startPort = "QuestStart",
            endQuest = "17954167804323462165",
            endPort = "In"
          }
        },
        nodeData = {
          ["17897013466621720868"] = {
            key = "17897013466621720868",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17897013466631720871"] = {
            key = "17897013466631720871",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2806, y = 154},
            propsData = {
              ModeType = 1,
              Id = 106001,
              StartIndex = 12,
              LoadingId = 0,
              IsWhite = false
            }
          },
          ["17897013466631720874"] = {
            key = "17897013466631720874",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 3190, y = 548},
            propsData = {}
          },
          ["17897015814501723035"] = {
            key = "17897015814501723035",
            type = "ExecuteBlueprintFunctionCheckVarNode",
            name = "执行变量检测函数",
            pos = {x = 1087.4511278195487, y = 284.11278195488717},
            propsData = {
              FunctionName = "Equal",
              VarName = "kajia_12080104",
              Duration = 0,
              VarInfos = {
                {VarName = "Value", VarValue = "0"}
              }
            }
          },
          ["17897015877471723249"] = {
            key = "17897015877471723249",
            type = "SetVarNode",
            name = "设置变量值",
            pos = {x = 1344.1428571428573, y = 134},
            propsData = {
              VarName = "kajia_12080104",
              VarValue = 1
            }
          },
          ["17897126792791724948"] = {
            key = "17897126792791724948",
            type = "PickUpNode",
            name = "拾取物品",
            pos = {x = 1653.570803738595, y = 419.4372789681713},
            propsData = {
              bActiveEnable = false,
              StaticCreatorIdList = {},
              QuestPickupId = -1,
              UnitId = 12080104,
              UnitCount = 1,
              bGuideUIEnable = true,
              GuideType = "M",
              GuidePointName = "Drop_Kajia_entry12080104_142890234",
              IsUseCount = false
            }
          },
          ["17897126792791724949"] = {
            key = "17897126792791724949",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1367.070803738595, y = 401.2372789681713},
            propsData = {
              ActiveEnable = true,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142890234}
            }
          },
          ["17897126792801724950"] = {
            key = "17897126792801724950",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1930.3422323100237, y = 435.7087075395999},
            propsData = {
              ActiveEnable = false,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142890234}
            }
          },
          ["17897127449453443941"] = {
            key = "17897127449453443941",
            type = "WaitingSpecialQuestStartAndFinishNode",
            name = "等待特殊任务开始并完成",
            pos = {x = 2284.888040914305, y = 154.89009188378193},
            propsData = {SpecialConfigId = 12080104, BlackScreenImmediately = true}
          },
          ["17931872304578690294"] = {
            key = "17931872304578690294",
            type = "AsyncSetActorLocationAndRotationNode",
            name = "异步设置玩家位置旋转",
            pos = {x = 2678, y = 448},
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
          ["17954167804323462165"] = {
            key = "17954167804323462165",
            type = "PlayOrStopBGMNode",
            name = "BGM节点",
            pos = {x = 1110, y = 28},
            propsData = {
              SoundStateType = 0,
              SoundPriority = 0,
              SoundType = 0,
              SoundPath = "event:/bgm/1_4/0166_story_danger",
              ParamKey = "",
              ParamValue = 0,
              RelatedRegionId = {106301, 106001},
              bStoreToServer = true
            }
          }
        },
        commentData = {}
      }
    },
    ["17897260106138602097"] = {
      isStoryNode = true,
      key = "17897260106138602097",
      type = "StoryNode",
      name = "拯救卡诺",
      pos = {x = 2245.2682603380567, y = 109.89722368255865},
      propsData = {
        QuestId = 12080105,
        QuestDescriptionComment = "",
        QuestDescription = "Description_120801_05",
        QuestDeatil = "Content_120801_05",
        TaskRegionReName = "",
        TaskSubRegionReName = "",
        RecommendLevel = -1,
        bIsStartQuest = false,
        bIsEndQuest = false,
        bIsNotifyGameMode = true,
        bIsStartChapter = false,
        bIsEndChapter = false,
        bIsPlayBlackScreenOnComplete = true,
        bIsPlayBlackScreenOnFail = false,
        bIsDynamicEvent = false,
        ResurgencePoint = "",
        bUseQuestCoordinate = false,
        bDeadTriggerQuestFail = false,
        IsFairyLand = false,
        SubRegionId = 106001,
        SubRegionIdList = {},
        StoryGuideType = "Mechanism",
        StoryGuidePointName = "Drop_Kajia_drop_enter12080105_142480731",
        JumpId = 0,
        IsBacktrack = false
      },
      questNodeData = {
        lineData = {
          {
            startQuest = "17897263213028603437",
            startPort = "true",
            endQuest = "17897263213028603438",
            endPort = "In"
          },
          {
            startQuest = "17897260106138602098",
            startPort = "QuestStart",
            endQuest = "17897263213028603437",
            endPort = "In"
          },
          {
            startQuest = "17897273852468605084",
            startPort = "Out",
            endQuest = "17897273852468605083",
            endPort = "In"
          },
          {
            startQuest = "17897273852468605083",
            startPort = "Out",
            endQuest = "17897273852468605085",
            endPort = "In"
          },
          {
            startQuest = "17897263213028603437",
            startPort = "false",
            endQuest = "17897273852468605084",
            endPort = "In"
          },
          {
            startQuest = "17897273852468605085",
            startPort = "Out",
            endQuest = "17897273946118605302",
            endPort = "In"
          },
          {
            startQuest = "17897273946118605302",
            startPort = "Success",
            endQuest = "17897260106138602101",
            endPort = "Success"
          },
          {
            startQuest = "17897263213028603437",
            startPort = "true",
            endQuest = "17897273946118605302",
            endPort = "In"
          },
          {
            startQuest = "17931863671691741760",
            startPort = "Out",
            endQuest = "17931863671701741762",
            endPort = "In"
          },
          {
            startQuest = "17931863671701741762",
            startPort = "Out",
            endQuest = "17931863671701741761",
            endPort = "In"
          },
          {
            startQuest = "17897273946118605302",
            startPort = "Fail",
            endQuest = "17931863671691741760",
            endPort = "In"
          },
          {
            startQuest = "17897273946118605302",
            startPort = "PassiveFail",
            endQuest = "17931863671691741760",
            endPort = "In"
          },
          {
            startQuest = "17931863859061742264",
            startPort = "Out",
            endQuest = "17897260106138602104",
            endPort = "Fail"
          },
          {
            startQuest = "17931863671701741761",
            startPort = "Out",
            endQuest = "17944809498351166948",
            endPort = "Input"
          },
          {
            startQuest = "17944809498351166948",
            startPort = "Out",
            endQuest = "17931863859061742264",
            endPort = "In"
          }
        },
        nodeData = {
          ["17897260106138602098"] = {
            key = "17897260106138602098",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17897260106138602101"] = {
            key = "17897260106138602101",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2820, y = 128},
            propsData = {
              ModeType = 1,
              Id = 103201,
              StartIndex = 1,
              LoadingId = 0,
              IsWhite = false
            }
          },
          ["17897260106138602104"] = {
            key = "17897260106138602104",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 3992.2857142857147, y = 376.8571428571429},
            propsData = {}
          },
          ["17897263213028603437"] = {
            key = "17897263213028603437",
            type = "ExecuteBlueprintFunctionCheckVarNode",
            name = "执行变量检测函数",
            pos = {x = 1129.6541353383457, y = 207.05639097744358},
            propsData = {
              FunctionName = "Equal",
              VarName = "kajia_12080105",
              Duration = 0,
              VarInfos = {
                {VarName = "Value", VarValue = "0"}
              }
            }
          },
          ["17897263213028603438"] = {
            key = "17897263213028603438",
            type = "SetVarNode",
            name = "设置变量值",
            pos = {x = 1421.8458646616543, y = -99.05639097744358},
            propsData = {
              VarName = "kajia_12080105",
              VarValue = 1
            }
          },
          ["17897273852468605083"] = {
            key = "17897273852468605083",
            type = "PickUpNode",
            name = "拾取物品",
            pos = {x = 1695.5518853953063, y = 309.11963565330416},
            propsData = {
              bActiveEnable = false,
              StaticCreatorIdList = {},
              QuestPickupId = -1,
              UnitId = 12080105,
              UnitCount = 1,
              bGuideUIEnable = true,
              GuideType = "M",
              GuidePointName = "Drop_Kajia_drop_enter12080105_142480731",
              IsUseCount = false
            }
          },
          ["17897273852468605084"] = {
            key = "17897273852468605084",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1409.0518853953063, y = 297.41963565330417},
            propsData = {
              ActiveEnable = true,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142480731}
            }
          },
          ["17897273852468605085"] = {
            key = "17897273852468605085",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1974.823313966735, y = 325.39106422473276},
            propsData = {
              ActiveEnable = false,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142480731}
            }
          },
          ["17897273946118605302"] = {
            key = "17897273946118605302",
            type = "WaitingSpecialQuestStartAndFinishNode",
            name = "等待特殊任务开始并完成",
            pos = {x = 2311.7860845295054, y = 145.0417135753821},
            propsData = {SpecialConfigId = 12080105, BlackScreenImmediately = true}
          },
          ["17931863671691741760"] = {
            key = "17931863671691741760",
            type = "ActivePlayerSkillsNode",
            name = "激活/失效 玩家技能",
            pos = {x = 2536.3295908968075, y = 250.48110079575588},
            propsData = {
              PlayerId = 0,
              bActiveEnable = true,
              ActiveType = "Lock",
              SkillNameList = {
                "Avoid",
                "BulletJump",
                "Attack",
                "Slide",
                "Skill1",
                "Skill2",
                "Skill3",
                "Fire",
                "Jump"
              }
            }
          },
          ["17931863671701741761"] = {
            key = "17931863671701741761",
            type = "SendMessageNode",
            name = "发送消息",
            pos = {x = 3006.1443881685013, y = 290.0903277756727},
            propsData = {
              MessageType = "GameMode",
              MessageContent = "Kajia_transform_end",
              UnitId = -1
            }
          },
          ["17931863671701741762"] = {
            key = "17931863671701741762",
            type = "ForbidWeaponByWeaponTagNode",
            name = "禁用/启用武器节点",
            pos = {x = 2764.9924651369047, y = 284.7606075866056},
            propsData = {
              WeaponTags = {"Melee", "Ranged"},
              bForbid = true,
              ForbidTag = "ForbidDefault",
              bHidewhenForbid = true
            }
          },
          ["17931863859061742264"] = {
            key = "17931863859061742264",
            type = "AsyncSetActorLocationAndRotationNode",
            name = "异步设置玩家位置旋转",
            pos = {x = 3660.5941323897973, y = 308.4999999999999},
            propsData = {
              UnitId = 0,
              NewTargetPointName = "NewTargetPoint_rebirth05",
              FadeIn = false,
              FadeOut = true,
              bResetCamera = true,
              bForceAsyncLoading = false,
              IsWhite = false
            }
          },
          ["17944809498351166948"] = {
            key = "17944809498351166948",
            type = "SetTimeOfDayNode",
            name = "设置TOD",
            pos = {x = 3302.9641611624565, y = 288.49999999999994},
            propsData = {
              TargetTime = 12,
              NeedLerp = false,
              LerpTime = 0,
              StopTimeElapse = false,
              RevertToDefaultWeather = false,
              ForceWeatherType = -1
            }
          },
          ["17954176240398649271"] = {
            key = "17954176240398649271",
            type = "PlayOrStopBGMNode",
            name = "BGM节点",
            pos = {x = 1124, y = -214},
            propsData = {
              SoundStateType = 0,
              SoundPriority = 0,
              SoundType = 0,
              SoundPath = "event:/bgm/1_4/0166_story_danger",
              ParamKey = "",
              ParamValue = 0,
              RelatedRegionId = {106001},
              bStoreToServer = true
            }
          }
        },
        commentData = {}
      }
    },
    ["178997176908312449"] = {
      isStoryNode = true,
      key = "178997176908312449",
      type = "StoryNode",
      name = "哈洛吉精英战斗",
      pos = {x = 2649.202925412471, y = 73.76813119149455},
      propsData = {
        QuestId = 12080106,
        QuestDescriptionComment = "",
        QuestDescription = "Description_120801_06",
        QuestDeatil = "Content_120801_06",
        TaskRegionReName = "",
        TaskSubRegionReName = "",
        RecommendLevel = -1,
        bIsStartQuest = false,
        bIsEndQuest = false,
        bIsNotifyGameMode = true,
        bIsStartChapter = false,
        bIsEndChapter = false,
        bIsPlayBlackScreenOnComplete = true,
        bIsPlayBlackScreenOnFail = false,
        bIsDynamicEvent = false,
        ResurgencePoint = "",
        bUseQuestCoordinate = false,
        bDeadTriggerQuestFail = false,
        IsFairyLand = false,
        SubRegionId = 106001,
        SubRegionIdList = {},
        StoryGuideType = "Mechanism",
        StoryGuidePointName = "Drop_Kajia_drop_enter12080106_142480754",
        JumpId = 0,
        IsBacktrack = false
      },
      questNodeData = {
        lineData = {
          {
            startQuest = "17899732310351741513",
            startPort = "true",
            endQuest = "17899732310361741514",
            endPort = "In"
          },
          {
            startQuest = "17899732310361741516",
            startPort = "Out",
            endQuest = "17899732310361741515",
            endPort = "In"
          },
          {
            startQuest = "17899732310361741515",
            startPort = "Out",
            endQuest = "17899732310361741517",
            endPort = "In"
          },
          {
            startQuest = "17899732310351741513",
            startPort = "false",
            endQuest = "17899732310361741516",
            endPort = "In"
          },
          {
            startQuest = "17899732310361741517",
            startPort = "Out",
            endQuest = "17899732310361741518",
            endPort = "In"
          },
          {
            startQuest = "178997176908312450",
            startPort = "QuestStart",
            endQuest = "17899732310351741513",
            endPort = "In"
          },
          {
            startQuest = "17899732310351741513",
            startPort = "true",
            endQuest = "17899732310361741518",
            endPort = "In"
          },
          {
            startQuest = "17899755686476918515",
            startPort = "Out",
            endQuest = "178997176908312453",
            endPort = "Success"
          },
          {
            startQuest = "17899732310361741518",
            startPort = "Fail",
            endQuest = "17931865854315215828",
            endPort = "Input"
          },
          {
            startQuest = "17899732310361741518",
            startPort = "PassiveFail",
            endQuest = "17931865854315215828",
            endPort = "Input"
          },
          {
            startQuest = "17931865854315215828",
            startPort = "Out",
            endQuest = "178997176908312456",
            endPort = "Fail"
          },
          {
            startQuest = "17899732310361741518",
            startPort = "Success",
            endQuest = "179541778693912105755",
            endPort = "In"
          },
          {
            startQuest = "179541778693912105755",
            startPort = "Out",
            endQuest = "17899755686476918515",
            endPort = "In"
          }
        },
        nodeData = {
          ["178997176908312450"] = {
            key = "178997176908312450",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 785, y = 294.375},
            propsData = {ModeType = 0}
          },
          ["178997176908312453"] = {
            key = "178997176908312453",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 3374.6666666666665, y = 175.91666666666666},
            propsData = {
              ModeType = 1,
              Id = 106101,
              StartIndex = 1,
              LoadingId = 0,
              IsWhite = false
            }
          },
          ["178997176908312456"] = {
            key = "178997176908312456",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 3247, y = 508},
            propsData = {}
          },
          ["17899732310351741513"] = {
            key = "17899732310351741513",
            type = "ExecuteBlueprintFunctionCheckVarNode",
            name = "执行变量检测函数",
            pos = {x = 1112.854688075082, y = 277.850759315504},
            propsData = {
              FunctionName = "Equal",
              VarName = "kajia_12080106",
              Duration = 0,
              VarInfos = {
                {VarName = "Value", VarValue = "0"}
              }
            }
          },
          ["17899732310361741514"] = {
            key = "17899732310361741514",
            type = "SetVarNode",
            name = "设置变量值",
            pos = {x = 1363.220330441869, y = 30.564064317138545},
            propsData = {
              VarName = "kajia_12080106",
              VarValue = 1
            }
          },
          ["17899732310361741515"] = {
            key = "17899732310361741515",
            type = "PickUpNode",
            name = "拾取物品",
            pos = {x = 1678.7524381320427, y = 379.91400399136455},
            propsData = {
              bActiveEnable = false,
              StaticCreatorIdList = {},
              QuestPickupId = -1,
              UnitId = 12080107,
              UnitCount = 1,
              bGuideUIEnable = true,
              GuideType = "M",
              GuidePointName = "Drop_Kajia_drop_enter12080106_142480754",
              IsUseCount = false
            }
          },
          ["17899732310361741516"] = {
            key = "17899732310361741516",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1392.2524381320427, y = 366.71400399136456},
            propsData = {
              ActiveEnable = true,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142480754}
            }
          },
          ["17899732310361741517"] = {
            key = "17899732310361741517",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1958.0238667034714, y = 396.18543256279315},
            propsData = {
              ActiveEnable = false,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142480754}
            }
          },
          ["17899732310361741518"] = {
            key = "17899732310361741518",
            type = "WaitingSpecialQuestStartAndFinishNode",
            name = "等待特殊任务开始并完成",
            pos = {x = 2293.3199705995753, y = 219.58608191344248},
            propsData = {SpecialConfigId = 12080106, BlackScreenImmediately = true}
          },
          ["17899755686476918515"] = {
            key = "17899755686476918515",
            type = "TalkNode",
            name = "SQ_Task_12082100",
            pos = {x = 2979.201989759914, y = 190.50416437109854},
            propsData = {
              IsNpcNode = false,
              bUseFlowAssetActors = true,
              FirstDialogueId = 0,
              FlowAssetPath = "DialogueAsset'/Game/Dialogue/ActiveQuest/ActiveKajia/12082100.12082100'",
              TalkType = "FixSimpleNew",
              TalkStageName = "",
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
          ["17931865854315215828"] = {
            key = "17931865854315215828",
            type = "SetTimeOfDayNode",
            name = "设置TOD",
            pos = {x = 2638.5, y = 474.99999999999994},
            propsData = {
              TargetTime = 12,
              NeedLerp = false,
              LerpTime = 0,
              StopTimeElapse = false,
              RevertToDefaultWeather = false,
              ForceWeatherType = -1
            }
          },
          ["179541772354210377516"] = {
            key = "179541772354210377516",
            type = "PlayOrStopBGMNode",
            name = "BGM节点",
            pos = {x = 1010, y = -94},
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
          },
          ["179541778693912105755"] = {
            key = "179541778693912105755",
            type = "PlayOrStopBGMNode",
            name = "BGM节点",
            pos = {x = 2586, y = 144},
            propsData = {
              SoundStateType = 3,
              SoundPriority = 0,
              SoundType = 0
            }
          }
        },
        commentData = {}
      }
    },
    ["178997576653710369628"] = {
      isStoryNode = true,
      key = "178997576653710369628",
      type = "StoryNode",
      name = "铁道风云",
      pos = {x = 2995.250163558436, y = 56.73943814189752},
      propsData = {
        QuestId = 12080107,
        QuestDescriptionComment = "",
        QuestDescription = "Description_120801_07",
        QuestDeatil = "Content_120801_07",
        TaskRegionReName = "",
        TaskSubRegionReName = "",
        RecommendLevel = -1,
        bIsStartQuest = false,
        bIsEndQuest = true,
        bIsNotifyGameMode = true,
        bIsStartChapter = false,
        bIsEndChapter = true,
        bIsPlayBlackScreenOnComplete = true,
        bIsPlayBlackScreenOnFail = false,
        bIsDynamicEvent = false,
        ResurgencePoint = "",
        bUseQuestCoordinate = false,
        bDeadTriggerQuestFail = false,
        IsFairyLand = true,
        SubRegionId = 106101,
        SubRegionIdList = {},
        StoryGuideType = "Point",
        StoryGuidePointName = "",
        JumpId = 0,
        IsBacktrack = false,
        FairyLandStaticCreatorId = 0,
        FairyLandDeliverIndex = 1
      },
      questNodeData = {
        lineData = {
          {
            startQuest = "178997581411010370698",
            startPort = "true",
            endQuest = "178997581411010370699",
            endPort = "In"
          },
          {
            startQuest = "178997581411010370701",
            startPort = "Out",
            endQuest = "178997581411010370700",
            endPort = "In"
          },
          {
            startQuest = "178997581411010370700",
            startPort = "Out",
            endQuest = "178997581411010370702",
            endPort = "In"
          },
          {
            startQuest = "178997581411010370698",
            startPort = "false",
            endQuest = "178997581411010370701",
            endPort = "In"
          },
          {
            startQuest = "178997581411010370703",
            startPort = "Success",
            endQuest = "178997576653710369632",
            endPort = "Success"
          },
          {
            startQuest = "178997576653710369629",
            startPort = "QuestStart",
            endQuest = "178997581411010370703",
            endPort = "In"
          },
          {
            startQuest = "178997581411010370703",
            startPort = "Fail",
            endQuest = "17902383848915187287",
            endPort = "In"
          },
          {
            startQuest = "178997581411010370703",
            startPort = "PassiveFail",
            endQuest = "17902383848915187287",
            endPort = "In"
          },
          {
            startQuest = "17902383848915187287",
            startPort = "Out",
            endQuest = "178997576653710369635",
            endPort = "Fail"
          },
          {
            startQuest = "178997576653710369629",
            startPort = "QuestStart",
            endQuest = "179541790601215561753",
            endPort = "In"
          }
        },
        nodeData = {
          ["178997576653710369629"] = {
            key = "178997576653710369629",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 1771.0310559006218, y = 347.1490683229813},
            propsData = {ModeType = 0}
          },
          ["178997576653710369632"] = {
            key = "178997576653710369632",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2800, y = 300},
            propsData = {
              ModeType = 1,
              Id = 106001,
              StartIndex = 1,
              LoadingId = 0,
              IsWhite = false
            }
          },
          ["178997576653710369635"] = {
            key = "178997576653710369635",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2855.714285714286, y = 564.2857142857142},
            propsData = {}
          },
          ["178997581411010370698"] = {
            key = "178997581411010370698",
            type = "ExecuteBlueprintFunctionCheckVarNode",
            name = "执行变量检测函数",
            pos = {x = 985.7673587377533, y = 410.4760108755381},
            propsData = {
              FunctionName = "Equal",
              VarName = "kajia_12080107",
              Duration = 0,
              VarInfos = {
                {VarName = "Value", VarValue = "0"}
              }
            }
          },
          ["178997581411010370699"] = {
            key = "178997581411010370699",
            type = "SetVarNode",
            name = "设置变量值",
            pos = {x = 1236.1330011045402, y = 163.1893158771727},
            propsData = {
              VarName = "kajia_12080107",
              VarValue = 1
            }
          },
          ["178997581411010370700"] = {
            key = "178997581411010370700",
            type = "PickUpNode",
            name = "拾取物品",
            pos = {x = 1551.665108794714, y = 512.5392555513987},
            propsData = {
              bActiveEnable = false,
              StaticCreatorIdList = {},
              QuestPickupId = -1,
              UnitId = 12080108,
              UnitCount = 1,
              bGuideUIEnable = true,
              GuideType = "M",
              GuidePointName = "Drop_Kajia_drop_enter12080107_142480755",
              IsUseCount = false
            }
          },
          ["178997581411010370701"] = {
            key = "178997581411010370701",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1265.165108794714, y = 500.8392555513987},
            propsData = {
              ActiveEnable = true,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142480755}
            }
          },
          ["178997581411010370702"] = {
            key = "178997581411010370702",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1830.9365373661426, y = 528.8106841228273},
            propsData = {
              ActiveEnable = false,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142480755}
            }
          },
          ["178997581411010370703"] = {
            key = "178997581411010370703",
            type = "WaitingSpecialQuestStartAndFinishNode",
            name = "等待特殊任务开始并完成",
            pos = {x = 2166.2326412622465, y = 351.3541906163338},
            propsData = {SpecialConfigId = 12080107, BlackScreenImmediately = true}
          },
          ["17902383848915187287"] = {
            key = "17902383848915187287",
            type = "SkipRegionNode",
            name = "跨区域传送设置玩家位置",
            pos = {x = 2522.24474789916, y = 516.0875350140059},
            propsData = {
              ModeType = 1,
              Id = 106001,
              StartIndex = 9,
              IsWhite = false
            }
          },
          ["179541790601215561753"] = {
            key = "179541790601215561753",
            type = "PlayOrStopBGMNode",
            name = "BGM节点",
            pos = {x = 2128, y = 128},
            propsData = {
              SoundStateType = 0,
              SoundPriority = 0,
              SoundType = 0,
              SoundPath = "event:/bgm/1_4/0166_story_danger",
              ParamKey = "",
              ParamValue = 0,
              RelatedRegionId = {106101},
              bStoreToServer = true
            }
          }
        },
        commentData = {}
      }
    },
    ["17900613841043457354"] = {
      isStoryNode = true,
      key = "17900613841043457354",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 699.5125571127622, y = 202.78596640181019},
      propsData = {
        QuestId = 12080100,
        QuestDescriptionComment = "",
        QuestDescription = "Description_120801_01",
        QuestDeatil = "Content_120801_01",
        TaskRegionReName = "",
        TaskSubRegionReName = "",
        RecommendLevel = -1,
        bIsStartQuest = true,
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
        SubRegionId = 106301,
        SubRegionIdList = {},
        StoryGuideType = "Mechanism",
        StoryGuidePointName = "Mechanism_Kajia_goto_start_142890226",
        JumpId = 0,
        IsBacktrack = false
      },
      questNodeData = {
        lineData = {
          {
            startQuest = "17900613841043457355",
            startPort = "QuestStart",
            endQuest = "17900614120233457970",
            endPort = "In"
          },
          {
            startQuest = "17900614120233457970",
            startPort = "Out",
            endQuest = "17900613841043457358",
            endPort = "Success"
          }
        },
        nodeData = {
          ["17900613841043457355"] = {
            key = "17900613841043457355",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17900613841043457358"] = {
            key = "17900613841043457358",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 1698, y = 318},
            propsData = {ModeType = 0}
          },
          ["17900613841043457361"] = {
            key = "17900613841043457361",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["17900614120233457970"] = {
            key = "17900614120233457970",
            type = "GoToNode",
            name = "前往",
            pos = {x = 1208, y = 308},
            propsData = {
              GuideUIEnable = true,
              StaticCreatorId = 142890226,
              GuideType = "M",
              GuidePointName = "Mechanism_Kajia_goto_start_142890226"
            }
          }
        },
        commentData = {}
      }
    },
    ["17949862827963654"] = {
      isStoryNode = true,
      key = "17949862827963654",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1782.3675306152563, y = -82.1205997156881},
      propsData = {
        QuestId = 12080108,
        QuestDescriptionComment = "",
        QuestDescription = "Description_120801_03",
        QuestDeatil = "Content_120801_03",
        TaskRegionReName = "",
        TaskSubRegionReName = "",
        RecommendLevel = -1,
        bIsStartQuest = false,
        bIsEndQuest = false,
        bIsNotifyGameMode = true,
        bIsStartChapter = false,
        bIsEndChapter = false,
        bIsPlayBlackScreenOnComplete = true,
        bIsPlayBlackScreenOnFail = false,
        bIsDynamicEvent = false,
        ResurgencePoint = "",
        bUseQuestCoordinate = false,
        bDeadTriggerQuestFail = false,
        IsFairyLand = true,
        SubRegionId = 103201,
        SubRegionIdList = {},
        StoryGuideType = "Point",
        StoryGuidePointName = "",
        JumpId = 0,
        IsBacktrack = false,
        FairyLandStaticCreatorId = 0,
        FairyLandDeliverIndex = 1
      },
      questNodeData = {
        lineData = {
          {
            startQuest = "17949862827963655",
            startPort = "QuestStart",
            endQuest = "17949865589796284",
            endPort = "In"
          },
          {
            startQuest = "17949862827963655",
            startPort = "QuestStart",
            endQuest = "17954157077281938",
            endPort = "In"
          },
          {
            startQuest = "17949865589796284",
            startPort = "Out",
            endQuest = "17954174258396920467",
            endPort = "In"
          },
          {
            startQuest = "17954174258396920467",
            startPort = "Out",
            endQuest = "17949862827963658",
            endPort = "Success"
          }
        },
        nodeData = {
          ["17949862827963655"] = {
            key = "17949862827963655",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17949862827963658"] = {
            key = "17949862827963658",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2800, y = 297.6923076923077},
            propsData = {
              ModeType = 1,
              Id = 106301,
              StartIndex = 4,
              LoadingId = 0,
              IsWhite = true
            }
          },
          ["17949862827963661"] = {
            key = "17949862827963661",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["17949865589796284"] = {
            key = "17949865589796284",
            type = "TalkNode",
            name = "SQ_Task_12081200",
            pos = {x = 1586, y = 260},
            propsData = {
              IsNpcNode = false,
              bUseFlowAssetActors = true,
              FirstDialogueId = 0,
              FlowAssetPath = "DialogueAsset'/Game/Dialogue/ActiveQuest/ActiveKajia/12081200.12081200'",
              TalkType = "FixSimpleNew",
              TalkStageName = "",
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
          ["17954157077281938"] = {
            key = "17954157077281938",
            type = "PlayOrStopBGMNode",
            name = "BGM节点",
            pos = {x = 1131.625, y = 81},
            propsData = {
              SoundStateType = 0,
              SoundPriority = 0,
              SoundType = 0,
              SoundPath = "event:/bgm/mute",
              ParamKey = "",
              ParamValue = 0,
              RelatedRegionId = {103201},
              bStoreToServer = true
            }
          },
          ["17954174258396920467"] = {
            key = "17954174258396920467",
            type = "PlayOrStopBGMNode",
            name = "BGM节点",
            pos = {x = 2080.125, y = 208.42857142857142},
            propsData = {
              SoundStateType = 3,
              SoundPriority = 0,
              SoundType = 0
            }
          }
        },
        commentData = {}
      }
    },
    ["17949871405593460708"] = {
      isStoryNode = true,
      key = "17949871405593460708",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 2348.243030630619, y = -199.0931762120047},
      propsData = {
        QuestId = 12080109,
        QuestDescriptionComment = "",
        QuestDescription = "Description_120801_05g",
        QuestDeatil = "Content_120801_05g",
        TaskRegionReName = "",
        TaskSubRegionReName = "",
        RecommendLevel = -1,
        bIsStartQuest = false,
        bIsEndQuest = false,
        bIsNotifyGameMode = true,
        bIsStartChapter = false,
        bIsEndChapter = false,
        bIsPlayBlackScreenOnComplete = true,
        bIsPlayBlackScreenOnFail = false,
        bIsDynamicEvent = false,
        ResurgencePoint = "",
        bUseQuestCoordinate = false,
        bDeadTriggerQuestFail = false,
        IsFairyLand = true,
        SubRegionId = 103201,
        SubRegionIdList = {},
        StoryGuideType = "Point",
        StoryGuidePointName = "",
        JumpId = 0,
        IsBacktrack = false,
        FairyLandStaticCreatorId = 0,
        FairyLandDeliverIndex = 1
      },
      questNodeData = {
        lineData = {
          {
            startQuest = "17949871405593460713",
            startPort = "QuestStart",
            endQuest = "17949904514573467929",
            endPort = "In"
          },
          {
            startQuest = "17949871405593460713",
            startPort = "QuestStart",
            endQuest = "17954171577385191535",
            endPort = "In"
          },
          {
            startQuest = "17949904514573467929",
            startPort = "Out",
            endQuest = "17954173851915192423",
            endPort = "In"
          },
          {
            startQuest = "17954173851915192423",
            startPort = "Out",
            endQuest = "17949871405593460714",
            endPort = "Success"
          }
        },
        nodeData = {
          ["17949871405593460713"] = {
            key = "17949871405593460713",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17949871405593460714"] = {
            key = "17949871405593460714",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2802.1428571428573, y = 297.6923076923077},
            propsData = {
              ModeType = 1,
              Id = 106001,
              StartIndex = 9,
              LoadingId = 0,
              IsWhite = true
            }
          },
          ["17949871405593460715"] = {
            key = "17949871405593460715",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["17949904514573467929"] = {
            key = "17949904514573467929",
            type = "TalkNode",
            name = "SQ_Task_12081815",
            pos = {x = 1673.401539636834, y = 313.7159507159507},
            propsData = {
              IsNpcNode = false,
              bUseFlowAssetActors = true,
              FirstDialogueId = 0,
              FlowAssetPath = "DialogueAsset'/Game/Dialogue/ActiveQuest/ActiveKajia/12081815.12081815'",
              TalkType = "FixSimpleNew",
              TalkStageName = "",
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
          ["17954171577385191535"] = {
            key = "17954171577385191535",
            type = "PlayOrStopBGMNode",
            name = "BGM节点",
            pos = {x = 1286, y = 118},
            propsData = {
              SoundStateType = 0,
              SoundPriority = 0,
              SoundType = 0,
              SoundPath = "event:/bgm/mute",
              ParamKey = "",
              ParamValue = 0,
              RelatedRegionId = {103201},
              bStoreToServer = true
            }
          },
          ["17954173851915192423"] = {
            key = "17954173851915192423",
            type = "PlayOrStopBGMNode",
            name = "BGM节点",
            pos = {x = 2094, y = 286},
            propsData = {
              SoundStateType = 3,
              SoundPriority = 0,
              SoundType = 0
            }
          }
        },
        commentData = {}
      }
    },
    ["17949872709573462631"] = {
      isStoryNode = true,
      key = "17949872709573462631",
      type = "StoryNode",
      name = "拯救卡诺拆分",
      pos = {x = 2638.6430306306193, y = -212.2931762120043},
      propsData = {
        QuestId = 12080110,
        QuestDescriptionComment = "",
        QuestDescription = "Description_120801_05g",
        QuestDeatil = "Content_120801_05g",
        TaskRegionReName = "",
        TaskSubRegionReName = "",
        RecommendLevel = -1,
        bIsStartQuest = false,
        bIsEndQuest = false,
        bIsNotifyGameMode = true,
        bIsStartChapter = false,
        bIsEndChapter = false,
        bIsPlayBlackScreenOnComplete = true,
        bIsPlayBlackScreenOnFail = false,
        bIsDynamicEvent = false,
        ResurgencePoint = "",
        bUseQuestCoordinate = false,
        bDeadTriggerQuestFail = false,
        IsFairyLand = false,
        SubRegionId = 106001,
        SubRegionIdList = {},
        StoryGuideType = "Mechanism",
        StoryGuidePointName = "Drop_Kajia_drop_enter12080107_142480755",
        JumpId = 0,
        IsBacktrack = false
      },
      questNodeData = {
        lineData = {
          {
            startQuest = "17949872709583462639",
            startPort = "true",
            endQuest = "17949872709583462640",
            endPort = "In"
          },
          {
            startQuest = "17949872709583462636",
            startPort = "QuestStart",
            endQuest = "17949872709583462639",
            endPort = "In"
          },
          {
            startQuest = "17949872709583462642",
            startPort = "Out",
            endQuest = "17949872709583462641",
            endPort = "In"
          },
          {
            startQuest = "17949872709583462641",
            startPort = "Out",
            endQuest = "17949872709583462643",
            endPort = "In"
          },
          {
            startQuest = "17949872709583462639",
            startPort = "false",
            endQuest = "17949872709583462642",
            endPort = "In"
          },
          {
            startQuest = "17949872709583462643",
            startPort = "Out",
            endQuest = "17949872709583462644",
            endPort = "In"
          },
          {
            startQuest = "17949872709583462644",
            startPort = "Success",
            endQuest = "17949872709583462637",
            endPort = "Success"
          },
          {
            startQuest = "17949872709583462639",
            startPort = "true",
            endQuest = "17949872709583462644",
            endPort = "In"
          },
          {
            startQuest = "17949872709583462644",
            startPort = "Fail",
            endQuest = "17949872709593462649",
            endPort = "Input"
          },
          {
            startQuest = "17949914189888650969",
            startPort = "Out",
            endQuest = "17949872709583462638",
            endPort = "Fail"
          },
          {
            startQuest = "17949872709593462649",
            startPort = "Out",
            endQuest = "17949914189888650969",
            endPort = "In"
          }
        },
        nodeData = {
          ["17949872709583462636"] = {
            key = "17949872709583462636",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17949872709583462637"] = {
            key = "17949872709583462637",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2820, y = 125.5},
            propsData = {ModeType = 0}
          },
          ["17949872709583462638"] = {
            key = "17949872709583462638",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 3260.6190476190477, y = 456.8571428571429},
            propsData = {}
          },
          ["17949872709583462639"] = {
            key = "17949872709583462639",
            type = "ExecuteBlueprintFunctionCheckVarNode",
            name = "执行变量检测函数",
            pos = {x = 1125.741091860085, y = 207.05639097744358},
            propsData = {
              FunctionName = "Equal",
              VarName = "kajia_haluojiboss",
              Duration = 0,
              VarInfos = {
                {VarName = "Value", VarValue = "0"}
              }
            }
          },
          ["17949872709583462640"] = {
            key = "17949872709583462640",
            type = "SetVarNode",
            name = "设置变量值",
            pos = {x = 1421.8458646616543, y = -100.36073880353054},
            propsData = {
              VarName = "kajia_haluojiboss",
              VarValue = 1
            }
          },
          ["17949872709583462641"] = {
            key = "17949872709583462641",
            type = "PickUpNode",
            name = "拾取物品",
            pos = {x = 1695.5518853953063, y = 309.11963565330416},
            propsData = {
              bActiveEnable = false,
              StaticCreatorIdList = {},
              QuestPickupId = -1,
              UnitId = 12080108,
              UnitCount = 1,
              bGuideUIEnable = true,
              GuideType = "M",
              GuidePointName = "Drop_Kajia_drop_enter12080107_142480755",
              IsUseCount = false
            }
          },
          ["17949872709583462642"] = {
            key = "17949872709583462642",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1409.0518853953063, y = 297.41963565330417},
            propsData = {
              ActiveEnable = true,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142480755}
            }
          },
          ["17949872709583462643"] = {
            key = "17949872709583462643",
            type = "ChangeStaticCreatorNode",
            name = "生成/销毁节点",
            pos = {x = 1974.823313966735, y = 325.39106422473276},
            propsData = {
              ActiveEnable = false,
              EnableBlackScreenSync = false,
              EnableFadeIn = false,
              EnableFadeOut = false,
              NewTargetPointName = "",
              StaticCreatorIdList = {142480755}
            }
          },
          ["17949872709583462644"] = {
            key = "17949872709583462644",
            type = "WaitingSpecialQuestStartAndFinishNode",
            name = "等待特殊任务开始并完成",
            pos = {x = 2311.7860845295054, y = 145.0417135753821},
            propsData = {SpecialConfigId = 12080110, BlackScreenImmediately = true}
          },
          ["17949872709593462649"] = {
            key = "17949872709593462649",
            type = "SetTimeOfDayNode",
            name = "设置TOD",
            pos = {x = 2589.630827829123, y = 350.16666666666663},
            propsData = {
              TargetTime = 12,
              NeedLerp = false,
              LerpTime = 0,
              StopTimeElapse = false,
              RevertToDefaultWeather = false,
              ForceWeatherType = -1
            }
          },
          ["17949914189888650969"] = {
            key = "17949914189888650969",
            type = "SkipRegionNode",
            name = "跨区域传送设置玩家位置",
            pos = {x = 2894.368299512442, y = 380.00545449300955},
            propsData = {
              ModeType = 1,
              Id = 106001,
              StartIndex = 9,
              IsWhite = false
            }
          }
        },
        commentData = {}
      }
    }
  },
  commentData = {}
}
