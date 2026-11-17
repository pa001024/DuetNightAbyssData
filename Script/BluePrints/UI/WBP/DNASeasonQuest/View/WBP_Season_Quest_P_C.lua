require("UnLua")
local M = Class("BluePrints.UI.WBP.DNASeasonQuest.View.WBP_Season_Quest_Base_C")
M._components = {
  "BluePrints.UI.WBP.DNASeasonQuest.View.WBP_Season_Quest_P_C_GamepadComp"
}

function M:OnLoaded(...)
  self:InitPhaseKeyWidgets()
  M.Super.OnLoaded(self, ...)
  self:InitListenEvent()
end

function M:InitPhaseKeyWidgets()
  if IsValid(self.Key_L) and self.Key_L.CreateCommonKey then
    self.Key_L:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Text",
          Text = "Q",
          ClickCallback = self.OnClickPhaseKeyLeft,
          Owner = self
        }
      }
    })
  end
  if IsValid(self.Key_R) and self.Key_R.CreateCommonKey then
    self.Key_R:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Text",
          Text = "E",
          ClickCallback = self.OnClickPhaseKeyRight,
          Owner = self
        }
      }
    })
  end
  if IsValid(self.Controller_L) and self.Controller_L.CreateCommonKey then
    self.Controller_L:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.LeftShoulder,
          ClickCallback = self.OnClickPhaseKeyLeft,
          Owner = self
        }
      }
    })
  end
  if IsValid(self.Controller_R) and self.Controller_R.CreateCommonKey then
    self.Controller_R:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.RightShoulder,
          ClickCallback = self.OnClickPhaseKeyRight,
          Owner = self
        }
      }
    })
  end
  if IsValid(self.Controller_Shop) and self.Controller_Shop.CreateCommonKey then
    self.Controller_Shop:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.SpecialRight,
          ClickCallback = self.OnClickShop,
          Owner = self
        }
      }
    })
    self.Controller_Shop:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if IsValid(self.WS_Key_L) then
    self.WS_Key_L:SetActiveWidgetIndex(0)
  end
  if IsValid(self.WS_Key_R) then
    self.WS_Key_R:SetActiveWidgetIndex(0)
  end
end

function M:RefreshPhaseSwitchKeys()
  local Model = DNASeasonQuestController:GetModel()
  local PhaseCount = #Model:GetPhaseList()
  local CurIndex = self:GetSelectedPhaseIndex()
  if not CurIndex then
    return
  end
  local bForbidLeft = PhaseCount <= 1 or CurIndex <= 1
  local bForbidRight = PhaseCount <= 1 or PhaseCount <= CurIndex
  if IsValid(self.Key_L) then
    if bForbidLeft then
      self.Key_L:DisableKey()
    else
      self.Key_L:EnableKey()
    end
  end
  if IsValid(self.Key_R) then
    if bForbidRight then
      self.Key_R:DisableKey()
    else
      self.Key_R:EnableKey()
    end
  end
  if IsValid(self.Controller_L) then
    if bForbidLeft then
      self.Controller_L:DisableKey()
    else
      self.Controller_L:EnableKey()
    end
  end
  if IsValid(self.Controller_R) then
    if bForbidRight then
      self.Controller_R:DisableKey()
    else
      self.Controller_R:EnableKey()
    end
  end
end

function M:OnClickPhaseKeyLeft()
  if self:SelectAdjacentPhase(-1) and self.SetGamepadDefaultFocus and UIUtils.IsGamepadInput() then
    self:SetGamepadDefaultFocus()
  end
end

function M:OnClickPhaseKeyRight()
  if self:SelectAdjacentPhase(1) and self.SetGamepadDefaultFocus and UIUtils.IsGamepadInput() then
    self:SetGamepadDefaultFocus()
  end
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    if self.Handle_OnGamePadDown and self:Handle_OnGamePadDown(InKeyName) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
  else
    if self.IsRewardFocusMode and self:IsRewardFocusMode() and "Escape" == InKeyName then
      self:OnGamepadExitRewardFocus()
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
    if "Q" == InKeyName then
      if self:SelectAdjacentPhase(-1) then
        return UE4.UWidgetBlueprintLibrary.Handled()
      end
    elseif "E" == InKeyName and self:SelectAdjacentPhase(1) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
  end
  return M.Super.OnKeyDown(self, MyGeometry, InKeyEvent)
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) and self.Handle_OnGamePadPreview and self:Handle_OnGamePadPreview(InKeyName) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  if M.Super and M.Super.OnPreviewKeyDown then
    return M.Super.OnPreviewKeyDown(self, MyGeometry, InKeyEvent)
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

AssembleComponents(M)
return M
