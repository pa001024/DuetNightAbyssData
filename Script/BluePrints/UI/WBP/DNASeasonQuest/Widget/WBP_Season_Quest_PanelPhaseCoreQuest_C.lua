require("UnLua")
require("BluePrints.UI.WBP.DNASeasonQuest.Controller.DNASeasonQuestController")
local DNASeasonQuestCommon = require("BluePrints.UI.WBP.DNASeasonQuest.Common.DNASeasonQuestCommon")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local CoreSwitchReceive = 0
local CoreSwitchGoto = 1

function M:Initialize(Initializer)
  self.Panel_Tip = nil
  self.PhotoLoadResourceID = nil
  self.QuestData = nil
  self.bCoreInPlayed = false
end

function M:Construct()
  if self.GetWidgetFromName then
    self.Panel_Tip = self:GetWidgetFromName("Panel_Tip")
  end
  if IsValid(self.Text_Tip) then
    self.Text_Tip:SetText(GText("UI_DNASeasonQuest_CoreQuestTip"))
  end
  if IsValid(self.Btn_Recive) and self.Btn_Recive.BindEventOnClicked then
    self.Btn_Recive:BindEventOnClicked(self, self.OnClickReceive)
  end
  if IsValid(self.Btn_Recive) and self.Btn_Recive.SetGamePadImg then
    self.Btn_Recive:SetGamePadImg(UIConst.GamePadImgKey.FaceButtonTop)
  end
  if IsValid(self.Btn_Goto) then
    if self.Btn_Goto.BindSingleEventOnClicked then
      self.Btn_Goto:BindSingleEventOnClicked(self, self.OnClickReceive)
    elseif self.Btn_Goto.BindEventOnClicked then
      self.Btn_Goto:BindEventOnClicked(self, self.OnClickReceive)
    end
    if self.Btn_Goto.SetGamePadImg then
      self.Btn_Goto:SetGamePadImg(UIConst.GamePadImgKey.FaceButtonTop)
    end
  end
  if IsValid(self.Controller_Reward) and self.Controller_Reward.CreateCommonKey then
    self.Controller_Reward:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.LeftThumb
        }
      }
    })
    self.Controller_Reward:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function M:Destruct()
  self:ResetOpenIn()
  if IsValid(self.Btn_Recive) and self.Btn_Recive.UnBindEventOnClicked then
    self.Btn_Recive:UnBindEventOnClicked(self, self.OnClickReceive)
  end
  if IsValid(self.Btn_Goto) and self.Btn_Goto.UnBindEventOnClicked then
    self.Btn_Goto:UnBindEventOnClicked(self, self.OnClickReceive)
  end
  self.QuestData = nil
end

