local UIConst = require("BluePrints.UI.UIConst")
local CommonConst = require("CommonConst")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local EquipItem = require("BluePrints.UI.WBP.DNASeasonEquip.DNASeasonEquipItem")
local RecycleInput = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagRecycleInput")
local pairs, ipairs, tostring = pairs, ipairs, _ENV.tostring
local M = {}
local CurrencyTextNormalColors = setmetatable({}, {__mode = "k"})
local CurrencyTextInsufficientColor = UE4.UUIFunctionLibrary.StringToSlateColor("DA2A4A")
M.Assets = {
  PC = "/Game/UI/WBP/Season/PC/WBP_Season_Bag_P",
  Mobile = "/Game/UI/WBP/Season/Mobile/WBP_Season_Bag_M"
}
local SeasonDragWidgetPath = "/Game/UI/WBP/Common/Item/WBP_Com_Item_Season_L.WBP_Com_Item_Season_L_C"

local function IsGridSlot(Info)
  local ContainerType = Info and Info.ContainerType
  local Types = SeasonBagCommon.ContainerType
  return ContainerType == Types.Bag or ContainerType == Types.Stash or ContainerType == Types.Equip
end

local function DeepEqual(A, B)
  if A == B then
    return true
  end
  if type(A) ~= "table" or type(B) ~= "table" then
    return false
  end
  for Key, Value in pairs(A) do
    if not DeepEqual(Value, B[Key]) then
      return false
    end
  end
  for Key in pairs(B) do
    if nil == A[Key] then
      return false
    end
  end
  return true
end

M.DeepEqual = DeepEqual

function M.CreateSeasonDragWidget(Owner, Content)
  local Widget = UIManager(Owner or GWorld.GameInstance):CreateWidget(SeasonDragWidgetPath)
  if not IsValid(Widget) then
    return nil
  end
  local Fields = {}
  for Key, Value in pairs(Content.SeasonBagFields or {}) do
    Fields[Key] = Value
  end
  Fields.Count = nil
  Fields.bCraftDragSource = Content.bCraftDragSource == true
  if nil ~= Content.DNASeasonIconViewModel then
    Fields.DNASeasonIconViewModel = Content.DNASeasonIconViewModel
  end
  if nil ~= Content.Rarity then
    Fields.Rarity = Content.Rarity
  end
  if nil ~= Content.Icon then
    Fields.Icon = Content.Icon
  end
  if nil ~= Content.SeasonBagSlot then
    Fields.SeasonBagSlot = Content.SeasonBagSlot
  end
  local DragContent = M.ApplyFields(NewObject(UIUtils.GetCommonItemContentClass()), Fields)
  DragContent.OnMouseButtonUpEvents, DragContent.OnRightMouseButtonDownEvent = nil, nil
  DragContent.bEnableDrag, DragContent.CreateDragWidget, DragContent.OnDrop = false, nil, nil
  DragContent.OnDragStart, DragContent.OnDragEnd = nil, nil
  DragContent.bAsyncLoadIcon = false
  Widget.PendingDragContent = DragContent
  return Widget, DragContent
end

function M.OnSeasonItemDrop(Owner, Payload, TargetContent)
  local Source = Payload and Payload.SeasonBagSlot
  local Target = TargetContent and TargetContent.SeasonBagSlot
  local Panel = Owner and (Owner.OwnerPanel or Owner)
  if Panel and Panel.EndItemDrag then
    Panel:EndItemDrag()
  end
  local SourceWidget = Payload and Payload.DragSourceWidget
  
  local function RestoreSource()
    if IsValid(SourceWidget) then
      SourceWidget.bDragStarted = false
      if SourceWidget.RestoreDragSource then
        SourceWidget:RestoreDragSource()
      end
    end
  end
  
  if Payload and Payload.bCraftDragSource then
    RestoreSource()
    if Panel and Panel.RequestCraftItemReturn then
      return Panel:RequestCraftItemReturn(Source)
    end
    return false
  end
  if not IsGridSlot(Source) or not IsGridSlot(Target) then
    RestoreSource()
    return
  end
  local Ok = true
  if Panel and Panel.RequestItemDrop then
    Ok = Panel:RequestItemDrop(Source, Target)
  end
  if not Ok then
    RestoreSource()
  end
end

