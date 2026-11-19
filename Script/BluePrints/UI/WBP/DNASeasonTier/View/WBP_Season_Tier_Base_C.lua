require("UnLua")
local DNASeasonTierCommon = require("BluePrints.UI.WBP.DNASeasonTier.Common.DNASeasonTierCommon")
local ipairs = _ENV.ipairs
local PageOpenSoundEvent = "event:/ui/activity/1_8_season_difficulty_select_loop"
local PageOpenSoundKey = "SeasonTierOpen"
local ConfirmClickSoundEvent = "event:/ui/common/click_btn_confirm"
local CancelClickSoundEvent = "event:/ui/common/click_btn_cancel"
local M = Class("BluePrints.UI.BP_UIState_C")

function M:Initialize(Initializer)
  self.SelectedTierId = nil
  self.UsedTierId = nil
  self.TierIdList = nil
  self.TierContents = nil
  self.bLockedVisual = nil
  self.bTierSelecting = false
  self.bConfirmBound = false
  self.bCloseBound = false
  self.DetailIconPath = nil
  self.DetailStarPath = nil
  self.bPageOpenSoundPlaying = false
end

function M:OnLoaded(...)
  self.TierIdList = DNASeasonTierCommon.GetTierIdList()
  self.UsedTierId = self:GetUsedTierId()
  self.SelectedTierId = self:GetDefaultTierId()
  self:BindButtons()
  self:RefreshStaticText()
  self:RefreshPage()
  self:PlayPageOpenSound()
  self:PlayOpenAnimation()
  self.bIsFocusable = true
  self:FocusSelfForKeyboard()
end

function M:GetTierIndex(TierId)
  for Index, CurTierId in ipairs(self.TierIdList or {}) do
    if CurTierId == TierId then
      return Index - 1
    end
  end
  return -1
end

function M:FocusSelfForKeyboard()
  if UIUtils.IsGamepadInput() then
    return
  end
  self:AddTimer(0.05, function()
    if not IsValid(self) then
      return
    end
    self:SetFocus()
  end, false, 0, "FocusSelfForKeyboard")
end

function M:GetUsedTierId()
  local Avatar = GWorld:GetAvatar()
  local UsedTierId
  if Avatar and Avatar.DNASeason then
    UsedTierId = Avatar.DNASeason.CurrentTierId
  end
  if type(UsedTierId) ~= "number" and CommonConst then
    UsedTierId = CommonConst.DNASeasonDefaultTierId
  end
  if not DNASeasonTierCommon.GetTierConfig(UsedTierId) then
    return nil
  end
  return UsedTierId
end

function M:GetDefaultTierId()
  return self.UsedTierId or self.TierIdList[1]
end

function M:BindButtons()
  if IsValid(self.Btn_Confirm) and self.Btn_Confirm.BindSingleEventOnClicked and not self.bConfirmBound then
    self.Btn_Confirm:BindSingleEventOnClicked(self, self.OnClickConfirm)
    self.Btn_Confirm:BindForbidStateExecuteEvent(self, self.OnClickConfirmForbidden)
    if self.Btn_Confirm.TryOverrideSoundFunc then
      self.Btn_Confirm:TryOverrideSoundFunc(function()
        self:PlayConfirmClickSound()
      end)
    end
    self.bConfirmBound = true
  end
  if IsValid(self.Btn_Close) and self.Btn_Close.BindSingleEventOnClicked and not self.bCloseBound then
    self.Btn_Close:BindSingleEventOnClicked(self, self.OnClickClose)
    if self.Btn_Close.TryOverrideSoundFunc then
      self.Btn_Close:TryOverrideSoundFunc(function()
        self:PlayCancelClickSound()
      end)
    end
    self.bCloseBound = true
  end
end

function M:UnbindButtons()
  if IsValid(self.Btn_Confirm) and self.Btn_Confirm.UnBindEventOnClicked and self.bConfirmBound then
    self.Btn_Confirm:UnBindEventOnClicked(self, self.OnClickConfirm)
    self.Btn_Confirm:UnBindEventOnClicked(self, self.OnClickConfirmForbidden)
    self.bConfirmBound = false
  end
  if IsValid(self.Btn_Close) and self.Btn_Close.UnBindEventOnClicked and self.bCloseBound then
    self.Btn_Close:UnBindEventOnClicked(self, self.OnClickClose)
    self.bCloseBound = false
  end
