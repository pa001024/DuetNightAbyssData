require("UnLua")
local Controller = require("BluePrints.UI.WBP.DNASeasonTopLevel.Controller.DNASeasonTopLevelController")
local Common = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelCommon")
local UI = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelUI")
local Layout = require("BluePrints.UI.WBP.DNASeasonTopLevel.Common.DNASeasonTopLevelLayout")
local ErrorCode = require("BluePrints.Client.ErrorCode")
local ipairs, pairs, format = ipairs, pairs, string.format
local OperationToastTimer = "SeasonTalentOperationToast"
local OpenSoundKey = "SeasonTalentTreeOpen"
local AutoCenterTimer, AutoCenterDuration = "SeasonTalentAutoCenter", 0.4
local DefaultTreeAssets = {
  Nodes = UI.Assets.FirstSeasonNodes,
  Line = UI.Assets.FirstSeasonLine
}

local function EndOpenSound(self)
  if not self.bOpenSoundStarted then
    return
  end
  self.bOpenSoundStarted = false
  AudioManager(self):SetEventSoundParam(self, OpenSoundKey, {ToEnd = 1})
end

local function RefreshCurrencyWidget(self, ResourceId, Widget)
  local Resource = DataMgr.Resource[ResourceId]
  local bConfigured = Resource and Resource.Icon and Resource.Icon ~= ""
  local DisplayId = bConfigured and ResourceId or 101
  local Display = DataMgr.Resource[DisplayId]
  local Icon = Display and Display.Icon
  if Widget.CurrencyDisplayId ~= DisplayId or Widget.CurrencyIcon ~= Icon then
    Widget.Common_Item_Icon:Init({
      UIName = "BagMain",
      Id = DisplayId,
      ItemType = "Resource",
      Icon = Icon and LoadObject(Icon),
      IsShowDetails = true == bConfigured,
      IsCantItemSelection = true,
      HandleMouseDown = true == bConfigured,
      MenuPlacement = EMenuPlacement.MenuPlacement_MenuRight
    })
    Widget.CurrencyDisplayId, Widget.CurrencyIcon = DisplayId, Icon
  end
  local Count = self.Model and self.Model:GetCurrencyCount(ResourceId)
  Widget:SetAddVisibilty(false)
  Widget.WidgetSwitcher_Num:SetActiveWidgetIndex(0)
  UI.SetText(Widget.Text_Num, nil ~= Count and Count or "--")
  UI.Show(Widget.Panel_Resource, true)
end

local function SelectNextNodeAfterActivation(self, Result)
  local Tree = self.TreeWidget
  if not (Result.Operation == Common.Operation.Activate and self.bDetailOpen and self.SelectedNodeId == Result.NodeId and IsValid(Tree)) or not Tree.Info then
    return
  end
  local Info = self.Model:GetTalentInfo(Result.NodeId)
  local Kind = Info.bReady and Info.Config.Kind
  if Kind ~= Common.NodeKind.Normal and Kind ~= Common.NodeKind.Low and Kind ~= Common.NodeKind.Middle then
    return
  end
  local Current, Best
  for _, Node in ipairs(Tree.Info.Nodes) do
    if Node.NodeId == Result.NodeId then
      Current = Node
      break
    end
  end
  if not Current then
    return
  end
  for _, Node in ipairs(Tree.Info.Nodes) do
    if Node.NodeId ~= Result.NodeId and Node.bActivated == false and Node.X >= Current.X and Tree.Nodes[Node.NodeId] and (not Best or Node.X < Best.X or Node.X == Best.X and (Node.Y < Best.Y or Node.Y == Best.Y and Node.NodeId < Best.NodeId)) then
      Best = Node
    end
  end
  if Best then
    self:OnNodeSelected(Best.NodeId, false)
    if self.SelectedNodeId == Best.NodeId then
      self:CenterNodeSmoothly(Best)
    end
  end
end

local M = Class("BluePrints.UI.BP_UIState_C")
M._components = {
  "BluePrints.UI.WBP.DNASeasonTopLevel.View.WBP_Season_TalentTree_GamepadComp"
}

