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
  local bCurrent = Content == Hold.Content and Content.SelfWidget == Widget and Content.bRecycleInlay and not Content.bRecycleBusy and not Widget.NotInteractive and IsValid(Hold.Panel) and Hold.Panel.bAttached ~= false and not Hold.Panel.bClosing and Owner and Owner.OwnerPanel == Hold.Panel and Slot and Slot.ItemUid == Hold.ItemUid and Slot.PageIndex == Hold.PageIndex and Slot.SlotIndex == Hold.SlotIndex and Slot.ContainerType == Hold.ContainerType and (Content.RecycleCount or 0) > 0 and Content.RecycleCount < (Slot.Count or 0)
  if not bCurrent or not UE4.UKismetInputLibrary.PointerEvent_IsMouseButtonDown(Hold.PointerEvent, UE4.EKeys.RightMouseButton) then
    M.Cancel(Widget)
    return false
  end
  return true
end

function M.Start(Widget, PointerEvent)
  local Input = UE4.UKismetInputLibrary
  if Input.PointerEvent_GetEffectingButton(PointerEvent).KeyName ~= "RightMouseButton" then
    return
  end
  M.Cancel(Widget)
  local Content = Widget.Content
  local Owner = Content and Content.ParentWidget
  local Panel = Owner and Owner.OwnerPanel
  if not (Content and Content.bRecycleInlay) or not IsValid(Panel) then
    return
  end
  if IsValid(Panel.SeasonRecycleHoldWidget) then
    M.Cancel(Panel.SeasonRecycleHoldWidget)
  end
  local Slot = Content.SeasonBagSlot
  local Hold = {
    Content = Content,
    Panel = Panel,
    ItemUid = Slot.ItemUid,
    ContainerType = Slot.ContainerType,
    PageIndex = Slot.PageIndex,
    SlotIndex = Slot.SlotIndex,
    PointerEvent = PointerEvent:Copy()
  }
  Widget.SeasonRecycleHold = Hold
  Panel.SeasonRecycleHoldWidget = Widget
  if not CanRepeat(Widget, Hold) then
    return
  end
  Hold.DelayTimer = Widget:AddTimer(HoldDelay, function()
    Hold.DelayTimer = nil
    if not CanRepeat(Widget, Hold) then
      return
    end
    Hold.LoopTimer = Widget:AddTimer(RepeatInterval, function()
      if not CanRepeat(Widget, Hold) then
        return
      end
      local Before = Widget.Content.RecycleCount
      local Accepted = Panel:OnItemSecondaryAction(Widget.Content.SeasonBagSlot)
      if false == Accepted or Before >= (Widget.Content.RecycleCount or 0) then
        M.Cancel(Widget)
      end
    end, true, 0, "SeasonRecycleRepeat")
  end, false, 0, "SeasonRecycleDelay")
end

return M
