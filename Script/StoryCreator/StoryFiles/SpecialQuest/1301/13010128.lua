return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17920547010421623574",
      startPort = "StoryStart",
      endStory = "17920547010421623576",
      endPort = "In"
    },
    {
      startStory = "17920547010421623576",
      startPort = "Success",
      endStory = "17920547010421623575",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17920547010421623574"] = {
      isStoryNode = true,
      key = "17920547010421623574",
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
    ["17920547010421623575"] = {
      isStoryNode = true,
      key = "17920547010421623575",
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
    ["17920547010421623576"] = {
      isStoryNode = true,
      key = "17920547010421623576",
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
            startQuest = "17920547010421623577",
            startPort = "QuestStart",
            endQuest = "17920547010421623581",
            endPort = "In"
          },
          {
            startQuest = "17920547010421623581",
            startPort = "Out",
            endQuest = "17920547010421623579",
            endPort = "Fail"
          }
        },
        nodeData = {
          ["17920547010421623577"] = {
            key = "17920547010421623577",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["17920547010421623578"] = {
            key = "17920547010421623578",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 3458.8622247317903, y = 436.57820440429134},
            propsData = {ModeType = 0}
          },
          ["17920547010421623579"] = {
            key = "17920547010421623579",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 1397.391304347826, y = 514.695652173913},
            propsData = {}
          },
          ["17920547010421623581"] = {
            key = "17920547010421623581",
            type = "WaitingSpecialQuestFailNode",
            name = "等待特殊任务失败",
            pos = {x = 1095.6991106719368, y = 502.5834980237154},
            propsData = {}
          },
          ["17920547010421623588"] = {
            key = "17920547010421623588",
            type = "SpecialQuestSuccessNode",
            name = "成功完成特殊任务",
            pos = {x = 3454.4790513834, y = 280.1270327498586},
            propsData = {}
          }
        },
        commentData = {}
      }
    }
  },
  commentData = {}
}