function M:Initialize(Initializer)
  self.Controller, self.Model, self.UIConfig, self.TreeWidget = nil, nil, nil, nil
  self.SeasonId, self.ViewedStageId, self.SelectedNodeId = nil, nil, nil
  self.StageContents, self.ScrollOffsets, self.MaterialWidgets, self.BuffContents = {}, {}, {}, {}
  self.InputRegion, self.InputSubsystem, self.bGamepad = "Tree", nil, false
  self.bClosing, self.LastOperationReason = false, nil
  self.bOpenSoundStarted = false
  self.ActivityEntry = nil
  self.bExperienceTipsOpen = false
  self.bDetailOpen, self.bMaterialTipsOpen, self.bPendingDefaultFocus = false, false, true
  self.LastHoveredNodeId = nil
  self.PendingOperationToast = nil
  self.TopCurrencyResourceIds = {}
  self.DetailNodeId, self.bDetailClosing, self.DetailAnimationGeneration = nil, false, 0
  self.DetailOutCallback = nil
  self.TitleStageId, self.bTitleMaterialReady, self.FeedbackRequest = nil, false, nil
  self.AutoCenter = nil
end

function M:InitUIInfo(Name, ...)
  self.ActivityEntry = nil
  if "DNASeasonTopLevel" == Name then
    local ActivityEntry = UIManager(self):GetUnderState()
    if IsValid(ActivityEntry) and ActivityEntry:GetUIConfigName() == "ActivityMain" then
      self.ActivityEntry = ActivityEntry
      EventManager:FireEvent(EventID.OnActivityEntryShowVisible)
      EventManager:FireEvent(EventID.OnLeaveActivityEntry)
    end
  end
  self.bOpenSoundStarted = true
  AudioManager(self):PlayUISound(self, "event:/ui/armory/open", OpenSoundKey, nil)
  return M.Super.InitUIInfo(self, Name, ...)
end

function M:OnLoaded(...)
  M.Super.OnLoaded(self, ...)
  local Slot = self.Buff.List_Buff and self.Buff.List_Buff.Slot
  if IsValid(Slot) and not self.bBuffListPaddingApplied then
    local Padding = Slot.Padding
    Slot:SetPadding(FMargin(Padding.Left, Padding.Top, Padding.Right + 32, Padding.Bottom))
    self.bBuffListPaddingApplied = true
  end
  self.UpGrade:Init(self)
  self.EMScrollBox_84.OnMouseButtonDown:Remove(self, self.HandleSeasonMouseButtonDown)
  self.EMScrollBox_84.OnMouseButtonDown:Add(self, self.HandleSeasonMouseButtonDown)
  self.EMScrollBox_84.OnUserScrolled:Remove(self, self.OnUserTreeScrolled)
  self.EMScrollBox_84.OnUserScrolled:Add(self, self.OnUserTreeScrolled)
  self.Level:Init(self)
  self.TreeWidget = UI.Create(self, UI.Assets.Tree)
  self.EMScrollBox_84:ClearChildren()
  if IsValid(self.TreeWidget) then
    self.EMScrollBox_84:AddChild(self.TreeWidget)
  end
  self.Buff.Btn_More:BindEventOnClicked(self, self.OpenBonusOverview)
  self.bIsFocusable = true
  self:SetIsDealWithVirtualAccept(true)
  Controller:Init()
  self:SetDataSource(Controller:GetModel(), Controller)
  self:InitInput()
  if not self.bGamepad then
    self:SetFocus()
  end
  if IsValid(self.In) and not IsValid(self.Auto_In) then
    self:PlayAnimation(self.In)
  end
end

function M:SetDataSource(Model, NewController)
  self:CancelAutoCenter()
  self:ClearOperationToast()
  if self.Controller then
    self.Controller:UnRegisterEvent(self)
  end
  self.Model, self.Controller = Model, NewController
  self.SeasonId, self.ViewedStageId, self.SelectedNodeId = nil, nil, nil
  self.ScrollOffsets = {}
  self.bDetailOpen, self.bMaterialTipsOpen, self.bPendingDefaultFocus = false, false, true
  self.InputRegion, self.LastHoveredNodeId = "Tree", nil
  if NewController then
    NewController:RegisterEvent(self)
  end
  self.UIConfig = Model:GetUIConfig()
  self:InitTab()
  self:RefreshPage()
end

