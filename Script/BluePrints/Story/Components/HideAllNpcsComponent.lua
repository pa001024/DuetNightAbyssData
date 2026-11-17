local FHideAllNpcsComponent = {}

function FHideAllNpcsComponent:SetAllNpcComponentTickEnable(GameState, bEnable)
  if not GameState.NpcMap then
    return
  end
  local NpcMap = GameState.NpcMap:ToTable()
  for _, Npc in pairs(NpcMap) do
    if IsValid(Npc) and Npc.SetNpcSkeletalMeshComponentTickEnable then
      Npc:SetNpcSkeletalMeshComponentTickEnable(bEnable)
    end
  end
end

function FHideAllNpcsComponent:New()
  local HideAllNpcsComponent = setmetatable({}, {__index = FHideAllNpcsComponent})
  return HideAllNpcsComponent
end

function FHideAllNpcsComponent:DoHide()
  local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
  if IsValid(GameState) and GameState.HideAllNpcs then
    GameState:HideAllNpcs(true, Const.TalkHideTag)
    self:SetAllNpcComponentTickEnable(GameState, false)
  end
end

function FHideAllNpcsComponent:ResumeHide()
  local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
  if IsValid(GameState) and GameState.HideAllNpcs then
    GameState:HideAllNpcs(false, Const.TalkHideTag)
    self:SetAllNpcComponentTickEnable(GameState, true)
  end
end

return FHideAllNpcsComponent
