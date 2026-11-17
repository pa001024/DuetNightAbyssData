require("UnLua")
local CoroutineUtils = require("CoroutineUtils")
local RegionFameMapUtils = require("BluePrints.UI.WBP.Fame.RegionFameMapUtils")
local M = Class({
  "BluePrints.UI.BP_UIState_C"
})
M._components = {
  "BluePrints.UI.UIComponent.TouchComponent",
  "BluePrints.UI.UI_PC.Common.LSFocusComp",
  "BluePrints.UI.UI_PC.LevelMap.Widget.Wild.Components.TeleportPointComponent",
  "BluePrints.UI.UI_PC.LevelMap.Widget.Wild.Components.RegionPointComponent",
  "BluePrints.UI.UI_PC.LevelMap.Widget.Wild.Components.MarkPointComponent",
  "BluePrints.UI.UI_PC.LevelMap.Widget.Wild.Components.DoorIconComponent",
  "BluePrints.UI.UI_PC.LevelMap.Widget.Wild.Components.FloorBoxComponent",
  "BluePrints.UI.UI_PC.LevelMap.Widget.Wild.Components.DispatchPointComponent",
  "BluePrints.UI.UI_PC.LevelMap.Widget.Wild.Components.TaskIndicatorComponent",
  "BluePrints.UI.UI_PC.LevelMap.Widget.Wild.Components.MultiPlayerChangeCompoment",
  "BluePrints.UI.UI_PC.LevelMap.Widget.Wild.Components.DungeonCompoment",
  "BluePrints.UI.UI_PC.LevelMap.Widget.Wild.Components.MapPaneCompoment",
  "BluePrints.UI.UI_PC.LevelMap.Widget.Wild.Components.SoloTreasureComponent",
  "BluePrints.UI.UI_PC.LevelMap.Widget.Wild.Components.GatherAreaComponent"
}
local TaskUtils = require("BluePrints.UI.TaskPanel.TaskUtils")
local CommonUtils = require("Utils.CommonUtils")
local TimeUtils = require("Utils.TimeUtils")
local GuidePointLocData = require("BluePrints.UI.TaskPanel/QuestGuidePointLocData")
local FullScreenModeComp = require("BluePrints.UI.UI_PC.LevelMap.Widget.Wild.Components.FullScreenModeComponent")
local MiniMapModeComp = require("BluePrints.UI.UI_PC.LevelMap.Widget.Wild.Components.MiniMapModeComponent")
local ControlPriority = {
  Normal = 0,
  Inertia = 1,
  Stop = 2,
  Resilience = 3,
  Drag = 4
}

function M:Construct()
  self.Super.Construct(self)
  self:SetGamepadVirtualCursorFocusPosition(FVector2D(-1, -1))
  self.Scale = 0.03333333333333333
  self.WheelMaxScale = 1.25
  self.WheelMinScale = 0.5
  self.MapPanelCPP = self.Panel_Map
  self.PointPanelCPP = self.Panel_Point
  self.GamerCPP = self.Gamer
  self.DirectionCPP = self.Direction
  self.IsDragging = false
  self.IsClicked = false
  self.levelLoader = UGameplayStatics.GetGameInstance(self):GetSceneManager():GetLevelLoader()
  self.Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  self.IsInRegion = false
  self.CurrentConveyId = nil
  self.CurTrackDispatchId = nil
  self.ChangeAreaWidget = nil
  self.MapTipsWidget = nil
  self.GameState = UGameplayStatics.GetGameState(self)
  self.ScreenSize = UIManager(self):GetDesignedScreenSize(self)
  FVector2D.Div(self.ScreenSize, 2)
  self.MaxFloorId = 0
  self.CurrentFloorId = self.MaxFloorId
  self.BranchQuestMiniPointWidgets = {}
  self.BranchQuestPointWidgets = {}
  self.IndicatorWidgets = {}
  self.RegionMapIndicatorWidgets = {}
  self.DispatchPoint = {}
  self.MiniDispatchPoint = {}
  self.DispatchSelect = {}
  self.DispatchLocations = {}
  self.EnterTaskRegion = {}
  self.PointWidgetPool = {}
  self.SelectWidgetPool = {}
  self.CurClickDispatchId = 0
  self.OriginalRegionId = 0
  self.MaxMarkNum = math.floor(DataMgr.GlobalConstant.MaxMapMarkIcon.ConstantValue)
  self.MapDrawMistyMaterialInstance = UKismetMaterialLibrary.CreateDynamicMaterialInstance(self, self.MapDrawMistyMaterial)
  EventManager:AddEvent(EventID.EnterOrExitFloor, self, self.EnterOrExitFloor)
  EventManager:AddEvent(EventID.OnCommonTrack, self, self.OnCommonTrack)
  EventManager:AddEvent(EventID.OnSkipRegion, self, self.OnSkipRegion)
  EventManager:AddEvent(EventID.GameViewportSizeChanged, self, self.GameViewportSizeChanged)
  EventManager:AddEvent(EventID.ConditionComplete, self, self.OnConditionComplete)
  self:AddComponentEvent()
  self.MiniMapTrackQuestId = nil
  self.IsOpenDispatch = false
end

function M:AddComponentEvent()
end

function M:RemoveComponentEvent()
end

function M:Destruct()
  M.Super.Destruct(self)
  self:RemoveComponentEvent()
  EventManager:RemoveEvent(EventID.EnterOrExitFloor, self)
  EventManager:RemoveEvent(EventID.OnCommonTrack, self)
  EventManager:RemoveEvent(EventID.OnSkipRegion, self)
  EventManager:RemoveEvent(EventID.GameViewportSizeChanged, self)
  EventManager:RemoveEvent(EventID.OnDispatchExistingComplete, self)
  EventManager:RemoveEvent(EventID.ConditionComplete, self)
  self:RemoveTimer("TickRegionMapImageOpen")
  self:RemoveTimer("TickPointActivityTime")
  if self.ModeComp then
    self.ModeComp:OnDestruct(self)
  end
  self:ClearData()
  if self.Indicator then
    self.Indicator:RemoveFromParent()
  end
  self:RemoveTrackIndicator()
  if self.MarkPanel then
    self.MarkPanel:RemoveFromParent()
  end
  if self.RegionInfo then
    self.RegionInfo:RemoveFromParent()
  end
  if self.LevelMap_Convey_Widget_PC then
    self.LevelMap_Convey_Widget_PC:RemoveFromParent()
  end
  if self.TureHardBoss_MapTips then
    self.TureHardBoss_MapTips:RemoveFromParent()
  end
  if self.ChangeAreaWidget then
    self.ChangeAreaWidget:RemoveFromParent()
  end
  if self.Panel_Close then
    self.Panel_Close:SetVisibility(ESlateVisibility.Collapsed)
  end
  if self.GamepadSelect then
    self.GamepadSelect:RemoveFromParent()
    self.GamepadSelect = nil
  end
  if self.InteractivePanel then
    self.InteractivePanel.WBox:ClearChildren()
  end
  self.Panel_Point:ClearChildren()
  self.PointWidgetPool = {}
  self.SelectWidgetPool = {}
  self:RemoveFocusTarget("Right")
  if self.ColorBg then
    self.ColorBg:RemoveFromParent()
  end
end

function M:ClearData()
  if self.FloorWidget then
    self.FloorWidget:ClearData()
  end
  if self.SelectWidgetTable then
    self.SelectWidgetTable = {}
  end
  if self.MapImage then
    self.MapImage:RemoveFromParent()
    self.MapImage = nil
  end
  self:RemoveTrackIndicator()
end

function M:Init(IsMiniMap, RegionID, MainMap, InitCompleteFunc)
  self.IsInit = true
  self.IsMiniMap = IsMiniMap
  if DataMgr.Region[RegionID] and DataMgr.Region[RegionID].RegionMapId then
    self.RegionID = DataMgr.RegionMap[DataMgr.Region[RegionID].RegionMapId].RegionId
  else
    self.RegionID = RegionID
  end
  self.MainMap = MainMap
  local ModeCompProto = IsMiniMap and MiniMapModeComp or FullScreenModeComp
  self.ModeComp = setmetatable({}, {__index = ModeCompProto})
  self.ModeComp:SetHost(MainMap)
  self.InitComplete = false
  if self.CoroutineInitObj then
    coroutine.close(self.CoroutineInitObj)
  end
  if self.InitCoroutines then
    for _, Coroutine in pairs(self.InitCoroutines) do
      coroutine.close(Coroutine)
    end
  end
  local Avatar = GWorld:GetAvatar()
  if self.RegionID and DataMgr.Region[self.RegionID] and Avatar.CurrentRegionId ~= 100104 or self.IsMiniMap then
    self.Panel_Empty:SetVisibility(ESlateVisibility.Collapsed)
    self.IsEmpty = false
  else
    self.Panel_Empty:SetVisibility(ESlateVisibility.HitTestInvisible)
    self.Panel_Gamer:SetVisibility(ESlateVisibility.Collapsed)
    self.Text_Describe:SetText(GText("UI_Banned_Des_Map"))
    self.IsEmpty = true
    self.ModeComp:SetSliderZoomVisible(false)
    self.ModeComp:SetWildMapKeysShow(false)
    local PageHost = self.ModeComp:GetPageHost()
    if PageHost and PageHost.SetTabVisible then
      PageHost:SetTabVisible(false)
    end
    self.ModeComp:SetEntranceDispatchVisible(false)
    local fw = self.ModeComp:GetFloorWidget()
    if fw then
      fw:SetVisibility(ESlateVisibility.Collapsed)
    end
    self:PlayAnimation(self.Auto_In)
    self.InitComplete = true
    self.ModeComp:SetLocationBtnVisible(false)
    self.ModeComp:SetReturnHomeVisible(false)
    self:PlayAnimation(self.WhiteBg)
    return
  end
  self.RegionData = DataMgr.Region[self.RegionID]
  if not self.IsMiniMap and self.MainMap and self.MainMap.FamePreview then
    self.MainMap.FamePreview:SetRegionName(self.MainMap)
  end
  if self.RegionData.IsBlackBg then
    self:PlayAnimation(self.BlackBg)
  else
    self:PlayAnimation(self.WhiteBg)
  end
  self.InitCompleteFunc = InitCompleteFunc
  self.InitCoroutines = {}
  self.CoroutineInitObj = CoroutineUtils.CreateCoroutine(self.InitCoroutine)
  coroutine.resume(self.CoroutineInitObj, self)
end

function M:InitCoroutine()
  if self.RegionData.RegionMapImage then
    self.MapRotation = self.RegionData.RegionRotation or 0
    local RegionMapImageClass
    if CommonUtils.GetDeviceTypeByPlatformName(self) == "Mobile" then
      local MobilePath = string.gsub(self.RegionData.RegionMapImage, "Widget/RegionMap", "Mobile/RegionMap")
      local Name = string.sub(MobilePath, string.find(MobilePath, "%.") + 1)
      MobilePath = string.gsub(MobilePath, Name, Name .. "_Radar_M")
      local MobileClass = LoadClass(MobilePath)
      if MobileClass then
        RegionMapImageClass = MobileClass
      end
    end
    RegionMapImageClass = RegionMapImageClass or LoadClass(self.RegionData.RegionMapImage)
    self.MapImage = UIManager(self):_CreateWidgetByUMGClass(RegionMapImageClass, nil, nil, nil, false)
    self.MapImage:SetVisibility(self.ModeComp:GetMapImageVisibility())
    if self.MapImage then
      self.Panel_Map:AddChild(self.MapImage)
      self.MapImage:SetRenderTransformAngle(self.MapRotation)
      local half = UKismetMathLibrary.Vector2D_One() / 2
      local anchors = self.MapImage.Slot:GetAnchors()
      anchors.Minimum = half
      anchors.Maximum = half
      self.MapImage.Slot:SetAnchors(anchors)
      self.MapImage.Slot:SetAutoSize(true)
      self.MapImage.Slot:SetAlignment(half)
      self.NewMapType = self.MapImage.Img_Map == nil
      self.AllMapImage:Clear()
      self.MapImage2LocalPos:Clear()
      self.AllMapImage:Append(UUIFunctionLibrary.GetAllImageWidget(self.MapImage))
      self.MapFog = {}
      if not self.NewMapType then
        self:CreateMapFog(self.MapImage.Img_Map, self.MaxFloorId, self.RegionID)
      else
        self.MapImageTable = {}
        self.MapBoxMax = FVector2D(0, 0)
        self.MapBoxMin = FVector2D(0, 0)
        local mapJointOffset
        local tempRotation = self.MapRotation
        self.MapRotation = 0
        local tempScale = FVector2D()
        tempScale:Set(self.MapScale.X, self.MapScale.Y)
        if 0 == self.MapScale.X or 0 == self.MapScale.Y then
          self.MapScale:Set(1, 1)
        end
        for _, subRegionId in pairs(self.RegionData.IsRandom) do
          if self.MapImage[subRegionId] then
            local tempImage = self.MapImage[subRegionId]
            self.MapImageTable[subRegionId] = tempImage
            self:CreateMapFog(tempImage, self.MaxFloorId, subRegionId)
            local subRegionData = DataMgr.SubRegion[subRegionId]
            if subRegionData and subRegionData.SubRegionCenter and #subRegionData.SubRegionCenter > 1 then
              if not mapJointOffset then
                mapJointOffset = tempImage.Slot:GetPosition()
                self.MapImageCenter = FVector2D(subRegionData.SubRegionCenter[1], subRegionData.SubRegionCenter[2])
              else
                local position = self:TransformWorldLocToUILoc(subRegionData.SubRegionCenter[1], subRegionData.SubRegionCenter[2]) / self.MapScale + mapJointOffset
                tempImage.Slot:SetPosition(position)
                if self.MapImage["Panel_" .. subRegionId] then
                  self.MapImage["Panel_" .. subRegionId].Slot:SetPosition(position)
                end
              end
              tempImage:ForceLayoutPrepass()
              local tempPos = tempImage.Slot:GetPosition()
              local tempSize = tempImage.Slot:GetSize()
              self.MapBoxMax:Set(math.max(self.MapBoxMax.X, tempPos.X + tempSize.X / 2), math.max(self.MapBoxMax.Y, tempPos.Y + tempSize.Y / 2))
              self.MapBoxMin:Set(math.min(self.MapBoxMin.X, tempPos.X - tempSize.X / 2), math.min(self.MapBoxMin.Y, tempPos.Y - tempSize.Y / 2))
            else
              error("子区域" .. subRegionId .. "缺少Grdiframe坐标！")
            end
          end
        end
        local centerOffset = (self.MapBoxMax + self.MapBoxMin) / -2
        self.MapImage.Main:SetRenderTranslation(centerOffset)
        self.MapImageCenter = (centerOffset * -1 - mapJointOffset) / self.Scale + self.MapImageCenter
        self.MapRotation = tempRotation
        self.MapScale:Set(tempScale.X, tempScale.Y)
      end
    end
  end
  if not self.NewMapType then
    local center = FVector2D()
    if self.RegionData.RegionMapImageCenter and #self.RegionData.RegionMapImageCenter > 1 then
      center:Set(self.RegionData.RegionMapImageCenter[1], self.RegionData.RegionMapImageCenter[2])
    end
    self.MapImageCenter = center
  end
  self.MapScale = FVector2D(1, 1)
  self.CurrentDragOffset = FVector2D()
  self.BuildingFloor2Map = {}
  self.BuildingName2Map = {}
  self.BulidingState = {}
  self.LimitOffset = nil
  self.DragLimitOffset = nil
  self.TaskArea = {}
  self.SelectWidgetTable = {}
  self.IsConveyClicked = false
  self.ModeComp:InitMode(self)
  self:InitComponentCoroutine()
  coroutine.yield()
  self:InitMapFog()
  if self.DefaultFloorId and self.FloorWidgetTable and self.FloorWidgetTable[self.DefaultFloorId] then
    self.FloorWidgetTable[self.DefaultFloorId].Btn.OnClicked:Broadcast()
    self.FloorWidgetTable[self.DefaultFloorId]:PlayAnimation(self.FloorWidgetTable[self.MaxFloorId].Click)
    self.FloorWidgetTable[self.DefaultFloorId].SizeBox:SetRenderOpacity(self.IsInRegion and 1 or 0)
    self.LastFloorWidget = self.FloorWidgetTable[self.DefaultFloorId]
  elseif self.FloorWidgetTable and CommonUtils.IsEmpty(self.FloorWidgetTable) then
    self:OnScaleChange(self.CurrentPercent)
  end
  self:InitTaskArea(function()
    if self.InitCompleteFunc then
      self.InitCompleteFunc()
    end
    self:InitDispatchCondition()
    self.InitComplete = true
    self.CoroutineInitObj = nil
    if self.TrackTarget then
      self:CreateTrackIndicator(self.TrackTarget)
    end
    self.ModeComp:PostInit(self)
  end)
