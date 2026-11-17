require("UnLua")
local UI = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelUI")
local CommonConst = require("CommonConst")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local ExperienceResourceId = 7000000

function M:Initialize(Initializer)
  self.PageOwner = nil
end

function M:Init(Owner)
  self.PageOwner = Owner
  self.Btn_Qa:UnBindEventOnClicked(self, self.OnSourceClicked)
  self.Btn_Qa:BindEventOnClicked(self, self.OnSourceClicked)
  local Anchor = self.ItemDetails_MenuAnchor
  if IsValid(Anchor) and IsValid(Anchor.ItemDetailsMenuAnchor) then
    Anchor:InitializeSetUp(nil, nil, false)
    Anchor:SetLastFocusWidget(nil)
    Anchor.ItemDetailsMenuAnchor.OnMenuOpenChanged:Remove(self, self.OnExperienceMenuChanged)
    Anchor.ItemDetailsMenuAnchor.OnMenuOpenChanged:Add(self, self.OnExperienceMenuChanged)
  end
end

function M:Refresh(Info, Style, Parameter)
  local bReady = Info and Info.bReady == true
  local bStageCapped = bReady and Info.Level == CommonConst.DNASeasonTopLevelMax
  UI.Show(self, bReady, true)
  if IsValid(self.Item_Exp) then
    local Resource = DataMgr and DataMgr.Resource and DataMgr.Resource[ExperienceResourceId]
    local IconPath = Resource and Resource.Icon
    local Icon = type(IconPath) == "string" and "" ~= IconPath and LoadObject(IconPath) or nil
    if Icon and self.Item_Exp.Icon ~= Icon then
      self.Item_Exp.Icon = Icon
      self.Item_Exp:SetIcon()
    end
    UI.Show(self.Item_Exp, nil ~= Icon)
  end
  UI.SetText(self.Text_Level, bReady and Info.Level or nil)
  UI.SetText(self.Text_Now, bReady and (bStageCapped and "--" or Info.Exp) or nil)
  UI.SetText(self.Text_Total, bReady and (bStageCapped and "--" or Info.MaxExp) or nil)
  UI.SetText(self.Text_Phase, Style and UI.Text(Style.NameKey, Style.Name))
  local Index = Style and Style.Index or Info and Info.StageId
  local bStyle = 1 == Index or 2 == Index or 3 == Index
  if bStyle then
    self.Progress_Exp:SetBrush(self["Progress_" .. Index])
    self.Text_Level:SetFont(self["Font_Level_" .. Index])
    self.Text_Phase:SetFont(self["Font_Phase_" .. Index])
  end
  local bProgress = bReady and bStyle and type(Parameter) == "string" and "" ~= Parameter and type(Info.MaxExp) == "number" and Info.MaxExp > 0 and not bStageCapped
  UI.Show(self.Progress_Exp, bProgress)
  if bProgress then
    local Material = self.Progress_Exp:GetDynamicMaterial()
    if Material then
      Material:SetScalarParameterValue(Parameter, math.max(0, math.min(1, Info.Exp / Info.MaxExp)))
    end
  end
end

function M:OnSourceClicked()
  if IsValid(self.PageOwner) then
    self.PageOwner:OpenExperienceSources()
  end
end

function M:OpenExperienceTips()
  local Anchor = self.ItemDetails_MenuAnchor
  if not IsValid(Anchor) or not IsValid(Anchor.ItemDetailsMenuAnchor) then
    DebugPrint("DNASeasonTopLevel: Level.ItemDetails_MenuAnchor is missing")
    return false
  end
  if not DataMgr.Resource or not DataMgr.Resource[ExperienceResourceId] then
    DebugPrint("DNASeasonTopLevel: Resource 7000000 is missing")
    return false
  end
  if Anchor.ItemDetailsMenuAnchor:IsOpen() then
    return true
  end
  local Page = self.PageOwner
  Anchor:OpenItemDetailsWidget(false, {
    ItemType = "Resource",
    ItemId = ExperienceResourceId,
    UIName = IsValid(Page) and (Page.ConfigName or Page.WidgetName) or "DNASeasonTopLevel",
    ItemDetailKeyDownEvent = {
      Obj = self,
      Callback = self.OnExperienceTipsKeyDown
    }
  })
  return Anchor.ItemDetailsMenuAnchor:IsOpen()
end

function M:CloseExperienceTips()
  local Anchor = self.ItemDetails_MenuAnchor
  if IsValid(Anchor) and IsValid(Anchor.ItemDetailsMenuAnchor) then
    Anchor:SetLastFocusWidget(nil)
    Anchor:CloseItemDetailsWidget(true)
  end
end

function M:OnExperienceMenuChanged(bOpen)
  if IsValid(self.PageOwner) then
    self.PageOwner:OnExperienceMenuChanged(bOpen)
  end
end

function M:OnExperienceTipsKeyDown(MyGeometry, InKeyEvent)
  local Key = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(InKeyEvent))
  if "Escape" == Key or "Android_Back" == Key then
    self:CloseExperienceTips()
    return UE4.UWidgetBlueprintLibrary.Handled(), true
  end
  return UE4.UWidgetBlueprintLibrary.UnHandled(), false
end

function M:Destruct()
  self.PageOwner = nil
  self:CloseExperienceTips()
  local Anchor = self.ItemDetails_MenuAnchor
  if IsValid(Anchor) and IsValid(Anchor.ItemDetailsMenuAnchor) then
    Anchor.ItemDetailsMenuAnchor.OnMenuOpenChanged:Remove(self, self.OnExperienceMenuChanged)
  end
  if IsValid(self.Btn_Qa) then
    self.Btn_Qa:UnBindEventOnClicked(self, self.OnSourceClicked)
  end
end

return M
