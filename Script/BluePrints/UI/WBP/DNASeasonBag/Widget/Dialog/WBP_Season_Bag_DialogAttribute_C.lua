require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local DetailModel = require("BluePrints.UI.WBP.DNASeasonBag.Model.DNASeasonBagDetailModel")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.Dialog.WBP_Season_Bag_DialogBase_C")
M.PanelType = "Attribute"

function M:Initialize(Initializer)
  M.Super.Initialize(self, Initializer)
  self.TabIndex, self.bRefreshing = 1, false
end

local function BuildListOf(Dialog)
  return SeasonBagUI.Get(SeasonBagUI.Get(Dialog, "MainChar_Attribute"), "BuildList")
end

function M:BindControls()
  local Tab = SeasonBagUI.Get(self, "Tab")
  self.bRefreshing = true
  SeasonBagUI.InitTabs(Tab, {
    {
      Text = GText("UI_SeasonBag_Tab_EquipBuff"),
      TabId = 1
    },
    {
      Text = GText("UI_SeasonBag_Tab_CharAttr"),
      TabId = 2
    }
  }, self, self.OnTabSelected, SeasonBagUI.TabKeys)
  if IsValid(Tab) then
    Tab:SelectTab(self.TabIndex)
  end
  self.bRefreshing = false
end

function M:RefreshContent(View)
  M.Super.RefreshContent(self, View)
  local Rows = View.Attributes
  if 1 == self.TabIndex then
    Rows = View.EquipmentAttributes
  end
  self.bHasContent = #(Rows or {}) > 0
  local Equipment, Character = SeasonBagUI.Get(self, "Equipment_Buff"), SeasonBagUI.Get(self, "MainChar_Attribute")
  if IsValid(Equipment) and Equipment.Init then
    Equipment:Init(View)
  end
  if IsValid(Character) and Character.Init then
    Character:Init(View, self)
  end
  local Page = 1 == self.TabIndex and Equipment or Character
  if 1 == self.TabIndex and not self.bHasContent then
    Page = SeasonBagUI.Get(self, "Empty")
    SeasonBagUI.SetText(SeasonBagUI.Get(Page, "Text_Empty"), GText("UI_SeasonBag_EquipBuff_Empty"))
  end
  SeasonBagUI.Switch(SeasonBagUI.Get(self, "WS_Info"), Page)
  self:RefreshGamepadHints()
end

function M:OnSquadSelected(Index)
  DetailModel.SelectSquad(SeasonBagController:GetModel():GetAvatar(), Index)
  self:Refresh()
end

function M:OnTabSelected(Widget, Tab)
  if self.bRefreshing or not Tab then
    return
  end
  self.TabIndex = Tab.TabId
  local Builds = BuildListOf(self)
  if 2 ~= self.TabIndex and IsValid(Builds) and Builds.bExpand then
    Builds:Fold()
  end
  self:Refresh()
end

function M:OnContentKeyDown(MyGeometry, InKeyEvent)
  local Builds = 2 == self.TabIndex and BuildListOf(self) or nil
  if IsValid(Builds) and Builds:OnPopupKeyDown(InKeyEvent) then
    return true
  end
  return SeasonBagUI.HandleTabKey(SeasonBagUI.Get(self, "Tab"), InKeyEvent)
end

function M:OnContentKeyUp(MyGeometry, InKeyEvent)
  local Builds = 2 == self.TabIndex and BuildListOf(self) or nil
  return IsValid(Builds) and Builds:OnPopupKeyUp(InKeyEvent) or false
end

function M:OnContentAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  local Builds = BuildListOf(self)
  if IsValid(Builds) and Builds.bExpand then
    return
  end
  local Page = SeasonBagUI.Get(self, 1 == self.TabIndex and "Equipment_Buff" or "MainChar_Attribute")
  if SeasonBagUI.IsScrollStick(InAnalogInputEvent) and IsValid(Page) and Page.ScrollByGamepad then
    Page:ScrollByGamepad(InAnalogInputEvent)
  end
end

function M:InitGamepadView()
  local Builds = BuildListOf(self)
  if IsValid(Builds) then
    Builds:Reset()
  end
  self:FocusPopup()
  self:RefreshGamepadHints()
end

M.InitKeyboardView = M.InitGamepadView

local function HintParams(Key, TextKey)
  return {
    KeyInfoList = {
      {Type = "Img", ImgShortPath = Key}
    },
    Desc = GText(TextKey)
  }
end

function M:RefreshGamepadHints()
  local Builds = BuildListOf(self)
  local bSquad = 2 == self.TabIndex and IsValid(Builds) and Builds.bHasSquads == true or false
  local bExpand = bSquad and true == Builds.bExpand
  local bGamepad = UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad
  local bScroll, bExpandKey, bConfirm = true == self.bHasContent and not bExpand, bSquad and bGamepad, bExpand and bGamepad
  local State = tostring(bScroll) .. "," .. tostring(bExpandKey) .. "," .. tostring(bConfirm)
  if State ~= self.HintState then
    self.HintState = State
    self:ShowGamepadScrollBtn(false)
    self:HideGamepadShortcut(self.ExpandHint)
    self:HideGamepadShortcut(self.ConfirmHint)
    self:ShowGamepadScrollBtn(bScroll)
    self.ExpandHint = bExpandKey and self:ShowGamepadShortcutBtn(HintParams("Menu", "UI_CTL_Squad_Expand")) or nil
    self.ConfirmHint = bConfirm and self:ShowGamepadShortcutBtn(HintParams("A", "UI_SQUAD_SELECT_CONFIRM")) or nil
  end
  if bConfirm ~= (true == self.bFoldText) then
    self.bFoldText = bConfirm
    self:ChangeCloseShortKeyText(GText(bConfirm and "UI_SQUAD_SELECT_FOLD" or "UI_Controller_Close"))
  end
end

function M:FocusPopup()
  SeasonBagUI.FocusPopup(self)
end

function M:Detach()
  SeasonBagUI.UnbindTabs(SeasonBagUI.Get(self, "Tab"))
  M.Super.Detach(self)
end

function M:Destruct()
  M.Super.Destruct(self)
  self.TabIndex, self.bRefreshing, self.bHasContent = nil, nil, nil
  self.HintState, self.ExpandHint, self.ConfirmHint, self.bFoldText = nil, nil, nil, nil
end

return M