end

function M:InitCoroutineCheck(Index)
  if not Index then
    return
  end
  self.InitCoroutines[Index] = nil
  DebugPrint("RegionMap InitCoroutineCheck", Index)
  if CommonUtils.IsEmpty(self.InitCoroutines) then
    coroutine.resume(self.CoroutineInitObj)
  end
end

function M:InitInMiniMap()
  self.Panel_Gamer:SetVisibility(ESlateVisibility.Collapsed)
  self.Panel_Bg:SetVisibility(ESlateVisibility.Collapsed)
  self.BackgroundBlur:SetVisibility(ESlateVisibility.Collapsed)
  self:SetVisibility(ESlateVisibility.HitTestInvisible)
  if self.MapImage then
    self.MapImage:SetRenderOpacity(self.BattleMapOpacity)
  end
  self.MiniMapRad = 135
  local Avatar = GWorld:GetAvatar()
  self:OnSkipRegion(Avatar.CurrentRegionId)
  self:AddTimer(0.1, function()
    if MissionIndicatorManager.TrackingSpecialSideQuestChainId and DataMgr.QuestChain[MissionIndicatorManager.TrackingSpecialSideQuestChainId] and DataMgr.QuestChain[MissionIndicatorManager.TrackingSpecialSideQuestChainId].SpecialQuestDisplayName and DataMgr.QuestChain[MissionIndicatorManager.TrackingSpecialSideQuestChainId].QuestNpcId then
      MissionIndicatorManager:ActiveMissionIndicatorByRegionMap(DataMgr.QuestChain[MissionIndicatorManager.TrackingSpecialSideQuestChainId].SpecialQuestDisplayName, DataMgr.QuestChain[MissionIndicatorManager.TrackingSpecialSideQuestChainId].QuestNpcId)
    end
  end)
  self.MarkPointTargetActor = nil
end

function M:MinimapDelayMapImagePos(Reason)
  if not self.MinimapDelayMapImagePosReason then
    self.MinimapDelayMapImagePosReason = {}
  end
  table.insert(self.MinimapDelayMapImagePosReason, Reason)
  DebugPrint("MinimapDelayMapImagePos", Reason)
  if #self.MinimapDelayMapImagePosReason >= 2 then
    self:AddTimer(1, function()
      DebugPrint("TickRegionMapImageOpen")
      self:GetTeleportLocalPos()
      self.ImageLocalSize = FVector2D(512, 512)
      self:GetMapImageLocalPos()
      self.TickRegionMapImageOpen = true
    end)
  end
end