function M:InitTab()
  local SystemUIConfig = DataMgr.SystemUI[self.ConfigName or self.WidgetName] or DataMgr.SystemUI.DNASeasonTopLevel or {}
  self.TopCurrencyResourceIds = SystemUIConfig.TabCoin or {}
  local TitleKey = self.UIConfig and self.UIConfig.TitleKey
  local Title = UI.Text(TitleKey, self.UIConfig and self.UIConfig.Title)
  if TitleKey and Title == TitleKey then
    Title = self.UIConfig.Title or ""
  end
  self.Tab:Init({
    TitleName = Title,
    DynamicNode = {
      "Back",
      "ResourceBar",
      "BottomKey"
    },
    ForceHideTabs = true,
    OverridenTopResouces = {},
    LeftKey = "NotShow",
    RightKey = "NotShow",
    GamePadLeftKey = "NotShow",
    GamePadRightKey = "NotShow",
    BottomKeyInfo = {
      {
        KeyInfoList = {
          {
            Type = "Text",
            Text = "Esc",
            ClickCallback = self.OnClickClose,
            Owner = self
          }
        },
        Desc = GText("UI_BACK")
      }
    },
    BackCallback = self.OnClickClose,
    OwnerPanel = self
  })
  local ResourceBar = self.Tab.WBP_Com_Tab_ResourceBar
  local Panel = IsValid(ResourceBar) and ResourceBar.Panel_ResourceBar or self.Tab.Panel_ResourceBar
  if IsValid(Panel) then
    Panel:ClearChildren()
  end
  if IsValid(ResourceBar) then
    ResourceBar.ResourceBarWidget = {}
  end
  self.MaterialWidgets = {}
end

function M:RefreshPage()
  if not self.Model or self.bClosing then
    return
  end
  local Stages = self.Model:GetStageList()
  if self.SeasonId ~= Stages.SeasonId then
    self:CancelAutoCenter()
    self:ClearOperationToast()
    self.SeasonId, self.ViewedStageId, self.SelectedNodeId = Stages.SeasonId, nil, nil
    self.TitleStageId, self.FeedbackRequest = nil, nil
    self.ScrollOffsets = {}
    self.bDetailOpen, self.bMaterialTipsOpen, self.bPendingDefaultFocus = false, false, true
    self.InputRegion, self.LastHoveredNodeId = "Tree", nil
  end
  local PreviousConfig = self.UIConfig
  self.UIConfig = self.Model:GetUIConfig()
  if PreviousConfig ~= self.UIConfig then
    self:InitTab()
  end
  local bAccessKnown = Stages.bReady
  local SelectedStage, DefaultStage
  for _, Stage in ipairs(Stages.Items) do
    if nil == Stage.bCanEnter then
      bAccessKnown = false
    end
    if true == Stage.bCanEnter then
      DefaultStage = Stage.StageId
      if Stage.StageId == self.ViewedStageId then
        SelectedStage = Stage.StageId
      end
    end
  end
  local StageId = bAccessKnown and (SelectedStage or DefaultStage) or nil
  if StageId ~= self.ViewedStageId then
    self:CancelAutoCenter()
    self.ViewedStageId, self.SelectedNodeId, self.LastHoveredNodeId = StageId, nil, nil
    self.bDetailOpen, self.bPendingDefaultFocus, self.InputRegion = false, true, "Tree"
  end
  self:RefreshStages(bAccessKnown and Stages.Items or {})
  self:RefreshTree()
  self:RefreshDetail()
  self:RefreshProgress()
  self:RefreshResources()
  self:RefreshBonuses()
  self:RefreshInputHints()
end

function M:RefreshStages(Stages)
  local bRebuild = #Stages ~= #self.StageContents
  if not bRebuild then
    for Index, Stage in ipairs(Stages) do
      if self.StageContents[Index].QuestPhaseId ~= Stage.StageId then
        bRebuild = true
        break
      end
    end
  end
  if bRebuild then
    self.List_Phase:ClearListItems()
    self.StageContents = {}
  end
  for Index, Stage in ipairs(Stages) do
    local Content = self.StageContents[Index] or UI.Content({
      QuestPhaseId = Stage.StageId,
      Index = Index,
      OwnerWidget = self
    })
    Content.IsUnlocked = Stage.bCanEnter == true
    Content.IsFinished = Stage.bReady and Stage.TotalCount > 0 and Stage.ActiveCount == Stage.TotalCount
    Content.IsSelected = Stage.StageId == self.ViewedStageId
    if bRebuild then
      self.StageContents[Index] = Content
      self.List_Phase:AddItem(Content)
    elseif IsValid(Content.Entry) then
      Content.Entry:Refresh()
    end
  end
end

function M:OnPhaseClicked(StageId)
  if not (not self.bClosing and self.Model) or StageId == self.ViewedStageId then
    return
  end
  local Stage = self.Model:GetStageInfo(StageId)
  if Stage.bCanEnter ~= true then
    return
  end
  self:CancelAutoCenter()
  if self.ViewedStageId then
    self.ScrollOffsets[self.ViewedStageId] = self.EMScrollBox_84:GetScrollOffset()
  end
  self.ViewedStageId, self.SelectedNodeId, self.InputRegion = StageId, nil, "Tree"
  self.bDetailOpen, self.bPendingDefaultFocus, self.LastHoveredNodeId = false, true, nil
  self:RefreshPage()
