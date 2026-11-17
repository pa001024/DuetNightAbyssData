require("UnLua")
local UI = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelUI")
local Common = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelCommon")
local ipairs = _ENV.ipairs
local NodeTypeTextKeys = {
  [Common.NodeKind.Normal] = "UI_SeasonTalent_NodeType_Normal",
  [Common.NodeKind.Low] = "UI_SeasonTalent_NodeType_Low",
  [Common.NodeKind.Middle] = "UI_SeasonTalent_NodeType_Middle",
  [Common.NodeKind.Advanced] = "UI_SeasonTalent_NodeType_Advanced"
}
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Initialize(Initializer)
  self.PageOwner, self.NodeId, self.Operation = nil, nil, nil
  self.AttrWidgets, self.MaterialWidget = {}, nil
  self.DefaultSkillIcon = nil
end

function M:Init(Owner)
  self.PageOwner = Owner
  local Material = self.Icon_CharSkill:GetDynamicMaterial()
  if IsValid(Material) and not self.DefaultSkillIcon then
    self.DefaultSkillIcon = Material:K2_GetTextureParameterValue("IconTex")
  end
  self.ScrollBox_Attr:ClearChildren()
  self.HB_Item:ClearChildren()
  self.AttrWidgets, self.MaterialWidget = {}, nil
  self.Btn_LevelUp:UnBindEventOnClicked(self, self.OnOperate)
  self.Btn_LevelUp:BindEventOnClicked(self, self.OnOperate)
  self.Btn_LevelUp:BindForbidStateExecuteEvent(self, self.OnOperate)
  self:Refresh(nil, nil, nil, nil)
end

function M:Refresh(Info, Resources, Request, Config)
  local bReady = Info and Info.bReady == true
  self.NodeId, self.Operation = bReady and Info.NodeId or nil, bReady and Info.Rule and Info.Rule.Operation or nil
  local Style = bReady and Info.Config.UI or {}
  UI.SetText(self.Text_SkillName, UI.Text(Style.NameKey, Style.Name))
  local TypeKey = Style.TypeNameKey or not Style.TypeName and bReady and NodeTypeTextKeys[Info.Config.Kind]
  UI.SetText(self.Text_NodeType, UI.Text(TypeKey, Style.TypeName))
  UI.Show(self.HB_Title, bReady)
  local Icon = Style.Icon
  if type(Icon) == "string" then
    Icon = "" ~= Icon and LoadObject(Icon) or nil
  end
  Icon = Icon or self.DefaultSkillIcon
  local Material = self.Icon_CharSkill:GetDynamicMaterial()
  if bReady and IsValid(Material) and IsValid(Icon) then
    Material:SetTextureParameterValue("IconTex", Icon)
  end
  UI.Show(self.Icon_CharSkill, bReady and IsValid(Material) and IsValid(Icon))
  local bLevel = bReady and Info.Config.Kind == Common.NodeKind.Advanced
  UI.Show(self.Panel_Level, bLevel)
  UI.SetText(self.Text_Level, bLevel and Info.Level or nil)
  UI.SetText(self.Text_Level_Max, bLevel and Info.MaxLevel or nil)
  self:RefreshAttributes(bReady and Info.Bonuses and Info.Bonuses.Rows or {})
  local Check = bReady and Info.Check
  local State = UI.DetailState(Info, Request)
  self.bCanOperate, self.bShowButton = State.bCanOperate, State.bShowButton
  local Resource = State.bShowMaterials and Check and Resources and Resources.ByType[Check.MaterialType]
  self:RefreshMaterial(Resource, Check and Check.CostCount)
  self.Btn_LevelUp:ForbidBtn(not State.bCanOperate)
  self.Btn_LevelUp:SetText(self.Operation and GText(self.Operation == Common.Operation.Activate and "UI_UNLOCK" or "UI_FUNC_LEVELUP") or "")
  self.Hint_Skill:SetStyle(State.bLocked and 2 or 1)
  self.Hint_Skill:SetText(UI.ReasonText(Config, State.Reason))
  self.WidgetSwitcher_Btn:SetActiveWidget(State.bShowButton and self.Btn_LevelUp or self.Hint_Skill)
  self:RefreshInputHints()
  UI.Show(self.Panel_LevelUp, bReady, true)
  UI.Show(self.Panel_Detail, bReady, true)
end

