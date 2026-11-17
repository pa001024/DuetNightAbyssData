local Class = _G.TypeClass
local BaseTypes = require("BluePrints.Client.CustomTypes.BaseTypes")
local CustomTypes = require("BluePrints.Client.CustomTypes.CustomTypes")
local prop = require("NetworkEngine.Common.Prop")
local FormatProperties = require("NetworkEngine.Common.Assemble").FormatProperties
local SeasonDungeonRecord = Class("SeasonDungeonRecord", CustomTypes.CustomAttr)
SeasonDungeonRecord.__Props__ = {
  PassCount = prop.prop("Int", "client", 0),
  AutoProgress = prop.prop("Int", "client", 0)
}
FormatProperties(SeasonDungeonRecord)
local SeasonDungeonRecordDict = Class("SeasonDungeonRecordDict", CustomTypes.CustomDict)
SeasonDungeonRecordDict.KeyType = BaseTypes.Int
SeasonDungeonRecordDict.ValueType = SeasonDungeonRecord
local RiftRankSeasonRecord = Class("RiftRankSeasonRecord", CustomTypes.CustomAttr)
RiftRankSeasonRecord.__Props__ = {
  PassedFloor = prop.prop("Int", "client", 0),
  PassedDurationMs = prop.prop("Int", "client", -1)
}
FormatProperties(RiftRankSeasonRecord)
local RiftRankSeasonRecordDict = Class("RiftRankSeasonRecordDict", CustomTypes.CustomDict)
RiftRankSeasonRecordDict.KeyType = BaseTypes.Int
RiftRankSeasonRecordDict.ValueType = RiftRankSeasonRecord
local SeasonDungeonData = Class("SeasonDungeonData", CustomTypes.CustomAttr)
SeasonDungeonData.__Props__ = {
  Records = prop.prop("SeasonDungeonRecordDict", "client"),
  RiftUnlockFloor = prop.prop("Int", "client", 0),
  RiftPassedFloor = prop.prop("Int", "client", 0),
  RiftPassedDurationMs = prop.prop("Int", "client", -1),
  RiftRankPassedFloor = prop.prop("Int", "client", 0),
  RiftRankRecords = prop.prop("RiftRankSeasonRecordDict", "client"),
  PlayTimes = prop.prop("Int2IntDict", ""),
  RiftFirstClears = prop.prop("Int2IntSetDict", "")
}
FormatProperties(SeasonDungeonData)

function SeasonDungeonData:GetRiftUnlockFloor()
  return math.min(DataMgr.RiftGlobal.RiftMaxLayer.ConstantValue, math.max(self.RiftUnlockFloor, DataMgr.RiftGlobal.RiftInitUnlockLayer.ConstantValue))
end

return {
  SeasonDungeonRecord = SeasonDungeonRecord,
  SeasonDungeonRecordDict = SeasonDungeonRecordDict,
  RiftRankSeasonRecord = RiftRankSeasonRecord,
  RiftRankSeasonRecordDict = RiftRankSeasonRecordDict,
  SeasonDungeonData = SeasonDungeonData
}
