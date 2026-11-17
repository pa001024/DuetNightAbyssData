require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.Dialog.WBP_Season_Bag_DialogBase_C")
M.PanelType = "Phantom"

function M:Initialize(Initializer)
  M.Super.Initialize(self, Initializer)
  self.SelectedTab, self.bRefreshing, self.TabsKey = nil, false, nil
end

function M:RefreshContent(View)
  M.Super.RefreshContent(self, View)
  local Tabs, Selected, SelectedIndex, Keys = {}, nil, 1, {}
  for Index, Tab in ipairs(View.Tabs or {}) do
    Tabs[#Tabs + 1] = {
      Text = Tab.Text,
      TabId = Tab.TabId
    }
    Keys[#Keys + 1] = tostring(Tab.TabId) .. "=" .. tostring(Tab.Text)
    if Tab.TabId == self.SelectedTab then
      Selected, SelectedIndex = Tab, Index
    end
  end
  Selected = Selected or View.Tabs and View.Tabs[1]
  self.SelectedTab = Selected and Selected.TabId
  local Tab, TabsKey = SeasonBagUI.Get(self, "Tab"), table.concat(Keys, ",")
  if TabsKey ~= self.TabsKey then
    self.bRefreshing = true
    SeasonBagUI.InitTabs(Tab, Tabs, self, self.OnTabSelected, SeasonBagUI.TabKeys)
    if IsValid(Tab) and #Tabs > 0 then
      Tab:SelectTab(SelectedIndex)
    end
    self.bRefreshing = false
    self.TabsKey = TabsKey
  end
  local List, Attributes = SeasonBagUI.Get(self, "List_Attribute"), Selected and Selected.Attributes or {}
  if IsValid(List) then
    SeasonBagUI.Show(List, true, true)
    List:ClearListItems()
    for _, Attribute in ipairs(Attributes) do
      List:AddItem(SeasonBagUI.Content({Attribute = Attribute}))
    end
    SeasonBagUI.RequestAttributeEmptyFill(self, #Attributes)
  end
  local Empty = SeasonBagUI.Get(self, "Empty")
  if 0 == #Attributes then
    SeasonBagUI.SetText(SeasonBagUI.Get(Empty, "Text_Empty"), GText("UI_SeasonBag_EquipBuff_Empty"))
  end
  SeasonBagUI.Switch(SeasonBagUI.Get(self, "WS_Type"), #Attributes > 0 and List or Empty)
  self:ShowGamepadScrollBtn(#Attributes > 0)
end

function M:CreateAttributeEmptyContent()
  return SeasonBagUI.CreateEmptyAttributeContent()
end

function M:OnTabSelected(Widget, Tab)
  if not self.bRefreshing and Tab then
    self.SelectedTab = Tab.TabId
    self:Refresh()
  end
end

function M:OnContentKeyDown(MyGeometry, InKeyEvent)
  return SeasonBagUI.HandleTabKey(SeasonBagUI.Get(self, "Tab"), InKeyEvent)
end

function M:OnContentAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  if SeasonBagUI.IsScrollStick(InAnalogInputEvent) then
    SeasonBagUI.ScrollListByStick(SeasonBagUI.Get(self, "List_Attribute"), InAnalogInputEvent)
  end
end

function M:InitGamepadView()
  SeasonBagUI.FocusPopup(self)
end

M.InitKeyboardView = M.InitGamepadView

function M:Detach()
  SeasonBagUI.UnbindTabs(SeasonBagUI.Get(self, "Tab"))
  M.Super.Detach(self)
end

function M:Destruct()
  local List = SeasonBagUI.Get(self, "List_Attribute")
  if IsValid(List) and List.OnCreateEmptyContent then
    List.OnCreateEmptyContent:Unbind()
  end
  M.Super.Destruct(self)
  self.SelectedTab, self.bRefreshing, self.TabsKey = nil, nil, nil
end

return M