end

function M:RefreshTree()
  local Stage = self.ViewedStageId and self.Model:GetStageInfo(self.ViewedStageId)
  local Style = self.UIConfig and self.UIConfig.StageStyles and self.UIConfig.StageStyles[self.ViewedStageId]
  UI.Show(self.PhaseTitle, nil ~= Stage)
  if not self.bTitleMaterialReady then
    local Material = LoadObject("/Game/UI/WBP/Common/VX/Season/MI_Season_TalentTree_PhaseTitle_01.MI_Season_TalentTree_PhaseTitle_01")
    if Material then
      self.PhaseTitle.Icon_Level:SetBrushResourceObject(Material)
      self.bTitleMaterialReady = true
    end
  end
  UI.SetMaterialIcon(self.PhaseTitle.Icon_Level, Style and Style.Icon)
  if self.TitleStageId ~= self.ViewedStageId then
    self.TitleStageId = self.ViewedStageId
    if Stage and IsValid(self.PhaseTitle.In) then
      self.PhaseTitle:PlayAnimation(self.PhaseTitle.In)
    end
  end
  UI.SetText(self.PhaseTitle.Text_Level, Style and UI.Text(Style.NameKey, Style.Name))
  UI.SetText(self.PhaseTitle.Text_Now, Stage and Stage.bReady and Stage.ActiveCount or nil)
  UI.SetText(self.PhaseTitle.Text_Total, Stage and Stage.bReady and Stage.TotalCount or nil)
  if not IsValid(self.TreeWidget) then
    return
  end
  local Info = self.ViewedStageId and self.Model:GetTreeInfo(self.ViewedStageId)
  self.TreeWidget:Refresh(Info, self, self.UIConfig and self.UIConfig.TreeAssets or DefaultTreeAssets)
  if self.SelectedNodeId and not self.TreeWidget.Nodes[self.SelectedNodeId] then
    self.SelectedNodeId, self.bDetailOpen, self.bPendingDefaultFocus = nil, false, true
  end
  self.TreeWidget:SetSelected((self.bGamepad or self.bDetailOpen) and self.SelectedNodeId or nil)
  if self.bPendingDefaultFocus and self.TreeWidget.Info and not self.TreeWidget.PendingLayout then
    self:OnTreeLayoutReady(self.TreeWidget.LayoutGeneration)
  end
end

function M:OnTreeLayoutReady(Generation)
  if self.bExperienceTipsOpen then
    return
  end
  if self.bClosing or Generation ~= self.TreeWidget.LayoutGeneration then
    return
  end
  if self.bPendingDefaultFocus then
    self.bPendingDefaultFocus = false
    local Id = self:GetDefaultNodeId()
    if Id then
      if self.bGamepad then
        self:FocusNode(Id)
      else
        self.EMScrollBox_84:ScrollWidgetIntoView(self.TreeWidget.Nodes[Id], true)
      end
    end
  else
    self.EMScrollBox_84:SetScrollOffset(self.ScrollOffsets[self.ViewedStageId] or 0)
  end
end

function M:CancelDetailAnimations()
  self.DetailAnimationGeneration = self.DetailAnimationGeneration + 1
  if IsValid(self.UpGrade_Out) then
    if self.DetailOutCallback then
      self:UnbindFromAnimationFinished(self.UpGrade_Out, {
        self,
        self.DetailOutCallback
      })
    end
    self:StopAnimation(self.UpGrade_Out)
  end
  if IsValid(self.UpGrade_In) then
    self:StopAnimation(self.UpGrade_In)
  end
  self.bDetailClosing, self.DetailOutCallback = false, nil
end

function M:PlayDetailChange()
  if self.DetailNodeId == self.SelectedNodeId and not self.bDetailClosing then
    return
  end
  self:CancelDetailAnimations()
  self.DetailNodeId = self.SelectedNodeId
  UI.Show(self.UpGrade, true)
  if IsValid(self.UpGrade_In) then
    self:PlayAnimation(self.UpGrade_In)
  end
end

function M:OnDetailOutFinished()
  if IsValid(self.UpGrade_Out) and self.DetailOutCallback then
    self:UnbindFromAnimationFinished(self.UpGrade_Out, {
      self,
      self.DetailOutCallback
    })
  end
  if not self.bDetailClosing or self.bDetailOpen or self.bClosing then
    return
  end
  self.bDetailClosing, self.DetailOutCallback = false, nil
  UI.Show(self.UpGrade, false)
end

function M:CancelAutoCenter()
  self.AutoCenter = nil
  self:RemoveTimer(AutoCenterTimer)
