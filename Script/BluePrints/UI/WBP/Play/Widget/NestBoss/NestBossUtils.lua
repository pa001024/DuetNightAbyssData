local DNASeasonUtils = require("Utils.DNASeasonUtils")
local EMCache = require("EMCache.EMCache")
local TimeUtils = require("Utils.TimeUtils")
local NestBossUtils = {}
NestBossUtils.PopupNoKeyId = 100447
NestBossUtils.NoKeyPopupCacheKey = "NestBossNoKeyPopup"

function NestBossUtils.IsKeyEnough(DungeonId)
  if not DNASeasonUtils.GetNestBossKeyId(DungeonId) then
    return true
  end
  return DNASeasonUtils.GetNestBossKeyNum(DungeonId) >= DNASeasonUtils.NestBossBoxKeyCost
end

function NestBossUtils.IsNoKeyPopupSkipToday()
  local CacheKey = NestBossUtils.NoKeyPopupCacheKey
  if not EMCache:Get(CacheKey .. "NoMorePrompts", true) then
    return false
  end
  local CachedTimestamp = EMCache:Get(CacheKey .. "Timestamp", true)
  if not CachedTimestamp then
    return false
  end
  return 0 == TimeUtils.GetIntervalDay(TimeUtils.NowTime(), CachedTimestamp)
end

function NestBossUtils.SaveNoKeyPopupSkipToday(Data)
  if not Data or not Data.SelectHint then
    return
  end
  local CacheKey = NestBossUtils.NoKeyPopupCacheKey
  EMCache:Set(CacheKey .. "NoMorePrompts", Data.SelectHint.IsSelected, true)
  EMCache:Set(CacheKey .. "Timestamp", TimeUtils.NowTime(), true)
end

return NestBossUtils
