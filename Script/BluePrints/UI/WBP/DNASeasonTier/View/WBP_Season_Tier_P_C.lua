require("UnLua")
local M = Class("BluePrints.UI.WBP.DNASeasonTier.View.WBP_Season_Tier_Base_C")

function M:OnLoaded(...)
  M.Super.OnLoaded(self, ...)
  self:InitGamepadNavigation()
  self:RefreshExitKey()
end

function M:InitGamepadNavigation()
  if not IsValid(self.List_Tier) then
    return
  end
  if self.List_Tier.SetNavigationRuleBase then
    self.List_Tier:SetNavigationRuleBase(UE4.EUINavigation.Left, UE4.EUINavigationRule.Stop)
    self.List_Tier:SetNavigationRuleBase(UE4.EUINavigation.Right, UE4.EUINavigationRule.Stop)
    self.List_Tier:SetNavigationRuleBase(UE4.EUINavigation.Up, UE4.EUINavigationRule.Stop)
    self.List_Tier:SetNavigationRuleBase(UE4.EUINavigation.Down, UE4.EUINavigationRule.Stop)
  end
  if self.List_Tier.BP_OnEntryInitialized then
    self.List_Tier.BP_OnEntryInitialized:Add(self, self.OnTierEntryInitialized)
  end
  if self.List_Tier.BP_OnItemSelectionChanged and not self.bTierSelectionBound then
    self.List_Tier.BP_OnItemSelectionChanged:Add(self, self.OnTierSelectionChanged)
    self.bTierSelectionBound = true
  end
  self:SyncListSelection()
  if IsValid(self.Btn_Confirm) and self.Btn_Confirm.SetGamePadImg then
    self.Btn_Confirm:SetGamePadImg(UIConst.GamePadImgKey.FaceButtonLeft)
  end
  if IsValid(self.Btn_Close) and self.Btn_Close.SetGamePadImg then
    self.Btn_Close:SetGamePadImg(UIConst.GamePadImgKey.FaceButtonRight)
  end
end

function M:OnTierEntryInitialized(Content, Entry)
  if not IsValid(Entry) then
    return
  end
  if Entry.SetNavigatePosOffsetPercent then
    Entry:SetNavigatePosOffsetPercent(UE4.FVector2D(0.5, 0))
    Entry:SetNavigatePosAngle(0)
    Entry:SetNavigatePosOffsetAlignment(UE4.FVector2D(0.5, 1.0))
  end
end

function M:BP_GetDesiredFocusTarget()
  return self.List_Tier
end

function M:OnUpdateUIStyleByInputTypeChange(CurInputType, CurGamepadName)
  self:SetGamepadDefaultFocus()
  self:RefreshExitKey()
end

function M:RefreshExitKey()
  if not IsValid(self.Key_Exit) then
    return
  end
  if UIUtils.IsKeyboardInput() then
    self.Key_Exit:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    self.Key_Exit:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Text",
          ImgShortPath = "Esc",
          Owner = self,
          ClickCallback = self.OnEscClose
        }
      },
      Desc = GText("UI_BACK"),
      bEnableEvent = true
    })
    return
  end
  self.Key_Exit:SetVisibility(UIConst.VisibilityOp.Collapsed)
end

function M:SetGamepadDefaultFocus()
  if not UIUtils.IsGamepadInput() then
    return
  end
  if not IsValid(self.List_Tier) then
    return
  end
  self.List_Tier:SetFocusWithIndex(self:GetTierIndex(self.SelectedTierId))
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
    if self:HandleGamepadPreview(InKeyName) then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
  end
  if M.Super and M.Super.OnPreviewKeyDown then
    return M.Super.OnPreviewKeyDown(self, MyGeometry, InKeyEvent)
  end
  return UIUtils.Unhandled
end

function M:OnTierSelectionChanged(Content, bIsSelected)
  if not (bIsSelected and Content) or not Content.TierId then
    return
  end
  if not IsValid(Content.Entry) then
    Content.bPlaySelectOnBind = true
  end
  self:SelectTier(Content.TierId)
end

function M:HandleGamepadPreview(InKeyName)
  if InKeyName == UIConst.GamePadKey.FaceButtonLeft then
    self:ConfirmSelectTier()
    return true
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonRight then
    self:PlayCancelClickSound()
    self:OnClickClose()
    return true
  end
  if InKeyName == UIConst.GamePadKey.FaceButtonBottom then
    return true
  end
  return false
end

function M:ConfirmSelectTier()
  self:PlayConfirmClickSound()
  if self:IsConfirmForbidden() then
    self:OnClickConfirmForbidden()
    return
  end
  self:OnClickConfirm()
end

function M:OnEscClose()
  self:PlayCancelClickSound()
  self:OnClickClose()
end

function M:Destruct()
  if self.bTierSelectionBound and IsValid(self.List_Tier) and self.List_Tier.BP_OnItemSelectionChanged then
    self.List_Tier.BP_OnItemSelectionChanged:Remove(self, self.OnTierSelectionChanged)
    self.bTierSelectionBound = false
  end
  if IsValid(self.List_Tier) and self.List_Tier.BP_OnEntryInitialized then
    self.List_Tier.BP_OnEntryInitialized:Remove(self, self.OnTierEntryInitialized)
  end
  M.Super.Destruct(self)
end

return M