end

function M:OnUserTreeScrolled()
  if self.AutoCenter then
    self:CancelAutoCenter()
  end
end

function M:CenterNodeSmoothly(Node)
  self:CancelAutoCenter()
  local Tree = self.TreeWidget
  self.AutoCenter = {
    Node = Node,
    Generation = Tree.LayoutGeneration,
    StageId = self.ViewedStageId,
    RequestedAt = UE4.UGameplayStatics.GetRealTimeSeconds(self)
  }
  self:AddTimer(0.016, self.UpdateAutoCenter, true, 0, AutoCenterTimer, true)
end

function M:UpdateAutoCenter()
  local State, Tree, Scroll = self.AutoCenter, self.TreeWidget, self.EMScrollBox_84
  if not State then
    return
  end
  if not (not self.bClosing and self.bDetailOpen and self.SelectedNodeId == State.Node.NodeId and self.ViewedStageId == State.StageId and IsValid(Tree) and IsValid(Scroll) and Tree.LayoutGeneration == State.Generation and Tree.Info) or not IsValid(Tree.Main) then
    self:CancelAutoCenter()
    return
  end
  local Now = UE4.UGameplayStatics.GetRealTimeSeconds(self)
  if not State.StartedAt then
    if Now - State.RequestedAt > 5 then
      self:CancelAutoCenter()
      return
    end
    if Tree.PendingLayout then
      return
    end
    local Slate = UE4.USlateBlueprintLibrary
    local ScrollGeo, TreeGeo, MainGeo = Scroll:GetCachedGeometry(), Tree:GetCachedGeometry(), Tree.Main:GetCachedGeometry()
    local ViewSize, MainSize = Slate.GetLocalSize(ScrollGeo), Slate.GetLocalSize(MainGeo)
    local Bounds = Layout.Measure(Tree.Info.Nodes)
    if ViewSize.X <= 0 or MainSize.X <= 0 or MainSize.Y <= 0 or math.abs(MainSize.X - Bounds.Width) > 0.5 or math.abs(MainSize.Y - Bounds.Height) > 0.5 then
      return
    end
    local Root = Slate.AbsoluteToLocal(ScrollGeo, Slate.LocalToAbsolute(TreeGeo, FVector2D(0, 0)))
    local Point = Slate.AbsoluteToLocal(ScrollGeo, Slate.LocalToAbsolute(MainGeo, FVector2D(State.Node.X + Bounds.X, State.Node.Y + Bounds.Y)))
    local Limit = math.max(0, Scroll:GetScrollOffsetOfEnd())
    local Current = math.max(0, math.min(Limit, (Tree.BaseTranslationX or 0) - Root.X))
    State.Start, State.Target = Current, math.max(0, math.min(Limit, Current + Point.X - ViewSize.X * 0.5))
    Scroll:SetScrollOffset(Current)
    if math.abs(State.Target - State.Start) < 0.01 then
      self:CancelAutoCenter()
      return
    end
    State.StartedAt = Now
    return
  end
  local Alpha = math.max(0, math.min(1, (Now - State.StartedAt) / AutoCenterDuration))
  local Curve = Alpha * Alpha * (3 - 2 * Alpha)
  Scroll:SetScrollOffset(State.Start + (State.Target - State.Start) * Curve)
  if Alpha >= 1 then
    self:CancelAutoCenter()
  end
end

function M:OnNodeClicked(NodeId)
  if not (not self.bClosing and IsValid(self.TreeWidget)) or not self.TreeWidget.Nodes[NodeId] then
    return
  end
  AudioManager(self):PlayUISound(self, "event:/ui/activity/1_8_season_spectrum_click", nil, nil)
  self:OnNodeSelected(NodeId)
end

function M:OnNodeSelected(NodeId, bScroll)
  if not (not self.bClosing and IsValid(self.TreeWidget)) or not self.TreeWidget.Nodes[NodeId] then
    return
  end
  local bOpenSameNode = not self.bDetailOpen and self.SelectedNodeId == NodeId
  self.bDetailOpen = true
  self:FocusNode(NodeId, bScroll)
  if bOpenSameNode then
    self:PlayDetailChange()
  end
end

function M:CloseDetail()
  self:CancelAutoCenter()
  self.bDetailOpen, self.InputRegion = false, "Tree"
  self:RefreshDetail()
  self.TreeWidget:SetSelected(self.bGamepad and self.SelectedNodeId or nil)
  if self.bGamepad and self.SelectedNodeId then
    self.TreeWidget.Nodes[self.SelectedNodeId]:SetFocus()
  end
  self:RefreshInputHints()
