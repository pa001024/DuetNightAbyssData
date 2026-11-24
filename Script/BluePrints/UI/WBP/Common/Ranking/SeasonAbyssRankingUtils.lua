require("UnLua")
local ComRankingUtils = require("BluePrints.UI.WBP.Common.Ranking.ComRankingUtils")
local SeasonAbyssRankingUtils = {}
SeasonAbyssRankingUtils.PlayerTeamPopupId = 100450
SeasonAbyssRankingUtils.TextKeys = {
  Title = "UI_Rift_RankTitle",
  Overview = "UI_Rift_RankOverview",
  TabSeasonRank = "UI_Rift_TabSeasonRank",
  RankCategory = "UI_Rift_RankCategory",
  ListTotal = "UI_Rift_ListTotal",
  ListRoleGroup = "UI_Rift_ListRoleGroup",
  ListOnline = "UI_Rift_ListOnline",
  RankColRankAlt = "UI_Rift_RankColRank_2",
  RankColScoreAlt = "UI_Rift_RankColScore_2",
  ResetTimeTip = "UI_Rift_ResetTimeTip",
  TabTotalRank = "UI_Rift_TabTotalRank",
  TabRoleGroup = "UI_Rift_TabRoleGroup",
  TabOnline = "UI_Rift_TabOnline",
  RankColRank = "UI_Rift_RankColRank",
  RankColName = "UI_Rift_RankColName",
  RankColScore = "UI_Rift_RankColScore",
  RankColTeam = "UI_Rift_RankColTeam",
  RewardOverview = "UI_Rift_RewardOverview",
  ShowTeam = "UI_Rift_ShowTeam",
  OnlySelf = "UI_Rift_OnlySelf",
  GroupDetailTitle = "UI_Rift_GroupDetailTitle",
  GroupCountTip = "UI_Rift_GroupCountTip",
  TabTeamTwo = "UI_Rift_TabTeamTwo",
  TabTeamThree = "UI_Rift_TabTeamThree",
  TabTeamFour = "UI_Rift_TabTeamFour",
  TeamDetailTitle = "UI_Rift_TeamDetailTitle"
}

function SeasonAbyssRankingUtils.BuildSquadVisibleOptions(bSquadVisible, OnChanged)
  local TextKeys = SeasonAbyssRankingUtils.TextKeys
  local PublicOpt = {
    Text = TextKeys.ShowTeam,
    Callback = function(Owner)
      if OnChanged then
        OnChanged(true, Owner)
      end
    end
  }
  local SelfOnlyOpt = {
    Text = TextKeys.OnlySelf,
    Callback = function(Owner)
      if OnChanged then
        OnChanged(false, Owner)
      end
    end
  }
  if false == bSquadVisible then
    return {SelfOnlyOpt, PublicOpt}
  end
  return {PublicOpt, SelfOnlyOpt}
end

function SeasonAbyssRankingUtils.GetResetTimeTipText()
  local Key = SeasonAbyssRankingUtils.TextKeys.ResetTimeTip
  local Text = GText(Key)
  if type(Text) ~= "string" or "" == Text or Text == Key then
    return Key or ""
  end
  return (string.gsub(Text, "%%s", ""))
end

