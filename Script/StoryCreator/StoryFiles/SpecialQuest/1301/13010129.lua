return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17920547010431623801",
      startPort = "StoryStart",
      endStory = "17920547010431623803",
      endPort = "In"
    },
    {
      startStory = "17920547010431623803",
      startPort = "Success",
      endStory = "17920547010431623802",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17920547010431623801"] = {
      isStoryNode = true,
      key = "17920547010431623801",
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
    ["17920547010431623802"] = {
      isStoryNode = true,
      key = "17920547010431623802",
      type = "StoryEndNode",
      name = "StoryEnd",
      pos = {x = 1740.2857142857142, y = 302.57142857142856},
      propsData = {},
      questNodeData = {
        lineData = {},
        nodeData = {},
        commentData = {}
      }
    },
    ["17920547010431623803"] = {
      isStoryNode = true,
      key = "17920547010431623803",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1258.5714285714287, y = 289.42857142857144},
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
            startQuest = "17920547010431623804",
            startPort = "QuestStart",
            endQuest = "17920547010431623808",
            endPort = "In"
          },
          {
            startQuest = "17920547010431623808",
            startPort = "Out",
            endQuest = "17920547010431623806",
            endPort = "Fail"
          }
        },
        nodeData = {
          ["17920547010431623804"] = {
            key = "17920547010431623804",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17920547010431623805"] = {
            key = "17920547010431623805",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 1826.8622247317903, y = 450.57820440429134},
            propsData = {ModeType = 0}
          },
          ["17920547010431623806"] = {
            key = "17920547010431623806",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 1397.391304347826, y = 514.695652173913},
            propsData = {}
          },
          ["17920547010431623808"] = {
            key = "17920547010431623808",
            type = "WaitingSpecialQuestFailNode",
            name = "等待特殊任务失败",
            pos = {x = 1095.6991106719368, y = 502.5834980237154},
            propsData = {}
          },
          ["17920547010431623815"] = {
            key = "17920547010431623815",
            type = "SpecialQuestSuccessNode",
            name = "成功完成特殊任务",
            pos = {x = 1598.4790513834, y = 190.12703274985859},
            propsData = {}
          }
        },
        commentData = {}
      }
    }
  },
  commentData = {}
}