function M.OnCraftItemDrop(Owner, Payload, SocketIndex, TargetItemUid)
  local Panel = Owner and Owner.OwnerPanel
  if Panel and Panel.EndItemDrag then
    Panel:EndItemDrag()
  end
  local SourceWidget = Payload and Payload.DragSourceWidget
  if IsValid(SourceWidget) then
    SourceWidget.bDragStarted = false
    if SourceWidget.RestoreDragSource then
      SourceWidget:RestoreDragSource()
    end
  end
  if Panel and Panel.RequestCraftItemDrop then
    return Panel:RequestCraftItemDrop(Payload and Payload.SeasonBagSlot, SocketIndex, TargetItemUid)
  end
  return false
end

function M.OnSeasonDragStart(Widget, Content)
  local Owner = Content and Content.ParentWidget
  local Panel = Owner and (Owner.OwnerPanel or Owner)
  if Panel and Panel.BeginItemDrag then
    local Source = Content and Content.SeasonBagSlot
    if Source and Content.bCraftDragSource then
      local DragSource = {}
      for Key, Value in pairs(Source) do
        DragSource[Key] = Value
      end
      DragSource.bCraftDragSource = true
      Source = DragSource
    end
    Panel:BeginItemDrag(Source)
  end
end

function M.OnSeasonDragEnd(Widget, Payload, PointerEvent)
  local Content = Payload or Widget and Widget.Content
  if Payload and Payload.bCraftDragSource then
    Content = Widget and Widget.Content
  end
  local Owner = Content and Content.ParentWidget
  local Panel = Owner and (Owner.OwnerPanel or Owner)
  if Panel and Panel.EndItemDrag then
    Panel:EndItemDrag()
  end
  if Payload and Payload.bCraftDragSource and Content and Content.bCraftDragSource and IsValid(Owner) and Owner.OnCraftDragReleased then
    return Owner:OnCraftDragReleased(Payload, PointerEvent)
  end
end

function M.ClearEquipDropHighlight(Panel)
  if not Panel then
    return
  end
  for _, Widget in ipairs(Panel.DragHighlightWidgets or {}) do
    if IsValid(Widget) and Widget.SetDragHighlight then
      Widget:SetDragHighlight(false)
    end
  end
  Panel.DragHighlightWidgets = {}
end

