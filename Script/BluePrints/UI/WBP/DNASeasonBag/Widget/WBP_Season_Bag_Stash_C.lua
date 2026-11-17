require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local SeasonBagListUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagListUI")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local BagTabClickSoundEvent = "event:/ui/armory/click_level_02"

local function PlayBagTabClick(Receiver)
  AudioManager(Receiver):PlayUISound(Receiver, BagTabClickSoundEvent, nil, nil)
end

local BagTabIcons = {
  "/Game/UI/Texture/Dynamic/Atlas/Tab/T_Tab_Season_Equipment.T_Tab_Season_Equipment",
  "/Game/UI/Texture/Dynamic/Atlas/Tab/T_Tab_Phantom.T_Tab_Phantom",
  "/Game/UI/Texture/Dynamic/Atlas/Tab/T_Tab_Season_Inlay.T_Tab_Season_Inlay",
  "/Game/UI/Texture/Dynamic/Atlas/Tab/T_Tab_Item.T_Tab_Item"
}

function M:Initialize(Initializer)
  self.OwnerPanel, self.ContainerType, self.Cache, self.TabWidget = nil, nil, nil, nil
  self.Bindings, self.bRefreshing = {}, false
end

function M:Init(OwnerPanel, ContainerType)
  self:Detach()
  self.OwnerPanel, self.ContainerType = OwnerPanel, ContainerType or SeasonBagCommon.ContainerType.Bag
  self.Cache, self.TabWidget = SeasonBagListUI.New(self, "List_Item", OwnerPanel), SeasonBagUI.Get(self, "Tab")
  local bBag = self.ContainerType == SeasonBagCommon.ContainerType.Bag
  local Tabs = {}
  for _, Page in ipairs(SeasonBagController:GetModel():GetPages(self.ContainerType)) do
    Tabs[#Tabs + 1] = {
      Text = SeasonBagUI.Text(Page.Name),
      TabId = Page.PageIndex,
      IsLocked = not Page.bUnlocked,
      IconPath = bBag and BagTabIcons[Page.PageIndex] or nil
    }
  end
  self.bRefreshing = true
  local Keys
  if bBag then
    Keys = {
      LeftKey = "A",
      RightKey = "D",
      ChildWidgetBPPath = "/Game/UI/WBP/Common/Tab/Widget/WBP_Com_TabSubItem09.WBP_Com_TabSubItem09",
      SoundFunc = PlayBagTabClick,
      SoundFuncReceiver = self
    }
  end
  SeasonBagUI.InitTabs(self.TabWidget, Tabs, self, self.OnTabSelected, Keys)
  self.bRefreshing = false
  SeasonBagUI.BindNamed(self, "Btn_Sort", self.OnClickSort)
end

function M:Refresh(View, State)
  if not self.Cache then
    return
  end
  local PreviousPage = self.Cache.PageIndex
  self.bRefreshing = true
  SeasonBagListUI.Refresh(self.Cache, View, State, self, self.OnItemClicked)
  if IsValid(self.TabWidget) and self.TabWidget.SelectTab then
    for Index, Tab in ipairs(self.TabWidget.Tabs or {}) do
      if Tab.TabId == View.PageIndex then
        if self.TabWidget.CurrentTab ~= Index then
          self.TabWidget:SelectTab(Index)
        end
        break
      end
    end
  end
  local Page = SeasonBagController:GetModel():GetPage(self.ContainerType, View.PageIndex)
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Type"), SeasonBagUI.Text(Page and Page.Name))
  self.bRefreshing = false
  if nil ~= PreviousPage and PreviousPage ~= View.PageIndex and self.Change then
    self:PlayAnimation(self.Change)
  end
end

function M:ForEachSelectionContent(State, Visitor)
  SeasonBagListUI.ForEachSelectionContent(self.Cache, State, Visitor)
end

function M:OnTabSelected(TabWidget, Tab)
  if self.bRefreshing or not Tab then
    return
  end
  local Page = SeasonBagController:GetModel():GetPage(self.ContainerType, Tab.TabId)
  local Ok, Reason
  if Page and not Page.bUnlocked and not Page.bCanUnlock then
    Ok, Reason = false, SeasonBagCommon.Reason.StashLocked
  else
    Ok, Reason = SeasonBagController:SelectPage(self.ContainerType, Tab.TabId)
  end
  if self.OwnerPanel then
    self.OwnerPanel:ReportRequestResult(Ok, Reason)
  end
end

function M:OnItemClicked(Info)
  if self.OwnerPanel then
    return self.OwnerPanel:OnItemClicked(Info)
  end
end

function M:OnClickSort()
  if self.OwnerPanel then
    return self.OwnerPanel:ReportRequestResult(SeasonBagController:RequestSort(self.ContainerType, self.Cache and self.Cache.PageIndex))
  end
end

function M:Detach()
  SeasonBagUI.UnbindAll(self)
  SeasonBagUI.UnbindTabs(self.TabWidget)
  SeasonBagListUI.Clear(self.Cache)
  self.OwnerPanel, self.Cache, self.TabWidget = nil, nil, nil
end

function M:Destruct()
  self:Detach()
  self.ContainerType, self.Bindings, self.bRefreshing = nil, nil, nil
end

return M
