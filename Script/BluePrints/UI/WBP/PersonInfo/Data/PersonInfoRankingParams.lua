require("UnLua")
local ComRankingUtils = require("BluePrints.UI.WBP.Common.Ranking.ComRankingUtils")
local GuildWarUtils = require("BluePrints.UI.WBP.Activity.Widget.GuildWar.GuildWarUtils")
local PersonInfoRankingParams = {}
local GroupLetters = {
  "A",
  "B",
  "C",
  "D",
  "E",
  "F"
}
local TeamTextKeys = {
  "UI_Rift_TabTeamTwo",
  "UI_Rift_TabTeamThree",
  "UI_Rift_TabTeamFour"
}
local ColumnSchema = {
  {
    Type = "TextInfo",
    HeaderName = "UI_Rift_RankCategory",
    Text1 = {
      TextMapId = "%s",
      ValueKey = "CategoryText"
    }
  },
  {
    Type = "RankingNum",
    HeaderName = "UI_Rift_RankColRank_2"
  },
  {
    Type = "TextInfo",
    HeaderName = "UI_Rift_RankColScore_2",
    Text1 = {
      TextMapId = "Raid_Season_Floor_Record_Floor",
      ValueKey = "Floor"
    },
    Text2 = {TextMapId = "%s", ValueKey = "TimeText"}
  }
}

