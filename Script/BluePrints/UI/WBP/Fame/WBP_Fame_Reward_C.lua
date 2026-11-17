require("UnLua")
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C"
})

function M:Destruct()
  local EmptySlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self.BigReward_Img)
  local Offsets = EmptySlot:GetOffsets()
  Offsets.Bottom = self.OriginalBottomValue
  Offsets.Right = self.OriginalRightValue
  EmptySlot:SetOffsets(Offsets)
end

function M:Init(Content)
  EMUIAnimationSubsystem:EMPlayAnimation(self, self.In)
  rawset(self, "CurRegionId", Content.CurRegionId)
  rawset(self, "OnMenuOpenChanged", Content.OnMenuOpenChanged)
  rawset(self, "Parent", Content.Parent)
  rawset(self, "CurrentFameLevel", Content.CurrentFameLevel)
  self:InitBigReward()
  self:InitRewardList()
  self:InitExpPanel()
  if self.CurRegionId then
    local resourceID
    if self.CurRegionId == 1001 then
      resourceID = 2015
    elseif self.CurRegionId == 1002 then
      resourceID = 2016
    end
    local resourceData = DataMgr.Resource[resourceID]
    if resourceData then
      self.Image_94:SetBrushResourceObject(LoadObject(resourceData.Icon))
    end
    local regionReputationData = DataMgr.RegionReputation[self.CurRegionId]
    local RegionUIIcon = regionReputationData and regionReputationData.RegionUIIcon
    if self.RegionUIIcon and self.RegionUIIcon == RegionUIIcon then
      return
    end
    self.RegionUIIcon = RegionUIIcon
    local Icon = LoadObject(self.RegionUIIcon)
    if not Icon then
      return
    end
    local DynamicMaterial = self.Image_Region:GetDynamicMaterial()
    if not IsValid(DynamicMaterial) then
      return
    end
    DynamicMaterial:SetTextureParameterValue("IconTex", Icon)
  end
end

function M:GetNeedShowBigRewardLevel()
  local ReputationBigRewardData = DataMgr.FameLevelBigReward[self.CurRegionId]
  if not ReputationBigRewardData then
    return
  end
  local CurrentBigRewardLevel = 0
  for _, Level in ipairs(ReputationBigRewardData) do
    if Level >= self.CurrentFameLevel then
      CurrentBigRewardLevel = Level
      break
    end
    CurrentBigRewardLevel = Level
  end
  return CurrentBigRewardLevel
end

function M:InitBigReward()
  local ReputationLevelData = DataMgr.ReputationLevel[self.CurRegionId]
  if not ReputationLevelData then
    return
  end
  local BigRewardLevel = self:GetNeedShowBigRewardLevel()
  local BigRewardData = ReputationLevelData[BigRewardLevel]
  if not BigRewardData then
    return
  end
  local DefaultImgPath = "/Game/UI/Texture/Dynamic/Atlas/Prop/Item/T_Resource_Raid_Ticket.T_Resource_Raid_Ticket"
  local BigRewardImgPath = BigRewardData.CarouselContent and BigRewardData.CarouselContent or DefaultImgPath
  local ImgObj = LoadObject(BigRewardImgPath)
  if not ImgObj then
    ImgObj = LoadObject(DefaultImgPath)
    DebugPrint(ErrorTag, string.format("WBP_Fame_Reward_C 用错图标路径了！！！这里用默认的图标顶一下\n 错误的路径是：%s", BigRewardImgPath))
  end
  local ImgDynMaterial = self.BigReward_Img:GetDynamicMaterial()
  if ImgDynMaterial then
    ImgDynMaterial:SetTextureParameterValue("IconTex", ImgObj)
  end
  local TargetSize = self.ItemIcon
  if BigRewardData.IsHeadshot then
    TargetSize = self.ItemHead
  end
  local EmptySlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self.BigReward_Img)
  local Offsets = EmptySlot:GetOffsets()
  local OriginalBottom = rawget(self, "OriginalBottomValue")
  local OriginalRight = rawget(self, "OriginalRightValue")
  if nil == OriginalBottom or nil == OriginalRight then
    OriginalBottom = Offsets.Bottom
    OriginalRight = Offsets.Right
    rawset(self, "OriginalBottomValue", OriginalBottom)
    rawset(self, "OriginalRightValue", OriginalRight)
  end
  Offsets.Bottom = OriginalBottom * TargetSize
  Offsets.Right = OriginalRight * TargetSize
  EmptySlot:SetOffsets(Offsets)
  local BigRewardName = BigRewardData.CarouselTitle and BigRewardData.CarouselTitle or "未配表 临时名称"
  self.TextRewardName:SetText(GText(BigRewardName))
  self.RichTextRewardLevel:SetText(string.format(GText("ReputationLevel_GrandReward_Title"), BigRewardLevel))
  self.Text01:SetText(GText("ReputationLevel_RewardPreview"))
