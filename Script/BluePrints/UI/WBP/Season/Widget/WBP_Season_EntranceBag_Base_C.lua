require("UnLua")
local DNASeasonUtils = require("Utils.DNASeasonUtils")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
M.ButtonCandidateNames = {
  "Btn_Click",
  "Btn_Img",
  "Btn_Entrance",
  "Btn",
  "Button",
  "WBP_Com_BtnImg01"
}
M.ReddotCandidateNames = {
  "Reddot",
  "RedDot",
  "Img_Reddot",
  "Panel_Reddot",
  "HB_Reddot",
  "Reddot_New"
}
M.TitleTextKey = "UI_Season_Bag_Title"

function M:Initialize(Initializer)
  self.EnterButton = nil
  self.ClickButton = nil
  self.ReddotWidget = nil
  self.GamepadKeyWidget = nil
  self.GamepadKeySwitcher = nil
  self.GamepadKeyPageIndex = nil
  self.bHostAllowGamePadKey = true
  self.bReddotMissing = false
  self.bReddotMissingLogged = false
end

function M:Construct()
  self.EnterButton, self.ClickButton = self:FindEnterButton()
  if not self.ClickButton then
    DebugPrint("[SeasonEntranceBag] 未找到可点击的按钮控件，请在 M.ButtonCandidateNames 里补控件名")
  else
    self.ClickButton.OnClicked:Add(self, self.OnClicked)
  end
  self:ApplyTitleText()
  self.ReddotWidget = nil
  self.bReddotMissing = false
  self.GamepadKeyWidget = nil
  self.GamepadKeySwitcher = nil
  self.GamepadKeyPageIndex = nil
  self:InitGamepadKey()
  self:RefreshTempBagReddot()
end

local function ContainsWidget(Root, Target)
  if not IsValid(Root) or not IsValid(Target) then
    return false
  end
  if Root == Target then
    return true
  end
  local SubRoot = Root.WidgetTree and Root.WidgetTree.RootWidget or nil
  if IsValid(SubRoot) and SubRoot ~= Root and ContainsWidget(SubRoot, Target) then
    return true
  end
  local Count = Root.GetChildrenCount and Root:GetChildrenCount() or 0
  for Index = 0, Count - 1 do
    if ContainsWidget(Root:GetChildAt(Index), Target) then
      return true
    end
  end
  return false
end

function M:FindGamepadKeyWidget()
  if IsValid(self.GamepadKeyWidget) then
    return self.GamepadKeyWidget
  end
  local Widget = self.Key_Controller
  if not IsValid(Widget) and IsValid(self.EnterButton) then
    Widget = self.EnterButton.Key_Controller
  end
  if not IsValid(Widget) then
    Widget = self:FindWidgetByNameInTree("Key_Controller")
  end
  if IsValid(Widget) then
    self.GamepadKeyWidget = Widget
    DebugPrint("[SeasonEntranceBag][BagKey] FindGamepadKeyWidget 命中:", Widget:GetName(), "Visibility:", Widget:GetVisibility(), "Class:", Widget:GetClass():GetName())
  else
    DebugPrint("[SeasonEntranceBag][BagKey] FindGamepadKeyWidget 未找到 Key_Controller")
  end
  return Widget
end

function M:FindGamepadKeySwitcher()
  if IsValid(self.GamepadKeySwitcher) then
    return self.GamepadKeySwitcher
  end
  local Switcher = self.WS_Controller
  if not IsValid(Switcher) then
    Switcher = self:FindWidgetByNameInTree("WS_Controller")
  end
  if IsValid(Switcher) then
    self.GamepadKeySwitcher = Switcher
  end
  return Switcher
end

