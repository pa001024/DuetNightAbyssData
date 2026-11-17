require("UnLua")
local Menu_Portrait_PC_C = Class({
  "Blueprints.UI.BP_UIState_C"
})

function Menu_Portrait_PC_C:Initialize(Initializer)
  self.Super.Initialize(self)
end

function Menu_Portrait_PC_C:OnLoaded(...)
end

function Menu_Portrait_PC_C:SetImage(Path, Id, IsHeadFrame, IsDynamic)
  if -1 == Id or nil == Id then
    self.Img_Item:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.Panel_DynamicFrame:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.DynamicHead:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.Icon_Empty:SetVisibility(UIConst.VisibilityOp.Visible)
    self:RefreshWornAndPreviewMark(Id)
    return
  end
  if nil == Path then
    Path = "/Game/UI/Texture/Dynamic/Atlas/Entrance/T_Entrance_Armory.T_Entrance_Armory"
  end
  if IsDynamic then
    self.Img_Item:SetVisibility(UIConst.VisibilityOp.Collapsed)
    local NewWidget = UIManager(self):CreateWidget(Path)
    if self.IsHeadFrame then
      self.DynamicFrame:SetContent(NewWidget)
      self.Panel_DynamicFrame:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    else
      self.DynamicHead:SetContent(NewWidget)
      self.DynamicHead:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    end
  else
    self.Panel_DynamicFrame:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.DynamicHead:SetVisibility(UIConst.VisibilityOp.Collapsed)
    local ImageResource = LoadObject(Path)
    if nil ~= ImageResource then
      self.Img_Item:SetVisibility(UIConst.VisibilityOp.Visible)
      local Material = self.Img_Item:GetDynamicMaterial()
      if Material then
        Material:SetTextureParameterValue("IconMap", ImageResource)
      end
    end
  end
  self.Icon_Empty:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self:RefreshWornAndPreviewMark(Id)
end

function Menu_Portrait_PC_C:RefreshWornAndPreviewMark(ItemId)
  if nil == ItemId then
    ItemId = self.PortraitId
  end
  local Avatar = GWorld:GetAvatar()
  local WornId
  if Avatar then
    if self.IsHeadFrame then
      WornId = Avatar.HeadFrameId
    else
      WornId = Avatar.HeadIconId
    end
  end
  local PreviewId = WornId
  local Owner = self.Owner
  if Owner and nil ~= Owner.SelectId and Owner.IsHeadFrame == self.IsHeadFrame then
    PreviewId = Owner.SelectId
  end
  local IsWorn = nil ~= WornId and ItemId == WornId
  local IsPreview = nil ~= PreviewId and ItemId == PreviewId
  if IsValid(self.Icon_Selected_mark) then
    local MarkOpacity = 0
    if IsWorn then
      MarkOpacity = 1
    end
    self.Icon_Selected_mark:SetRenderOpacity(MarkOpacity)
  end
  self.IsSelect = IsPreview
  if IsPreview then
    self:SetGamePadFocus()
  end
end

function Menu_Portrait_PC_C:SetGamePadFocus()
  if UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad and self.GameInputModeSubsystem then
    self.GameInputModeSubsystem:SetTargetUIFocusWidget(self)
    self.GameInputModeSubsystem:UpdateCurrentFocusWidgetPos()
  end
end

function Menu_Portrait_PC_C:OnListItemObjectSet(Content)
  self.GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
  self.Owner = Content.Owner
  self.Content = Content
  self:UnbindClick()
  self:StopAllAnimations()
  if not Content.IsEmpty and Content.IsLocked then
    self:PlayAnimation(self.HaveNot_Normal)
  else
    self:PlayAnimation(self.Normal)
  end
  self.Img_Item:SetVisibility(UIConst.VisibilityOp.Visible)
  self.Btn_Click:SetVisibility(UIConst.VisibilityOp.Visible)
  self:SetVisibility(UIConst.VisibilityOp.Visible)
  self.New:SetEnable(false)
  self.Icon_Empty:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.IsSelect = false
  if Content.IsEmpty then
    self.IsEmpty = true
    Content.SelfWidget = self
    self:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
    self.Switch_Type:SetActiveWidgetIndex(1)
    self:RefreshTimeLimit()
    return
  end
  self.Switch_Type:SetActiveWidgetIndex(0)
  Content.SelfWidget = self
  self.IsHeadFrame = Content.IsHeadFrame
  self.PortraitId = Content.PortraitId
  if -1 == Content.PortraitId then
    self.Img_Item:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  self:SetImage(Content.PortraitPath, Content.PortraitId, Content.IsHeadFrame, Content.IsDynamic)
  if Content.IsHeadFrame then
    self:AddReddotListener("PortraitFrame", self.OnPortraitFrameReddotChange)
  else
    self:AddReddotListener("Portrait", self.OnPortraitReddotChange)
  end
  self.Btn_Click.OnClicked:Add(self, self.OnClicked)
  self.Btn_Click.OnPressed:Add(self, self.OnPressed)
  self.Btn_Click.OnHovered:Add(self, self.OnHovered)
  self.Btn_Click.OnUnHovered:Add(self, self.OnUnHovered)
  self.Btn_Click.OnReleased:Add(self, self.OnBtnReleased)
  self:RefreshTimeLimit()
end

function Menu_Portrait_PC_C:UnbindClick()
  if not IsValid(self.Btn_Click) then
    return
  end
  self.Btn_Click.OnClicked:Remove(self, self.OnClicked)
  self.Btn_Click.OnPressed:Remove(self, self.OnPressed)
  self.Btn_Click.OnHovered:Remove(self, self.OnHovered)
  self.Btn_Click.OnUnHovered:Remove(self, self.OnUnHovered)
  self.Btn_Click.OnReleased:Remove(self, self.OnBtnReleased)
