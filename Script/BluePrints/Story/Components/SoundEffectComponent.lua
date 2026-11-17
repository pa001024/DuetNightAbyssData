local FSoundEffectComponent = {}

function FSoundEffectComponent:New(UnitKey)
  local Obj = setmetatable({}, {__index = FSoundEffectComponent})
  Obj.SnapshotKey = "Talk_Stage_Snapshot_" .. UnitKey
  return Obj
end

function FSoundEffectComponent:Execute()
  AudioManager(self.TalkContext):PlayUISound(nil, "event:/snapshot/ui/filter_talk_stage", self.SnapshotKey, nil)
end

function FSoundEffectComponent:Resume()
  AudioManager(self.TalkContext):SetEventSoundParam(nil, self.SnapshotKey, {ToEnd = 1})
end

return FSoundEffectComponent
