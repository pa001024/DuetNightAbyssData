local ErrorCode = require("BluePrints.Client.ErrorCode")
local M = {}
M.Event = {
  OnDataChanged = "OnDataChanged",
  OnRequestStateChanged = "OnRequestStateChanged",
  OnOperationFinished = "OnOperationFinished"
}
M.ChangeReason = {Season = "Season", Resources = "Resources"}
M.Reason = {
  NotInitialized = "NotInitialized",
  AvatarUnavailable = "AvatarUnavailable",
  SeasonDataUnavailable = "SeasonDataUnavailable",
  StateContractPending = "StateContractPending",
  InvalidTalentState = "InvalidTalentState",
  MaxLevel = "MaxLevel",
  ConfigContractPending = "ConfigContractPending",
  UIContractPending = "UIContractPending",
  LayoutUnavailable = "LayoutUnavailable",
  ResourceContractPending = "ResourceContractPending",
  BonusContractPending = "BonusContractPending",
  SyncContractPending = "SyncContractPending",
  RpcContractPending = "RpcContractPending",
  StageContractPending = "StageContractPending",
  InvalidConfig = "InvalidConfig",
  InvalidState = "InvalidState",
  UnknownNode = "UnknownNode",
  UnknownStage = "UnknownStage",
  ProgressDataMissing = "ProgressDataMissing",
  TalentStateMissing = "TalentStateMissing",
  CostConfigMissing = "CostConfigMissing",
  StageLocked = "StageLocked",
  PrerequisiteLocked = "PrerequisiteLocked",
  PreviousStageIncomplete = "PreviousStageIncomplete",
  AlreadyActivated = "AlreadyActivated",
  NotActivated = "NotActivated",
  LevelMismatch = "LevelMismatch",
  NotUpgradable = "NotUpgradable",
  InBattle = "InBattle",
  InsufficientMaterials = "InsufficientMaterials",
  InvalidOperation = "InvalidOperation",
  OperationBlocked = "OperationBlocked",
  RequestBusy = "RequestBusy",
  RequestTimeout = "RequestTimeout",
  InvalidResponse = "InvalidResponse",
  RequestFailed = "RequestFailed",
  SeasonChanged = "SeasonChanged",
  SessionEnded = "SessionEnded"
}
M.Operation = {Activate = "Activate", Upgrade = "Upgrade"}
M.MaterialType = {
  Activation = "Activation",
  GreenUpgrade = "GreenUpgrade",
  PurpleUpgrade = "PurpleUpgrade",
  RedUpgrade = "RedUpgrade"
}
M.ActivationReddotNode = "DNASeasonTalentActivate"
M.ActivationCost = 1
M.AdvancedMaxLevel = 150
M.NodeKind = {
  Normal = "Normal",
  Low = "Low",
  Middle = "Middle",
  Advanced = "Advanced"
}
M.NodeSortWeight = {
  Normal = 1,
  Low = 2,
  Middle = 3,
  Advanced = 4
}
M.MaterialOrder = {
  M.MaterialType.Activation,
  M.MaterialType.GreenUpgrade,
  M.MaterialType.PurpleUpgrade,
  M.MaterialType.RedUpgrade
}
M.RequestState = {
  Idle = "Idle",
  Requesting = "Requesting",
  AwaitingSync = "AwaitingSync",
  Uncertain = "Uncertain"
}
M.RequestTimeoutSeconds = 15
M.OperationToastDelaySeconds = 0.3

function M.IsNonNegativeInteger(Value)
  return type(Value) == "number" and Value >= 0 and Value < math.huge and 0 == Value % 1
end

local ErrorReasons = {
  [ErrorCode.RET_DNASEASON_INVALID_SEASON] = M.Reason.SeasonDataUnavailable,
  [ErrorCode.RET_DUNGEON_IN_BATTLE] = M.Reason.InBattle,
  [ErrorCode.RET_DNASEASON_TALENT_INVALID] = M.Reason.UnknownNode,
  [ErrorCode.RET_DNASEASON_TALENT_STAGE_LOCKED] = M.Reason.StageLocked,
  [ErrorCode.RET_DNASEASON_TALENT_PRE_STAGE_INCOMPLETE] = M.Reason.PreviousStageIncomplete,
  [ErrorCode.RET_DNASEASON_TALENT_PRE_NOT_ACTIVE] = M.Reason.PrerequisiteLocked,
  [ErrorCode.RET_DNASEASON_TALENT_ALREADY_ACTIVE] = M.Reason.AlreadyActivated,
  [ErrorCode.RET_DNASEASON_TALENT_NOT_ACTIVE] = M.Reason.NotActivated,
  [ErrorCode.RET_DNASEASON_TALENT_LEVEL_MISMATCH] = M.Reason.LevelMismatch,
  [ErrorCode.RET_DNASEASON_TALENT_NOT_UPGRADABLE] = M.Reason.NotUpgradable,
  [ErrorCode.RET_DNASEASON_TALENT_LEVEL_MAX] = M.Reason.MaxLevel,
  [ErrorCode.RET_DNASEASON_TALENT_RESOURCE_NOT_ENOUGH] = M.Reason.InsufficientMaterials,
  [ErrorCode.RET_DNASEASON_TALENT_CONFIG_ERROR] = M.Reason.CostConfigMissing
}

function M.GetOperationErrorReason(Code)
  return ErrorReasons[Code] or M.Reason.RequestFailed
end

return M
