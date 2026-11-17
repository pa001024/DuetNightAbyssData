local UI = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelUI")
local Layout = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelLayout")
local Common = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelCommon")
local M = {}

function M:InitInput()
  self.InputSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self:GetOwningPlayer())
  if IsValid(self.InputSubsystem) then
    self.InputSubsystem.OnInputMethodChanged:Add(self, self.OnInputDeviceChanged)
    self:OnInputDeviceChanged(self.InputSubsystem:GetCurrentInputType())
  end
end

function M:UnbindInput()
  if IsValid(self.InputSubsystem) then
    self.InputSubsystem.OnInputMethodChanged:Remove(self, self.OnInputDeviceChanged)
  end
  self.InputSubsystem = nil
end

function M:GetDefaultNodeId()
  local Tree = self.TreeWidget
  if not (IsValid(Tree) and Tree.Info) or not self.Model then
    return nil
  end
  return Layout.FindDefault(Tree.Info.Nodes, self.Model)
end

function M:FocusNode(NodeId, bScroll)
  local Tree = self.TreeWidget
  if not (not self.bClosing and not self.bExperienceTipsOpen and IsValid(Tree)) or not Tree.Nodes[NodeId] then
    return false
  end
  self:CancelAutoCenter()
  local bChanged = self.SelectedNodeId ~= NodeId
  self.SelectedNodeId, self.InputRegion = NodeId, "Tree"
  Tree:SetSelected(NodeId)
  self:RefreshDetail()
  if self.bDetailOpen and bChanged then
    self:PlayDetailChange()
  end
  if self.bGamepad then
    Tree.Nodes[NodeId]:SetFocus()
  end
  if false ~= bScroll then
    self.EMScrollBox_84:ScrollWidgetIntoView(Tree.Nodes[NodeId], true)
  end
  self:RefreshInputHints()
  return true
end

function M:OnInputDeviceChanged(Device)
  local bWasGamepad = self.bGamepad
  self.bGamepad = Device == ECommonInputType.Gamepad
  self.LeftAxisX, self.LeftAxisY, self.NextNavigationAt = 0, 0, 0
  if not self.bClosing and not UIManager(self):GetUIObj("CommonDialog") and not self.bMaterialTipsOpen and not self.bExperienceTipsOpen then
    if self.bGamepad and not bWasGamepad then
      local Id = IsValid(self.TreeWidget) and self.TreeWidget.Nodes[self.LastHoveredNodeId] and self.LastHoveredNodeId or self:GetDefaultNodeId()
      if Id then
        self:FocusNode(Id)
      else
        self:SetFocus()
      end
    elseif not self.bGamepad and self.InputRegion == "Materials" then
      self:LeaveMaterials()
    end
  end
  self:RefreshInputHints()
end

function M:SelectAdjacentStage(Direction)
  if self.bDetailOpen or not self.Model then
    return false
  end
  local Items = self.Model:GetStageList().Items
  for Index, Stage in ipairs(Items) do
    if Stage.StageId == self.ViewedStageId then
      local Next = Items[Index + Direction]
      if Next and Next.bCanEnter == true then
        self:OnPhaseClicked(Next.StageId)
        return true
      end
      return false
    end
  end
  return false
end

function M:EnterMaterials()
  if not self.bDetailOpen or not IsValid(self.UpGrade.MaterialWidget) then
    return false
  end
  self.LeftAxisX, self.LeftAxisY, self.NextNavigationAt = 0, 0, 0
  self.InputRegion = "Materials"
  self.UpGrade.MaterialWidget:SetFocus()
  self:RefreshInputHints()
  return true
end

function M:LeaveMaterials()
  self.InputRegion, self.bMaterialTipsOpen = "Tree", false
  self.LeftAxisX, self.LeftAxisY, self.NextNavigationAt = 0, 0, 0
  if self.bGamepad and self.SelectedNodeId then
    self:FocusNode(self.SelectedNodeId, false)
  end
  self:RefreshInputHints()
end

