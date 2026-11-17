require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local ipairs, math_max, math_ceil = ipairs, math.max, math.ceil
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.Dialog.WBP_Season_Bag_DialogNavBase_C")
M.PanelType = "Temporary"
M._components = {
  "BluePrints.UI.KeyInputComponent"
}
local TakeKey = UIConst.GamePadKey.FaceButtonTop

local function SameTemporaryItem(Content, Info)
  return SeasonBagUI.DeepEqual(Content and Content.Info, Info)
end

local function OnlyLockChanged(Content, Info)
  local OldInfo = Content and Content.Info
  if not (OldInfo and Info) or OldInfo.bEmpty or Info.bEmpty or OldInfo.ItemUid ~= Info.ItemUid then
    return false
  end
  local OldLock = OldInfo.bLocked
  OldInfo.bLocked = Info.bLocked
  local bSame = SeasonBagUI.DeepEqual(OldInfo, Info)
  OldInfo.bLocked = OldLock
  return bSame
end

function M:Initialize(Initializer)
  M.Super.Initialize(self, Initializer)
  self.ListContents = {}
  self.ScreenSlotCount, self.ColumnCount, self.NavIndex = nil, 2, nil
  self.bScreenRefreshBound = false
  self.bTemporaryEmpty = false
end

function M:InitContent(Params, PopupData, Owner)
  self.ListContents = {}
  self.ScreenSlotCount, self.NavIndex = nil, nil
  self:LockItemList()
  self:UnbindScreenRefresh()
  M.Super.InitContent(self, Params, PopupData, Owner)
  self:BindTakeKeys()
  self:BindScreenRefresh()
end

function M:BindTakeKeys()
  self:AddKeyClickEvent(TakeKey, self.OnGamepadTake)
  self:AddLongPressEvent(TakeKey, Const.LongPressThreshold, self.OnTakeAllPressStart, self.OnTakeAllPressCancel, self.OnTakeAllPressEnd)
  self:SetupTakeAllButton()
end

function M:SetupTakeAllButton()
  local Key = self:GetTakeAllKey()
  if not IsValid(Key) then
    return
  end
  Key:CreateCommonKey({
    KeyInfoList = {
      {
        Type = "Img",
        ImgShortPath = UIConst.GamePadImgKey.FaceButtonTop
      }
    },
    bLongPress = true,
    bButton = true
  })
end

function M:GetTakeAllKey()
  local Owner = self.PopupOwner or self.Owner
  local Bar = Owner and Owner.GetButtonBar and Owner:GetButtonBar()
  local Button = Bar and Bar.Btn_Yes
  return IsValid(Button) and Button.Key_GamePad or nil
end

function M:OnTakeAllPressStart()
  local Key = self:GetTakeAllKey()
  if not IsValid(Key) then
    return
  end
  Key:OnButtonPressed(false, true, 0, self:GetLongPressAnimationTime(TakeKey))
end

function M:OnTakeAllPressCancel()
  local Key = self:GetTakeAllKey()
  if not IsValid(Key) then
    return
  end
  Key:OnButtonReleased()
  Key:StopAllAnimations()
  Key:PlayAnimation(Key.Normal)
end

function M:OnTakeAllPressEnd()
  self:OnTakeAllPressCancel()
  self:OnTakeAll()
end

function M:BindScreenRefresh()
  local Owner = self.PopupOwner
  if not (not self.bScreenRefreshBound and IsValid(Owner)) or not IsValid(Owner.In) then
    return
  end
  Owner:BindToAnimationFinished(Owner.In, {
    self,
    self.OnDialogInFinished
  })
  self.bScreenRefreshBound = true
  if not Owner:IsAnimationPlaying(Owner.In) then
    self:OnDialogInFinished()
  end
end

function M:UnbindScreenRefresh()
  local Owner = self.PopupOwner
  if self.bScreenRefreshBound and IsValid(Owner) and IsValid(Owner.In) then
    Owner:UnbindFromAnimationFinished(Owner.In, {
      self,
      self.OnDialogInFinished
    })
  end
  self.bScreenRefreshBound = false
end