function M:InitInRegionMap()
  AudioManager(self):PlayUISound(self, "event:/ui/common/map_switch_to_level", "", nil)
  self.GameInputModeSubsystem = UGameInputModeSubsystem.GetGameInputModeSubsystem(self)
  if not self.GamepadSelect then
    self.GamepadSelect = NewObject(LoadClass("/Game/UI/WBP/Map/Widget/WBP_Map_Select.WBP_Map_Select_C"), self)
    self.Panel_Gamer:GetParent():AddChild(self.GamepadSelect)
    self:AdjustSlot(self.GamepadSelect.Slot)
  end
  self.GamepadSelect:SetVisibility(self.GameInputModeSubsystem:GetCurrentInputType() == ECommonInputType.Gamepad and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
  self.GamepadSelect:PlayAnimation(self.GamepadSelect.Normal)
  self:AddInputMethodChangedListen()
  self:SetControlPriority(ControlPriority.Normal)
  self:SetVisibility(ESlateVisibility.Visible)
  if self.RegionData.RegionMapWheelScale then
    self.WheelMinScale = self.RegionData.RegionMapWheelScale[1]
    self.WheelMaxScale = self.RegionData.RegionMapWheelScale[2]
  end
  self.CurrentFloorId = self.MaxFloorId
  self.Panel_Bg:SetVisibility(ESlateVisibility.HitTestInvisible)
  if self.ColorBg then
    self.ColorBg:RemoveFromParent()
    self.ColorBg = nil
  end
  if self.RegionData.BgBlueprintPath then
    self.ColorBg = UIManager(self):CreateWidgetAsync(nil, self.CoroutineInitObj, self.RegionData.BgBlueprintPath)
  end
  if self.ColorBg then
    self.Panel_Bg:AddChild(self.ColorBg)
    local Anchors = self.ColorBg.Slot:GetAnchors()
    Anchors.Minimum = UKismetMathLibrary.Vector2D_Zero()
    Anchors.Maximum = UKismetMathLibrary.Vector2D_One()
    self.ColorBg.Slot:SetAnchors(Anchors)
    self.ColorBg.Slot:SetAutoSize(true)
    self.ColorBg.Slot:SetOffsets(FMargin())
  end
  self.BackgroundBlur:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self:PlayAnimation(self.Auto_In)
  self.BackgroundScale = FVector2D(self.BackgroundMinScale.X, self.BackgroundMinScale.Y)
  self.MapImage:SetRenderScale(self.MapScale)
  self.MapImage:SetRenderOpacity(self.RegionMapOpacity)
  self.Bg_Map:SetRenderScale(self.BackgroundMinScale)
  self.CurrentInnerSubRegionId = nil
  self.CurrentInnerId = nil
  self.RegionIcon = nil
  self.WorldId = nil
  for _, MapData in pairs(DataMgr.WorldMap) do
    for _, regionMapId in pairs(MapData.WorldMapRegion) do
      if self.RegionID == DataMgr.RegionMap[regionMapId].RegionId then
        self.RegionIcon = MapData.RegionIcon
        self.WorldId = MapData.WorldMapId
        break
      end
    end
  end
  self.Panel_Gamer:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self.WS_Indoor:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  local Avatar = GWorld:GetAvatar()
  self.IsInRegion = Avatar.CurrentRegionId and DataMgr.SubRegion[Avatar.CurrentRegionId].RegionId == self.RegionID
  if self.IsInRegion and not DataMgr.SubRegion[Avatar.CurrentRegionId].NotShowInRegionMap then
    self.WS_Indoor:SetActiveWidgetIndex(0)
    self.Direction:SetVisibility(UE4.ESlateVisibility.Collapsed)
    self.Gamer:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
    self.gamerLoc = self:TransformWorldLocToUILoc(self.Player.CurrentLocation.X, self.Player.CurrentLocation.Y)
    self.Gamer:SetRenderTranslation(self.gamerLoc)
    self.Direction:SetRenderTranslation(self.gamerLoc)
    self.Direction:SetRenderTransformAngle(self.Player:GetController().PlayerCameraManager:GetCameraRotation().Yaw + self.MapRotation + 90)
    self.Gamer:SetRenderTransformAngle(self.Player.CurrentRotation.Yaw + self.MapRotation + 90)
  else
    if self.IsInRegion then
      self.CurrentInnerSubRegionId = Avatar.CurrentRegionId
      self.WS_Indoor:SetActiveWidgetIndex(1)
    else
      local RegionMapId = DataMgr.Region[DataMgr.Subregion[Avatar.CurrentRegionId].RegionId].RegionMapId
      local SpecialCheck = RegionMapId and DataMgr.RegionMap[RegionMapId].RegionId == self.RegionID or false
      if SpecialCheck then
        self.CurrentInnerSubRegionId = Avatar.CurrentRegionId
        self.WS_Indoor:SetActiveWidgetIndex(1)
      else
        self.WS_Indoor:SetVisibility(ESlateVisibility.Collapsed)
      end
    end
    self.gamerLoc = nil
  end
  if not self.RegionInfo then
    self.RegionInfo = self:CreateWidgetAsync("RegionMapRegionInfo", self.CoroutineInitObj)
    self.ModeComp:AddChildToAreaInfo(self.RegionInfo)
    self.RegionInfo.Btn_ShowUp:BindEventOnClicked(self, self.OnClickOpenRegionList)
    self.RegionInfo.Btn_Name.OnClicked:Clear()
    self.RegionInfo.Btn_Name.OnClicked:Add(self, self.OnClickOpenRegionList_Sound)
    self.RegionInfo.Impression_Dimension:UnBindEventOnClicked(self, self.OnClickDimension)
    self.RegionInfo.Impression_Dimension:BindEventOnClicked(self, self.OnClickDimension)
    self:AddLSFocusTarget(self.RegionInfo.Impression_Dimension.Key_Dimension, self.RegionInfo.Impression_Dimension, "Right", true)
    local IconTexture = TaskUtils:GetIconTextureByTrackQuestChainType()
    if IconTexture then
      self.RegionInfo.GuidePoint.Img_GuidePoint_Icon:SetBrushResourceObject(IconTexture)
    end
    self.RegionInfo:SetVisibility(ESlateVisibility.Collapsed)
  end
  if self:CheckIsTrackingQuest(self.RegionID) then
    self.RegionInfo.GuidePoint:PlayAnimation(self.RegionInfo.GuidePoint.Loop, 0, 0)
    self.RegionInfo.Panel_Guidepoint:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self.RegionInfo.GuidePoint:StopAllAnimations()
    self.RegionInfo.Panel_Guidepoint:SetVisibility(ESlateVisibility.Collapsed)
  end
  self.RegionInfo:Init(self.RegionID, self.ModeComp:GetImpressionSpacer())
  if self.MapImage then
    self.MapImage:SetRenderTranslation(self.CurrentDragOffset)
    self.Bg_Map:SetRenderTranslation(self.CurrentDragOffset * self.BackgroundDragRatio)
  end
  self.Panel_Gamer:SetRenderTranslation(self.CurrentDragOffset)
  self.Panel_Point:SetRenderTranslation(self.CurrentDragOffset)
  self.FloorWidget = self.ModeComp:GetFloorWidget()
  self.FloorWidget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  if not self.ChanllengeTips then
    local TipsBpPath = "WidgetBlueprint'/Game/UI/WBP/AreaCoop/Widget/WBP_AreaCoop_MapTips.WBP_AreaCoop_MapTips'"
    self.ChanllengeTips = UIManager(self):CreateWidgetAsync(nil, self.CoroutineInitObj, TipsBpPath)
    self.ModeComp:AddChildToConveyAreaCoop(self.ChanllengeTips)
    self.ChanllengeTips:SetVisibility(ESlateVisibility.Collapsed)
    self.ChanllengeTips.Parent = self
  end
  self:InitConveyWidget()
  if not self.InteractivePanel then
    self.InteractivePanel = self.ModeComp:GetInteractiveLocatePanel()
    local Item1 = self:CreateWidgetAsync("RegionMapSelectItem", self.CoroutineInitObj)
    self.InteractivePanel.WBox:AddChild(Item1)
    Item1.Img_Icon:SetBrushResourceObject(self.Gamer.Brush.ResourceObject)
    Item1.Text_Interactive:SetText(GText("UI_RegionMap_GotoCurrentPosition"))
    Item1.Button_Area.OnClicked:Add(self, self.JumpToCurrentPosition)
    local Item2 = self:CreateWidgetAsync("RegionMapSelectItem", self.CoroutineInitObj)
    self.InteractivePanel.WBox:AddChild(Item2)
    Item2.Img_Icon:SetBrushFromTexture(LoadObject("/Game/UI/Texture/Dynamic/Atlas/GuidePoint/T_Gp_SideMission.T_Gp_SideMission"))
    Item2.Text_Interactive:SetText(GText("UI_RegionMap_GotoCurrentTask"))
    Item2.Button_Area.OnClicked:Add(self, self.JumpToTaskPosition)
    self.ModeComp:BindLocationBtn(self)
  end
  self.BgHeight = FVector2D(0, self.ModeComp:GetTabTopHeight())
  if not self.Indicator then
    self.Indicator = self:CreateWidgetAsync("RegionMapIndicator", self.CoroutineInitObj)
    self.Panel_Floor:AddChild(self.Indicator)
    self:AdjustSlot(self.Indicator.Slot)
  end
  self.Indicator:Init(self, self.ScreenSize - self.BgHeight, self.Gamer, true)
  self.Indicator.Slot:SetZOrder(0)
  self:UpdateLimitOffset()
  if self.gamerLoc and not DataMgr.SubRegion[Avatar.CurrentRegionId].NotShowInRegionMap then
    self:MoveMapTo(self.gamerLoc * -1)
  elseif self.CurrentInnerSubRegionId then
    local HasInnerSubRegion = false
    for _, RegionPointData in pairs(DataMgr.RegionPoint) do
      if RegionPointData.TargetSubRegion then
        for _, TargetSbugRegionId in pairs(RegionPointData.TargetSubRegion) do
          if TargetSbugRegionId == self.CurrentInnerSubRegionId then
            self.CurrentInnerId = RegionPointData.Id
            local Pos = self:TransformWorldLocToUILoc(RegionPointData.Pos[1], RegionPointData.Pos[2])
            self.Gamer_Indoor:SetRenderTranslation(Pos)
            self:MoveMapTo(Pos * -1)
            HasInnerSubRegion = true
            break
          end
        end
      end
    end
    if not HasInnerSubRegion then
      self.WS_Indoor:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
  self.Panel_Close = self.ModeComp:GetPanelCloseButton()
  self.Panel_Close.OnClicked:Clear()
  self.Panel_Close.OnClicked:Add(self, self.OnPanelClose)
  self.ModeComp:SetSliderZoomVisible(true)
  self:InitTouchLayer(self.Player, 0, 0, true)
  self:AddStaticSubTouchItem("RegionMapLayer", self.Panel_Touch, {
    MultiMove = self.TouchWildMapMultiMove,
    Down = self.OnRegionTouchDown,
    Move = self.OnRegionTouchMove,
    Up = self.OnRegionTouchUp
  })
  if _G.ShowRegionmapPane then
    self.Panel_Touch:SetVisibility(ESlateVisibility.Collapsed)
  end
end

function M:InitConveyWidget()
  if not self.LevelMap_Convey_Widget_PC then
    self.LevelMap_Convey_Widget_PC = self:CreateWidgetAsync("RegionMapConvey", self.CoroutineInitObj)
    self.ModeComp:AddChildToConvey(self.LevelMap_Convey_Widget_PC)
    self.LevelMap_Convey_Widget_PC.Text_LockTips:SetText(GText("UI_TELEPORTPOINT_UNLOCK"))
    self.LevelMap_Convey_Widget_PC.Btn_Go:SetText(GText("UI_MECHANISM_105"))
    self.LevelMap_Convey_Widget_PC.Btn_CancelGo:SetText(GText("UI_QUEST_STOPTRACK"))
    self.LevelMap_Convey_Widget_PC.Btn_Track:SetText(GText("UI_RegionMap_Track"))
    self.LevelMap_Convey_Widget_PC.Btn_Go:BindEventOnClicked(self, self.OnConveyClicked)
    self.LevelMap_Convey_Widget_PC.Btn_CancelGo:BindEventOnClicked(self, self.OnRecurringTaskCancelTrack)
    self.LevelMap_Convey_Widget_PC.Btn_CancelGo:TryOverrideSoundFunc(self.OnTraceSound)
    self.LevelMap_Convey_Widget_PC.Btn_Track:BindEventOnClicked(self, self.OnConveyTrace)
    self.LevelMap_Convey_Widget_PC.Btn_Track:TryOverrideSoundFunc(self.OnTraceSound)
    self.LevelMap_Convey_Widget_PC.Btn_Go_Track:BindEventOnClicked(self, self.OnConveyGoTrace)
    self.LevelMap_Convey_Widget_PC.Btn_Go_Track:TryOverrideSoundFunc(self.OnTraceSound)
    self.LevelMap_Convey_Widget_PC.Btn_Go_Track:SetText(GText("UI_RegionMap_Track"))
    self.LevelMap_Convey_Widget_PC:InitWildMap(self)
    self:SetRecurringTaskConveyMode(false)
  end
  self.LevelMap_Convey_Widget_PC:SetVisibility(ESlateVisibility.Collapsed)
end

function M:OnConveyGoTrace()
  if self.OnConveyGoTrace_Component then
    self.OnConveyGoTrace_Component(self)
  end
end

function M:UpdateRecurringTaskConveyVisibility(bVisible)
  self.bRecurringTaskConveyMode = bVisible
  if bVisible then
    self.LevelMap_Convey_Widget_PC.Switch_Button:SetActiveWidgetIndex(0)
  end
  self.LevelMap_Convey_Widget_PC.Btn_CancelGo:SetVisibility(bVisible and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
  self.LevelMap_Convey_Widget_PC.Btn_Go:SetText(GText(bVisible and "UI_Dispatch_GotoNear" or "UI_MECHANISM_105"))
  self.LevelMap_Convey_Widget_PC:UpdateButtonGamepadHints(self.GameInputModeSubsystem:GetCurrentInputType())
end

function M:SetRecurringTaskConveyMode(bEnabled)
  self:UpdateRecurringTaskConveyVisibility(bEnabled)
end

function M:RefreshRecurringTaskConveyMode(PointType, PointId)
  self.CurrentConveyPointType = PointType
  self:UpdateRecurringTaskConveyVisibility(RegionFameMapUtils.IsRecurringTaskPointTracked(PointType, PointId))
end

function M:OnRecurringTaskCancelTrack()
  if not self.bRecurringTaskConveyMode then
    return
  end
  RegionFameMapUtils.StopMapTrack()
  self:SetRecurringTaskConveyMode(false)
  self:ClosePanel(false)
end

function M:InitDispatchCondition()
  self.ModeComp:InitDispatchCondition(self)
end

function M:OnReturnKeyDown()
  if self.ChangeAreaWidget and self.ChangeAreaWidget:GetVisibility() == ESlateVisibility.SelfHitTestInvisible then
    self:ClosePanel()
    return true
  end
  return false
end

function M:CreateMapFog(MapWidget, FloorId, SubRegionId)
  SubRegionId = self.NewMapType and SubRegionId or self.RegionID
  local MapTable = UUIFunctionLibrary.GetAllImageWidget(MapWidget):ToTable()
  if not self.MapFog[SubRegionId] then
    self.MapFog[SubRegionId] = {}
  end
  if not self.MapFog[SubRegionId][FloorId] then
    self.MapFog[SubRegionId][FloorId] = {}
  end
  local NoFog = DataMgr.Region[self.RegionID].CloseBlock
  for Index, Map in pairs(MapTable) do
    local Material = self.ModeComp:GetMistyMaterial(self)
    Material:SetTextureParameterValue("Map", Map.Brush.ResourceObject)
    Material:SetScalarParameterValue("Layer", FloorId)
    Material:SetScalarParameterValue("Appear", NoFog and 0 or 1)
    Map:SetBrushFromMaterial(Material)
    self.MapFog[SubRegionId][FloorId][Index] = {Widget = Map, Material = Material}
  end
end

function M:InitMapFog()
  if self.ModeComp:IsMiniMap() then
    return
  end
  UKismetRenderingLibrary.ClearRenderTarget2D(self, self.MapMistyRT)
  UKismetRenderingLibrary.ClearRenderTarget2D(self, self.MapMistyRT2)
  self:AddTimer(0.01, function()
    self:GetTeleportLocalPos()
    self:GetMapImageLocalPos()
    self.TickRegionMapImageOpen = true
  end)
end

function M:UpdateMapImageFog()
  if not self.MapImage then
    return
  end
  local AddX = 100000
  local AddY = 100000
  local TempPos
  for SubRegionId, table1 in pairs(self.MapFog) do
    for FloorId, table2 in pairs(table1) do
      for _, MapData in pairs(table2) do
        TempPos = self.MapImage2LocalPos:Find(MapData.Widget)
        AddX = math.min(AddX, TempPos.X)
        AddY = math.min(AddY, TempPos.Y)
      end
    end
  end
  self.MapImageAddVector = FVector2D(AddX, AddY)
  self.MapPosPer = USlateBlueprintLibrary.TransformVectorAbsoluteToLocal(self.MapImage:GetCachedGeometry(), FVector2D(512, 512))
  self.MapPosPer = USlateBlueprintLibrary.TransformVectorLocalToAbsolute(self:GetCachedGeometry(), self.MapPosPer)
  self.MapPosPer:Set(math.abs(self.MapPosPer.X), math.abs(self.MapPosPer.Y))
  for SubRegionId, table1 in pairs(self.MapFog) do
    for FloorId, table2 in pairs(table1) do
      table.sort(table2, function(X, Y)
        local PosX = self.MapImage2LocalPos:Find(X.Widget)
        local PosY = self.MapImage2LocalPos:Find(Y.Widget)
        if PosX.Y == PosY.Y then
          return PosX.X < PosY.X
        else
          return PosX.Y < PosY.Y
        end
      end)
      for Index, MapData in pairs(table2) do
        local Material = MapData.Material
        local Pos = self.MapImage2LocalPos:Find(MapData.Widget)
        FVector2D.Sub(Pos, self.MapImageAddVector)
        FVector2D.Div(Pos, self.MapPosPer)
        local LinerColor = FLinearColor(Pos.X, Pos.Y, 0, 0)
        Material:SetVectorParameterValue("Offset", LinerColor)
        Material:SetScalarParameterValue("Rotator", self.MapRotation / 360.0)
        MapData.Offset = LinerColor
        if _G.ShowRegionmapPane and not self.IsMiniMap then
          if not self.PaneBtns then
            self.PaneBtns = {}
          end
          if not self.PaneBtns[FloorId] then
            self.PaneBtns[FloorId] = {}
          end
          if not self.PaneBtns[FloorId][Index] then
            self.PaneBtns[FloorId][Index] = {}
          end
          local Pane = UIManager(self):CreateWidget("/Game/UI/WBP/Map/Widget/RegionMap/WBP_Map_Pane.WBP_Map_Pane_C")
          MapData.Widget:GetParent():AddChild(Pane)
          if UKismetMathLibrary.ClassIsChildOf(Pane.Slot:GetClass(), UUniformGridSlot:StaticClass()) then
            Pane.Slot:SetRow(MapData.Widget.Slot.Row)
            Pane.Slot:SetColumn(MapData.Widget.Slot.Column)
            Pane.Text:SetText(Index)
          else
            Pane.Slot:SetAnchors(MapData.Widget.Slot:GetAnchors())
            Pane.Slot:SetPosition(MapData.Widget.Slot:GetPosition())
            Pane.Slot:SetAlignment(MapData.Widget.Slot:GetAlignment())
            Pane.Slot:SetZOrder(1)
            Pane.Text:SetText(Index)
          end
          Pane:SetRenderTransformAngle(360 - self.MapRotation)
          for i = 0, 15 do
            Pane["WBP_Map_PaneBtn_" .. i]:Init(Index, i + 1, FloorId, self)
            self.PaneBtns[FloorId][Index][i + 1] = Pane["WBP_Map_PaneBtn_" .. i]
          end
        end
      end
    end
  end
  local ShowFogAnimId = {}
  if not self.IsMiniMap and GWorld.GameInstance.ShowFogAnimId then
    for _, Id in pairs(GWorld.GameInstance.ShowFogAnimId) do
      ShowFogAnimId[Id] = true
    end
    local ShowId = GWorld.GameInstance.ShowFogAnimId[#GWorld.GameInstance.ShowFogAnimId]
    if self.Teleport2LocalPos[ShowId] then
      local Pos = self.Teleport2LocalPos[ShowId]
      FVector2D.Sub(Pos, self.MapImageAddVector)
      FVector2D.Div(Pos, self.MapPosPer)
      self.ShowFogPos = FLinearColor(Pos.X, Pos.Y, 0, 0)
    end
  end
  local AnimId = {}
  if self.TeleportState then
    for Id, State in pairs(self.TeleportState) do
      if State or Const.UnlockRegionTeleport then
        local ShowAnimId = ShowFogAnimId[Id] and Id or nil
        if not ShowAnimId then
          self:UpdateSingleMapFogByTeleport(DataMgr.TeleportPoint[Id].Block, true, nil)
        else
          table.insert(AnimId, ShowAnimId)
        end
      end
    end
  end
  if not self.IsInDungeon then
    local Avatar = GWorld:GetAvatar()
    for Id, Data in pairs(DataMgr.MapFogCondition) do
      if Data.RegionId == self.RegionID and (ConditionUtils.CheckCondition(Avatar, Id) or Const.UnlockRegionTeleport) then
        self:UpdateSingleMapFogByTeleport(Data.Block, true, nil)
      end
    end
  end
  for _, ShowAnimId in pairs(AnimId) do
    if self.TeleportPoints[ShowAnimId] then
      self.TeleportPoints[ShowAnimId]:PlayAnimation(self.TeleportPoints[ShowAnimId].FirstUnlock)
    end
    self:UpdateSingleMapFogByTeleport(DataMgr.TeleportPoint[ShowAnimId].Block, true, ShowAnimId)
  end
  if self.ShowFogPos then
    local Seconds, PartialSeconds = UGameplayStatics.GetAccurateRealTime()
    local Time = Seconds + PartialSeconds
    for _, table1 in pairs(self.MapFog) do
      for _, table2 in pairs(table1) do
        for _, MapData in pairs(table2) do
          local Material = MapData.Material
          if Material then
            Material:SetVectorParameterValue("Position", self.ShowFogPos)
            Material:SetScalarParameterValue("Time", Time)
          end
        end
      end
    end
    AudioManager(self):PlayUISound(self, "event:/ui/common/map_mist_disappear", nil, nil)
  end
  if not self.IsMinimap then
    GWorld.GameInstance.ShowFogAnimId = nil
  end
end

function M:UpdateSingleMapFogByTeleport(TeleportJson, ShowFog, ShowAnimId)
  if not TeleportJson then
    return
  end
  local Liner
  if ShowAnimId and self.Teleport2LocalPos[ShowAnimId] then
    if self.IsMiniMap or not self.ShowFogPos then
      local Pos = self.Teleport2LocalPos[ShowAnimId]
      FVector2D.Sub(Pos, self.MapImageAddVector)
      FVector2D.Div(Pos, self.MapPosPer)
      Liner = FLinearColor(Pos.X, Pos.Y, 0, 0)
    else
      Liner = self.ShowFogPos
    end
  end
  local Seconds, PartialSeconds = UGameplayStatics.GetAccurateRealTime()
  local Time = Seconds + PartialSeconds
  local MistyMaterial = self.MapDrawMistyMaterialInstance
  local RTRenderTarget
  if self.IsMiniMap then
    RTRenderTarget = self.MapMistyRTMiniMap
  elseif Liner then
    RTRenderTarget = self.MapMistyRT
  else
    RTRenderTarget = self.MapMistyRT2
  end
  for _, Block in pairs(TeleportJson) do
    local SubRegionId = self.NewMapType and Block.SubRegionId or self.RegionID
    if SubRegionId and self.MapFog[SubRegionId] and self.MapFog[SubRegionId][Block.FloorId] and self.MapFog[SubRegionId][Block.FloorId][Block.Big] then
      if ShowFog then
        local MapData = self.MapFog[SubRegionId][Block.FloorId][Block.Big]
        local MapMaterial = MapData.Material
        MistyMaterial:SetVectorParameterValue("Offset", MapData.Offset or MapMaterial:K2_GetVectorParameterValue("Offset"))
        MistyMaterial:SetScalarParameterValue("Layer", Block.FloorId)
        for _, Index in pairs(Block.Small) do
          MistyMaterial:SetScalarParameterValue("Pos", Index - 1)
          UKismetRenderingLibrary.DrawMaterialToRenderTarget(self, RTRenderTarget, MistyMaterial)
        end
        if Liner then
          MapMaterial:SetVectorParameterValue("Position", Liner)
          MapMaterial:SetScalarParameterValue("Time", Time)
        end
      end
    elseif Const.EnableTaskPrintError then
      ScreenPrint(string.format("地图迷雾block不存在，SubRegionId:%s  FloorId:%s  BlockIndex:%s", SubRegionId, Block.FloorId, Block.Big))
    end
  end
end

function M:OnConditionComplete(ConditionId)
  local Avatar = GWorld:GetAvatar()
  local Data = DataMgr.MapFogCondition[ConditionId]
  if Data and Data.RegionId == self.RegionID and ConditionUtils.CheckCondition(Avatar, ConditionId) then
    self:UpdateSingleMapFogByTeleport(Data.Block, true, nil)
  end
end

function M:OnSkipRegion(SubRegionId)
  self.ModeComp:OnSkipRegion(self, SubRegionId)
end

function M:PlayCloseAnimation()
  self:PlayAnimation(self.Auto_Out)
  local Task = UIManager(self):GetUIObj("TaskPanel")
  if Task then
    local Objs = MissionIndicatorManager:GetAllIndicatorUIObjs()
    if not IsEmptyTable(Objs) then
      for Name, UIObj in pairs(Objs) do
        UIObj:Hide("UIPopUp")
      end
    end
  end
  if self.IsEmpty then
    return
  end
  if self.RegionInfo then
    self.RegionInfo:Close()
  end
  self:ClosePanel(true)
  local Impression = UIManager(self):GetUIObj("RegionMapImpression")
  if Impression then
    Impression:Close()
  end
end

function M:NewPoint()
  local point, select = self.Overridden.NewPoint(self)
  point:SetRenderScale(self.ModeComp:GetIconScale(self))
  self.ModeComp:RegisterPoint(self, point)
  return point, select
end

function M:NewPointAsync(Coroutine)
  local Point, Select
  if self.PointWidgetPool and #self.PointWidgetPool > 0 then
    Point = table.remove(self.PointWidgetPool, 1)
  else
    Point = self:CreateWidgetAsync("RegionMapPoint", Coroutine)
    self.Panel_Point:AddChild(Point)
    self:AdjustSlot(Point.Slot)
  end
  if self.SelectWidgetPool and #self.SelectWidgetPool > 0 then
    Select = table.remove(self.SelectWidgetPool, 1)
  else
    Select = self:CreateWidgetAsync("RegionMapSelect", Coroutine)
    self.Panel_Point:AddChild(Select)
    self:AdjustSlot(Select.Slot)
  end
  Point.SelectWidget = Select
  Select:SetVisibility(ESlateVisibility.Collapsed)
  Point:SetRenderScale(self.ModeComp:GetIconScale(self))
  Point.Slot:SetZOrder(0)
  Select.Slot:SetZOrder(10)
  self.ModeComp:RegisterPoint(self, Point)
  return Point, Select
end

function M:OnPointIconLoaded(Point, Icon)
  local PageHost = self.ModeComp and self.ModeComp.GetPageHost and self.ModeComp:GetPageHost()
  local SelectItems = {}
  if IsValid(PageHost) and IsValid(PageHost.ScrollBox_Interactive) then
    SelectItems = PageHost.ScrollBox_Interactive:GetAllChildren():ToTable()
  end
  for _, Item in pairs(SelectItems) do
    if Item.SelectPoint == Point then
      Item.Img_Icon:SetBrushFromTexture(Icon)
    end
  end
  if Point ~= self.CurrentSelectPoint then
    return
  end
  local ConveyWidget = self.LevelMap_Convey_Widget_PC
  if not IsValid(ConveyWidget) or not ConveyWidget:IsVisible() then
    return
  end
  ConveyWidget.Img_GuidePoint_Icon:SetBrushFromTexture(Icon, true)
end

function M:RemovePoint(Point)
  self.MapPoint2LocalPos:Remove(Point)
  self.MapPointQueue:Remove(Point)
  self.MapPointLock:Remove(Point)
end

function M:ReleasePointToPool(Point)
  if not Point then
    return
  end
  local Select = Point.SelectWidget
  if Point.ClearPointData then
    Point:ClearPointData()
  end
  Point:SetVisibility(ESlateVisibility.Collapsed)
  if self.PointWidgetPool then
    table.insert(self.PointWidgetPool, Point)
  end
  if Select then
    Select:SetVisibility(ESlateVisibility.Collapsed)
    if self.SelectWidgetPool then
      table.insert(self.SelectWidgetPool, Select)
    end
  end
end

function M:OnPanelClose()
end

function M:OpenOptionSelect()
  self:OnPanelOpen(6)
  self.ModeComp:OpenOptionSelect()
  local Avatar = GWorld:GetAvatar()
  local TaskCheck = false
  if Avatar then
    local TrackingQuestChainId = Avatar.TrackingQuestChainId
    local TrackingQuestId = 0
    if Avatar.QuestChains[TrackingQuestChainId] then
      TrackingQuestId = Avatar.QuestChains[TrackingQuestChainId].DoingQuestId
    end
    if 0 ~= TrackingQuestId then
      local SubRegionId = MissionIndicatorManager:GetTargetTaskSubRegionId(TrackingQuestChainId, TrackingQuestId)
      if SubRegionId and 0 ~= SubRegionId then
        TaskCheck = true
      end
    end
    local QuestItem = self.InteractivePanel.WBox:GetChildAt(1)
    QuestItem:SetVisibility(TaskCheck and ESlateVisibility.SelfHitTestInvisible or ESlateVisibility.Collapsed)
    if TaskCheck then
      local IconTexture = TaskUtils:GetIconTextureByTrackQuestChainType()
      if IconTexture then
        QuestItem.Img_Icon:SetBrushFromTexture(IconTexture)
      end
    end
  end
end

function M:GoToCurrentPosition()
  self:MoveMapTo(self.gamerLoc * -1)
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  if not self.ModeComp:ShouldHandleInput() then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  if not self.InitComplete then
    return UWidgetBlueprintLibrary.Handled()
  end
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if self.IsEmpty then
    if "Escape" == InKeyName or InKeyName == UIConst.GamePadKey.FaceButtonRight then
      return UWidgetBlueprintLibrary.Unhandled()
    end
    return UWidgetBlueprintLibrary.Handled()
  end
  if "Escape" == InKeyName or InKeyName == UIConst.GamePadKey.FaceButtonRight then
    if self.ModeComp:TryCloseDispatchAgentList() then
      return UWidgetBlueprintLibrary.Handled()
    end
    if self.ModeComp:TryCloseDispatchList() then
      return UWidgetBlueprintLibrary.Handled()
    end
    return self:ClosePanel() and UWidgetBlueprintLibrary.Handled() or UWidgetBlueprintLibrary.Unhandled()
  elseif InKeyName == UIConst.GamePadKey.FaceButtonTop then
    self:OnClickOpenRegionList_Sound()
    return UWidgetBlueprintLibrary.Handled()
  elseif InKeyName == UIConst.GamePadKey.FaceButtonBottom then
    if self.GamepadSelectPoint then
      if self.GamepadSelectPoint.Btn_Level then
        self.GamepadSelectPoint.Btn_Level.OnClicked:Broadcast()
      elseif self.GamepadSelectPoint.GuidePoint then
        self.GamepadSelectPoint.GuidePoint.Button_GuidePoint.OnClicked:Broadcast()
      end
    elseif not self.IsInDungeon then
      self:ClosePanel(true)
      self:OpenMark(nil, self.CurrentDragOffset * -1 + self.ScreenSize)
    end
    return UWidgetBlueprintLibrary.Handled()
  elseif InKeyName == UIConst.GamePadKey.LeftThumb or "V" == InKeyName then
    if not self.LastPanelId and self.InteractivePanel then
      self:OpenOptionSelect()
      return UWidgetBlueprintLibrary.Handled()
    elseif self.IsInDungeon then
      self:GoToCurrentPosition()
      return UWidgetBlueprintLibrary.Handled()
    end
  elseif InKeyName == UIConst.GamePadKey.DPadUp then
    if next(self.FloorWidgetTable) then
      local Index = self.FloorWidget.WrapBox:GetChildIndex(self.LastFloorWidget)
      if 0 ~= Index then
        local Child = self.FloorWidget.WrapBox:GetChildAt(Index - 1)
        Child.Btn.OnClicked:Broadcast()
        Child:PlayAnimation(Child.Click)
        return UWidgetBlueprintLibrary.Handled()
      end
    end
  elseif InKeyName == UIConst.GamePadKey.DPadDown then
    if self.FloorWidgetTable and next(self.FloorWidgetTable) then
      local Index = self.FloorWidget.WrapBox:GetChildIndex(self.LastFloorWidget)
      if Index ~= self.FloorWidget.WrapBox:GetChildrenCount() - 1 then
        local Child = self.FloorWidget.WrapBox:GetChildAt(Index + 1)
        Child.Btn.OnClicked:Broadcast()
        Child:PlayAnimation(Child.Click)
        return UWidgetBlueprintLibrary.Handled()
      end
    end
  elseif "L" == InKeyName then
    self.ModeComp:OnClickDispatch()
    if self.KeyLocPanel then
      self.KeyLocPanel:OnOpenClick()
    end
    return UWidgetBlueprintLibrary.Handled()
  elseif "SpaceBar" == InKeyName then
    self.ModeComp:TryClickDispatchListSpace()
    if self.KeyLocPanel then
      self.KeyLocPanel:OnOpenClick()
    end
    return UWidgetBlueprintLibrary.Handled()
  end
  return UWidgetBlueprintLibrary.Unhandled()
end

function M:OnPreviewKeyDown(MyGeometry, InKeyEvent)
  if self.IsEmpty then
    return M.Super.OnPreviewKeyDown(self, MyGeometry, InKeyEvent)
  end
  if not self.InitComplete then
    return UWidgetBlueprintLibrary.Handled()
  end
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  local IsHandled = false
  IsHandled = self:OnKeyDownForLSComp(MyGeometry, InKeyEvent)
  if IsHandled then
    return UIUtils.Handled
  end
  return M.Super.OnPreviewKeyDown(self, MyGeometry, InKeyEvent)
end

function M:GetBuildingNameAndId(InName)
  local index = string.find(InName, "_L%d")
  local negativeIndex = string.find(InName, "_L%-%d")
  local floorId, buildingName
  if index or negativeIndex then
    local floor
    if index then
      buildingName = string.sub(InName, 1, index - 1)
      floorId = tonumber(string.sub(InName, index + 2))
    else
      buildingName = string.sub(InName, 1, negativeIndex - 1)
      floorId = tonumber(string.sub(InName, negativeIndex + 3)) * -1
    end
  end
  return buildingName, floorId
end

function M:OnMouseWheel(MyGeometry, Event)
  if not self.ModeComp or self.ModeComp.IsPanelOpen and self.ModeComp:IsPanelOpen() or not self.BgHeight then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  local delta = UKismetInputLibrary.PointerEvent_GetWheelDelta(Event) * 0.05
  local temp = self.MapScale.X + delta
  if temp < self.WheelMinScale then
    temp = self.WheelMinScale
  elseif temp > self.WheelMaxScale then
    temp = self.WheelMaxScale
  end
  self.ModeComp:OnMouseWheelTurned((temp - self.WheelMinScale) / (self.WheelMaxScale - self.WheelMinScale))
  return UWidgetBlueprintLibrary.Handled()
end

function M:OnScaleChange(Percent)
  if not Percent or not self.MapImage then
    return
  end
  if self.SlideTween ~= nil then
    self:StopSlide(ControlPriority.Stop)
  end
  self.CurrentPercent = Percent
  local temp = self.WheelMinScale + (self.WheelMaxScale - self.WheelMinScale) * Percent
  local TargetOffset = self.CurrentDragOffset * temp / self.MapScale.X
  self.MapScale:Set(temp, temp)
  self.MapImage:SetRenderScale(self.MapScale)
  self.ModeComp:OnScaleChangeExtra(self, Percent, TargetOffset)
  if self.CurrentInnerSubRegionId and self.CurrentInnerId then
    if self.RegionPointLocation[self.CurrentInnerId] then
      self.Gamer_Indoor:SetRenderTranslation(self:TransformWorldLocToUILoc(self.RegionPointLocation[self.CurrentInnerId].X, self.RegionPointLocation[self.CurrentInnerId].Y))
    end
  elseif self.IsInRegion then
    self.gamerLoc = self:TransformWorldLocToUILoc(self.Player.CurrentLocation.X, self.Player.CurrentLocation.Y)
    self.Gamer:SetRenderTranslation(self.gamerLoc)
    self.Direction:SetRenderTranslation(self.gamerLoc)
  end
  self:OnScaleChange_Component(Percent)
  if self.ModeComp:ShouldMoveMapOnScale() then
    self:MoveMapTo(TargetOffset)
  end
end

function M:GetMapIconVisible(IconType, Percent)
  local Data = DataMgr.RegionMapIconRange[IconType]
  if not (Data and Data.IconScaleInterval) or 2 == not #Data.IconScaleInterval then
    return true
  end
  return Percent * 100 >= Data.IconScaleInterval[1] and Percent <= Data.IconScaleInterval[2]
end

function M:UpdateLimitOffset()
  if self.NewMapType then
    self.LimitOffset = self.MapBoxMax - self.MapBoxMin
    if 0 ~= self.MapRotation and self.MapRotation ~= 180 then
      self.LimitOffset:Set(self.LimitOffset.Y, self.LimitOffset.X)
    end
  else
    self.MapImage.Img_Map:ForceLayoutPrepass()
    self.LimitOffset = self.MapImage.Img_Map.Slot:GetSize()
  end
  FVector2D.Mul(self.LimitOffset, self.MapScale)
  FVector2D.Div(self.LimitOffset, 2)
  if self.LimitOffset.X < 0 then
    self.LimitOffset:Set(-self.LimitOffset.X, self.LimitOffset.Y)
  end
  if self.LimitOffset.Y < 0 then
    self.LimitOffset:Set(self.LimitOffset.X, -self.LimitOffset.Y)
  end
  FVector2D.Add(self.LimitOffset, self.BgHeight)
  self:AddTimer(0.01, function()
    self.DragLimitOffset = UIManager(self):GetWidgetRenderSize(self.Bg_Map)
    FVector2D.Mul(self.DragLimitOffset, self.BackgroundScale)
    self.DragLimitOffset = self.DragLimitOffset / 2
    self.DragLimitOffset = self.DragLimitOffset * self.BackgroundDragRatio
  end)
end

function M:OnRegionTouchDown(Index, StartPos)
  self:OnPointerDown(nil, nil)
end

function M:OnRegionTouchMove(TouchFingerCount, Index, LastPos, TotalDeltaDis, LastDeltaDis)
  self:OnPointerMove(nil, self.CurrentTouchingGestureEvent[Index + 1])
end

function M:OnRegionTouchUp(Index, WidgetLocalPos, LastWidgetTouchPos, EndTouchPos, TotalDeltaDis)
  self:OnPointerUp(nil, self.CurrentTouchingGestureEvent[Index + 1])
end

function M:OnPointerDown(MyGeometry, Event)
  if self.IsEmpty then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  if not self.InitComplete then
    return UWidgetBlueprintLibrary.Handled()
  end
  self.IsDragging = true
  self.IsClicked = true
  if self.SlideTween ~= nil then
    self:StopSlide(ControlPriority.Stop)
  end
  self.CacheDragOffset = {}
  return UWidgetBlueprintLibrary.Handled()
end

function M:OnPointerMove(MyGeometry, Event)
  if not self.IsDragging then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  if not self.InitComplete then
    return UWidgetBlueprintLibrary.Handled()
  end
  local deltaLoc = UKismetInputLibrary.PointerEvent_GetCursorDelta(Event)
  if not UKismetMathLibrary.EqualEqual_Vector2DVector2D(deltaLoc, UKismetMathLibrary.Vector2D_Zero(), 0.001) then
    if self.IsClicked and not self.IsOpenDispatch then
      self:ClosePanel()
    end
    self.IsClicked = false
    self:UpdateMapDelta(deltaLoc)
    table.insert(self.CacheDragOffset, {
      X = self.CurrentDragOffset.X,
      Y = self.CurrentDragOffset.Y,
      Time = UGameplayStatics.GetRealTimeSeconds(self)
    })
    if #self.CacheDragOffset > 5 then
      table.remove(self.CacheDragOffset, 1)
    end
    if self.SlideTween ~= nil then
      self:StopSlide(ControlPriority.Drag)
    end
  end
  return UWidgetBlueprintLibrary.Handled()
end

function M:UpdateMapDelta(DeltaLoc)
  local Geometry = self:GetCachedGeometry()
  DeltaLoc = USlateBlueprintLibrary.TransformVectorLocalToAbsolute(Geometry, DeltaLoc)
  FVector2D.Mul(DeltaLoc, -1)
  self.CurrentDragOffset:Set(self.MapImage.RenderTransform.Translation.X, self.MapImage.RenderTransform.Translation.Y)
  FVector2D.Sub(self.CurrentDragOffset, DeltaLoc)
  if self.DragLimitOffset then
    if self.CurrentDragOffset.X > self.DragLimitOffset.X then
      self.CurrentDragOffset:Set(self.DragLimitOffset.X, self.CurrentDragOffset.Y)
    elseif self.CurrentDragOffset.X < -self.DragLimitOffset.X then
      self.CurrentDragOffset:Set(-self.DragLimitOffset.X, self.CurrentDragOffset.Y)
    end
    if self.CurrentDragOffset.Y > self.DragLimitOffset.Y then
      self.CurrentDragOffset:Set(self.CurrentDragOffset.X, self.DragLimitOffset.Y)
    elseif self.CurrentDragOffset.Y < -self.DragLimitOffset.Y then
      self.CurrentDragOffset:Set(self.CurrentDragOffset.X, -self.DragLimitOffset.Y)
    end
  end
  self:SetDragOffset()
  self.NeedResilience = self:IsOverBorder()
end

function M:CheckUpdateMapDelta()
  if self.NeedResilience then
    self:LimitDragOffset()
    self:SetDragOffset()
  end
end

function M:IsOverBorder()
  return self.CurrentDragOffset.X > self.LimitOffset.X or self.CurrentDragOffset.X < -self.LimitOffset.X or self.CurrentDragOffset.Y > self.LimitOffset.Y or self.CurrentDragOffset.Y < -self.LimitOffset.Y
end

function M:SetDragOffset()
  self.MapImage:SetRenderTranslation(self.CurrentDragOffset)
  self.Bg_Map:SetRenderTranslation(self.CurrentDragOffset * self.BackgroundDragRatio)
  if self.ColorBg and self.ColorBg.Panel_Drag then
    self.ColorBg.Panel_Drag:SetRenderTranslation(self.CurrentDragOffset)
  end
  self.Panel_Gamer:SetRenderTranslation(self.CurrentDragOffset)
  self.Panel_Point:SetRenderTranslation(self.CurrentDragOffset)
  if self.IsInRegion then
    self.Indicator:OnPointerMove(self.CurrentDragOffset, self.gamerLoc)
  else
  end
  if self.TrackIndicator then
    self.TrackIndicator:OnPointerMove(self.CurrentDragOffset, self.TrackTarget.RenderTransform.Translation)
  end
  if not IsEmptyTable(self.RegionMapIndicatorWidgets) then
    for k, v in pairs(self.RegionMapIndicatorWidgets) do
      if IsValid(v) and self.IndicatorWidgets[k] and IsValid(self.IndicatorWidgets[k]) then
        v:OnPointerMove(self.CurrentDragOffset, self.IndicatorWidgets[k].RenderTransform.Translation)
      end
    end
  end
end

function M:LimitDragOffset()
  self.CurrentDragOffset:Set(math.min(self.CurrentDragOffset.X, self.LimitOffset.X), math.min(self.CurrentDragOffset.Y, self.LimitOffset.Y))
  self.CurrentDragOffset:Set(math.max(self.CurrentDragOffset.X, -self.LimitOffset.X), math.max(self.CurrentDragOffset.Y, -self.LimitOffset.Y))
end

function M:GameViewportSizeChanged()
  self.ModeComp:OnViewportSizeChanged(self)
end

function M:OnPointerUp(MyGeometry, Event)
  if self.IsEmpty then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  if not self.InitComplete then
    return UWidgetBlueprintLibrary.Handled()
  end
  self.IsDragging = false
  if self.IsClicked and false == self.IsOpenDispatch and not self:ClosePanel() and self:CheckControlPriority(ControlPriority.Normal) and not self.IsInDungeon then
    local position = USlateBlueprintLibrary.AbsoluteToLocal(self.Panel_Point:GetCachedGeometry(), UKismetInputLibrary.PointerEvent_GetScreenSpacePosition(Event))
    self:OpenMark(nil, position)
  end
  if not IsEmptyTable(self.IndicatorWidgets) then
    for _, v in pairs(self.IndicatorWidgets) do
      if IsValid(v) then
        v.IsSelected = false
        v:PlayAnimation(v.Normal)
      end
    end
  end
  self.IsClicked = false
  if self.NeedResilience then
    self:LimitDragOffset()
    self:SetSlideTarget(self.CurrentDragOffset, ControlPriority.Resilience, 0.5)
  else
    self:StartInertiaSlide()
  end
  return UWidgetBlueprintLibrary.Unhandled()
end

function M:ClosePanel(IsImmediately)
  for _, selectWidget in pairs(self.SelectWidgetTable) do
    selectWidget:SetVisibility(ESlateVisibility.Collapsed)
  end
  self.ClickedSelectWidget = nil
  if self.CurrentSelectPoint then
    if self.CurrentSelectPoint.VisibilityTag:Find("SingleCreate") then
      self.CurrentSelectPoint:SetPointVisibility("SingleCreate", false, true)
    end
    self.CurrentSelectPoint.Slot:SetZOrder(0)
    self.CurrentSelectPoint:PlayAnimation(self.CurrentSelectPoint.NormalAni)
    self.CurrentSelectPoint.IsSelected = false
    self.CurrentSelectPoint = nil
  end
  if not IsImmediately then
    self.LastPanelId = nil
    self.ModeComp:SetPanelOpen(false)
    self:SetFocus()
    self:InitDispatchCondition()
    if self.RegionInfo then
      self.RegionInfo:Show()
      if self.RegionInfo.Img_Arrow.RenderTransform.Angle == -180 then
        self.RegionInfo:PlayAnimation(self.RegionInfo.Spin_Arrow)
      end
    end
    self.ModeComp:ShoworHideTopTab(true)
    self.ModeComp:SetWildMapKeysShow(true)
    self.ModeComp:UpdateWildMapKeys()
    if self.GamepadSelect then
      self.GamepadSelect:PlayAnimation(self.GamepadSelect.Normal)
    end
  end
  self.ModeComp:ShoworHideBottomTab(true)
  if 1 ~= self.WS_Indoor.RenderOpacity then
    self:PlayAnimation(self.Gamer_In)
  end
  if false == self.IsOpenDispatch then
    if self.FloorWidget then
      self.FloorWidget:SetVisibility(IsEmptyTable(self.FloorWidgetTable) and ESlateVisibility.Collapsed or ESlateVisibility.SelfHitTestInvisible)
    end
    self.ModeComp:SetDispatchId(-1)
  end
  if self.KeyLocPanel and IsValid(self.KeyLocPanel) then
    if IsImmediately then
      self.KeyLocPanel:Close()
    else
      self.KeyLocPanel:Show()
    end
  end
  if self.ModeComp:HasDispatchDetail() then
    self.ModeComp:CloseDispatchDetailIfAny()
    self:RefreshAllDispatchPoint()
    self:RefreshDispatchSelect()
    self.CurClickDispatchId = -1
    return true
  end
  if not IsImmediately and IsValid(self.LevelMap_Convey_Widget_PC) and self.LevelMap_Convey_Widget_PC:GetVisibility() == ESlateVisibility.SelfHitTestInvisible then
    self.CurrentConveyId = nil
    self:OnScaleChange(self.CurrentPercent)
    self.LevelMap_Convey_Widget_PC:ResetPanel()
    if not self.LevelMap_Convey_Widget_PC:IsAnimationPlaying(self.LevelMap_Convey_Widget_PC.Auto_Out) then
      self.LevelMap_Convey_Widget_PC:PlayAnimation(self.LevelMap_Convey_Widget_PC.Auto_Out)
      return true
    end
  end
  if self.TureHardBoss_MapTips and self.TureHardBoss_MapTips:GetVisibility() == ESlateVisibility.SelfHitTestInvisible then
    self.CurrentConveyId = nil
    self:OnScaleChange(self.CurrentPercent)
    if IsImmediately then
      self.TureHardBoss_MapTips:SetVisibility(ESlateVisibility.Collapsed)
    else
      self.TureHardBoss_MapTips:PlayAnimation(self.TureHardBoss_MapTips.Out)
      return true
    end
  end
  self:CloseChallengeTips()
  if self.ChangeAreaWidget and self.ChangeAreaWidget:GetVisibility() == ESlateVisibility.SelfHitTestInvisible and not self.ChangeAreaWidget:IsAnimationPlaying(self.ChangeAreaWidget.Auto_Out) then
    self.ChangeAreaWidget:PlayAnimation(self.ChangeAreaWidget.Auto_Out)
    return true
  end
  if self.MarkPanel and self.MarkPanel.IsVisible then
    self:TryDeleteTempMarkAndClose()
    self.CurrentMarkUuid = nil
    self:OnScaleChange(self.CurrentPercent)
    return true
  end
  if not IsEmptyTable(self.IndicatorWidgets) then
    for k, v in pairs(self.IndicatorWidgets) do
      if IsValid(v) then
        v:PlayAnimation(v.Normal)
        v.IsSelected = false
      end
      if IsValid(self.SelectWidgetTable[k]) then
        self.SelectWidgetTable[k]:SetVisibility(ESlateVisibility.Collapsed)
      end
    end
  end
  if self.MapTipsWidget and self.MapTipsWidget:GetVisibility() == ESlateVisibility.SelfHitTestInvisible then
    if IsImmediately then
      self.MapTipsWidget:SetVisibility(ESlateVisibility.Collapsed)
      self.MapTipsWidget:OnHide()
    else
      self.MapTipsWidget:BindToAnimationFinished(self.MapTipsWidget.Auto_Out, {
        self.MapTipsWidget,
        function()
          self.MapTipsWidget:UnbindAllFromAnimationFinished(self.MapTipsWidget.Auto_In)
          self.MapTipsWidget:SetVisibility(ESlateVisibility.Collapsed)
          self.MapTipsWidget:OnHide()
        end
      })
      if not self.MapTipsWidget:IsAnimationPlaying(self.MapTipsWidget.Auto_Out) then
        self.MapTipsWidget:PlayAnimation(self.MapTipsWidget.Auto_Out)
      end
      return true
    end
  end
  return false
end

function M:OnMouseLeave(Event)
  if self.IsDragging then
    self:OnPointerUp(nil, Event)
  end
end

function M:OnPanelOpen(panel)
  self.ModeComp:ShoworHideTopTab(false)
  self.ModeComp:SetWildMapKeysShow(false)
  self.ModeComp:SetPanelOpen(true)
  self.ModeComp:UpdateWildMapKeys()
  if 0 == panel then
    self.LevelMap_Convey_Widget_PC:SetVisibility(ESlateVisibility.Collapsed)
    if self.TureHardBoss_MapTips then
      self.TureHardBoss_MapTips:SetVisibility(ESlateVisibility.Collapsed)
    end
    self.RegionInfo:Close()
    self.FloorWidget:SetVisibility(ESlateVisibility.Collapsed)
    self.ModeComp:SetEntranceDispatchVisible(false)
    self:RefreshAllDispatchPoint()
    self:RefreshDispatchSelect()
    self.ModeComp:CloseDispatchDetailIfAny()
    self:CheckAndHidePlayer(self.TempMark)
  elseif 1 == panel then
    if self.MarkPanel then
      self.MarkPanel:SetVisibility(ESlateVisibility.Collapsed)
    end
    self.LevelMap_Convey_Widget_PC:SetVisibility(ESlateVisibility.Collapsed)
    if self.TureHardBoss_MapTips then
      self.TureHardBoss_MapTips:SetVisibility(ESlateVisibility.Collapsed)
    end
    self.FloorWidget:SetVisibility(ESlateVisibility.Collapsed)
    self.ModeComp:SetEntranceDispatchVisible(false)
    self:RefreshAllDispatchPoint()
    self:RefreshDispatchSelect()
    self.ModeComp:CloseDispatchDetailIfAny()
    self.ModeComp:ShoworHideBottomTab(false)
    self.RegionInfo:Close()
  elseif 2 == panel then
    if self.MarkPanel then
      self.MarkPanel:SetVisibility(ESlateVisibility.Collapsed)
    end
    self.RegionInfo:Close()
    self.FloorWidget:SetVisibility(ESlateVisibility.Collapsed)
    self.ModeComp:SetEntranceDispatchVisible(false)
    self:RefreshAllDispatchPoint()
    self:RefreshDispatchSelect()
    self.ModeComp:CloseDispatchDetailIfAny()
    self:CheckAndHidePlayer()
  elseif 3 == panel then
    self.ModeComp:SetEntranceDispatchVisible(false)
    self:RefreshAllDispatchPoint()
    self:RefreshDispatchSelect()
    self.ModeComp:CloseDispatchDetailIfAny()
  elseif 4 == panel then
    self.RegionInfo:Close()
    self.ModeComp:SetEntranceDispatchVisible(false)
    self.FloorWidget:SetVisibility(ESlateVisibility.Collapsed)
    self:RefreshAllDispatchPoint()
    self:RefreshDispatchSelect()
    self.ModeComp:CloseDispatchDetailIfAny()
    if IsValid(self.LevelMap_Convey_Widget_PC) then
      self.LevelMap_Convey_Widget_PC:SetVisibility(ESlateVisibility.Collapsed)
      if self.LevelMap_Convey_Widget_PC.ResetPanel then
        self.LevelMap_Convey_Widget_PC:ResetPanel()
      end
    end
  elseif 5 == panel then
    self.RegionInfo:SetVisibility(ESlateVisibility.Collapsed)
    self.FloorWidget:SetVisibility(ESlateVisibility.Collapsed)
    self.ModeComp:SetEntranceDispatchVisible(false)
    if IsValid(self.LevelMap_Convey_Widget_PC) then
      self.LevelMap_Convey_Widget_PC:SetVisibility(ESlateVisibility.Collapsed)
      if self.LevelMap_Convey_Widget_PC.ResetPanel then
        self.LevelMap_Convey_Widget_PC:ResetPanel()
      end
    end
  elseif 6 == panel then
    if self.MarkPanel then
      self.MarkPanel:SetVisibility(ESlateVisibility.Collapsed)
    end
    self.LevelMap_Convey_Widget_PC:SetVisibility(ESlateVisibility.Collapsed)
    if self.TureHardBoss_MapTips then
      self.TureHardBoss_MapTips:SetVisibility(ESlateVisibility.Collapsed)
    end
    self.RegionInfo:Close()
    self.FloorWidget:SetVisibility(ESlateVisibility.Collapsed)
    self.ModeComp:SetEntranceDispatchVisible(false)
    self:RefreshAllDispatchPoint()
    self:RefreshDispatchSelect()
    self.ModeComp:CloseDispatchDetailIfAny()
  end
  self.LastPanelId = panel
end

function M:CheckAndHidePlayer(Point)
  local TargetPoint = Point or self.CurrentSelectPoint
  if not TargetPoint then
    return
  end
  local PointLoc = TargetPoint.RenderTransform.Translation
  local PointSize = self.WS_Indoor:GetDesiredSize() / 2 * 1.5
  local MyPoint = 0 == self.WS_Indoor:GetActiveWidgetIndex() and self.Gamer or self.Gamer_Indoor
  local MyLoc = MyPoint.RenderTransform.Translation
  if PointLoc.X - PointSize.X <= MyLoc.X and PointLoc.X + PointSize.X >= MyLoc.X and PointLoc.Y - PointSize.Y <= MyLoc.Y and PointLoc.Y + PointSize.Y >= MyLoc.Y then
    self:PlayAnimation(self.Gamer_out)
  end
end

function M:TouchWildMapMultiMove(TouchFingerCount, Index, Pos1, Pos2, TwoPointDist)
  if not UE4.UKismetSystemLibrary.IsValid(self.Player) or TouchFingerCount <= 1 then
    return
  end
  if self.LastTouchMultiDist == nil then
    self.LastTouchMultiDist = TwoPointDist
    return
  end
  self.IsDragging = false
  if self.IsClicked then
    self:ClosePanel()
  end
  self.IsClicked = false
  local DeltaDis = TwoPointDist - self.LastTouchMultiDist
  local temp = self.MapScale.X
  if DeltaDis >= 5 then
    temp = math.min(temp + 0.05, self.WheelMaxScale)
  elseif DeltaDis <= -5 then
    temp = math.max(temp - 0.05, self.WheelMinScale)
  end
  self.ModeComp:OnMouseWheelTurned((temp - self.WheelMinScale) / (self.WheelMaxScale - self.WheelMinScale))
  self.LastTouchMultiDist = TwoPointDist
end

function M:CheckControlPriority(RequireControlPriority)
  return RequireControlPriority >= self.CurrentControlPriority
end

function M:SetControlPriority(TargetControlPriority)
  self.CurrentControlPriority = TargetControlPriority
end

function M:CheckControlPriority_Normal()
  return self.CurrentControlPriority <= ControlPriority.Normal
end

function M:SetSlideTarget(TargetLoc, InControlPriority, Duration)
  if not self:CheckControlPriority(InControlPriority) or UUIFunctionLibrary.Vector2D_IsNAN(TargetLoc) then
    return
  end
  self:SetControlPriority(InControlPriority)
  self:DOVector2D(Duration, self.MapImage.RenderTransform.Translation, TargetLoc, EaseType.OutCirc)
end

function M:StopSlide(InControlPriority)
  if not self:CheckControlPriority(InControlPriority) then
    return
  end
  UDBTweenBase.DBTweenStop("RegionMapSlide")
  self.SlideTween = nil
  self:SetControlPriority(ControlPriority.Normal)
end

function M:OnUpdateSlide(curValue)
  self.CurrentDragOffset = curValue
  self:SetDragOffset()
end

function M:OnCompleteSlide(curValue)
  self:SetControlPriority(ControlPriority.Normal)
  self.NeedResilience = false
  self.SlideTween = nil
end

function M:StartInertiaSlide()
  if not self.CacheDragOffset or #self.CacheDragOffset < 2 then
    return
  end
  local startT = self.CacheDragOffset[1]
  local endT = self.CacheDragOffset[#self.CacheDragOffset]
  if 0 == endT.Time - startT.Time then
    return
  end
  local v = FVector2D(endT.X - startT.X, endT.Y - startT.Y)
  v = v / (endT.Time - startT.Time) * 0.2
  v:Set(math.min(v.X, 4000), math.min(v.Y, 4000))
  v:Set(math.max(v.X, -4000), math.max(v.Y, -4000))
  local time = math.max(0, 0.5 - (UGameplayStatics.GetRealTimeSeconds(self) - endT.Time))
  if time > 0 then
    v = v * time
    FVector2D.Add(self.CurrentDragOffset, v)
    if self:IsOverBorder() then
      self:LimitDragOffset()
    end
    self:SetSlideTarget(self.CurrentDragOffset, ControlPriority.Inertia, time)
  end
end

function M:MoveMapAndCheck(DeltaLoc)
  self:UpdateMapDelta(DeltaLoc)
  self:CheckUpdateMapDelta()
end

function M:JumpToCurrentPosition()
  self.ModeComp:OnAreaClicked()
  local Avatar = GWorld:GetAvatar()
  local RegionId = DataMgr.SubRegion[Avatar.CurrentRegionId].RegionId
  if DataMgr.Region[RegionId].RegionMapId then
    RegionId = DataMgr.RegionMap[DataMgr.Region[RegionId].RegionMapId].RegionId
  end
  self:ChangeRegion(RegionId, function()
    self:ShowMissionIndicatorsInRegionMap()
  end)
end

function M:JumpToTaskPosition()
  self.ModeComp:OnAreaClicked()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local TrackingQuestChainId = Avatar.TrackingQuestChainId
  local TrackingQuestId = 0
  if Avatar.QuestChains[TrackingQuestChainId] then
    TrackingQuestId = Avatar.QuestChains[TrackingQuestChainId].DoingQuestId
  end
  if 0 == TrackingQuestId then
    return
  end
  local SubRegionId = MissionIndicatorManager:GetTargetTaskSubRegionId(TrackingQuestChainId, TrackingQuestId)
  if not SubRegionId or 0 == SubRegionId then
    return
  end
  local TrackingQuestData = TaskUtils:GetTrackingQuestDetailInfo()
  local IsFairyLand = TrackingQuestData and TrackingQuestData.IsFairyLand
  if IsFairyLand then
    local function DoDeliverTo()
      local GameMode = UE4.UGameplayStatics.GetGameMode(GWorld.GameInstance)
      
      if IsValid(GameMode) then
        GameMode:HandleLevelDeliver(UE4.EModeType.ModeRegion, SubRegionId, TrackingQuestData.FairyLandDeliverIndex, true)
      end
    end
    
    local TaskName = DataMgr.QuestChain[Avatar.TrackingQuestChainId].QuestChainName
    local Params
    Params = {
      ShortText = string.format(GText("UI_Prompt_QuestTrans"), GText(TaskName)),
      RightCallbackObj = self,
      RightCallbackFunction = DoDeliverTo
    }
    UIManager(self):ShowCommonPopupUI(100160, Params)
    return
  end
  self:ChangeRegionForSmartIndicator(SubRegionId, TrackingQuestChainId)
end

function M:MoveMapTo(TargetLoc)
  local Geometry = self:GetCachedGeometry()
  local TargetDeltaLoc = TargetLoc - self.CurrentDragOffset
  TargetDeltaLoc = USlateBlueprintLibrary.TransformVectorAbsoluteToLocal(Geometry, TargetDeltaLoc)
  self:MoveMapAndCheck(TargetDeltaLoc)
end

function M:MoveMapToTelepoint(Id)
  local data = DataMgr.TeleportPoint[Id]
  if not data then
    return
  end
  self:MoveMapTo(self:TransformWorldLocToUILoc(data.MechanismPos[1], data.MechanismPos[2]) * -1)
  local floorid = self.TeleportPoint2FloorId[Id]
  if floorid then
    self:OnFloorBtnClicked(floorid, true)
  end
end

function M:MoveMapToQuestTarget(InQuestChainId, GuidePoint)
  local FloorId
  for k, v in pairs(self.IndicatorLocations) do
    local IndicatorUI = UIManager(self):GetUIObj(k)
    local IsRange = false
    if IndicatorUI then
      local TargetPointKey
      if IndicatorUI.GuideInfoCache and IndicatorUI.GuideInfoCache.PointOrStaticCreatorName then
        TargetPointKey = IndicatorUI.GuideInfoCache.PointOrStaticCreatorName
      end
      if nil ~= GuidePointLocData[TargetPointKey] and nil ~= GuidePointLocData[TargetPointKey].R and GuidePointLocData[TargetPointKey].R > 0 then
        IsRange = true
      end
    end
    if IsValid(self.IndicatorWidgets[k]) and IsValid(self.IndicatorWidgets[k]) == GuidePoint then
      self.IndicatorWidgets[k].IsSelected = true
      self:MoveMapTo(self:TransformWorldLocToUILoc(v.X, v.Y) * -1)
      FloorId = GuidePoint.FloorId
    elseif InQuestChainId and IsValid(self.IndicatorWidgets[k]) and self.IndicatorWidgets[k].TargetQuestChainId and self.IndicatorWidgets[k].TargetQuestChainId == InQuestChainId then
      self.IndicatorWidgets[k].IsSelected = true
      self:MoveMapTo(self:TransformWorldLocToUILoc(v.X, v.Y) * -1)
      FloorId = self.IndicatorWidgets[k].FloorId
      if IsValid(self.SelectWidgetTable[k]) and false == IsRange then
        self.SelectWidgetTable[k]:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
        self.SelectWidgetTable[k]:PlayAnimation(self.SelectWidgetTable[k].Click)
      end
      break
    elseif IsValid(self.IndicatorWidgets[k]) and self.IndicatorWidgets[k].IsSelected then
      self:MoveMapTo(self:TransformWorldLocToUILoc(v.X, v.Y) * -1)
      FloorId = self.IndicatorWidgets[k].FloorId
      if IsValid(self.SelectWidgetTable[k]) and false == IsRange then
        self.SelectWidgetTable[k]:SetVisibility(UE4.ESlateVisibility.SelfHitTestInvisible)
        self.SelectWidgetTable[k]:PlayAnimation(self.SelectWidgetTable[k].Click)
      end
      break
    end
  end
  if FloorId then
    self:OnFloorBtnClicked(FloorId, true)
  end
  self:ShowQuestDetailInRegionMap(InQuestChainId)
end

function M:MoveMapToRegionPoint(Id)
  local Position = self.RegionPointLocation[Id]
  if not Position then
    return
  end
  self:MoveMapTo(self:TransformWorldLocToUILoc(Position.X, Position.Y) * -1)
  local FloorId = self.RegionPoint2FloorId[Id]
  if FloorId then
    self:OnFloorBtnClicked(FloorId, true)
  end
end

function M:MoveMapToMarkPoint(Id)
  local Data = self.MarkData[Id]
  if not Data then
    return
  end
  local Position = FVector2D(Data.PositionX, Data.PositionY)
  FVector2D.Mul(Position, self.MapScale)
  self:MoveMapTo(Position * -1)
  local FloorId = Data.FloorId
  if FloorId then
    self:OnFloorBtnClicked(FloorId, true)
  end
end

function M:CheckSelect(Point)
  if self.CheckBreak then
    self.CheckBreak = false
    return true
  end
  local SelectTable = self:GetPointByPosition(Point.RenderTransform.Translation, Point:GetDesiredSize() / 2 * 1.5, Point)
  if 1 == #SelectTable then
    return true
  else
    self.ModeComp:OpenSelectList(SelectTable)
    return false
  end
end

function M:GetPointByPosition(MyPosition, MySize, CheckPoint)
  local SelectTable = {}
  local IsGuidePoint = false
  if CheckPoint then
    table.insert(SelectTable, CheckPoint)
    if CheckPoint.TargetQuestChainId and CheckPoint.TargetQuestChainId > 0 then
      IsGuidePoint = true
    end
  end
  for i = 1, self.Panel_Point:GetChildrenCount() do
    local TempPoint = self.Panel_Point:GetChildAt(i - 1)
    if TempPoint ~= CheckPoint and TempPoint:GetVisibility() == ESlateVisibility.SelfHitTestInvisible and TempPoint:GetClass():GetName() ~= "WBP_Map_Select_C" then
      local Position = TempPoint.RenderTransform.Translation
      if MyPosition.X - MySize.X <= Position.X and MyPosition.X + MySize.X >= Position.X and MyPosition.Y - MySize.Y <= Position.Y and MyPosition.Y + MySize.Y >= Position.Y then
        table.insert(SelectTable, TempPoint)
      end
    end
  end
  for _, GuideWidget in pairs(self.IndicatorWidgets) do
    if GuideWidget ~= CheckPoint and GuideWidget:GetVisibility() == ESlateVisibility.SelfHitTestInvisible and false == IsGuidePoint then
      local Position = GuideWidget.RenderTransform.Translation
      if MyPosition.X - MySize.X <= Position.X and MyPosition.X + MySize.X >= Position.X and MyPosition.Y - MySize.Y <= Position.Y and MyPosition.Y + MySize.Y >= Position.Y then
        table.insert(SelectTable, GuideWidget)
        IsGuidePoint = true
      end
    end
  end
  return SelectTable
end

function M:CheckSelectByPosition(Position, Size)
  local SelectTable = self:GetPointByPosition(Position, Size, nil)
  local MinDistance, MinDisPoint
  for _, Point in pairs(SelectTable) do
    local Distance = UKismetMathLibrary.Distance2D(Position, Point.RenderTransform.Translation)
    if not MinDistance or MinDistance > Distance then
      MinDistance = Distance
      MinDisPoint = Point
    end
  end
  return MinDisPoint
end

function M:EnterOrExitFloor(IsEnter, Box)
  if not self.BulidingState[Box.BuildingFloor] then
    self.BulidingState[Box.BuildingFloor] = {}
  end
  self.BulidingState[Box.BuildingFloor][Box] = IsEnter
  local targetFloor = self.MaxFloorId
  if IsEnter then
    targetFloor = Box.BuildingFloor
  else
    for floor, boxMap in pairs(self.BulidingState) do
      for box, IsShow in pairs(boxMap) do
        if IsShow then
          targetFloor = floor
        end
      end
    end
  end
  DebugPrint("EnterOrExitFloor", IsEnter, Box:GetName(), Box.BuildingFloor, targetFloor)
  self:ShowFloor(targetFloor)
end

function M:ShowFloor(FloorId)
  if not self.MapImage then
    return
  end
  for floor, boxMap in pairs(self.BulidingState) do
    for box, IsShow in pairs(boxMap) do
      if floor < FloorId and IsShow then
        FloorId = floor
      end
    end
  end
  self.CurrentFloorId = FloorId
  self:ShowFloor_Component(FloorId)
  self:SetAllMissionIndicatorsPlayerFloorId(self.CurrentFloorId)
end

function M:OnClickOpenRegionList_Sound()
  if self.IsInDungeon then
    return
  end
  AudioManager(self):PlayUISound(self, "event:/ui/common/click_btn_small", "", nil)
  self:OnClickOpenRegionList()
end

function M:OnClickOpenRegionList()
  self.RegionInfo.Btn_ShowUp:PlayAnimation(self.RegionInfo.Btn_ShowUp.Btn_Click)
  if not self.ChangeAreaWidget then
    self.ChangeAreaWidget = UIManager(self):_CreateWidgetNew("RegionMapChangeRegion")
    self.ModeComp:AddChildToChangeArea(self.ChangeAreaWidget)
    self.ChangeAreaWidget:Init(self)
    self:OnPanelOpen(1)
    self.ChangeAreaWidget:PlayAnimation(self.ChangeAreaWidget.Auto_In)
    self.RegionInfo:PlayAnimationReverse(self.RegionInfo.Spin_Arrow)
  elseif self.ChangeAreaWidget:GetVisibility() == ESlateVisibility.Collapsed then
    self.ChangeAreaWidget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.ChangeAreaWidget:Init(self)
    self.ChangeAreaWidget:PlayAnimation(self.ChangeAreaWidget.Auto_In)
    self:OnPanelOpen(1)
    self.RegionInfo:PlayAnimationReverse(self.RegionInfo.Spin_Arrow)
  else
    self:ClosePanel()
    self.RegionInfo:PlayAnimation(self.RegionInfo.Spin_Arrow)
  end
end

function M:OnRegionClick(RegionId)
  self.RegionInfo.Img_Arrow:SetRenderTransformAngle(0)
  self:ChangeRegion(RegionId, function()
    self:ShowMissionIndicatorsInRegionMap()
  end)
  self.ModeComp:UpdateWildMapKeys()
  self.ModeComp:SetReturnHomeVisible(false)
  self:AddTimer(0.01, function()
    self.ModeComp:SetEntranceDispatchVisible(false)
  end)
  if self.MainMap and self.MainMap.FamePreview then
    self.MainMap.FamePreview:SetRegionName(self.MainMap)
    self.MainMap.ImpressionPreview:Init(RegionId)
  end
end

function M:ChangeRegion(RegionId, InitCompleteFunc)
  local PageHost
  if self.ModeComp and self.ModeComp.GetPageHost then
    PageHost = self.ModeComp:GetPageHost()
  end
  PageHost = PageHost or self.MainMap
  if not PageHost then
    DebugPrint("[LevelMap_Wild_Dialog_PC] ChangeRegion skipped: PageHost is nil, RegionId =", RegionId)
    return
  end
  self:ClearData()
  self:Init(false, RegionId, PageHost, InitCompleteFunc)
end

function M:SetAllMissionIndicatorsPlayerFloorId(InFloorId)
  local Indicators = MissionIndicatorManager:GetAllIndicatorUIObjs()
  if not IsEmptyTable(Indicators) then
    for _, Obj in pairs(Indicators) do
      if IsValid(Obj) then
        Obj.PlayerFloorLevelId = InFloorId
      end
    end
  end
end

function M:ChangeRegionForSmartIndicator(InTaskSubRegionId, TrackingQuestChainId)
  local function TryGetSmartPointDataForRegionMap(InTaskSubRegionId)
    local TempRegionDatas, RegionTargetDatas
    
    if DataMgr.RegionGraph[InTaskSubRegionId] == nil or nil == DataMgr.RegionGraph[InTaskSubRegionId].SubRegionTarget or nil == DataMgr.RegionGraph[InTaskSubRegionId].SubRegionTarget.RegionTarget then
      return nil
    end
    local RetSubRegionId, RetData = InTaskSubRegionId
    TempRegionDatas = DataMgr.RegionGraph[InTaskSubRegionId].SubRegionTarget.RegionTarget
    for _, Data in pairs(TempRegionDatas) do
      if Data and Data[1] and RetSubRegionId > Data[1] then
        RetSubRegionId = Data[1]
      end
    end
    if DataMgr.RegionGraph[RetSubRegionId] == nil or nil == DataMgr.RegionGraph[RetSubRegionId].SubRegionTarget or nil == DataMgr.RegionGraph[RetSubRegionId].SubRegionTarget.RegionTarget then
      return nil
    end
    RegionTargetDatas = DataMgr.RegionGraph[RetSubRegionId].SubRegionTarget.RegionTarget
    for _, Data in pairs(RegionTargetDatas) do
      if Data and Data[1] and Data[2] and Data[1] == InTaskSubRegionId then
        return {SubRegionId = RetSubRegionId, Data = Data}
      end
    end
    return nil
  end
  
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local RegionId = DataMgr.SubRegion[InTaskSubRegionId].RegionId
  if InTaskSubRegionId == Const.HomeBaseSubRegionId then
    local TargetRegionId, Data = TaskUtils:TryGetSmartPointDataForRegionMap(Avatar.CurrentRegionId, InTaskSubRegionId)
    if not (Data and Data[1]) or not Data[2] then
      local HomeBaseSmartPointData = TryGetSmartPointDataForRegionMap(InTaskSubRegionId)
      if HomeBaseSmartPointData then
        local HomeBaseSubRegionData = DataMgr.SubRegion[HomeBaseSmartPointData.SubRegionId]
        if HomeBaseSubRegionData then
          TargetRegionId = HomeBaseSubRegionData.RegionId
          Data = HomeBaseSmartPointData.Data
        end
      end
    end
    if Data and Data[1] and Data[2] then
      if nil == TargetRegionId and DataMgr.SubRegion[Data[1]] then
        TargetRegionId = DataMgr.SubRegion[Data[1]].RegionId
      end
      if TargetRegionId then
        self:ChangeRegion(TargetRegionId, function()
          self:AddMainTaskGuidePointToRegionMapForTrackingQuest(Data[2])
          self:MoveMapToQuestTarget(TrackingQuestChainId)
        end)
        return
      end
    end
  end
  if DataMgr.RegionGraph[Avatar.CurrentRegionId] and nil == DataMgr.RegionGraph[Avatar.CurrentRegionId].RegionStart and DataMgr.RegionGraph[InTaskSubRegionId] and nil == DataMgr.RegionGraph[InTaskSubRegionId].RegionStart then
    local TargetRegionTargetDatas = DataMgr.RegionGraph[InTaskSubRegionId].SubRegionTarget.RegionTarget
    for _, IterData in pairs(TargetRegionTargetDatas) do
      if IterData and IterData[1] and IterData[2] then
        local IterRegionId = DataMgr.SubRegion[IterData[1]].RegionId
        self:ChangeRegion(IterRegionId, function()
          self:AddMainTaskGuidePointToRegionMapForTrackingQuest(IterData[2])
          self:MoveMapToQuestTarget(TrackingQuestChainId)
        end)
        return
      end
    end
  elseif self:CheckIsAnyTeleporPointUnlock(InTaskSubRegionId, true) or DataMgr.RegionGraph[Avatar.CurrentRegionId] and nil == DataMgr.RegionGraph[Avatar.CurrentRegionId].RegionStart then
    self:ChangeRegion(RegionId, function()
      self:ShowMissionIndicatorsInRegionMap()
      self:MoveMapToQuestTarget(TrackingQuestChainId)
    end)
  else
    local TargetRegionId, Data = TaskUtils:TryGetSmartPointDataForRegionMap(Avatar.CurrentRegionId, InTaskSubRegionId)
    if nil == TargetRegionId and Data and Data[1] and Data[2] then
      local RegionId = DataMgr.SubRegion[Data[1]].RegionId
      self:ChangeRegion(RegionId, function()
        self:AddMainTaskGuidePointToRegionMapForTrackingQuest(Data[2])
        self:MoveMapToQuestTarget(TrackingQuestChainId)
      end)
    elseif nil ~= TargetRegionId and Data and Data[1] and Data[2] then
      self:ChangeRegion(TargetRegionId, function()
        self:AddMainTaskGuidePointToRegionMapForTrackingQuest(Data[2])
        self:MoveMapToQuestTarget(TrackingQuestChainId)
      end)
    else
      if nil == DataMgr.RegionGraph[InTaskSubRegionId] or nil == DataMgr.RegionGraph[InTaskSubRegionId].SubRegionTarget or nil == DataMgr.RegionGraph[InTaskSubRegionId].SubRegionTarget.RegionTarget then
        self:ChangeRegion(RegionId, function()
          self:ShowMissionIndicatorsInRegionMap()
          self:MoveMapToQuestTarget(TrackingQuestChainId)
        end)
        return
      end
      local TargetRegionTargetDatas = DataMgr.RegionGraph[InTaskSubRegionId].SubRegionTarget.RegionTarget
      for _, IterData in pairs(TargetRegionTargetDatas) do
        if IterData and IterData[1] and IterData[2] and self:CheckIsAnyTeleporPointUnlock(IterData[1], true) then
          local IterRegionId = DataMgr.SubRegion[IterData[1]].RegionId
          self:ChangeRegion(IterRegionId, function()
            self:AddMainTaskGuidePointToRegionMapForTrackingQuest(IterData[2])
            self:MoveMapToQuestTarget(TrackingQuestChainId)
          end)
          return
        end
      end
      self:ChangeRegion(RegionId, function()
        self:ShowMissionIndicatorsInRegionMap()
        self:MoveMapToQuestTarget(TrackingQuestChainId)
      end)
    end
  end
end

function M:OnCommonTrack(TrackingType, Id, IsAdd)
  self.ModeComp:OnCommonTrackMiniMap(self, TrackingType, Id, IsAdd)
  if TrackingType ~= CommonConst.RegionMapTrackingType.SpecialSideQuest then
    self:OnCommonTrackDeleteSpecialSideQuestTrack(TrackingType)
  end
  if not self.ModeComp:ShouldReturnOnCommonTrack() then
    return
  end
  if IsAdd then
    GWorld.GameInstance.TrackingPack = {TrackingType, Id}
  else
    GWorld.GameInstance.TrackingPack = nil
  end
  if self.bRecurringTaskConveyMode then
    self:RefreshRecurringTaskConveyMode(self.CurrentConveyPointType, self.CurrentConveyId)
  end
  local trackTarget = self:GetTrackingTarget(TrackingType, Id)
  if not trackTarget then
    return
  end
  if IsAdd then
    local TargetActor
    local StaticCreartorId = TArray(0)
    local ManualItemId = TArray(0)
    if TrackingType == CommonConst.RegionMapTrackingType.TeleportPoint then
      local Data = DataMgr.TeleportPoint[Id]
      TargetActor = self.GameState.StaticCreatorMap:FindRef(trackTarget.Data.StaticId)
      StaticCreartorId:Add(trackTarget.Data.StaticId)
    elseif TrackingType == CommonConst.RegionMapTrackingType.RegionPoint then
      local Data = DataMgr.RegionPoint[Id]
      local CreatorId = Data.StaticId
      if CreatorId then
        TargetActor = self.GameState.StaticCreatorMap:FindRef(CreatorId)
        StaticCreartorId:Add(CreatorId)
      else
        local GameMode = UE4.UGameplayStatics.GetGameMode(GWorld.GameInstance)
        if GameMode then
          local RegionManualItemId = Data.ManualItemId
          TargetActor = GameMode.BPBornRegionActor:FindRef(RegionManualItemId)
          ManualItemId:Add(RegionManualItemId)
        end
      end
    elseif TrackingType == CommonConst.RegionMapTrackingType.MiniDispatchPoint then
      local Data = DataMgr.DynQuest[Id]
      local CreatorId = Data.TriggerBoxID
      if CreatorId then
        TargetActor = self.GameState.StaticCreatorMap:FindRef(CreatorId)
        StaticCreartorId:Add(CreatorId)
      end
    elseif TrackingType == CommonConst.RegionMapTrackingType.MarkPoint then
      local ActorClass = LoadClass("/Game/BluePrints/Common/Level/BP_RegionMapTrackTarget.BP_RegionMapTrackTarget")
      if self.MarkPointTargetActor then
        self.MarkPointTargetActor:K2_DestroyActor()
      end
      local Location = trackTarget.RenderTransform.Translation
      Location = self:TransformUILocToWorldLoc(Location.X, Location.Y)
      local Transform = FTransform(FRotator(), FVector(Location.X, Location.Y, -100000))
      self.MarkPointTargetActor = self:GetWorld():SpawnActor(ActorClass, Transform, ESpawnActorCollisionHandlingMethod.AlwaysSpawn, nil, self, nil)
      self.MarkPointTargetActor.MarkUuid = Id
    elseif TrackingType == CommonConst.RegionMapTrackingType.SoloTreasure then
      if self:IsSolotreasureStaticCreator(Id) then
        TargetActor = self.GameState.StaticCreatorMap:FindRef(Id)
        StaticCreartorId:Add(Id)
      else
        self:AddGuideRandomCreator(Id)
      end
    end
    local arrow = self.ModeComp:NewPointArrow()
    self:AddTrack(trackTarget, arrow, TargetActor)
    local GameMode = UE4.UGameplayStatics.GetGameMode(GWorld.GameInstance)
    if GameMode then
      GameMode:OpenGuideIconRegion(nil, StaticCreartorId, ManualItemId, nil, nil)
    end
    local TracePanel = self.ModeComp:GetTracePanel()
    if TracePanel then
      TracePanel:AddChild(trackTarget)
    end
    if TrackingType == CommonConst.RegionMapTrackingType.TeleportPoint then
      trackTarget:ReInitTeleportPoint(DataMgr.TeleportPoint[Id])
    end
    self:AdjustSlot(trackTarget.Slot)
    trackTarget:SetRenderScale(self.MinimapIconScale / FVector2D(0.7, 0.7))
    trackTarget:StopAllAnimations()
    trackTarget:PlayAnimation(trackTarget.Loop, 0, 0)
  elseif self.ModeComp:GetTracePanel() and self.ModeComp:GetTracePanel():HasChild(trackTarget) then
    local StaticCreartorId = TArray(0)
    local ManualItemId = TArray(0)
    if TrackingType == CommonConst.RegionMapTrackingType.TeleportPoint then
      StaticCreartorId:Add(trackTarget.Data.StaticId)
    elseif TrackingType == CommonConst.RegionMapTrackingType.RegionPoint then
      local Data = DataMgr.RegionPoint[Id]
      local CreatorId = Data.StaticId
      if CreatorId then
        StaticCreartorId:Add(CreatorId)
      else
        local GameMode = UE4.UGameplayStatics.GetGameMode(GWorld.GameInstance)
        if GameMode then
          local RegionManualItemId = Data.ManualItemId
          ManualItemId:Add(RegionManualItemId)
        end
      end
    elseif TrackingType == CommonConst.RegionMapTrackingType.MiniDispatchPoint then
      local Data = DataMgr.DynQuest[Id]
      local CreatorId = Data.TriggerBoxID
      if CreatorId then
        StaticCreartorId:Add(CreatorId)
      end
    elseif TrackingType == CommonConst.RegionMapTrackingType.SoloTreasure then
      if self:IsSolotreasureStaticCreator(Id) then
        StaticCreartorId:Add(Id)
      else
        self:RemoveGuideRandomCreator(Id)
      end
    end
    if TrackingType == CommonConst.RegionMapTrackingType.MiniDispatchPoint and nil ~= DataMgr.Dispatch[Id] then
      self:RemoveTrack(trackTarget)
      local GameMode = UE4.UGameplayStatics.GetGameMode(GWorld.GameInstance)
      if GameMode then
        GameMode:CloseGuideIconRegion(nil, StaticCreartorId, ManualItemId, nil, nil)
      end
      if TrackingType == CommonConst.RegionMapTrackingType.TeleportPoint then
        trackTarget:ReInitTeleportPoint(DataMgr.TeleportPoint[Id])
      end
      trackTarget:RemoveFromParent()
      return
    end
    self.Panel_Point:AddChild(trackTarget)
    self:AdjustSlot(trackTarget.Slot)
    trackTarget:SetRenderScale(self.MinimapIconScale)
    self:RemoveTrack(trackTarget)
    local GameMode = UE4.UGameplayStatics.GetGameMode(GWorld.GameInstance)
    if GameMode then
      GameMode:CloseGuideIconRegion(nil, StaticCreartorId, ManualItemId, nil, nil)
    end
    if TrackingType == CommonConst.RegionMapTrackingType.TeleportPoint then
      trackTarget:ReInitTeleportPoint(DataMgr.TeleportPoint[Id])
    end
    trackTarget:StopAllAnimations()
    GWorld.GameInstance.TrackingPack = nil
    if self.MarkPointTargetActor then
      self.MarkPointTargetActor:K2_DestroyActor()
      self.MarkPointTargetActor = nil
    end
  end
end

function M:OnCommonTrackDeleteSpecialSideQuestTrack(TrackingType)
  self.ModeComp:OnCommonTrackDeleteSpecialSideQuest(self, TrackingType)
end

function M:OnCommonTrackDeleteSpecialSideQuestTrack_Impl(TrackingType)
  if TrackingType ~= CommonConst.RegionMapTrackingType and MissionIndicatorManager.TrackingSpecialSideQuestChainId ~= nil then
    local SpecialSideQuestWidget
    for k, v in pairs(self.IndicatorWidgets) do
      if v.UnLockSpecialTask and v.TargetQuestChainId and v.TargetQuestChainId == MissionIndicatorManager.TrackingSpecialSideQuestChainId then
        v:StopAnimation(v.Loop)
        SpecialSideQuestWidget = v
      end
    end
    if SpecialSideQuestWidget then
      self:RemoveTrackIndicator()
    end
    if MissionIndicatorManager.TrackingSpecialSideQuestChainId and DataMgr.QuestChain[MissionIndicatorManager.TrackingSpecialSideQuestChainId] then
      EventManager:FireEvent(EventID.UpdateMiniMap, DataMgr.QuestChain[MissionIndicatorManager.TrackingSpecialSideQuestChainId].QuestNpcId, "SpecialSide", "Delete")
      MissionIndicatorManager:ReactiveMissionIndicatorByRegionMap(DataMgr.QuestChain[MissionIndicatorManager.TrackingSpecialSideQuestChainId].QuestNpcId)
      EventManager:FireEvent(EventID.OnChangeTaskIndicator, TaskUtils.MissionNpcGuideMaps)
    end
    MissionIndicatorManager.TrackingSpecialSideQuestChainId = nil
  end
end

function M:GetTrackingId(TrackingType)
  local TrackingPack = GWorld.GameInstance.TrackingPack
  if not TrackingPack or TrackingPack[1] ~= TrackingType then
    return nil
  end
  return TrackingPack[2]
end

function M:GetTrackingTarget(TrackingType, Id)
  local TrackingType2Table = {
    [CommonConst.RegionMapTrackingType.TeleportPoint] = self.TeleportPoints,
    [CommonConst.RegionMapTrackingType.RegionPoint] = self.RegionPoints,
    [CommonConst.RegionMapTrackingType.MarkPoint] = self.MarkTable,
    [CommonConst.RegionMapTrackingType.MiniDispatchPoint] = self.MiniDispatchPoint,
    [CommonConst.RegionMapTrackingType.SoloTreasure] = self.SoloTreasurePoints
  }
  if not TrackingType2Table[TrackingType] or not TrackingType2Table[TrackingType][Id] then
    return nil
  end
  return TrackingType2Table[TrackingType][Id]
end

function M:CancelCurrentTracking()
  if not GWorld.GameInstance.TrackingPack then
    return
  end
  local TrackType, Id = table.unpack(GWorld.GameInstance.TrackingPack)
  local TrackTarget = self:GetTrackingTarget(TrackType, Id)
  if TrackTarget then
    TrackTarget:StopAllAnimations()
  end
  EventManager:FireEvent(EventID.OnCommonTrack, TrackType, Id, false)
end

function M:OnTrackCancel(TrackTarget)
  if not GWorld.GameInstance.TrackingPack then
    return
  end
  local TrackingType, Id = table.unpack(GWorld.GameInstance.TrackingPack)
  local CurrentTarget = self:GetTrackingTarget(TrackingType, Id)
  if not CurrentTarget or TrackTarget ~= CurrentTarget then
    return
  end
  UIManager(self):ShowUITip(UIConst.Tip_CommonTop, GText("UI_ARRIVED"))
  self:OnCommonTrack(TrackingType, Id, false)
end

function M:OnClickDimension()
  AudioManager(self):PlayUISound(self, "event:/ui/common/click", "", nil)
  self.RegionInfo.Impression_Dimension:SetIsChecked(false)
  local DimensionPanel = UIManager(self):LoadUINew("RegionMapImpression")
  DimensionPanel:Init(self.RegionID, self)
  if self.ChangeAreaWidget and self.ChangeAreaWidget:GetVisibility() == ESlateVisibility.SelfHitTestInvisible then
    self:OnClickOpenRegionList()
  end
end

function M:CreateTrackIndicator(TrackTarget)
  self.ModeComp:CreateTrackIndicator(self, TrackTarget)
end

function M:RemoveTrackIndicator()
  if self.TrackIndicator then
    self.TrackIndicator:RemoveFromParent()
    self.TrackIndicator = nil
  end
  self.TrackTarget = nil
end

function M:AdjustSlot(CanvasSlot)
  local half = UKismetMathLibrary.Vector2D_One() / 2
  local anchors = CanvasSlot:GetAnchors()
  anchors.Minimum = half
  anchors.Maximum = half
  CanvasSlot:SetAnchors(anchors)
  CanvasSlot:SetAlignment(half)
end

function M:OnUpdateUIStyleByInputTypeChange(CurInputDevice, CurGamepadName)
  if CurInputDevice == ECommonInputType.Gamepad then
    if self.ModeComp:IsInteractiveOpen() or self.IsOpenDispatch then
      return
    end
    if UIManager(self):GetUIObj("RegionMapImpression") then
      return
    end
    self.GamepadSelect:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    if not self.LastPanelId then
      self:SetFocus()
    elseif 2 == self.LastPanelId then
      if self.TureHardBoss_MapTips and self.TureHardBoss_MapTips:GetVisibility() == ESlateVisibility.SelfHitTestInvisible then
        self.TureHardBoss_MapTips:SetFocus()
      elseif self.LevelMap_Convey_Widget_PC and self.LevelMap_Convey_Widget_PC:GetVisibility() == ESlateVisibility.SelfHitTestInvisible then
        self.LevelMap_Convey_Widget_PC:SetFocus()
      end
    end
    if self.FloorWidget and next(self.FloorWidgetTable) then
      self.FloorWidget.Key_Controller_Up:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self.FloorWidget.Key_Controller_Down:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  else
    self.GamepadSelect:SetVisibility(ESlateVisibility.Collapsed)
    if self.FloorWidget and next(self.FloorWidgetTable) then
      self.FloorWidget.Key_Controller_Up:SetVisibility(ESlateVisibility.Collapsed)
      self.FloorWidget.Key_Controller_Down:SetVisibility(ESlateVisibility.Collapsed)
    end
  end
end

function M:OnAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  if not self.ModeComp:ShouldHandleInput() then
    return UWidgetBlueprintLibrary.Unhandled()
  end
  if self.IsEmpty then
    return UWidgetBlueprintLibrary.Handled()
  end
  local InKey = UE4.UKismetInputLibrary.GetKey(InAnalogInputEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if not self.CurrentAnalogDelta then
    self.CurrentAnalogDelta = FVector2D(0, 0)
  else
    self.CurrentAnalogDelta:Set(0, 0)
  end
  if InKeyName == UIConst.GamePadKey.LeftAnalogX then
    local DeltaX = UKismetInputLibrary.GetAnalogValue(InAnalogInputEvent) * -15
    if self.CurrentDragOffset.X + DeltaX > self.LimitOffset.X or self.CurrentDragOffset.X + DeltaX < -self.LimitOffset.X then
      DeltaX = 0
    end
    self.CurrentAnalogDelta:Set(DeltaX, 0)
  elseif InKeyName == UIConst.GamePadKey.LeftAnalogY then
    local DeltaY = UKismetInputLibrary.GetAnalogValue(InAnalogInputEvent) * 15
    if self.CurrentDragOffset.Y + DeltaY > self.LimitOffset.Y or self.CurrentDragOffset.Y + DeltaY < -self.LimitOffset.Y then
      DeltaY = 0
    end
    self.CurrentAnalogDelta:Set(0, DeltaY)
  elseif InKeyName == UIConst.GamePadKey.RightAnalogY then
    local delta = UKismetInputLibrary.GetAnalogValue(InAnalogInputEvent) * 0.05
    local temp = self.MapScale.X + delta
    if temp < self.WheelMinScale then
      temp = self.WheelMinScale
    elseif temp > self.WheelMaxScale then
      temp = self.WheelMaxScale
    end
    self.ModeComp:OnMouseWheelTurned((temp - self.WheelMinScale) / (self.WheelMaxScale - self.WheelMinScale))
    return UWidgetBlueprintLibrary.Handled()
  end
  if UKismetMathLibrary.EqualEqual_Vector2DVector2D(self.CurrentAnalogDelta, UKismetMathLibrary.Vector2D_Zero(), 2.25) then
    return UWidgetBlueprintLibrary.Handled()
  end
  self.bCheckGamepadSelect = true
  self.CheckGamepadSelectTime = UGameplayStatics.GetRealTimeSeconds(self)
  self.GamepadSelect:PlayAnimation(self.GamepadSelect.Normal)
  self.GamepadSelectState = false
  self.GamepadSelectPoint = nil
  self:UpdateMapDelta(self.CurrentAnalogDelta)
  return UWidgetBlueprintLibrary.Handled()
end

function M:CheckGamepadSelect()
  if not self.GamepadSelectState then
    self.GamepadSelectState = true
    self.GamepadSelectPoint = self:CheckSelectByPosition(self.CurrentDragOffset * -1, FVector2D(50, 50))
    if self.GamepadSelectPoint then
      self.GamepadSelect:PlayAnimation(self.GamepadSelect.Hover)
      self:MoveMapTo(self.GamepadSelectPoint.RenderTransform.Translation * -1)
      if self.GameInputModeSubsystem:GetCurrentInputType() == ECommonInputType.Gamepad then
        self.ModeComp:UpdateKeyTipEnsure()
      end
    elseif self.GameInputModeSubsystem:GetCurrentInputType() == ECommonInputType.Gamepad then
      self.ModeComp:UpdateKeyTipNormal()
    end
  end
end

function M:OnFocusReceived(MyGeometry, InFocusEvent)
  if self.GamepadSelect then
    self.GamepadSelect:SetRenderOpacity(1)
  end
  return UWidgetBlueprintLibrary.Unhandle
end

function M:OnFocusLost(MyGeometry, InFocusEvent)
  if self.GamepadSelect then
    self.GamepadSelect:SetRenderOpacity(0)
  end
  return UWidgetBlueprintLibrary.Unhandle
end

function M:TryToastNotInSameRegion()
  local Avatar = GWorld:GetAvatar()
  if not Avatar then
    return
  end
  local RegionId = DataMgr.SubRegion[Avatar.CurrentRegionId].RegionId
  if DataMgr.Region[RegionId] and DataMgr.Region[RegionId].RegionMapId then
    RegionId = DataMgr.RegionMap[DataMgr.Region[RegionId].RegionMapId].RegionId
  end
  if self.RegionID ~= RegionId then
    UIManager(self):ShowUITip(UIConst.Tip_CommonToast, GText("UI_RegionMap_NotInSameRegion"))
  end
end

function M:SetIsOpenDispatch(Value)
  self.IsOpenDispatch = Value
end

function M:GetIsOpenDispatch()
  return self.IsOpenDispatch == true
end

function M:IsMapEmpty()
  return self.IsEmpty
end

function M:IsMapTipsWidgetVisible()
  return self.MapTipsWidget and self.MapTipsWidget:IsVisible()
end

function M:IsChallengeTipsVisible()
  return self.ChanllengeTips and self.ChanllengeTips:IsVisible()
end

function M:GetMaxSize()
  return self.ScreenSize * 2 - self.BgHeight
end

function M:OpenKeyLocPanel()
  if self.KeyLocPanel then
    self.KeyLocPanel:OnOpenClick()
  end
end

function M:HasLastPanelId()
  return self.LastPanelId ~= nil
end

function M:SetCheckBreak(Value)
  self.CheckBreak = Value
end

function M:HostNewPointArrow()
  return self.ModeComp and self.ModeComp:NewPointArrow()
end

function M:HostIsTracePanelValid()
  return self.ModeComp and self.ModeComp:IsTracePanelValid()
end

function M:HostTracePanelHasChild(Widget)
  return self.ModeComp and self.ModeComp:TracePanelHasChild(Widget)
end

function M:HostTracePanelRemoveChild(Widget)
  if self.ModeComp then
    self.ModeComp:TracePanelRemoveChild(Widget)
  end
end

function M:HostTracePanelAddChild(Widget)
  if self.ModeComp then
    self.ModeComp:TracePanelAddChild(Widget)
  end
end

function M:HostGetTracePanelScaleXY()
  if self.ModeComp then
    return self.ModeComp:GetTracePanelScaleXY()
  end
  return 1, 1
end

AssembleComponents(M)
return M
