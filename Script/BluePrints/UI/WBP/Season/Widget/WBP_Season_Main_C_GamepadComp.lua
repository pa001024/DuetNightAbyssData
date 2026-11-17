local Component = {}

function Component:InitLeftEntranceCursor()
  self:BindLeftEntranceFocusMemory()
end

local function BindRememberNavigation(Owner, Button, Direction, Target)
  Button:SetNavigationRuleCustom(Direction, {
    Owner,
    function(Page)
      if not IsValid(Page) or not IsValid(Target) then
        return nil
      end
      Page.LastGamepadFocusButton = Target
      return Target
    end
  })
end

local function StopAllNavigation(Button)
  Button:SetNavigationRuleBase(UE4.EUINavigation.Left, UE4.EUINavigationRule.Stop)
  Button:SetNavigationRuleBase(UE4.EUINavigation.Right, UE4.EUINavigationRule.Stop)
  Button:SetNavigationRuleBase(UE4.EUINavigation.Up, UE4.EUINavigationRule.Stop)
  Button:SetNavigationRuleBase(UE4.EUINavigation.Down, UE4.EUINavigationRule.Stop)
end

function Component:LimitRightEntranceNavigation()
  local Entrances = {
    self.Entrance_Quest,
    self.Entrance_Talent,
    self.Entrance_Bag
  }
  local Index = 1
  while Entrances[Index] do
    local Entrance = Entrances[Index]
    if IsValid(Entrance) and IsValid(Entrance.Btn_Click) then
      StopAllNavigation(Entrance.Btn_Click)
    end
    Index = Index + 1
  end
end

function Component:InitRightEntranceKeys()
  self:SetEntranceGamepadKey(self.Entrance_Quest, UIConst.GamePadImgKey.FaceButtonTop)
  self:SetEntranceGamepadKey(self.Entrance_Talent, UIConst.GamePadImgKey.DPadRight)
  self:SetEntranceGamepadKey(self.Entrance_Bag, UIConst.GamePadImgKey.SpecialLeft)
  self:SetRightEntranceKeysVisible(UIUtils.IsGamepadInput())
end

function Component:SetEntranceGamepadKey(Entrance, ImgKey)
  if not IsValid(Entrance) or not IsValid(Entrance.Controller) then
    return
  end
  if Entrance.Controller.CreateGamepadKey then
    Entrance.Controller:CreateGamepadKey(ImgKey)
  elseif Entrance.Controller.CreateCommonKey then
    Entrance.Controller:CreateCommonKey({
      KeyInfoList = {
        {Type = "Img", ImgShortPath = ImgKey}
      }
    })
  end
  Entrance.Controller:SetVisibility(UIConst.VisibilityOp.Collapsed)
end

function Component:SetRightEntranceKeysVisible(bVisible)
  local Visibility = UIConst.VisibilityOp.Collapsed
  if bVisible then
    Visibility = UIConst.VisibilityOp.SelfHitTestInvisible
  end
  local Entrances = {
    self.Entrance_Quest,
    self.Entrance_Talent,
    self.Entrance_Bag
  }
  local Index = 1
  while Entrances[Index] do
    local Entrance = Entrances[Index]
    if IsValid(Entrance) and IsValid(Entrance.Controller) then
      Entrance.Controller:SetVisibility(Visibility)
    end
    Index = Index + 1
  end
end

function Component:OnUpdateSubUIViewStyle(IsUseGamePad, bIsWithButton)
  self:SetRightEntranceKeysVisible(true == IsUseGamePad)
  if IsValid(self.Title) and self.Title.UpdateExplanationStyle then
    self.Title:UpdateExplanationStyle(true == IsUseGamePad)
  end
  if not IsUseGamePad then
    if not UIUtils.IsGamepadInput() then
      self.bGamepadInSeasonPage = false
    end
    return
  end
  if self.bGamepadInSeasonPage then
    self:RestoreGamepadFocusButton()
  end
end

function Component:GetCurFocusWidgetInfo()
  if not self.bGamepadInSeasonPage then
    return nil, nil
  end
  return "SeasonMainView", self:GetGamepadFocusButton()
end