function M.HighlightEquipDropSlots(Panel, Source, Entries)
  M.ClearEquipDropHighlight(Panel)
  if not (Panel and Source) or Source.bEquip ~= true or not Source.EquipSlotType then
    return
  end
  if Source.bCraftDragSource then
    return
  end
  local Allowed = {}
  for _, SlotIndex in ipairs(CommonConst.DNASeasonEquipRule[Source.EquipSlotType] or {}) do
    Allowed[SlotIndex] = true
  end
  for _, Entry in ipairs(Entries or {}) do
    local Widget = Entry.Widget
    if Entry.SlotIndex and Allowed[Entry.SlotIndex] and IsValid(Widget) and Widget.SetDragHighlight then
      Widget:SetDragHighlight(true)
      Panel.DragHighlightWidgets[#Panel.DragHighlightWidgets + 1] = Widget
    end
  end
end

function M.Get(Owner, Name)
  if not IsValid(Owner) then
    return
  end
  return Owner[Name]
end

function M.EntryFullyInList(List, Entry)
  local ListGeo = List:GetCachedGeometry()
  local EntryGeo = Entry:GetCachedGeometry()
  local Zero = UE4.FVector2D(0, 0)
  local EntrySize = UE4.USlateBlueprintLibrary.GetLocalSize(EntryGeo)
  local ListSize = UE4.USlateBlueprintLibrary.GetLocalSize(ListGeo)
  if EntrySize.X <= 0 or EntrySize.Y <= 0 or ListSize.X <= 0 or ListSize.Y <= 0 then
    return false
  end
  local EntryMin = UE4.USlateBlueprintLibrary.LocalToAbsolute(EntryGeo, Zero)
  local EntryMax = UE4.USlateBlueprintLibrary.LocalToAbsolute(EntryGeo, EntrySize)
  local ListMin = UE4.USlateBlueprintLibrary.LocalToAbsolute(ListGeo, Zero)
  local ListMax = UE4.USlateBlueprintLibrary.LocalToAbsolute(ListGeo, ListSize)
  local Slop = 1
  return EntryMin.X >= ListMin.X - Slop and EntryMin.Y >= ListMin.Y - Slop and EntryMax.X <= ListMax.X + Slop and EntryMax.Y <= ListMax.Y + Slop
end

function M.FocusListContent(List, Content)
  if not IsValid(List) or not Content then
    return
  end
  for _, Entry in pairs(List:GetDisplayedEntryWidgets()) do
    if Entry.Content == Content then
      if not M.EntryFullyInList(List, Entry) then
        List:BP_ScrollItemIntoView(Content)
      end
      Entry:SetFocus()
      return
    end
  end
  Content.bPendingFocus = true
  List:BP_ScrollItemIntoView(Content)
end

local GridNavigationOffsets = {
  {
    Direction = UE4.EUINavigation.Up,
    Column = 0,
    Row = -1
  },
  {
    Direction = UE4.EUINavigation.Down,
    Column = 0,
    Row = 1
  },
  {
    Direction = UE4.EUINavigation.Left,
    Column = -1,
    Row = 0
  },
  {
    Direction = UE4.EUINavigation.Right,
    Column = 1,
    Row = 0
  }
}

function M.BindGridNavigation(Owner, Columns, EdgeDirection, Object, NavigationRuleCustom)
  for Column, Names in ipairs(Columns) do
    for Row, Name in ipairs(Names) do
      local Entry = M.Get(Owner, Name)
      if IsValid(Entry) then
        for _, Offset in ipairs(GridNavigationOffsets) do
          local TargetNames = Columns[Column + Offset.Column]
          local TargetName = TargetNames and TargetNames[Row + Offset.Row]
          local Target = TargetName and M.Get(Owner, TargetName)
          if IsValid(Target) then
            Entry:SetNavigationRuleExplicit(Offset.Direction, Target)
          elseif Offset.Direction == EdgeDirection and not TargetNames and Object and NavigationRuleCustom then
            Entry:SetNavigationRuleCustom(Offset.Direction, {
              Object,
              function(Host)
                return NavigationRuleCustom(Host, Row)
              end
            })
          else
            Entry:SetNavigationRuleBase(Offset.Direction, UE4.EUINavigationRule.Stop)
          end
        end
      end
    end
  end
end

function M.Show(Widget, bShow, bInteractive)
  if IsValid(Widget) then
    Widget:SetVisibility(bShow and (bInteractive and UIConst.VisibilityOp.Visible or UIConst.VisibilityOp.SelfHitTestInvisible) or UIConst.VisibilityOp.Collapsed)
  end
end

function M.SetText(Widget, Value)
  if IsValid(Widget) then
    Widget:SetText(nil == Value and "" or tostring(Value))
  end
end

function M.Text(Key)
  return Key and GText(Key) or ""
end

local NameGradientMaterialPath = "/Game/UI/WBP/Common/VX/Common/Ml_WBP_Com_GradientWord.Ml_WBP_Com_GradientWord"
local NameGradientMaterial
local NameColorTextures = {}

local function GetNameGradientMaterial()
  if not IsValid(NameGradientMaterial) then
    NameGradientMaterial = LoadObject(NameGradientMaterialPath)
  end
  return IsValid(NameGradientMaterial) and NameGradientMaterial or nil
end

local function GetNameColorTexture(Frame)
  local Texture = NameColorTextures[Frame]
  if not IsValid(Texture) then
    Texture = LoadObject(string.format("/Game/UI/Texture/Static/Image/Common/Tips/T_Com_TipsTextColor_%d.T_Com_TipsTextColor_%d", Frame, Frame))
    NameColorTextures[Frame] = Texture
  end
  return IsValid(Texture) and Texture or nil
end

function M.SetNameColor(Owner, Name, Frame)
  local Gradient = IsValid(Name) and GetNameGradientMaterial() or nil
  if not Gradient then
    return
  end
  local Material = Owner.NameColorMaterial
  if not IsValid(Material) or Name.Font.FontMaterial ~= Material then
    local Font = Name.Font
    Font.FontMaterial = Gradient
    Name:SetFont(Font)
    Material = Name:GetDynamicFontMaterial()
    Owner.NameColorMaterial = Material
  end
  if not IsValid(Material) then
    return
  end
  local Texture = GetNameColorTexture(Frame)
  if Texture then
    Material:SetTextureParameterValue("IconTex", Texture)
  end
end

function M.ApplyFields(Target, Fields)
  local Previous = Target.SeasonBagFields
  if Previous then
    for Key in pairs(Previous) do
      if nil == Fields[Key] then
        Target[Key] = nil
      end
    end
  end
  for Key, Value in pairs(Fields) do
    Target[Key] = Value
  end
  Target.SeasonBagFields = Fields
  return Target
end

function M.Content(Values, Target)
  return M.ApplyFields(Target or NewObject(UIUtils.GetCommonItemContentClass()), Values)
end

function M.CreateEmptyAttributeContent()
  return M.Content({bEmpty = true})
end

function M.RequestAttributeEmptyFill(Owner, RealCount)
  local List = M.Get(Owner, "List_Attribute")
  if not (IsValid(List) and not (RealCount <= 0) and List.OnCreateEmptyContent) or not Owner.CreateAttributeEmptyContent then
    return
  end
  List.OnCreateEmptyContent:Unbind()
  List.OnCreateEmptyContent:Bind(Owner, Owner.CreateAttributeEmptyContent)
  List:RequestFillEmptyContent()
end

function M.ResourceContent(ItemId, Values, Target)
  Values = Values or {}
  local Resource = (DataMgr.Resource or {})[ItemId]
  Values.Id = ItemId
  Values.ItemType = "Resource"
  Values.Type = "Resource"
  Values.UnitId = ItemId
  Values.Icon = Values.Icon or Resource and Resource.Icon
  Values.Rarity = Values.Rarity or Resource and Resource.Rarity
  Values.ItemName = nil
  Values.IsShowDetails = Values.IsShowDetails ~= false
  return M.Content(Values, Target)
end

function M.IsInlayResource(ItemId)
  if not ItemId then
    return false
  end
  local Resource = (DataMgr.DNASeasonResource or {})[ItemId]
  return Resource and Resource.InlayType ~= nil or nil ~= (DataMgr.DNASeasonEquipInlay or {})[ItemId]
end

local function GetCurrentCraftId(Info, State)
  local Types = CommonConst.DNASeasonEquipCraftType
  if State.CraftType == SeasonBagCommon.CraftType.Punch then
    local PunchCraftIds = {
      [SeasonBagCommon.PunchMode.Add] = Types.CreateSocket,
      [SeasonBagCommon.PunchMode.Inlay] = Types.EquipInlay,
      [SeasonBagCommon.PunchMode.Detach] = Types.UnEquipInlay
    }
    return PunchCraftIds[State.PunchMode]
  end
  if State.CraftType == SeasonBagCommon.CraftType.Enchant then
    return Types.Enchant
  end
  if State.CraftType == SeasonBagCommon.CraftType.Temper then
    return Types.Tempering
  end
  if State.CraftType == SeasonBagCommon.CraftType.FinalForge then
    local MasterworkConfig = (DataMgr.DNASeasonEquipCraft or {})[Types.Masterwork]
    if MasterworkConfig and type(MasterworkConfig.MaxCount) == "number" then
      return Info.MasterworkLevel >= MasterworkConfig.MaxCount and Types.FinalMasterwork or Types.Masterwork
    end
  end
end

local function GetRarityCraftDisabledReason(Info, State)
  local CraftId = GetCurrentCraftId(Info, State)
  if not CraftId then
    return nil
  end
  local RarityConfig = (DataMgr.DNASeasonEquipRarity or {})[Info.Rarity]
  if not RarityConfig or type(RarityConfig.CraftTypes) ~= "table" then
    return SeasonBagCommon.Reason.ConfigMissing
  end
  for _, AllowedCraftId in ipairs(RarityConfig.CraftTypes) do
    if AllowedCraftId == CraftId then
      return nil
    end
  end
  return SeasonBagCommon.Reason.CraftUnsupported
end

function M.GetCraftItemDisabledReason(Info, State)
  if not (Info and Info.bEquip and State) or State.LeftPanel ~= SeasonBagCommon.LeftPanel.Craft then
    return nil
  end
  if State.CraftType == SeasonBagCommon.CraftType.Sell then
    if Info.bLocked then
      return SeasonBagCommon.Reason.FavoriteProtected
    end
    if Info.bCrossSeason and State.RecycleMode ~= SeasonBagCommon.RecycleMode.Sell then
      return SeasonBagCommon.Reason.CrossSeasonRestricted
    end
    return nil
  end
  if Info.bCrossSeason then
    return SeasonBagCommon.Reason.CrossSeasonRestricted
  end
  if State.CraftType == SeasonBagCommon.CraftType.Punch then
    local SlotConfig = (DataMgr.DNASeasonEquipSlot or {})[Info.EquipSlotType]
    if not (SlotConfig and SlotConfig.MaxInlayCount) or 0 == SlotConfig.MaxInlayCount then
      return SeasonBagCommon.Reason.LimitReached
    end
  end
  return GetRarityCraftDisabledReason(Info, State)
end

function M.OnRecycleMinus(Widget)
  RecycleInput.Cancel(Widget)
  local Content = Widget.Content
  local Owner = Content and Content.ParentWidget
  local Panel = Owner and Owner.OwnerPanel
  if Content and Content.bRecycleInlay and Panel and Panel.OnRecycleItemClear then
    return Panel:OnRecycleItemClear(Content.SeasonBagSlot)
  end
end

function M.RefreshRecycleItem(Widget)
  local Content = Widget.Content
  local bSelected = Content and Content.bRecycleInlay and (Content.RecycleCount or 0) > 0
  local Display = bSelected and tostring(Content.RecycleCount) or nil
  if not Content then
    return
  end
  if not Content.bRecycleInlay or Content.bRecycleBusy or not bSelected then
    RecycleInput.Cancel(Widget)
  end
  if Widget.RecycleDisplay ~= Display then
    local Counter = Widget.SelectCountWidget
    if Display and Widget.RecycleDisplay and IsValid(Counter) and IsValid(Counter.Text_Hold) then
      Counter.Text_Hold:SetText(Display)
    else
      Widget:SetSelectNum(Display)
    end
    Widget.RecycleDisplay = Display
  end
  if Widget.bRecycleMinus == bSelected then
    return
  end
  local Minus = Widget.MinusWidget
  if IsValid(Minus) and IsValid(Minus.Btn_Minus) then
    Minus.Btn_Minus:UnBindEventOnClicked(Widget, M.OnRecycleMinus)
  end
  Widget:SetItemMinus(bSelected)
  Widget.bRecycleMinus = bSelected
  Minus = Widget.MinusWidget
  if bSelected and IsValid(Minus) and IsValid(Minus.Btn_Minus) then
    Minus.Btn_Minus:BindEventOnClicked(Widget, M.OnRecycleMinus)
    if Minus.Btn_Minus.SetIsFocusable then
      Minus.Btn_Minus:SetIsFocusable(false)
    end
  end
end

function M.InitRecycleItem(Widget)
  Widget.RecycleDisplay, Widget.bRecycleMinus = nil, nil
  Widget:SetSelectNum(nil)
  M.RefreshRecycleItem(Widget)
end

local function ApplyRecycleFields(Content, Info, State)
  local bInlay = Info and Info.bInlay and not Info.bEmpty and State and State.LeftPanel == SeasonBagCommon.LeftPanel.Craft and State.CraftType == SeasonBagCommon.CraftType.Sell and Info.ContainerType == SeasonBagCommon.ContainerType.Bag and Info.PageIndex == State.BagPageIndex
  Content.bRecycleInlay = true == bInlay
  Content.bRecycleBusy = State and true == State.bBusy or false
  Content.RecycleCount = bInlay and (State.RecycleCounts or {})[Info.ItemUid] or 0
  Content.bAllUseAsyncLoadWidget = not bInlay
  Content.AfterInitCallback = M.InitRecycleItem
end

function M.UpdateItemContentState(Content, bSelectTag, bShadow, Info, State)
  if not Content then
    return
  end
  local bSelectChanged = Content.bSelectTag ~= (true == bSelectTag)
  local bShadowChanged = Content.bShadow ~= (true == bShadow)
  Content.bSelectTag = true == bSelectTag
  Content.bShadow = true == bShadow
  local LockType = Content.LockType
  if Info then
    Content.SeasonBagSlot = Info
    LockType = Info.bLocked and 1 or 0
  end
  local bLockChanged = Content.LockType ~= LockType
  Content.LockType = LockType
  ApplyRecycleFields(Content, Info, State)
  local Widget = Content.SelfWidget
  if IsValid(Widget) and Widget.Content == Content then
    if bLockChanged and Widget.SetLock then
      Widget.LockType = LockType
      Widget:SetLock(LockType)
    end
    if bSelectChanged and Widget.SetItemSelect then
      Widget:SetItemSelect(Content.bSelectTag)
    end
    if bShadowChanged and Widget.SetShadow then
      Widget:SetShadow(Content.bShadow)
    end
    M.RefreshRecycleItem(Widget)
  end
end

function M.OnItemSecondaryAction(Owner, Info)
  local Panel = Owner and Owner.OwnerPanel
  if Panel and Panel.OnItemSecondaryAction then
    return Panel:OnItemSecondaryAction(Info)
  end
end

function M.ItemContent(Info, Owner, Callback, bSelected, bSecondaryAction, bSelectTag, State, Target)
  local bResourceDetails = not Info.bEquip and Info.ItemId ~= nil and Info.bReady and Info.bResolved and not Info.bEmpty
  local Values = {
    Id = not Info.bEquip and Info.ItemId or nil,
    ItemType = not Info.bEquip and Info.ItemId and "Resource" or nil,
    Icon = Info.Icon,
    bAsyncLoadIcon = true,
    ItemName = Info.NameKey and M.Text(Info.NameKey) or nil,
    Rarity = Info.Rarity,
    Count = Info.Count,
    bEmpty = Info.bEmpty,
    bCraftEmpty = Info.bCraftEmpty,
    IsSelect = true == bSelected,
    bSelectTag = true == bSelectTag,
    bShadow = nil ~= M.GetCraftItemDisabledReason(Info, State),
    IsShowDetails = Info.bEquip == true and Info.bReady and Info.bResolved and not Info.bEmpty or bResourceDetails,
    bDisableCommonClick = Info.bEquip == true and true or nil,
    NotInteractive = not Info.bReady or not Info.bResolved or Info.bEmpty == true,
    LockType = Info.bLocked and 1 or 0,
    bEnableDrag = IsGridSlot(Info) and Info.bReady == true and Info.bResolved == true and Info.bEmpty ~= true,
    BagTipsType = Owner and Owner.BagTipsType or nil,
    CreateDragWidget = M.CreateSeasonDragWidget,
    OnDrop = IsGridSlot(Info) and M.OnSeasonItemDrop or nil,
    OnDragStart = IsGridSlot(Info) and M.OnSeasonDragStart or nil,
    OnDragEnd = IsGridSlot(Info) and M.OnSeasonDragEnd or nil,
    ParentWidget = Owner,
    SeasonBagSlot = Info,
    OnRightMouseButtonDownEvent = bSecondaryAction and {
      Obj = Owner,
      Callback = M.OnItemSecondaryAction,
      Params = {Info}
    } or nil,
    OnMouseButtonUpEvents = Callback and {
      Obj = Owner,
      Callback = Callback,
      Params = {Info}
    } or nil
  }
  ApplyRecycleFields(Values, Info, State)
  if Info.bEquip and Info.bReady and Info.bResolved and not Info.bEmpty then
    local Fields = EquipItem.BuildItemFields(GWorld:GetAvatar(), Info.ItemUid, Values)
    if Fields then
      return M.Content(Fields, Target)
    end
    Values.NotInteractive = true
  end
  if not Info.bEquip and Info.ItemId then
    return M.ResourceContent(Info.ItemId, Values, Target)
  end
  return M.Content(Values, Target)
end

function M.BindClick(Button, Owner, Callback, BtnText)
  if not IsValid(Button) then
    return
  end
  if BtnText then
    Button:SetText(BtnText)
  end
  M.UnbindClick(Button, Owner, Callback)
  if Button.BindEventOnClicked then
    Button:BindEventOnClicked(Owner, Callback)
  elseif Button.OnClicked then
    Button.OnClicked:Add(Owner, Callback)
  end
end

function M.UnbindClick(Button, Owner, Callback)
  if not IsValid(Button) then
    return
  end
  if Button.UnBindEventOnClicked then
    Button:UnBindEventOnClicked(Owner, Callback)
  elseif Button.OnClicked then
    Button.OnClicked:Remove(Owner, Callback)
  end
end

function M.BindNamed(Owner, Name, Callback, BtnText, bTriggerWhenForbidden)
  local Button = M.Get(Owner, Name)
  M.BindClick(Button, Owner, Callback, BtnText)
  if bTriggerWhenForbidden and IsValid(Button) and Button.BindForbidStateExecuteEvent then
    Button:BindForbidStateExecuteEvent(Owner, Callback)
  end
  Owner.Bindings[#Owner.Bindings + 1] = {Button = Button, Callback = Callback}
end

function M.UnbindAll(Owner)
  for _, Binding in ipairs(Owner.Bindings or {}) do
    M.UnbindClick(Binding.Button, Owner, Binding.Callback)
  end
  Owner.Bindings = {}
end

function M.Switch(Switcher, Child)
  if IsValid(Switcher) and IsValid(Child) then
    Switcher:SetActiveWidget(Child)
  end
end

function M.InitTabs(Widget, Tabs, Owner, Callback, Keys)
  if not IsValid(Widget) or not Widget.Init then
    return
  end
  local Config = {
    Tabs = Tabs,
    LeftKey = "NotShow",
    RightKey = "NotShow"
  }
  for Name, Value in pairs(Keys or {}) do
    Config[Name] = Value
  end
  Widget:Init(Config)
  Widget:BindEventOnTabSelected(Owner, Callback)
end

function M.UnbindTabs(Widget)
  if IsValid(Widget) and Widget.BindEventOnTabSelected then
    Widget:BindEventOnTabSelected(nil, nil)
  end
end

M.TabKeys = {
  LeftKey = "Q",
  RightKey = "E",
  LeftGamePadKey = "LeftShoulder",
  RightGamePadKey = "RightShoulder"
}
M.CraftTabKeys = {
  LeftKey = "Z",
  RightKey = "C",
  LeftGamePadKey = "DPadLeft",
  RightGamePadKey = "DPadRight"
}
local TabAliasKeys = {A = "TabToLeft", D = "TabToRight"}

function M.HandleTabKey(Widget, InKeyEvent)
  if not IsValid(Widget) then
    return false
  end
  local Key = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local KeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(Key)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(Key) then
    return Widget:Handle_KeyEventOnGamePad(KeyName)
  end
  if Widget:Handle_KeyEventOnPC(KeyName) then
    return true
  end
  local Alias = TabAliasKeys[KeyName]
  if Alias then
    Widget[Alias](Widget)
    return true
  end
  return false
end

function M.IsScrollStick(InAnalogInputEvent)
  return UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(InAnalogInputEvent)) == UIConst.GamePadKey.RightAnalogY
end

function M.ScrollListByStick(List, InAnalogInputEvent)
  local Pixels = -UE4.UKismetInputLibrary.GetAnalogValue(InAnalogInputEvent) * 20
  if not IsValid(List) or math.abs(Pixels) < 5 then
    return
  end
  for _, Entry in pairs(List:GetDisplayedEntryWidgets()) do
    local RowHeight = UE4.USlateBlueprintLibrary.GetLocalSize(Entry:GetCachedGeometry()).Y
    if RowHeight > 0 then
      List:SetScrollOffset(math.max(0, List:GetScrollOffset() + Pixels / RowHeight))
      return
    end
  end
end

function M.FocusPopup(Content)
  if not IsValid(Content.PopupOwner) then
    return
  end
  Content.PopupOwner:SetFocus()
  local InputMode = UGameInputModeSubsystem.GetGameInputModeSubsystem(Content)
  if IsValid(InputMode) then
    InputMode:UpdateCurrentFocusWidgetPos()
  end
end

function M.FillCosts(List, Costs, Owner)
  if not IsValid(List) then
    return
  end
  List:ClearListItems()
  for _, Cost in ipairs(Costs or {}) do
    if not Cost.bCurrency then
      List:AddItem(M.ResourceContent(Cost.ItemId, {
        Icon = Cost.Icon,
        NameKey = Cost.NameKey,
        Rarity = Cost.Rarity,
        Count = Cost.Owned,
        NeedCount = Cost.Need,
        CountTextRed = not Cost.bEnough,
        IsShowDetails = true,
        BagTipsType = Owner and Owner.BagTipsType or nil,
        ParentWidget = Owner
      }))
    end
  end
end

function M.FindCurrency(Costs)
  for _, Cost in ipairs(Costs or {}) do
    if Cost.bCurrency then
      return Cost
    end
  end
end

function M.SetCurrencyTextColor(TextWidget, bEnough)
  if not IsValid(TextWidget) or not TextWidget.SetColorAndOpacity then
    return
  end
  local NormalColor = CurrencyTextNormalColors[TextWidget]
  if nil == NormalColor then
    NormalColor = TextWidget.ColorAndOpacity and TextWidget.ColorAndOpacity:Copy()
    if nil ~= NormalColor then
      CurrencyTextNormalColors[TextWidget] = NormalColor
    end
  end
  if false == bEnough then
    TextWidget:SetColorAndOpacity(CurrencyTextInsufficientColor)
  elseif nil ~= NormalColor then
    TextWidget:SetColorAndOpacity(NormalColor)
  end
end

function M.FillCurrency(TextWidget, Costs)
  local Currency = M.FindCurrency(Costs)
  local Value = Currency and tostring(Currency.Owned or "?") .. "/" .. tostring(Currency.Need) or ""
  M.SetText(TextWidget, Value)
  M.SetCurrencyTextColor(TextWidget, Currency and Currency.bEnough)
  return Currency
end

function M.Create(Owner, PackagePath, bShowInWindow, ZOrder)
  local Name = PackagePath:match("([^/]+)$")
  return UIManager(Owner):CreateWidget(PackagePath .. "." .. Name .. "_C", true == bShowInWindow, bShowInWindow and ZOrder or nil)
end

function M.GetCraftPath(bPC, Kind)
  return "/Game/UI/WBP/Season/" .. (bPC and "PC" or "Mobile") .. "/Bag/Craft/WBP_Season_Bag_Craft_" .. Kind .. (bPC and "_P" or "_M")
end

function M.NavigationName(Navigation)
  if Navigation == UE4.EUINavigation.Up then
    return "Up"
  elseif Navigation == UE4.EUINavigation.Down then
    return "Down"
  elseif Navigation == UE4.EUINavigation.Left then
    return "Left"
  elseif Navigation == UE4.EUINavigation.Right then
    return "Right"
  end
  return nil
end

function M.AnalogNavDirection(Event)
  return M.NavigationName(UE4.UKismetInputLibrary.Key_GetNavigationDirectionFromAnalog(Event))
end

function M.IsRepeatKey(Event)
  return UE4.UKismetInputLibrary.InputEvent_IsRepeat(UE4.UWidgetBlueprintLibrary.GetInputEventFromKeyEvent(Event))
end

function M.DPadDirection(Event)
  local Name = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(Event))
  local Keys = UIConst.GamePadKey
  if Name == Keys.DPadUp then
    return "Up"
  elseif Name == Keys.DPadDown then
    return "Down"
  elseif Name == Keys.DPadLeft then
    return "Left"
  elseif Name == Keys.DPadRight then
    return "Right"
  end
  return nil
end

local StickNavThreshold = 0.5

function M.StickDirection(Widget, Event)
  local Key = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(Event))
  local Value = UE4.UKismetInputLibrary.GetAnalogValue(Event)
  local Keys = UIConst.GamePadKey
  if Key == Keys.LeftAnalogX then
    Widget.StickX = Value
  elseif Key == Keys.LeftAnalogY then
    Widget.StickY = Value
  else
    return nil
  end
  local X = Widget.StickX or 0
  local Y = Widget.StickY or 0
  if math.abs(X) < StickNavThreshold and math.abs(Y) < StickNavThreshold then
    Widget.bStickNavArmed = true
    return nil
  end
  if Widget.bStickNavArmed == false then
    return nil
  end
  local Direction
  if math.abs(X) >= math.abs(Y) and math.abs(X) >= StickNavThreshold then
    Direction = X > 0 and "Right" or "Left"
  elseif math.abs(Y) >= StickNavThreshold then
    Direction = Y < 0 and "Down" or "Up"
  end
  if not Direction then
    return nil
  end
  Widget.bStickNavArmed = false
  return Direction
end

return M
