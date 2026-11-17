require("UnLua")
local UIUtils = require("Utils.UIUtils")
local GText = _ENV.GText
local string_format = string.format
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C"
})
M.FloorTextKey = "Raid_Season_Floor_UI_Floor"

function M:Initialize(Initializer)
  self.Owner = nil
  self.OnClicked = nil
  self.FloorNum = 0
end

function M:Construct()
  if IsValid(self.Btn_Click) then
    self.Btn_Click.OnClicked:Add(self, self.OnClicked_JumpFloor)
  else
    DebugPrint("[SeasonAbyss] 跳层按钮缺 Btn_Click，点击不可用")
  end
  self:InitControllerJump()
  self:SetControllerJumpVisible(UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad)
  self:RefreshFloorText()
end

function M:Destruct()
  if IsValid(self.Btn_Click) then
    self.Btn_Click.OnClicked:Remove(self, self.OnClicked_JumpFloor)
  end
  self.Owner = nil
  self.OnClicked = nil
end

function M:Init(Owner, OnClicked)
  self.Owner = Owner
  self.OnClicked = OnClicked
  self:RefreshFloorText()
end

function M:OnClicked_JumpFloor()
  if self.OnClicked then
    self.OnClicked(self.Owner)
  end
end

function M:SetFloorNum(FloorNum)
  self.FloorNum = tonumber(FloorNum) or 0
  self:RefreshFloorText()
end

function M:IsClickable()
  return (self.FloorNum or 0) > 0
end

function M:RefreshFloorText()
  if not IsValid(self.Text_Button) then
    return
  end
  local FloorNum = self.FloorNum or 0
  if FloorNum <= 0 then
    self.Text_Button:SetText("")
    return
  end
  self.Text_Button:SetText(string_format(GText(M.FloorTextKey), FloorNum))
end

function M:InitControllerJump()
  if not IsValid(self.Controller_Jump) then
    return
  end
  self.Controller_Jump:CreateCommonKey({
    KeyInfoList = {
      {
        Type = "Img",
        ImgShortPath = UIConst.GamePadImgKey.DPadLeft
      }
    },
    bLongPress = true,
    bButton = true
  })
end

function M:SetControllerJumpVisible(bGamepad)
  bGamepad = true == bGamepad
  if IsValid(self.WS_Key) and self.WS_Key:GetNumWidgets() > 1 then
    self.WS_Key:SetActiveWidgetIndex(bGamepad and 1 or 0)
  end
  if IsValid(self.Controller_Jump) then
    self.Controller_Jump:SetVisibility(bGamepad and UIConst.VisibilityOp.HitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
end

function M:StartGamepadLongPress()
  if IsValid(self.Controller_Jump) then
    self.Controller_Jump:OnButtonPressed()
  end
end

function M:StopGamepadLongPress()
  if IsValid(self.Controller_Jump) then
    self.Controller_Jump:OnButtonReleased()
  end
end

return M