function Component:BindLeftEntranceFocusMemory()
  local Entrances = {
    self.Entrance_Abyss,
    self.Entrance_Depute,
    self.Entrance_Boss
  }
  local Buttons = {}
  local Index = 1
  while Entrances[Index] do
    local Entrance = Entrances[Index]
    if IsValid(Entrance) and IsValid(Entrance.Btn_Click) then
      Buttons[#Buttons + 1] = Entrance.Btn_Click
    end
    Index = Index + 1
  end
  Index = 1
  while Buttons[Index] do
    local Button = Buttons[Index]
    local UpButton = Buttons[Index - 1]
    local DownButton = Buttons[Index + 1]
    if UpButton then
      BindRememberNavigation(self, Button, UE4.EUINavigation.Up, UpButton)
    end
    if DownButton then
      BindRememberNavigation(self, Button, UE4.EUINavigation.Down, DownButton)
    end
    Index = Index + 1
  end
end

function Component:OnSubTabNavigationRight()
  self:EnterSeasonGamepadFocus()
end

function Component:EnterSeasonGamepadFocus()
  if not self.bInSeason or not UIUtils.IsGamepadInput() then
    return
  end
  self.bGamepadInSeasonPage = true
  self:FocusDefaultEntrance()
  if IsValid(self.ParentWidget) and self.ParentWidget.UpdateActivityKeyTips then
    self.ParentWidget:UpdateActivityKeyTips("SeasonMainView", self:GetDefaultEntranceButton())
  end
end

function Component:ReturnGamepadFocusToTab()
  self.bGamepadInSeasonPage = false
  if IsValid(self.ParentWidget) and IsValid(self.ParentWidget.List_Tab) then
    self.ParentWidget.List_Tab:SetFocus()
  end
  if IsValid(self.ParentWidget) and self.ParentWidget.UpdateActivityKeyTips then
    self.ParentWidget:UpdateActivityKeyTips()
  end
end

function Component:FocusDefaultEntrance()
  local Button = self:GetDefaultEntranceButton()
  if not IsValid(Button) then
    return
  end
  self.LastGamepadFocusButton = Button
  Button:SetFocus()
end

function Component:GetGamepadFocusButton()
  if IsValid(self.LastGamepadFocusButton) then
    return self.LastGamepadFocusButton
  end
  return self:GetDefaultEntranceButton()
end

function Component:RestoreGamepadFocusButton()
  local Button = self:GetGamepadFocusButton()
  if not IsValid(Button) then
    return
  end
  self.LastGamepadFocusButton = Button
  Button:SetFocus()
  if IsValid(self.ParentWidget) and self.ParentWidget.UpdateActivityKeyTips then
    self.ParentWidget:UpdateActivityKeyTips("SeasonMainView", Button)
  end
end

function Component:RememberGamepadFocusTarget()
  local Entrance = self:GetFocusedLeftEntrance()
  if IsValid(Entrance) and IsValid(Entrance.Btn_Click) then
    self.LastGamepadFocusButton = Entrance.Btn_Click
  end
end

function Component:ReceiveEnterStateSelf(StackAction)
  if 1 ~= StackAction then
    return
  end
  if not self.bGamepadInSeasonPage or not UIUtils.IsGamepadInput() then
    return
  end
  local Button = self.LastGamepadFocusButton
  if not IsValid(Button) then
    Button = self:GetDefaultEntranceButton()
  end
  if not IsValid(Button) then
    return
  end
  self.LastGamepadFocusButton = Button
  Button:SetFocus()
  if IsValid(self.ParentWidget) and self.ParentWidget.UpdateActivityKeyTips then
    self.ParentWidget:UpdateActivityKeyTips("SeasonMainView", Button)
  end
end

function Component:GetDefaultEntranceButton()
  if not IsValid(self.Entrance_Abyss) or not IsValid(self.Entrance_Abyss.Btn_Click) then
    return nil
  end
  return self.Entrance_Abyss.Btn_Click
end

function Component:GetFocusedLeftEntrance()
  local Entrances = {
    self.Entrance_Abyss,
    self.Entrance_Depute,
    self.Entrance_Boss
  }
  local Index = 1
  while Entrances[Index] do
    local Entrance = Entrances[Index]
    if IsValid(Entrance) and IsValid(Entrance.Btn_Click) and Entrance.Btn_Click:HasAnyUserFocus() then
      return Entrance
    end
    Index = Index + 1
  end
  return nil
end

function Component:OpenEntranceButton(Entrance)
  if not IsValid(Entrance) or not IsValid(Entrance.Btn_Click) then
    return
  end
  Entrance.Btn_Click.OnClicked:Broadcast()
end

function Component:HandlePreviewKeyDownInPage(MyGeometry, InKeyEvent)
  if not self.bGamepadInSeasonPage then
    return false
  end
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if InKeyName ~= UIConst.GamePadKey.DPadRight then
    return false
  end
  self:OpenEntranceButton(self.Entrance_Talent)
  return true
end

function Component:HandleKeyDownInPage(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  if not UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    return false
  end
  return self:OnGamePadButtonDown(UE4.UFormulaFunctionLibrary.Key_GetFName(InKey))
end

function Component:OnGamePadButtonDown(InKeyName)
  if InKeyName == UIConst.GamePadKey.FaceButtonBottom then
    return self:OnGamepadConfirm()
  end
  if not self.bGamepadInSeasonPage then
    return false
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonRight then
    self:ReturnGamepadFocusToTab()
    return true
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonTop then
    self:OpenEntranceButton(self.Entrance_Quest)
    return true
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonLeft then
    local PageConfigData = DataMgr.EventPortal[self.CurActivityId]
    if not PageConfigData or not PageConfigData.EventShop then
      return false
    end
    self:GoToShopClick()
    return true
  end
  if InKeyName == UIConst.GamePadKey.DPadRight then
    self:OpenEntranceButton(self.Entrance_Talent)
    return true
  end
  if InKeyName == UIConst.GamePadKey.SpecialLeft then
    self:OpenEntranceButton(self.Entrance_Bag)
    return true
  end
  if InKeyName == UIConst.GamePadKey.SpecialRight then
    if IsValid(self.Title) and self.Title.OpenEventRuleByGamepad then
      return self.Title:OpenEventRuleByGamepad()
    end
    return false
  end
  return false
end

function Component:OnGamepadConfirm()
  if not self.bInSeason or not UIUtils.IsGamepadInput() then
    return false
  end
  if not self.bGamepadInSeasonPage then
    self:EnterSeasonGamepadFocus()
    return true
  end
  local Entrance = self:GetFocusedLeftEntrance()
  if Entrance then
    self:OpenEntranceButton(Entrance)
    return true
  end
  self:EnterSeasonGamepadFocus()
  return true
end

return Component