function M:HandleTreeKey(Action)
  if self.bClosing then
    return true
  end
  if self.bExperienceTipsOpen then
    if "Back" == Action and IsValid(self.Level) then
      self.Level:CloseExperienceTips()
    end
    return true
  end
  if "Back" == Action then
    if self.InputRegion == "Materials" then
      self:LeaveMaterials()
    elseif self.bDetailOpen then
      self:CloseDetail()
    else
      self:Close()
    end
    return true
  end
  if self.InputRegion == "Materials" then
    if "Detail" == Action and IsValid(self.UpGrade.MaterialWidget) then
      self.UpGrade.MaterialWidget:OpenItemMenu()
    end
    return true
  end
  if "PreviousStage" == Action or "NextStage" == Action then
    self:SelectAdjacentStage("PreviousStage" == Action and -1 or 1)
    return true
  elseif "Overview" == Action then
    self:OpenBonusOverview()
    return true
  elseif "Experience" == Action then
    self:OpenExperienceSources()
    return true
  elseif "Materials" == Action then
    self:EnterMaterials()
    return true
  elseif "Detail" == Action then
    local Id = self.SelectedNodeId or self:GetDefaultNodeId()
    if Id then
      self:OnNodeClicked(Id)
    end
    return true
  elseif "Operate" == Action then
    if self.bDetailOpen and self.UpGrade.bCanOperate then
      self:OnOperateSelected()
    end
    return true
  end
  local Directions = {
    Left = {-1, 0},
    Right = {1, 0},
    Up = {0, -1},
    Down = {0, 1}
  }
  local Direction = Directions[Action]
  if not (Direction and IsValid(self.TreeWidget)) or not self.TreeWidget.Info then
    return false
  end
  if not self.SelectedNodeId then
    local Id = self:GetDefaultNodeId()
    if Id then
      self:FocusNode(Id)
    end
  else
    self.TreeWidget:Navigate(Direction[1], Direction[2])
  end
  return true
end

function M:OnSpaceKeyDown()
  if not (not self.bClosing and not self.bGamepad and self.bDetailOpen) or self.InputRegion == "Materials" or self.bMaterialTipsOpen or self.bExperienceTipsOpen or UIManager(self):GetUIObj("CommonDialog") then
    return
  end
  if IsValid(self.UpGrade) and self.UpGrade.bShowButton and self.UpGrade.Operation then
    self:OnOperateSelected()
  end
end

function M:HandleSeasonPreviewKeyDown(MyGeometry, InKeyEvent)
  if UIManager(self):GetUIObj("CommonDialog") or self.bMaterialTipsOpen or self.bExperienceTipsOpen then
    return UE4.UWidgetBlueprintLibrary.UnHandled()
  end
  local Key = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(InKeyEvent))
  if "SpaceBar" == Key and not self.bGamepad and self.bDetailOpen and self.InputRegion ~= "Materials" then
    self:OnSpaceKeyDown()
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  local K = UIConst.GamePadKey
  local Mapping = {
    [K.FaceButtonBottom] = "Detail",
    [K.FaceButtonRight] = "Back",
    [K.FaceButtonTop] = "Operate",
    [K.DPadUp] = "PreviousStage",
    [K.DPadDown] = "NextStage",
    [K.LeftThumb] = "Materials",
    [K.SpecialLeft] = "Experience",
    [K.SpecialRight] = "Overview"
  }
  if Key == K.LeftStickUp or Key == K.LeftStickDown or Key == K.LeftStickLeft or Key == K.LeftStickRight then
    if self.InputRegion == "Materials" then
      return UE4.UWidgetBlueprintLibrary.UnHandled()
    end
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  if (Key == K.DPadLeft or Key == K.DPadRight) and self.InputRegion ~= "Materials" then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  local Custom = self.UIConfig and self.UIConfig.InputMap
  local Action = ("Escape" == Key or "Android_Back" == Key) and "Back" or Mapping[Key] or Custom and Custom[Key]
  if self.InputRegion == "Materials" and (Key == K.DPadLeft or Key == K.DPadRight) then
    return UE4.UWidgetBlueprintLibrary.UnHandled()
  end
  if Action and self:HandleTreeKey(Action) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return UE4.UWidgetBlueprintLibrary.UnHandled()
end

function M:HandleSeasonAnalogValueChanged(MyGeometry, Event)
  if not (not self.bClosing and self.bGamepad) or self.bMaterialTipsOpen or self.bExperienceTipsOpen or UIManager(self):GetUIObj("CommonDialog") then
    return UE4.UWidgetBlueprintLibrary.UnHandled()
  end
  local Key = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(Event))
  local Value = UE4.UKismetInputLibrary.GetAnalogValue(Event)
  local K = UIConst.GamePadKey
  if Key == K.RightAnalogX and self.InputRegion ~= "Materials" then
    local Scroll = self.EMScrollBox_84
    if IsValid(Scroll) and math.abs(Value) > 0.1 then
      self:CancelAutoCenter()
      local Limit = math.max(0, Scroll:GetScrollOffsetOfEnd())
      Scroll:SetScrollOffset(math.max(0, math.min(Limit, Scroll:GetScrollOffset() + Value * 10)))
    end
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  if Key == K.RightAnalogY and self.bDetailOpen and self.InputRegion ~= "Materials" then
    local Scroll = self.UpGrade.ScrollBox_Attr
    Scroll:SetScrollOffset(math.max(0, Scroll:GetScrollOffset() - Value * 10))
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  if Key ~= K.LeftAnalogX and Key ~= K.LeftAnalogY then
    return UE4.UWidgetBlueprintLibrary.UnHandled()
  end
  if self.InputRegion == "Materials" then
    return UE4.UWidgetBlueprintLibrary.UnHandled()
  end
  if Key == K.LeftAnalogX then
    self.LeftAxisX = Value
  else
    self.LeftAxisY = -Value
  end
  local X, Y = self.LeftAxisX or 0, self.LeftAxisY or 0
  if math.max(math.abs(X), math.abs(Y)) < 0.5 then
    self.NextNavigationAt = 0
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  local Now = UE4.UGameplayStatics.GetRealTimeSeconds(self)
  if Now >= (self.NextNavigationAt or 0) then
    self.NextNavigationAt = Now + 0.18
    local Action = math.abs(X) >= math.abs(Y) and (X > 0 and "Right" or "Left") or Y > 0 and "Down" or "Up"
    self:HandleTreeKey(Action)
  end
  return UE4.UWidgetBlueprintLibrary.Handled()