end

function M:InitRewardList()
  local RegionReputationRewardsData = DataMgr.ReputationLevel[self.CurRegionId]
  if not RegionReputationRewardsData then
    return
  end
  local BigRewardLevel = self:GetNeedShowBigRewardLevel()
  local RewardData = RegionReputationRewardsData[BigRewardLevel]
  if not RewardData then
    return
  end
  local BigRewardView = RewardData.RewardView
  if not BigRewardView then
    DebugPrint(ErrorTag, "WBP_Fame_Reward_C 大奖预览数据不存在" .. tostring(BigRewardLevel))
    return
  end
  local BigRewardViewData = DataMgr.RewardView[BigRewardView]
  if not BigRewardViewData then
    DebugPrint(ErrorTag, "WBP_Fame_Reward_C BigRewardView 配置的大奖预览数据不存在")
    return
  end
  self.List_Item:ClearListItems()
  for i = 1, #BigRewardViewData.Id do
    local Content = NewObject(UIUtils.GetCommonItemContentClass())
    local Id = BigRewardViewData.Id[i]
    local Type = BigRewardViewData.Type[i]
    local ResourceInfo
    if DataMgr[Type] and DataMgr[Type][Id] then
      ResourceInfo = DataMgr[Type][Id]
    else
      UEPrint(string.format("WBP_Fame_ListItem_C InitRewardList not find ResourceInfo Data Type:%s Id:%d", tostring(Type), tostring(Id)))
      ResourceInfo = {
        Rarity = 1,
        Icon = "Texture2D'/Game/UI/Texture/Dynamic/Image/Head/Monster/T_Head_Empty.T_Head_Empty'"
      }
    end
    Content.ItemType = Type
    Content.Id = Id
    Content.Rarity = ResourceInfo.Rarity
    Content.Icon = ResourceInfo.Icon
    Content.IsShowDetails = true
    Content.OnMenuOpenChangedEvents = {
      Obj = self.Parent,
      Callback = self.OnMenuOpenChanged
    }
    self.List_Item:AddItem(Content)
  end
end

function M:UpdateUIStyleInPlatform()
  if not self.Parent then
    return
  end
  if self.Parent.CurInputDeviceType == ECommonInputType.Gamepad then
    if not rawget(self, "GamePadKeyInited") then
      rawset(self, "GamePadKeyInited", true)
      self.WBP_Com_KeyImg_13:CreateCommonKey({
        KeyInfoList = {
          {
            Type = "Img",
            ImgLongPath = UIUtils.UtilsGetKeyIconPathInGamepad("LS", self.Parent.CurGamepadName)
          }
        }
      })
    end
    self.WBP_Com_KeyImg_13:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  else
    self.WBP_Com_KeyImg_13:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function M:InitExpPanel()
  local CurRegionTabId = self.CurRegionId
  local Avatar = GWorld:GetAvatar()
  if not Avatar or not CurRegionTabId then
    return
  end
  local AvatarReputation = Avatar.RegionReputations[CurRegionTabId]
  local RegionLevelCfg = DataMgr.ReputationLevel[CurRegionTabId] and DataMgr.ReputationLevel[CurRegionTabId][AvatarReputation.ReputationLevel + 1]
  local CurLevel = AvatarReputation.ReputationLevel or 0
  if RegionLevelCfg then
    local CurLevelExp = AvatarReputation.ReputationExp or 0
    local MaxLevelExp = RegionLevelCfg.ReputationLevelMaxExp
    self.Text_Level:SetText(string.format(GText("LevelUP_Need_Reputation"), CurLevel + 1))
    self.WS_State:SetActiveWidgetIndex(0)
    self.TextTotal:SetText(MaxLevelExp)
    self.TextNow:SetText(AvatarReputation.ReputationExp or 0)
    self.ProgressBar_Fame:SetPercent(CurLevelExp / MaxLevelExp)
  else
    self.Text_Level:SetText(GText("LevelUP_Full_Reputation"))
    self.WS_State:SetActiveWidgetIndex(1)
    self.TextNow_1:SetText(GText("Reputation_MaxLevel"))
    self.ProgressBar_Fame:SetPercent(1)
  end
end

return M
