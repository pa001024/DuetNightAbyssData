local TalkOptionData_C = require("BluePrints.Story.Talk.Model.TalkOptionData").TalkOptionData_C
local ETalkCategory = {None = "None", Cutscene = "Cutscene"}

local function GetSequence(SequencePath)
  local Sequence = UE4.LoadObject(SequencePath)
  if Sequence then
    return Sequence
  end
  local Avatar = GWorld:GetAvatar()
  local Gender = "F"
  if Avatar and 0 == Avatar.Sex then
    Gender = "M"
  end
  local GenderSequencePath = SequencePath .. "_" .. Gender
  local GenderSequence = UE4.LoadObject(GenderSequencePath)
  if GenderSequence then
    return GenderSequence
  end
  local EXGender = "EF"
  if Avatar and 0 == Avatar.WeitaSex then
    EXGender = "EM"
  end
  local EXGenderSequencePath = SequencePath .. "_" .. EXGender
  local EXGenderSequence = UE4.LoadObject(EXGenderSequencePath)
  if EXGenderSequence then
    return EXGenderSequence
  end
  local CombGenderSequencePath = SequencePath .. "_" .. Gender .. EXGender
  local CombGenderSequence = UE4.LoadObject(CombGenderSequencePath)
  if CombGenderSequence then
    return CombGenderSequence
  end
  local ReverseEXGender = "EF" == EXGender and "EM" or "EF"
  local ReverseEXGenderSequencePath = SequencePath .. "_" .. ReverseEXGender
  local ReverseEXGenderSequence = UE4.LoadObject(ReverseEXGenderSequencePath)
  if ReverseEXGenderSequence then
    return ReverseEXGenderSequence
  end
  local ReverseCombGenderSequencePath = SequencePath .. "_" .. Gender .. ReverseEXGender
  local ReverseCombGenderSequence = UE4.LoadObject(ReverseCombGenderSequencePath)
  if ReverseCombGenderSequence then
    return ReverseCombGenderSequence
  end
  return nil
end

local function AddExternTalkactors(TalkNodeData, ExternTalkActors, bUseExternActors, FlowAsset)
  local TalkActors = {}
  local NativeTalkActors = {}
  if bUseExternActors then
    for _, TalkActor in pairs(ExternTalkActors) do
      NativeTalkActors[TalkActor.TalkActorId] = true
      table.insert(TalkActors, TalkActor)
    end
    if TalkNodeData.TalkActors then
      for _, TalkActor in pairs(TalkNodeData.TalkActors) do
        if not NativeTalkActors[TalkActor.TalkActorId] then
          table.insert(TalkActors, TalkActor)
        end
      end
    end
  elseif TalkNodeData.TalkActors then
    for _, TalkActor in pairs(TalkNodeData.TalkActors) do
      table.insert(TalkActors, TalkActor)
    end
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar and UTalkEditorFunctionLibrary then
    for _, TalkActor in pairs(TalkActors) do
      TalkActor.OriginTalkActorId = TalkActor.TalkActorId
      TalkActor.TalkActorId = UTalkEditorFunctionLibrary.GetEditorNpcIdByGender(TalkActor.TalkActorId, FlowAsset)
    end
    UTalkEditorFunctionLibrary.InitVoiceGender(FlowAsset)
  end
  TalkNodeData.TalkActors = TalkActors
end

local function AddLevelSequenceTalkActors(TalkNodeData)
  local Tags = UE4.TArray(UE4.FName)
  UTalkSequenceFunctionLibrary.GetLevelSequenceTags(TalkNodeData.Sequence, Tags)
  local LevelSequenceActorDatas = {}
  Tags = Tags:ToTable()
  for _, Tag in pairs(Tags) do
    local Id = tonumber(Tag)
    if Id then
      local DefaultPos
      local Type = "Npc"
      if 0 == Id then
        Type = "Player"
      else
        DefaultPos = UE4.FVector(0, 0, 0)
      end
      table.insert(LevelSequenceActorDatas, {
        TalkActorId = Id,
        TalkActorType = Type,
        TalkActorVisible = true,
        DefaultPos = DefaultPos
      })
    end
  end
  local NewActorDatas = {}
  local NativeTalkActorIds = {}
  if TalkNodeData.TalkActors then
    for _, TalkActor in pairs(TalkNodeData.TalkActors) do
      NativeTalkActorIds[TalkActor.TalkActorId] = true
      table.insert(NewActorDatas, TalkActor)
    end
  end
  for _, ActorData in pairs(LevelSequenceActorDatas) do
    if not NativeTalkActorIds[ActorData.TalkActorId] then
      table.insert(NewActorDatas, ActorData)
    end
  end
  TalkNodeData.TalkActors = NewActorDatas
end

local function TryAutoCreateStageForFixSimple(Obj)
  if Obj.BasicTalkType ~= "FixSimple" or Obj.BlendInType == "BlendIn" or Obj.bNeedStage and Obj.TalkStage or not Obj.FlowAsset then
    return
  end
  local Stage = Obj.FlowAsset:TryAutoSpawnStage()
  if IsValid(Stage) then
    Obj.TalkStage = Stage
    Obj.bNeedStage = true
  end
