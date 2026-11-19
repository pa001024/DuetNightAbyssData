local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local M = {}

local function ResolveDialog(Owner)
  if not Owner then
    return nil
  end
  if Owner.HandleDialogPreviewKey then
    return Owner
  end
  local Content = Owner.Content
  local Panel = Content and Content.OwnerPanel
  if Panel and Panel.HandleDialogPreviewKey then
    return Panel
  end
  return nil
end

local function ResolveBag(Owner)
  if not Owner then
    return nil
  end
  if Owner.HandleBagGamepadKey then
    return Owner
  end
  return Owner.OwnerPanel
end

function M.IsInputBlocked(Bag)
  return Bag.bClosing or not Bag.bAttached or IsValid(SeasonBagController.DetailView) or UIManager(Bag):GetUIObj("CommonDialog") ~= nil
end

local IsInputBlocked = M.IsInputBlocked

function M.PreviewKeyDown(Owner, Geometry, Event)
  local Dialog = ResolveDialog(Owner)
  if Dialog then
    local Reply = Dialog:HandleDialogPreviewKey(Event)
    if Reply then
      return Reply
    end
  end
  local Bag = ResolveBag(Owner)
  if not Bag or IsInputBlocked(Bag) then
    if Bag and Bag.ClearRecycleAcceptRepeat then
      Bag:ClearRecycleAcceptRepeat()
    end
    return nil
  end
  if Bag.IsResourceBarFocused and Bag:IsResourceBarFocused() then
    if Bag.ClearRecycleAcceptRepeat then
      Bag:ClearRecycleAcceptRepeat()
    end
    return nil
  end
  if Bag.HandleBagPreviewKey and Bag:HandleBagPreviewKey(Event) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  local KeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(Event))
  if KeyName == UIConst.GamePadKey.LeftThumb and Bag.ToggleFocusedItemTips then
    Bag:ToggleFocusedItemTips()
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return nil
end

function M.KeyDown(Owner, Geometry, Event)
  local Bag = ResolveBag(Owner)
  if not Bag or IsInputBlocked(Bag) then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  if Bag.IsResourceBarFocused and Bag:IsResourceBarFocused() then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  if Bag.ProcessOnKeyDown then
    Bag:ProcessOnKeyDown(Geometry, Event)
  end
  local KeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(Event))
  if KeyName == UIConst.GamePadKey.FaceButtonLeft then
    Bag.bSuppressFaceButtonLeftClick = nil
  end
  local Panel = Bag.GetActiveLeftPanel and Bag:GetActiveLeftPanel()
  if IsValid(Panel) and Panel.Handle_OnGameKeyDown and Panel:Handle_OnGameKeyDown(KeyName) then
    if KeyName == UIConst.GamePadKey.FaceButtonLeft then
      Bag.bSuppressFaceButtonLeftClick = true
    end
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  if Bag.HandleBagGamepadKey then
    local Reply = Bag:HandleBagGamepadKey(KeyName)
    if Reply then
      return Reply
    end
  end
  if "Escape" == KeyName or "Android_Back" == KeyName then
    Bag:NavigateBack()
  elseif "Q" == KeyName or "E" == KeyName then
    local Stash = Bag.Parts and Bag.Parts.CraftStash
    if not (SeasonBagController.LeftPanel ~= SeasonBagCommon.LeftPanel.None and Stash) or not SeasonBagUI.HandleTabKey(Stash.MainTab, Event) then
      return UE4.UWidgetBlueprintLibrary.Unhandled()
    end
  elseif "Z" == KeyName or "C" == KeyName then
    local Stash = Bag.Parts and Bag.Parts.CraftStash
    if not (SeasonBagController.LeftPanel == SeasonBagCommon.LeftPanel.Craft and Stash) or SeasonBagController:GetState().bBusy or not SeasonBagUI.HandleTabKey(Stash.CraftTab, Event) then
      return UE4.UWidgetBlueprintLibrary.Unhandled()
    end
  elseif "A" == KeyName then
    Bag:CycleBagPage(-1)
  elseif "D" == KeyName then
    Bag:CycleBagPage(1)
  elseif "Enter" == KeyName then
    local ChatController = require("BluePrints.UI.WBP.Chat.ChatController")
    ChatController:OpenView(Bag)
  else
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  return UE4.UWidgetBlueprintLibrary.Handled()
end

function M.KeyUp(Owner, Geometry, Event)
  local Bag = ResolveBag(Owner)
  local KeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(Event))
  if Bag and KeyName == UIConst.GamePadKey.FaceButtonBottom and Bag.ClearRecycleAcceptRepeat then
    Bag:ClearRecycleAcceptRepeat()
  end
  if not Bag or not Bag.ProcessOnKeyUp then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  local Reply, bHandled = Bag:ProcessOnKeyUp(Geometry, Event)
  if bHandled then
    return Reply
  end
  return UE4.UWidgetBlueprintLibrary.Unhandled()
end

function M.AnalogValueChanged(Owner, Geometry, Event)
  local Dialog = ResolveDialog(Owner)
  if Dialog and Dialog.HandleDialogAnalog and Dialog:HandleDialogAnalog(Event) then
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return nil
end

return M