function M:SwitchGamepadKeyPage(bShow)
  local Switcher = self:FindGamepadKeySwitcher()
  if not IsValid(Switcher) or not Switcher.SetActiveWidgetIndex then
    return false
  end
  local PageIndex = self.GamepadKeyPageIndex
  if nil == PageIndex then
    local KeyWidget = self:FindGamepadKeyWidget()
    if not IsValid(KeyWidget) then
      return false
    end
    local Count = Switcher.GetNumWidgets and Switcher:GetNumWidgets() or 0
    for Index = 0, Count - 1 do
      local Page = Switcher:GetWidgetAtIndex(Index)
      if IsValid(Page) and ContainsWidget(Page, KeyWidget) then
        PageIndex = Index
        break
      end
    end
    self.GamepadKeyPageIndex = PageIndex
    DebugPrint(string.format("[SeasonEntranceBag] WS_Controller 共 %d 页，按键提示在第 %s 页", Count, nil ~= PageIndex and tostring(PageIndex) or "（没找到）"))
  end
  if nil == PageIndex then
    return false
  end
  Switcher:SetActiveWidgetIndex(bShow and PageIndex or 0)
  return true
end

function M:InitGamepadKey()
  local Widget = self:FindGamepadKeyWidget()
  if not IsValid(Widget) then
    DebugPrint("[SeasonEntranceBag] 没找到 Key_Controller，手柄按键提示无法显示（请确认蓝图里有该控件）")
    return
  end
  if Widget.CreateCommonKey then
    Widget:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.DPadUp
        }
      },
      bLongPress = true
    })
    DebugPrint("[SeasonEntranceBag][BagKey] InitGamepadKey 已创建 ShortPath:", tostring(Widget.KeyInfoList and Widget.KeyInfoList[1] and Widget.KeyInfoList[1].ImgShortPath), "ImgPath:", tostring(Widget.ImgPath))
  end
  self:SetGamePadKeyVisible(UIUtils.IsGamepadInput())
end