local function CollectRecords(Ret)
  if type(Ret) ~= "table" then
    return {}
  end
  local List = {}
  if #Ret > 0 then
    for Index = 1, #Ret do
      local Record = Ret[Index]
      if type(Record) == "table" then
        List[#List + 1] = Record
      end
    end
    return List
  end
  for _, Record in pairs(Ret) do
    if type(Record) == "table" and (Record.SubSeasonId ~= nil or nil ~= Record.ConfigId or nil ~= Record.RankType) then
      List[#List + 1] = Record
    end
  end
  return List
end

local function ResolveRankType(Record)
  local RankType = tonumber(Record.RankType)
  local SubType = tonumber(Record.RankSubType)
  local ConfigId = tonumber(Record.ConfigId)
  local Config = ConfigId and DataMgr.RiftRankConfig and DataMgr.RiftRankConfig[ConfigId]
  if type(Config) == "table" then
    RankType = RankType or tonumber(Config.RankType)
    SubType = SubType or tonumber(Config.RankSubType)
  end
  return RankType, SubType
end

local function BuildCategoryText(RankType, SubType)
  if 1 == RankType then
    return GText("UI_Rift_ListTotal")
  end
  if 2 == RankType then
    local Format = GText("UI_Rift_ListRoleGroup")
    local Letter = GroupLetters[SubType or 0]
    if Letter then
      return string.format(Format, Letter)
    end
    local Text = string.gsub(Format, "%%s", "")
    return (string.gsub(Text, "%-+$", ""))
  end
  if 3 == RankType then
    local Format = GText("UI_Rift_ListOnline")
    local Index = SubType or 0
    local TeamLabel = TeamTextKeys[Index] and GText(TeamTextKeys[Index]) or nil
    if TeamLabel and "" ~= TeamLabel then
      return string.format(Format, TeamLabel)
    end
    local Text = string.gsub(Format, "%%s", "")
    return (string.gsub(Text, "%-+$", ""))
  end
  return nil
end

local function FormatPassTime(PassTimeMs)
  local Ms = tonumber(PassTimeMs)
  if not Ms or Ms <= 0 then
    return nil
  end
  local TotalMs = math.floor(Ms + 0.5)
  local Milli = TotalMs % 1000
  local TotalSec = math.floor(TotalMs / 1000)
  local Sec = TotalSec % 60
  local Min = math.floor(TotalSec / 60)
  return string.format("%d:%02d.%03d", Min, Sec, Milli)
end

local function BuildSeasonText(SubSeasonId)
  local SeasonTable = DataMgr.RiftSeason
  local Season = SeasonTable and (SeasonTable[SubSeasonId] or SeasonTable[tonumber(SubSeasonId)])
  local BigSeasonNum = tonumber(Season and Season.DNASeasonId) or tonumber(SubSeasonId) or 0
  local PhaseNum = tonumber(Season and Season.DNASubSeasonNum) or 0
  local Format = GText("UI_Rift_RankSeasonPeriod")
  if not Format or "" == Format then
    return ""
  end
  return string.format(Format, BigSeasonNum, PhaseNum)
end

local function ApplySquad(RankInfo, Squad)
  local RoleInfo, PetInfo, WeaponInfo = GuildWarUtils.ParseMaxScoreSquad(Squad)
  if type(RoleInfo) == "table" then
    if RoleInfo[1] then
      RankInfo.RoleId = RoleInfo[1].id
      RankInfo.RoleLevel = RoleInfo[1].level
    end
    if RoleInfo[2] then
      RankInfo.Phantom1RoleId = RoleInfo[2].id
    end
    if RoleInfo[3] then
      RankInfo.Phantom2RoleId = RoleInfo[3].id
    end
  end
  GuildWarUtils.ApplyRankWeaponInfo(RankInfo, WeaponInfo)
  if type(PetInfo) == "table" then
    RankInfo.PetId = PetInfo.id
    RankInfo.PetLevel = PetInfo.level
  end
end

local function MakeRankRow(Record, Uid)
  local RankType, SubType = ResolveRankType(Record)
  local CategoryText = BuildCategoryText(RankType, SubType)
  if not CategoryText then
    return nil
  end
  local RankInfo = {
    Uid = Uid,
    CategoryText = CategoryText,
    TimeText = FormatPassTime(Record.PassTime)
  }
  local RankNum = tonumber(Record.Rank)
  if RankNum and RankNum > 0 then
    RankInfo.DisplayRank = math.floor(RankNum)
  end
  local FloorNum = tonumber(Record.Floor)
  if FloorNum and FloorNum > 0 then
    RankInfo.Floor = math.floor(FloorNum)
  end
  ApplySquad(RankInfo, Record.Squad)
  return RankInfo
end

local function GroupBySeason(Records)
  local Map = {}
  local Order = {}
  for _, Record in ipairs(Records) do
    local SeasonId = Record.SubSeasonId
    if nil ~= SeasonId then
      local Bucket = Map[SeasonId]
      if not Bucket then
        Bucket = {
          SubSeasonId = SeasonId,
          EndTime = tonumber(Record.EndTime) or 0,
          Records = {}
        }
        Map[SeasonId] = Bucket
        Order[#Order + 1] = Bucket
      end
      local EndTime = tonumber(Record.EndTime) or 0
      if EndTime > Bucket.EndTime then
        Bucket.EndTime = EndTime
      end
      Bucket.Records[#Bucket.Records + 1] = Record
    end
  end
  table.sort(Order, function(A, B)
    if A.EndTime == B.EndTime then
      return (tonumber(A.SubSeasonId) or 0) > (tonumber(B.SubSeasonId) or 0)
    end
    return A.EndTime > B.EndTime
  end)
  for _, Bucket in ipairs(Order) do
    table.sort(Bucket.Records, function(A, B)
      return (tonumber(A.ConfigId) or 0) < (tonumber(B.ConfigId) or 0)
    end)
  end
  return Order
end

local RaidTabId = 1
local SeasonTabId = 2
PersonInfoRankingParams.RaidTabId = RaidTabId
PersonInfoRankingParams.SeasonTabId = SeasonTabId
PersonInfoRankingParams.SourceTag = "PersonInfoRanking"

local function ApplySeasonRows(Owner, RowsByIndex, Index)
  if not Owner then
    return
  end
  local Rows = RowsByIndex[Index] or {}
  Owner.TopNRankInfo = Owner.TopNRankInfo or {}
  Owner.TopNRankInfo[SeasonTabId] = Rows
  if type(Owner.Params) == "table" then
    Owner.Params.TopNRankInfo = Owner.Params.TopNRankInfo or {}
    Owner.Params.TopNRankInfo[SeasonTabId] = Rows
  end
  if Owner.TopNContents then
    Owner.TopNContents[SeasonTabId] = nil
  end
  if (Owner.TabId or SeasonTabId) ~= SeasonTabId then
    return
  end
  Owner.SelectedRankNumByTab = Owner.SelectedRankNumByTab or {}
  Owner.SelectedRankNumByTab[SeasonTabId] = nil
  Owner._PreviewRankContent = nil
  if Owner.UpdateRankInfos then
    Owner:UpdateRankInfos(SeasonTabId)
  end
end

local function ApplyTabExtras(Owner, TabId, bHasSeasonOptions)
  if type(Owner) ~= "table" then
    return
  end
  TabId = TabId or SeasonTabId
  Owner.PreviewActorTabId = TabId
  if Owner.SetSortUpVisible then
    Owner:SetSortUpVisible(TabId == SeasonTabId and true == bHasSeasonOptions)
  end
  if not Owner.PreviewContext or not Owner.RequestRankTargetPreview then
    return
  end
  local Rows = Owner.TopNRankInfo and Owner.TopNRankInfo[TabId]
  local Info = Rows and Rows[1]
  local Uid = ComRankingUtils.ResolvePreviewUid(Info)
  if not Uid then
    local Avatar = GWorld:GetAvatar()
    Uid = Avatar and Avatar.Uid
  end
  Owner:RequestRankTargetPreview(Uid, Info)
end

function PersonInfoRankingParams.Build(Records, RaidRows, TargetUid)
  local Avatar = GWorld:GetAvatar()
  local Uid = TargetUid or Avatar and Avatar.Uid
  local Seasons = GroupBySeason(CollectRecords(Records))
  local RowsByIndex = {}
  local Options = {}
  for _, Bucket in ipairs(Seasons) do
    local Rows = {}
    for _, Record in ipairs(Bucket.Records) do
      local Row = MakeRankRow(Record, Uid)
      if Row then
        Rows[#Rows + 1] = Row
      end
    end
    if #Rows > 0 then
      local OptionIndex = #Options + 1
      RowsByIndex[OptionIndex] = Rows
      Options[OptionIndex] = {
        Text = BuildSeasonText(Bucket.SubSeasonId),
        bTextResolved = true,
        Callback = function(Owner, SelectedIndex)
          ApplySeasonRows(Owner, RowsByIndex, SelectedIndex)
        end
      }
    end
  end
  local RaidBoard = GuildWarUtils.BuildHistoryRankParams(RaidRows or {})
  local RaidColumnSchema = RaidBoard.ColumnSchema and RaidBoard.ColumnSchema[RaidTabId] or ColumnSchema
  local RaidTopNInfo = RaidBoard.TopNRankInfo and RaidBoard.TopNRankInfo[RaidTabId] or {}
  for Index, Info in ipairs(RaidRows or {}) do
    local Row = RaidTopNInfo[Index]
    if type(Row) == "table" and type(Info) == "table" then
      local RankNum = tonumber(Info.Rank)
      Row.DisplayRank = RankNum and RankNum > 0 and math.floor(RankNum) or nil
    end
  end
  local FilterBar = {
    ShowTeam = {
      bEnable = true,
      bDefaultChecked = GuildWarUtils.IsShowTeamEnabled(),
      OnCheckChanged = function(bChecked)
        GuildWarUtils.SetShowTeamEnabled(bChecked)
      end
    }
  }
  if #Options > 0 then
    FilterBar.SortUp = {Options = Options}
  end
  return {
    MainTab = {
      TitleName = GText("UI_Rift_RankTitle"),
      StyleName = "TextImage",
      DynamicNode = {"Back", "BottomKey"},
      LeftKey = "NotShow",
      RightKey = "NotShow"
    },
    SubTab = {
      [RaidTabId] = {
        Text = "Event_Raid_Title",
        TabId = RaidTabId
      }
    },
    ColumnSchema = {
      [RaidTabId] = RaidColumnSchema
    },
    TopNRankInfo = {
      [RaidTabId] = RaidTopNInfo
    },
    DefaultSubTabId = RaidTabId,
    SourceTag = PersonInfoRankingParams.SourceTag,
    RankEmptyText = "UI_AppearanceScore_NoRanktoast",
    FillRankingEmptyContent = true,
    PreviewActorTabId = RaidTabId,
    OnTabActivated = function(Owner, TabId)
      ApplyTabExtras(Owner, TabId, #Options > 0)
    end,
    KeepLocalShowcaseScene = true,
    FilterBar = FilterBar
  }
end

return PersonInfoRankingParams
