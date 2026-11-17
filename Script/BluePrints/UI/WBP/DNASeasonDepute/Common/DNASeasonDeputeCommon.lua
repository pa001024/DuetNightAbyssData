require("UnLua")
local DNASeasonTierCommon = require("BluePrints.UI.WBP.DNASeasonTier.Common.DNASeasonTierCommon")
local DNASeasonUtils = require("Utils.DNASeasonUtils")
local M = {}
M.UIName = "DNASeasonDepute"
M.WidgetPathP = "WidgetBlueprint'/Game/UI/WBP/Season/PC/WBP_Season_Depute_P.WBP_Season_Depute_P'"
M.WidgetPathM = "WidgetBlueprint'/Game/UI/WBP/Season/Mobile/WBP_Season_Depute_M.WBP_Season_Depute_M'"
local LoggedNoIconDungeonIds = {}

function M.GetCommissionConfig(DungeonId)
  if not DungeonId then
    return nil
  end
  local Table = DataMgr.DNASeasonCommissions
  if not Table then
    return nil
  end
  return Table[DungeonId]
end

function M.GetDungeonConfig(DungeonId)
  if not DungeonId then
    return nil
  end
  local Table = DataMgr.Dungeon
  if not Table then
    return nil
  end
  return Table[DungeonId]
end

function M.GetCommissionList()
  local Result = {}
  local Table = DataMgr.DNASeasonCommissions
  if not Table then
    return Result
  end
  for DungeonId, Config in pairs(Table) do
    if M.GetDungeonConfig(DungeonId) then
      table.insert(Result, Config)
    else
      DebugPrint("[SeasonDepute] DNASeasonCommissions[" .. tostring(DungeonId) .. "] 在 Dungeon 表里不存在，已跳过")
    end
  end
  table.sort(Result, function(A, B)
    local SortA, SortB = A.Sort or 0, B.Sort or 0
    if SortA == SortB then
      return (A.DungeonId or 0) < (B.DungeonId or 0)
    end
    return SortA < SortB
  end)
  return Result
end

function M.GetNameKey(DungeonId)
  local DungeonInfo = M.GetDungeonConfig(DungeonId)
  return DungeonInfo and DungeonInfo.DungeonName or ""
end

function M.GetName(DungeonId)
  local Key = M.GetNameKey(DungeonId)
  if "" == Key then
    return ""
  end
  local Text = GText(Key)
  if not Text or "" == Text or Text == Key then
    return tostring(DungeonId)
  end
  return Text
end

function M.GetSummaryKey(DungeonId)
  local DungeonInfo = M.GetDungeonConfig(DungeonId)
  return DungeonInfo and DungeonInfo.DungeonDes or ""
end

function M.GetSummary(DungeonId)
  local Key = M.GetSummaryKey(DungeonId)
  if "" == Key then
    return ""
  end
  local Text = GText(Key)
  if not Text or Text == Key then
    return ""
  end
  return Text
end

function M.GetTabImagePath(DungeonId)
  local Config = M.GetCommissionConfig(DungeonId)
  local Path = Config and Config.TabImagePath or nil
  if type(Path) ~= "string" or "" == Path then
    if nil ~= DungeonId and not LoggedNoIconDungeonIds[DungeonId] then
      LoggedNoIconDungeonIds[DungeonId] = true
      DebugPrint(string.format("[SeasonDepute] DNASeasonCommissions[%s] 没配 TabImagePath（列表条目图），条目用蓝图默认图", tostring(DungeonId)))
    end
    return nil
  end
  return Path
end

function M.IsSquadEnabled(DungeonId)
  local DungeonInfo = M.GetDungeonConfig(DungeonId)
  return DungeonInfo and DungeonInfo.Squad and true or false
end

function M.IsMatchDisabled(DungeonId)
  local DungeonInfo = M.GetDungeonConfig(DungeonId)
  return DungeonInfo and DungeonInfo.bDisableMatch and true or false
end

function M.GetBackgroundPath(DungeonId)
  local DungeonInfo = M.GetDungeonConfig(DungeonId)
  local Path = DungeonInfo and DungeonInfo.DungeonUIBG
  if type(Path) == "string" and "" ~= Path then
    return Path, "Dungeon.DungeonUIBG"
  end
  return Const and Const.DungeonBgBluePrint, "Const.DungeonBgBluePrint"
end

function M.IsAutoNextRoundEnabled(DungeonId)
  return M.IsAutoNextRoundConfigured(DungeonId)
end

function M.IsAutoNextRoundConfigured(DungeonId)
  local DungeonInfo = M.GetDungeonConfig(DungeonId)
  return DungeonInfo and DungeonInfo.AutoNextRound and true or false
end

function M.GetCurrentTierId()
  local TierId = DNASeasonUtils.GetCurrentTierId()
  if type(TierId) ~= "number" then
    TierId = CommonConst and CommonConst.DNASeasonDefaultTierId or 1
  end
  return TierId
end

function M.GetRewardView(CommissionConfig, TierId)
  if not CommissionConfig then
    return nil, nil
  end
  local RuleId = CommissionConfig.CommissionsRuleId
  local Group = RuleId and DataMgr.CommissionsTierRule and DataMgr.CommissionsTierRule[RuleId]
  if not Group then
    DebugPrint(string.format("[SeasonDepute] DNASeasonCommissions 的 CommissionsRuleId=%s 在 CommissionsTierRule 里不存在", tostring(RuleId)))
    return nil, nil
  end
  local Rule = Group[TierId]
  if not Rule then
    DebugPrint(string.format("[SeasonDepute] CommissionsTierRule[%s] 里没有 TierId=%s 这一档（当前赛季难度）", tostring(RuleId), tostring(TierId)))
    return nil, nil
  end
  if not Rule.DungeonRewardView then
    DebugPrint(string.format("[SeasonDepute] CommissionsTierRule[%s][%s] 没配 DungeonRewardView（赛季关卡奖励预览）", tostring(RuleId), tostring(TierId)))
    return nil, nil
  end
  return Rule.DungeonRewardView, "CommissionsTierRule"