end

function M:RefreshStaticText()
  self:SetTextByKey(self.Text_TitleDetail, "UI_DNASeasonTier_TitleDetail")
  self:SetTextByKey(self.Text_TitleCondition, "UI_DNASeasonTier_TitleCondition")
  if IsValid(self.Btn_Confirm) and IsValid(self.Btn_Confirm.Text_Button) then
    self.Btn_Confirm.Text_Button:SetText(GText("UI_DNASeasonTier_Confirm"))
  end
  if IsValid(self.Btn_Close) and IsValid(self.Btn_Close.Text_Button) then
    self.Btn_Close.Text_Button:SetText(GText("UI_DNASeasonTier_Close"))
  end
end

function M:SetTextByKey(TextWidget, TextMapKey)
  if not IsValid(TextWidget) then
    return
  end
  if type(TextMapKey) == "string" and "" ~= TextMapKey then
    TextWidget:SetText(GText(TextMapKey))
    return
  end
  TextWidget:SetText("")
end

function M:RefreshPage()
  self:RefreshTierList()
  self:RefreshDetail()
  self:RefreshDetailList()
  self:RefreshCondition()
  self:RefreshConfirmButton()
  self:RefreshLockVisual()
end

function M:RefreshTierList()
  if not IsValid(self.List_Tier) then
    return
  end
  self.List_Tier:ClearListItems()
  self.TierContents = {}
  for _, TierId in ipairs(self.TierIdList) do
    local Content = NewObject(UIUtils.GetCommonItemContentClass())
    Content.TierId = TierId
    Content.OwnerWidget = self
    Content.IsSelected = TierId == self.SelectedTierId
    Content.IsUsed = TierId == self.UsedTierId
    self.TierContents[#self.TierContents + 1] = Content
    self.List_Tier:AddItem(Content)
  end
end

function M:RefreshTierSelection()
  for _, Content in ipairs(self.TierContents or {}) do
    Content.IsSelected = Content.TierId == self.SelectedTierId
    if IsValid(Content.Entry) then
      Content.Entry:Refresh()
    end
  end
end

function M:RefreshDetail()
  local TierConfig = DNASeasonTierCommon.GetTierConfig(self.SelectedTierId)
  local TierLevel = DNASeasonTierCommon.GetTierLevel(self.SelectedTierId)
  if IsValid(self.Image_Tier) then
    local IconPath = DNASeasonTierCommon.GetTierIconObjectPath(TierLevel)
    self.Image_Tier:SetVisibility(IconPath and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
    if IconPath and IconPath ~= self.DetailIconPath then
      local Texture = LoadObject(IconPath)
      local Material = self.Image_Tier:GetDynamicMaterial()
      if Texture and Material then
        Material:SetTextureParameterValue("IconTex", Texture)
        self.DetailIconPath = IconPath
      end
    elseif not IconPath then
      self.DetailIconPath = nil
    end
  end
  if IsValid(self.Image_Star) then
    local StarPath = DNASeasonTierCommon.GetStarIconObjectPath(TierLevel)
    self.Image_Star:SetVisibility(StarPath and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
    if StarPath and StarPath ~= self.DetailStarPath then
      local Texture = LoadObject(StarPath)
      local Material = self.Image_Star:GetDynamicMaterial()
      if Texture and Material then
        Material:SetTextureParameterValue("MainTex", Texture)
        if Texture.SourceDimension then
          self.Image_Star:SetBrushSize(Texture.SourceDimension)
        elseif Texture.Blueprint_GetSizeX and Texture.Blueprint_GetSizeY then
          self.Image_Star:SetBrushSize(UE4.FVector2D(Texture:Blueprint_GetSizeX(), Texture:Blueprint_GetSizeY()))
        end
        self.DetailStarPath = StarPath
      end
    elseif not StarPath then
      self.DetailStarPath = nil
    end
  end
  local TierDisplayName = DNASeasonTierCommon.GetTierDisplayName(self.SelectedTierId)
  if TierDisplayName and IsValid(self.Text_Tier) then
    self.Text_Tier:SetText(TierDisplayName)
  else
    self:SetTextByKey(self.Text_Tier, TierConfig and TierConfig.Name or nil)
  end
end

function M:RefreshDetailList()
  if not IsValid(self.List_Detail) then
    return
  end
  self.List_Detail:ClearListItems()
  local TierConfig = DNASeasonTierCommon.GetTierConfig(self.SelectedTierId)
  if not TierConfig then
    return
  end
  local TipsKey = TierConfig.Tips
  if type(TipsKey) ~= "string" or "" == TipsKey then
    return
  end
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  Content.TextKey = TipsKey
  self.List_Detail:AddItem(Content)
end

function M:RefreshCondition()
  if IsValid(self.List_Condition) then
    self.List_Condition:ClearListItems()
  end
  if not IsValid(self.VBox_Condition) then
    return
  end
  local TierConfig = DNASeasonTierCommon.GetTierConfig(self.SelectedTierId)
  local ConditionTextKey = type(TierConfig) == "table" and TierConfig.UnlockConditionText or nil
  local bHasCondition = type(TierConfig) == "table" and TierConfig.UnlockCondition ~= nil and type(ConditionTextKey) == "string" and "" ~= ConditionTextKey
  self.VBox_Condition:SetVisibility(bHasCondition and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  if not bHasCondition or not IsValid(self.List_Condition) then
    return
  end
  local Content = NewObject(UIUtils.GetCommonItemContentClass())
  Content.TextKey = ConditionTextKey
  self.List_Condition:AddItem(Content)
end

function M:RefreshLockVisual()
  local bLocked = DNASeasonTierCommon.IsTierLocked(self.SelectedTierId)
  if self.bLockedVisual == bLocked then
    return
  end
  local bFirstInit = self.bLockedVisual == nil
  self.bLockedVisual = bLocked
  if IsValid(self.BG) then
    local BgAnim
    if bFirstInit then
      BgAnim = bLocked and self.BG.Lock or self.BG.Lock_Normal
    else
      BgAnim = bLocked and self.BG.NormalToLock or self.BG.LockToNormal
    end
    if IsValid(BgAnim) then
      self:StopOtherBackgroundAnim(BgAnim)
      self.BG:PlayAnimation(BgAnim)
    end
  end
  local MainAnim = bLocked and self.Gray or self.Normal
  local OtherAnim = bLocked and self.Normal or self.Gray
  if IsValid(OtherAnim) and self:IsAnimationPlaying(OtherAnim) then
    self:StopAnimation(OtherAnim)
  end
  if IsValid(MainAnim) then
    self:PlayAnimation(MainAnim)
  end
end

function M:StopOtherBackgroundAnim(TargetAnim)
  local Anims = {
    self.BG.Lock,
    self.BG.Lock_Normal,
    self.BG.NormalToLock,
    self.BG.LockToNormal
  }
  for _, Anim in ipairs(Anims) do
    if IsValid(Anim) and Anim ~= TargetAnim and self.BG:IsAnimationPlaying(Anim) then
      self.BG:StopAnimation(Anim)
    end
  end
end

function M:RefreshConfirmButton()
  if not IsValid(self.Btn_Confirm) then
    return
  end
  self.Btn_Confirm:ForbidBtn(self:IsConfirmForbidden())
end

function M:IsConfirmForbidden()
  if not self.SelectedTierId then
    return true
  end
  if DNASeasonTierCommon.IsTierLocked(self.SelectedTierId) then
    return true
  end
  return self.SelectedTierId == self.UsedTierId
end

function M:SelectTier(TierId)
  if not TierId or TierId == self.SelectedTierId then
    return
  end
  self.SelectedTierId = TierId
  self:RefreshTierSelection()
  self:RefreshDetail()
  self:RefreshDetailList()
  self:RefreshCondition()
  self:RefreshConfirmButton()
  self:RefreshLockVisual()
  self:SyncListSelection()
  if not IsValid(self.Change) then
    return
  end
  if self:IsAnimationPlaying(self.Change) then
    self:StopAnimation(self.Change)
    self:AddTimer(0.02, function()
      if not IsValid(self) then
        return
      end
      self:PlayAnimation(self.Change, 0, 1)
    end, false, 0, "PlayChange")
    return
  end
  self:PlayAnimation(self.Change, 0, 1)
end

function M:SyncListSelection()
  if not IsValid(self.List_Tier) or not self.List_Tier.BP_SetSelectedItem then
    return
  end
  local SelectedContent
  for _, Content in ipairs(self.TierContents or {}) do
    if Content.TierId == self.SelectedTierId then
      SelectedContent = Content
    end
  end
  if not SelectedContent then
    return
  end
  if self.List_Tier.BP_GetSelectedItem and self.List_Tier:BP_GetSelectedItem() == SelectedContent then
    return
  end
  self.List_Tier:BP_SetSelectedItem(SelectedContent)
end

function M:PlayPageOpenSound()
  AudioManager(self):PlayUISound(self, PageOpenSoundEvent, PageOpenSoundKey, nil)
  self.bPageOpenSoundPlaying = true
end

function M:StopPageOpenSound()
  if not self.bPageOpenSoundPlaying then
    return
  end
  self.bPageOpenSoundPlaying = false
  AudioManager(self):SetEventSoundParam(self, PageOpenSoundKey, {ToEnd = 1})
end

function M:PlayConfirmClickSound()
  local SoundObject = self.Btn_Confirm
  if not IsValid(SoundObject) then
    SoundObject = self
  end
  AudioManager(self):PlayUISound(SoundObject, ConfirmClickSoundEvent, nil, nil)
end

function M:PlayCancelClickSound()
  local SoundObject = self.Btn_Close
  if not IsValid(SoundObject) then
    SoundObject = self
  end
  AudioManager(self):PlayUISound(SoundObject, CancelClickSoundEvent, nil, nil)
end

function M:OnClickConfirm()
  if not IsValid(self) or not self.SelectedTierId then
    return
  end
  if self:IsConfirmForbidden() or self.bTierSelecting then
    return
  end
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local SeasonId = DNASeasonTierCommon.GetSeasonId(Avatar)
  if not SeasonId then
    UIManager(self):ShowUITip("CommonToastMain", GText("UI_DNASeasonTier_SeasonNotReady"))
    return
  end
  self.bTierSelecting = true
  Avatar:DNASeasonTierSelect(function(Ret)
    if not IsValid(self) then
      return
    end
    self.bTierSelecting = false
    if Ret ~= ErrorCode.RET_SUCCESS then
      UIManager(self):ShowError(Ret, 1.0, "CommonToastMain")
      return
    end
    self:Close()
  end, SeasonId, self.SelectedTierId)
end

function M:OnClickConfirmForbidden()
  if not IsValid(self) then
    return
  end
  if not self.SelectedTierId or self.SelectedTierId == self.UsedTierId then
    return
  end
  UIManager(self):ShowUITip("CommonToastMain", GText("UI_DNASeasonTier_LockedTip"))
end

function M:OnClickClose()
  if not IsValid(self) then
    return
  end
  self:Close()
end

function M:Close()
  if not self or not IsValid(self) then
    return
  end
  if self.IsBeginToClose then
    return
  end
  self:StopPageOpenSound()
  if IsValid(self.In) and self:IsAnimationPlaying(self.In) then
    self:StopAnimation(self.In)
  end
  local UnderUI = UIManager(self):GetUnderState()
  if IsValid(UnderUI) and UnderUI.Show then
    UnderUI:Show(UIConst.CommonHideTagName.UIStackChange)
  end
  if IsValid(self.Out) then
    self.Auto_Out = self.Out
  end
  M.Super.Close(self)
end

function M:PlayOpenAnimation()
  if not IsValid(self) then
    return
  end
  if IsValid(self.Out) then
    self:UnbindAllFromAnimationFinished(self.Out)
    if self:IsAnimationPlaying(self.Out) then
      self:StopAnimation(self.Out)
    end
  end
  if IsValid(self.In) then
    self:PlayAnimationForward(self.In)
  end
  if IsValid(self.BG) and IsValid(self.BG.In) then
    self.BG:PlayAnimationForward(self.BG.In)
  end
end

function M:Destruct()
  self:StopPageOpenSound()
  self:UnbindButtons()
  self:RemoveTimer("PlayChange")
  self:RemoveTimer("FocusSelfForKeyboard")
  self.SelectedTierId = nil
  self.UsedTierId = nil
  self.TierIdList = nil
  self.TierContents = nil
  self.bLockedVisual = nil
  self.bTierSelecting = nil
  self.DetailIconPath = nil
  self.DetailStarPath = nil
end

return M
