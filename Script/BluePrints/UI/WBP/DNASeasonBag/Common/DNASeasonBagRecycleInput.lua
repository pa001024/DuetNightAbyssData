local M = {}
local HoldDelay, RepeatInterval = 0.15, 0.1

function M.Cancel(Widget)
  local Hold = Widget.SeasonRecycleHold
  if not Hold then
    return
  end
  Widget.SeasonRecycleHold = nil
  if IsValid(Hold.Panel) and Hold.Panel.SeasonRecycleHoldWidget == Widget then
    Hold.Panel.SeasonRecycleHoldWidget = nil
  end
  if Hold.DelayTimer then
    Widget:RemoveTimer(Hold.DelayTimer)
  end
  if Hold.LoopTimer then
    Widget:RemoveTimer(Hold.LoopTimer)
  end
end

local function CanRepeat(Widget, Hold)
  if Widget.SeasonRecycleHold ~= Hold then
    return false
  end
  local Content = Widget.Content
  local Slot = Content and Content.SeasonBagSlot
  local Owner = Content and Content.ParentWidget
  local Count = Content and Content.RecycleCount or 0
  local bCurrent = Content == Hold.Content and Content.SelfWidget == Widget and Content.bRecycleInlay and not Content.bRecycleBusy and not Widget.NotInteractive and IsValid(Hold.Panel) and Hold.Panel.bAttached ~= false and not Hold.Panel.bClosing and Owner and Owner.OwnerPanel == Hold.Panel and Slot and Slot.ItemUid == Hold.ItemUid and Slot.PageIndex == Hold.PageIndex and Slot.SlotIndex == Hold.SlotIndex and Slot.ContainerType == Hold.ContainerType and Count < (Slot.Count or 0)
  local bPressed
  if Hold.TouchStartPosition then
    bPressed = Widget:HasMouseCapture()
  else
    bPressed = Count > 0 and UE4.UKismetInputLibrary.PointerEvent_IsMouseButtonDown(Hold.PointerEvent, UE4.EKeys.RightMouseButton)
  end
  if not bCurrent or not bPressed then
    M.Cancel(Widget)
    return false
  end
  return true
end

local function AddOne(Widget, Hold)
  local Before = Widget.Content.RecycleCount or 0
  local Accepted = Hold.Panel:OnItemSecondaryAction(Widget.Content.SeasonBagSlot)
  if Widget.SeasonRecycleHold ~= Hold then
    return false
  end
  if false == Accepted or Before >= (Widget.Content.RecycleCount or 0) then
    M.Cancel(Widget)
    return false
  end
  return true
end

local function StartHold(Widget, PointerEvent, OnTouchHeld)
  M.Cancel(Widget)
  local Content = Widget.Content
  local Owner = Content and Content.ParentWidget
  local Panel = Owner and Owner.OwnerPanel
  local Slot = Content and Content.SeasonBagSlot
  if not (Slot and Content.bRecycleInlay) or Content.bRecycleBusy or Widget.NotInteractive or not IsValid(Panel) then
    return
  end
  if IsValid(Panel.SeasonRecycleHoldWidget) then
    M.Cancel(Panel.SeasonRecycleHoldWidget)
  end
  local Hold = {
    Content = Content,
    Panel = Panel,
    ItemUid = Slot.ItemUid,
    ContainerType = Slot.ContainerType,
    PageIndex = Slot.PageIndex,
    SlotIndex = Slot.SlotIndex
  }
  if OnTouchHeld then
    Hold.TouchStartPosition = UE4.UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(PointerEvent)
  else
    Hold.PointerEvent = PointerEvent:Copy()
  end
  Widget.SeasonRecycleHold = Hold
  Panel.SeasonRecycleHoldWidget = Widget
  if not OnTouchHeld and not CanRepeat(Widget, Hold) then
    return
  end
  Hold.DelayTimer = Widget:AddTimer(HoldDelay, function()
    Hold.DelayTimer = nil
    if not CanRepeat(Widget, Hold) then
      return
    end
    if OnTouchHeld then
      if not AddOne(Widget, Hold) then
        return
      end
      OnTouchHeld(Widget)
    end
    Hold.LoopTimer = Widget:AddTimer(RepeatInterval, function()
      if CanRepeat(Widget, Hold) then
        AddOne(Widget, Hold)
      end
    end, true, 0, "SeasonRecycleRepeat")
  end, false, 0, "SeasonRecycleDelay")
end

function M.Start(Widget, PointerEvent)
  if UE4.UKismetInputLibrary.PointerEvent_GetEffectingButton(PointerEvent).KeyName == "RightMouseButton" then
    StartHold(Widget, PointerEvent)
  end
end

function M.StartTouch(Widget, PointerEvent, OnTouchHeld)
  StartHold(Widget, PointerEvent, OnTouchHeld)
end

function M.CancelTouchOnMove(Widget, PointerEvent)
  local Hold = Widget.SeasonRecycleHold
  if Hold and Hold.TouchStartPosition and UE4.UUIFunctionLibrary.HasTraveledFarEnoughToTriggerDrag(PointerEvent, Hold.TouchStartPosition) then
    M.Cancel(Widget)
  end
end

return M
