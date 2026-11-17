require("UnLua")
local ComRankingUtils = {}
ComRankingUtils.ItemType = {Squad = 0, Score = 1}
ComRankingUtils.RankIconPath = {
  [1] = "Texture2D'/Game/UI/Texture/Static/Atlas/Activity/GuildWar/T_Activity_GuildWar_PatternRanking_1.T_Activity_GuildWar_PatternRanking_1'",
  [2] = "Texture2D'/Game/UI/Texture/Static/Atlas/Activity/GuildWar/T_Activity_GuildWar_PatternRanking_2.T_Activity_GuildWar_PatternRanking_2'",
  [3] = "Texture2D'/Game/UI/Texture/Static/Atlas/Activity/GuildWar/T_Activity_GuildWar_PatternRanking_3.T_Activity_GuildWar_PatternRanking_3'"
}
ComRankingUtils.RankPatternPath = {
  [1] = "Texture2D'/Game/UI/Texture/Static/Image/Activity/GuildWar/T_Activity_GuideWar_PatternRanking_L_1.T_Activity_GuideWar_PatternRanking_L_1'",
  [2] = "Texture2D'/Game/UI/Texture/Static/Image/Activity/GuildWar/T_Activity_GuideWar_PatternRanking_L_2.T_Activity_GuideWar_PatternRanking_L_2'",
  [3] = "Texture2D'/Game/UI/Texture/Static/Image/Activity/GuildWar/T_Activity_GuideWar_PatternRanking_L_3.T_Activity_GuideWar_PatternRanking_L_3'"
}
ComRankingUtils.BottomKeyState = {
  Normal = 1,
  NoItems = 2,
  HeaderQaTipOpen = 3,
  EmptyState = 4
}
ComRankingUtils.ColumnWidgetPathByType = {
  RankingNum = "WidgetBlueprint'/Game/UI/WBP/Common/Ranking/Widget/Info/WBP_Com_Ranking_RankingNum.WBP_Com_Ranking_RankingNum'",
  GradeIcon = "WidgetBlueprint'/Game/UI/WBP/Common/Ranking/Widget/Info/WBP_Com_Ranking_GradeIcon.WBP_Com_Ranking_GradeIcon'",
  Name = "WidgetBlueprint'/Game/UI/WBP/Common/Ranking/Widget/Info/WBP_Com_Ranking_Name.WBP_Com_Ranking_Name'",
  TextInfo = "WidgetBlueprint'/Game/UI/WBP/Common/Ranking/Widget/Info/WBP_Com_Ranking_TextInfo.WBP_Com_Ranking_TextInfo'",
  Team = "WidgetBlueprint'/Game/UI/WBP/Common/Ranking/Widget/Info/WBP_Com_Ranking_Team.WBP_Com_Ranking_Team'",
  PlayerTeam = "WidgetBlueprint'/Game/UI/WBP/Common/Ranking/Widget/Info/WBP_Com_Ranking_PlayerTeam.WBP_Com_Ranking_PlayerTeam'"
}
ComRankingUtils.HeaderNameByType = {
  RankingNum = "RaidDungeon_Rank",
  GradeIcon = "RaidDungeon_Rank_Tier",
  Name = "RaidDungeon_Rank_Name",
  Team = "RaidDungeon_Rank_CharList",
  PlayerTeam = "RaidDungeon_Rank_CharList"
}
ComRankingUtils.DialogWidgetPath = {
  Grouping = "WidgetBlueprint'/Game/UI/WBP/Common/Ranking/Widget/Dailog/WBP_Com_Ranking_Dialog_Grouping.WBP_Com_Ranking_Dialog_Grouping'",
  PlayerTeam = "WidgetBlueprint'/Game/UI/WBP/Common/Ranking/Widget/Dailog/WBP_Com_Ranking_Dialog_PlayerTeam.WBP_Com_Ranking_Dialog_PlayerTeam'",
  RewardPreview = "WidgetBlueprint'/Game/UI/WBP/Common/Ranking/Widget/Dailog/WBP_Com_Ranking_Dialog_RwardPreview.WBP_Com_Ranking_Dialog_RwardPreview'"
}

