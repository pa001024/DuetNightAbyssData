require("UnLua")
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C"
})

function M:Construct()
  self.GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(UGameplayStatics.GetPlayerController(self, 0))
  self.GameInputModeSubsystem.OnInputMethodChanged:Add(self, self.OnUpdateUIStyleByInputTypeChange)
  if self.Btn_Go then
    self.Btn_Go:SetDefaultGamePadImg(UIConst.GamePadImgKey.FaceButtonBottom)
    self.Btn_CancelGo:SetDefaultGamePadImg(UIConst.GamePadImgKey.FaceButtonTop)
    self:UpdateButtonGamepadHints(self.GameInputModeSubsystem:GetCurrentInputType())
  end
end

function M:Destruct()
  self.GameInputModeSubsystem.OnInputMethodChanged:Remove(self, self.OnUpdateUIStyleByInputTypeChange)
end

function M:InitialTempleAndPartyInfo(Temples, TelepointIcon, RegionIcon)
  if #Temples >= 4 then
    error("WBP_Map_Convey中要加载的神庙/派对数量超过预设蓝图数")
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    error("Avatar is nil")
  end
  for i = 1, #Temples do
    self["WBP_LevelMap_TempleConveyItem_" .. i]:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    
    local function Callback()
      self.WildMap:ClosePanel()
    end
    
    local TempleInfo = {
      Name = "",
      PassInfo = "",
      TempleId = Temples[i],
      Star = 0,
      ConditionId = 0,
      CloseFunc = Callback
    }
    local DungeonInfo = DataMgr.Dungeon[Temples[i]]
    if not DungeonInfo then
      self.Group_Temple:SetVisibility(ESlateVisibility.Collapsed)
      error("Region表中配置了不存在的神庙ID，错误的神庙ID：" .. Temples[i])
    end
    local Conditions = DungeonInfo.Condition
    local CompleteCondition = true
    if Conditions and #Conditions > 0 then
      CompleteCondition = ConditionUtils.CheckCondition(Avatar, Conditions[1])
      TempleInfo.ConditionId = Conditions[1]
    end
    local Name = GText(DungeonInfo.DungeonName)
    TempleInfo.Name = Name
    TempleInfo.IsStarLevel = false
    local Temple = DataMgr.Temple[Temples[i]] or DataMgr.Party[Temples[i]]
    if #Temple.RewardId > 1 then
      TempleInfo.IsStarLevel = true
    end
    if not Temple.RewardId then
      TempleInfo.PassInfo = "NoConfigReward"
    elseif not Avatar.Dungeons[Temples[i]] then
      TempleInfo.PassInfo = self:CheckStatus(i, Temples)
    elseif not Avatar.Dungeons[Temples[i]].IsPass then
      TempleInfo.PassInfo = "NoPass"
    elseif 1 == #Temple.RewardId then
      TempleInfo.PassInfo = "PassNoStar"
    else
      TempleInfo.PassInfo = "PassStar"
      TempleInfo.Star = Avatar.Dungeons[Temples[i]].MaxStar
    end
    if Avatar.InSpecialQuest and TempleInfo.PassInfo ~= "Lock" then
      TempleInfo.PassInfo = "InSpecialQuest"
    end
    if not CompleteCondition and TempleInfo.PassInfo ~= "Lock" then
      TempleInfo.PassInfo = "NoCompleteCondition"
    end
    self["WBP_LevelMap_TempleConveyItem_" .. i]:ShowTempleInfo(TempleInfo)
    self["WBP_LevelMap_TempleConveyItem_" .. i]:SetNavigationRuleBase(EUINavigation.Down, i == #Temples and EUINavigationRule.Stop or EUINavigationRule.Escape)
  end
  for i = #Temples + 1, 3 do
    self["WBP_LevelMap_TempleConveyItem_" .. i]:SetVisibility(ESlateVisibility.Collapsed)
  end
  self.Img_GuidePoint_Icon:SetBrushResourceObject(TelepointIcon)
  if RegionIcon then
    local Icon = LoadObject(RegionIcon)
    if Icon then
      self.Icon_Camp:SetBrushFromTexture(Icon)
    end
  end
  if #Temples > 0 then
    self.WildMap.ModeComp:InsertBackGamePadKeyAtFirst({
      KeyInfoList = {
        {Type = "Img", ImgShortPath = "RS"}
      },
      Desc = GText("UI_RegionMap_SeeTemple")
    })
    self.WildMap.ModeComp:UpdateWildMapKeys()
  end
end

function M:InitWildMap(WildMap)
  self.WildMap = WildMap
end

function M:CheckStatus(i, Temples)
  local PassInfo
  if 1 == i then
    PassInfo = "NoEnterInfo"
  else
    local Avatar = GWorld:GetAvatar()
    if not Avatar.Dungeons[Temples[i - 1]] then
      PassInfo = "Lock"
    elseif not Avatar.Dungeons[Temples[i - 1]].IsPass then
      PassInfo = "Lock"
    else
      PassInfo = "NoEnterInfo"
    end
  end
  return PassInfo
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if InKeyName == UIConst.GamePadKey.FaceButtonBottom then
    if 0 == self.Switch_Button:GetActiveWidgetIndex() then
      self.Btn_Go:OnBtnClicked()
      return UWidgetBlueprintLibrary.Handled()
    end
    local ActiveWidget = self.Switch_Button:GetActiveWidget()
    if ActiveWidget.Btn_Click then
      ActiveWidget.Btn_Click.OnClicked:Broadcast()
    else
      ActiveWidget:OnBtnClicked()
    end
    return UWidgetBlueprintLibrary.Handled()
  elseif InKeyName == UIConst.GamePadKey.FaceButtonTop and 0 == self.Switch_Button:GetActiveWidgetIndex() and self.WildMap.bRecurringTaskConveyMode then
    self.Btn_CancelGo:OnBtnClicked()
    return UWidgetBlueprintLibrary.Handled()
  elseif "Escape" == InKeyName or InKeyName == UIConst.GamePadKey.FaceButtonRight then
    if self.Focused then
      self:RemoveKey()
      self.WildMap:ClosePanel()
    else
      self.Group_Temple:SetVisibility(ESlateVisibility.HitTestInvisible)
      self:SetFocus()
    end
  elseif InKeyName == UIConst.GamePadKey.RightThumb and (self.Group_Temple:GetVisibility() == ESlateVisibility.SelfHitTestInvisible or self.Group_Temple:GetVisibility() == ESlateVisibility.HitTestInvisible) then
    self.Group_Temple:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.WBP_LevelMap_TempleConveyItem_1:SetFocus()
    self.Focused = false
  end
  return UWidgetBlueprintLibrary.Handled()
end

function M:OnFocusReceived(MyGeometry, InFocusEvent)
  self.Focused = true
  return UWidgetBlueprintLibrary.Handled()
end

function M:RemoveKey()
  self.WildMap.ModeComp:RemoveFirstBackGamePadKeyIfRS()
  self.WildMap.ModeComp:UpdateWildMapKeys()
end

function M:ResetPanel()
  self.Group_Temple:SetVisibility(ESlateVisibility.Collapsed)
  self:RemoveKey()
end

function M:OnUpdateUIStyleByInputTypeChange(CurInputDevice, CurGamepadName)
  self:UpdateButtonGamepadHints(CurInputDevice)
  if self.Group_Temple:GetVisibility() == ESlateVisibility.Collapsed then
    return
  end
  self.Group_Temple:SetVisibility(CurInputDevice == ECommonInputType.Gamepad and ESlateVisibility.HitTestInvisible or ESlateVisibility.SelfHitTestInvisible)
  self:SetFocus()
end

function M:UpdateButtonGamepadHints(CurInputDevice)
  local bIsGamepad = CurInputDevice == ECommonInputType.Gamepad
  self.Btn_Go:SetGamepadIconVisibility(bIsGamepad and self.Btn_Go:IsVisible())
  self.Btn_CancelGo:SetGamepadIconVisibility(bIsGamepad and self.Btn_CancelGo:IsVisible())
end

return M