end

function M:RefreshDetail()
  local Info = self.bDetailOpen and self.SelectedNodeId and self.Model:GetTalentDetail(self.SelectedNodeId)
  if Info then
    self.UpGrade:Refresh(Info, self.Model:GetResourceInfo(), self.Controller:GetRequestState(), self.UIConfig)
    self:PlayDetailChange()
  elseif self.DetailNodeId ~= nil then
    self:CancelDetailAnimations()
    self.DetailNodeId = nil
    if IsValid(self.UpGrade_Out) then
      self.bDetailClosing = true
      local Generation = self.DetailAnimationGeneration
      
      function self.DetailOutCallback()
        if Generation == self.DetailAnimationGeneration then
          self:OnDetailOutFinished()
        end
      end
      
      self:BindToAnimationFinished(self.UpGrade_Out, {
        self,
        self.DetailOutCallback
      })
      self:PlayAnimation(self.UpGrade_Out)
    else
      UI.Show(self.UpGrade, false)
    end
  elseif not self.bDetailClosing then
    UI.Show(self.UpGrade, false)
  end
end

function M:RefreshProgress()
  local Progress = self.Model:GetProgressInfo()
  local Style = self.UIConfig and self.UIConfig.StageStyles and self.UIConfig.StageStyles[Progress.StageId]
  self.Level:Refresh(Progress, Style, self.UIConfig and self.UIConfig.ProgressParameter)
  self.Level.Btn_Qa:SetIsEnabled(not self.bClosing)
end

