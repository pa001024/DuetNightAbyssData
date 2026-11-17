return {
  storyName = "Home",
  storyDescription = "",
  lineData = {
    {
      startStory = "17920623992721",
      startPort = "StoryStart",
      endStory = "179206240418395",
      endPort = "In"
    },
    {
      startStory = "179206240418395",
      startPort = "Success",
      endStory = "17920623992735",
      endPort = "StoryEnd"
    }
  },
  storyNodeData = {
    ["17920623992721"] = {
      isStoryNode = true,
      key = "17920623992721",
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
    ["17920623992735"] = {
      isStoryNode = true,
      key = "17920623992735",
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
    ["179206240418395"] = {
      isStoryNode = true,
      key = "179206240418395",
      type = "StoryNode",
      name = "任务节点",
      pos = {x = 1714, y = 342},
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
            startQuest = "1792062404183106",
            startPort = "Out",
            endQuest = "1792062404183104",
            endPort = "In"
          },
          {
            startQuest = "1792062404183105",
            startPort = "Out",
            endQuest = "1792062404183106",
            endPort = "In"
          },
          {
            startQuest = "1792062404183105",
            startPort = "Out",
            endQuest = "1792062404183107",
            endPort = "In"
          },
          {
            startQuest = "1792062404183107",
            startPort = "Out",
            endQuest = "1792062404183102",
            endPort = "Fail"
          },
          {
            startQuest = "1792062404183103",
            startPort = "Out",
            endQuest = "1792062404183102",
            endPort = "Fail"
          },
          {
            startQuest = "1792062404183100",
            startPort = "QuestStart",
            endQuest = "1792062404183105",
            endPort = "In"
          },
          {
            startQuest = "1792062404183100",
            startPort = "QuestStart",
            endQuest = "1792062404183103",
            endPort = "In"
          }
        },
        nodeData = {
          ["1792062404183100"] = {
            key = "1792062404183100",
            type = "QuestStartNode",
            name = "QuestStart",
            pos = {x = 800, y = 300},
            propsData = {ModeType = 0}
          },
          ["1792062404183101"] = {
            key = "1792062404183101",
            type = "QuestSuccessNode",
            name = "QuestSuccess",
            pos = {x = 2800, y = 300},
            propsData = {ModeType = 0}
          },
          ["1792062404183102"] = {
            key = "1792062404183102",
            type = "QuestFailNode",
            name = "QuestFail",
            pos = {x = 2800, y = 700},
            propsData = {}
          },
          ["1792062404183103"] = {
            key = "1792062404183103",
            type = "WaitingSpecialQuestFailNode",
            name = "等待特殊任务失败",
            pos = {x = 1616.2533407311762, y = 821.8553878093421},
            propsData = {}
          },
          ["1792062404183104"] = {
            key = "1792062404183104",
            type = "SpecialQuestSuccessNode",
            name = "成功完成特殊任务",
            pos = {x = 2282.8134538564327, y = 406.1446121906579},
            propsData = {}
          },
          ["1792062404183105"] = {
            key = "1792062404183105",
            type = "SendMessageNode",
            name = "发送消息",
            pos = {x = 1457.1865461435677, y = 442.1676217626273},
            propsData = {
              MessageType = "GameMode",
              MessageContent = "Abyss1DefendResonusQuestStart",
              UnitId = -1
            }
          },
          ["1792062404183106"] = {
            key = "1792062404183106",
            type = "BossBattleFinishNode",
            name = "接收消息",
            pos = {x = 1822.3589599366715, y = 411.1331390040066},
            propsData = {
              SendMessage = "",
              FinishCondition = "Abyss1DefendResonusLevelSuccess"
            }
          },
          ["1792062404183107"] = {
            key = "1792062404183107",
            type = "BossBattleFinishNode",
            name = "接收消息",
            pos = {x = 1787.5313737297747, y = 626.3055527971101},
            propsData = {
              SendMessage = "",
              FinishCondition = "Abyss1DefendResonusLevelFail"
            }
          }
        },
        commentData = {}
      }
    }
  },
  commentData = {}
}