end

function M:RefreshInputHints()
  if not IsValid(self.Tab) then
    return
  end
  local Keys = {}
  
  local function Add(Key, Desc, Callback)
    local Info = {
      {
        Type = self.bGamepad and "Img" or "Text",
        ImgShortPath = Key,
        Text = Key,
        ClickCallback = Callback or ("B" == Key or "Esc" == Key) and self.OnClickClose or nil,
        Owner = self
      }
    }
    Keys[#Keys + 1] = {
      KeyInfoList = not self.bGamepad and Info or nil,
      GamePadInfoList = self.bGamepad and Info or nil,
      Desc = GText(Desc)
    }
  end
  
  if not self.bMaterialTipsOpen and not self.bExperienceTipsOpen then
    if self.bGamepad then
      if self.InputRegion == "Materials" or not self.bDetailOpen then
        Add("A", "UI_Controller_CheckDetails")
      end
      if self.InputRegion ~= "Materials" then
        Add("View", "UI_Toast_Experience_Title")
        Add("Menu", "UI_Entry")
      end
    elseif self.bDetailOpen and self.InputRegion ~= "Materials" and IsValid(self.UpGrade) and self.UpGrade.bShowButton then
      local Operation = self.UpGrade.Operation
      if Operation == Common.Operation.Activate then
        Add("Space", "UI_UNLOCK", self.OnSpaceKeyDown)
      elseif Operation == Common.Operation.Upgrade then
        Add("Space", "UI_FUNC_LEVELUP", self.OnSpaceKeyDown)
      end
    end
    Add(self.bGamepad and "B" or "Esc", "UI_BACK")
  end
  if self.Tab.UpdateBottomKeyInfo then
    self.Tab:UpdateBottomKeyInfo(Keys)
  end
  if IsValid(self.UpGrade) then
    self.UpGrade:RefreshInputHints()
  end
end

function M:GetSeasonFocusTarget()
  if self.bExperienceTipsOpen and IsValid(self.Level) then
    local Anchor = self.Level.ItemDetails_MenuAnchor
    if IsValid(Anchor) and IsValid(Anchor.CommonItemDetails) then
      return Anchor.CommonItemDetails
    end
  end
  if self.InputRegion == "Materials" and IsValid(self.UpGrade.MaterialWidget) then
    return self.UpGrade.MaterialWidget
  end
  return IsValid(self.TreeWidget) and self.TreeWidget.Nodes[self.SelectedNodeId] or self
end

function M:HandleSeasonMouseButtonDown(MyGeometry, MouseEvent)
  if not (not self.bClosing and self.bDetailOpen) or self.bMaterialTipsOpen or self.bExperienceTipsOpen or UIManager(self):GetUIObj("CommonDialog") then
    return UE4.UWidgetBlueprintLibrary.UnHandled()
  end
  if UE4.UKismetInputLibrary.PointerEvent_GetEffectingButton(MouseEvent) ~= UE4.EKeys.LeftMouseButton then
    return UE4.UWidgetBlueprintLibrary.UnHandled()
  end
  local Position = UE4.UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(MouseEvent)
  for _, Panel in ipairs({
    self.UpGrade.Panel_Detail,
    self.UpGrade.Panel_LevelUp
  }) do
    if IsValid(Panel) and UE4.USlateBlueprintLibrary.IsUnderLocation(Panel:GetCachedGeometry(), Position) then
      return UE4.UWidgetBlueprintLibrary.UnHandled()
    end
  end
  self:CloseDetail()
  return UE4.UWidgetBlueprintLibrary.Handled()
end

return M
