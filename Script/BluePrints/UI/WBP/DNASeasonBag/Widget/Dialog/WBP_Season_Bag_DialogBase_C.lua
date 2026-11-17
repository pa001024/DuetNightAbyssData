require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local M = Class("BluePrints.UI.UI_PC.Common.Common_Dialog.Common_Dialog_ContentBase")

function M:Initialize(Initializer)
  self.Panel, self.PopupOwner, self.Bindings, self.bAttached, self.CurrentView = nil, nil, {}, false, nil
end

function M:PreInitContent(Params, PopupData, Owner)
  self:Detach()
  M.Super.PreInitContent(self, Params, PopupData, Owner)
  local Config = Params.ConfigData or {}
  self.Panel, self.PopupOwner, self.DetailContext = Config.Panel or self.PanelType, Owner, Config.DetailContext
  if Config.Controller ~= SeasonBagController then
    return
  end
  SeasonBagController:RegisterEvent(self)
  self.bAttached = true
end

function M:InitContent(Params, PopupData, Owner)
  M.Super.InitContent(self, Params, PopupData, Owner)
  SeasonBagUI.UnbindAll(self)
  self:BindControls()
  self:Refresh()
end

function M:FocusListEntryAt(Index)
  local List = self.ListEntry or SeasonBagUI.Get(self, "List_Entry")
  if not (IsValid(List) and IsValid(self.PopupOwner) and UIUtils.HasAnyFocus(self.PopupOwner)) or not UIUtils.IsGamepadInput() then
    return
  end
  local ItemCount = List:GetNumItems()
  if ItemCount <= 0 then
    return
  end
  Index = math.max(0, math.min(Index or 0, ItemCount - 1))
  local Content = List:GetItemAt(Index)
  if not Content then
    return
  end
  if List.BP_SetSelectedItem then
    List:BP_SetSelectedItem(Content)
  end
  if List.NavigateToIndex then
    List:NavigateToIndex(Index)
  end
  local FocusTimer = "SeasonBagDialog_InitialListFocus"
  local RetryTimer = "SeasonBagDialog_InitialListFocusRetry"
  self:RemoveTimer(FocusTimer)
  self:RemoveTimer(RetryTimer)
  
  local function TryFocus(bRetry)
    if not (IsValid(self) and IsValid(self.PopupOwner) and UIUtils.HasAnyFocus(self.PopupOwner)) or not UIUtils.IsGamepadInput() then
      return
    end
    local CurrentList = self.ListEntry or SeasonBagUI.Get(self, "List_Entry")
    if not IsValid(CurrentList) or CurrentList:GetNumItems() <= Index or CurrentList:GetItemAt(Index) ~= Content then
      return
    end
    local Entry = UE4.URuntimeCommonFunctionLibrary.GetEntryWidgetFromItem(CurrentList, Index)
    if IsValid(Entry) and Entry.Content == Content then
      Entry:SetFocus()
      self.bInitialFocusPending = false
      return
    end
    if bRetry then
      if CurrentList.NavigateToIndex then
        CurrentList:NavigateToIndex(Index)
      end
      if CurrentList.BP_ScrollItemIntoView then
        CurrentList:BP_ScrollItemIntoView(Content)
      end
      self:AddTimer(0.01, function()
        TryFocus(false)
      end, false, 0, RetryTimer)
    end
  end
  
  self:AddTimer(0.01, function()
    TryFocus(true)
  end, false, 0, FocusTimer)
end

function M:RememberSelectedListItem(Item)
  local List = self.ListEntry or SeasonBagUI.Get(self, "List_Entry")
  local Content = IsValid(Item) and Item.Content or nil
  if not (IsValid(List) and Content) or not List.GetIndexForItem then
    return
  end
  local Index = List:GetIndexForItem(Content)
  if type(Index) == "number" and Index >= 0 then
    self.SelectedIndex = Index
  end
end

function M:GetDesiredListEntryFocus()
  local List = self.ListEntry or SeasonBagUI.Get(self, "List_Entry")
  if not IsValid(List) then
    return nil
  end
  local ItemCount = List:GetNumItems()
  if ItemCount <= 0 then
    return nil
  end
  local Index = self.bInitialFocusPending and self.InitialSelectedIndex or self.SelectedIndex or 0
  Index = math.max(0, math.min(Index, ItemCount - 1))
  local Content = List:GetItemAt(Index)
  local Entry = UE4.URuntimeCommonFunctionLibrary.GetEntryWidgetFromItem(List, Index)
  if IsValid(Entry) and Entry.Content == Content then
    return Entry
  end
  self:FocusListEntryAt(Index)
  return nil
end

function M:BindControls()
end

function M:Refresh()
  if not self.bAttached then
    return
  end
  self.CurrentView = SeasonBagController:GetModel():GetDetailView(self.Panel, SeasonBagController:GetState(), self.DetailContext)
  self:RefreshContent(self.CurrentView)
end

function M:RefreshContent(View)
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Tip"), View.Reason)
end

function M:ReportRequestResult(Ok, Reason, TextArg)
  local Main = SeasonBagController.BagView
  if IsValid(Main) then
    Main:ReportRequestResult(Ok, Reason, TextArg)
  end
  return Ok, Reason, TextArg
end

function M:NotifyOnDataChanged()
  self:Refresh()
end

function M:NotifyOnStateChanged()
  self:Refresh()
end

function M:NotifyOnOperationFinished(Operation, Ret)
  self:Refresh()
end

function M:Detach()
  self:RemoveTimer("SeasonBagDialog_InitialListFocus")
  self:RemoveTimer("SeasonBagDialog_InitialListFocusRetry")
  if self.bAttached then
    SeasonBagController:UnRegisterEvent(self)
  end
  self.bAttached = false
  self.SelectedIndex, self.InitialSelectedIndex, self.bInitialFocusPending = nil, nil, nil
  SeasonBagUI.UnbindAll(self)
end

function M:Destruct()
  self:Detach()
  self.Panel, self.PopupOwner, self.DetailContext, self.Bindings, self.CurrentView, self.bAttached = nil, nil, nil, nil, nil, nil
end

return M