function M:OnDialogInFinished()
  if not IsValid(self) then
    return
  end
  self:UnbindScreenRefresh()
  local List = SeasonBagUI.Get(self, "List_Item")
  if IsValid(List) then
    List:ForceLayoutPrepass()
  end
  if self.bAttached then
    self:Refresh()
  end
end

function M:GetScreenSlotCount(List)
  self.ColumnCount = 2
  local Height = List.EntryHeight or 0
  if Height < 1 then
    return self.ScreenSlotCount
  end
  local Size = UE4.USlateBlueprintLibrary.GetLocalSize(List:GetCachedGeometry())
  if not Size or (Size.Y or 0) < 1 then
    return self.ScreenSlotCount
  end
  local Rows = math_ceil(Size.Y / Height - 0.01)
  if Rows < 1 then
    return self.ScreenSlotCount
  end
  self.ScreenSlotCount = self.ColumnCount * Rows
  return self.ScreenSlotCount
end

function M:RefreshContent(View)
  M.Super.RefreshContent(self, View)
  local List = SeasonBagUI.Get(self, "List_Item")
  if not IsValid(List) then
    return
  end
  local Items = View.Items or {}
  local Display = {}
  for _, Info in ipairs(Items) do
    Display[#Display + 1] = Info
  end
  local ScreenCount = self:GetScreenSlotCount(List)
  if #Display > 0 and ScreenCount then
    for _ = 1, math_max(ScreenCount - #Display, 0) do
      Display[#Display + 1] = {bEmpty = true}
    end
  end
  self.ListContents = self.ListContents or {}
  local bCursorContentChanged = false
  for Index, Info in ipairs(Display) do
    local Content = self.ListContents[Index]
    if not SameTemporaryItem(Content, Info) then
      if Content then
        local bLockOnly = OnlyLockChanged(Content, Info)
        SeasonBagUI.Content({Info = Info, OwnerPanel = self}, Content)
        local Entry = Content.SelfWidget
        if not IsValid(Entry) then
          Entry = UE4.URuntimeCommonFunctionLibrary.GetEntryWidgetFromItem(List, Index - 1)
        end
        if bLockOnly and IsValid(Entry) and Entry.IsDetailsOpen and Entry:IsDetailsOpen() and Entry.RefreshLockedDetails then
          Entry:RefreshLockedDetails(Info)
        else
          bCursorContentChanged = bCursorContentChanged or Index == self.NavIndex
          if IsValid(Entry) then
            Entry:OnListItemObjectSet(Content)
          end
        end
      else
        local Fresh = SeasonBagUI.Content({Info = Info, OwnerPanel = self})
        self.ListContents[Index] = Fresh
        List:AddItem(Fresh)
      end
    end
  end
  for Index = #self.ListContents, #Display + 1, -1 do
    local Content = self.ListContents[Index]
    if Content then
      List:RemoveItem(Content)
    end
    self.ListContents[Index] = nil
  end
  self:ApplyEmptyTakeAllState(0 == #Items)
  self:SyncCursor(bCursorContentChanged)
end

function M:ApplyEmptyTakeAllState(bEmpty)
  local Owner = self.PopupOwner
  local Bar = IsValid(Owner) and Owner:GetButtonBar() or nil
  if IsValid(Bar) then
    Bar:SetVisibility(bEmpty and UIConst.VisibilityOp.Collapsed or UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  local List = SeasonBagUI.Get(self, "List_Item")
  local Empty = SeasonBagUI.Get(self, "Empty")
  if bEmpty then
    SeasonBagUI.SetText(SeasonBagUI.Get(Empty, "Text_Empty"), GText("UI_SeasonBag_TempBagEmpty"))
  end
  SeasonBagUI.Switch(SeasonBagUI.Get(self, "WS_Type"), bEmpty and Empty or List)
  self.bTemporaryEmpty = bEmpty
  self:RefreshGamepadHints()
end

function M:NotifyOnOperationFinished(Operation, Ret)
  local bPartial = "TakeTemporary" == Operation and SeasonBagController.PendingTempBagPartial == true
  local ToastIds = SeasonBagController.PendingTempBagFullToasts
  SeasonBagController.PendingTempBagPartial, SeasonBagController.PendingTempBagFullToasts = nil, nil
  M.Super.NotifyOnOperationFinished(self, Operation, Ret)
  if bPartial and Ret == ErrorCode.RET_SUCCESS then
    self:ReportRequestResult(false, SeasonBagCommon.Reason.BagPageFull, ToastIds)
  end
end

function M:LockItemList()
  local List = SeasonBagUI.Get(self, "List_Item")
  if not IsValid(List) then
    return
  end
  List:SetVisibility(UIConst.VisibilityOp.Visible)
  List.bIsFocusable = false
  List:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Stop)
  List:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Stop)
  List:SetNavigationRuleBase(EUINavigation.Left, EUINavigationRule.Stop)
  List:SetNavigationRuleBase(EUINavigation.Right, EUINavigationRule.Stop)
end

function M:InitGamepadView()
  self:SyncCursor()
  self:RefreshGamepadHints()
end

function M:InitKeyboardView()
  self:RefreshGamepadHints()
end

function M:HandleDialogFocused()
  local Content = self.NavIndex and self.ListContents[self.NavIndex]
  local Entry = Content and Content.SelfWidget
  if Content and Content.Info and not Content.Info.bEmpty and IsValid(Entry) then
    return Entry
  end
end

function M:RefreshGamepadHints()
  local bGamepad = UIUtils.IsGamepadInput()
  self:ShowGamepadCloseBtn(bGamepad)
  self:ShowLockHint(bGamepad and not self.bTemporaryEmpty)
  self:ShowDetailShortcut(bGamepad and self.bEntryFocused and not self.bTemporaryEmpty)
end

function M:ShowLockHint(bShow)
  if not bShow then
    self:HideGamepadShortcut(self.LockHint)
    return
  end
  if not self.LockHint then
    self.LockHint = self:ShowGamepadShortcutBtn({
      KeyInfoList = {
        {
          Type = "Img",
          ImgShortPath = UIConst.GamePadImgKey.FaceButtonLeft
        }
      },
      Desc = GText("UI_DNASeasonEquip_Lock")
    })
    return
  end
  self:ShowGamepadShortcut(self.LockHint)
end

function M:SyncCursor(bCursorContentChanged)
  if not UIUtils.IsGamepadInput() then
    return
  end
  if self.bTemporaryEmpty then
    local Owner = self.PopupOwner
    if IsValid(Owner) then
      Owner:SetFocus()
    end
    return
  end
  local PreviousIndex = self.NavIndex
  local Current = PreviousIndex and self.ListContents[PreviousIndex]
  if not (Current and Current.Info) or Current.Info.bEmpty then
    self.NavIndex = nil
    for Index, Content in ipairs(self.ListContents or {}) do
      if Content.Info and not Content.Info.bEmpty then
        self.NavIndex = Index
        break
      end
    end
  end
  if not self.NavIndex then
    return
  end
  if self.NavIndex ~= PreviousIndex or bCursorContentChanged or not self:IsCursorLanded() then
    self:ApplyCursor()
  end
end

function M:IsCursorLanded()
  local Entry = self:GetCursorEntry()
  return nil ~= Entry and (Entry:HasKeyboardFocus() or Entry:IsDetailsOpen())
end

function M:GetHoveredContent()
  for _, Content in ipairs(self.ListContents or {}) do
    local Entry = Content.SelfWidget
    local Info = Content.Info
    if IsValid(Entry) and Info and not Info.bEmpty then
      local Item = SeasonBagUI.Get(Entry, "Item")
      local bEntryHovered = Entry.IsHovered and Entry:IsHovered()
      local bItemHovered = IsValid(Item) and Item.IsHovered and Item:IsHovered()
      if bEntryHovered or bItemHovered then
        return Content
      end
    end
  end
end

function M:RememberCursor(Content)
  for Index, Item in ipairs(self.ListContents or {}) do
    if Item == Content then
      self.NavIndex = Index
      return
    end
  end
end

function M:SetCursor(Index)
  self.NavIndex = Index
  self:ApplyCursor()
end

function M:ApplyCursor()
  local Content = self.NavIndex and self.ListContents[self.NavIndex]
  if Content and Content.Info and not Content.Info.bEmpty then
    SeasonBagUI.FocusListContent(SeasonBagUI.Get(self, "List_Item"), Content)
  end
end

function M:MoveNav(Direction)
  local Index = self.NavIndex
  local Columns = self.ColumnCount
  if not (Index and Columns) or Columns < 1 then
    return
  end
  local Column = (Index - 1) % Columns
  local Target
  if "Left" == Direction and Column > 0 then
    Target = Index - 1
  elseif "Right" == Direction and Column < Columns - 1 then
    Target = Index + 1
  elseif "Up" == Direction then
    Target = Index - Columns
  elseif "Down" == Direction then
    Target = Index + Columns
  end
  local Next = Target and self.ListContents[Target]
  if not (Next and Next.Info) or Next.Info.bEmpty then
    return
  end
  self:SetCursor(Target)
end

function M:GetCursorEntry()
  local Content = self.NavIndex and self.ListContents[self.NavIndex]
  local Entry = Content and Content.SelfWidget
  return IsValid(Entry) and Entry or nil
end

function M:CloseOpenDetails()
  for _, Content in ipairs(self.ListContents or {}) do
    local Entry = Content.SelfWidget
    if IsValid(Entry) and Entry.CloseDetails and Entry:CloseDetails() then
      return true
    end
  end
  return false
end

function M:HandleDialogKey(Event)
  local Content = not self:GetHoveredContent() and self.NavIndex and self.ListContents[self.NavIndex]
  if not (Content and Content.Info) or Content.Info.bEmpty then
    return nil
  end
  local Name = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(Event))
  local Keys = UIConst.GamePadKey
  local Entry = self:GetCursorEntry()
  if "SpaceBar" == Name or Name == Keys.FaceButtonLeft then
    self:ToggleCurrentLock(Content.Info)
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  if Name == Keys.FaceButtonBottom then
    if not SeasonBagUI.IsRepeatKey(Event) then
      self:OpenCursorDetails()
    end
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  if Name == Keys.LeftThumb then
    if Entry and not SeasonBagUI.IsRepeatKey(Event) then
      Entry:ToggleDetails()
    end
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return nil
end

function M:ToggleCurrentLock(Info)
  if Info.bEquip and Info.ItemUid then
    self:ReportRequestResult(SeasonBagController:RequestSetTemporaryFavorite(Info.ItemUid, Info.bLocked ~= true))
  end
end

function M:OnGamepadTake()
  local Content = not self:GetHoveredContent() and self.NavIndex and self.ListContents[self.NavIndex]
  local Entry = Content and Content.SelfWidget
  if IsValid(Entry) and Entry.OnTake and Content.Info and not Content.Info.bEmpty then
    Entry:OnTake()
  end
  return true
end

function M:OnContentKeyDown(MyGeometry, InKeyEvent)
  if M.Super.OnContentKeyDown(self, MyGeometry, InKeyEvent) then
    return true
  end
  local Name = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(InKeyEvent))
  if Name ~= TakeKey then
    return false
  end
  self:ProcessOnKeyDown(MyGeometry, InKeyEvent)
  return true
end

function M:OnContentKeyUp(MyGeometry, InKeyEvent)
  local Name = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(InKeyEvent))
  if Name ~= TakeKey then
    return false
  end
  return self:ProcessOnKeyUp(MyGeometry, InKeyEvent) and true or false
end

function M:OnTakeAll()
  return self:ReportRequestResult(SeasonBagController:RequestTakeAllTemporaryItems())
end

function M:Destruct()
  self:OnRemovedFromFocusPath()
  self:ShowLockHint(false)
  self:UnbindScreenRefresh()
  SeasonBagController.PendingTempBagPartial, SeasonBagController.PendingTempBagFullToasts = nil, nil
  self.ListContents = nil
  self.ScreenSlotCount, self.ColumnCount, self.NavIndex = nil, nil, nil
  M.Super.Destruct(self)
end

AssembleComponents(M)
return M