function M:Refresh(QuestData)
  if not QuestData then
    return
  end
  self.QuestData = QuestData
  local Config = QuestData.Config
  local Runtime = QuestData.Runtime
  local Target = Runtime and Runtime.Target or Config and Config.Target or 0
  local Progress = Runtime and Runtime.Progress or 0
  if IsValid(self.Text_Quest) and Config and Config.StarterQuestDes then
    self.Text_Quest:SetText(GText(Config.StarterQuestDes))
  end
  if IsValid(self.Text_Progress) then
    self.Text_Progress:SetText(tostring(Progress) .. "/" .. tostring(Target))
  end
  if IsValid(self.Panel_Tip) then
    self.Panel_Tip:SetVisibility(QuestData.IsUnlocked and UIConst.VisibilityOp.Collapsed or UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  self:RefreshReceiveButton()
  self:RefreshPhoto(QuestData.ImagePath)
  self:RefreshRewardList(Config and Config.QuestReward, Runtime and Runtime.RewardsGot == true)
  self:TryPlayOpenIn()
end

function M:RefreshProgress(QuestData)
  if not QuestData then
    return
  end
  self.QuestData = QuestData
  local Config = QuestData.Config
  local Runtime = QuestData.Runtime
  local Target = Runtime and Runtime.Target or Config and Config.Target or 0
  local Progress = Runtime and Runtime.Progress or 0
  if IsValid(self.Text_Progress) then
    self.Text_Progress:SetText(tostring(Progress) .. "/" .. tostring(Target))
  end
  self:RefreshReceiveButton()
  if Runtime and Runtime.RewardsGot == true then
    DNASeasonQuestCommon.ApplyRewardGotMark(self.List_Reward)
  end
end

function M:TryPlayOpenIn()
  if self.bCoreInPlayed then
    return
  end
  self.bCoreInPlayed = true
  if not IsValid(self.In) then
    return
  end
  if self:IsAnimationPlaying(self.In) then
    self:StopAnimation(self.In)
  end
  self:PlayAnimationForward(self.In)
end

function M:StopOpenIn()
  if IsValid(self.In) and self:IsAnimationPlaying(self.In) then
    self:StopAnimation(self.In)
  end
end

function M:ResetOpenIn()
  self:StopOpenIn()
  self.bCoreInPlayed = false
end

function M:SetCoreButtonText(Button, TextMapId)
  if not IsValid(Button) then
    return
  end
  if Button.SetText then
    Button:SetText(GText(TextMapId))
  elseif IsValid(Button.Text_Button) then
    Button.Text_Button:SetText(GText(TextMapId))
  end
end

function M:RefreshReceiveButton()
  local QuestData = self.QuestData
  local Runtime = QuestData and QuestData.Runtime
  local Config = QuestData and QuestData.Config
  local bShowGoto = QuestData and QuestData.IsUnlocked == true and (not Runtime or not Runtime.RewardsGot) and true ~= QuestData.CanGetReward and Config and Config.JumpUIId
  if IsValid(self.WS_Btn) then
    self.WS_Btn:SetActiveWidgetIndex(bShowGoto and CoreSwitchGoto or CoreSwitchReceive)
  end
  if bShowGoto then
    self:SetCoreButtonText(self.Btn_Goto, "UI_GameEvent_Goto")
    if IsValid(self.Btn_Goto) and self.Btn_Goto.ForbidBtn then
      self.Btn_Goto:ForbidBtn(false)
    end
    if not IsValid(self.WS_Btn) then
      self:SetCoreButtonText(self.Btn_Recive, "UI_GameEvent_Goto")
      if IsValid(self.Btn_Recive) and self.Btn_Recive.ForbidBtn then
        self.Btn_Recive:ForbidBtn(false)
      end
    end
    return
  end
  if not IsValid(self.Btn_Recive) then
    return
  end
  local TextMapId = "UI_GameEvent_ToBeFinished"
  local bForbidden = true
  if not QuestData or QuestData.IsUnlocked ~= true then
    TextMapId = "UI_GameEvent_TobeUnlock"
    bForbidden = true
  elseif Runtime and Runtime.RewardsGot then
    TextMapId = "UI_GameEvent_HasClaimed"
    bForbidden = true
  elseif QuestData.CanGetReward then
    TextMapId = "UI_GameEvent_ClaimReward"
    bForbidden = false
  end
  self:SetCoreButtonText(self.Btn_Recive, TextMapId)
  if self.Btn_Recive.ForbidBtn then
    self.Btn_Recive:ForbidBtn(bForbidden)
  end
end

function M:RefreshPhoto(ImagePath)
  self.PhotoLoadResourceID = nil
  if not ImagePath or "" == ImagePath then
    self:ClearPhoto()
    return
  end
  if not IsValid(self.Image_Photo) then
    return
  end
  local Handle = UE.UResourceLibrary.LoadObjectAsyncWithId(self, ImagePath, {
    self,
    M.OnPhotoLoadFinish
  })
  if Handle then
    self.PhotoLoadResourceID = Handle.ResourceID
    return
  end
  local Texture = LoadObject(ImagePath)
  if IsValid(Texture) then
    self:ApplyPhoto(Texture)
  end
end

function M:ClearPhoto()
  self.PhotoLoadResourceID = nil
  if not IsValid(self.Image_Photo) then
    return
  end
  self.Image_Photo:SetBrushFromTexture(nil)
end

function M:ApplyPhoto(Texture)
  if not IsValid(self.Image_Photo) then
    return
  end
  if not IsValid(Texture) then
    return
  end
  self.Image_Photo:SetBrushFromTexture(Texture)
end

function M:OnPhotoLoadFinish(Object, ResourceID)
  if not IsValid(self) then
    return
  end
  if self.PhotoLoadResourceID ~= ResourceID then
    return
  end
  if not IsValid(Object) then
    return
  end
  self:ApplyPhoto(Object)
end

function M:RefreshRewardList(QuestReward, bHasGot)
  if not IsValid(self.List_Reward) then
    return
  end
  self.List_Reward:ClearListItems()
  local RewardId
  if type(QuestReward) == "table" then
    RewardId = QuestReward[1]
  elseif type(QuestReward) == "number" then
    RewardId = QuestReward
  end
  local RewardData = RewardId and DataMgr.Reward and DataMgr.Reward[RewardId]
  if not RewardData or not RewardData.Id then
    return
  end
  for Index = 1, #RewardData.Id do
    local TableName = RewardData.Type and RewardData.Type[Index]
    local ItemId = RewardData.Id[Index]
    local ItemTable = TableName and DataMgr[TableName]
    local ItemData = ItemTable and ItemTable[ItemId]
    if ItemId and ItemData then
      local ItemContent = NewObject(UIUtils.GetCommonItemContentClass())
      ItemContent.Id = ItemId
      ItemContent.ItemType = TableName
      ItemContent.Rarity = ItemUtils.GetItemRarity(ItemId, TableName)
      ItemContent.Icon = ItemData.Icon
      ItemContent.Count = RewardUtils:GetCount(RewardData.Count and RewardData.Count[Index])
      ItemContent.bHasGot = bHasGot
      ItemContent.IsShowDetails = true
      ItemContent.ParentWidget = self
      self.List_Reward:AddItem(ItemContent)
    end
  end
end

function M:OnClickReceive()
  if not self.QuestData then
    return
  end
  if self.QuestData.IsUnlocked ~= true then
    return
  end
  local Runtime = self.QuestData.Runtime
  if Runtime and Runtime.RewardsGot then
    return
  end
  if self.QuestData.CanGetReward then
    local QuestId = self.QuestData.QuestId
    local OwnerWidget = self.QuestData.OwnerWidget
    DNASeasonQuestController:SendGetQuestReward(QuestId, function()
      if not IsValid(self) then
        return
      end
      if not IsValid(OwnerWidget) then
        return
      end
      OwnerWidget:RefreshQuestProgress()
    end, function()
      if not IsValid(OwnerWidget) then
        return
      end
      if OwnerWidget.FocusSelfForKeyboard then
        OwnerWidget:FocusSelfForKeyboard()
      end
      if OwnerWidget.RestoreGamepadFocusAfterRefresh then
        OwnerWidget:RestoreGamepadFocusAfterRefresh(QuestId)
      end
    end)
    return
  end
  local Config = self.QuestData.Config
  if Config and Config.JumpUIId then
    DNASeasonQuestController:JumpToQuestTarget(self.QuestData.QuestId)
  end
end

return M