function SeasonAbyssRankingUtils.GetRankRoleGroups(SubSeasonId)
  local Groups = {}
  local RoleTable = DataMgr and DataMgr.RiftRankRole
  if type(RoleTable) ~= "table" then
    return Groups
  end
  for _, Row in pairs(RoleTable) do
    local GroupIndex = type(Row) == "table" and tonumber(Row.RankRoleGroup)
    if GroupIndex and GroupIndex > 0 and (nil == SubSeasonId or Row.SubSeasonID == SubSeasonId) then
      local RoleIds = Groups[GroupIndex] or {}
      for _, CharId in ipairs(Row.RoleID or {}) do
        RoleIds[#RoleIds + 1] = CharId
      end
      Groups[GroupIndex] = RoleIds
    end
  end
  return Groups
end

function SeasonAbyssRankingUtils.BuildOwnedCharIdSet()
  local OwnedCharIdSet = {}
  local Avatar = GWorld and GWorld:GetAvatar()
  if not Avatar then
    return OwnedCharIdSet
  end
  for _, Char in pairs(Avatar.Chars or {}) do
    local CharId = Char and Char.CharId
    if CharId then
      OwnedCharIdSet[CharId] = true
    end
  end
  return OwnedCharIdSet
end

function SeasonAbyssRankingUtils.IsCharOwned(CharId)
  local Avatar = GWorld and GWorld:GetAvatar()
  if not Avatar then
    return false
  end
  for _, Char in pairs(Avatar.Chars or {}) do
    if Char and Char.CharId == CharId then
      return true
    end
  end
  return false
end

function SeasonAbyssRankingUtils.MakeRankRoleCharItem(CharId, OwnedCharIdSet)
  local CharData = DataMgr and DataMgr.Char and DataMgr.Char[CharId]
  if not CharData then
    return nil
  end
  local BattleChar = DataMgr.BattleChar and DataMgr.BattleChar[CharId]
  local Element = BattleChar and BattleChar.Attribute
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  Content.ItemType = "Avatar"
  Content.StuffType = "Avatar"
  Content.StuffId = CharId
  local bOwned = OwnedCharIdSet and OwnedCharIdSet[CharId]
  if nil == bOwned then
    bOwned = SeasonAbyssRankingUtils.IsCharOwned(CharId)
  end
  Content.HaveCountNumber = bOwned and 1 or 0
  Content.NotShowInfo = bOwned
  Content.bHideHoldCount = true
  Content.bCanSelect = false
  Content.bHideCheckBtn = true
  Content.Rarity = CharData.CharRarity or 5
  Content.StuffIcon = CharData.Icon or ""
  Content.StuffName = CharData.CharName and GText(CharData.CharName) or ""
  Content.Attribute = Element
  if Element then
    local IconName = "Armory_" .. Element
    Content.AttrIcon = "/Game/UI/Texture/Dynamic/Atlas/Armory/T_" .. IconName .. ".T_" .. IconName
  end
  return Content
end

function SeasonAbyssRankingUtils.FormatRankTime(TimeSec)
  if nil == TimeSec then
    return nil
  end
  TimeSec = tonumber(TimeSec) or 0
  local TotalCenti = math.floor(TimeSec * 100 + 0.5)
  local CentiSec = TotalCenti % 100
  local TotalSec = math.floor(TotalCenti / 100)
  local Sec = TotalSec % 60
  local Min = math.floor(TotalSec / 60)
  return string.format("%02d:%02d.%02d", Min, Sec, CentiSec)
end

function SeasonAbyssRankingUtils.MakeSoloRankItem(Info)
  if type(Info) ~= "table" then
    return nil
  end
  local RankInfo = {
    Uid = Info.Uid,
    EntryId = Info.EntryId,
    RankNum = tonumber(Info.RankNum),
    Nickname = Info.Nickname,
    Level = Info.Level,
    HeadIconId = Info.HeadIconId,
    HeadFrameId = Info.HeadFrameId,
    TitleBefore = Info.TitleBefore,
    TitleAfter = Info.TitleAfter,
    TitleFrame = Info.TitleFrame,
    Signature = Info.Signature,
    bSquadView = Info.bSquadView,
    RoleId = Info.RoleId,
    RoleLevel = Info.RoleLevel,
    MeleeWeaponId = Info.MeleeWeaponId,
    MeleeWeaponLevel = Info.MeleeWeaponLevel,
    RangedWeaponId = Info.RangedWeaponId,
    RangedWeaponLevel = Info.RangedWeaponLevel,
    PetId = Info.PetId,
    PetLevel = Info.PetLevel,
    Phantom1RoleId = Info.Phantom1RoleId,
    Phantom1WeaponId = Info.Phantom1WeaponId,
    Phantom2RoleId = Info.Phantom2RoleId,
    Phantom2WeaponId = Info.Phantom2WeaponId,
    PreviewUid = Info.PreviewUid or Info.LeaderUid,
    LeaderUid = Info.LeaderUid
  }
  if Info.Floor ~= nil and tonumber(Info.Floor) and tonumber(Info.Floor) > 0 then
    RankInfo.Floor = tostring(Info.Floor)
  end
  local PassTime = tonumber(Info.PassTime)
  if PassTime and PassTime > 0 then
    RankInfo.TimeText = SeasonAbyssRankingUtils.FormatRankTime(PassTime)
  end
  return RankInfo
end

function SeasonAbyssRankingUtils.MakeTeamRankItem(Info)
  local RankInfo = SeasonAbyssRankingUtils.MakeSoloRankItem(Info)
  if not RankInfo then
    return nil
  end
  local Members = Info.TeamMembers or Info.Members or {}
  RankInfo.TeamMembers = Members
  if RankInfo.LeaderUid == nil and Members[1] then
    RankInfo.LeaderUid = Members[1].Uid
    RankInfo.PreviewUid = RankInfo.PreviewUid or Members[1].Uid
  end
  return RankInfo
end

function SeasonAbyssRankingUtils.BuildSoloColumnSchema(Opts)
  Opts = Opts or {}
  return {
    {
      Type = "RankingNum",
      HeaderName = Opts.RankHeaderName or "UI_Rift_RankColRank"
    },
    {
      Type = "Name",
      HeaderName = Opts.NameHeaderName or "UI_Rift_RankColName"
    },
    {
      Type = "TextInfo",
      HeaderName = Opts.ScoreHeaderName or "UI_Rift_RankColScore",
      Text1 = Opts.FloorText or {
        TextMapId = "Raid_Season_Floor_Record_Floor",
        ValueKey = "Floor"
      },
      Text2 = Opts.TimeText or {
        TextMapId = "%02d:%02d.%02d",
        ValueKey = "TimeText"
      }
    },
    {
      Type = "Team",
      HeaderName = Opts.TeamHeaderName or "UI_Rift_RankColTeam"
    }
  }
end

function SeasonAbyssRankingUtils.BuildTeamColumnSchema(Opts)
  Opts = Opts or {}
  return {
    {
      Type = "RankingNum",
      HeaderName = Opts.RankHeaderName or "UI_Rift_RankColRank"
    },
    {
      Type = "PlayerTeam",
      HeaderName = Opts.PlayerTeamHeaderName or "UI_Rift_RankColTeam",
      bAlwaysShow = true
    },
    {
      Type = "TextInfo",
      HeaderName = Opts.ScoreHeaderName or "UI_Rift_RankColScore",
      Text1 = Opts.FloorText or {
        TextMapId = "Raid_Season_Floor_Record_Floor",
        ValueKey = "Floor"
      },
      Text2 = Opts.TimeText or {
        TextMapId = "%02d:%02d.%02d",
        ValueKey = "TimeText"
      }
    }
  }
end

function SeasonAbyssRankingUtils.BuildCommonRankParams(Opts)
  Opts = Opts or {}
  local ColumnSchema = Opts.ColumnSchema
  local TopNRankInfo = Opts.TopNRankInfo
  local SelfRankInfo = Opts.SelfRankInfo
  if not ColumnSchema and Opts.TopNByTab then
    ColumnSchema = {}
    TopNRankInfo = {}
    SelfRankInfo = Opts.SelfByTab and {} or Opts.SelfRankInfo
    for TabId, TopNList in pairs(Opts.TopNByTab) do
      local bTeam = Opts.bTeamBoardByTab and Opts.bTeamBoardByTab[TabId]
      ColumnSchema[TabId] = bTeam and SeasonAbyssRankingUtils.BuildTeamColumnSchema(Opts) or SeasonAbyssRankingUtils.BuildSoloColumnSchema(Opts)
      local Converted = {}
      for Index, Info in ipairs(TopNList or {}) do
        Converted[Index] = bTeam and SeasonAbyssRankingUtils.MakeTeamRankItem(Info) or SeasonAbyssRankingUtils.MakeSoloRankItem(Info)
      end
      TopNRankInfo[TabId] = Converted
      if Opts.SelfByTab and Opts.SelfByTab[TabId] then
        SelfRankInfo = SelfRankInfo or {}
        SelfRankInfo[TabId] = bTeam and SeasonAbyssRankingUtils.MakeTeamRankItem(Opts.SelfByTab[TabId]) or SeasonAbyssRankingUtils.MakeSoloRankItem(Opts.SelfByTab[TabId])
      end
    end
  end
  return {
    TitleText = Opts.TitleText,
    MainTab = Opts.MainTab,
    SubTab = Opts.SubTab or {
      [1] = {
        Text = Opts.TitleText or "RaidDungeon_Raid_Rank",
        TabId = 1
      }
    },
    ColumnSchema = ColumnSchema or {
      [1] = SeasonAbyssRankingUtils.BuildSoloColumnSchema(Opts)
    },
    TopNRankInfo = TopNRankInfo or {
      [1] = {}
    },
    SelfRankInfo = SelfRankInfo,
    RankEmptyText = Opts.RankEmptyText or "UI_AppearanceScore_NoRanktoast",
    FillRankingEmptyContent = Opts.FillRankingEmptyContent,
    PreviewActorTabId = Opts.PreviewActorTabId or 1,
    BgParams = Opts.BgParams,
    ResetEndTime = Opts.ResetEndTime,
    ResetTimeText = Opts.ResetTimeText,
    ResetTimeTipText = Opts.ResetTimeTipText,
    RewardTimeText = Opts.RewardTimeText,
    FilterBar = Opts.FilterBar,
    OnOpenGrouping = Opts.OnOpenGrouping,
    OnOpenPlayerTeam = Opts.OnOpenPlayerTeam,
    OnOpenRewardPreview = Opts.OnOpenRewardPreview
  }
end

function SeasonAbyssRankingUtils.OpenPlayerTeamDialog(Owner, RankInfo, ExtraParams)
  if not Owner or not RankInfo then
    return nil
  end
  local Params = {
    DialogMinWidth = 1000,
    Title = SeasonAbyssRankingUtils.TextKeys.TeamDetailTitle,
    Members = ComRankingUtils.GetTeamMembers(RankInfo),
    OnCloseCallbackObj = Owner,
    OnCloseCallbackFunction = function()
      if Owner.SetFocus then
        Owner:SetFocus()
      end
    end
  }
  if type(ExtraParams) == "table" then
    for Key, Value in pairs(ExtraParams) do
      Params[Key] = Value
    end
  end
  return UIManager(Owner):ShowCommonPopupUI(SeasonAbyssRankingUtils.PlayerTeamPopupId, Params, Owner)
end

return SeasonAbyssRankingUtils