end

local CommonTalkTaskData_C = {}

function CommonTalkTaskData_C.New(TalkNodeData)
  local Obj = setmetatable({}, {__index = TalkNodeData})
  local GameState = UE4.UGameplayStatics.GetGameState(GWorld.GameInstance)
  local TalkTypeData = DataMgr.TalkType[TalkNodeData.TalkType]
  Obj.SetPlayerInvincible = TalkTypeData.SetPlayerInvincible
  Obj.bDisableGameInput = not TalkTypeData.GameInput
  Obj.bExitOnline = true
  Obj.bPopMouse = TalkTypeData.UICanInteractive
  Obj.bShowGameUI = TalkTypeData.ShowGameUI
  Obj.bShowInStoryReview = TalkTypeData.ShowInStoryReview
  Obj.UIName = TalkTypeData.UIName
  Obj.BasicTalkType = TalkTypeData.BasicType
  Obj.bTaskDefaultAutoPlay = not TalkTypeData.UICanInteractive
  Obj.CameraType = TalkTypeData.CameraType
  Obj.ExtraParams = TalkTypeData.ExtraParams or {}
  local GameInstance = GWorld.GameInstance
  Obj.TalkContext = GameInstance:GetTalkContext()
  Obj.bNeedStage = Obj.ExtraParams.bNeedStage
  if Obj.bNeedStage then
    Obj.TalkStage = Obj.TalkContext:GetStage(TalkNodeData.TalkStageName)
  end
  Obj.bHideNpcs = TalkNodeData.HideNpcs
  Obj.bHideMonsters = TalkNodeData.HideMonsters
  Obj.bDisableNpcOptimization = TalkNodeData.DisableNpcOptimization
  Obj.bForceAutoPlay = TalkNodeData.ForceAutoPlay
  Obj.bShowAutoPlayButton = TalkNodeData.ShowAutoPlayButton
  Obj.bShowSkipButton = TalkNodeData.ShowSkipButton
  Obj.bShowReviewButton = TalkNodeData.ShowReviewButton
  Obj.bShowWikiButton = TalkNodeData.ShowWikiButton
  Obj.bPauseGameGlobal = TalkNodeData.PauseGameGlobal
  Obj.bDisableMonsterAI = TalkNodeData.DisableMonsterAI
  Obj.bDisableNPCAI = TalkNodeData.DisableNPCAI
  Obj.bHidePickup = TalkNodeData.bHidePickup
  Obj.bHideSkillCreature = TalkNodeData.bHideSkillCreature
  Obj.bFreezeWorldComposition = TalkNodeData.FreezeWorldComposition
  Obj.bTravelFullLoadWorldComposition = TalkNodeData.bTravelFullLoadWorldComposition
  Obj.SwitchToMasterType = TalkNodeData.SwitchToMaster
  Obj.bHideElseCharacter = TalkNodeData.HideElseCharacter
  Obj.BeginTargetPoint = GameState:GetTargetPoint(TalkNodeData.BeginNewTargetPointName)
  Obj.EndTargetPoint = GameState:GetTargetPoint(TalkNodeData.EndNewTargetPointName)
  local CameraLookAtPoint = TalkNodeData.CameraLookAtTartgetPoint
  if nil == CameraLookAtPoint or "" == CameraLookAtPoint then
    CameraLookAtPoint = false
  end
  Obj.CameraLookAtTartgetPoint = CameraLookAtPoint
  Obj.Player = UE4.UGameplayStatics.GetPlayerCharacter(Obj.TalkContext, 0)
  Obj.PlayerController = UE4.UGameplayStatics.GetPlayerController(Obj.TalkContext, 0)
  Obj.ChapterId = 1001
  Obj.bEnableRandomOption = TalkNodeData.EnableRandomOption
  Obj.OptionData = TalkOptionData_C.New(TalkNodeData.OptionType, TalkNodeData)
  Obj.bUseProceduralCamera = TalkNodeData.UseProceduralCamera
  Obj.CameraBlendEaseExp = TalkNodeData.CameraBlendEaseExp or 2
  Obj.bHideSceneEffects = TalkNodeData.bHideSceneEffects
  Obj.bBlendDialogueCamera = Obj.ExtraParams.bBlendDialogueCamera
  Obj.bSkipToOption = TalkNodeData.SkipToOption
  Obj.bIsPlayerTurnToNPC = TalkNodeData.IsPlayerTurnToNPC
  Obj.bIsNPCTurnToPlayer = TalkNodeData.IsNPCTurnToPlayer
  Obj.bShowInteractiveActor = true
  Obj.GuideTalkStyle = TalkNodeData.GuideTalkStyle
  Obj.BubblePlayType = TalkNodeData.BubblePlayType
  Obj.BubbleDelayLoopSeconds = TalkNodeData.BubbleDelayLoopSeconds
  Obj.bBubblePlayCDEnable = TalkNodeData.bBubblePlayCDEnable
  Obj.BubblePlayCD = TalkNodeData.BubblePlayCD
  Obj.AudioAttachActor = TalkNodeData.AudioAttachActor
  Obj.PlayDialogueCallBack = TalkNodeData.PlayDialogueCallBack
  Obj.bPauseNpcBT = TalkNodeData.PauseNpcBT
  Obj.QuestChainId = TalkNodeData.QuestChainId
  Obj.BGMQuestChainId = TalkNodeData.BGMQuestChainId or TalkNodeData.QuestChainId or 0
  Obj.PlayerSwitchEmoIdle = TalkNodeData.PlayerSwitchEmoIdle
  Obj.SequencePath = TalkNodeData.ShowFilePath
  if Obj.SequencePath and "" ~= Obj.SequencePath then
    local Sequence = GetSequence(Obj.SequencePath)
    if not Sequence then
      local Message = "找不到Sequence资源" .. "\nSequence路径:" .. Obj.SequencePath .. "\n对话节点:" .. tostring(TalkNodeData.Name)
      UStoryLogUtils.PrintToFeiShu(GWorld.GameInstance, UE4.EStoryLogType.Talk, "Seqeuence资源缺失/配置错误", Message)
    else
      local World = Obj.TalkContext:GetWorld()
      local LevelSequenceActorClass = Obj.TalkContext.LevelSequenceActorClass or UE4.LoadClass(Const.Talk_LevelSequenceActorPath)
      local DefaultTrans = UE4.UKismetMathLibrary.MakeTransform(UE4.FVector(0, 0, 0), UE4.FRotator(0, 0, 0), UE4.FVector(1, 1, 1))
      local SequenceActor = World:SpawnActor(LevelSequenceActorClass, DefaultTrans, UE4.ESpawnActorCollisionHandlingMethod.AlwaysSpawn)
      UE4.UMovieSceneSequenceExtensions.SetClockSource(Sequence, UE4.EUpdateClockSource.Platform)
      SequenceActor:SetSequence(Sequence)
      Obj.Sequence = Sequence
      Obj.SequenceActor = SequenceActor
      Obj.SequencePlayer = SequenceActor.SequencePlayer
    end
  end
  if TalkNodeData.FlowAssetPath and "" ~= TalkNodeData.FlowAssetPath then
    local TS = TalkSubsystem()
    local FlowAsset = UE4.LoadObject(TalkNodeData.FlowAssetPath)
    if UE4.URuntimeCommonFunctionLibrary.IsPlayInEditor(TS) then
      local FlowEditorSubSystem = UEditorSubsystemBlueprintLibrary.GetEditorSubsystem(UFlowEditorSubSystem)
      FlowEditorSubSystem:CheckFlowAsset(FlowAsset)
    end
    if not FlowAsset then
      local Message = "找不到DialogueAsset资源" .. "\nSequence路径:" .. TalkNodeData.FlowAssetPath .. "\n对话节点:" .. tostring(TalkNodeData.Name)
      UStoryLogUtils.PrintToFeiShu(GWorld.GameInstance, UE4.EStoryLogType.TalkFlow, "DialogueAsset资源缺失/配置错误", Message)
    elseif TS then
      local FlowKey = UE4.UKismetSystemLibrary.GetPathName(FlowAsset)
      Obj.FlowAsset = TS:CreateFlowTalkTask(FlowKey, FlowAsset)
      Obj.FlowAssetPath = FlowKey
      Obj.FirstDialogueId = Obj.FlowAsset:GetFirstDialogueId()
      local TalkActors = Obj.FlowAsset:GetTalkActorData()
      AddExternTalkactors(Obj, TalkActors, Obj.bUseFlowAssetActors, Obj.FlowAsset)
    end
  end
  if Obj.BasicTalkType == "Black" then
    Obj.BlendInType = "FadeIn"
    Obj.BlendOutType = "FadeOut"
  end
  TryAutoCreateStageForFixSimple(Obj)
  if Obj.BasicTalkType == "Cinematic" then
    AddLevelSequenceTalkActors(Obj)
  end
  if TalkNodeData.TalkType == "White" then
    Obj.ScreenEffectDurationSeconds = 0
    Obj.FinishFadeInTime = 0
    Obj.BeginFadeOutTime = 0
  else
    Obj.ScreenEffectDurationSeconds = 1
    Obj.FinishFadeInTime = 1
    Obj.BeginFadeOutTime = 0.5
  end
  if TalkNodeData.ShowFadeDetail then
    Obj.BeginFadeOutTime = TalkNodeData.StartFadeOutTime
    Obj.ScreenEffectDurationSeconds = TalkNodeData.StartScreenEffectDuration
    Obj.FinishFadeInTime = TalkNodeData.FinishFadeInTime
  end
  if Obj.BasicTalkType == "Cinematic" or IsValid(Obj.FlowAsset) and Obj.FlowAsset:IsCutsceneFlow() then
    Obj.TalkCategory = ETalkCategory.Cutscene
  end
  return Obj
end

return CommonTalkTaskData_C
