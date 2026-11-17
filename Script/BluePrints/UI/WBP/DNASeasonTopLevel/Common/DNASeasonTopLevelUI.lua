local pairs, type = pairs, _ENV.type
local M = {}
local Common = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelCommon")
local LockedReasons = {
  Common.Reason.PrerequisiteLocked,
  Common.Reason.PreviousStageIncomplete,
  Common.Reason.StageLocked
}
local ReasonTextKeys = {
  [Common.Reason.PrerequisiteLocked] = "UI_SeasonTalent_PreNodeLocked",
  [Common.Reason.PreviousStageIncomplete] = "UI_SeasonTalent_PreStageIncomplete",
  [Common.Reason.StageLocked] = "UI_SeasonTalent_StageLocked",
  [Common.Reason.InsufficientMaterials] = "UI_SeasonTalent_MaterialNotEnough",
  [Common.Reason.RequestBusy] = "UI_SeasonTalent_RequestBusy",
  [Common.Reason.RequestTimeout] = "UI_SeasonTalent_RequestTimeout",
  [Common.Reason.InBattle] = "UI_SeasonTalent_InBattle"
}
M.PopupIds = {Bonus = 100446}
M.PopupMode = {
  Bonus = "BonusOverview"
}
M.Assets = {
  Tree = "/Game/UI/WBP/Season/Widget/TalentTree/WBP_Season_TalentTree_Tree",
  SkillAttr = "/Game/UI/WBP/Season/Widget/TalentTree/WBP_Season_TalentTree_SkillAttr",
  FirstSeasonNodes = {
    L = "/Game/UI/WBP/Season/Widget/01/WBP_Season_01_TalentTree_Node_L",
    S = "/Game/UI/WBP/Season/Widget/01/WBP_Season_01_TalentTree_Node_S"
  },
  FirstSeasonLine = "/Game/UI/WBP/Season/Widget/01/WBP_Season_01_TalentTree_Line"
}

function M.Text(Key, PlainText)
  if Key and "" ~= Key then
    return GText(Key)
  end
  return PlainText or ""
end

local AttributeTypeNames = {
  CMelee = "UI_Armory_Meleeweapon",
  CRanged = "UI_Armory_Longrange",
  UMelee = "UI_Armory_MeleeweaponUltra",
  URanged = "UI_Armory_LongrangeUltra"
}
local DamageTagNames = {
  Melee = "Melee",
  Ranged = "Ranged",
  Skill = "MAIN_UI_SKILL",
  Summon = "Positioning_Name_Minion"
}

function M.AttributeName(Info)
  if not Info then
    return ""
  end
  if Info.bMissingAttrConfig then
    return "属性配置缺失：" .. tostring(Info.AttrId or Info.Name or "")
  end
  local Name = M.Text(Info.NameKey, Info.Name)
  if Info.AttrType and not Info.bQualifiedAttrName then
    local Key = AttributeTypeNames[Info.AttrType]
    Name = Name .. " (" .. (Key and GText(Key) or tostring(Info.AttrType)) .. ")"
  elseif Info.Tag and not Info.bQualifiedAttrName then
    local Parts = {}
    if Info.Tag ~= "NoTag" then
      local Key = DamageTagNames[Info.Tag]
      Parts[#Parts + 1] = Key and GText(Key) or Info.Tag
    end
    if Info.RateZone and Info.RateZone ~= "Normal" then
      Parts[#Parts + 1] = Info.RateZone
    end
    if #Parts > 0 then
      Name = Name .. " (" .. table.concat(Parts, ", ") .. ")"
    end
  end
  return Name
end

function M.SetText(Widget, Value)
  if IsValid(Widget) then
    Widget:SetText(nil == Value and "" or tostring(Value))
  end
end

function M.Show(Widget, bShow, bInteractive)
  if not IsValid(Widget) then
    return
  end
  Widget:SetVisibility(bShow and (bInteractive and UIConst.VisibilityOp.Visible or UIConst.VisibilityOp.SelfHitTestInvisible) or UIConst.VisibilityOp.Collapsed)
end

function M.SetIcon(Widget, Resource)
  if not IsValid(Widget) then
    return
  end
  if "string" == type(Resource) then
    Resource = "" ~= Resource and LoadObject(Resource) or nil
  end
  if Resource then
    Widget:SetBrushResourceObject(Resource)
  end
  M.Show(Widget, nil ~= Resource)
end

function M.SetMaterialIcon(Widget, Resource)
  if not IsValid(Widget) then
    return
  end
  if "string" == type(Resource) then
    Resource = "" ~= Resource and LoadObject(Resource) or nil
  end
  local Material = Widget:GetDynamicMaterial()
  if IsValid(Material) and Resource then
    Material:SetTextureParameterValue("Mask", Resource)
  end
  M.Show(Widget, nil ~= Resource and IsValid(Material))
end

function M.Content(Values)
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  for Key, Value in pairs(Values) do
    Content[Key] = Value
  end
  return Content
end

function M.Create(Owner, PackagePath)
  if "string" ~= type(PackagePath) or "" == PackagePath then
    return nil
  end
  local Name = PackagePath:match("([^/]+)$")
  return UIManager(Owner):CreateWidget(PackagePath .. "." .. Name .. "_C")
end

function M.DetailState(Info, Request)
  local Check = Info and Info.Check
  local Result = {
    bReady = Info and Info.bReady == true,
    bCanOperate = false,
    bShowMaterials = false,
    bShowButton = false,
    bLocked = false,
    Reason = Info and (Check and Check.Reason or Info.RuleReason or Info.Reason)
  }
  if not Result.bReady then
    return Result
  end
  for _, Reason in ipairs(LockedReasons) do
    for _, Block in ipairs(Check and Check.Reasons or {}) do
      if Block == Reason then
        Result.bLocked, Result.Reason = true, Reason
        break
      end
    end
    if Result.bLocked then
      break
    end
  end
  Result.bShowButton = Info.Rule ~= nil and not Result.bLocked
  Result.bShowMaterials = Result.bShowButton
  Result.bBusy = Request and Request.State ~= Common.RequestState.Idle
  Result.bCanOperate = Result.bShowButton and Check and true == Check.bAllowed and not Result.bBusy or false
  if Result.bBusy and not Result.bLocked then
    Result.Reason = Request.Reason or Common.Reason.RequestBusy
  end
  return Result
end

function M.ReasonText(Config, Reason)
  local Key = Config and Config.ReasonTextKeys and Config.ReasonTextKeys[Reason] or ReasonTextKeys[Reason]
  if Key then
    return M.Text(Key)
  end
  if Reason == Common.Reason.MaxLevel then
    return GText("Max_Level_Achieved")
  end
  if Reason == Common.Reason.AlreadyActivated or Reason == Common.Reason.NotUpgradable then
    return GText("UI_Activated")
  end
  return ""
end

return M