end

function Menu_Portrait_PC_C:RefreshTimeLimit()
  if not IsValid(self.TimeLimit) then
    return
  end
  local Content = self.Content
  local ShowLimitMark = false
  if Content and Content.IsHeadFrame and not Content.IsEmpty then
    local Avatar = GWorld:GetAvatar()
    local FrameId = Content.PortraitId
    if Avatar and Avatar:GetHeadFrameExpireTime(FrameId) then
      ShowLimitMark = true
    end
  end
  if ShowLimitMark then
    self.TimeLimit:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  else
    self.TimeLimit:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function Menu_Portrait_PC_C:OnHovered()
  self.IsHover = true
  if not self.IsSelect then
    if self.Content.IsLocked then
      self:PlayAnimation(self.HaveNot_Hover)
    else
      self:PlayAnimation(self.Hover)
    end
  end
end

function Menu_Portrait_PC_C:OnFocusReceived(MyGeometry, InFocusEvent)
  if self.GameInputModeSubsystem and UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad then
    if not self.Owner then
      return Menu_Portrait_PC_C.Super.OnFocusReceived(self, MyGeometry, InFocusEvent)
    end
    self.GameInputModeSubsystem:SetTargetUIFocusWidget(self)
    self.GameInputModeSubsystem:UpdateCurrentFocusWidgetPos()
    self:AddTimer(0.01, function()
      self.Owner:OnListItemClicked(self.Content)
    end, false, 0, nil, true)
  end
  return Menu_Portrait_PC_C.Super.OnFocusReceived(self, MyGeometry, InFocusEvent)
end

function Menu_Portrait_PC_C:OnUnHovered()
  self.IsHover = false
  if not self.IsSelect then
    self:StopAnimation(self.Hover)
    self:StopAnimation(self.HaveNot_Hover)
    if self.Content.IsLocked then
      self:PlayAnimation(self.HaveNot_UnHover)
    else
      self:PlayAnimation(self.UnHover)
    end
  end
end

function Menu_Portrait_PC_C:OnPressed()
  if UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad then
    return
  end
  if self.Content.IsLocked then
    self:PlayAnimation(self.HaveNot_Press)
  else
    self:PlayAnimation(self.Press)
  end
end

function Menu_Portrait_PC_C:OnBtnReleased()
  if UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad then
    return
  end
  self:StopAllAnimations()
  if self.Content.IsLocked then
    self:PlayAnimation(self.HaveNot_Normal)
  else
    self:PlayAnimation(self.Normal)
  end
  if self.IsHover then
    if self.Content.IsLocked then
      self:PlayAnimation(self.HaveNot_Click)
    else
      self:PlayAnimation(self.Click)
    end
  end
end

function Menu_Portrait_PC_C:OnClicked()
  if UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad then
    if 0 == self.Owner.Switcher_Btn:GetActiveWidgetIndex() then
      self.Owner:ConfirmChange()
    end
  else
    self.Owner:OnListItemClicked(self.Content)
  end
end

function Menu_Portrait_PC_C:AddReddotListener(ReddotNodeName, func)
  if self.ListenedReddot then
    local RootNode = ReddotManager.GetTreeNode(ReddotNodeName)
    func(self, RootNode.Count)
    return
  end
  self:RemoveReddotListener(ReddotNodeName)
  ReddotManager.AddListener(ReddotNodeName, self, func)
  self.ListenedReddot = true
end

function Menu_Portrait_PC_C:RemoveReddotListener(ReddotNodeName)
  if self.ListenedReddot then
    ReddotManager.RemoveListener(ReddotNodeName, self)
    self.New:SetEnable(false)
    self.ListenedReddot = false
  end
end

function Menu_Portrait_PC_C:OnPortraitReddotChange(Count)
  local CacheKey = self.Content.PortraitId
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail("Portrait")
  self.New:SetEnable(CacheDetail[CacheKey] and Count > 0)
end

function Menu_Portrait_PC_C:OnPortraitFrameReddotChange(Count)
  local CacheKey = self.Content.PortraitId
  local CacheDetail = ReddotManager.GetLeafNodeCacheDetail("PortraitFrame")
  self.New:SetEnable(CacheDetail[CacheKey] and Count > 0)
end

function Menu_Portrait_PC_C:Destruct()
  self:UnbindClick()
  self:PlayAnimation(self.UnSelect)
  self:PlayAnimation(self.Normal)
  if self.IsHeadFrame then
    self:RemoveReddotListener("PortraitFrame", self.OnPortraitFrameReddotChange)
  else
    self:RemoveReddotListener("Portrait", self.OnPortraitReddotChange)
  end
  self.Super.Destruct(self)
end

function Menu_Portrait_PC_C:OnKeyDown(MyGeometry, InKeyEvent)
  local IsEventHandled = false
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if not UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) or "Gamepad_FaceButton_Bottom" == InKeyName then
  elseif "Gamepad_FaceButton_Right" == InKeyName then
    IsEventHandled = true
  end
  return IsEventHandled
end

function Menu_Portrait_PC_C:ClearData()
  if self.IsHeadFrame then
    self:RemoveReddotListener("PortraitFrame", self.OnPortraitFrameReddotChange)
  else
    self:RemoveReddotListener("Portrait", self.OnPortraitReddotChange)
  end
  self.IsHeadFrame = nil
  self.PortraitId = nil
  self.New:SetEnable(false)
  self.IsEmpty = false
end

return Menu_Portrait_PC_C