end

function M.GetText(Key)
  if not Key then
    return ""
  end
  return GText(Key) or Key
end

function M.GetMaxAutoRounds()
  local Constant = DataMgr.GlobalConstant and DataMgr.GlobalConstant.MaxAutoRounds
  local Value = Constant and Constant.ConstantValue
  if type(Value) ~= "number" or Value <= 0 then
    return 0
  end
  return Value
end

function M.OpenDepute(Params, Context)
  local Owner = Context or GWorld.GameInstance
  if not Owner then
    DebugPrint("[SeasonDepute] OpenDepute 取不到 UIManager 上下文")
    return nil
  end
  local View = UIManager(Owner):LoadUINew(M.UIName, Params)
  if not IsValid(View) then
    DebugPrint("[SeasonDepute] 打开失败：检查 SystemUI.xlsx 是否注册了", M.UIName, "（并已导表），以及蓝图父类是否为 EM.UIState")
    return nil
  end
  return View
end

local function ToInt(Value)
  local Number = tonumber(Value)
  if not Number then
    return 0
  end
  return math.floor(Number)
end

local function GetWidgetState(W)
  if not IsValid(W) then
    return "INVALID"
  end
  local Ok, Result = pcall(function()
    local Vis = "?"
    if W.GetVisibility then
      Vis = tostring(W:GetVisibility())
    end
    local Size = "?"
    if W.GetCachedGeometry then
      local Geometry = W:GetCachedGeometry()
      if Geometry then
        local S = USlateBlueprintLibrary.GetLocalSize(Geometry)
        Size = string.format("%dx%d", ToInt(S.X), ToInt(S.Y))
      end
    end
    local Opacity = W.GetRenderOpacity and string.format("%.2f", W:GetRenderOpacity()) or "?"
    return string.format("vis=%s size=%s opacity=%s", Vis, Size, Opacity)
  end)
  if not Ok then
    return "ERR(" .. tostring(Result) .. ")"
  end
  return Result
end

local function DumpDeputeLayoutImpl(View)
  if not IsValid(View) then
    DebugPrint("[DeputeDump] View 无效")
    return
  end
  local Root = View.WidgetTree and View.WidgetTree.RootWidget or View
  DebugPrint("[DeputeDump] ===== 根节点 =====")
  DebugPrint(string.format("[DeputeDump] [View] (%s) %s", View:GetClass():GetName(), GetWidgetState(View)))
  if IsValid(Root) and Root ~= View then
    DebugPrint(string.format("[DeputeDump] [RootWidget] (%s) %s %s", Root:GetClass():GetName(), GetWidgetState(Root), tostring(Root:GetName())))
  end
  local Names = {
    "Anchor_BG",
    "Group_Title",
    "Title_Level",
    "HB_Summary",
    "Text_Summary",
    "Panel_List",
    "List_Cut",
    "List_Depute",
    "ListView_Rewards",
    "HB_Rewards",
    "Text_Rewards",
    "Button_Solo",
    "Button_Multi",
    "Btn_Check",
    "Btn_Difficulty",
    "DefaultList",
    "AutoNextRound",
    "Auto",
    "Panel_WarningHint",
    "Tab"
  }
  DebugPrint("[DeputeDump] ===== 关键控件 =====")
  for _, Name in ipairs(Names) do
    local W = View[Name]
    if nil ~= W then
      DebugPrint(string.format("[DeputeDump] %-18s %s", Name, GetWidgetState(W)))
    end
  end
  if IsValid(View.List_Depute) and View.List_Depute.GetNumItems then
    DebugPrint(string.format("[DeputeDump] List_Depute: GetNumItems=%s CommissionList=%d", tostring(View.List_Depute:GetNumItems()), #(View.CommissionList or {})))
    local First = View.List_Depute:GetItemAt(0)
    if First then
      DebugPrint(string.format("[DeputeDump] List_Depute[0]: Id=%s Entry=%s", tostring(First.Id), First.Entry and GetWidgetState(First.Entry) or "无 Entry"))
    else
      DebugPrint("[DeputeDump] List_Depute[0] 不存在（AddItem 没生效或列表为空）")
    end
  end
  DebugPrint("[DeputeDump] ===== 控件树（深度<=4）=====")
  local MaxDepth = 4
  local Walk
  local NodeCount = 0
  
  function Walk(W, Depth)
    if not IsValid(W) or Depth > MaxDepth or NodeCount > 120 then
      return
    end
    NodeCount = NodeCount + 1
    local Indent = string.rep("  ", Depth)
    DebugPrint(string.format("[DeputeDump] %s%s (%s) %s", Indent, tostring(W:GetName()), W:GetClass():GetName(), GetWidgetState(W)))
    local Count = W.GetChildrenCount and W:GetChildrenCount() or 0
    for Index = 0, Count - 1 do
      Walk(W:GetChildAt(Index), Depth + 1)
    end
  end
  
  Walk(Root, 0)
  DebugPrint("[DeputeDump] ===== 结束 =====")
end

function M.DumpDeputeLayout(View)
  local Ok, Err = pcall(DumpDeputeLayoutImpl, View)
  if not Ok then
    DebugPrint("[DeputeDump] dump 过程中出错（已忽略）：" .. tostring(Err))
  end
end

return M
