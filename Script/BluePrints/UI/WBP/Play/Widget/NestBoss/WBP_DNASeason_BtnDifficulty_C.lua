require("UnLua")
local DNASeasonUtils = require("Utils.DNASeasonUtils")
local SEASON_TIER_UI_NAME = "DNASeasonTier"
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Initialize(Initializer)
  self.TierId = nil
  self.Owner = nil
  self.ClickCallback = nil
end

function M:Construct()
  self.Btn_Click.OnClicked:Add(self, self.OnBtnClicked)
  self.Btn_Click.OnHovered:Add(self, self.OnHovered)
  self.Btn_Click.OnUnhovered:Add(self, self.OnUnhovered)
  self.Btn_Click.OnPressed:Add(self, self.OnPressed)
end

function M:Destruct()
  self.ClickCallback = nil
  self.Owner = nil
end

function M:Init(Params)
  Params = Params or {}
  self.Owner = Params.Owner
  self.ClickCallback = Params.ClickCallback
  self:SetTierId(DNASeasonUtils.GetCurrentTierId())
  self:InitGamePadKey(Params.GamePadKey)
end

function M:InitGamePadKey(GamePadKey)
  if not self.Controller or not GamePadKey then
    return
  end
  self.Controller:CreateCommonKey({
    KeyInfoList = {
      {Type = "Img", ImgShortPath = GamePadKey}
    }
  })
end

function M:SetGamePadKeyVisible(bVisible)
  if not self.Controller then
    return
  end
  self.Controller:SetVisibility(bVisible and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
end

function M:Trigger()
  self:OnBtnClicked()
end

function M:SetTierId(TierId)
  self.TierId = TierId
  if not self.Text_Content then
    return
  end
  if not TierId then
    self.Text_Content:SetText("")
    return
  end
  self.Text_Content:SetText(DNASeasonUtils.GetTierDifficultyText(TierId))
end

function M:OnBtnClicked()
  if self.ClickCallback then
    self.ClickCallback(self.Owner, self.TierId)
    return
  end
  UIManager(self):LoadUINew(SEASON_TIER_UI_NAME)
end

function M:OnHovered()
  self:PlayAnimation(self.Hover)
end

function M:OnUnhovered()
  self:PlayAnimation(self.UnHover)
end

function M:OnPressed()
  self:PlayAnimation(self.Press)
end

return M