function M:RefreshAttributes(Rows)
  for Index, Row in ipairs(Rows) do
    local Widget = self.AttrWidgets[Index]
    if not IsValid(Widget) then
      Widget = UI.Create(self, UI.Assets.SkillAttr)
      if not IsValid(Widget) then
        return
      end
      self.ScrollBox_Attr:AddChild(Widget)
      self.AttrWidgets[Index] = Widget
    end
    Widget:Init(Row)
    UI.Show(Widget, true, true)
  end
  for Index = #Rows + 1, #self.AttrWidgets do
    self.AttrWidgets[Index]:Init(nil)
    UI.Show(self.AttrWidgets[Index], false)
  end
end

function M:RefreshMaterial(Resource, Cost)
  local Item = Resource and Resource.Config
  local bVisible = Resource and Resource.bReady and Item and Item.Id and Item.ItemType and nil ~= Cost
  UI.Show(self.HB_Item, bVisible, true)
  UI.Show(self.HB_Consume, bVisible)
  UI.Show(self.Key_Consume, false)
  UI.SetText(self.Text_Consume, bVisible and GText("UI_SeasonTalent_NodeUpdateResource") or nil)
  if not bVisible then
    if IsValid(self.PageOwner) and self.PageOwner.InputRegion == "Materials" then
      self.PageOwner:LeaveMaterials()
    end
    self.HB_Item:ClearChildren()
    self.MaterialWidget = nil
    return
  end
  if not IsValid(self.MaterialWidget) then
    self.MaterialWidget = UIManager(self):_CreateWidgetNew("ComItemUniversalM")
    if not IsValid(self.MaterialWidget) then
      return
    end
    self.HB_Item:AddChild(self.MaterialWidget)
  end
  if self.MaterialId == Item.Id and self.MaterialType == Item.ItemType and self.MaterialWidget.Content then
    local Content = self.MaterialWidget.Content
    if Content.Count ~= Resource.Count or Content.NeedCount ~= Cost then
      Content.Count, Content.NeedCount = Resource.Count, Cost
      self.MaterialWidget.Count, self.MaterialWidget.NeedCount = Resource.Count, Cost
      self.MaterialWidget:SetCount(Resource.Count, Cost)
    end
  else
    self.MaterialId, self.MaterialType = Item.Id, Item.ItemType
    self.MaterialWidget:Init({
      Owner = self,
      Id = Item.Id,
      ItemType = Item.ItemType,
      Icon = Item.Icon,
      Rarity = Item.Rarity,
      Count = Resource.Count,
      NeedCount = Cost,
      IsShowDetails = true,
      MenuPlacement = EMenuPlacement.MenuPlacement_MenuLeft,
      OnMenuOpenChangedEvents = {
        Obj = self,
        Callback = self.OnMaterialMenuChanged
      }
    })
  end
  self.MaterialWidget.bIsFocusable = true
  self.MaterialWidget:SetIsDealWithVirtualAccept(true)
  for _, Direction in ipairs({
    EUINavigation.Up,
    EUINavigation.Down,
    EUINavigation.Left,
    EUINavigation.Right
  }) do
    self.MaterialWidget:SetNavigationRuleBase(Direction, EUINavigationRule.Stop)
  end
end

function M:RefreshInputHints()
  local Page = self.PageOwner
  local bGamepad = IsValid(Page) and Page.bGamepad and Page.bDetailOpen
  local bBrowsing = bGamepad and Page.InputRegion ~= "Materials" and not Page.bMaterialTipsOpen and not Page.bExperienceTipsOpen
  if self.Btn_LevelUp.SetDefaultGamePadImg then
    self.Btn_LevelUp:SetDefaultGamePadImg("Y")
  end
  if self.Btn_LevelUp.SetGamepadIconVisibility then
    self.Btn_LevelUp:SetGamepadIconVisibility(bBrowsing and self.bCanOperate)
  end
  UI.Show(self.Key_Consume, bBrowsing and IsValid(self.MaterialWidget))
  if IsValid(self.Key_Consume) and self.Key_Consume.CreateCommonKey then
    self.Key_Consume:CreateCommonKey({
      KeyInfoList = {
        {Type = "Img", ImgShortPath = "LS"}
      }
    })
  end
end

function M:OnMaterialMenuChanged(bOpen)
  if IsValid(self.PageOwner) then
    self.PageOwner.bMaterialTipsOpen = bOpen
    self.PageOwner:RefreshInputHints()
  end
end

function M:OnOperate()
  if IsValid(self.PageOwner) then
    self.PageOwner:OnOperateSelected()
  end
end

function M:Destruct()
  if IsValid(self.Btn_LevelUp) then
    self.Btn_LevelUp:UnBindEventOnClicked(self, self.OnOperate)
  end
  self.PageOwner, self.NodeId, self.Operation, self.MaterialWidget = nil, nil, nil, nil
  self.AttrWidgets = {}
end

return M