local function AppendMeasurementValue(Parts, Value)
  local Text = nil == Value and "nil" or type(Value) .. ":" .. tostring(Value)
  Parts[#Parts + 1] = tostring(#Text) .. ":" .. Text
end

function ComRankingUtils.GetColumnMeasurementKey(Column)
  if not Column then
    return "missing"
  end
  local Parts = {
    Column.Type or ""
  }
  local Type = Column.Type
  if "TextInfo" == Type then
    AppendMeasurementValue(Parts, Column.Text1)
    AppendMeasurementValue(Parts, Column.Text2)
  elseif "RankingNum" == Type then
    AppendMeasurementValue(Parts, Column.RankNum)
    AppendMeasurementValue(Parts, Column.RankNumText and GText(Column.RankNumText))
  elseif "Name" == Type then
    local Info = Column.RankInfo or {}
    for _, Key in ipairs({
      "Nickname",
      "Level",
      "HeadIconId",
      "HeadFrameId",
      "TitleBefore",
      "TitleAfter",
      "TitleFrame"
    }) do
      AppendMeasurementValue(Parts, Info[Key])
    end
  elseif "PlayerTeam" == Type then
    for _, Member in ipairs(Column.Members or {}) do
      AppendMeasurementValue(Parts, Member.Nickname)
      AppendMeasurementValue(Parts, Member.HeadIconId)
    end
  elseif "Team" == Type then
    AppendMeasurementValue(Parts, Column.bHide == true)
    if not Column.bHide then
      for Index = 1, 4 do
        local Slot = Column.CharSlots and Column.CharSlots[Index]
        AppendMeasurementValue(Parts, nil ~= Slot)
        AppendMeasurementValue(Parts, Slot and Slot.Type)
        AppendMeasurementValue(Parts, Slot and Slot.Level)
      end
      for Index = 1, 2 do
        local Slot = Column.PhantomSlots and Column.PhantomSlots[Index]
        AppendMeasurementValue(Parts, nil ~= Slot)
        AppendMeasurementValue(Parts, Slot and nil ~= Slot.RoleId)
        AppendMeasurementValue(Parts, Slot and nil ~= Slot.WeaponId)
      end
    end
  elseif "GradeIcon" == Type then
    AppendMeasurementValue(Parts, Column.GroupId)
  end
  return table.concat(Parts, "|")
end

function ComRankingUtils.MeasureColumnData(Widget, Column)
  if Widget.MeasureDataWidth then
    return Widget:MeasureDataWidth(Column)
  end
  if Column.Type == "PlayerTeam" then
    Widget:Init({
      Members = Column.Members,
      OnCheckClicked = function()
      end
    })
  elseif Column.Type == "Name" then
    Widget:Init(Column, true)
  else
    Widget:Init(Column)
  end
  return ComRankingUtils.MeasureColumnContent(Widget)
end

function ComRankingUtils.MeasureColumnContent(Widget)
  if Widget.GetNaturalWidth then
    return Widget:GetNaturalWidth()
  end
  local Root = Widget.WidgetTree and Widget.WidgetTree.RootWidget
  if Root and Root.ClearWidthOverride then
    Root:ClearWidthOverride()
  end
  local Slot = Widget.WS_Type and UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(Widget.WS_Type)
  local AutoSize = Slot and Slot:GetAutoSize()
  if Slot then
    Slot:SetAutoSize(true)
  end
  Widget:ForceLayoutPrepass()
  local Width = Widget:GetDesiredSize().X
  if Slot then
    Slot:SetAutoSize(AutoSize)
  end
  return Width
end

function ComRankingUtils.SetColumnContentWidth(Widget, Width)
  local Root = Widget.WidgetTree and Widget.WidgetTree.RootWidget
  if Root and Root.SetWidthOverride then
    Root:SetWidthOverride(Width)
  end
  if Widget.SetColumnWidth then
    Widget:SetColumnWidth(Width)
    return
  end
  local Slot = Widget.WS_Type and UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(Widget.WS_Type)
  if Slot then
    local Size = Slot:GetSize()
    Slot:SetAutoSize(false)
    Slot:SetSize(UE4.FVector2D(Width, Size.Y))
  end
end

function ComRankingUtils.FitSubTabFrame(Host, TabWidget, FrameWidgets, TimerName)
  if not TabWidget or not TabWidget.List_Tab then
    return
  end
  local Count = TabWidget.List_Tab:GetChildrenCount()
  for Index = 0, Count - 1 do
    local Child = TabWidget.List_Tab:GetChildAt(Index)
    if Child and Child.Slot and Child.Slot.SetSize then
      local SizeStruct = FSlateChildSize()
      SizeStruct.SizeRule = UE.ESlateSizeRule.Automatic
      Child.Slot:SetSize(SizeStruct)
    end
  end
  
  local function Grow(Widget, Width)
    if not Widget then
      return
    end
    if Widget.SetClipping then
      Widget:SetClipping(EWidgetClipping.Inherit)
    end
    if Widget.SetWidthOverride then
      Widget:SetWidthOverride(Width)
    end
  end
  
  local function Apply()
    if not IsValid(TabWidget) or not TabWidget.List_Tab then
      return
    end
    if TabWidget.List_Tab.ForceLayoutPrepass then
      TabWidget.List_Tab:ForceLayoutPrepass()
    end
    local Width = 0
    local ItemCount = TabWidget.List_Tab:GetChildrenCount()
    for Index = 0, ItemCount - 1 do
      local Child = TabWidget.List_Tab:GetChildAt(Index)
      if Child and Child.GetDesiredSize then
        Width = Width + Child:GetDesiredSize().X
      end
    end
    if TabWidget.SizeBox_Left and TabWidget.SizeBox_Left.GetDesiredSize then
      Width = Width + TabWidget.SizeBox_Left:GetDesiredSize().X
    end
    if TabWidget.SizeBox_Right and TabWidget.SizeBox_Right.GetDesiredSize then
      Width = Width + TabWidget.SizeBox_Right:GetDesiredSize().X
    end
    if TabWidget.ForceLayoutPrepass then
      TabWidget:ForceLayoutPrepass()
    end
    if TabWidget.GetDesiredSize then
      local TabWidth = TabWidget:GetDesiredSize().X
      if Width < TabWidth then
        Width = TabWidth
      end
    end
    if Width <= 1 then
      return
    end
    Width = Width + 8
    Grow(TabWidget.BG_DAS, Width)
    Grow(TabWidget.Panel_SubTab, Width)
    for _, FrameWidget in ipairs(FrameWidgets or {}) do
      Grow(FrameWidget, Width)
    end
    local Node = TabWidget.GetParent and TabWidget:GetParent() or nil
    local Depth = 0
    while Node and Node ~= Host and Depth < 6 do
      if Node.SetWidthOverride then
        Node:SetWidthOverride(Width)
        break
      end
      Node = Node.GetParent and Node:GetParent() or nil
      Depth = Depth + 1
    end
    local CanvasSlot = UE4.UWidgetLayoutLibrary.SlotAsCanvasSlot(TabWidget)
    if CanvasSlot and CanvasSlot.GetAutoSize and not CanvasSlot:GetAutoSize() then
      local Size = CanvasSlot:GetSize()
      CanvasSlot:SetSize(FVector2D(Width, Size.Y))
    end
  end
  
  Apply()
  if Host and Host.AddTimer then
    Host:RemoveTimer(TimerName or "FitSubTabFrame")
    Host:AddTimer(0.05, Apply, false, 0, TimerName or "FitSubTabFrame", true)
  end
end

function ComRankingUtils.IsSameUid(A, B)
  if nil == A or nil == B then
    return false
  end
  if A == B then
    return true
  end
  local NumA, NumB = tonumber(A), tonumber(B)
  if NumA and NumB then
    return NumA == NumB
  end
  return tostring(A) == tostring(B)
end

function ComRankingUtils.LookupByUid(Dict, Uid)
  if nil == Dict or nil == Uid then
    return nil
  end
  
  local function TryIndex(Key)
    local Ok, Value = pcall(function()
      return Dict[Key]
    end)
    if Ok then
      return Value
    end
    return nil
  end
  
  local Value = TryIndex(Uid)
  if nil ~= Value then
    return Value
  end
  local Num = tonumber(Uid)
  if nil ~= Num then
    Value = TryIndex(Num)
    if nil ~= Value then
      return Value
    end
  end
  return TryIndex(tostring(Uid))
end

function ComRankingUtils.IsEmptyTable(tbl)
  if type(tbl) ~= "table" then
    return true
  end
  for _ in pairs(tbl) do
    return false
  end
  return true
end

function ComRankingUtils.IsValidConfigId(Id)
  return type(Id) == "number" and Id > 0
end

function ComRankingUtils.GetSquadInfo(RankInfo)
  local CharSlots = {}
  local PhantomSlots = {}
  if type(RankInfo) ~= "table" then
    return CharSlots, PhantomSlots
  end
  if ComRankingUtils.IsValidConfigId(RankInfo.RoleId) then
    CharSlots[1] = {
      Id = RankInfo.RoleId,
      Level = RankInfo.RoleLevel,
      Type = "Char"
    }
  end
  if ComRankingUtils.IsValidConfigId(RankInfo.MeleeWeaponId) then
    CharSlots[2] = {
      Id = RankInfo.MeleeWeaponId,
      Level = RankInfo.MeleeWeaponLevel,
      Type = "Weapon"
    }
  end
  if ComRankingUtils.IsValidConfigId(RankInfo.RangedWeaponId) then
    CharSlots[3] = {
      Id = RankInfo.RangedWeaponId,
      Level = RankInfo.RangedWeaponLevel,
      Type = "Weapon"
    }
  end
  if ComRankingUtils.IsValidConfigId(RankInfo.PetId) then
    CharSlots[4] = {
      Id = RankInfo.PetId,
      Level = RankInfo.PetLevel,
      Type = "Pet"
    }
  end
  if ComRankingUtils.IsValidConfigId(RankInfo.Phantom1RoleId) then
    PhantomSlots[1] = {
      Num = "01",
      RoleId = RankInfo.Phantom1RoleId,
      WeaponId = RankInfo.Phantom1WeaponId
    }
  end
  if ComRankingUtils.IsValidConfigId(RankInfo.Phantom2RoleId) then
    PhantomSlots[2] = {
      Num = "02",
      RoleId = RankInfo.Phantom2RoleId,
      WeaponId = RankInfo.Phantom2WeaponId
    }
  end
  return CharSlots, PhantomSlots
end

function ComRankingUtils.ResolvePreviewUid(RankInfo)
  if type(RankInfo) ~= "table" then
    return nil
  end
  if RankInfo.PreviewUid ~= nil then
    return RankInfo.PreviewUid
  end
  if nil ~= RankInfo.LeaderUid then
    return RankInfo.LeaderUid
  end
  return RankInfo.Uid
end

function ComRankingUtils.GetTeamMembers(RankInfo)
  if type(RankInfo) ~= "table" then
    return {}
  end
  local Members = RankInfo.TeamMembers or RankInfo.Members
  if type(Members) ~= "table" then
    return {}
  end
  return Members
end

return ComRankingUtils