function M:SetGamePadKeyVisible(bVisible)
  local Widget = self:FindGamepadKeyWidget()
  if not IsValid(Widget) then
    return
  end
  local bShow = true == bVisible and self.bHostAllowGamePadKey ~= false
  self:SwitchGamepadKeyPage(bShow)
  local BagIcon = self.Icon_Bag
  if not IsValid(BagIcon) then
    BagIcon = self:FindWidgetByNameInTree("Icon_Bag")
  end
  if IsValid(BagIcon) then
    BagIcon:SetVisibility(bShow and UIConst.VisibilityOp.Collapsed or UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  Widget:SetVisibility(bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  DebugPrint("[SeasonEntranceBag][BagKey] SetGamePadKeyVisible 请求:", bVisible, "HostAllow:", tostring(self.bHostAllowGamePadKey), "结果:", Widget:GetVisibility())
end

function M:SetHostAllowGamePadKey(bAllow)
  self.bHostAllowGamePadKey = true == bAllow
  if not self.bHostAllowGamePadKey then
    self:SetGamePadKeyVisible(false)
  else
    self:SetGamePadKeyVisible(UIUtils.IsGamepadInput())
  end
end

function M:RefreshTempBagReddot(bShow)
  if nil == bShow then
    bShow = DNASeasonUtils.IsTempBackpackHasItem()
  end
  local Widget = self:FindReddotWidget()
  if not IsValid(Widget) then
    return
  end
  Widget:SetVisibility(bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
end

function M:FindReddotWidget()
  if IsValid(self.ReddotWidget) then
    return self.ReddotWidget
  end
  if self.bReddotMissing then
    return nil
  end
  self.ReddotWidget = nil
  for _, Name in ipairs(M.ReddotCandidateNames) do
    local Widget = self:GetWidget(Name)
    if IsValid(Widget) then
      self.ReddotWidget = Widget
      DebugPrint("[SeasonEntranceBag] 红点控件命中入口自身变量：" .. Name)
      return Widget
    end
  end
  if IsValid(self.EnterButton) then
    for _, Name in ipairs(M.ReddotCandidateNames) do
      local Widget = self.EnterButton[Name]
      if IsValid(Widget) then
        self.ReddotWidget = Widget
        DebugPrint("[SeasonEntranceBag] 红点控件命中按钮内部变量：" .. Name)
        return Widget
      end
    end
  end
  for _, Name in ipairs(M.ReddotCandidateNames) do
    local Widget = self:FindWidgetByNameInTree(Name)
    if IsValid(Widget) then
      self.ReddotWidget = Widget
      DebugPrint("[SeasonEntranceBag] 红点控件命中控件树（非具名变量，建议 GUI 勾上 Is Variable）：" .. Name)
      return Widget
    end
  end
  if not self.bReddotMissingLogged then
    self.bReddotMissingLogged = true
    DebugPrint("[SeasonEntranceBag] 入口与按钮内部都没有红点控件（候选名见 M.ReddotCandidateNames）——" .. "临时背包红点只走了逻辑、没有视觉；请确认控件名，或把名字加进候选表")
  end
  self.bReddotMissing = true
  return nil
end

function M:FindWidgetByNameInTree(Name)
  local Root = self.WidgetTree and self.WidgetTree.RootWidget or nil
  if not IsValid(Root) then
    return nil
  end
  
  local function Walk(Node)
    if not IsValid(Node) then
      return nil
    end
    if Node.GetName and Node:GetName() == Name then
      return Node
    end
    local SubRoot = Node.WidgetTree and Node.WidgetTree.RootWidget or nil
    if IsValid(SubRoot) and SubRoot ~= Node then
      local Found = Walk(SubRoot)
      if Found then
        return Found
      end
    end
    local Count = Node.GetChildrenCount and Node:GetChildrenCount() or 0
    for Index = 0, Count - 1 do
      local Found = Walk(Node:GetChildAt(Index))
      if Found then
        return Found
      end
    end
    return nil
  end
  
  return Walk(Root)
end

function M:GetTitleText()
  local Text = GText(M.TitleTextKey)
  if Text and "" ~= Text and Text ~= M.TitleTextKey then
    return Text
  end
  return M.TitleTextKey
end

function M:ApplyTitleText()
  local Title = self:GetTitleText()
  local Candidates = {
    "Text",
    "Text_Build",
    "Text_Name",
    "Text_Title"
  }
  for _, Name in ipairs(Candidates) do
    local Widget = self:GetWidget(Name)
    if IsValid(Widget) and Widget.SetText then
      Widget:SetText(Title)
      return
    end
  end
  local TextBlock = self:FindFirstTextBlock()
  if IsValid(TextBlock) then
    TextBlock:SetText(Title)
    return
  end
  DebugPrint("[SeasonEntranceBag] 未找到文本控件，文案未设置:", Title)
end

function M:GetWidget(Name)
  local Widget = self[Name]
  if IsValid(Widget) then
    return Widget
  end
  return nil
end

function M:FindFirstTextBlock()
  local Root = self.WidgetTree and self.WidgetTree.RootWidget or nil
  if not Root then
    return nil
  end
  local KismetSystem = UE4.UKismetSystemLibrary
  
  local function Walk(Node)
    if not IsValid(Node) then
      return nil
    end
    if Node.SetText and Node:GetClass():GetName() == "TextBlock" then
      return Node
    end
    local Count = Node.GetChildrenCount and Node:GetChildrenCount() or 0
    for Index = 0, Count - 1 do
      local Found = Walk(Node:GetChildAt(Index))
      if Found then
        return Found
      end
    end
    return nil
  end
  
  return Walk(Root)
end

function M:FindEnterButton()
  for _, Name in ipairs(M.ButtonCandidateNames) do
    local Widget = self:GetWidget(Name)
    if IsValid(Widget) then
      if Widget.OnClicked then
        return Widget, Widget
      end
      local ButtonArea = Widget.Button_Area
      if IsValid(ButtonArea) and ButtonArea.OnClicked then
        return Widget, ButtonArea
      end
    end
  end
  return nil, nil
end

function M:OnClicked()
  if self.ClickSoundPath then
    AudioManager(self):PlayUISound(self, self.ClickSoundPath, nil, nil)
  end
  local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
  local BagView, Reason = SeasonBagController:OpenBag({}, self)
  if not BagView then
    DebugPrint("[SeasonEntranceBag] 打开赛季背包失败:", Reason)
  end
end

function M:Destruct()
  if IsValid(self.ClickButton) then
    self.ClickButton.OnClicked:Remove(self, self.OnClicked)
  end
  self.ClickButton = nil
  self.EnterButton = nil
end

return M