function M:RefreshResources()
  local Bar = self.Tab.WBP_Com_Tab_ResourceBar
  local Panel = IsValid(Bar) and Bar.Panel_ResourceBar or self.Tab.Panel_ResourceBar
  if not IsValid(Panel) then
    return
  end
  for _, ResourceId in ipairs(self.TopCurrencyResourceIds) do
    local Widget = self.MaterialWidgets[ResourceId]
    if not IsValid(Widget) then
      Widget = UIManager(self):_CreateWidgetNew("ResourceBar")
      if not IsValid(Widget) then
        return
      end
      
      function Widget.RefreshItemInfo(Item)
        RefreshCurrencyWidget(self, ResourceId, Item)
      end
      
      if IsValid(Bar) then
        Widget.ResourceBarHost = Bar
        Widget:BindNavigationEvents(Bar, {
          OnNavigationToBoundary = Bar.OnResourceNavigationToBoundary,
          OnAddedToFocusPath = Bar.OnResourceAddedToFocusPath
        })
        Widget:BindEventOnMenuOpenChanged(Bar, Bar.OnMenuOpenChanged)
        Bar.ResourceBarWidget[ResourceId] = Widget
      end
      Panel:AddChild(Widget)
      self.MaterialWidgets[ResourceId] = Widget
      Widget:SetItemId(ResourceId, "Resource")
    else
      Widget:RefreshItemInfo()
    end
  end
  if IsValid(Bar) then
    Bar.Info = self.TopCurrencyResourceIds
    UI.Show(Bar, #self.TopCurrencyResourceIds > 0, true)
  end
  UI.Show(Panel, #self.TopCurrencyResourceIds > 0, true)
end

function M:RefreshBonuses()
  UI.SetText(self.Buff.Text_Title, UI.Text("UI_Title_SeasonLevelBuff"))
  local Summary = self.Model:GetPinnedBonuses()
  local Items = Summary.bReady and Summary.Items or {}
  local bRebuild = #Items ~= #self.BuffContents
  if bRebuild then
    self.Buff.List_Buff:ClearListItems()
    self.BuffContents = {}
  end
  for Index, Item in ipairs(Items) do
    local Content = self.BuffContents[Index] or UI.Content({})
    Content.Info, Content.bLast = Item, Index == #Items
    if bRebuild then
      self.BuffContents[Index] = Content
      self.Buff.List_Buff:AddItem(Content)
    elseif IsValid(Content.Entry) then
      Content.Entry:OnListItemObjectSet(Content)
    end
  end
  self.Buff.Btn_More:SetIsEnabled(not self.bClosing)
end

function M:OnOperateSelected()
  if not (self.SelectedNodeId and self.Model) or self.bClosing then
    return
  end
  local Info = self.Model:GetTalentDetail(self.SelectedNodeId)
  if not Info.bReady or not Info.Rule then
    return
  end
  self.LastOperationReason = nil
  local Sent, Reason = self.Controller:RequestTalentOperation(self.SelectedNodeId, Info.Rule.Operation)
  self:RefreshDetail()
  if not Sent and self.LastOperationReason ~= Reason then
    self:ShowOperationReason(Reason)
  end
  self.LastOperationReason = Reason or self.LastOperationReason
end

function M:ShowOperationReason(Reason, Response)
  local Code = Response and Response.ErrorCode
  local Text = Code and ErrorCode:GetText(Code) or UI.ReasonText(self.UIConfig, Reason)
  if Text and "" ~= Text then
    UIManager(self):ShowUITip("CommonToastMain", Text)
  end
end

function M:ClearOperationToast()
  self.PendingOperationToast = nil
  self:RemoveTimer(OperationToastTimer)
end

function M:QueueOperationToast(Result)
  self:ClearOperationToast()
  local Key = self.UIConfig and self.UIConfig.OperationSuccessTextKeys and self.UIConfig.OperationSuccessTextKeys[Result.Operation]
  local Template = Key and GText(Key)
  if type(Key) ~= "string" or "" == Key then
    return
  end
  if type(Template) ~= "string" or "" == Template then
    Template = Key
  end
  local OwnerController, SessionId = self.Controller, self.Controller.SessionId
  self.PendingOperationToast = Result
  local Delay = Common.OperationToastDelaySeconds
  self:AddTimer(Delay, function()
    if not IsValid(self) or self.bClosing or self.PendingOperationToast ~= Result then
      return
    end
    self.PendingOperationToast = nil
    if self.Controller ~= OwnerController or OwnerController.SessionId ~= SessionId or self.SeasonId ~= Result.SeasonId then
      return
    end
    local Status = self.Model:GetDataStatus()
    if not Status.bReady or Status.SeasonId ~= Result.SeasonId then
      return
    end
    if self.Controller:GetRequestState().State ~= Common.RequestState.Idle then
      return
    end
    local Ok, Text = pcall(format, Template, Result.TargetLevel)
    if Ok then
      UIManager(self):ShowUITip("CommonToastMain", Text)
    end
  end, false, Delay, OperationToastTimer, true)
end

function M:OpenConfiguredPopup(Id, Source, Params)
  if not Id or self.bClosing then
    return
  end
  Params = Params or {}
  Params.Model, Params.Controller = self.Model, self.Controller
  
  function Params.OnCloseCallbackFunction()
    if IsValid(self) and not self.bClosing then
      self.LeftAxisX, self.LeftAxisY, self.NextNavigationAt = 0, 0, 0
      local Target = self.bGamepad and self:GetSeasonFocusTarget() or Source
      if IsValid(Target) then
        Target:SetFocus()
      else
        self:SetFocus()
      end
      self:RefreshInputHints()
    end
  end
  
  UIManager(self):ShowCommonPopupUI(Id, Params, self)
end

function M:OpenBonusOverview()
  local Id = self.UIConfig and self.UIConfig.BonusPopupId or UI.PopupIds.Bonus
  self:OpenConfiguredPopup(Id, self.Buff.Btn_More, {
    ContentMode = UI.PopupMode.Bonus
  })
end

function M:OpenExperienceSources()
  if self.bClosing or self.bMaterialTipsOpen or UIManager(self):GetUIObj("CommonDialog") then
    return false
  end
  if not IsValid(self.Level) then
    return false
  end
  return self.Level:OpenExperienceTips()
end

function M:OnExperienceMenuChanged(bOpen)
  self.bExperienceTipsOpen = bOpen
  self.LeftAxisX, self.LeftAxisY, self.NextNavigationAt = 0, 0, 0
  if self.bClosing then
    return
  end
  if not bOpen then
    local Target = (not self.bGamepad or not self:GetSeasonFocusTarget()) and IsValid(self.Level) and self.Level.Btn_Qa
    if IsValid(Target) then
      Target:SetFocus()
    else
      self:SetFocus()
    end
  end
  self:RefreshInputHints()
end

function M:NotifyOnDataChanged()
  self:RefreshPage()
end

function M:NotifyOnRequestStateChanged(Request)
  if self.bClosing then
    return
  end
  if Request and Request.State == Common.RequestState.Requesting and IsValid(self.TreeWidget) then
    self.FeedbackRequest = {
      NodeId = Request.NodeId,
      SeasonId = Request.SeasonId,
      Generation = self.TreeWidget.LayoutGeneration,
      RequestedAt = UE4.UGameplayStatics.GetRealTimeSeconds(self)
    }
  end
  self:RefreshDetail()
  if Request and Request.State ~= Common.RequestState.Idle then
    self:ClearOperationToast()
  end
  if Request and Request.State == Common.RequestState.Uncertain then
    self:ShowOperationReason(Request.Reason)
  end
end

function M:NotifyOnOperationFinished(Result)
  if self.bClosing or Result.SeasonId ~= self.SeasonId then
    return
  end
  self.LastOperationReason = Result.Reason
  self:RefreshPage()
  if Result.bSuccess then
    if Result.Operation == Common.Operation.Activate then
      AudioManager(self):PlayUISound(self, "event:/ui/activity/1_8_season_spectrum_avtive", nil, nil)
    end
    local Request, Tree = self.FeedbackRequest, self.TreeWidget
    if Request and IsValid(Tree) and Request.NodeId == Result.NodeId and Request.SeasonId == Result.SeasonId and Request.Generation == Tree.LayoutGeneration then
      Tree:PlayOperationFeedback(Result, Request.RequestedAt)
    end
    self.FeedbackRequest = nil
    SelectNextNodeAfterActivation(self, Result)
    self:QueueOperationToast(Result)
  else
    self.FeedbackRequest = nil
    self:ClearOperationToast()
    self:ShowOperationReason(Result.Reason, Result.Response)
  end
end

function M:OnClickClose()
  self:HandleTreeKey("Back")
end

function M:Close()
  if self.bClosing then
    return
  end
  EndOpenSound(self)
  self:CancelAutoCenter()
  self:CancelDetailAnimations()
  self.FeedbackRequest = nil
  self.bClosing = true
  if IsValid(self.Level) then
    self.Level:CloseExperienceTips()
  end
  self.bExperienceTipsOpen = false
  self:ClearOperationToast()
  if IsValid(self.In) then
    self:StopAnimation(self.In)
  end
  if IsValid(self.ActivityEntry) and UIManager(self):GetUnderState() == self.ActivityEntry then
    EventManager:FireEvent(EventID.OnActivityEntryShowVisible)
    EventManager:FireEvent(EventID.OnReturnToActivityEntry)
    self.Auto_Out = nil
    M.Super.Close(self)
  elseif IsValid(self.Out) and not IsValid(self.Auto_Out) then
    self:UnbindAllFromAnimationFinished(self.Out)
    self:BindToAnimationFinished(self.Out, {
      self,
      function()
        self:UnbindAllFromAnimationFinished(self.Out)
        M.Super.Close(self)
      end
    })
    self:PlayAnimation(self.Out)
  else
    M.Super.Close(self)
  end
end

function M:OnDestroyed()
  EndOpenSound(self)
  self:CancelAutoCenter()
  self:CancelDetailAnimations()
  self.DetailNodeId, self.TitleStageId, self.FeedbackRequest = nil, nil, nil
  self.bTitleMaterialReady = false
  self.bClosing = true
  if IsValid(self.Level) then
    self.Level:CloseExperienceTips()
  end
  self.bExperienceTipsOpen = false
  self:ClearOperationToast()
  if self.Controller then
    self.Controller:UnRegisterEvent(self)
  end
  if IsValid(self.Out) then
    self:UnbindAllFromAnimationFinished(self.Out)
  end
  self:UnbindInput()
  if IsValid(self.EMScrollBox_84) then
    self.EMScrollBox_84.OnMouseButtonDown:Remove(self, self.HandleSeasonMouseButtonDown)
    self.EMScrollBox_84.OnUserScrolled:Remove(self, self.OnUserTreeScrolled)
  end
  if IsValid(self.Buff) then
    self.Buff.Btn_More:UnBindEventOnClicked(self, self.OpenBonusOverview)
  end
  if IsValid(self.TreeWidget) then
    self.TreeWidget:Clear()
  end
  self.Controller, self.Model, self.TreeWidget, self.UIConfig = nil, nil, nil, nil
  self.ActivityEntry = nil
  self.TopCurrencyResourceIds = {}
  self.StageContents, self.ScrollOffsets, self.MaterialWidgets, self.BuffContents = {}, {}, {}, {}
  M.Super.OnDestroyed(self)
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  return self:HandleSeasonPreviewKeyDown(MyGeometry, InKeyEvent)
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  return self:HandleSeasonPreviewKeyDown(MyGeometry, InKeyEvent)
end

function M:OnAnalogValueChanged(MyGeometry, Event)
  return self:HandleSeasonAnalogValueChanged(MyGeometry, Event)
end

function M:BP_GetDesiredFocusTarget()
  return self:GetSeasonFocusTarget()
end

function M:OnMouseButtonDown(MyGeometry, MouseEvent)
  return self:HandleSeasonMouseButtonDown(MyGeometry, MouseEvent)
end

AssembleComponents(M)
return M
