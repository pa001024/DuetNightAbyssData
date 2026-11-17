require("UnLua")
local EMCache = require("EMCache.EMCache")
local GText = _ENV.GText
local M = Class({
  "BluePrints.UI.BP_EMUserWidget_C"
})

function M:Initialize(Initializer)
  self.Parent = nil
  self.Config = nil
  self.LockTips = nil
  self.bIsOn = false
  self.bShownIsOn = false
  self.bLocked = false
end

function M:Construct()
  self.Btn_Click.OnClicked:Add(self, self.OnClicked)
  self.Btn_Click.OnHovered:Add(self, self.OnHovered)
  self.Btn_Click.OnUnhovered:Add(self, self.OnUnhovered)
  if self.Key_01 then
    self.Key_01:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

local function ResolveText(Text)
  if not Text or "" == Text then
    return ""
  end
  local Translated = GText(Text)
  if Translated and "" ~= Translated and Translated ~= Text then
    return Translated
  end
  return Text
end

function M:SetConfig(Config)
  self.Config = Config or {}
  self.LockTips = self.Config.LockTips
  local bIsOn = false
  if self.Config.CacheKey then
    bIsOn = EMCache:Get(self.Config.CacheKey, true) or false
  end
  self:SetIsOn(bIsOn, false)
  return self
end

function M:SetIsOn(bIsOn, bNormalSpeed)
  self.bIsOn = bIsOn and true or false
  self:RefreshView()
  if self.bShownIsOn == self.bIsOn then
    return
  end
  if bNormalSpeed then
    self:PlaySwitchAnim(self.bIsOn)
  elseif self.Switch then
    if self.bIsOn then
      self:PlayAnimationForward(self.Switch, 100)
    else
      self:PlayAnimationReverse(self.Switch, 100)
    end
  end
  self.bShownIsOn = self.bIsOn
end

function M:PlaySwitchAnim(bIsOn)
  if not self.Switch then
    return
  end
  self:StopAnimation(self.Switch)
  if bIsOn then
    self:PlayAnimationForward(self.Switch)
  else
    self:PlayAnimationReverse(self.Switch)
  end
end

function M:GetIsOn()
  return self.bIsOn == true
end

function M:RefreshView()
  local Config = self.Config or {}
  local Title = self.bIsOn and Config.TextOn or Config.TextOff
  self.bLocked = Config.OnCheckLocked and Config.OnCheckLocked(self.bIsOn) and true or false
  if self.Text_TabTitleNormal then
    self.Text_TabTitleNormal:SetText(ResolveText(Title))
  end
  if self.Image_Lock then
    self.Image_Lock:SetVisibility(self.bLocked and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
  if self.Text_Tips then
    self.Text_Tips:SetText(self.LockTips or GText("Raid_Season_Floor_More"))
  end
  self:SetTipsVisible(false)
end

function M:Toggle()
  if self.bLocked then
    self:SetTipsVisible(true)
    return
  end
  self.bIsOn = not self.bIsOn
  if self.Config and self.Config.CacheKey then
    EMCache:Set(self.Config.CacheKey, self.bIsOn)
  end
  self:RefreshView()
  if self.Config and self.Config.OnChanged then
    self.Config.OnChanged(self.bIsOn)
  else
    self:SetIsOn(self.bIsOn, true)
  end
end

function M:SetTipsVisible(bVisible)
  if not self.Group_Tips then
    return
  end
  self.Group_Tips:SetVisibility(bVisible and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  if bVisible then
    self:PlayAnimation(self.Tips_In_Out)
    self:PlayAnimation(self.Tips_Loop)
  elseif self.Tips_Loop then
    self:StopAnimation(self.Tips_Loop)
  end
end

function M:InitGamepadKey()
  if not self.Key_01 or not self.Key_01.CreateCommonKey then
    return
  end
  self.Key_01:CreateCommonKey({
    KeyInfoList = {
      {
        Type = "Img",
        ImgShortPath = UIConst.GamePadImgKey.LeftShoulder
      }
    }
  })
  self.Key_01:SetVisibility(UIConst.VisibilityOp.Collapsed)
end

function M:SetGamepadKeyVisible(bVisible)
  if not self.Key_01 then
    return
  end
  self.Key_01:SetVisibility(bVisible and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
end

function M:OnClicked()
  self:Toggle()
end

function M:OnHovered()
  if self.Hover then
    self:PlayAnimation(self.Hover)
  end
  if self.bLocked then
    self:SetTipsVisible(true)
  end
end

function M:OnUnhovered()
  if self.UnHover then
    self:PlayAnimation(self.UnHover)
  end
  self:SetTipsVisible(false)
end

function M:Destruct()
  if self.Btn_Click then
    self.Btn_Click.OnClicked:Remove(self, self.OnClicked)
    self.Btn_Click.OnHovered:Remove(self, self.OnHovered)
    self.Btn_Click.OnUnhovered:Remove(self, self.OnUnhovered)
  end
  self.Parent = nil
  self.Config = nil
end

return M
